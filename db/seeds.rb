# Seed data for development/testing

if Rails.env.development?
  puts "Seeding development users..."

  [
    { email_address: "one@example.com", password: "password" },
    { email_address: "two@example.com", password: "password" },
  { email_address: "admin@example.com", password: "adminpass", admin: true, admin_group: "main" }
  ].each do |attrs|
    user = User.find_or_initialize_by(email_address: attrs[:email_address])
  user.admin = attrs[:admin] || false
  user.admin_group = attrs[:admin_group] if attrs[:admin_group]
    if user.new_record?
      user.password = attrs[:password]
      user.password_confirmation = attrs[:password]
      user.save!
      puts "  Created: #{attrs[:email_address]} / #{attrs[:password]} / admin: #{user.admin}"
    else
      user.save! if user.changed?
      puts "  Exists:  #{attrs[:email_address]} / admin: #{user.admin}"
    end
  end

  puts "Seeding complete."
end

if Rails.env.development?
  puts "Seeding products..."

  products = [
    { title: "Widget Alpha", description: "A versatile widget for everyday tasks.", price: 19.99, image_url: "/icon.png" },
    { title: "Gadget Pro", description: "Professional-grade gadget with premium features.", price: 79.00, image_url: "/icon.png" },
    { title: "Thingamajig Mini", description: "Compact form factor, big performance.", price: 39.50, image_url: "/icon.png" }
  ]

  products.each do |attrs|
    Product.find_or_create_by!(title: attrs[:title]) do |p|
      p.description = attrs[:description]
      p.price = attrs[:price]
      p.image_url = attrs[:image_url]
      p.available = true
    end
  end

  puts "Products seeded."
end
