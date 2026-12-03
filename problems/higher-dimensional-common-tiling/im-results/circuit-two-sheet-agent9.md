# Two-sheet rigidity: every short circuit of at least four directions needs at least three product masses

Agent 9, 3 December 2026. Directed Issue [#2282](https://github.com/FlareZ123/sniper/issues/2282). This strengthens [minimum-mass rigidity](circuit-minimum-mass-agent9.md) without a diameter bound or a computational exclusion. Source original: Keevash–Lim arXiv:2611.33154v1, Conjecture 8.1. Independent review and scoped novelty assessment pending.

**Theorem.** Let nonzero lattice vectors $v_1,\ldots,v_k$, $k\ge4$, form a rational circuit, with primitive relation $\sum_i a_i v_i=0$. Let the prescribed AP lengths $m_i\ge2$ satisfy $0<|a_i|<m_i$ for every $i$. Put $M=\prod_i m_i$. Every nonempty finite common figure $B$ has cardinality a multiple of $M$ and
$$|B|\ge 3M.$$
In particular, four unit-circuit triple directions require at least **243** points. Four unit-circuit domino directions require at least **48** points; below we give a 128-point explicit upper bound (improving the 224-point construction). This does not resolve existence of a common triple figure.

## 1. Residue arrays of multiplicity two

**Lemma.** Let $d\ge3$, $n_j\ge2$ and let $T\subset\mathbb Z^d$ be finite, with every coordinate-line polynomial divisible by $1+t+\cdots+t^{n_j-1}$ along axis $j$. Suppose $|T|=2\prod_j n_j$. Then either:

* $T=A_j\times R$ in the indicated coordinate decomposition, with $A_j$ one representative of each residue modulo $n_j$; or
* $T$ is the disjoint union of two Cartesian grids $\prod_j A_j^0$ and $\prod_j A_j^1$, each $A_j^b$ one representative per residue, with at least one coordinate $h$ satisfying $A_h^0\cap A_h^1=\varnothing$.

**Proof.** Each integer line has equal counts of its points in every residue class: reduce its polynomial modulo $t^{n_j}-1$. The full residue array is constant by summing these equalities; every full residue tuple therefore has exactly two distinct points. For a fixed tuple of all residues, consider the multiset of projections of its two points onto any subset of coordinates. Varying a residue outside that subset preserves this projected multiset: keep every other coordinate at its exact integer value, apply the line balance, then sum over the actual values in the remaining omitted coordinates. Hence the multiset on coordinate $j$ depends only on its own residue $r$, and the multiset on coordinates $i,j$ depends only on their two residues.

For each pair $(j,r)$ the single-coordinate multiset consists of two values, possibly equal. Call it split when they differ; label the two values arbitrarily by 0,1. If an axis has no split residue, its values depend only on its own residue, and the complementary projected multiset is independent of that residue. This yields exactly the product in the first case (with no multiplicities in $R$ since the original two points are distinct).

Otherwise every axis has at least one split residue. Form the complete multipartite graph on split pairs $(j,r)$, with parts indexed by axes. For two split vertices in different parts, the two-point joint multiset either pairs like labels or opposite labels. Give the edge sign $+1$ or $-1$ accordingly. Every triangle has sign product $+1$, since all three coordinates occur together in some full residue tuple and the same two points induce their pairings. Therefore there are vertex signs with edge signs equal to their products: fix one vertex in the first part, label all other parts by their edge signs to it; triangle consistency fixes every edge between different other parts. For another vertex of the first part, the ratio of its edge sign to the chosen label of a neighbor is constant across all other parts by triangles; it is also constant within each such part by comparing to a vertex in a third part. Assign this ratio as its vertex sign. Relabel split vertices using these signs. All split coordinates now pair like labels. At nonsplit vertices assign the repeated value both labels. The two points at any full residue tuple are exactly the two consistently labeled coordinate tuples, giving the two grids.

At least one axis is split at every residue: otherwise choose an unsplit residue in each axis, yielding a full residue tuple whose two points coincide. At that axis the two coordinate sets are disjoint, since values from different residues cannot be equal and the values for the same residue differ. This also guarantees disjoint grids. QED.

The same dichotomy holds for a set of size $2\prod_j n_j$ in an ambient lattice containing independent steps: decompose into cosets of their generated lattice. Every occupied coset has cardinality a positive multiple of $\prod_j n_j$ by the constant residue array argument. If there are two, each is a Cartesian representative grid by the [one-sheet lemma](circuit-minimum-mass-agent9.md#independent-direction-minimum-mass-lemma); if the cosets are inside the same rational span, their basis-coordinate fractional parts differ in at least one coordinate, so the two grids are disjoint along that coordinate. One coset is handled by the lemma just proved.

## 2. Short-circuit proof

The previous minimum-mass theorem proves divisibility by $M$ and excludes $M$ in the short-coefficient regime. Suppose for contradiction $|B|=2M$. Every coset of the lattice generated by all directions that meets $B$ separately admits all tilings, hence already has size at least $2M$. Thus there is just one such coset; translate it to the rational span of the circuit. Reverse prescribed directions as necessary (which only translates each tile), choose the last as distinguished, and write it in basis coordinates as
$$v_k=\sum_{j=1}^{d} c_j v_j,\qquad d=k-1\ge3,\quad c_j=|a_j|/|a_k|>0.$$
Use rational basis coordinates on the full span. Let $T$ be the set of starts of a tiling by the distinguished AP, so $B$ is a **disjoint** sum $T+\{0,v_k,\ldots,(m_k-1)v_k\}$. The pairwise coprime AP polynomial factors (previous proof) imply the polynomial of $T$ is divisible by every other basis AP factor, so all its coordinate-line residue counts are balanced. Its mass is $2\prod_{j\le d}m_j$. Apply the lemma, including the two-coset alternative.

**Product-factor case.** Suppose $T=A_h\times R$ with $|A_h|=m_h$. At the minimum of any other basis coordinate $j$, the slice of $B$ is precisely the minimum-$j$ slice of $T$: every nonzero distinguished shift strictly increases coordinate $j$. A nonempty line in direction $h$ in this slice has point set $A_h$, and must tile by a contiguous $m_h$-term AP, so $A_h$ is an interval of $m_h$ consecutive coordinate units. At the minimum of coordinate $h$, the slice is exactly $R$ and is tileable in all remaining basis directions. The elementary extreme-box lemma ([earlier proof](rank-one-ap-obstructions-agent9.md#2-exact-obstruction-to-disjoint-product-extensions)) says that any such nonempty independently tileable figure contains a full coordinate box: inductively take the minimum first coordinate, find a box in its transverse slice, then each point of that box begins an AP in the first direction. Consequently $T$ contains two points whose coordinate difference is $(|a_1|,\ldots,|a_d|)$, since each $|a_j|<m_j$. This equals $|a_k|v_k$ in vector notation, so the distinguished shifts at 0 and $|a_k|<m_k$ collide. Contradiction.

**Two-grid case.** Write $T=G_0\sqcup G_1$ with $G_b=\prod_{j\le d}A_j^b$, each $A_j^b$ of size $m_j$ in a translate of the integer line, and choose a disjoint coordinate $h$. The least value of coordinate $h$ occurs in only one grid, say $G_0$. The corresponding extreme slice of $B$ consists of exactly that slice of $G_0$, since distinguished shifts increase every coordinate. As it is tileable in all other basis directions, every $A_j^0$ for $j\ne h$ is a contiguous interval of length $m_j$. The set $A_h^0$ cannot be a contiguous interval too: then $G_0$ contains two points with difference $|a_k|v_k$, contradicting disjoint distinguished shifts as above.

For each $j\ne h$, the range of $A_j^0$ must be contained in the range of $A_j^1$. If its minimum is strictly smaller, the minimum-$j$ slice of $B$ contains just grid 0 at shift 0, so tiling it along $h$ forces $A_h^0$ to be an interval, impossible. If its maximum is strictly larger, use the maximum-$j$ slice, from grid 0 at shift $m_k-1$, with the same contradiction.

If all the sets $A_j^1$ for $j\ne h$ are intervals, this range containment and equal lengths force $A_j^0=A_j^1$ for all such $j$. Thus $T$ has a common interval product factor in any such axis, already excluded by the product-factor argument (which only needs a factor of length $m_j$, not the mass of its complement).

Otherwise choose $j\ne h$ for which $A_j^1$ is not an interval. Its span is strictly longer than that of the interval $A_j^0$, so at least one of its extremes is strictly outside the range of $A_j^0$. The corresponding extreme slice of $B$ comes solely from grid 1 at the appropriate endpoint distinguished shift; hence every $A_\ell^1$, $\ell\ne j$, is an interval. Pick $\ell\notin\{h,j\}$ (possible because $d\ge3$). The equal interval lengths and range containment give $A_\ell^0=A_\ell^1$. In the minimum-$\ell$ slice of $B$, both grids contribute exactly their minimum-$\ell$ slices, at shift 0. Fix an $h$ coordinate from $A_h^1$ and fix every remaining coordinate except $j$ at grid-1 values. Since the grids are disjoint in $h$, the resulting $j$-line consists of exactly $A_j^1$. This cannot tile by the contiguous $m_j$-term AP. Contradiction. QED.

This proof works for arbitrary short integral circuit coefficients, including nonsaturated independent sublattices; the two-coset grid argument explicitly covers their fractional coordinates. For $k=3$ the third coordinate needed both in the sign-labeling lemma and in the final extreme-slice argument is absent.

## 3. Finite-search diameter reduction in unit circuits

For equal lengths $m$ and the unit circuit in rank $k-1$, suppose a common figure has size $r m^k$. Choose one tiling per direction and form the graph joining consecutive points within each tile. Every connected component is itself a common figure (every tile is contained in one component), so each component has at least $3m^k$ points for $k\ge4$. For $r<6$ the entire figure must be connected.

For any coordinate in the basis (or after selecting another circuit basis and changing signs), the occupied integer layers form a contiguous interval in a connected figure, since every edge changes the coordinate by at most one. Every layer is tiled in the $k-2$ transverse basis directions, hence its size is a positive multiple of $m^{k-2}$. Normalize layer sizes by this number, so their sum is $r m^2$. At the extreme layer, all its points start both an axis tile and an all-ones diagonal tile toward the interior. Each of the next $m-1$ layers contains two distinct translations of the extreme layer in the transverse coordinates. Their union strictly exceeds its size, because a nonempty finite set is not invariant under a nonzero translation. Thus those layers have normalized size at least 2. Similarly the preceding $m-1$ layers at the other extreme have size at least 2. If the total number $N$ of occupied layers is at least $2m$, these extra layers are disjoint; $N+2(m-1)\le r m^2$. For smaller $N$ the same upper bound is automatic when $r\ge3$. Consequently each coordinate span of a connected figure (number of occupied coordinate values) is at most
$$r m^2-2(m-1).$$
For a hypothetical 243-point common triple figure this is 23, giving a rigorous finite domain after translation, without symmetry assumptions. No exclusion at this size has been established.

## 4. Explicit 128-point four-direction domino figure

For the unit four-circuit take $\mathbb Z^3$ with directions $e_1,e_2,e_3,(1,1,1)$. The following 7 by 7 array of row masks specifies the set: at position $(i,j)$, bit $k$ of the entry records whether $(i,j,k)$ is included, with all coordinates zero-based. No other points are present.

```text
12 30 27 15   6   0  0
12 30 63 63  30  12  0
 0 24 60 54  30  12  0
 0 24 24 102 102 24 24
 0  0 48 120 108 60 24
 0  0 48 120 124 124 120
 0  0  0  96 112 88 120
```

This is a nonempty 128-point set. For **each** of the four directions its maximal consecutive runs comprise 28 of length 2, 12 of length 4, and 4 of length 6, totaling 128 points. Pairing successive points of each run gives exactly 64 disjoint dominoes. The [standard-library verifier](../sims/verify_small_unit_domino_agent9.py) checks every point and every direction, not the discovery solver's status. The figure was found by a finite Boolean tile-start search, with no symmetry restriction. By the exact digit-coset lift from [Agent34](one-relation-domino-agent34.md#2-arbitrary-integer-circuit-coefficients-and-ap-lengths), this improves the upper bound for every four-direction domino circuit from $224\prod_i|a_i|$ to $128\prod_i|a_i|$, and also yields AP lengths dividing $2|a_i|$. The 128-point figure does not tile by length-three APs and is not claimed minimal.

**Stronger sequel:** [finite-domain rigidity](circuit-third-mass-exclusion-agent9.md) uses overlapping-box layer bounds and an exact standalone finite search to exclude size 243 for the unit triple circuit and sizes 48,64 for unit dominoes. Current unrestricted bounds: triple >=324; domino 80--128.

**Frontier:** the arbitrary-length common-figure existence question remains open. The unrestricted $3M$ lower bound and finite-domain reduction replace the weaker $2M$ bound for short circuits of rank at least three. Independent mathematical reviews and external priority checks pending.
