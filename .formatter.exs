# Used by "mix format"
[
  inputs: ["*.exs", "{config,lib,test}/**/*.{ex,exs}"],
  excludes: [
    "config/persist_app_constants.exs",
    "config/persist_test_selection.exs",
    "test/identicon/image_test.exs"
  ],
  line_length: 80
]
