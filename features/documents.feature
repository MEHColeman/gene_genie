Feature: The documents of this project hold together
  A link or a path in a living document leads to something that is there.
  Records of past work and plans are left out: they describe the project as it
  was, or as it will be.

  Scenario: every link and path in the living documents leads somewhere
    Given the living documents of the project
    When each relative link and each path of the project in them is followed
    Then every one leads to a file or a folder
