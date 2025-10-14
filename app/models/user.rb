class User < ApplicationRecord
  has_many :posts
  validate do |user|
    username = user.username
    email = user.email
    password = user.password

    # Username validations
    if username.blank?
      errors.add(:username, "Can't be blank")
    else
      errors.add(:username, "must be at least 5 characters") if username.length < 5
      errors.add(:username, "must contain at least one number") unless username.match?(/\d/)
      errors.add(:username, "must be all lowercase") unless username == username.downcase
    end

    # Email validations
    if email.blank?
      errors.add(:email, "can't be blank")
    else
      errors.add(:email, "must be a valid format") unless email.match?(/\A[^@\s]+@[^@\s]+\z/)
    end

    # Password validations
    if password.blank?
      errors.add(:password, "can't be blank")
    else
      unless password.match?(/\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{6,}\z/)
        errors.add(:password, "must be at least 6 characters and include uppercase, lowercase, number, and special character")
      end
    end
  end
end
