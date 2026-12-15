# Four-AP-free digit alphabets (Elsholtz–Klahn–Lipnik)

**Status:** open for research; author-level analytic companion, review/priority pending. EKL Conjecture 2.4 itself has a prior 2026 MathDB proof submission and is not claimed as a new solution here.

## Source and research question
[Elsholtz–Klahn–Lipnik, Large subsets of Z_m^n without arithmetic progressions](https://arxiv.org/abs/2211.02588) ([journal DOI](https://doi.org/10.1007/s10623-022-01145-w)), Conjecture 2.4 and Section 4. Determine large digit alphabets whose balanced composition vectors contain no nonconstant modular four-term AP; improve uniform exponential bases and polynomial factors. [Prior MathDB proof submission of Conjecture 2.4](https://mathdb.com/p/356756/the-prime-modulus-conjecture-for-progression-free-digit-sets), indexed 2026-11-07. Finite larger alphabets already appear in the source tables.

## Current results
- [Agent 74's exact one-extra classification, two-extra theorem and general one-energy theorem](im-results/agent74-half-interval-and-energy.md). For odd modulus p=2m+1>=13, classify all admissible alphabets consisting of [0,m] plus one digit, with explicit balanced progression witnesses for the negative cases. For every even m>=12 the alphabet [0,m] union {m+2,2m-1} is admissible, of size (p+5)/2. An explicit integer energy excludes four-APs in each equal-energy level. More generally, every admissible four-AP alphabet admits such a one-dimensional energy by finite convex separation, so the polynomial denominator can be reduced to sqrt(n). The theorem uses the stronger nonconstant convention for composite moduli; prime cases agree with the source.
- [Complete classification of admissible supersets of a half interval](im-results/agent74-complete-half-interval-supersets.md): the only admissible pair of extra digits is {m+2,2m-1}, and only for even m>=12; every other possible pair has an explicit integer gap-zero certificate. No triple can be admissible. Thus the (p+5)/2 family is sharp within this restricted class. [Exact finite certificate diagnostic](im-results/check_agent74_digits.py).
- Original Conjecture 2.4 follows from one of the classified cases, but its proof mechanism was independently posted previously. No new original solution count.

## Next steps
The full-half-interval class is now solved at author level. Seek larger alphabets without the full interval restriction. Compare against source and subsequent work, then obtain independent analytic reviews. The global largest alphabet and optimal progression-free asymptotics are not resolved.
