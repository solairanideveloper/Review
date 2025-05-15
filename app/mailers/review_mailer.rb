# app/mailers/review_mailer.rb
class ReviewMailer < ApplicationMailer
  def thank_you_email(review)
    @review = review
    @user = @review.user
    @book = @review.book

    mail(to: @user.email, subject: 'Thank you for your review!')
  end
end
