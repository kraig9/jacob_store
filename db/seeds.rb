# Seed data for development/testing

if Rails.env.development?
  puts "Seeding development users..."

  [
    { email_address: "one@example.com", password: "password" },
    { email_address: "two@example.com", password: "password" }
  ].each do |attrs|
    user = User.find_or_initialize_by(email_address: attrs[:email_address])
    if user.new_record?
      user.password = attrs[:password]
      user.password_confirmation = attrs[:password]
      user.save!
      puts "  Created: #{attrs[:email_address]} / #{attrs[:password]}"
    else
      puts "  Exists:  #{attrs[:email_address]}"
    end
  end

  puts "Seeding complete."
end
