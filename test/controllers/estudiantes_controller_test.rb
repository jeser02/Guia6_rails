require "test_helper"

class EstudiantesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get estudiantes_index_url
    assert_response :success
  end
end
