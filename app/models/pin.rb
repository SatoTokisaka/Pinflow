class Pin < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged

  acts_as_votable

  belongs_to :user
  has_one_attached :image
  has_one_attached :video
  has_many :comments

  validate :image_or_video_only

  private

    def image_or_video_only
      unless image.attached? ^ video.attached?
        errors.add(:base, "You must attach either an image or a video, but not both.")
      end
  end
end
