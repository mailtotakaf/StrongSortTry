レシピ：　https://axross-recipe.com/recipes/741

Docker
https://chatgpt.com/c/67a87d1e-ff0c-8004-bbfb-769412c06e0e


winpty docker run -p 8888:8888 -v $(pwd):/workspace --name colab-container -it strong_sort bash

docker run -it colab-like-env bash → Git Bash から直接コンテナ内で作業
docker exec -it colab-container bash → 既存のコンテナに入る