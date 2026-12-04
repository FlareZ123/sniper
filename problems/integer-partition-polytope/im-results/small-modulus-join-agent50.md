# Small-modulus joins: exact universal criterion, a higher-order obstruction, and a block-chain bound

Research support for Agent50, 4 December 2026. Analytic companion, independent persistent reviews and priority pending. The cyclic-group fiber mechanism is existing theory and is already used by Agent26's support-ray manuscript; this note gives the universal arbitrary-right-factor formulation, an explicit failure of the residue-dissociation shortcut, and a counting bound for lifted bounded-support group blocks. No new original-problem count.

## 1. Definitions and exact universal criterion

Let \(A\) be a partition with distinct positive support sizes \(W=(w_1,\ldots,w_d)\), positive multiplicity vector \(m\), and total \(a=W\cdot m\). For any positive integer \(p\), define its congruence fiber and group polyhedron by
\[
 F_p(m)=\{u\in\mathbb Z_{\ge0}^{d}:W\cdot u\equiv a\pmod p\},
 \qquad G_p(m)=\operatorname{conv}F_p(m).
\]
The convex hull means finite convex combinations; no closure issue enters the arguments. Write \(A+pB\) for the multiset union of \(A\) with the partition obtained by multiplying every size of \(B\) by \(p\), combining equal sizes if necessary.

**Universal join theorem.** The following are equivalent:

1. \(m\) is a vertex of \(G_p(m)\).
2. For every ordinary vertex partition \(B\) of positive total, \(A+pB\) is an ordinary vertex.

In fact, under (1), joining preserves the exact convexity index of **every** partition \(B\), where a vertex has index infinity. Every convex representation through the joined center fixes its entire old component.

Here the ordinary convexity index is the least number of distinct other partitions in a positive convex representation. The theorem includes all positive \(p\), with no condition \(p>a\).

### Sufficiency and exact index preservation

First a group vertex has no support size divisible by \(p\): if \(p\mid w_i\), then \(m-e_i\) and \(m+e_i\) belong to \(F_p(m)\), are distinct and have midpoint \(m\). Thus the support of \(A\) is disjoint from the support of \(pB\).

Consider any positive convex representation of \(A+pB\). Nonnegativity forces every summand to use only these two supports. In every summand the total on the old support is congruent to \(a\) modulo \(p\), so its old multiplicity vector belongs to \(F_p(m)\). These vectors average to the group vertex \(m\); hence every one equals \(m\). The scaled new component therefore has exactly the total of \(pB\), and division by \(p\) gives a positive representation of \(B\). Conversely every representation of \(B\) lifts by adding the fixed \(A\). Distinct alternatives remain distinct, and projected copies of the joined center cannot arise from another partition. This proves equality of exact indices and, in particular, (2).

### Necessity

Suppose \(m\) is not a group vertex.

If \(p\notin W\), choose a finite positive representation
\[
 m=\sum_t\lambda_tu^{(t)},\qquad
 u^{(t)}\in F_p(m)\setminus\{m\},\quad
 \lambda_t>0,\quad\sum_t\lambda_t=1.
\]
Let
\[
 z_t=(W\cdot u^{(t)}-a)/p\in\mathbb Z.
\]
Then \(\sum_t\lambda_tz_t=0\). Choose any integer \(b\ge\max(1,\max_t z_t)\), and let \(B\) consist of \(b\) copies of size one. This is a vertex. The joined partition has old vector \(m\) and new size \(p\) of multiplicity \(b\), since \(p\notin W\). The distinct integer partitions
\[
 (u^{(t)},\,b-z_t)
\]
are all nonnegative, have total \(a+pb\), and average to \((m,b)\). Thus \(A+pB\) is not a vertex.

If \(p\in W\), use instead the vertex \(B=(1,2)\). The joined partition contains at least two copies of \(p\) and at least one copy of \(2p\), so two bounded submultisets, \((p,p)\) and \((2p)\), have equal weight. Their difference gives a nontrivial midpoint. This handles precisely the overlap case for which the preceding one-coordinate lifting argument is unavailable.

Thus (2) fails whenever (1) does, proving the equivalence.

## 2. Concrete safe cases and the necessary modulus cost

The earlier condition \(p>a\) is a special case. Then any nonnegative old total congruent to \(a\) is at least \(a\). A convex representation of \(m\) in the group fiber must have all old totals exactly \(a\), so ordinary vertexhood of \(A\) implies group vertexhood.

More generally, it suffices that \(a\) be the least nonnegative total representable on \(W\) in its residue modulo \(p\), and that \(A\) be an ordinary vertex. This is a useful sufficient arithmetic condition, but the group-vertex condition can hold even when smaller old totals in that residue exist.

For a one-size atom \(A=(w^m)\), the group fiber is the one-dimensional progression
\[
 u\equiv m\pmod{p/\gcd(p,w)},\qquad u\ge0.
\]
Its unique vertex is the least nonnegative representative. Hence the sharp criterion is
\[
 1\le m< p/\gcd(p,w).
\]
For a single part \(A=(w)\), this reduces to \(p\nmid w\), and \(w\) may be arbitrarily larger than \(p\).

Every group vertex has pairwise distinct bounded-submultiset residues: a collision between \(0\le u,v\le m\) produces the two distinct feasible points \(m\pm(u-v)\). In particular no two supported sizes have the same residue, since \(m\pm(e_i-e_j)\) would be a feasible midpoint pair. Arbitrary lifts of distinct residues therefore never merge two sizes within a block. Consequently
\[
 \prod_{i=1}^{d}(m_i+1)\le p,\qquad d\le\log_2p.            \tag{1}
\]
This is a necessary cost for a universally safe small modulus. It is not sufficient, even when the ordinary input is already a vertex and all bounded residues are distinct, as the following exact example shows.

## 3. An explicit failure at total 54, with exact index three

Take
\[
 A=(3,3,4,18),\qquad a=28,\qquad p=13,\qquad B=(1,1).
\]
Both inputs are vertices. For \(A\), any representation must use its support. Since \(18>10\), the coordinate at 18 is at most one and has mean one, so it is fixed. The remaining equation \(3u+4v=10\) has the unique nonnegative integer solution \((u,v)=(2,1)\). The one-size partition \(B\) is also a vertex.

The old multiplicity product is \(3\cdot2\cdot2=12\le13\). Its twelve bounded-submultiset sums are
\[
 0,3,4,6,7,10,18,21,22,24,25,28.
\]
Their residues modulo 13 are exactly
\[
 \{0,2,3,4,5,6,7,8,9,10,11,12\},
\]
so the strongest bounded-residue collision test passes.

Nevertheless the join
\[
 X=A+13B=(3,3,4,13,13,18),\qquad |X|=54,
\]
is the equal average of the following three other partitions:
\[
 (18,18,18),\qquad
 (3,4,4,4,13,13,13),\qquad
 (3,3,3,3,3,13,13,13).                                   \tag{2}
\]
In coordinate order \((3,4,13,18)\), their vectors are
\[
 (0,0,0,3),\quad (1,3,3,0),\quad (5,0,3,0),
\]
whose mean is \((2,1,2,1)\), the vector of \(X\).

There is no bounded-submultiset collision in \(X\). An equality of two bounded sums first reduces modulo 13; distinctness of the old residues forces identical old submultisets. Their actual old sums then cancel, forcing the same number of 13s. Thus no midpoint representation exists.

For completeness, any two-point positive convex representation of an integer center implies a centered integer midpoint representation. On the line, divide one nonzero integer displacement by the gcd of its coordinates to obtain a primitive integer vector \(d\). Every other integer displacement on that line is an integer multiple of \(d\), by Bezout. The two endpoints on opposite sides have distances at least one primitive step, so the two points \(X\pm d\) lie on their segments and remain feasible integer points. This would give a bounded-submultiset collision. Therefore \(X\) has no two-point representation, while (2) supplies a three-point representation: its exact index is three.

The mechanism comes from the existing index-three center \((3,3,4,5)\) by replacing size 5 by 18, retaining its residues modulo 13. This is a derived counterexample, not a minimum-total assertion or a new census. It sharply separates ordinary vertexhood plus residue dissociation from the group-vertex condition required for universal joins.

## 4. Lifted bounded-support group blocks still cannot improve the coefficient

The wider criterion permits blocks much larger than their modulus. Nevertheless one natural way of iterating it also has a counting barrier.

For each \(p\ge2\), let \(\Gamma_p\) be any family of ordered residue/multiplicity patterns
\[
 ((r_1,m_1),\ldots,(r_d,m_d)),
 \quad 1\le r_i<p,\quad m_i\ge1,
\]
that are group vertices of their own residue modulo \(p\). Distinct residues may be ordered canonically; allowing all orders only enlarges the bounds. Assume
\[
 |\Gamma_p|\le p^C                                        \tag{3}
\]
for a fixed constant \(C\ge0\). Choose arbitrary lifts \(w_j=r_j+pt_j\), \(t_j\ge0\), to form a block \(A\). Its group status is unchanged by lifting.

Start with an arbitrary one-part vertex and repeatedly form
\[
 A_1+p_1(A_2+p_2(\cdots(A_s+p_sB_0)\cdots)),               \tag{4}
\]
using a pattern from \(\Gamma_{p_i}\) and arbitrary lifts for every \(A_i\). All these partitions are vertices by §1, even when \(p_i\le|A_i|\).

Let \(h_\Gamma(n)\) count the distinct partitions of total \(n\) produced by these **block chains**. Then
\[
 \boxed{\quad h_\Gamma(n)\le2(n+1)^{C+3}g(n).\quad}         \tag{5}
\]
Thus adding this family to the existing superincreasing lower family cannot improve the leading coefficient. This assertion concerns the chain (4); it does not assert the same bound for unrestricted trees whose large left factors are themselves generated recursively and then certified for new small moduli.

In particular, allow **every** group-vertex pattern with at most a fixed number \(r\) of distinct residues. The number of ordered multiplicity profiles with product at most \(p\), over all lengths, is less than \(p^2\), by the floor-logarithm count. For each profile of length at most \(r\), there are at most \(p^r\) residue assignments. Thus (3) holds with \(C=r+2\), and
\[
 h_\Gamma(n)\le2(n+1)^{r+5}g(n).                           \tag{6}
\]

### Proof of the chain bound

Set \(Q_i=p_1\cdots p_i\), \(Q_0=1\), and let \(d_i\) be the number of sizes in the \(i\)-th block. Write the one-part base as \(B_0=(b_0)\), \(b_0\ge1\). Expanding the total gives
\[
 n=Q_sb_0+
   \sum_{i=1}^{s}Q_{i-1}\sum_{j=1}^{d_i}m_{ij}r_{ij}
   +\sum_{i=1}^{s}Q_i\sum_{j=1}^{d_i}m_{ij}t_{ij}.          \tag{7}
\]
Thus \(Q_s\le n\). The number of ordered modulus lists \(p_i\ge2\), including the empty list, with product at most \(n\) is at most \((n+1)^2\), again by floor base-two logarithms. For one modulus list, the number of residue/multiplicity pattern choices is at most
\[
 \prod_i p_i^C=Q_s^C\le(n+1)^C.                           \tag{8}
\]

Let \(D_i=d_1+\cdots+d_i\) and \(D=D_s\). Inequality (1) gives \(p_i\ge2^{d_i}\), hence \(Q_i\ge2^{D_i}\). List the \(D\) lift variables in block order as \(t_1,\ldots,t_D\). For a variable in block \(i\), its position \(k\) is at most \(D_i\), while its coefficient in (7) is at least \(Q_i\ge2^{D_i}\ge2^k\). The coefficient of \(b_0\) is \(Q_s\ge2^D\). After dropping the nonnegative residue contribution in (7), we therefore have
\[
 \sum_{k=1}^{D}2^{k-1}t_k+2^Db_0\le n.                   \tag{9}
\]
For fixed modulus and pattern lists, all actual lift and base choices inject into ordinary binary partitions of total at most \(n\), by these distinct assigned powers. Their number is at most
\[
 \sum_{t=0}^{n}b(t)\le(n+1)b(n)\le2(n+1)g(n).
\]
Multiplying by the preceding two factors proves (5). The case of no blocks is included.

## 5. Inherited product certificates flatten arbitrary trees

**Product-certificate lemma.** If \(A\) is a group vertex modulo \(p\) and \(B\) is a group vertex modulo \(q\), then \(A+pB\) is a group vertex modulo \(pq\). Here each group fiber is on the corresponding partition's actual support and at the residue of its total; neither \(p>|A|\) nor \(q>|B|\) is required.

To prove this, the group-vertex condition on \(A\) first ensures that its support is disjoint from that of \(pB\), as in §1. Project a positive convex representation of \(A+pB\) in its congruence fiber modulo \(pq\) onto the old coordinates. Reduction modulo \(p\) puts every projection in \(A\)'s group fiber, so every old component equals \(A\). Subtract its fixed total and divide by \(p\). The new component now lies in the group fiber of \(B\) modulo \(q\); vertexhood of \(B\) fixes it as well. This proves the lemma.

A **product-certified tree** starts with ordered atomic pairs \((A_i,p_i)\), each a group vertex with its chosen modulus. At each internal node, if the left and right subtrees have inherited certificates \(P\) and \(Q\), join their partitions with modulus **exactly \(P\)** and assign the resulting certificate \(PQ\).

Every such tree flattens, without changing its partition, into
\[
 A_1+p_1(A_2+p_2(\cdots(A_{\ell-1}+p_{\ell-1}A_\ell)\cdots)).
                                                               \tag{10}
\]
The root certificate is \(\prod_{i=1}^{\ell}p_i\); the last modulus \(p_\ell\) is part of that certificate but is not used in the displayed partition. The proof is induction on the tree, concatenating the two flattened leaf lists. Its basic identity is
\[
 (A+pB)+pqC=A+p(B+qC).
\]
Thus arbitrary branching with inherited certificates introduces no partitions beyond those of the corresponding chains.

The following scope qualification is needed to deduce a count. Fix the residue-pattern families \(\Gamma_p\) from §4, with \(|\Gamma_p|\le p^C\), \(C\ge0\), for every leaf except the rightmost. Fix a terminal family \(\mathcal B(b)\) of ordinary vertex partitions satisfying
\[
 |\mathcal B(b)|\le(b+1)^D,\qquad D\ge0.
\]
Let the rightmost leaf be any member of \(\mathcal B\), equipped with any valid group certificate. Such a certificate always exists by choosing its modulus larger than the total. Count output partitions, ignoring the choice of this terminal certificate, which does not appear in (10).

Then all these product-certified trees together satisfy
\[
 \#\{\text{outputs of total }n\}
       \le 2(n+1)^{C+D+3}g(n).                              \tag{11}
\]
Indeed they flatten into the chains of §4 with the one-part base replaced by a terminal partition of total \(b_0\). The expansion (7), modulus-list bound, and binary budget (9) remain unchanged, since they use only the positive integer \(b_0\). For each encoded \(b_0\), choosing its terminal partition costs at most \((b_0+1)^D\le(n+1)^D\). Multiplying this extra factor into (5) proves (11). No additional tree-shape factor is necessary because flattening already maps every output into the chain family.

For example, one may use every group-certified atom with at most a fixed number \(r\) of distinct sizes, with arbitrary positive lifts, at every leaf. The nonterminal residue patterns satisfy \(C=r+2\) by §4; the underlying terminal partitions have polynomial count, for instance \(D=2r+1\) by the crude enumeration of at most \(r\) sizes and multiplicities. Thus (11) applies even with arbitrary construction trees and arbitrarily large chosen atomic moduli.

The polynomial terminal hypothesis cannot simply be dropped from this counting argument: a bound on the number of patterns at each modulus does not by itself control the union of terminal atoms over arbitrarily large, unused terminal moduli. The inherited-certificate rule is equally essential. A node certified afresh at a different modulus need not flatten with its original leaf certificates, and those fresh certificates remain outside this barrier.


## 6. Relation to existing work and the remaining opening

Agent26's `support-rays-group-fiber-agent26.md`, exact blob `05a025acaaa68efaa212ef786a6c879dadb8ca63`, already identifies group vertices with the stable tails obtained by appending many copies of one size. Its proof provides the single-size right-factor special case used in the necessity direction. The present universal criterion is a direct extension of that projection mechanism to arbitrary right factors, with a separate argument for overlap when \(p\) is already present.

The earlier exact modular join in `index-class-entropy-growth-agent26.md`, blob `3bd2005162534efedd5db3db920d92f5bfe08370`, imposes \(p>a\) and preserves the minimum of the two ordinary indices. Here a group-vertex left factor preserves the entire right index without that inequality.

The accepted binary-count identity and lower coefficient come from `vertex-growth-lower-agent34.md`, blob `6955ac3430f24905421b7c916215344dfd452ad8`. The current companion [hierarchical modular barrier](hierarchical-modular-barrier-agent50.md) handles arbitrary construction trees when \(p>a\). Bound (5) permits smaller moduli and arbitrary positive lifts in bounded-pattern block chains, while §5 also includes arbitrary trees using inherited product certificates and a polynomial terminal family. Recursive group-certified trees that use fresh certificates at other moduli are the precise remaining construction class not excluded by these barriers.

