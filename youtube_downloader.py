from pytube import YouTube

def download_video(video_url, save_path="."):
    try:
        # Create YouTube object
        yt = YouTube(video_url)
        
        # Get the highest resolution stream
        video_stream = yt.streams.get_highest_resolution()
        
        print(f"Downloading: {yt.title}...")
        
        # Download video
        video_stream.download(output_path=save_path)
        
        print("Download completed successfully!")
    except Exception as e:
        print("Error:", e)

# Example usage
video_link = "https://youtube.com/shorts/bcgbkPrZrXc?si=jCsrrn7r7SrbNW4K"
download_video(video_link, save_path="downloads")
