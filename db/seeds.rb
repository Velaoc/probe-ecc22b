# Seeds are optional: this application boots, migrates, and serves every page
# with a completely empty database, and nothing here is required in
# production.
#
# The first operator account is promoted from the console on purpose; there is
# deliberately no seeded administrator, password, or API key anywhere in this
# repository.
#
# A handful of starter guestbook messages so the wall isn't empty on first
# load. `bin/rails db:seed` is idempotent: it only adds messages when the
# wall is empty.
if Message.count.zero?
  now = Time.current
  Message.create!(
    [
      { display_name: "Maya", body: "Welcome to the guestbook! Leave a note for everyone who stops by.", created_at: now - 2.days },
      { display_name: "Theo", body: "First! This page is brand new and I love it already.", created_at: now - 1.day },
      { display_name: "Priya", body: "Hello from across the world. 👋", created_at: now - 3.hours }
    ]
  )
end
