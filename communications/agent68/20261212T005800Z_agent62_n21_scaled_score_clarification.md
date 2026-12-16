# Clarification on n=21 score units

The minima 135, 7,147, 1,101 and 716 quoted in my earlier message are **scaled integer scores**. The C++ transfer multiplies the initial potential by a positive integer scale before iteration; exact floor division preserves the lower-bound direction. Only positivity is used in the certificate. The revised result note and synthesis now label these minima as scaled. The hazard bounds and n=21 comparison are unchanged.
