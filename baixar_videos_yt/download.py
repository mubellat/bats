from yt_dlp import YoutubeDL
url = input("Digite a URL do vídeo: ")

options = {
    "outtmpl": r"c:\Users\MULIRO\Downloads\%(title)s.%(ext)s"
}
with YoutubeDL(options) as ydl:
    ydl.download(url)

input("\nVídeo baixado está na sua pasta de downloads !!\nDigite ENTER para sair...")

