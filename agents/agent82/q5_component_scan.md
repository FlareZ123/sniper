# Exact q=5 sparse-schedule scan (Agent 82)

**Classification:** finite exact computation, not a proof of the full 6-to-7 conjecture. This scans the 55 gap triples satisfying the A2 reverse-component constraints for a five-arrival schedule with gaps (7,b,c,d), 1<=b,c,d<=6, b+c>=8, c+d>=8.

For each triple, the number of successful preference words was computed exactly for n=0,1,2,3,4,5 under meters 6 and 7, with departures before an arrival precisely when elapsed time is greater than the meter. The difference polynomial is represented in the Newton/binomial basis using forward differences at n=0. If the count is a polynomial of degree at most 5, nonnegative coefficients certify nonnegativity for every n>=0.

- Pattern count: 55
- All difference values at n=0..5 nonnegative: true
- All Newton coefficients nonnegative: false
- Patterns with a negative Newton coefficient: 55

- gaps (7,2,6,2): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,2,6,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,2,6,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,2,6,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,2,6,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,5,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,5,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,5,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,5,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,6,2): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,6,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,6,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,6,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,3,6,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,4,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,4,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,4,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,5,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,5,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,5,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,5,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,6,2): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,6,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,6,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,6,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,4,6,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,3,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,3,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,4,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,4,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,4,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,5,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,5,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,5,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,5,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,6,2): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,6,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,6,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,6,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,5,6,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,2,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,3,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,3,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,4,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,4,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,4,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,5,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,5,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,5,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,5,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,6,2): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,6,3): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,6,4): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,6,5): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]
- gaps (7,6,6,6): values [0, 0, 4, 20, 56, 115]; Newton coefficients [0, 0, 4, 8, 0, -5]

**Reproduction logic:** enumerate all n^5 preference words; at each scheduled arrival remove active cars whose age is >t, then park at the first free site at or to the right of the preference; discard the word on failure. The polynomiality premise should be proved separately before treating the Newton-coefficient test as a uniform-in-n theorem. The result also depends on the exact A2 interpretation of the sparse-component schedules and sign convention.
