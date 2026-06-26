class Kitten < ApplicationRecord
  validates :name, :age, :cuteness, :softness, presence: true
  validates :age, numericality: { only_integer: true }
  validates :cuteness, :softness, numericality: { in: 0..100 }
end
