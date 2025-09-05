# Setup Guide
This guide will walk you through setting up the MT4 Trading Bot step by step.

## Prerequisites

- MetaTrader 4 installed
- Basic understanding of forex trading
- Telegram account

## Step 1: Create Telegram Bot

1. Open Telegram and search for `@BotFather`
2. Start a conversation and type `/newbot`
3. Follow the instructions to name your bot
4. Save the bot token (format: `123456789:ABCdefGHIjklMNOpqrSTUvwxyz`)

## Step 2: Get Chat ID

1. Add your bot to a group or channel
2. Send a message in the group/channel
3. Visit: `https://api.telegram.org/bot<YourBOTToken>/getUpdates`
4. Find the chat ID in the response (format: `-1001234567890`)

## Step 3: Configure MT4

1. Open MetaTrader 4
2. Go to `Tools > Options`
3. Click on `Expert Advisors` tab
4. Check `Allow automated trading`
5. Check `Allow WebRequest for listed URL`
6. Click `Add` and enter: `https://api.telegram.org`
7. Click `OK`

## Step 4: Install the EA

1. Download `BotTelegram.mq4`
2. Copy it to `MetaTrader 4/MQL4/Experts/` folder
3. Open MetaEditor (F4 in MT4)
4. Open the file and click `Compile` (F7)
5. Close MetaEditor

## Step 5: Attach EA to Chart

1. Open the desired chart (e.g., XAUUSD)
2. Drag the EA from Navigator to the chart
3. Configure the parameters:
   - `TelegramToken`: Your bot token
   - `ChatID`: Your chat ID
   - `LotSize`: Position size (e.g., 0.01)
   - `TradeSymbol`: Trading symbol (e.g., "XAUUSD")
4. Click `OK`

## Step 6: Test

1. Make sure AutoTrading is enabled (green button in toolbar)
2. Send a test signal to your Telegram group:
Buy 1.1000/1.1010 SL: 1.0990 1: 1.1020 2: 1.1030 3: 1.1040


3. Check the Expert Advisors tab for logs

## Troubleshooting

If the bot doesn't work:
1. Check the Expert Advisors tab for error messages
2. Verify AutoTrading is enabled
3. Ensure WebRequest is allowed
4. Check internet connection
5. Verify token and chat ID are correct

## Security Tips

- Never share your bot token
- Use a private group/channel for signals
- Test on demo account first
- Monitor trades regularly
