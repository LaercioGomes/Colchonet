class User < ApplicationRecord
  validates :email, :full_name, :location, :password, presence: true
  validates :password, confirmation: true
  validates :bio, length: { minimum: 30 }, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, uniqueness: true
end
