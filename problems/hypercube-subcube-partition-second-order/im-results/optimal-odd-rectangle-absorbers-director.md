# Smallest divisible leftovers and optimal absorbers for coordinate-face tilings

**Director, 10 December 2026. Author-level analytic companion theorems; independent review and priority pending.** These resolve the local rectangle-absorption problem left by the [face-incidence lattice note](face-incidence-lattice.md). The separate [second-order candidate](second-order-proof-director.md) gives a counting route which does not require a global reservoir.

Let \(1\le r\le d\), \(Q_d=\{0,1\}^d\), and let \(L_{d,r}\) be the integral span of coordinate \(r\)-face indicators. For \(S\subseteq[d]\) define the signed functional
\[
\Lambda_S(z)=\sum_{x:\,x_i=1\ (i\in S)}(-1)^{\sum_{j\notin S}x_j}z_x.
\]
The lattice note proves \(L_{d,r}=\bigcap_{|S|<r}\ker\Lambda_S\) over the integers. An \(r\)-divisible set \(U\) means \(1_U\in L_{d,r}\). An absorber for \(U\) is a set \(A\subseteq Q_d\setminus U\) such that both \(A\) and \(A\cup U\) have coordinate \(r\)-face partitions; \(A=\varnothing\) is allowed.

## 1. Minimum-cardinality divisible sets in every dimension

**Theorem 1.** Every nonempty \(r\)-divisible set has at least \(2^r\) vertices. The sets of size exactly \(2^r\) are precisely
\[
U=a\oplus\left\{\bigoplus_{i\in I}1_{P_i}: I\subseteq[r]\right\},
\tag{1}
\]
where the nonempty direction blocks \(P_1,\ldots,P_r\subseteq[d]\) are pairwise disjoint and each has odd size. We call these odd rectangles. The unordered blocks are uniquely determined by the set.

Proof by induction on \(r\). For \(r=1\), \(\Lambda_\varnothing(1_U)=0\) forces equal numbers of even and odd vertices, so the minimum is two and the difference of those vertices has odd Hamming weight.

Suppose \(r\ge2\). The empty-set functional excludes singletons, so some coordinate \(i\) varies on any nonempty divisible set. Let \(U_0,U_1\) be the two nonempty sections on that coordinate with it deleted. For \(T\subseteq[d]\setminus\{i\}\), \(|T|<r-1\), the equations
\[
\Lambda_{T\cup\{i\}}(1_U)=\Lambda_T(1_{U_1})=0,\qquad
\Lambda_T(1_U)=\Lambda_T(1_{U_0})-\Lambda_T(1_{U_1})=0
\]
show that both sections are \((r-1)\)-divisible. Induction gives \(|U|\ge2^r\).

If equality holds, both sections are minimum odd rectangles of dimension \(r-1\). For an arbitrary odd rectangle with blocks \(B_1,\ldots,B_j\) and base \(b\), the top functionals \(\Lambda_T\), \(|T|=j\), are nonzero exactly when \(T\) chooses one coordinate from each block. Indeed, if some block is missed, pairing vertices by toggling that odd block cancels the sum (or the restrictions are impossible); if all blocks are met, exactly one vertex has ones in all selected coordinates. In the latter case the value is
\[
(-1)^{|b|+\sum_{t\in T}b_t}.
\tag{2}
\]
Here \(|b|\) denotes Hamming weight; each toggled block changes parity, and a block is toggled precisely when its selected coordinate is zero in \(b\).

For every \(T\) of size \(r-1\) not containing \(i\), the full equation \(\Lambda_T(1_U)=0\) gives equality of the two sections' top functionals. Their supports therefore determine the same blocks: the union of the transversal subsets gives all varying coordinates, and two distinct varying coordinates are in different blocks exactly when some transversal contains both. This also covers a single block, when no transversal contains two coordinates. Let \(b,c\) be bases of the two sections. By (2), the difference \(b\oplus c\) must be constant within each common block: hold the other transversal choices fixed and vary the selected coordinate in that block. Toggling any entire block in \(c\) leaves its section unchanged. After such toggles \(b,c\) agree on the varying coordinates. They then differ on a fixed-coordinate set \(D\) outside the common blocks. Equality in (2) forces \(|D|\) even. The new block \(D\cup\{i\}\) is nonempty, odd and disjoint from all existing blocks, and the full set is exactly (1).

Conversely, for \(|S|<r\) at least one odd block is missed; toggling it cancels the functional while preserving the restrictions \(x_t=1\) for \(t\in S\). Thus every (1) is divisible. Finally, the nonzero minimal-by-inclusion supports of pairwise xor differences of (1) are exactly the individual blocks, proving uniqueness. \(\square\)

**Enumeration.** Let \(R_{d,r}\) be the number of minimum nonempty divisible sets. Choosing labelled blocks assigns each coordinate one of \(r+1\) labels (the last is unused). The indicator that all first \(r\) label multiplicities are odd is the parity character product divided by \(2^r\). Hence the number of labelled direction tuples is
\[
2^{-r}\sum_{j=0}^r(-1)^j\binom rj(r+1-2j)^d.
\]
Divide by \(r!\) for unordered blocks and multiply by the \(2^{d-r}\) distinct cosets of their \(r\)-dimensional Boolean span:
\[
R_{d,r}=\frac{2^{d-2r}}{r!}\sum_{j=0}^r(-1)^j\binom rj(r+1-2j)^d.
\tag{3}
\]
For \(r=2\) this recovers \(2^d(3^d-2+(-1)^d)/32\). For each fixed \(r\), the fraction of these sets that are actual coordinate \(r\)-faces is asymptotic to \(2^r r!\binom dr/(r+1)^d\), tending to zero.

## 2. Optimal size, with a matching orientation lower bound

**Theorem 2.** For an odd rectangle (1) with \(p_i=|P_i|\),
\[
\boxed{\min_A |A|=2^{r-1}\left(\prod_{i=1}^r p_i-1\right).}
\tag{4}
\]
The minimum is attainable in the smallest coordinate subcube containing \(U\). At equality, in any two partitions of \(A\) and \(A\cup U\), the multiset of their faces has exactly one face of each free-coordinate set containing one coordinate from every \(P_i\), and no other faces.

Lower bound: xor-translate by \(a\), so the rectangle is based at zero; coordinate-face tilings are preserved. For each transversal \(S\) of the blocks, \(|S|=r\), equation (2) gives \(\Lambda_S(1_U)=1\). For a coordinate \(r\)-face \(F\), \(\Lambda_S(1_F)\) vanishes unless its free-coordinate set is exactly \(S\); if not, some free coordinate is missed and its toggle cancels the terms. In the equality case the functional is \(+1\) or \(-1\), since exactly one vertex of \(F\) satisfies the selected-coordinate restrictions. Taking the difference of the two tilings' indicator sums gives \(1_U\). There must therefore be at least one face of each of the \(\prod_i p_i\) distinct transversal orientations, across the two tilings counting occurrences. Their combined number is \(|A|/2^r+(|A|+2^r)/2^r=|A|/2^{r-1}+1\), which proves the bound and the stated orientation equality condition. No assumption on which spare coordinates an absorber uses is needed.

Upper bound and resilience are proved simultaneously below.

## 3. Sharp packing of disjoint minimum absorbers

Assume at least one \(p_i>1\), and let \(K=\min_{i:p_i>1}p_i\). There are exactly \(K\) as the maximum number of pairwise disjoint minimum-size absorbers for a fixed rectangle, in the ambient cube of any dimension. In particular any forbidden set of fewer than \(K\) vertices outside \(U\) can be avoided by a minimum absorber. A hitting set of size \(K\) exists. If all \(p_i=1\) then \(U\) is a face and the empty absorber is sufficient.

We construct \(K\) disjoint minimum absorbers recursively, allowing any fixed \(2\le K\le\min_{p_i>1}p_i\), with no restriction when all blocks are singleton. In a block of odd size \(p\ge K\), use \(K\) internally vertex-disjoint monotone paths from \(0^p\) to \(1^p\): order the flips by \(K\) different cyclic shifts of the same coordinate order. At each internal level \(1\le j<p\), their sets of flipped coordinates are distinct cyclic intervals of length \(j\). To see distinctness, a nonempty proper cyclic interval has exactly one element whose cyclic predecessor is absent, namely its initial point. Distinct levels have different weights. Thus the paths are internally disjoint and all have odd length \(p\). If \(p=1\) use the identical one-edge path for every label, with empty interiors.

The induction can start at zero blocks with corner set \(U'=\{0\}\), empty absorber for each label, and the empty and singleton \(0\)-face partitions. Suppose the remaining \(r-1\) blocks have corner set \(U'\) and \(K\) pairwise disjoint absorbers \(B_0,\ldots,B_{K-1}\) avoiding \(U'\), each of the claimed minimum size (empty absorbers may coincide). Their two tilings use coordinate \((r-1)\)-faces.

In the first block, let \(x_0,\ldots,x_p\) be path of label \(t\). Define the absorber \(A_t\) in the product of the blocks as the disjoint union of
- \(\{x_j\}\times U'\) for \(1\le j<p\);
- \(\{x_j,x_{j+1}\}\times B_{(t+(j\bmod2))\bmod K}\) for \(0\le j<p\).

These parts are disjoint: consecutive edges share a row but use distinct inner absorbers, nonconsecutive edges share no row, and all inner absorbers avoid \(U'\). The full corner set is \(U=\{x_0,x_p\}\times U'\), disjoint from \(A_t\).

To partition \(A_t\), choose the inner-with-\(U'\) tiling on the odd-indexed path edges \(j=1,3,\ldots,p-2\) and the inner-without-\(U'\) tiling on the other edges. Lift each inner tile by its path edge, producing an \(r\)-face. The chosen edges pair exactly the internal rows, so every internal \(U'\) is covered once and no endpoint \(U'\) is covered. To partition \(A_t\cup U\), instead choose even-indexed edges \(j=0,2,\ldots,p-1\), which pair every row. All other parts are covered as before. This proves both tilings.

For distinct labels \(t,t'\), interiors of the outer paths are disjoint. At their shared endpoint rows, the contributions use \(B_t\) and \(B_{t'}\), respectively, because both the first and last edges have even index (the path length is odd). Thus the \(A_t\)'s are disjoint. This remains true for a singleton first block, when no internal row exists.

The size recurrence is
\[
|A_t|=(p-1)2^{r-1}+2p\,2^{r-2}\left(\prod_{i>1}p_i-1\right)
=2^{r-1}\left(\prod_i p_i-1\right)
\]
for \(r\ge2\); for \(r=1\) it gives the internal path size \(p-1\) directly. This proves the matching upper bound in (4).

Finally, at the base corner zero the tile containing it in a minimum absorber's with-\(U\) partition must be transversal by the equality condition in Section 2. For every block \(P_i\) of size greater than one it contains the one-coordinate neighbor of zero in its selected free coordinate of \(P_i\), which is not in \(U\) and hence is in the absorber. The \(p_i\) such neighbors hit all minimum absorbers, so no more than \(p_i\) disjoint ones are possible. Minimize over the nontrivial blocks. This proves both exact packing and hitting numbers.

For squares (\(r=2\)) this yields \(2pq-2\) exactly, including both \(p,q\ge3\), versus the earlier \(2(q-1)\) path gadget when \(p=1\). In particular the worst-case local cost is quadratic in \(d\), not linear. The construction uses no spare coordinate.

## 4. Every minimum divisible set actually occurs as a leftover

**Theorem 3.** \(Q_d\setminus U\) has a coordinate \(r\)-face partition for every odd rectangle (1). Thus the minimum nonempty divisible sets are exactly the possible \(2^r\)-vertex leftovers of partial \(r\)-face packings, not just algebraic obstructions. If \(U\) is not itself a face, these partial packings are maximal.

Use the same induction as in Section 3 with two labelled paths per block, now allowing their odd lengths to differ. For each \(p_i>1\), choose a Hamiltonian cycle in \(Q_{p_i}\); the reflected binary Gray code gives such a cycle (successive entries including wrap differ in one bit). The two arcs from \(0^{p_i}\) to \(1^{p_i}\) each have odd length because the endpoints have opposite parity, and their interiors partition all other vertices of that block. For \(p_i=1\) take the same single edge twice, with empty interiors. In the induction the two inner absorbers partition the inner cube minus \(U'\). For either outer path, every interior row sees both inner absorbers on its two incident edges, together with the included \(U'\) row. Hence it is entirely covered by that absorber. At either common endpoint row the two constructed absorbers supply the two disjoint inner absorbers, covering all but \(U'\). The two full absorbers therefore partition the product cube minus \(U\). Each is tileable by the preceding path-edge pairing argument, which did not require the two paths to have equal lengths. Their union has a partition.

If some ambient coordinates lie outside the blocks, apply this construction in the fixed-coordinate slice of \(U\); tile each other slice using any fixed \(r\) block coordinates (there are at least \(r\)). Xor-translation handles general \(a\). This proves the theorem. A further disjoint face could be added to the partial packing only if the entire leftover, of size exactly \(2^r\), were a face.

## 5. Evidence and limits

The analytic proof handles all \(d,r,p_i\) under the stated assumptions. The companion [exact Python diagnostic](../sims/check-odd-rectangle-absorbers-director.py) verifies the literal tiling disjointness and coverage, face orientations, absorber cardinalities and complement partitions. Local execution printed PASS for 674 minimum constructions and 144 Hamilton-cycle complementary constructions; exhaustive minimum/divisibility counts for \(d\le4\) and also \(d=5,r=2\) agree with (3). An initial wider diagnostic exceeded the local runtime and was narrowed; the proof does not depend on these finite ranges. No full Lean formalization is claimed.

The lattice characterization comes from the existing note; odd rectangles also relate to minimum Reed–Muller codewords, but this proof handles the integral signs and gives a self-contained classification. Scoped searches for punctured-hypercube tilings and rectangle absorption did not identify this precise optimal theorem; priority still requires independent review. The local results do not assert a global reservoir for arbitrary large leftovers. That obstacle is bypassed for the original counting asymptotic by the separate common-leftover recursive completion theorem, not by extrapolating local absorption.
