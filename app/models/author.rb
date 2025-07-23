class Author < ApplicationRecord
  has_many :books
  validates :name, :email, presence: true
 def self.ransackable_attributes(auth_object = nil)
    # List the columns that are safe and make sense to be searchable
    ["id", "name", "email", "created_at", "updated_at"]
  end

end
