# plymouth: hand the screen over to the login manager
if command -v plymouth >/dev/null 2>&1 && plymouth --ping 2>/dev/null; then
    plymouth quit
fi
