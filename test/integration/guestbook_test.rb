require "test_helper"

class GuestbookTest < ActionDispatch::IntegrationTest
  test "the root page renders the form and every message, newest first" do
    get root_path

    assert_response :success
    assert_select "h1", text: /guestbook/i
    assert_select "form[action='#{root_path}']" do
      assert_select "input[name='message[display_name]']"
      assert_select "textarea[name='message[body]']"
      assert_select "button", text: "Post to the wall"
    end

    # Fixtures: hello (3h ago), first (1d ago), welcome (2d ago).
    assert_select "ol.md-wall li", count: 3
    names = css_select("ol.md-wall li strong").map(&:text)
    assert_equal %w[Priya Theo Maya], names
  end

  test "a guest can post a message and sees it at the top of the wall" do
    assert_difference "Message.count", 1 do
      post messages_path, params: { message: { display_name: "Ravi", body: "Great to be here!" } }
    end

    assert_redirected_to root_path
    follow_redirect!
    assert_response :success
    assert_match(/Thanks for signing the guestbook/, flash[:notice].to_s)

    latest = Message.order(created_at: :desc, id: :desc).first
    assert_equal "Ravi", latest.display_name
    assert_equal "Great to be here!", latest.body
    assert_select "ol.md-wall li", count: 4
    assert_select "ol.md-wall li:first-child strong", text: "Ravi"
  end

  test "an invalid message rerenders the wall with errors" do
    assert_no_difference "Message.count" do
      post messages_path, params: { message: { display_name: "", body: "" } }
    end

    assert_response :unprocessable_entity
    assert_select "ol.md-wall li", count: 3
    assert_select ".md-field--error", minimum: 1
  end
end
