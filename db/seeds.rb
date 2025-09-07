# Post を 10,000 件作成
puts "Creating posts..."

posts = (1..10_000).map do |i|
  {
    title: "Post #{i}",
    body: "This is the body of Post #{i}",
    created_at: Time.current,
    updated_at: Time.current
  }
end

# 一括挿入
Post.insert_all(posts)
puts "Posts created: #{Post.count}"

# Comment を各 Post に 10 件ずつ（合計 100,000 件）
puts "Creating comments..."

comments = []
batch_size = 1_000

Post.pluck(:id).each do |post_id|
  10.times do |j|
    comments << {
      body: "Comment #{j} for Post #{post_id}",
      post_id: post_id,
      created_at: Time.current,
      updated_at: Time.current
    }
  end

  # バッチサイズに達したらまとめて insert
  if comments.size >= batch_size
    Comment.insert_all(comments)
    comments.clear
  end
end

# 残りがあれば挿入
Comment.insert_all(comments) if comments.any?

puts "Comments created: #{Comment.count}"
puts "Seeding completed!"
