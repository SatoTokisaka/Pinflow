class FixUserSlug < ActiveRecord::Migration[8.1]
  def change
        remove_column :users, :slug if column_exists?(:users, :slug)
    add_column :users, :slug, :string
    add_index :users, :slug, unique: true
  end
end
