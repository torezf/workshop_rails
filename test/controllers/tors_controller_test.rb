require "test_helper"

class TorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tor = tors(:one)
  end

  test "should get index" do
    get tors_url
    assert_response :success
  end

  test "should get new" do
    get new_tor_url
    assert_response :success
  end

  test "should create tor" do
    assert_difference("Tor.count") do
      post tors_url, params: { tor: { title: @tor.title } }
    end

    assert_redirected_to tor_url(Tor.last)
  end

  test "should show tor" do
    get tor_url(@tor)
    assert_response :success
  end

  test "should get edit" do
    get edit_tor_url(@tor)
    assert_response :success
  end

  test "should update tor" do
    patch tor_url(@tor), params: { tor: { title: @tor.title } }
    assert_redirected_to tor_url(@tor)
  end

  test "should destroy tor" do
    assert_difference("Tor.count", -1) do
      delete tor_url(@tor)
    end

    assert_redirected_to tors_url
  end
end
