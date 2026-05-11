Feature: Ground track visualisation

  Background:
    Given the app is loaded
    And the user has selected "Nova Scotia (Canso)"
    And the user has set inclination to 97.4° (SSO) at 500 km altitude

  @must
  Scenario: Ground track is drawn on the 3D globe after inputs are set
    When all required inputs are valid
    Then a ground track line appears on the 3D globe within 3 seconds
    And the track covers at least one full orbital pass (94 minutes of flight)

  @must
  Scenario: Ground track respects the launch azimuth
    When the prograde azimuth is 188°
    Then the ground track initially travels south-southwest from the launch site
    And the track curves east due to Earth rotation as altitude increases

  @must
  Scenario: Ground track is colour-coded by overflight risk
    Then segments of the ground track over population density > 25 persons/km² are shown in amber
    And segments over population density > 250 persons/km² are shown in red
    And segments over ocean or uninhabited land are shown in green

  @must
  Scenario: Globe is interactive — user can rotate and zoom
    When the user drags the globe
    Then the view rotates to follow the drag
    When the user scrolls on the globe
    Then the view zooms in or out

  @must
  Scenario: Ground track updates within 3 seconds when inputs change
    When the user changes the altitude from 500 km to 600 km
    Then the updated ground track appears within 3 seconds

  @should
  Scenario: Spent stage separation point is marked on the ground track
    Given the user has entered staging altitude of 80 km
    Then a marker on the ground track shows the stage separation point
    And a label shows "Stage 1 separation — 80 km"

  @should
  Scenario: Stage 1 reentry zone is shown on the globe
    Given stage separation is marked
    Then a shaded zone on the globe shows the predicted stage 1 reentry footprint
    And the zone is labelled "Stage 1 reentry zone"

  @could
  Scenario: User can step through the trajectory frame by frame
    When the user clicks "Animate"
    Then a marker travels along the ground track at 10× real time
    And elapsed time and current altitude are shown during animation
