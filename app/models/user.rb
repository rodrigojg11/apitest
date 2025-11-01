class User < ApplicationRecord
  has_secure_password

  has_many :tasks

  validates :email, uniqueness: true, presence: true, format: { with: /\A[\w\.]+@([\w]+\.)+[\w]{2,4}\z/ }
  validates :password, length: { in: 6..16 }
end
