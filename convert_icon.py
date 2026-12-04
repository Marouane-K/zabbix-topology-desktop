from PIL import Image

# Convertir le logo JPG en ICO avec plusieurs tailles
img = Image.open(r"E:\Stage Transdev\zabbix-topology\frontend\public\logo.jpg")
img.save(r"E:\Stage Transdev\zabbix-topology-desktop\logo.ico", sizes=[(256,256), (128,128), (64,64), (48,48), (32,32), (16,16)])

# Créer aussi une version BMP pour le wizard (bitmap pour Inno Setup)
img.save(r"E:\Stage Transdev\zabbix-topology-desktop\logo.bmp")

print("Conversion terminée: logo.ico et logo.bmp créés")
