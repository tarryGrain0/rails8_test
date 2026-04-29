class SignUpsController < ApplicationController
  allow_unauthenticated_access only: %i[show create]

  def show
    @user = User.new
  end

  def create
    @user = User.new(sign_up_params)

    if @user.save
      start_new_session_for @user
      redirect_to root_path, notice: "アカウントを作成しました"
    else
      render :show, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotUnique
    # メールアドレスの重複をセキュリティ上の理由で明示しない
    @user.errors.add(:base, "登録処理に失敗しました。入力内容をご確認ください。")
    render :show, status: :unprocessable_entity
  end

  private

  def sign_up_params
    params.expect(user: [
      :email_address,
      :password,
      :password_confirmation
    ])
  end
end