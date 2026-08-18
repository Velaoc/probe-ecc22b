# frozen_string_literal: true

class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.string :display_name, null: false
      t.text :body, null: false

      t.timestamps
    end
  end
end
