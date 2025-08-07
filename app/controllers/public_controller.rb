class PublicController < ApplicationController
  def show
    @file_upload = FileUpload.find_by(tiny_url: params[:tiny_url])
    if @file_upload&.uploaded_file&.attached?
      redirect_to rails_blob_url(@file_upload.uploaded_file, disposition: "attachment")
    else
      redirect_to root_path, alert: "File not found"
    end
  end
end
