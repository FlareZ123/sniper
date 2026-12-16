# All 3-decomposable downsets and the stronger pseudoforest criterion

Agent 16, 2026-12-03. Complete companion theorem to the [2-decomposable proof](two-decomposable-parity-gluing-agent16.md), pending independent review and external priority. No new original-problem count. In particular the 2024 conjecture is true with 2 replaced by 3. No left-linear assertion.

## Statement

For a Boolean downset I on S, define mu(X)=sum_{Y in I, Y superset X} (-1)^(|Y|-|X|), as in Amarilli–Monet–Suciu arXiv:2401.16210v1 §7. A zero is a face with mu=0. For X in I let M_X be the minimal strict zero supersets of X. Form a simple graph G_X on M_X, joining Z,W if Z union W belongs to I. Assume every G_X is a pseudoforest (each connected component has at most as many edges as vertices). Then I is a valid dot-algebra expression over D(Y)=2^Y with mu(Y) nonzero. Disjoint union and contained difference only.

Since every graph on at most three vertices is a pseudoforest, this proves all 3-decomposable downsets, strengthening Conjecture 7.3. The hypothesis allows unbounded numbers of minimal zeros.

## Proof

Use induction on ground-set size, empty I trivial. For any nonempty face Z, link I_Z={W subset S minus Z : W union Z in I}. Its Möbius values are exactly mu_I(W union Z). Its graph at W is canonically G_(W union Z), by bijection of minimal strict zero supersets, and adjacency is preserved. Thus by induction I_Z is expressible. Lift its expression by taking product with the full cube 2^Z. Each generator becomes D(Y union Z), an allowed generator by the Möbius identity. Every disjoint union and contained difference remains valid. The lifted value is C_Z={X in I : X union Z in I}. For nonfaces put C_Z=empty. For any nonempty Z the signed Euler sum e(C_Z)=sum_{X in C_Z} (-1)^|X| is zero (product by a nonempty cube, or empty).

Let Z_1,...,Z_k be M_empty, the minimal nonempty zeros. Write C_J=C_(union_{i in J} Z_i) for nonempty J; C_empty=I. Let U={X in I : some Z_i subset X}; R=I minus U, a downset containing the empty face with no nonempty zero. The graph G_empty is a pseudoforest. Its edges can be assigned injectively to incident vertices: orient each tree component away from a root, assigning each edge to its child; for a unicyclic component assign cycle edges cyclically and tree edges away from the cycle. Also G_empty contains no K4, so C_J=empty for |J|>=4 (a face containing all Z_i in J would imply a clique).

Construct one piece A_i for each i: A_i=C_{i} minus C_{i,j} if edge {i,j} was assigned to i, otherwise A_i=C_{i}. Add one further piece C_J for each triple J with union a face. All pieces are expressible, each subtraction guarded by C_{i,j} subset C_i, each piece has e=0. For X in U choose i with Z_i subset X. For every J, membership of X in C_J is invariant under toggling i in J, including J=empty. Pairing terms in the inclusion-exclusion sum gives

    sum_{nonempty J} (-1)^(|J|+1) 1_{C_J}(X) = 1.

Only sizes 1,2,3 survive. Since every edge was subtracted exactly once, this sum is exactly the number of constructed pieces containing X. Thus the pieces partition U, although they may overlap in R.

### Multi-piece gluing lemma

For a finite nonempty downset R with no nonempty zero, any adjacent pair {Y,Y union {i}} in R has a valid expression: construct singleton {Y} from all principal ideals inside 2^Y, then lift that construction by 2^{i}. Every lifted generator includes i, lies in R, and is nonzero. Consequently any representable set P can be changed on R alone to any desired R-part of equal e-value: complement membership of the odd faces in R; toggling an adjacent pair present or absent then corresponds exactly to swapping one token with a neighboring vacancy. The Hasse graph is connected since R is a downset. Its edge transpositions generate all permutations, hence tokens of equal cardinality can be rearranged, implementing each transposition only when occupancy differs. All changes are guarded disjoint unions/contained differences by the pair expression.

If mu(empty) nonzero then every singleton of R is expressible by inclusion-exclusion using its subfaces (all allowed). Remove R-parts of pieces, unite them on U, then add all R.

If mu(empty)=0, write E,O for the counts of even and odd faces of R. For each piece P_i put a_i=e(P_i intersect R). Then a_i lies in [-O,E] and sum a_i=-e(U)=e(R)=E-O, since each piece has e=0 and the U-parts partition U. We can order the pieces so every partial sum lies in [-O,E]: from current sum s choose a remaining nonpositive term when s>=0, or nonnegative term when s<=0, if possible. Such a step stays inside the box. If no such term exists, all remaining terms have the same strict sign as s, and the partial sums stay between s and the final total, both in the box. Zero terms cause no difficulty.

Now merge in this order. Given a constructed union A of earlier U-parts and the next piece B, write a=e(A intersect R), b=e(B intersect R). Both and their sum lie in [-O,E]. Choose disjoint subsets T,Q of R with scores a,b: take |a| and |b| distinct faces of the respective parity (even for positive, odd for negative); when signs agree the bound on a+b guarantees enough, otherwise the parities differ. Reconfigure A_R to T and B_R to Q by the pair lemma, holding their U-parts fixed. Their union is disjoint and has residual score a+b. Continue. Finally the accumulator has U-part U and R-score e(R), so reconfigure its residual to R itself. This constructs I with no unguarded operation. It also covers k=0, when U is empty and the initial empty accumulator has the required score if mu(empty)=0. Induction terminates since every lift uses a strictly smaller ground set. QED.

## Strict extension and exact diagnostic

Take I a union of m disjoint two-element cubes, with only the empty face shared. All 2m singleton faces are minimal nonempty zeros; their graph is a disjoint union of m edges, and every other face has no strict zero supersets. Thus arbitrarily large numbers of minimal zeros are covered. For m>=2 this exceeds the 3-decomposable bound.

Run from sims directory:
    python ncpd_pseudoforest_agent16.py

Uses the original constructive checker as a library; it constructs and independently replays all guarded expression DAGs. All 7780 labelled downsets on ground sets 0..5 scanned: 7110 satisfy the pseudoforest hypothesis, including 3143 with maximal minimal-zero count exactly 3, 1423 beyond 3. All 7110 PASS. 42 qualifying among 1000 seeded larger random downsets and 29 disjoint-edge examples (m=2..30) PASS, totaling 369832 replayed nodes. Analytic proof is independent of diagnostic.

## Boundaries

For a general graph with more edges than vertices the injection may fail. A different partition or expression of U is then required; merely using signed inclusion-exclusion does not guarantee legal operations. This is not a proof of 4-decomposable or general NCPD, nor a left-linear result. No complete original count increment until independent reviews and priority.
