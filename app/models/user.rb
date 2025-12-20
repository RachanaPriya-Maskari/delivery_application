class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable

  before_create :generate_auth_token
  
  private
  
  def generate_auth_token
    self.auth_token = SecureRandom.hex(20)
  end

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, [ :customer, :courier, :admin ]
  validates :name, presence: true

  has_many :orders, foreign_key: 'customer_id', dependent: :destroy
  has_many :deliveries, class_name: 'Order', foreign_key: 'courier_id'
  # has_many :orders, foreign_key: 'customer_id', dependent: :destroy

  

end
