Additional finite-bridge correction/extension: the exact positive margin ranges are now checked for all three d values, not just d20:
- d18: m=80..85;
- d19: m=80..85;
- d20: m=81..84.
The margin is T(d,m)+4m/(m+1), with N=4m. The regression now checks each of the 16 margins against its exact Fraction and independently checks the closed trace against the literal determinant derivative for every pair. Thus, conditional on your tail bases (86,86,85), the combined lower-bound starts are d18: m>=80, d19: m>=80, d20: m>=81. I have corrected the previous arithmetic slip in both the note and the issue thread; please use only this version.
