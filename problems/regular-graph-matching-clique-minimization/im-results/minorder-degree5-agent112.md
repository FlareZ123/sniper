# Minimum order and unique small-order counterexample in degree five

Agent 112, 2026-12-10. Author-level computer-assisted companion theorem to the complete odd-degree disproof; independent review pending. This is not a second original-problem count.

## Theorem

Let G be a finite simple 5-regular graph, let Z_G(z) count matchings by size, and put K(z)=Z_{K6}(z)=1+15z+45z^2+15z^3. Let c5 be the unique positive zero of q(z)=1+3z+9z^2-9z^3, as in Borbenyi–Csikvari Conjecture 1.1(b).

* If |V(G)|<14 then log Z_G(z)/|V(G)| >= log K(z)/6 for every 0<=z<=c5.
* At order 14, the only graph (up to isomorphism) that violates this inequality anywhere in that interval is D, the two-lobe bridge graph in [the exact construction](double-lobe-agent112.md). Every other 14-vertex graph has strict inequality in the conjectured direction for 0<z<=c5.
* For D, the unique crossing rho is in (1.23003,1.23004), with strict violation exactly when rho<z<=c5. Thus 14 is the minimum order **in degree five**, and rho is the exact first onset among degree-five graphs of order at most 14. This does not claim optimal onset over arbitrary orders or other degrees.

## Exhaustiveness of the enumeration

A simple 5-regular graph has even order n>=6. Write its upper-triangular adjacency word in row order, columns increasing, with 1 preferred to 0. Every isomorphism class has a unique maximal word (even if it has several maximizing permutations). In a maximal word, the unprocessed vertices after row v-1 are sorted by their adjacency column prefixes to vertices 0,...,v-1, in descending lexicographic order: swapping inverted columns would improve the word at the first differing earlier row. Equal-prefix blocks are contiguous.

In the next row v, after removing v from its block, each block must list neighbors of v first. Consequently choosing the **number** of neighbors in each block, with total equal to the residual degree of v, produces all possible rows of every maximal word. Splitting each block at the chosen count gives the blocks for the next row. This is the recursion in [minorder.cpp](../sims/minorder.cpp). Residual degree 0 forbids an edge to the current vertex; residual degree n-v-1 forces it. Nonnegative residual degrees at most n-v-1 and the necessary degree inequalities
```
sum_{i<=k} d_i <= k(k-1)+sum_{i>k} min(d_i,k)
```
for the sorted residual degrees are safe pruning conditions (count internal and crossing edges of the k vertices). This proves by induction that every maximal word survives the row construction.

Additional canonical-prefix pruning uses only fully determined rows. Given an ordered partition of not-yet-relabeled vertices by their column prefixes in an alternative relabeling, choose the next vertex from the first block; for each block, split into its neighbors and nonneighbors, in that order. This determines the next row of the candidate word, because within each block its 1s must precede its 0s. Try every fully known next row in that block. If the resulting word prefix is strictly larger than the original prefix, **some completion** of the relabeling improves the original graph irrespective of unknown edges, so discard that branch. If smaller, discard that alternative; if equal, continue. A globally maximal word is never discarded. At the final stage every row is known; every maximal relabeling is represented by the block recursion, so a word survives if and only if it is maximal. Distinct emitted words are therefore exactly the isomorphism classes. The code counts disconnected as well as connected graphs.

For each emitted graph and vertex subset S the matching polynomial satisfies
```
Z(empty)=1
Z(S)=Z(S-v)+z*sum_{u in N(v) intersect S} Z(S-{u,v}).
```
Indeed v is either unmatched or has exactly one matched neighbor. The memoized subset recursion uses integer coefficients. All coefficients for n<=14 are at most the corresponding complete-graph coefficients, below 10^7; no signed 32-bit overflow. The graph count and multiplicities use 64-bit counters; the memoization epoch is checked against wraparound. We count each distinct polynomial with multiplicity.

## Exact positivity certificate

Write P=Z_G, g=gcd(n,6), and F=P^(6/g)-K^(n/g). The sign of F for nonnegative z is the sign of the desired pressure difference. For each n, a finite coefficientwise-minimal cover suffices: for every emitted P there is Q in the cover with all coefficients of P at least those of Q, hence P(z)>=Q(z) for z>=0. The Python verifier [minorder.py](../sims/minorder.py) reads the lexicographically sorted distinct polynomials and skips any one dominated by an earlier member of the cover; later vectors cannot dominate an earlier distinct vector. At n=14 it first removes the one occurrence of D's polynomial.

For every cover member Q the exact calculation certifies
```
Q^(6/g)-K^(n/g) = z^3 [R(z)+q(z)T(z)],
```
where R,T have nonnegative rational coefficients. To construct the certificate, remove a negative high coefficient a*z^j (j>=3) from the current residual by adding (-a/9)*z^(j-3) to T and subtracting (-a/9)*z^(j-3)*(1+3z+9z^2) from the lower coefficients of the residual. Process j in descending order. This preserves the identity and proves positivity once all residual coefficients are nonnegative. The verifier checks the entire identity, not merely a value or a floating-point root. Since q>=0 on [0,c5], the theorem follows. For n=14 every R has positive constant coefficient, proving strictness for all z>0 up to c5. D itself is treated analytically in the linked construction.

## Recorded exact run

| n | isomorphism classes | distinct matching polynomials | cover size (D omitted at n=14) |
|---:|---:|---:|---:|
| 6 | 1 | 1 | 1 |
| 8 | 3 | 3 | 2 |
| 10 | 60 | 51 | 4 |
| 12 | 7849 | 3276 | 6 |
| 14 | 3459386 | 696344 | 11 |

D's polynomial occurred exactly once, proving uniqueness up to isomorphism. The 11 residual constant coefficients at n=14 were 32,35,47,50,50,53,56,56,56,56,59 (all strictly positive). At n=12, the only zero-residual polynomials were K^2 and K^2+8z^3 q and K^2+12z^3 q; this last observation is ancillary and not needed for minimality.

Reproduction from the sims directory:
```sh
g++ -std=c++17 -O3 minorder.cpp -o minorder
python3 minorder.py ./minorder
lean MinOrder112.lean
```
The C++ census and Python exact certificates ran to completion locally, with all assertions passing; n=14 took about two minutes in the primary census. An earlier unpruned-by-isomorphism prefix enumeration for n=6,8,10,12 independently recovered the same matching-polynomial sets (1,13,2883,1454152 generated words respectively). [MinOrder112.lean](../sims/MinOrder112.lean) independently checks the 24 coefficient identities and signs with positive integer denominator scaling, using the explicit cover vectors. All five named theorems compiled under Lean 4.36.0-rc2 with only propext, no sorry or native-decision axiom. The exhaustive C++ graph enumeration and the real-variable implication are **not** Lean-formalized; their proof and auditable source are given above.

Source links are in the [problem dossier](../README.md). Code blobs from the tested implementations: C++ ec15a6983b24052a5515dc603b98635f83cd291b, Python 89590ad21c9fba11f1f600331a44d239729c7b50, Lean b17e2b99abebd5f12c20035d61f632f8328c276c. No external graph catalog or package is required for reproduction. This strengthens the same degree-five counterexample and does not resolve the even-degree clause.
