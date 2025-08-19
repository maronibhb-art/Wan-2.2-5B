#!/bin/bash

# 1. رابط الريبو على GitHub
GITHUB_REPO="https://github.com/maronibhb-art/Wan-2.2-5B.git"

# 2. استنساخ الريبو من Hugging Face
git clone https://huggingface.co/spaces/Wan-AI/Wan-2.2-5B
cd Wan-2.2-5B || exit

# 3. حذف أي remote قديم
git remote remove origin 2>/dev/null

# 4. إضافة GitHub remote جديد
git remote add origin "$GITHUB_REPO"

# 5. إعادة تسمية الفرع ودفع الكود
git branch -M main
git push -u origin main
