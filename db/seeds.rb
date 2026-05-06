# Clear existing data
Comment.destroy_all
Post.destroy_all

puts "Creating posts..."

posts = Post.create!([
                       {
                         title: "Welcome to My Blog",
                         content: "This is the very first post on this simple Rails blog. Excited to start writing!"
                       },
                       {
                         title: "Learning Ruby on Rails",
                         content: "Rails makes it incredibly fast to build full-stack applications. Models, views, controllers — all in one place."
                       },
                       {
                         title: "Why I Love Coding",
                         content: "Coding gives you the power to create anything you imagine. It's both art and engineering."
                       }
                     ])

puts "Creating comments..."

posts.each do |post|
  3.times do |i|
    Comment.create!(
      content: "This is comment ##{i + 1} on the post '#{post.title}'.",
      post: post
    )
  end
end

puts "Seed complete! Created #{Post.count} posts and #{Comment.count} comments."
