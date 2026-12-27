sudo apt update && sudo apt install -y xvfb x11vnc novnc websockify python3-pip libgtk2.0-0 libxt6 libnss3 libasound2
pip install internetarchive
ia download flash-projectors --glob="*linux.x86_64.tar.gz" --destdir=/tmp --no-directories
tar -xzf /tmp/*linux.x86_64.tar.gz -C /tmp && chmod +x /tmp/flashplayer
Xvfb :1 -screen 0 960x540x24 & x11vnc -display :1 -nopw -forever & websockify --web=/usr/share/novnc/ 6080 localhost:5900 &
DISPLAY=:1 /tmp/flashplayer 5b.swf &
