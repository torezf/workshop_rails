require "application_system_test_case"

class TorsTest < ApplicationSystemTestCase
  setup do
    @tor = tors(:one)
  end

  test "visiting the index" do
    visit tors_url
    assert_selector "h1", text: "Tors"
  end

  test "should create tor" do
    visit tors_url
    click_on "New tor"

    fill_in "Title", with: @tor.title
    click_on "Create Tor"

    assert_text "Tor was successfully created"
    click_on "Back"
  end

  test "should update Tor" do
    visit tor_url(@tor)
    click_on "Edit this tor", match: :first

    fill_in "Title", with: @tor.title
    click_on "Update Tor"

    assert_text "Tor was successfully updated"
    click_on "Back"
  end

  test "should destroy Tor" do
    visit tor_url(@tor)
    click_on "Destroy this tor", match: :first

    assert_text "Tor was successfully destroyed"
  end
end
