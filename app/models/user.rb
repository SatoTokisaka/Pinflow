class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  extend FriendlyId
  friendly_id :display_name, use: :slugged

  acts_as_voter

  has_many :pins, dependent: :destroy
  has_one_attached :avatar
  has_one_attached :banner
  has_many :comments, dependent: :destroy

  validates :username, presence: true,
   uniqueness: { case_sensitive: false },
   length: { minimum: 3, maximum: 25 }
end
