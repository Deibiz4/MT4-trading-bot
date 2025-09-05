# MT4 Trading Bot
A MetaTrader 4 Expert Advisor (EA) that receives trading signals through Telegram and automatically executes trades with professional trailing stops management.

## 🚀 Features

- **Automatic signal reception** from Telegram bot
- **Multi-stage trailing stops management**: TP1 moves SL to breakeven, TP2 moves SL to TP1, TP3 closes the trade
- **Complete notifications**: Reports opening (with lot size), SL modifications, and closing (with real P&L)
- **Entry range validation**: Only trades if price is within specified range
- **Robust error handling**: Detailed logs and HTTP error management
- **Optimized URLEncode**: Prevents Telegram API 400 errors

## 📋 Requirements

- MetaTrader 4
- Telegram bot created with BotFather
- Chat ID of the channel/group to receive signals
- Allow WebRequest to `https://api.telegram.org` in MT4

## 🛠️ Installation

1. **Setup Telegram Bot:**
   - Create a bot with [@BotFather](https://t.me/botfather)
   - Get the bot token
   - Add the bot to your channel/group
   - Get the chat ID

2. **Configure MT4:**
   - Go to `Tools > Options > Expert Advisors`
   - Check "Allow automated trading"
   - Check "Allow WebRequest for listed URL"
   - Add: `https://api.telegram.org`

3. **Install the EA:**
   - Copy `BotTelegram.mq4` to `MQL4/Experts/` folder
   - Compile in MetaEditor
   - Drag to chart and configure parameters

## ⚙️ Configuration
```mql4
extern string TelegramToken = "YOUR_TOKEN_HERE";
extern string ChatID        = "YOUR_CHAT_ID_HERE";
extern double LotSize       = 0.10;
extern string TradeSymbol   = "XAUUSD";
📝 Signal Format
The bot recognizes signals in this format:

Buy 3550/3555 SL: 3545 1: 3560 2: 3565 3: 3570
Sell 3555/3550 SL: 3565 1: 3545 2: 3540 3: 3535
Where:

Buy/Sell: Trade type

3550/3555: Entry price range

SL: 3545: Initial Stop Loss

1: 3560: TP1 (moves SL to breakeven when reached)

2: 3565: TP2 (moves SL to TP1 when reached)

3: 3570: TP3 (closes trade when reached)

🎯 Trailing Stops Logic
Opening: Trade with initial SL and TP3 as the only automatic take profit

TP1 reached: SL moves to entry price (breakeven)

TP2 reached: SL moves to TP1

TP3 reached: Trade closes automatically by broker

📊 Notifications
On Opening:
BUY opened XAUUSD at 3558.45 | Lot size: 0.10 | SL:3545.00 | TP3:3570.00 | Ticket:123456
On SL Modification:
BUY TP1 reached - SL moved to BE: 3558.45
On Closing:
Position CLOSED | Ticket: 123456 | PROFIT: +$45.67
🔧 Customization
Lot Size: Modify LotSize to adjust position size

Symbol: Change TradeSymbol to trade other instruments

Timeframe: EA works on any timeframe

Multiple Signals: Processes only one signal at a time for safety

⚠️ Warnings
Automated trading: Use at your own risk

Risk management: Configure lot size properly according to your capital

Backtesting: Test on demo account before using on real account

Connection: Ensure stable internet connection to receive signals

🐛 Troubleshooting
HTTP 400 Error:
Verify token and chat ID are correct

Check bot has permissions in the chat

Not receiving signals:
Verify WebRequest is enabled

Check logs in "Experts" tab

Not executing trades:
Verify "AutoTrading" is enabled (green button)

Check sufficient margin is available

📄 License
This project is licensed under the MIT License. See the LICENSE file for details.

🤝 Contributing
Contributions are welcome! Please:

Fork the project

Create your feature branch (git checkout -b feature/AmazingFeature)

Commit your changes (git commit -m 'Add some AmazingFeature')

Push to the branch (git push origin feature/AmazingFeature)

Open a Pull Request

📞 Support
If you encounter any issues or have questions, please open an issue on GitHub.

⭐ Star the project
If you find this project useful, please give it a star!

🔗 Related Projects
https://core.telegram.org/bots/api

https://docs.mql4.com/