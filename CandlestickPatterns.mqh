//+------------------------------------------------------------------+
//| CandlestickPatterns.mqh                                          |
//| Candlestick Pattern Detection Library                            |
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//| Detect Hammer Pattern                                            |
//+------------------------------------------------------------------+
bool DetectHammer(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    double body = MathAbs(c[index] - o[index]);
    double range = h[index] - l[index];
    double lower_wick = MathMin(c[index], o[index]) - l[index];
    double upper_wick = h[index] - MathMax(c[index], o[index]);

    if(range == 0) return false;

    // Hammer: small body at top, long lower wick
    if(body / range < 0.3 && lower_wick > body * 2 && upper_wick < body * 0.5)
    {
        pattern.name = "Hammer";
        pattern.signal = "BUY";
        pattern.is_bullish = true;
        pattern.strength = 3;
        pattern.price = l[index];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Shooting Star Pattern                                     |
//+------------------------------------------------------------------+
bool DetectShootingStar(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    double body = MathAbs(c[index] - o[index]);
    double range = h[index] - l[index];
    double lower_wick = MathMin(c[index], o[index]) - l[index];
    double upper_wick = h[index] - MathMax(c[index], o[index]);

    if(range == 0) return false;

    // Shooting Star: small body at bottom, long upper wick
    if(body / range < 0.3 && upper_wick > body * 2 && lower_wick < body * 0.5)
    {
        pattern.name = "Shooting Star";
        pattern.signal = "SELL";
        pattern.is_bullish = false;
        pattern.strength = 3;
        pattern.price = h[index];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Engulfing Pattern                                         |
//+------------------------------------------------------------------+
bool DetectEngulfing(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 1) return false;

    double body1 = MathAbs(c[index+1] - o[index+1]);
    double body2 = MathAbs(c[index] - o[index]);

    if(body1 == 0) return false;

    // Bullish Engulfing
    if(c[index+1] < o[index+1] && c[index] > o[index] &&
       body2 > body1 * 1.5 &&
       o[index] < c[index+1] && c[index] > o[index+1])
    {
        pattern.name = "Bullish Engulfing";
        pattern.signal = "BUY";
        pattern.is_bullish = true;
        pattern.strength = 4;
        pattern.price = o[index];
        return true;
    }

    // Bearish Engulfing
    if(c[index+1] > o[index+1] && c[index] < o[index] &&
       body2 > body1 * 1.5 &&
       o[index] > c[index+1] && c[index] < o[index+1])
    {
        pattern.name = "Bearish Engulfing";
        pattern.signal = "SELL";
        pattern.is_bullish = false;
        pattern.strength = 4;
        pattern.price = o[index];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Morning Star Pattern                                      |
//+------------------------------------------------------------------+
bool DetectMorningStar(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 2) return false;

    double body1 = MathAbs(c[index+2] - o[index+2]);
    double body2 = MathAbs(c[index+1] - o[index+1]);
    double body3 = MathAbs(c[index] - o[index]);

    // First candle: bearish
    // Second candle: small body (star)
    // Third candle: bullish
    if(c[index+2] < o[index+2] && body2 < body1 * 0.3 && c[index] > o[index] && body3 > body1 * 0.8)
    {
        pattern.name = "Morning Star";
        pattern.signal = "BUY";
        pattern.is_bullish = true;
        pattern.strength = 5;
        pattern.price = l[index+1];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Evening Star Pattern                                      |
//+------------------------------------------------------------------+
bool DetectEveningStar(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 2) return false;

    double body1 = MathAbs(c[index+2] - o[index+2]);
    double body2 = MathAbs(c[index+1] - o[index+1]);
    double body3 = MathAbs(c[index] - o[index]);

    // First candle: bullish
    // Second candle: small body (star)
    // Third candle: bearish
    if(c[index+2] > o[index+2] && body2 < body1 * 0.3 && c[index] < o[index] && body3 > body1 * 0.8)
    {
        pattern.name = "Evening Star";
        pattern.signal = "SELL";
        pattern.is_bullish = false;
        pattern.strength = 5;
        pattern.price = h[index+1];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Three White Soldiers Pattern                              |
//+------------------------------------------------------------------+
bool DetectThreeWhiteSoldiers(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 2) return false;

    // Three consecutive bullish candles
    if(c[index+2] > o[index+2] && c[index+1] > o[index+1] && c[index] > o[index] &&
       c[index+1] > c[index+2] && c[index] > c[index+1])
    {
        pattern.name = "Three White Soldiers";
        pattern.signal = "BUY";
        pattern.is_bullish = true;
        pattern.strength = 4;
        pattern.price = o[index+2];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Three Black Crows Pattern                                 |
//+------------------------------------------------------------------+
bool DetectThreeBlackCrows(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 2) return false;

    // Three consecutive bearish candles
    if(c[index+2] < o[index+2] && c[index+1] < o[index+1] && c[index] < o[index] &&
       c[index+1] < c[index+2] && c[index] < c[index+1])
    {
        pattern.name = "Three Black Crows";
        pattern.signal = "SELL";
        pattern.is_bullish = false;
        pattern.strength = 4;
        pattern.price = o[index+2];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Doji Pattern                                              |
//+------------------------------------------------------------------+
bool DetectDoji(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    double body = MathAbs(c[index] - o[index]);
    double range = h[index] - l[index];

    if(range == 0) return false;

    // Doji: very small body
    if(body / range < 0.1)
    {
        pattern.name = "Doji";
        pattern.signal = "NEUTRAL";
        pattern.is_bullish = (c[index] >= o[index]);
        pattern.strength = 2;
        pattern.price = c[index];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Marubozu Pattern                                          |
//+------------------------------------------------------------------+
bool DetectMarubozu(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    double body = MathAbs(c[index] - o[index]);
    double range = h[index] - l[index];

    if(range == 0) return false;

    // Marubozu: body is almost entire range
    if(body / range > 0.95)
    {
        if(c[index] > o[index])
        {
            pattern.name = "Bullish Marubozu";
            pattern.signal = "BUY";
            pattern.is_bullish = true;
            pattern.strength = 3;
            pattern.price = o[index];
        }
        else
        {
            pattern.name = "Bearish Marubozu";
            pattern.signal = "SELL";
            pattern.is_bullish = false;
            pattern.strength = 3;
            pattern.price = o[index];
        }
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
//| Detect Harami Pattern                                            |
//+------------------------------------------------------------------+
bool DetectHarami(int index, const double &o[], const double &h[], const double &l[], const double &c[], PatternInfo &pattern)
{
    if(index >= ArraySize(o) - 1) return false;

    double body1 = MathAbs(c[index+1] - o[index+1]);
    double body2 = MathAbs(c[index] - o[index]);

    if(body1 == 0) return false;

    // Bullish Harami
    if(c[index+1] < o[index+1] && c[index] > o[index] &&
       body2 < body1 * 0.5 &&
       o[index] > c[index+1] && c[index] < o[index+1])
    {
        pattern.name = "Bullish Harami";
        pattern.signal = "BUY";
        pattern.is_bullish = true;
        pattern.strength = 3;
        pattern.price = o[index];
        return true;
    }

    // Bearish Harami
    if(c[index+1] > o[index+1] && c[index] < o[index] &&
       body2 < body1 * 0.5 &&
       o[index] < c[index+1] && c[index] > o[index+1])
    {
        pattern.name = "Bearish Harami";
        pattern.signal = "SELL";
        pattern.is_bullish = false;
        pattern.strength = 3;
        pattern.price = o[index];
        return true;
    }

    return false;
}

//+------------------------------------------------------------------+
