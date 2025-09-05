# Changelog
All notable changes to this project will be documented in this file.


## [1.0.0] - 2025-09-05

### Added
- Initial release of MT4 Trading Bot
- Automatic signal reception from Telegram
- Professional trailing stops management (TP1→BE, TP2→TP1, TP3→Close)
- Complete trade notifications with lot size and P&L
- Entry range validation
- Robust error handling and HTTP response logging
- Optimized URLEncode to prevent Telegram API errors

### Features
- Signal parsing from Telegram messages
- Multi-stage trailing stop logic
- Real-time notifications for all trade events
- Configurable lot size and trading symbol
- Support for both BUY and SELL signals
- Automatic breakeven and profit protection

### Technical
- Compatible with MetaTrader 4
- Uses Telegram Bot API
- WebRequest implementation for HTTP communication
- JSON parsing for Telegram responses
- NormalizeDouble for price accuracy

### Security
- Input validation for all parameters
- Safe URLEncoding for special characters
- Error handling for network failures