import shutil

shutil.copy("C:/Users/mourazos/.wezterm.lua", ".")
shutil.copytree("C:/Users/mourazos/AppData/Local/nvim", "./nvim", dirs_exist_ok=True)
print("Ficheros de configuración copiados.")
