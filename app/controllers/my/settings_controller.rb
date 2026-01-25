# frozen_string_literal: true

module My
  class SettingsController < BaseController
    def show
      @user = current_user
    end

    def update
      @user = current_user
      if @user.update(user_params)
        redirect_to my_settings_path, notice: "프로필이 수정되었습니다."
      else
        render :show, status: :unprocessable_entity
      end
    end

    def password
      @user = current_user
      if @user.update_with_password(password_params)
        bypass_sign_in(@user)
        redirect_to my_settings_path, notice: "비밀번호가 변경되었습니다."
      else
        render :show, status: :unprocessable_entity
      end
    end

    def avatar
      @user = current_user
      if params[:avatar].present?
        @user.avatar.attach(params[:avatar])
        redirect_to my_settings_path, notice: "프로필 이미지가 업로드되었습니다."
      else
        redirect_to my_settings_path, alert: "이미지를 선택해주세요."
      end
    end

    private

    def user_params
      params.require(:user).permit(:name, :email)
    end

    def password_params
      params.require(:user).permit(:current_password, :password, :password_confirmation)
    end
  end
end
