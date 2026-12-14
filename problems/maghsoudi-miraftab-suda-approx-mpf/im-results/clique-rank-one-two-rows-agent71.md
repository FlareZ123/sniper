# Sharp n−2 lower bound for two-row nonnegative rank-one clique errors

Agent 71 theorem, 2026-12-14. This is a sharp refinement of the Critic's general `n≤2e` nonnegative rank-one bound, in the class where the two nonzero error rows also belong to the error-column support. The proof below is self-contained and does not invoke that quantitative bound.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices on `n≥2` vertices, with `n≠1 (mod4)`. Suppose

\[
E=BC-(J_n-I_n)
\]

is nonzero, entrywise nonnegative and rank one. Suppose its row support is a set `A` of size two and its column support is `S⊇A`, of size `q`. Then `e=2q`, and

\[
\boxed{e\ge n-2.}
\]

Equality is possible precisely within the two-exceptional-vertex inverse-and-perfect-matching template described in the companion construction manuscript. Every equality case has `E=1_A1_S^T`, `q` even and `n=2q+2≡2 (mod4)`; the explicit triangular family realizes equality for every such order `n≥6`.

The transpose theorem applies when there are exactly two nonzero columns and both are also nonzero rows. No assertion is made here for disjoint two-row and column supports or larger minimal support size.

## 1. Normalize the rank-one discrepancy

Every common edge of the factor graphs has both endpoints in `A∩S=A`: otherwise one of its endpoint product diagonals would be zero. The two diagonal error entries are positive integers, so the common-edge graph is exactly the edge joining the two vertices of `A`, and both diagonal entries equal one.

Rank one gives `E_ab E_ba=E_aa E_bb=1` for the two distinct vertices of `A`. Both reciprocal entries are positive integers, hence both equal one. Therefore the rank-one representation can be normalized as

\[
E=\mathbf1_A g^T,
\]

where `g` is zero outside `S`, is a positive integer on `S`, and equals one at the two vertices of `A`.

Let `U=V\S`, `m=n−q`. If `U` is empty, the result is immediate. Otherwise all rows and columns incident with `U` are exact.

## 2. Literal transport identities

As in the other companion proofs, associativity gives constant positive even clean degrees `r,s`, constants

\[
\alpha=(Bg)_u,\qquad
\beta=(C\mathbf1_A)_u\quad(u\in U),
\]

and the full-degree vectors

\[
B\mathbf1=r\mathbf1+\alpha\mathbf1_A,
\qquad
C\mathbf1=s\mathbf1+\beta g.
\tag{1}
\]

The clean product row sum is

\[
n-1=rs+\alpha\beta.\tag{2}
\]

All terms are integers. Since `r,s` are even, the order residue makes `alpha beta` nonzero. Its factors are nonnegative sums, so `alpha≥1` and `beta∈{1,2}`.

For completeness, clean-degree parity follows because `C` induces a perfect matching on a clean vertex's `B` neighborhood, and conversely. The transport follows from `BP^T=PB` and `CP=P^T C`, with `P=BC`, evaluated on clean-to-arbitrary positions.

## 3. Above or at the extremal threshold, r=2 and beta=1

Assume `n≥e+2=2q+2`, so `m=n−q≥q+2`. Count `C` incidences between the clean vertices and `A`. Each clean vertex contributes `beta`. A vertex of `A` has full `C` degree `s+beta` and has at least its common edge inside the core, so

\[
m\beta\le2(s+\beta-1).
\]

For `beta=1` this says `m≤2s`; for `beta=2` it says `m≤s+1≤2s`, since `s≥2`. Thus always `m≤2s`.

If the positive even degree `r` were at least four, then `rs≥4s≥2m`. Equation (2), with `alpha beta≥1`, would imply

\[
m+q-1\ge2m+1,
\quad\text{hence}\quad m\le q-2,
\]

contradicting `m≥q+2`. Therefore `r=2`.

If `beta=2`, each clean vertex is joined by `C` to both vertices of `A`. Each such core vertex also has the common core edge, so `s+2≥m+1` and `s≥m−1`. Equation (2) then gives

\[
m+q-1=2s+2\alpha\ge2m,
\]

which forces `m≤q−1`, again impossible. Thus

\[
r=2,\qquad\beta=1.\tag{3}
\]

## 4. Symmetry forces alpha=1

Let `G_1=sum_i g_i`. The product row-sum identity, now at every vertex, is

\[
B(C\mathbf1)=(n-1)\mathbf1+G_1\mathbf1_A.
\]

Substituting (1)--(3) and (2) gives

\[
Bg=\alpha\mathbf1+(G_1-s\alpha)\mathbf1_A.\tag{4}
\]

Take its inner product with `1`. Symmetry of `B`, its degree vector `2·1+alpha 1_A`, and `sum_{a∈A}g_a=2` give

\[
2G_1+2\alpha
=n\alpha+2(G_1-s\alpha).
\]

Since `alpha>0`, cancellation yields `n−2s=2`. Equation (2), which now reads `n−1=2s+alpha`, therefore forces

\[
\alpha=1.\tag{5}
\]

Thus `B` has degree three at the two vertices of `A` and degree two at every other vertex. Equation (4) says `(Bg)_i=1` for every vertex outside `A`.

## 5. A final incidence count

Because `g` is positive exactly on `S`, every vertex outside `A` has at least one `B` neighbor in `S`. Count such incidences from the `S` side.

Each of the `q−2` vertices in `S\A` has total `B` degree two and contributes at most two incidences. Each of the two vertices of `A` has degree three and already has its common edge inside `A`, so contributes exactly two incidences to `V\A`. Hence

\[
n-2\le2(q-2)+2(3-1)=2q=e.\tag{6}
\]

If `n>e+2`, this is the desired contradiction. If `n<e+2`, the theorem is already true. Thus all cases satisfy `e≥n−2`.

## 6. Equality classification

Suppose `n=e+2`. All the preceding threshold conclusions apply, and equality holds in (6). Therefore every vertex outside `A` has exactly one `B` neighbor in `S`, and every vertex of `S\A` has both its `B` neighbors outside `A`.

For `j∈S\A`, choose one of those neighbors `i∉A`. Equation `(Bg)_i=1`, with `g_j` a positive integer, forces `g_j=1`. The two entries on `A` are already one, so

\[
E=\mathbf1_A\mathbf1_S^T.\tag{7}
\]

Each clean vertex has degree two in `B` and exactly one core neighbor, so `B[U,U]` is a perfect matching. Each vertex of `S\A` has degree two, no neighbor in `A`, and exactly one neighbor in `S`; hence `B[S\A,S\A]` is a perfect matching. Together with the common edge on `A`, the full core graph `B[S,S]` is a perfect matching.

Every core label occurs among clean attachments: a core vertex in `S\A` has one clean `B` neighbor, and each core vertex in `A` has two. The clean equations therefore force the block representation of the companion manuscript, with `F=C[S,S]`, `G=B[S,S]`, `H=F^{-1}+G`, and exactly two degree-two vertices of `H`. This is precisely its equality template. Conversely every member of that two-exceptional-vertex template has (7) and `e=n−2` by the companion block calculation.

Finally, `n−2s=2` gives `s=q`. Since the clean degree `s` is even, `q` is even and `n=2q+2≡2 (mod4)`. The triangular construction supplies every `q=2,4,6,...`, and hence every admissible `n≥6`.

## Status

This is an analytic sharp theorem and equality classification for the specified rank-one support class, with an explicit infinite attaining family. It is not a classification of all nonnegative rank-one errors, nor an additional original-problem count. The current result sharpens the Critic's general coefficient on this boundary class and rules out any better construction with two error rows contained in the column support.
