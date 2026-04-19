require "test_helper"

class Admin::MenuCategoriesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_menu_categories_index_url
    assert_response :success
  end

  test "should get show" do
    get admin_menu_categories_show_url
    assert_response :success
  end

  test "should get new" do
    get admin_menu_categories_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_menu_categories_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_menu_categories_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_menu_categories_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_menu_categories_destroy_url
    assert_response :success
  end
end
