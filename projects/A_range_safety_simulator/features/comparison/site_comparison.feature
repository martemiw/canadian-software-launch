Feature: Multi-site comparison

  Background:
    Given the app is loaded
    And the user has navigated to "Compare Sites" mode

  @must
  Scenario: All five sites are shown side by side for a given target orbit
    Given the user sets target orbit to SSO at 500 km
    Then a comparison table is shown with one row per site containing:
      | Site                | Min Inclination | SSO Azimuth | Payload Fraction | Risk Score |
      | Nova Scotia         | 45.3°           | ~188°        | ~2.5%            | Low        |
      | Churchill, MB       | 58.7°           | ~188°        | ~2.5%            | Low        |
      | Haida Gwaii, BC     | 53.5°           | ~188°        | ~2.5%            | Low        |
      | Kodiak, Alaska      | 57.4°           | ~188°        | ~2.5%            | Low        |
      | Andøya, Norway      | 69.3°           | ~188°        | ~2.5%            | Low        |

  @must
  Scenario: Sites that cannot reach the target inclination are flagged
    Given the user sets target inclination to 45°
    Then Churchill (58.7°N), Haida Gwaii (53.5°N), Kodiak (57.4°N), and Andøya (69.3°N) are marked "Not reachable — inclination below site latitude"
    And Nova Scotia (45.3°N) is marked "Reachable (marginal)"

  @must
  Scenario: Payload penalty for inclination change is shown per site
    Given the user sets target inclination to 28.5° (equatorial LEO)
    Then each site row shows the delta-v penalty in m/s for the required plane change
    And the note "Direct launch impossible — plane change required" is shown for all sites
    And an approximate payload fraction penalty in kg is shown for a 500 kg target payload

  @must
  Scenario: Benchmark ranges are visually distinguished from Canadian sites
    Then Kodiak and Andøya rows are shown with a "Benchmark" label
    And Canadian sites are shown with a "Canadian" label
    And a note explains: "Canadian sites require a Transport Canada launch licence; benchmark ranges operate under existing FAA/Norwegian CAA licences"

  @should
  Scenario: Comparison table is exportable as PNG
    When the user clicks "Export comparison"
    Then a PNG of the comparison table is downloaded
    And the filename includes the target orbit parameters

  @should
  Scenario: Ground tracks for all sites are overlaid on a single globe
    When the user clicks "Show all ground tracks"
    Then ground tracks for all five sites are drawn on the globe in different colours
    And a legend identifies each site by colour

  @could
  Scenario: User can filter the comparison to Canadian sites only
    When the user toggles "Canadian sites only"
    Then Kodiak and Andøya are hidden from the comparison table and globe
