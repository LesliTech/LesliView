# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = "1.0"

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path

# LesliAssets uses root-relative font URLs in the shared theme.
Rails.application.config.middleware.use ActionDispatch::Static, LesliAssets::Engine.root.join("app/assets/fonts").to_s
