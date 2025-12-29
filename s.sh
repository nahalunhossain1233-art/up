#!/bin/bash
echo "=== GhostMail Setup ==="

cd /var/www/html

# Remove default Apache page
[ -f index.html ] && sudo rm index.html

# Move files from gst if exists
if [ -d "gst" ]; then
    echo "Moving files from gst folder..."
    sudo mv gst/* .
    sudo mv gst/.* . 2>/dev/null || true
    sudo rmdir gst
fi

# Set permissions
sudo chown -R www-data:www-data .
sudo chmod -R 755 .
sudo chmod 644 *.php *.html

# Restart services
sudo systemctl restart mysql
sudo systemctl restart apache2

echo "Setup complete!"
echo "Access: http://69.164.245.208"
echo "Admin: http://69.164.245.208/login.php"
