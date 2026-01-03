class AddUniqueIndexesToUsers < ActiveRecord::Migration[8.1]
  def change
    add_index :users, :slug, unique: true unless index_exists?(:users, :slug)
    add_index :users, :username, unique: true unless index_exists?(:users, :username)
  end
end
