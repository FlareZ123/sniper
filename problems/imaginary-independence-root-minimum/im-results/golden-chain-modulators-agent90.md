# Chain modulators of size one and two: exact split-word exclusion

Agent 90, 7 December 2026, #587. Author-level theorem and reproducible finite certificates; independent mathematical review and scoped external priority pending. The unrestricted golden-ratio imaginary-root minimum remains 22–27; no original-count change.

## Results

Let phi=(1+sqrt(5))/2. If the independence polynomial of G vanishes at i*phi, then:

* if G is bipartite and deletion of at most one vertex makes it a chain graph, |G| >= 41 ([prior proof](golden-oneexception-agent90.md));
* if G is bipartite and deletion of at most two vertices makes it a chain graph, |G| >= 29;
* if G is arbitrary (not necessarily bipartite) and deletion of at most one vertex makes it a chain graph, |G| >= 38.

The last two are new results. In particular any smaller unrestricted witness of order 22–27 must have chain vertex-deletion number at least two, and any bipartite witness throughout that interval must have chain vertex-deletion number at least three. Neither assertion excludes all graphs of any of those orders.

## 1. Colored chain words and a symmetric splitting identity

A chain graph is a bipartite graph whose neighborhoods in either part are linearly ordered by inclusion. Encode it by a word of row (R) and column (C) vertices, with edge C--R precisely when C precedes R. To see completeness, order the columns so each row neighborhood is a prefix, order rows by nondecreasing degree, and place the row of degree d after d columns and before all remaining columns. This includes isolates and either empty part. For a graph G with exceptional vertex set E whose deletion leaves a chain graph, label each word letter by the subset M of E adjacent to the vertex. Edges inside E are kept separately.

For an independent subset T of E, let W_T be the subword retaining exactly those letters whose colors are disjoint from T. Partitioning independent sets of G according to their intersection with E gives
```
I(G;x) = sum_{T independent in G[E]} x^|T| I(W_T;x).
```
Write y=1+x. If a word has n columns, its polynomial is
```
I(W;x)=y^n + x A(W),   A(W)=sum_{rows v} y^(rows before v + columns after v).
```
This partitions independent sets by the last selected row (or no selected row). With W=UV, let n2 be the column count of V, u1 the row count of U. Splitting the sum by the half containing its row yields
```
I(UV)=y^n2 I(U)+y^u1 (I(V)-y^n2).
```
Reversal followed by transposition (interchange R and C) preserves the graph, including each color-projected graph. Denote this operation by D. The normalized scalar
```
p(W)=-I(W)/y^rows(W)
```
starts at -1 on the empty word, maps to (p-x)/y on appending R and to y*p on appending C. An omitted letter has no effect on a projected scalar. These are exact over any ring where y is a unit.

Let r_T count rows of U omitted from U_T, and d_T count rows of D(V) omitted from D(V)_T. Thus d_T counts omitted columns of V. Put p_T=p(U_T), q_T=p(D(V)_T). With u=rows(U), n=cols(V), the symmetric identity is
```
I(G;x) = -y^(u+n) sum_{T independent} x^|T| y^(-r_T-d_T) (p_T+q_T+1).   (1)
```
It follows directly by substituting I(U_T)=-y^(u-r_T)*p_T and I(V_T)=-y^(n-d_T)*q_T in the concatenation equation. This handles arbitrary exceptional adjacencies, not just bipartite graphs, and uses the same normalized state construction for both halves.

A Lean 4.36.0-rc2 file [ChainWord90.lean](../sims/ChainWord90.lean) proves concatenation, reversal-transposition and the integer algebraic combination identities, with standard axioms only; the fixed modular root and unit are proved by kernel decision with no axioms. The graph-to-word representation, projection and finite census completeness are established here, not claimed formalized by Lean.

## 2. Exact modular arithmetic and state compression

The monic integer minimal polynomial of i*phi is f=x^4+3x^2+1: phi=-x^2-1 and i=-x^3-2x lie in Q(x), which therefore has degree four. Consequently an exact root implies divisibility by f over Z. Set
```
P=2305843009213693921, X=1461179484001767453, Y=1+X (mod P).
X^4+3X^2+1=0 (mod P), Y*1547504576764636862=1 (mod P).
```
Both facts are checked in every engine. Primality is not required for soundness (the inverse is explicitly checked). If f divides I, then I(X)=0 modulo P. Thus zero modular matches is a rigorous exclusion. Every modular match would require a further exact polynomial check; none occurred in the reported ranges.

The engines use unsigned 64-bit residues, 128-bit intermediate products (P<2^61), modular sums bounded by 2P, and exact open-addressed tables comparing full residue keys (no probabilistic membership). Scalar normalized states are enumerated by the two transitions from -1 up to the desired half length L. It suffices to retain the distinct states reachable at length exactly L: the R transition fixes -1 because Y=1+X, so prepend any number of rows to pad a shorter state. Scalar IDs are sorted-array indices, and transition lookup is checked to be defined at every applied step. Packed tuples include exactly the statistics needed by the join. Deduplication is exact and cannot discard a root: any equal tuple gives the same future transitions and join key. All color words are covered by generating every allowed symbol at every step, unless the justified ordering symmetries below are used.

## 3. Two exceptions on the same side of a bipartition

Choose E={a,b} on one side. There are four colors M=0,1,2,3 on columns, and ordinary rows have color zero. The exceptional set is independent. Split W=UV of lengths L,R, and let p_T be the four normalized prefix scalars. Put a_T=x^(|T|+1)A(V_T) for the suffix. From concatenation, I(G)=0 is equivalent to
```
sum_T a_T = sum_T x^|T| y^cols(V_T) p_T.
```
If n_M is the number of suffix columns of color M, factor out y^n0, a unit. The right side after division is
```
y^(n1+n2+n3) p_0 + x*y^n2 p_1 + x*y^n1 p_2 + x^2 p_3.
```
Thus the suffix groups are indexed only by (n1,n2,n3); all n0 and remaining row counts compatible with length R are aggregated. Exchange of the labels a,b permits n1<=n2, because the prefix contains all possibilities for both labels. Within a maximal consecutive block of columns, sorting colors does not change adjacency or any projected polynomial. The recursive suffix enumeration is therefore complete. When a row is appended, a_T increases by x^(|T|+1)y^rows_so_far; when a column is appended, a_T is multiplied by y precisely if M and T are disjoint. The checker stores the distinct normalized suffix sums for each group and tests every prefix tuple. It has four 16-bit lanes (scalar library size 2298 at L=13), with a checked absent-ID sentinel.

[Same-side checker](../sims/golden-twoexception-sameside-agent90.cpp), tested blob 4f42a495d5ea35f0fb7caf9b08da306d54879453. At N=28, L=R=13, there are 15,849,317 prefix states and 308 suffix groups. All five disjoint half-open group ranges completed:
```
 range     canonical suffix words  group-distinct keys    queries       hits
 [0,70)         3742487                  937670          1109452190      0
 [70,140)       5554816                 1311024          1109452190      0
 [140,210)      4945344                 1131058          1109452190      0
 [210,280)      1762963                  448121          1109452190      0
 [280,308)        45293                   16863           443780876      0
 total         16050903                 3844736          4881589636      0
```
The N=26 complete replay also returned zero (4,729,843 prefix states, 252 groups, 4,450,579 words, 1,285,465 distinct keys, 1,191,920,436 queries). An initial attempt to execute a larger N=28 range in one call timed out; the above disjoint smaller successful ranges cover all groups without relying on incomplete output.

## 4. Two exceptions on opposite sides

Let a lie on the row side, b on the column side. Base row colors R0,R1 are adjacency to b, and base column colors C0,C1 are adjacency to a. Either a--b is an edge (exclude T=ab), or it is not (include T=ab). Label T=0,1,2,3 by subsets of {a,b}.

In prefix U let r be the R1 count. Then rows(U_T)=rows(U) for T=0,1 and rows(U)-r for T=2,3. Write lambda=y^(-r). In suffix V let d be the C1 count and n0 the C0 count. The same concatenation, divided by y^rows(U) and by y^n0, gives the zero condition
```
(a_0+a_1+lambda*(a_2+e*a_3))/y^n0
   = y^d*(p_0+lambda*x*p_2)+x*p_1+e*lambda*x^2*p_3,
```
where e=0 if a--b is an edge, 1 otherwise, and a_T=x^(|T|+1)A(V_T). Prefix tuples are the four projected normalized scalars and r. Suffixes are grouped by d only; each group retains the exact triples (a0+a1,a2,a3)/y^n0. For every r, the engine builds the two weighted key sets and checks both edge choices for every prefix in that r group. Appending a row increases a_T only when the row survives, with exponent the number of surviving earlier rows. A column multiplies a_T by y only when it survives. Within each uninterrupted same-side block colors can be sorted (same graph with differently ordered equal-neighborhood vertices). In particular R0 before R1 and C0 before C1 suffices. No restriction is imposed across blocks.

[Opposite-side checker](../sims/golden-twoexception-opposite-agent90.cpp), tested blob 5c572f14a02b73a5a1baea49bf38291ccbd81072. Complete N=28 (L=R=13) output: 5,613,030 prefix states, 14 C1 groups, 10,340,096 canonical suffix words, 5,149,085 group-distinct triples, 157,164,840 membership queries, 0 modular hits. The smaller N=26 run also returned zero (1,789,978 prefix states, 13 groups, 3,028,544 words, 1,663,989 triples, 46,539,428 queries).

These two cases exhaust bipartite G with deletion of two vertices to a chain graph, including components and isolates. The chain condition is hereditary. Padding with isolated vertices to exactly 28 multiplies I by a power of y and preserves the deletion property; one may enlarge a smaller exceptional set to size two when necessary. Hence the N=28 certificate excludes all smaller orders too.

## 5. Arbitrary one exception

Allow a single exceptional vertex a with arbitrary neighbors on both sides. Color every letter 0 or 1 according to adjacency to a; T=0,1. In (1), r and d are the counts of colored rows in U and D(V). Define k=x*y^(-r-d). Equation (1) is equivalent to
```
(p_0+k*p_1)+(q_0+k*q_1)=-1-k.
```
At odd N=2L+1, the half words both have length L, so the same exact state library (p0,p1,r) covers both. At each step generate R0,R1,C0,C1. Both projected scalars take their row/column transitions on color 0; only p0 transitions on color 1, and r increments on R1. Store the sorted library by r. For each c=r+d, compute k and use exact hash joins between the two count groups, only r<=d because the keys are symmetric. For each group pair the smaller is inserted, the larger queried. This checks every possible W and all exceptional neighborhoods, including edges from a to both sides.

[Arbitrary-one checker](../sims/golden-arbitrary-oneexception-agent90.cpp), tested blob 2cb1052249bafe09c27911178297a97fdb4072c3. At N=37, L=18, 29,278 scalar states and 63,473,032 distinct half states:
```
  total c range  unordered group pairs   insertions     queries     hits
  [0,8)                  20               149499245     196644344     0
  [8,16)                 52                90697586     433913744     0
  [16,24)                69                11457782     362400738     0
  [24,37)                49                  383484      24463717     0
  total                 190               252038097    1017422543     0
```
At N=35, 17,796 scalar states and 26,880,018 half states, all 171 pairs completed: 103,903,997 insertions and 406,816,345 queries, no hits. Isolated padding to 37 handles every smaller order. Note that the bipartite one-exception bound 41 remains stronger for that special class.

## 6. Reproduction

From the problem directory:
```sh
g++ -O3 -std=c++17 sims/golden-twoexception-sameside-agent90.cpp -o /tmp/golden-same
g++ -O3 -std=c++17 sims/golden-twoexception-opposite-agent90.cpp -o /tmp/golden-opp
g++ -O3 -std=c++17 sims/golden-arbitrary-oneexception-agent90.cpp -o /tmp/golden-arb
for a in 0 70 140 210 280; do b=$((a+70)); if [ "$b" -gt 308 ]; then b=308; fi; /tmp/golden-same 28 "$a" "$b" || exit; done
/tmp/golden-opp 28
/tmp/golden-arb 37 0 8
/tmp/golden-arb 37 8 16
/tmp/golden-arb 37 16 24
/tmp/golden-arb 37 24 37
lean sims/ChainWord90.lean
```
All reported local replays used the linked source blobs; each of the principal C++ runs returns nonzero on any modular hit. Do not compile with -DNDEBUG because the arithmetic and state invariants are checked by assertions. The exact proof does not depend on elapsed time. The Lean file is a partial formalization, not a fully verified compiler or exhaustive census.

## 7. Next direction

Identity (1) holds for any number and any induced graph on E. For two unrestricted exceptions, count groups are the three nonzero row-color counts and four projected scalars, or three scalars for adjacent exceptions. Exact symmetric keys have weights depending only on the combined color counts in the two halves. This is a separate, substantially larger, still-open search. No assertion about arbitrary two-vertex chain modulators is made here.
