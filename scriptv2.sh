 #!/bin/bash
# Definir colores

ROJON='\033[1;31m'
VERDE='\033[0;32m'
AMARILLO='\033[0;33m'
AZUL='\033[1;34m'
NC='\033[0m'
ROJO='\033[0;31m'

# Definir funciones

inicio(){

      sleep 0.5
      echo "
         ███    ████ ████████
        ██ ██    ██  ██     ██
       ██   ██   ██  ██     ██
      ██     ██  ██  ████████
      █████████  ██  ██   ██
      ██     ██  ██  ██    ██
      ██     ██ ████ ██     ██

      ██████   ██████  ████████  ████ ████████  ████████
      ██    ██ ██    ██ ██     ██  ██  ██     ██    ██
      ██       ██       ██     ██  ██  ██     ██    ██
       ██████  ██       ████████   ██  ████████     ██
            ██ ██       ██   ██    ██  ██           ██
      ██    ██ ██    ██ ██    ██   ██  ██           ██
       ██████   ██████  ██     ██ ████ ██           ██

      "

      sleep 0.2
      echo -e "${AZUL}-----------------------------------"
      echo -e "${AZUL}|Bienvenido al script de Air Linux|"
      echo -e "${AZUL}-----------------------------------"

      # Explicacion y DISCLAIMER
      sleep 0.2
      echo -e "${VERDE}A continuación se van a realizar una serie de procesos para convertir Fedora en Air Linux"
      sleep 0.2

      echo -e "${ROJON}DISCLAIMER: ${ROJO}Air Linux es un proyecto educativo que no está vinculado con Fedora, todas las herramientas de la distribución están disponibles en el repositorio de GitHub: github.com"

}


actualizar(){
    sleep 0.2

    echo -e "${VERDE}Actualizando... Se le pedirá contraseña root${NC}"

    sudo dnf update -y

    echo -e "${VERDE}Actualizado, ahora se procederá a la instalación de los programas${NC}"
    sleep 3
}

repos(){
    # Helium
    sudo dnf copr enable imput/helium -y

    # VSCodium
    sudo tee -a /etc/yum.repos.d/vscodium.repo << 'EOF'
    [gitlab.com_paulcarroty_vscodium_repo]
    name=gitlab.com_paulcarroty_vscodium_repo
    baseurl=https://paulcarroty.gitlab.io/vscodium-deb-rpm-repo/rpms/
    enabled=1
    gpgcheck=1
    repo_gpgcheck=1
    gpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg
    metadata_expire=1h
EOF

    # Activar Flathub
    sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

}


instalar_paquetes(){
    sudo dnf install -y codium flameshot openshot gimp krita stellarium pidgin fastfetch vlc helium-bin
    flatpak install flathub org.geogebra.GeoGebra -y
    flatpak install flathub com.nextcloud.desktopclient.nextcloud -y
    flatpak install flathub ai.lmstudio.lm-studio -y
}


main(){

    inicio

    actualizar

    repos

    instalar_paquetes

}



# Configuración usuarios

echo -e "${VERDE}Instalación completada, se van a crear y restringir los usuarios"
sleep 3

sudo ln -s /bin/bash /bin/rbash
sudo useradd -m -s /bin/rbash -d /home/user user

echo -e "${ROJO}Se va a crear la contraseña del nuevo usuario, le recomendamos utilizar lo mismo que en el nombre de usuario que es ${AZUL}user${NC}"
sleep 1
sudo passwd user

sudo mkdir /home/user/bin

sudo ln -s /bin/ls /home/user/bin/ls
sudo ln -s /bin/pwd /home/user/bin/pwd
sudo ln -s /bin/whoami /home/user/bin/whoami
sudo ln -s /bin/cd /home/user/bin/cd
sudo ln -s /bin/ping /home/user/bin/ping
sudo ln -s /bin/mkdir /home/user/bin/mkdir
sudo ln -s /bin/cp /home/user/bin/cp
sudo ln -s /bin/cat /home/user/bin/cat
sudo ln -s /bin/unzip /home/user/bin/unzip
sudo ln -s /bin/libreoffice /home/user/bin/libreoffice
sudo ln -s /bin/helium /home/user/bin/helium
sudo ln -s /bin/flameshot /home/user/bin/flameshot
sudo ln -s /bin/openshot /home/user/bin/openshot
sudo ln -s /bin/gimp /home/user/bin/gimp
sudo ln -s /bin/krita /home/user/bin/krita
sudo ln -s /bin/codium /home/user/bin/codium
sudo ln -s /bin/pidgin /home/user/bin/pidgin
sudo ln -s /bin/vlc /home/user/bin/vlc
sudo ln -s /bin/dolphin /home/user/bin/dolphin
sudo ln -s /bin/blender /home/user/bin/blender
sudo ln -s /bin/gwenview /home/user/bin/gwenview
sudo ln -s /bin/okular /home/user/bin/okular
sudo ln -s /bin/konsole /home/user/bin/konsole
sudo ln -s /bin/ark /home/user/bin/ark
sudo ln -s /bin/kcalc /home/user/bin/kcalc
sudo ln -s /bin/flatpak run org.geogebra.GeoGebra /home/user/bin/org.geogebra.GeoGebra
sudo ln -s /bin/flatpak run ai.lmstudio.lm-studio /home/user/bin/ai.lmstudio.lm-studio
sudo ln -s /bin/flatpak run com.nextcloud.desktopclient.nextcloud /home/user/bin/com.nextcloud.desktopclient.nextcloud
sudo ln -s /bin/flatpak run org.stellarium.Stellarium /home/user/bin/org.stellarium.Stellarium

sudo touch /home/user/.bash_profile
sudo chown root. /home/user/.bash_profile
sudo chmod 755 /home/user/.bash_profile
# Asistido por IA
echo 'PATH=$HOME/bin' | sudo tee /home/user/.bash_profile


# Asistido por IA
sudo touch /home/user/.profile
sudo chown root:root /home/user/.profile
sudo chmod 755 /home/user/.profile
echo 'PATH=$HOME/bin' | sudo tee /home/user/.profile


# Personalización

echo -e "${VERDE}Creación y configuración de usuarios completada, ahora se va a personalizar el sistema"
sleep 2

 ## Fastfetch

 fastfetch --gen-config-force
 wget -O "$HOME/.config/fastfetch/asciicustom.txt" https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/Ascii-Fastfetch.txt

 #Asistido por IA (solo este condicional)
 if grep fastfetch ~/.bashrc; then
    :

 else
    echo "fastfetch --file-raw $HOME/.config/fastfetch/asciicustom.txt" >> ~/.bashrc

 fi

 ## Tema Claro/Oscuro


 read -p "Indique que tema quiere escoger (White o Dark) y respete las mayúsculas: " theme
 if  [ "$theme" = "Dark" ]
 then
   lookandfeeltool -a org.kde.breezedark.desktop
   su user -c 'lookandfeeltool -a org.kde.breezedark.desktop' 2>/dev/null
   sudo rm /usr/share/icons/hicolor/scalable/apps/start-here.svg
   sudo rm /usr/share/icons/hicolor/scalable/places/start-here.svg
   sudo rm /usr/share/icons/hicolor/256x256/places/start-here.png
   sudo rm /usr/share/icons/hicolor/96x96/places/start-here.png
   sudo rm /usr/share/icons/hicolor/48x48/places/start-here.png
   sudo rm /usr/share/icons/hicolor/36x36/places/start-here.png
   sudo rm /usr/share/icons/hicolor/32x32/places/start-here.png
   sudo rm /usr/share/icons/hicolor/24x24/places/start-here.png
   sudo rm /usr/share/icons/hicolor/22x22/places/start-here.png
   sudo rm /usr/share/icons/hicolor/16x16/places/start-here.png

   sudo wget -O /usr/share/icons/hicolor/scalable/apps/start-here.svg https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/icono-white.svg
   sudo wget -O /usr/share/icons/hicolor/scalable/places/start-here.svg https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/icono-white.svg
   sudo wget -O /usr/share/icons/hicolor/256x256/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/256/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/96x96/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/96/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/48x48/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/48/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/36x36/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/36/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/32x32/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/32/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/24x24/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/24/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/22x22/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/22/icono-white.png
   sudo wget -O /usr/share/icons/hicolor/16x16/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/16/icono-white.png

   sudo wget -O "/usr/share/backgrounds/f44/default/f44-01-night.jxl" https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/default_dark.png
   sudo wget -O /usr/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/splash/images/plasma.svgz https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/plasma.svgz


echo -e "${ROJON} Se va a pedir la contraseña del usuario anteriormente creado, por favor, no se confuna"

 elif  [ "$theme" = "White" ]
 then
   lookandfeeltool -a org.kde.breeze.desktop
   su user -c 'lookandfeeltool -a org.kde.breeze.desktop > /dev/null 2>&1'
   sudo rm /usr/share/icons/hicolor/scalable/apps/start-here.svg
   sudo rm /usr/share/icons/hicolor/scalable/places/start-here.svg
   sudo rm /usr/share/icons/hicolor/256x256/places/start-here.png
   sudo rm /usr/share/icons/hicolor/96x96/places/start-here.png
   sudo rm /usr/share/icons/hicolor/48x48/places/start-here.png
   sudo rm /usr/share/icons/hicolor/36x36/places/start-here.png
   sudo rm /usr/share/icons/hicolor/32x32/places/start-here.png
   sudo rm /usr/share/icons/hicolor/24x24/places/start-here.png
   sudo rm /usr/share/icons/hicolor/22x22/places/start-here.png
   sudo rm /usr/share/icons/hicolor/16x16/places/start-here.png

   sudo wget -O /usr/share/icons/hicolor/scalable/apps/start-here.svg https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/icono-dark.svg
   sudo wget -O /usr/share/icons/hicolor/scalable/places/start-here.svg https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/icono-dark.svg
   sudo wget -O /usr/share/icons/hicolor/256x256/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/256/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/96x96/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/96/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/48x48/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/48/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/36x36/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/36/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/32x32/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/32/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/24x24/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/24/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/22x22/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/22/icono-dark.png
   sudo wget -O /usr/share/icons/hicolor/16x16/places/start-here.png https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/master/assets/16/icono-dark.png

   sudo wget -O "/usr/share/backgrounds/f44/default/f44-01-day.jxl" https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/default_dark.png
   sudo wget -O /usr/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/splash/images/plasma.svgz https://raw.githubusercontent.com/AlonsoFernandezPedrosa/Air-Linux/refs/heads/master/assets/plasma.svgz



 else
   echo -e "${ROJON}No es una opción válida, vuelva a intentarlo"

 fi
