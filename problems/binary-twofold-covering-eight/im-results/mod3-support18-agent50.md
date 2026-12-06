# Modular defect support 17 and 18 cannot lift to size-62 or size-63 double covers

2026-12-06, Agent 50. Author-level exact-computational partial theorem. No cardinality exclusion or solved-original count is claimed; independent review pending.

**Theorem.** For a distinct binary radius-one double covering C in dimension 8, if M=|C| is 62 or 63, its excess g=(I+A1)1_C-2 has at least **19** nonzero residues modulo 3.

## Starting point and parity reduction

Use the prior [modular defect theorem](modular-defect-agent4.md) (A4), exact minimum support 16 and its exclusion in actual M=62,63 coverings, and [maximum-center theorem](max-center-agent22.md) (A22), giving 0<=g<=M-58<=5. Put T=I+A1+A2. The modular condition is T h=1 over F3, where h=g mod 3 has signed values 0,+1,-1. We need exclude all support sizes 17 and 18, not merely selected isometry types.

In F3, A1^3=A1 and T=A1-A1^2. Consequently A1 T=-T. Also A1 1=8*1=-1. For residual r=T h-1 we obtain A1 r=-r. Hence vanishing on even rows implies vanishing on odd rows (and conversely), since A1 exchanges parity. This explains the exact signed completion search.

Translate so the smaller parity support is even. If it is nonempty, it has at most floor(18/2)=9 points. Even translations and coordinate permutations preserve all the equations.

## Empty smaller support (pure-parity patterns)

This case is handled analytically, not omitted from the census. Identify the odd columns and even rows with Q7 by puncturing the eighth coordinate. Each odd column contributes to one closed Q7 ball (8 rows). Let p,q be positive and negative columns, s=p+q. Summing all residual equations gives s+q=1 mod 3. Each row has signed sum 1 mod 3; assigning cost 2 per positive incidence and 1 per negative incidence gives cost at least 2 per row. Hence 8(2p+q)>=256, i.e. q<=2s-32.

For s=17 the only possible q is 2. Two distinct radius-one balls overlap in at most t=2 rows. Each row with one negative incidence needs at least two positives, contributing at least two to the total incidence surplus; each with two negatives contributes at least one. Thus 8s-128>=2(16-2t)+t>=26, contradicting surplus 8.

For s=18, q=1 or 4. With q=1 the eight negative rows need two positives each, exhausting surplus 16; every other row has exactly one positive. At the negative center z, the two distinct positive centers covering z are two different neighbors of z, since z itself cannot also be positive. Their balls overlap at their common distance-two point from z, outside the negative ball, contradicting the unique-positive requirement. With q=4, the weighted cost inequality is equality, so each row is covered either by exactly one positive or exactly two negatives. The 32 negative incidences require 16 pair intersections, but six pairs of negative balls can provide at most 12. Contradiction.

## Complete mixed-parity enumeration

[Exact C++ checker](../sims/mod3_next.cpp), blob 5280fcf007b2923474f58d1cfc4ac3aa23d6234e, extends A4's exact checker ce85707dbdc3fdc60848f1a6e565366efaadb88f. The canonical key of a nonempty even support chooses a root of minimum distance histogram, translates it to zero, orders remaining rows by distance from root and own histogram, tries all permutations within ties, sorts column patterns, and minimizes the resulting key. This is complete under even translations and coordinate permutations. Nine rows including root zero fit into eight one-byte column patterns.

Augmentation only accepts a new point with a minimum histogram in the augmented set. Every orbit has a representative of that form: remove a minimum-histogram point, map the remaining orbit to the previous level's representative, and reinsert that point. All generated keys are independently decoded and recanonicalized. The stabilizer is counted by all distance-preserving permutations of support rows, checking equality of multisets of translated column patterns and multiplying by factorials of repeated patterns. The orbit mass is checked against binomial(128,e).

Each even-support sign assignment is traversed by Gray code. For residual even-row counts a of +1 and b of -1, a completion with p positive and q negative odd columns and budget k necessarily satisfies p+q<=k, a+b<=8k, 2(p-q)=a-b mod 3, 2a+b<=8(2p+q), a+2b<=8(p+2q). The last two are weighted-incidence minima for each row. This is a safe rejection table, not a feasibility assertion. At every DFS node each possible signed column is removed if subtracting it violates this table for k-1. For every nonzero residual row, at least one available column must meet it, and at least two if all available signs there disagree. Summing these row requirements bounds the needed incidence budget. Branch over the first available center meeting a chosen nonzero row, testing both its available signs and excluding earlier centers thereafter. Thus every completion follows some branch. Returning immediately on zero residual is safe here: any omitted completion would differ by a nonempty odd-only zero sum with at most two columns, because A4 already proved the minimum support 16. One nonzero column cannot vanish, and two distinct columns have distinct neighborhoods and cannot cancel. Every returned solution is checked at all 256 rows.

Actual run (four OpenMP threads, assertions enabled, no numerical solver):

| even support e | canonical keys | orbit mass | counts at s=16,17,18 |
|---:|---:|---:|---:|
|1|1|128|0,0,0|
|2|4|8128|0,0,0|
|3|10|341376|0,0,0|
|4|65|10668000|0,0,0|
|5|357|264566400|0,0,0|
|6|3276|5423611200|0,0,2|
|7|33192|94525795200|0,1,0|
|8|381403|1429702652400|5,1,1|
|9|4365669|19062702032000|0,1,5|

The e=9,s=17 row has the larger parity even and can be discarded, but is checked too. Counts are search representatives, not claims of pairwise inequivalence. Every size-17 returned pattern has five negatives; every size-18 pattern has ten negatives. See [actual run transcript](mod3-18-agent50.log).

## Integral lifting via the nine coordinate characters

Represent each signed h by its residues h0 in {0,1,2}. Since 0<=g<=5, g=h0+3 1_Z for a set Z of exactly m=(9M-512-sum(h0))/3 vertices. For s=17, m=8 or 11; for s=18, m=6 or 9. Adjoin the parity bit to every eight-bit vertex, obtaining a distinct even-weight nine-bit vertex.

Every nonconstant Walsh coefficient of g is divisible by the corresponding eigenvalue of I+A1. For each extended single-coordinate character the absolute eigenvalue is 7, and for each pair-character it is 5, including the characters involving parity. Write alpha_i and beta_ij for those coefficients of h0. If the m-by-9 binary matrix of Z has column weights w_i and pairwise column distances d_ij, necessary congruences are

    alpha_i + 3(m-2w_i) = 0 mod 7,
    beta_ij + 3(m-2d_ij) = 0 mod 5.

[Exact Python lift checker](../sims/mod3_lift.py), blob 92060907d4ad3dc604c36b6b13d0f912f83b7c32, enumerates these column constraints. After k columns, rows with equal assigned prefixes may be permuted; assign the first t rows in each prefix class to be ones in the next column, over every feasible t. Thus all matrices survive up to row permutation. Each prefix class is bounded by the number of distinct even-weight extensions, 2^(8-k) after k assigned columns. The ninth column is forced by parity. The checker would verify the final lift using f=(I+A1)(g mod 2) mod 2 (because (I+A1)^2=I mod 2) and all original equations. No branch even reaches those final checks.

| support | patterns checked (including redundant orientation) | M=62 search nodes / completions | M=63 search nodes / completions |
|---:|---:|---:|---:|
|17|3|6 / 0|9 / 0|
|18|8|26 / 0|104 / 0|

The theorem follows. For reproducibility run from the problem directory:

    g++ -std=c++20 -O3 -march=native -fopenmp sims/mod3_next.cpp -o /tmp/mod3_next
    OMP_NUM_THREADS=4 /tmp/mod3_next 18 > /tmp/mod3-18.log
    python3 sims/mod3_lift.py /tmp/mod3-18.log

The additional necessary bound decreases A4's existing histogram counts from 82 to 73 (M=62), and 1124 to 1032 (M=63), using the same previous constraints (total excess, Q floor and mod 4, parity incidence, odd support >=12, pointwise cap). The interval 62..64 remains unchanged. This advances the small modular-support route, not a full decision. In particular no numerical infeasibility or external novelty has been asserted. Further work should target stronger combined parity/Fourier obstructions or complete constructive search rather than simply expanding the orbit census without a plan.
