class Api::CurrentAdminController < ApplicationController
  before_action :authenticate_admin!
  def index
    render status: :ok, json: {
      status: { code: 200, message: "Admin fetched successfully." },
      data: AdminResource.new(current_admin).serializable_hash
    }
  end
end
