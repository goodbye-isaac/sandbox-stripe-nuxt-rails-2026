class Api::CurrentCustomerController < ApplicationController
  before_action :authenticate_customer!
  def index
    render status: :ok, json: {
      status: { code: 200, message: "Customer fetched successfully." },
      data: CustomerResource.new(current_customer).serializable_hash
    }
  end
end
