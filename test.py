from PIL import Image
import matplotlib.pyplot as plt
import numpy as np
from yt_dlp import YoutubeDL
from moviepy.video.fx.resize import resize
from moviepy.editor import VideoFileClip

import torch
device = 'cuda' if torch.cuda.is_available() else "cpu"
print("using device is", device)
print('torch version:', torch.__version__)

import imageio_ffmpeg
print(imageio_ffmpeg.get_ffmpeg_version())

from moviepy.editor import VideoFileClip
print("moviepy imported successfully!")
