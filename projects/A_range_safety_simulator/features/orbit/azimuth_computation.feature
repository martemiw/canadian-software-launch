Feature: Launch azimuth computation

  Background:
    Given the app is loaded

  @must
  Scenario: Compute prograde azimuth for a given site and inclination
    Given the user has selected "Nova Scotia (Canso)" at 45.3°N
    When the user sets inclination to 60°
    Then the prograde azimuth shown is approximately 131° (south-southeast)
    And the result is accurate to within 0.5° of the analytical solution

  @must
  Scenario: Compute retrograde azimuth for SSO from Nova Scotia
    Given the user has selected "Nova Scotia (Canso)" at 45.3°N
    When the user sets orbit type "SSO" at 500 km altitude
    Then the retrograde azimuth shown is approximately 188°
    And the direction label reads "South-southwest (retrograde)"

  @must
  Scenario: Polar launch from Churchill has azimuth of 0° (due north)
    Given the user has selected "Churchill, Manitoba" at 58.7°N
    When the user sets inclination to 90°
    Then the prograde azimuth shown is 0° (due north)
    And the retrograde azimuth shown is 180° (due south)

  @must
  Scenario: Both prograde and retrograde azimuths are shown when valid
    Given the user has selected "Nova Scotia (Canso)"
    When the user sets inclination to 75°
    Then both a prograde azimuth and a retrograde azimuth are displayed
    And each is labelled clearly with its direction type

  @must
  Scenario: Retrograde label is shown for SSO and retrograde orbits
    When the user selects orbit type "SSO"
    Then the azimuth result is labelled "Retrograde"
    And a note explains: "SSO requires a slight retrograde trajectory to maintain sun-synchronous precession"

  @should
  Scenario: Azimuth diagram shows compass bearing visually
    When a valid azimuth is computed
    Then a compass rose diagram displays the launch direction relative to north
