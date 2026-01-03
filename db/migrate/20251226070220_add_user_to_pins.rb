class AddUserToPins < ActiveRecord::Migration[8.1]
  def change
    add_reference :pins, :user, foreign_key: true
  end
end
