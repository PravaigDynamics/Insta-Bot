# Instagram Bot - Simple Setup Guide

An easy-to-use Instagram automation bot that can like posts, leave comments, and engage with hashtags automatically.

## ⚠️ IMPORTANT WARNING

**This bot may get your Instagram account banned!**

- Instagram does NOT allow automation bots
- Your account can be permanently banned
- Use a TEST account, NEVER your main account
- The creators are NOT responsible if your account gets banned
- **You use this at your own risk!**

---

## What Does This Bot Do?

This bot can automatically:
- Like posts with specific hashtags (e.g., #fitness, #travel)
- Leave comments on posts
- Follow/unfollow accounts
- Work on a schedule (only during certain hours)
- Avoid getting caught with delays between actions

---

## Super Easy Setup (3 Steps!)

### Step 1: Install Python

1. Download Python from: https://www.python.org/downloads/
2. **IMPORTANT:** During installation, check the box "Add Python to PATH"
3. Click "Install Now"
4. Wait for installation to finish

### Step 2: Set Your Instagram Login

1. Find the file named `.env` in this folder
2. Open it with Notepad
3. Change these lines:
   ```
   INSTAGRAM_USERNAME=your_username_here
   INSTAGRAM_PASSWORD=your_password_here
   ```
   Replace with your actual Instagram username and password
4. Save the file

**Example:**
```
INSTAGRAM_USERNAME=my_test_account
INSTAGRAM_PASSWORD=MyPassword123
```

### Step 3: Run the Setup File

1. Find the file named `SETUP_AND_RUN.bat`
2. **Double-click it**
3. Wait for everything to install (this may take 2-3 minutes)
4. The bot will test your Instagram login

That's it! You're done!

---

## How to Use the Bot

### Test Login First
Double-click: `SETUP_AND_RUN.bat`

This will test if your Instagram login works.

### Like Posts by Hashtag

1. Open the file `START_BOT.bat` in Notepad
2. You'll see a line like this:
   ```
   venv\Scripts\python run_bot.py hashtag fitness --max 10
   ```
3. Change `fitness` to any hashtag you want (without the # symbol)
4. Change `10` to how many posts you want to like
5. Save and close
6. Double-click `START_BOT.bat`

**Examples:**
- Like 20 travel posts: `venv\Scripts\python run_bot.py hashtag travel --max 20`
- Like 5 food posts: `venv\Scripts\python run_bot.py hashtag food --max 5`

### Like AND Comment on Posts

Add `--comment` at the end:
```
venv\Scripts\python run_bot.py hashtag fitness --max 10 --comment
```

### Customize Comments

1. Open the file: `config/templates.json`
2. You'll see different categories with comments
3. Add or change comments as you like
4. Save the file

**Example:**
```json
{
  "fitness": [
    "Great workout!",
    "Keep it up!",
    "Amazing progress!"
  ],
  "food": [
    "Looks delicious!",
    "Yummy!",
    "I want to try this!"
  ]
}
```

---

## Safety Settings

To avoid getting banned, the bot has safety limits. You can change them in `config/settings.yaml`.

**Open the file and look for:**

```yaml
limits:
  max_likes_per_day: 50        # How many likes per day
  max_comments_per_day: 20     # How many comments per day
  min_delay_seconds: 30        # Wait time between actions (minimum)
  max_delay_seconds: 60        # Wait time between actions (maximum)
```

**Recommended Safe Limits:**
- New accounts: 20-30 likes, 10 comments per day
- Older accounts: 50 likes, 20 comments per day
- Always wait 30-60 seconds between actions

---

## Common Problems & Solutions

### "Python not found"
- You didn't check "Add Python to PATH" during installation
- Uninstall Python and reinstall with that option checked

### "Login failed"
- Check your username and password in the `.env` file
- Make sure you don't have 2-factor authentication enabled
- Try logging into Instagram on your phone/browser first

### "Action blocked" message
- Instagram detected automation
- Stop the bot immediately
- Wait 24 hours
- Lower your daily limits in `settings.yaml`

### Bot runs too fast
- Increase the delay times in `settings.yaml`
- Change `min_delay_seconds` to 45 or 60
- Change `max_delay_seconds` to 90 or 120

---

## Quick Reference

### Files You Need to Know:

- **SETUP_AND_RUN.bat** - First time setup and login test
- **START_BOT.bat** - Start the bot (edit this to change what it does)
- **.env** - Your Instagram username and password
- **config/settings.yaml** - Bot settings (limits, delays, etc.)
- **config/templates.json** - Comment templates

### What the Bot Can Do:

1. **Test login:**
   ```
   venv\Scripts\python run_bot.py login
   ```

2. **Like posts by hashtag:**
   ```
   venv\Scripts\python run_bot.py hashtag fitness --max 10
   ```

3. **Like and comment:**
   ```
   venv\Scripts\python run_bot.py hashtag fitness --max 10 --comment
   ```

4. **Check how many actions today:**
   ```
   venv\Scripts\python run_bot.py stats
   ```

5. **Test without actually doing anything:**
   ```
   venv\Scripts\python run_bot.py --dry-run hashtag fitness --max 10
   ```

---

## Tips for Staying Safe

1. **Always use a test account first** - Never risk your main account
2. **Start small** - Begin with 10-20 likes per day
3. **Be patient** - Don't increase limits too quickly
4. **Use realistic hours** - Don't run the bot at 3 AM
5. **Add variety** - Use different hashtags and comments
6. **Take breaks** - Don't run the bot every single day
7. **Watch for warnings** - If Instagram shows any warning, STOP immediately

---

## Need Help?

1. Read this guide again carefully
2. Check the "Common Problems" section above
3. Make sure you followed all steps exactly
4. Try with `--dry-run` first to test without actually doing anything

---

## Legal Stuff

- This is for educational purposes only
- Using bots violates Instagram's rules
- You could get banned
- We are not responsible for any bans or problems
- Use at your own risk

---

**Remember: Start slow, use a test account, and be careful!**
