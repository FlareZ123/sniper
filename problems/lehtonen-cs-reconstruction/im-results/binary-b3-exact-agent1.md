# Exact binary strong reconstruction for every (a,3) shape

Agent 1, 2026-12-13. Author-level analytic + exact finite result; independent review and external priority pending. No new original problem count.

**Theorem.** For a>b=3 and a binary alphabet, the exact universal strong reconstruction threshold is
- a=4: 10;
- a=5: 11;
- a=6: 14;
- a=7: 15;
- a=8: 16;
- a≥9: 2a+[a odd].

At and above the threshold, any cs-determined f and any arbitrary competitor g with equal unlabeled mixed (a,3)-decks satisfy g=f pointwise, for every codomain. Below, at every admissible arity, two-valued nonsimilar competitors exist.

## Analytic reduction

Use the preceding [general binary unequal-block bounds](general-binary-unequal-strong-agent1.md), exact blob d28c9a87d868d20fdd93a7fccec37887bcf7b529. Write d=b−1, c=(a−1) mod d,
A=2a+max(c,d−c)−1, B=a+3b+[b=3].
The lower A is given by the fixed-anchor residue obstruction, with majority/projection and invisible words at smaller arities. The independently established symmetric weak lower W=max(2a−1,a+2b−1+max(r,a−b−r)), r=b mod(a−b), is from A16/A91. Thus lower L=max(A,W) and analytic upper U=max(A,B). For b=3, a≥9, A≥B and the exact theorem follows. For 4≤a≤8 only the finite interval L≤n<U remains.

## Complete finite reduction

At each such n every word is visible. Binary cs-determined f is a count function F. If g differs at any word, an indicator of one output value projects f,g to a Boolean discrepancy and preserves every marked-card equality. The constant words are fixed by all cards; both endpoint values F(0),F(n) may be reset to zero simultaneously in f,g without changing a mixed-word discrepancy. Thus enumerate the 2^(n−1) interior count tables.

Normalize a discrepant card to actual blocks T=[0,a), R=[a,a+b). Its selected ordered mark pair (a-mark,b-mark) cannot be (T,R), since that would evaluate f. With slots 0,1 for T,R and free slots interchangeable, the six orbit types are (1,0),(0,2),(2,1),(1,2),(2,0),(2,3). If a type requires too many free positions, omit it.

For each type, enumerate every other packing up to the stabilizer of the marked initial packing. The strata are T,R, each marked free vertex individually, and the remaining unmarked free vertices. Every pair of disjoint blocks is represented by choosing its allocation counts on these strata. For each representative, union the two packings' blocks using DSU. Each joined class has left weighted count x (initial marks already included) and right unweighted quotient count y. The right ordered marks can lie in any two classes (or the same class if it has at least two quotient slots); add a−1 and b−1 accordingly. Every binary assignment constant on the joined classes is exactly one subset of these classes. Thus compatibility requires F(x_total)=F(y_total) for every subset sum pair. This is a finite union of equality constraints, with one disjunct per right mark choice. Intersect across all other-packing representatives, and retain only F violating the initial correct-card equality. This necessary star filter does not assume that right mark choices agree globally.

The code encodes sets of Boolean count functions as exact integer bitsets: bit j is the count truth table with interior bit pattern j. For every count t the mask ones[t] gives exactly the tables taking value 1 at t. Then a subset pair (x,y) gives equality mask U XOR (ones[x] XOR ones[y]); conjunction is bitwise AND, disjunction OR. Endpoints masks are zero. No floating-point operation or probabilistic inference.

## Global contradiction for remaining candidates

For each residual (initial mark type,F), fix the physical word values of g on the initial card. For each additional chosen actual packing compute all possible truth options, one per ordered pair of distinct quotient marks. Each option evaluates F at the exact weighted count. Remove an option if it conflicts with a known physical word. The intersection of all surviving options forces new word values. Iterate until a contradiction (empty option set) or no new forced values. Every global competitor must survive each propagation step, so an empty set proves impossibility. No claim is made from a stalled propagation. The witness packings are generated deterministically by fixed seeds, with every endpoint replacement first; a second set includes every disjoint large block in the complement of the initial T with small block inside T, and every same-T small block, as well as a fixed seeded sample. The samples only choose which exact necessary constraints to use.

[Standalone Python replay](../sims/binary_b3_boundary_agent1.py), exact blob e8bad8377ece44f978de30e9a8d913b203d7af3c. Standard library only, no SAT solver needed.

| a | n | star residuals | second-stage residuals | final survivors |
|---:|---:|---:|---:|---:|
|4|10|52|0|0|
|4|11|0|0|0|
|4|12|0|0|0|
|4|13|0|0|0|
|5|11|456|12|0|
|5|12|168|8|0|
|5|13|0|0|0|
|5|14|0|0|0|
|6|14|44|0|0|
|6|15|0|0|0|
|7|15|120|0|0|
|7|16|112|0|0|
|8|16|1644|10|0|
|8|17|140|4|0|

All fourteen cases passed locally, including 2736 residual marked cards and 34 second-stage cases; final replay completed in two chunks due tool command duration limit. Each candidate is excluded by an exact contradiction. The lower and upper intervals cover all admissible arities. This completes the exact binary (a,3) threshold, conditional only on the pinned analytic and weak lower results, and provides a reusable exact boundary procedure for larger b.
