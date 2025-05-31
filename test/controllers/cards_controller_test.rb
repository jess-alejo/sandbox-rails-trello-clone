require "test_helper"

class CardsControllerTest < ActionDispatch::IntegrationTest
  test "should get sort" do
    get cards_sort_url
    assert_response :success
  end
end
