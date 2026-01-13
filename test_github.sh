#!/data/data/com.termux/files/usr/bin/bash

echo "🔐 Testing GitHub SSH connection..."
echo ""

# Hiển thị key
echo "📋 Your SSH Public Key:"
echo "════════════════════════════════════════"
cat ~/.ssh/id_ed25519.pub
echo "════════════════════════════════════════"
echo ""

# Test connection
echo "🔄 Testing connection to GitHub..."
ssh -T git@github.com

if [ $? -eq 0 ]; then
    echo "✅ SSH connection successful!"
    echo "🚀 Ready to push to GitHub!"
else
    echo "❌ SSH connection failed!"
    echo "ℹ️  Make sure you've added the key above to GitHub"
fi
