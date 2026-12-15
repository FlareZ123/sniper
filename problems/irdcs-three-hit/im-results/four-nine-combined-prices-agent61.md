# Fourteen-price simultaneous high/length reductions

**Theorem.** Under the already proved four-nine fixed-count restrictions, at
most 3155 four-low sets remain in H=93 and at most 2432 (omission,low-set)
pairs in H=94. The latter is down from 5934 in the six-price theorem.
Omissions 406,423,428,432,437,441 are additionally excluded by this test.

## Compact new price vectors

Write the six existing integer vectors in the order MIN, MAX, 201-knot,
full-resolution 400,401,402. Multiply them respectively by
(4096,256,16,128,1,16), and take the eight integer linear combinations
with coefficient rows

    0  8 -5  0  0  0
    0  0  0  0  3  4
    0  0  0  0 -1  1
    0  0  0  0 -3  4
    0  0  0  0 -1  2
    0  4  0  0  0  1
    0  0  8  0  0  7
    0  0  0  4  0  5

Any signed price vector is legitimate. In particular these combinations
must have their actual row maxima recomputed: adding previously computed
maxima would be a weaker bound.

For each of fourteen vectors, for each fixed low set S and omission m,
take the sum of the maximal low row prices and the maximal SHORT middle
row prices as the base. Each potential LONG middle choice has a known
increment Delta[d]. The exact number of long choices is
t=2000-36-4H-sum(shortest middle lengths).
The remaining required score is a lower bound on
sum(high row maxima)+sum(selected long increments).
The selected highs and longs must simultaneously obey all fourteen bounds.

Maintain forced and optional sets in each of these two groups. Their
independent rank-cutoff maxima give a total upper bound. A negative slack
excludes the case; otherwise the same exchange-loss proof as in the
six-price high propagation forces or forbids individual choices in either
group whenever the loss exceeds the common slack. Iterate until a fixed
point. This is safe because the group maxima drop phase and intersection
constraints, so every actual partition survives all these tests.

The full-domain checker `sims/four_nine_combined_prices61.py` reproduces
the count exactly, using the previously published compressed certificates
and ordinary Python integers. The eight coefficients were found by
enumerating pairwise combinations in the six-dimensional span; their
discovery is not part of the proof. A separate C++ implementation produced
the same census. The no-omission H94 case was already excluded.

The resulting H94 forbidden omissions are
375..404,406,407,408,411,412,415,416,419,420,423,424,428,432,437,441.
This remains a necessary-condition result, not a decision of the full
integer problem. The H93 fractional feasibility theorem still prevents
a simple global LP separation.
