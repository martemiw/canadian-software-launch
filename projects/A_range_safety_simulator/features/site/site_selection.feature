Feature: Launch site selection

  Background:
    Given the app is loaded

  @must
  Scenario: Select a named Canadian launch site
    Given the site selector is visible
    When the user selects "Nova Scotia (Canso)"
    Then the map centres on 45.3°N, 61.0°W
    And the site details panel shows latitude 45.3°N and minimum inclination 45.3°

  @must
  Scenario: Select Churchill as a high-latitude polar site
    When the user selects "Churchill, Manitoba"
    Then the site details panel shows latitude 58.7°N and minimum inclination 58.7°

  @must
  Scenario: Select a benchmark international range for comparison
    When the user selects "Kodiak, Alaska"
    Then the site details panel shows latitude 57.4°N
    And a "Benchmark (not Canadian)" label is displayed

  @must
  Scenario: All five sites are available in the selector
    Then the site selector contains exactly:
      | Nova Scotia (Canso)   |
      | Churchill, Manitoba   |
      | Haida Gwaii, BC       |
      | Kodiak, Alaska        |
      | Andøya, Norway        |

  @should
  Scenario: Site location is marked on the globe when selected
    When the user selects "Churchill, Manitoba"
    Then a marker appears on the 3D globe at 58.7°N, 94.2°W
