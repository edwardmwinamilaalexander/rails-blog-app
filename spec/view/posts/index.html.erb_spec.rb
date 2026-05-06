require 'rails_helper'

RSpec.describe 'posts/index', type: :view do
  it 'renders a list of posts' do
    user = User.create!(email: "test@example.com", password: "password")

    # Ensure content is at least 10 characters to pass your model validation
    post1 = Post.create!(title: "First Post", content: "Valid content here", user: user)
    post2 = Post.create!(title: "Second Post", content: "More valid content", user: user)

    assign(:posts, [post1, post2])

    # --- ADD THESE STUBS ---
    # This prevents the "Devise could not find the Warden::Proxy" error
    allow(view).to receive(:user_signed_in?).and_return(true)
    allow(view).to receive(:current_user).and_return(user)
    # -----------------------

    render

    expect(rendered).to match /First Post/
    expect(rendered).to match /Second Post/
  end
end