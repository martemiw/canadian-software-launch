Feature: Target orbit specification

  Background:
    Given the app is loaded
    And the user has selected "Nova Scotia (Canso)"

  @must
  Scenario: Specify a low Earth orbit by altitude and inclination
    When the user sets altitude to 500 km and inclination to 60°
    Then the orbit type is classified as "LEO"
    And the orbital period shown is approximately 94.6 minutes

  @must
  Scenario: Select SSO and have inclination auto-calculated from altitude
    When the user sets altitude to 500 km and selects orbit type "SSO"
    Then the inclination field is automatically set to 97.4°
    And the field is marked as computed, not manually entered

  @must
  Scenario: Select Polar orbit
    When the user selects orbit type "Polar"
    Then the inclination field is set to 90.0°

  @must
  Scenario: Inclination below site latitude is rejected
    Given the user has selected "Churchill, Manitoba" with latitude 58.7°N
    When the user sets inclination to 45°
    Then an error is shown: "Inclination 45° is below site latitude 58.7° — direct launch not possible"
    And no azimuth or ground track is computed

  @must
  Scenario: Inclination exactly equal to site latitude is accepted
    Given the user has selected "Nova Scotia (Canso)" with latitude 45.3°N
    When the user sets inclination to 45.3°
    Then no error is shown
    And the prograde azimuth shown is 90.0° (due east)

  @should
  Scenario: Altitude range is constrained to physically meaningful values
    When the user enters an altitude of 150 km
    Then a warning is shown: "Below minimum stable LEO altitude (160 km)"
    When the user enters an altitude of 2100 km
    Then a warning is shown: "Entering Van Allen belt — non-standard orbit"

  @could
  Scenario: Molniya orbit preset populates inclination and eccentricity
    When the user selects orbit type "Molniya"
    Then inclination is set to 63.4°
    And a note is shown: "Molniya orbits require apogee ~40,000 km — high elliptical trajectory"
