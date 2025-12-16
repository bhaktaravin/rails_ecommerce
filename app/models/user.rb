
class User < ApplicationRecord
	has_many :carts
	has_many :orders

	validates :email, presence: true, uniqueness: true
end
