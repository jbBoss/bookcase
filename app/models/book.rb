class Book < ApplicationRecord
  belongs_to :author
  belongs_to :publisher
  validates :title, :genre, :year, presence: true
end
