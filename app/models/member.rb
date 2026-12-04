class Member < ApplicationRecord
  validates :name, presence: true,
                   length: { minimum: 1, maximum: 20 },
                   uniqueness: true

  validates :height, presence: true
  validates :weight, presence: true

  validate :height_check
  validate :weight_check

  private

  def height_check
    if height.present? && height < 1
      errors.add(:height, "Must be 1")
    end
  end

  def weight_check
    if weight.present? && weight < 1
      errors.add(:weight, "Must be 1")
    end
  end
end