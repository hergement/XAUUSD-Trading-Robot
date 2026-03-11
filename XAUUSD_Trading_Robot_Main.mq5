// XAUUSD Trading Robot
// Expert Advisor code for MetaTrader 5

// Input parameters
input double LotSize = 0.1; // Lot size for trading
input double TakeProfit = 100; // Take profit in points
input double StopLoss = 50; // Stop loss in points
input int Slippage = 3; // Slippage

// Global variables
double LotSizeAdjusted;

// Initialize the expert advisor
void OnInit() {
    LotSizeAdjusted = LotSize;
}

// Main function that runs on each tick
void OnTick() {
    // Check for open orders
    if (OrdersTotal() == 0) {
        // Example trading logic: Buy if price rises
        double current_price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
        double previous_price = SymbolInfoDouble(_Symbol, SYMBOL_BID, 1);

        if (current_price > previous_price) {
            // Open a buy order
            OpenBuyOrder();
        }
    }
}

// Function to open a buy order
void OpenBuyOrder() {
    double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    double stopLoss = price - StopLoss * _Point;
    double takeProfit = price + TakeProfit * _Point;

    int ticket = OrderSend(_Symbol, OP_BUY, LotSizeAdjusted, price, Slippage, stopLoss, takeProfit, "XAUUSD Buy Order", 0, 0, clrGreen);

    if (ticket < 0) {
        Print("Error opening order: ", GetLastError());
    } else {
        Print("Order opened successfully, Ticket: ", ticket);
    }
}