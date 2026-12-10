class Customer < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  with_options presence: true do
    validates :name
    validates :status
  end

  enum :status, {
    normal: 0,
    withdrawn: 1,
    banned: 2
  }
end
