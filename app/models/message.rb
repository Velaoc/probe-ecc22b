# frozen_string_literal: true

# A single guestbook entry: who wrote it, what they said, and when.
# Ordering uses created_at so the wall can always show newest first.
class Message < ApplicationRecord
  validates :display_name, presence: true, length: { maximum: 80 }
  validates :body, presence: true, length: { maximum: 500 }

  scope :newest_first, -> { order(created_at: :desc, id: :desc) }
end
