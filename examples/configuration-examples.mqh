// Configuration Examples for MT4 Trading Bot
// Example 1: Conservative Gold Trading
extern string TelegramToken = "YOUR_TOKEN_HERE";
extern string ChatID        = "YOUR_CHAT_ID_HERE";
extern double LotSize       = 0.01;  // Small position size
extern string TradeSymbol   = "XAUUSD";

// Example 2: Aggressive Forex Trading
extern string TelegramToken = "YOUR_TOKEN_HERE";
extern string ChatID        = "YOUR_CHAT_ID_HERE";
extern double LotSize       = 0.10;  // Larger position size
extern string TradeSymbol   = "EURUSD";

// Example 3: Multiple Symbol Configuration (Manual switching)
// Change TradeSymbol parameter based on signals received
// Supported symbols: XAUUSD, EURUSD, GBPUSD, USDJPY, etc.

// Risk Management Examples:
// - Micro account: LotSize = 0.01
// - Mini account: LotSize = 0.10  
// - Standard account: LotSize = 1.00

// Symbol-specific considerations:
// - XAUUSD: Higher volatility, use smaller lots
// - Major pairs: More stable, can use larger lots
// - Exotic pairs: Check spread and availability

// Broker-specific notes:
// - ECN brokers: May require different lot sizes
// - Some brokers: Minimum lot size restrictions
// - Always test on demo first