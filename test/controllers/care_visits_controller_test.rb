require "test_helper"

class CareVisitsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get care_visits_index_url
    assert_response :success
  end

  test "should get show" do
    get care_visits_show_url
    assert_response :success
  end

  test "should get new" do
    get care_visits_new_url
    assert_response :success
  end

  test "should get create" do
    get care_visits_create_url
    assert_response :success
  end

  test "should get edit" do
    get care_visits_edit_url
    assert_response :success
  end

  test "should get update" do
    get care_visits_update_url
    assert_response :success
  end

  test "should get destroy" do
    get care_visits_destroy_url
    assert_response :success
  end
end
