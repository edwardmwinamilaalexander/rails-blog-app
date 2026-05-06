require 'rails_helper'

RSpec.describe Post, type: :model do

  let(:user) { User.create!(email: "test@example.com", password: "password") }

  it "is valid with a title, content, and user" do
    post = Post.new(
      title: "Sample Title",
      content: "Sample content",
      user: user
    )
    expect(post).to be_valid
  end

  it "is invalid without a title" do
    post = Post.new(title: nil, content: "Test", user: user)
    post.valid?
    expect(post.errors[:title]).to include("can't be blank")
  end

  it "is invalid without content" do
    post = Post.new(title: "Test", content: nil, user: user)
    post.valid?
    expect(post.errors[:content]).to include("can't be blank")
  end

  it "is invalid without a user" do
    post = Post.new(title: "Test", content: "Test", user: nil)
    post.valid?
    expect(post.errors[:user]).to include("must exist")
  end
end