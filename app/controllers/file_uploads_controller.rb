class FileUploadsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_file_upload, only: %i[ show edit update destroy ]
  before_action :authorize_user!, only: %i[ show edit update destroy ]

  def index
    @file_uploads = current_user.file_uploads
  end

  def show
  end
  def new
    @file_upload = FileUpload.new
  end

  def edit
  end

  def create
    @file_upload = current_user.file_uploads.build(file_upload_params)
    if @file_upload.save
      redirect_to @file_upload, notice: "File uploaded successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @file_upload.update(file_upload_params)
      redirect_to @file_upload, notice: "File updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @file_upload.destroy
    redirect_to file_uploads_url, notice: "File deleted."
  end

  private

  def set_file_upload
    @file_upload = FileUpload.find(params[:id])
  end

  def authorize_user!
    redirect_to file_uploads_path, alert: "Not authorized." unless @file_upload.user == current_user
  end

  def file_upload_params
    params.require(:file_upload).permit(:title, :description, :uploaded_file)
  end
end
