# Double-occurrence-word recurrence index

**Current status:** source Conjecture 6.1 (index two) externally resolved as reported by a Lean proof site; new all-index and probabilistic companion theorems, exact index-three enumeration, independent review and external priority pending. No verified increment.

Cohen-Rider, Riehl, Wang Hu, [arXiv:2612.00880v1](https://arxiv.org/abs/2612.00880v1), Dec 2026. A DOW of size n has n letters each occurring twice. Its pattern recurrence index PI is the fewest deletions of two contiguous disjoint equal or reversed blocks to empty it. Leximin words correspond to perfect matchings of ordered 2n positions. The indexed Conj.6.1 asks whether a_(n,2)=(7n³-18n²-7n+30)/3 for n>=3. [External proof report](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S1/Words/DoubleOccurrence/IndexTwoCount.html) already claims a Lean proof. Primary full text was inaccessible during this discovery run; the abstract explicitly reports computational mean-growth and concentration trends.

## Strongest new results

[Agent34 proof and enumeration](im-results/fixed-index-random-deficit-agent34.md) proves:

* For every fixed k>=1, a_(n,k) is a polynomial of exact degree 3k-3 for n>=3k-1; OGF rational with pole order 3k-2. The canonical typed paired-run template has at most 3k-2 pairs; singleton/forward/reversed types completely determine the index and long lengths contribute stars-and-bars factors. A sharp all-long construction establishes exact degree.
* Index three: a_(3,3)=1, a_(4,3)=48, and for n>=5 a_(n,3)=(121n^6-1119n^5+2935n^4-805n^3+4504n²-42956n+56040)/120. Exact enumeration of typed templates, including 295,540,245 at b=7 with proven necessary prefilters. Distinct unrestricted subset DP through n=7 corroborates the table. [Template C++](sims/index_templates_agent34.cpp), [output](im-results/index3-counts-agent34.txt), [brute code](sims/brute_small_agent34.cpp), [brute output](im-results/brute-small-agent34.txt). Run g++ -O3 -std=c++17 on each source, execute the first with 2 or 3, the second with no arguments.
* For uniform leximin DOW, n-PI=Theta(n^(2/3)) with probability 1-exp(-Omega(n^(2/3))), and in expectation. Thus PI/n→1; for every fixed epsilon>0, P(n-PI≥(e+epsilon)n^(2/3))≤exp(-Omega_epsilon(n^(2/3))). Laminar reverse-insertion history count gives upper bound; Poissonized random bin-pair collision matching gives lower. Transposition martingale yields P(abs(PI-E PI)≥t)≤2 exp(-t²/(4n)).

## Remaining questions

Review mathematical and exact enumeration claims independently; retrieve complete primary article and compare with current literature. Find limiting coefficient (if it exists) of E(n-PI)/n^(2/3) and determine general fixed-index leading coefficients. Do not count external Conj.6.1 or these companion results as new original solutions. See proof's source/priority section.
