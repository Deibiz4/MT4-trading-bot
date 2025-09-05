# Troubleshooting Guide
Common issues and their solutions.

## Signal Not Received

### Symptoms
- No logs in Expert Advisors tab
- Bot doesn't respond to signals

### Solutions
1. **Check WebRequest permissions:**
   - Tools > Options > Expert Advisors
   - Ensure `https://api.telegram.org` is in the allowed URLs

2. **Verify Bot Configuration:**
   - Double-check token and chat ID
   - Ensure bot is added to the group/channel
   - Test with browser: `https://api.telegram.org/bot<TOKEN>/getUpdates`

3. **Check Signal Format:**
   - Must contain "Buy" or "Sell"
   - Must have "SL:", "1:", "2:", "3:" patterns
   - Numbers must be in correct format

## Trade Not Executed

### Symptoms
- Signal received but no trade opened
- "Price out of range" messages

### Solutions
1. **Check Price Range:**
   - Current price must be between entry min/max
   - Adjust entry range in signal

2. **Check Account Status:**
   - Ensure sufficient margin
   - Verify AutoTrading is enabled (green button)
   - Check if trading is allowed for the symbol

3. **Broker Issues:**
   - Some brokers have minimum stop distance
   - Check if SL/TP are too close to current price

## HTTP Errors

### Error 400: Bad Request
- **Cause:** Invalid characters in message
- **Solution:** Avoid special characters in signals

### Error 401: Unauthorized
- **Cause:** Invalid bot token
- **Solution:** Verify token with BotFather

### Error 403: Forbidden
- **Cause:** Bot removed from group or no permissions
- **Solution:** Re-add bot to group with admin rights

## No Telegram Notifications

### Symptoms
- Trades execute but no Telegram messages

### Solutions
1. **Check HTTP Response:**
   - Look at Expert Advisors tab for HTTP status codes
   - Should show "HTTP: 200" for successful sends

2. **Message Format Issues:**
   - Special characters might cause problems
   - URLEncode function should handle most cases

3. **Bot Permissions:**
   - Ensure bot can send messages to the group
   - Check bot is not muted or restricted

## EA Stops Working

### Symptoms
- EA was working but suddenly stopped
- No response to new signals

### Solutions
1. **Restart EA:**
   - Remove EA from chart
   - Re-attach with correct settings

2. **Check MT4 Status:**
   - Ensure MT4 is connected to internet
   - Check if AutoTrading got disabled

3. **Clear Cache:**
   - Restart MetaTrader 4
   - Recompile EA in MetaEditor

## Performance Issues

### Symptoms
- Delayed signal processing
- High CPU usage

### Solutions
1. **Timer Settings:**
   - Default 5-second timer should be sufficient
   - Don't set too low (causes unnecessary requests)

2. **Network Issues:**
   - Check internet connection stability
   - Consider using VPS for trading

## Debug Mode

To enable detailed logging, add this to your EA:
```mql4
#define DEBUG_MODE true
void DebugPrint(string message) {
    if(DEBUG_MODE) {
        Print("DEBUG: " + message);
    }
}




Getting Help
If none of these solutions work:

Collect Information:

MT4 build number

Broker name

Error messages from Expert Advisors tab

Signal format you're using

Create GitHub Issue:

Include all collected information

Describe exact steps to reproduce

Expected vs actual behavior

Community Support:

Check existing GitHub issues

Join trading forums for additional help