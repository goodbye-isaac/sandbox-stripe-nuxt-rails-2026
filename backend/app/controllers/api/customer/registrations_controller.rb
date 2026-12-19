# frozen_string_literal: true

class Api::Customer::RegistrationsController < Devise::RegistrationsController
  include RackSessionFix
  respond_to :json
  before_action :configure_sign_up_params, only: [ :create ]
  before_action :configure_account_update_params, only: [ :update ]

  # GET /resource/sign_up
  # def new
  #   super
  # end

  # POST /resource
  # def create
  #   super
  # end

  # GET /resource/edit
  # def edit
  #   super
  # end

  # PUT /resource
  # def update
  #   super
  # end

  # DELETE /resource
  # def destroy
  #   super
  # end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  # def cancel
  #   super
  # end

  protected

  # If you have extra params to permit, append them to the sanitizer.
  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
  end

  # If you have extra params to permit, append them to the sanitizer.
  def configure_account_update_params
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name ])
  end

  # The path used after sign up.
  # def after_sign_up_path_for(resource)
  #   super(resource)
  # end

  # The path used after sign up for inactive accounts.
  # def after_inactive_sign_up_path_for(resource)
  #   super(resource)
  # end
  private

  def respond_with(resource, _opts = {})
    if request.post? && resource.persisted?
      render status: :ok, json: {
        status: {code: 200, message: "Signed up successfully."},
        data:  CustomerResource.new(resource).serializable_hash 
      }
    elsif (request.patch? || request.put?) && resource.errors.empty?
      render status: :ok, json: {
        status: { code: 200, message: "Account updated successfully." },
        data: CustomerResource.new(resource).serializable_hash
      }
    elsif request.delete?
      render status: :ok, json: {
        status: {code: 200, message: "Account deleted successfully."}
      }
    else
      render status: :unprocessable_entity, json: {
        status: {code: 422, message: "Customer couldn't be created successfully.#{resource.errors.full_messages.to_sentence}"}
      }
    end
  end
end
