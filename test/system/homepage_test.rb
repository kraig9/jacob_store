require "application_system_test_case"

class HomepageTest < ApplicationSystemTestCase
  test "visiting the homepage" do
    visit root_path
    assert_text "Responsible commerce, built on trust"
    assert_selector "a", text: "Browse catalog"
  end
end
