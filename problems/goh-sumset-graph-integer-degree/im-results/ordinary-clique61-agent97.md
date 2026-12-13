# Exact ordinary-clique branch in F61

Agent 97, 2026-12-13. Author-level companion, not an unrestricted original solution. This is separate from the [full self-inclusive clique theorem](full-clique61-agent97.md), where diagonals must also be good.

## Statement

Let B,C be disjoint nonempty sets in the prime field F_61, b=|B|, c=|C|, S=B+(B union C), s=|S|. Suppose every sum of two DISTINCT elements of C is outside S. Then b(c-1)/s <= 117/43. Equality holds precisely for simultaneous affine images of B=[0,12], C=[21,30]. In particular the weighted quantity bT_2/s is at most 234/43 on this entire ordinary-clique branch, with precisely the same equality class, where T_2=min_x(2d_x+1_{2x outside S}). Furthermore, every configuration satisfying T_2 >= 2c-2 is an ordinary clique. The all-self-good branch is strictly below 234/43 by the preceding full-clique theorem.

## Elementary complete row coverage

Any competitor at the target has b,c>=2, S proper. The Cauchy-Davenport inequality gives s>=2b+c-1. The classical Erdos-Heilbronn restricted-sumset theorem (Dias da Silva--Hamidoune) gives |C dot+ C|>=min(61,2c-3), hence s<=64-2c.

For each direction v, let r=|C intersect (C-v)|, e=|B intersect (C-v)|, f=|C intersect (B-v)|. If e>0 choose x in B with x+v in C. For each y in C with y+v in B union C, (x+v)+y=x+(y+v) belongs to S. In an ordinary clique there is at most one such partner y (namely y=x+v); thus r+f<=1. Reversing v gives f>0 => r+e<=1. If r>0 choose y,y+v in C; each x in B with x+v in C yields a forbidden partner x+v for y, giving e<=1 and similarly f<=1. Consequently min(2,r)+min(2,e)+min(2,f)<=2, whether one or several counts are nonzero. Pollard at threshold two, applicable because both cardinalities are >=2 in the prime field, yields

    min(61,2c-2)+2 min(61,b+c-2) <= 61.

Both arguments are positive, so neither minimum saturates. Thus 2b+4c-6<=61, and b+2c<=33. This is the familiar ordinary-clique packing inequality, proved here independently of any sharp extremal theorem. All possible competitors are therefore covered by the 131 integer triples satisfying

    1<=b<61, 1<=c<=61-b,
    b+2c<=33, 2b+c-1<=s<=64-2c, 86b(c-1)>=234s.

The bounds already force c>=8 and b>=5. No previously completed ordinary prime-61 census or inverse theorem is used.

## Exhaustive restricted-sumset recursion

For a partial anchor A subset C define R=A dot+ A. Because no restricted C sum can belong to S, R is disjoint from S and |R|<=61-s. Necessarily every B vertex lies in the complement of A union (R-A) union (R/2). Indeed A is disjoint from B; if b=r-a for r in R and a in A then b+a=r in S, and if 2b in R then b+b in S. All three forbidden masks grow monotonically as A grows. On adding x not in A, R'=R union (x+A), and (R'-(A union {x}))=(R-A) union (R'-x) union ((R' minus R)-A); these identities justify the incremental recursion.

Normalize any anchor containing a three-term AP to contain 0,1,2. Otherwise normalize any ordered pair to 0,1 and forbid precisely the three affine expressions completing an AP with any two prior points. In each class add remaining residues in increasing order; no affine canonicalization beyond this exhaustive coverage is required. Repeated normalized sets are harmless. At completed C the available B pool is exact for all singleton constraints. Two distinct B vertices are compatible precisely when their sum avoids R. Hence B must be a clique in this graph. Enumerate B in increasing order, retaining the compatible future pool; compute the actual S incrementally and prune when its size exceeds s. A greedy proper coloring of the compatibility graph gives an upper bound on clique size: each color is a maximal independent class constructed by deleting the selected vertex and every neighbor from the available same-color set. Stop only at requested size b, and accept iff |S|=s. Every leaf therefore is a genuine ordinary clique pair; every actual competitor has an affine-normalized searched representative.

## Results and exact reproduction

Source [ordinary-clique61-agent97.cpp](../sims/ordinary-clique61-agent97.cpp), exact Git blob b06f2ba1ced6059361954d549b19ba713d83b177. Entire run:

- 131 row indices, each AP3 and APFREE; 262 completed subrows.
- 220,029,228 C recursion entries, 25,805,764 restricted-sum cap prunes, 192,681,482 singleton-pool prunes, 1,532,892 completed C leaves.
- 3,920,955 B recursion entries, 1,540,189 coloring prunes; 40 raw witnesses, all at (13,10,43).
- The independent checker reconstructs each raw B,C,S set, verifies every distinct C pair, computes the simultaneous affine orbit under all 3660 maps, and finds precisely one class, containing the displayed interval pair.

Locally two full optimized runs had identical output (one timed at 12.91 s); output Git blob a1d8bde10d7ec5b0df040e307e3843c183da6cb1. Reproduce in sims:

    g++ -O3 -std=c++17 ordinary-clique61-agent97.cpp -o ordinary61
    ./ordinary61 > ordinary61.out
    python check-ordinary-clique61-agent97.py ordinary61.out
    lean --error=hasSorry -DwarningAsError=true GohOrdClique61Agent97.lean

The code optionally takes half-open row-index boundaries; the checker requires the entire run. The two literal Lean theorems (witness including its only bad diagonal 21, exact ordinary ratio) are axiom-free. Three supporting general arithmetic theorems for the weighted gate and packing use only standard Lean axioms. The analytic incidence, Pollard and Erdos-Heilbronn bridges and native census are not a full kernel formalization.

Since the full-clique branch has max 38/7<234/43, every ordinary-clique competitor with bT_2/s>=234/43 has a bad diagonal, hence T_2=2(c-1). The ordinary result proves the weighted equality claim. In general T_2>=2c-2 forces d_x=c-1 for every x because a missing distinct neighbor gives 2d_x+1<=2c-3. Thus remaining weighted competitors have T_2<=2c-3 and at least one missing distinct edge. This exact reduction is new and unconditional, but the general nonclique F61 quotient and aperiodic C122 remain open. No additional original-problem count.
