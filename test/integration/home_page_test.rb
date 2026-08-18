require "test_helper"

# The root page is the one-page guestbook: a post form and the wall of
# messages, newest first, with no accounts required.
class HomePageTest < ActionDispatch::IntegrationTest
  test "home page is the guestbook and never requires an account" do
    get root_path

    assert_response :success
    assert_select "h1", text: /guestbook/i
    assert_select "form[action='#{root_path}']" do
      assert_select "input[name='message[display_name]']"
      assert_select "textarea[name='message[body]']"
    end
    assert_select "ol.md-wall li", minimum: 1
  end

  test "home page renders the public shell with legal links" do
    get root_path

    assert_response :success
    assert_select "a.md-skip-link[href='#main-content']", text: "Skip to main content"
    assert_select "footer a[href='#{legal_terms_path}']", minimum: 1
    assert_select "footer a[href='#{legal_privacy_path}']", minimum: 1
    assert_select "nav.md-navigation", count: 0
  end
end
