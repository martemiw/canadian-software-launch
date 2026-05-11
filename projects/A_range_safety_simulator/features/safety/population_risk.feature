Feature: Population overflight risk scoring

  Background:
    Given the app is loaded
    And population density data from NASA SEDAC GPWv4 is loaded

  @must
  Scenario: Overall risk score is shown for a complete trajectory
    Given the user has selected "Nova Scotia (Canso)" and SSO at 500 km
    When the ground track is computed
    Then an overall risk score from 0–100 is displayed
    And a plain-language label accompanies it: "Low", "Moderate", or "High"

  @must
  Scenario: Nova Scotia eastward SSO launch scores lower than southward launch
    Given the user has selected "Nova Scotia (Canso)"
    When the azimuth is 188° (southward, retrograde)
    Then the risk score is lower than for an azimuth of 225° (over populated eastern US)

  @must
  Scenario: Churchill polar launch over Hudson Bay scores as Low risk
    Given the user has selected "Churchill, Manitoba"
    And the inclination is 90° (polar, due north)
    Then the risk score is "Low"
    And the ground track shows no red or amber segments in the first 500 km

  @must
  Scenario: Risk breakdown is shown by trajectory segment
    When an overall risk score is displayed
    Then a table shows: segment name, distance (km), max population density (persons/km²), risk level
    And segments are sorted from highest to lowest risk

  @should
  Scenario: Risk score changes when azimuth is adjusted
    Given the user has selected "Nova Scotia (Canso)" and inclination 60°
    When the user switches from prograde to retrograde azimuth
    Then the risk score updates to reflect the new ground track population exposure

  @should
  Scenario: Population density legend is shown on the globe
    When the ground track is displayed
    Then a colour legend on the globe explains: green = low density, amber = moderate, red = high

  @could
  Scenario: User can click a ground track segment to see its population density detail
    When the user clicks on an amber segment of the ground track
    Then a tooltip shows: country/region, population density (persons/km²), segment length (km)
