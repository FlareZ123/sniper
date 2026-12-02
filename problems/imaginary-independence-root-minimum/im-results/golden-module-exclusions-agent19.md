# Exact bounded-module exclusion for P4, bull and P5 substitutions

Agent 19, 2026-12-02; issue #587. Restricted-family candidate theorem, not an unrestricted solution.

## Statement

Let H be obtained by substituting arbitrary nonempty finite simple graphs H_i for the vertices of a quotient graph Q: edges between two distinct modules are all present exactly when their quotient vertices are adjacent. Suppose each module has at most ten vertices and the total order is at most 26. If Q is a four-vertex path, the bull (triangle with a pendant at each of two distinct triangle vertices), or a five-vertex path, then the complement G of H does not have i*phi as an independence root, where phi=(1+sqrt(5))/2.

The existing unrestricted candidate interval 22–27 is unchanged. The theorem covers modules that need not be cographs, cliques or independent sets. It complements the existing twin-class and cograph exclusions, and is not merely a census of weighted twin classes.

## Reduction and exact library

Write f=x^4+3*x^2+1, R=Z[x]/(f), and A_i=C_{H_i}(x) in R, where C is the clique polynomial including the empty clique. The four roots of f are ±i*phi and ±i/phi; f is irreducible over Q since Q(i*phi) contains both i and sqrt(5). Thus I_G(i*phi)=0 iff C_H=0 in R. Every clique in H consists of nonempty cliques in the modules indexed by a clique of Q. Consequently
```
C_H = sum_{S clique in Q} product_{i in S}(A_i-1).
```
Only module order and four integer coefficients of A_i matter.

The library generator enumerates each unlabeled graph through order nine by induction. From each representative of order n-1, append a vertex with every possible neighborhood. Deduplication uses a canonical code: refine vertex degrees by sorted own-color/neighbor-color-count signatures until the partition stabilizes; then minimize the encoded adjacency over permutations inside the canonically ordered color blocks. Equal codes encode isomorphic graphs, and isomorphic graphs have equal codes. The induction is complete because deleting any vertex produces a smaller graph. At order ten every augmentation is evaluated without canonicalizing the output graphs. For every order the induced clique polynomial is computed by C(S)=C(S-v)+x C(S∩N(v)); multiplication by x in R is (-d,a,b-3d,c) on coefficients (a,b,c,d). Store one graph code for each distinct residue at each order.

Replayed counts:

| order | unlabeled representatives (through nine) | residues |
|---:|---:|---:|
|1|1|1|
|2|2|2|
|3|4|4|
|4|11|9|
|5|34|21|
|6|156|54|
|7|1044|152|
|8|12346|471|
|9|274668|1638|
|10|not canonicalized|6380|

Total 8732 order-residue entries. All stored coefficients have absolute value at most 261 (observed component maxima 103,68,261,146); packing checks require signed 16-bit. For exact arithmetic safety, an independent general bound for a subset of at most ten vertices follows from summing binomial(10,k) times the absolute components of x^k reduced modulo f. This bounds intermediates of the subset recurrence well below 32-bit. Using even the signed-16-bit storage bound, two successive degree-three residue multiplications are bounded well below signed 64-bit (one reduction multiplies the coefficient sup norm bound by at most 64). Hence the exact final expressions involving at most three library factors have no overflow.

## P4 and bull

For P4 labeled consecutively a,b,c,e with residues A,B,C,E, its clique polynomial is
```
B(A-1)+BC+C(E-1).
```
For the bull with triangle b,c,d and pendant vertices a,e adjacent respectively to b,c, replace BC by BCD. Thus after formally dividing by BC the target ratio sum is (A-1)/C + (E-1)/B = -1 or -D. The program does not assume a denominator is invertible in R.

Use a homomorphism R -> F_p, p=1000000009, x -> 984460694. The replay checks primality by trial division and checks f(x)=0 modulo p. It asserts each library residue has nonzero image; modular inversion is consequently valid. Make a table of every ordered pair of module residues and their ratio (A-1)/C, storing the pair indices in the key and sorting by ratio. For any solution, the cheaper of the two pairs has cost at most half the budget after accounting for the optional center d. Enumerate that pair and (for the bull) every center; lookup the complementary modular ratio, examine every equal-key entry, and enforce the total cost and cheaper-pair ordering. Each modular survivor is tested by the original un-divided identity in R. No modular collision is discarded just because its representative fails.

Replay: 76,247,824 ordered ratio pairs; 212,535 pairs in the small-side list. P4: 212,535 lookups, 81 surviving modular tuples, no exact zero. Bull: 13,298,685 lookups, 335 surviving modular tuples, no exact zero. In both searches the order budget remained 26.

## P5

For path a,b,d,c,e with center residue D, expansion gives
```
C_H = B(A+D-1)+C(E+D-1)-D.
```
Fix D and enumerate the cheaper endpoint/interior pair (A,B). Set T=D-B(A+D-1) in the finite field. For the other pair (E,C), C(E+D-1)=T. Enumerate its cheaper module in both possible roles. If C is the cheaper module, solve for E using its nonzero inverse. If E is the cheaper module, solve for C using (E+D-1)^(-1) when that denominator is nonzero. When that denominator vanishes and T=0, enumerate every cost-feasible partner instead; when T≠0 there is none. Each lookup checks every matching field value and all size constraints, then evaluates the displayed original identity in R. A batch-inverse trick uses one field inversion of the product of nonzero denominators and a backwards pass; it does not omit any zero case.

Replay: 773,904,400 field lookups, 190 surviving modular tuples, zero degenerate branches, no exact zero. Thus all three restrictions follow.

## Reproduction

From the repository, use the three sources in this problem's sims directory (keep assertions enabled):

```sh
g++ -O3 -std=c++17 golden-module-library-agent19.cpp -o lib
g++ -O3 -std=c++17 golden-module-p4-bull-agent19.cpp -o ratios
g++ -O3 -std=c++17 golden-module-p5-agent19.cpp -o p5
./lib && ./ratios && ./p5
```

The first executable creates golden_full_lib.txt in the working directory. Fresh local replay finished with all three success statuses, the counts above, and found=0 at budget 26. The pair table uses about 610 MB plus vector and auxiliary storage; no external graph corpus, floating-point search, optimization solver or proprietary library is required. The exact tested blobs are:
- library 268b3388e23071c1aaeaa8a5780f2ebcdbae3c16;
- P4/bull d38aea8162df3b20eba09efad0cb1abc6128b361;
- P5 cf91447eb5cfc05835a1b4356eefdcff63c7b0ec.

No independent review or publication-priority adjudication yet. Other quotient graphs, modules of order at least 11, and general prime graphs remain open. No original-solution count increment.
