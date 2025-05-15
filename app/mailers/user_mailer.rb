class UserMailer < ApplicationMailer
  def thank_you_email(user)
    @user = user
    mail(to: @user.email, subject: 'Thank you for your review')
  end
end
