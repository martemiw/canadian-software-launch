Feature: Payload performance calculation

  Background:
    Given the app is loaded

  @must
  Scenario: Payload fraction is computed from vehicle parameters and target orbit
    Given the user has selected "Nova Scotia (Canso)" and SSO at 500 km
    And the user sets Isp stage 1 to 330 s, Isp stage 2 to 363 s
    And the user sets propellant mass fraction to 0.88 for both stages
    When the user sets target payload to 500 kg
    Then the gross liftoff mass shown is between 18,000 kg and 25,000 kg
    And the payload fraction shown is between 2.0% and 3.5%

  @must
  Scenario: Delta-v budget waterfall is shown
    When a valid orbit and vehicle configuration are entered
    Then a waterfall chart displays:
      | Item                | Value (m/s) approx |
      | Orbital delta-v     | 7600               |
      | Gravity loss        | 1200               |
      | Drag loss           | 150                |
      | Inclination penalty | depends on site    |
      | Total required      | ~9300–9500         |

  @must
  Scenario: Inclination penalty is shown when site latitude forces a plane change
    Given the user has selected "Churchill, Manitoba" at 58.7°N
    And the user sets inclination to 58.7° (minimum for this site — no penalty)
    Then the inclination penalty shown is 0 m/s
    When the user changes inclination to 51.6° (ISS orbit)
    Then an error is shown that direct launch is not possible from this latitude

  @must
  Scenario: Payload mass updates when vehicle parameters change
    Given a valid configuration shows payload fraction of 2.5%
    When the user increases Isp stage 2 from 363 s to 380 s
    Then the payload fraction increases
    And the new value is shown within 3 seconds

  @should
  Scenario: Performance comparison to Falcon 9 rideshare is shown
    When payload performance is computed
    Then a note shows: "Falcon 9 rideshare to SSO: ~$6,000/kg — dedicated launch enables schedule and orbit control"

  @should
  Scenario: Cost per kg is computed from launch price input
    Given the user enters a launch price of $16M
    And the computed payload to orbit is 500 kg
    Then the cost per kg shown is $32,000/kg

  @could
  Scenario: Isp sweep chart shows payload fraction across propellant types
    When the user clicks "Compare propellants"
    Then a chart shows payload fraction vs Isp for RP-1 (340 s), methane (363 s), and LH2 (450 s)
    And the current vehicle configuration is highlighted on the chart
