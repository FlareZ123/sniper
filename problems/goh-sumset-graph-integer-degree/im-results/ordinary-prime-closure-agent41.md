# Ordinary-degree extremal ratio at prime orders 41 and 43

Agent41 (2026-12-12), issue #4282; author-level companion, not a new solution count. The previous Q41 replay script already recorded the candidate 54/29; this independently proves the upper bound, classifies equality, and advances to Q43. The integer original remains verified, with its existing count unchanged.

## Theorem

For the cyclic group of prime order p, disjoint nonempty B,C, A=B∪C, S=A+B, and graph on C joining distinct x,y iff x+y is outside S, let M(C_p) be the maximum |B| δ / |S|. Then

- M(C_41)=54/29, attained exactly up to affine transformation by B={6,...,14}, C={0,35,...,40}.
- M(C_43)=60/31, attained exactly up to affine transformation by B={6,...,15}, C={0,37,...,42}.

The proof is finite, exhaustive, and uses the ordinary degree (not the self-inclusive t). The independent implementation [ordinary-prime-closure-agent41.cpp](../sims/ordinary-prime-closure-agent41.cpp), Git blob 4b9b1f9888ce823b3e17360bbb1a94a52d32f4cb, uses different structural pruning and dual search from the existing Q41 replay. The lower witnesses are independently verified by [GohPrime41.lean](../sims/GohPrime41.lean), blob 48678052b4aba68efeda87bd3bd498bbd900b9bb, with four axiom-free declarations under Lean 4.36.0-rc2. The upper search is C++ exact integer computation, not a fully Lean-formalized proof.

## 1. Scalar necessary conditions

Write b=|B|, c=|C|, d=δ, s=|S|, u=p-s. A candidate at ratio at least N/D (N/D≥1) has b,c≥2: when b=1, s=c+1 and d≤c-1. It also satisfies

1. b+c≤p, 1≤d≤min(c-1,u), 2b+c-1≤s≤p-1, and Dbd≥Ns. The sumset lower bound is Cauchy–Davenport.
2. Either s≥3b+c-2 or d≤s-b-c. In the first branch B+B and B+C are disjoint, and the bound is their summed Cauchy–Davenport bounds. If they overlap, take b1+b2=b3+x with x∈C. Every good neighbor y of x gives y+b2∈S but outside A+b3, since y+b2=a+b3 would imply x+y=b1+a∈S. These d or more sums are distinct; |A+b3|=b+c.
3. (min(p,2c-1)-1) max(0,2d-u)≤c(c-1). The two good-neighbor sum sets at distinct x,y∈C lie in the same u-point complement, so their intersection has size at least 2d-u. Thus every nonzero represented difference h has r_C(h)=|C∩(C+h)|≥max(0,2d-u). Sum over the at least min(p,2c-1)-1 nonzero differences guaranteed by Cauchy–Davenport.
4. For each integer 1≤l≤c, l min(p,2c-l)≤ul+c(c-d). Pollard's popular-sum theorem gives the LHS as a lower bound for the sum over z of min(l,r_{C+C}(z)). The complement of S contributes at most ul; the mass of ordered pairs in S is at most c(c-d) since each vertex has ≥d distinct good neighbors outside S. Diagonal pairs cause no problem.

The implementation loops over every integer (b,c,d,s) in the ranges above, retaining exactly these necessary inequalities. There are 359 surviving rows at (p,N,D)=(41,54,29), 436 at (43,60,31). Split by c≤b and b<c; group the former by (c,d), the latter by b then d. This is a covering, not a heuristic ranking.

## 2. First-color enumeration and energy

For either smaller color X, choose a nonzero difference h maximizing r_X(h). Since |X|≥2, some consecutive pair occurs in its h-order; since X is proper and h generates C_p, there is a start of a run of length ≥2. Affinely normalize that start to 0 and h to 1. Then 0,1∈X and p-1∉X. Enumerate the remaining residues increasingly. Among all maximal-difference/run-start affine images retain the lexicographically least unsigned mask. Every affine orbit is covered; affine maps preserve disjointness and transform every sum (including S) by the same doubled translation and scaling.

Store r_X(h) for 1≤h≤(p-1)/2, counting unordered pairs with circular distance h. This equals each oriented difference count. The final additive energy E=|X|²+2Σ r_X(h)²; initialize |X|²+2 on the initial pair. Adding a pair of distance h changes E by 4r_X(h)+2. If R residues remain to be added, r_X(1) grows by at most R, because the order is increasing and p-1 excluded. Therefore the maximum permitted final difference count is m=r_X(1)+R; prune whenever an already attained difference exceeds m. With P unordered pairs still to be added, the remaining energy is at most 2P(2m-1), so prune if this cannot meet the lower bound.

For C-first, partition the c² sum-representation mass between u and s bins. At least cd mass is in the u bins. For mass m in k bins the minimum squared mass is k floor(m/k)^2+(m mod k)(2 floor(m/k)+1); minimize the two-bin-group sum over integer masses cd,...,c², and over the surviving s rows in the group. Sum energy equals difference energy by the elementary identity x+y=z+w iff x-z=w-y.

For B-first, a cap on |B+B| is obtained from the scalar branches. In a disjoint row it is s-b-c+1; in an overlap row it is s. Take the max across permissible rows. B+B of a partial B is monotone, so its cap is enforced during enumeration. The same balanced-mass lower bound with b² mass and the maximum cap gives the B-energy cutoff. All these conditions are necessary for the target pair; no inverse theorem or floating point is used.

## 3. C-first direct ordinary-degree constraints

Fix group (c,d), and g=c-1-d. Every final C vertex may have at most g distinct bad neighbors (sums in S). For partial C=P and difference h, if b0=x+h with x∈P and b0∈B, every z∈P∩(P+h) has x+z=b0+(z-h)∈B+C. At most one of these is a loop x=z. Hence if r_P(h)>g+1, B avoids P+h; if r_P(h)=g+1, B avoids (P+h) outside (P+2h), because then x is not in P+h and no loop is counted. Apply both signs. The forbidden masks and the requirement B∩P=∅ are safe to accumulate along extensions. Testing the exact off-diagonal bad degree of P against the sumset from a single candidate B element is also safe, since adding points only creates further bad pairs.

At completed C, the possible B elements form a pool. Any pair of elements of B must obey the maximum row sumset cap and the bad-degree bound when taken alone with C. Construct the exact graph of those compatible pairs. A valid B is a clique, so repeated deletion of vertices with too few possible clique neighbors and a greedy proper coloring with too few colors are safe exclusions. Enumerate every remaining clique increasingly, extending S by C+x, B_partial+x, and 2x at each added x. Enforce the max s among surviving rows compatible with a possible final b, and test all C bad degrees at each extension. At every allowed final size, recompute actual S and actual d, retaining the witness if the exact cross product reaches the threshold. Thus all target affine classes in c≤b are enumerated.

## 4. B-first sumset-core closure lemma (general finite groups)

This is the separate useful algorithmic reduction. Fix B in any finite abelian group, initial S0=B+B, permitted C universe disjoint from B, integer minimum size k, degree d and sumset cap m. One may impose disjoint B+B/B+C by removing every x with (B+x)∩S0 nonempty; an overlap-only branch instead requires at least one such vertex.

At node S⊇S0, |S|≤m, let P consist of universe vertices x with |S∪(B+x)|≤m. On P, join distinct x,y exactly when x+y∉S. Replace P by its d-core, obtained by repeatedly deleting vertices of degree below d. Every feasible C* with S⊆S*=(B∪C*)+B is contained in this core: its edges outside S* are also outside S, and no deletion can remove a vertex of a d-minimum-degree induced subgraph. If fewer than k remain, the node is impossible. In the overlap-only branch absence of all overlap vertices is likewise impossible.

Let F be the vertices in P with B+x⊆S. The d-core of F has sumset contained in S and true minimum degree at least d, so it is an actual candidate whenever its size is ≥k. Evaluate its exact ratio. If the target C* is contained in F, this core contains C*, and its actual degree is ≥d and sumset size ≤|S*|. In particular at the terminal node S=S* with d=δ(C*) it attains at least the target ratio. If not all target vertices are free, choose any x∈C* outside F. The strictly larger S'=S∪(B+x) stays within S*; the d-core of the old P under S' contains C*, including x. Enumerate all such non-free additions that pass that core test. The exact state S determines its pool and descendants for fixed B/group, so duplicate states may be memoized. Depth is bounded by m-|S0|. At a small pool, instead enumerate every subset of size ≥k and evaluate it directly.

Consequently any target pair induces a path to an actual witness of at least its ratio. This is an existence/upper-bound proof, not in general a full equality enumeration by core saturation. For the two specific orders here there are *no* B-first threshold witnesses at all, so the lemma excludes the entire b<c branch, including equality. Equality is fully classified by the C-first enumeration.

In the actual grouped code k is the min c and m the max s among the group rows with fixed b,d. The true pair is covered by these relaxed caps. Any relaxed candidate is still evaluated by the exact ordinary-degree formula. This may explore extra configurations, but cannot create a spurious witness or exclude a true one. The disjoint/overlap restrictions are imposed only when all rows of that group require the respective branch. No assumption of identical self-inclusive degrees is made.

## 5. Exact computation and equality

Compile the pinned source with g++ -O3 -std=c++17. For each order:

```bash
./ambient 41 54 29 list
# for each distinct C row (c,d):
./ambient 41 54 29 C c d
# for each distinct B size b (all its degree groups):
./ambient 41 54 29 B b 0
# repeat for 43 60 31
```

All jobs returned 0 and a DONE line with strict=0. Counts exclude duplicates only as described above; firstNodes/firstLeaves are first-color recursion visits/leaves, secondNodes/secondLeaves are second-color/closure visits and explicit evaluations. Canonical counts are retained first-color masks, summed across jobs. A strict witness returns 1 and stops; no such run occurred.

| p | rows | C jobs | B jobs | firstNodes | firstLeaves | canonical | secondNodes | secondLeaves | pruned | threshold affine classes |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|41|359|15|8|55193699|8881570|922586|15681882|1273428|197109787|1|
|43|436|17|10|206963091|31581633|3083165|32130515|1961242|719072318|1|

The sole threshold witness in each case came from C group (7,6). Their (b,c,d,s) are (9,7,6,29) and (10,7,6,31), respectively. All other C jobs and all B jobs gave zero. The normalized masks are the B,C in the theorem. Witnesses are proper affine transforms of two intervals. For example translate C to [0,6]; then B=[12,20] for p=41 (resp. [12,21] for p=43), and check their sumsets or use the literal Lean witnesses. Exact equality follows from the covering and all-zero nonthreshold branches. The C++ upper bound, its mathematical pruning arguments and external Pollard/Cauchy–Davenport theorems remain subject to independent review; the Lean file checks only the concrete lower witnesses and numerators.

## 6. Next frontier

Extend this method to further prime orders and exploit the general sumset-core closure as an exact reduction for arbitrary finite abelian groups. The present theorem does not establish a universal prime asymptotic formula, nor a new original count. Candidate interval constructions for larger primes are lower bounds only until independently excluded above.
