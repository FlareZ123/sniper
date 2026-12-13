# Prime-independent orbit order for arbitrary abelian exponent spread two

**Author-level theorem (Agent 15, 2026-12-13).** Let $p$ be any prime, $b\ge1$, $a=b+2$, and $G=(C_{p^a})^r\oplus(C_{p^b})^s$, with nonnegative multiplicities. Write $P(G)=\operatorname{AutCl}(G)$, ordered by automorphic inclusion. The entire finite poset has the following prime-independent model, including cases with no lattice structure.

## 1. Statement

The labels are multisets of three kinds of ambient-subgroup pair:

* $P_u$ uses one high coordinate $x$ of order $p^a$, with subgroup $\langle p^{a-u}x\rangle$, $0\le u\le a$.
* $Q_v$ uses one low coordinate $y$ of order $p^b$, with subgroup $\langle p^{b-v}y\rangle$, $0\le v\le b$.
* $E_{u,v}$ uses one high and one low coordinate, with subgroup $\langle p^{a-u}x+p^{a-u-1}y,\ p^{b-v}y\rangle$, $2\le u\le b+1,\ 0\le v\le u-2$.

Zero-length generators are omitted. Each multiset consumes exactly $r$ high and $s$ low coordinates. Its representative is the direct sum of the indicated pairs. Every orbit has exactly one such multiset.

For two multisets $S,T$, use their copies of high coordinates as left/right vertices of a high bipartite graph, and their low coordinates for a low bipartite graph. An entry refers to the source object and target object containing those coordinates. The edges are precisely:

| Source, target | High edge | Low edge | Constraint if both are available |
|---|---|---|---|
| $P_u,P_U$ | $u\le U$ | — | — |
| $P_u,E_{U,V}$ | $u\le V+1$ | — | — |
| $E_{u,v},P_U$ | $u\le U$ | — | — |
| $Q_v,Q_V$ | — | $v\le V$ | — |
| $Q_v,E_{U,V}$ | — | $v\le V$ | — |
| $E_{u,v},Q_V$ | — | $u\le V+1$ | — |
| $E_{u,v},E_{U,V}$, $u\le V+1$ | yes | yes | independent |
| $E_{u,v},E_{U,V}$, $u>V+1$ | $u\le U$ and $v\le V$ | same | tied |

All other entries are absent. The inclusion criterion is simply

> $S\le T$ if and only if **both graphs have a perfect matching**.

It is unnecessary to solve simultaneous polynomial equations or enumerate elements of $G$. Perfect matching is polynomial-time in the numbers of ambient cyclic summands.

There are $M=b(b+1)/2$ mixed types. The number of orbits is

$$
\sum_{t=0}^{\min(r,s)} {M+t-1\choose t}{a+r-t\choose r-t}{b+s-t\choose s-t}.
$$

Indeed $t$ mixed objects consume $t$ coordinates of each size; the rest are pure objects. The case $r=0$ or $s=0$ reduces to the usual rectangle partition count. The empty matching is allowed.

By the gap-component theorem ([previous proof](orbit-support-rigidity-agent15.md)), any abelian primary group whose exponents lie in $\{b,b+1,b+2\}$ splits at the orbit-poset level into the two-extreme component above and an independent middle rectangle. Thus prime independence and exact isomorphism classification extend to every finite abelian group with all primary exponent spreads at most two, and also to products whose nontrivial gap components of larger spread have exactly two cyclic factors (the known rank-two case). The signature is a multiset of isolated rectangle pairs $\{a,m\}$ and coupled tuples $(a,b,r,s)$ with $a>b+1$; these larger-gap tuples have $r=s=1$ in the latter extension. Coupled parameters are ordered by exponent, not interchangeable. Necessity follows from intrinsic recovery; sufficiency follows from the prime-independent models and Cartesian products. Arbitrary larger-spread coupled components remain outside this theorem.

## 2. Normal-form existence

Use additive notation. Put $X=(\mathbb Z/p^a)^r$, $Y=(\mathbb Z/p^b)^s$. A nonzero socle vector has high type if its low component is zero and low type otherwise. We use the following cyclic decomposition of $H\le X\oplus Y$: its cyclic generators can be chosen so that their socles of high type form a basis of $H[p]\cap X$, and their remaining socles form a complementary basis. To see this, choose a simultaneous adapted basis of $H[p]$ for the two flags $H[p]\cap X\subset H[p]$ and $(p^jH)[p]$ (choose complements of intersections in descending order). Lift a basis vector of the latter flag depth $j$ to $h$ with $p^jh$ equal to that vector. The resulting cyclic summands inject into $H$, since their socle vectors are independent; their orders multiply to $|H|$, because the dimensions of $(p^jH)[p]$ give the cyclic lengths. Hence they form a direct sum. This is the special case of the flag-lifting argument in the preceding manuscript.

Write the sum of low-type summands as $H_L$. Projection of $H_L$ to $Y$ is injective, since any nonzero kernel contains a nonzero order-$p$ element and every nonzero socle vector of $H_L$ has nonzero low component. Its graph map into $X$ has image in $X[p^b]=p^2X\cong(C_{p^b})^r$. A homomorphism from a subgroup of a $p^b$-bounded abelian group into $C_{p^b}$ extends to the whole group: adjoining a coset of order $p^k$, its image must solve $p^kz=w$ with $w$ killed by $p^{b-k}$, so a solution exists; proceed by induction. Extend each coordinate of the graph map and shear to put $H_L$ in $Y$. The high-type summands remain high type under this automorphism, so their projection to $X$ is injective. Consequently $H\cap Y=H_L$.

By the homocyclic Smith normal form, choose bases so that $L=H\cap Y$ is diagonal of lengths $v_j\in[0,b]$, and the projection $K\le X$ of the high-type summands is diagonal of lengths $u_i\in[0,a]$. There are lifts

$$
z_i=p^{a-u_i}x_i+w_i,\qquad w_i\in Y[p^{u_i-1}],
$$

for $u_i>0$. The subgroup is generated by these and the pure low elements $p^{b-v_j}y_j$. The assertion on $w_i$ is exactly the high-socle condition. Columns $u_i=0$ have no generator, and $u_i=1$ have $w_i=0$. At $u_i=a$ any $w_i$ is removable by a shear $X\to Y$. For $2\le u_i\le b+1$ the low component is divisible by $p^{a-u_i-1}$; a shear $X\to Y$ removes all terms divisible by $p^{a-u_i}$. The residual data are coefficients $c_{ji}\in\mathbb F_p$ in

$$
w_i=p^{a-u_i-1}\sum_j c_{ji}y_j .
$$

An entry is irrelevant and can be set to zero if $v_j\ge u_i-1$, by subtracting a generator multiple from $L$. Thus the active entries have $v_j\le u_i-2$.

Sort rows by nondecreasing $v_j$, columns by nonincreasing $u_i$. Adding a multiple of an earlier row to a later row is induced by a low-coordinate shear $y_j\mapsto y_j+c y_l$, which preserves $L$ since $v_j\le v_l$. Adding a multiple of an earlier column $k$ to a later column $i$ is induced (up to sign) by $x_i\mapsto x_i+c x_k$, preserving $K$, then subtracting $c p^{u_k-u_i}z_k$ to restore the high-coordinate generator. The exponent in the low term matches exactly $a-u_i-1$. These operations are well-defined on the active matrix: if a source entry is irrelevant, its destination is irrelevant too, because rows only increase $v$ and columns only decrease $u$. Any newly irrelevant entry can again be removed, and any higher terms removed by shears. Row and column scaling by units is also allowed.

In the earliest remaining nonzero row choose its earliest remaining nonzero column. Normalize the pivot to one, clear its column below it by the allowed row operations, then its row to the right by the allowed column operations. Earlier entries in the pivot row or column are already zero (or belong to isolated, previously processed pivots). Ignore irrelevant entries. Delete the pivot row and column and iterate. No operation on remaining rows and columns spoils a previously isolated pivot. The final matrix is a partial permutation matrix, with one active nonzero entry per used row and column. Each such pair is exactly $E_{u_i,v_j}$; all unused coordinates give $P_{u_i}$ or $Q_{v_j}$. This proves existence without any restriction on $p,r,s,b$.

## 3. Uniqueness of the multiset

For completeness the relevant finite Krull–Schmidt argument is short. Work in the category of pairs $(A,U\le A)$, morphisms being group homomorphisms mapping the specified subgroup into the specified subgroup. Direct sums and projections preserve pairs. For an endomorphism $f$ of a finite pair, sufficiently high powers give the Fitting decomposition $A=\ker f^n\oplus\operatorname{im} f^n$, and $U$ splits in the same way (apply the identical Fitting argument to $f|_U$). Thus every endomorphism of an indecomposable nonzero finite pair is a unit or nilpotent. Its nonunits form an ideal: a product involving a nonunit cannot be a unit on a finite pair, and if nonunits $x,y$ had unit sum $s$, then $s^{-1}x$ would be nilpotent, making $1-s^{-1}x=s^{-1}y$ a unit, contradiction.

If two sums of indecomposable pairs are isomorphic, inclusion and projection onto the first summand $A_1$ express its identity as the sum of endomorphisms factoring through each summand $B_j$ of the other sum. One is a unit by the ideal property. The corresponding factor map $A_1\to B_j$ is split injective in the category; since $B_j$ is indecomposable, it is an isomorphism. As the projection onto $B_j$ restricts to an isomorphism on $A_1$, the common pair is also the direct sum of $A_1$ and the other $B$-summands: subtract the unique lift of the $B_j$ projection, using maps preserving subgroups. Quotient by $A_1$ (and by the specified subgroup part there) cancels the matched pair, leaving two isomorphic complementary pair sums. Induct. This proves uniqueness of indecomposable summands with multiplicities.

Pure objects $P_u,Q_v$ are indecomposable because their ambient groups are nonzero cyclic $p$-groups. A decomposition of $E_{u,v}$ into nonzero pairs would have two cyclic ambient summands of exponents $a,b$, hence give a pure pair $P_U\oplus Q_V$ up to ambient automorphism. The characteristic socle flag and the subspaces $(p^jH)[p]$ identify $U=u,V=v$: the high socle persists to depth $u-1$, and the low one (if nonzero) to $v-1$. For $E_{u,v}$, the generator $z=p^{a-u}x+p^{a-u-1}y$ has order $p^u$ and height $a-u-1$ in the ambient group, i.e. is in $p^{a-u-1}G$ but not $p^{a-u}G$. Every element of order $p^u$ of $P_u\oplus Q_v$ has height $a-u$: its high coordinate has exactly that valuation, and its low coordinate is divisible by $p^{b-v}$ with $b-v\ge a-u$. Heights are characteristic. Therefore $E_{u,v}$ is indecomposable. Distinct $E$ types are distinguished by the same filtered socle lengths; distinct pure types are distinguished by ambient and subgroup orders. Krull–Schmidt now gives precisely the uniqueness asserted in §1.

## 4. Exact local residue conditions

An ambient endomorphism of $X\oplus Y$ is invertible exactly when its high-to-high and low-to-low diagonal blocks modulo $p$ are invertible: mod $p$, the low-to-high block is zero, so the reduction is triangular; surjectivity mod $p$ implies surjectivity by iterating $G=\operatorname{im} f+pG$. Relative to a source and target primitive pair, use coefficients

$$
\begin{pmatrix}\alpha&p^2\beta\\\gamma&\delta\end{pmatrix}.
$$

Delete absent rows/columns. Let $A=\alpha\bmod p,D=\delta\bmod p$ denote the two possible same-exponent residues. A pair morphism must take every source subgroup generator into the target subgroup. We determine *all* attainable residues (not only a necessary support pattern).

For a target $P_U$, a nonzero high residue sends the high or mixed generator to a high element of order $p^u$; in the mixed case the low-to-high contribution is divisible by an extra $p$. Hence $A\ne0$ is allowed iff $u\le U$ (the zero-length case is vacuous). Any allowed residue is realized with off-diagonal coefficients zero. For target $Q_V$, a source $Q_v$ requires $v\le V$ for $D\ne0$, while a source $E_{u,v}$ requires $u-1\le V$ because its mixed generator has low term $p^{a-u-1}(\delta+p\gamma)$. Again these conditions suffice with off-diagonals zero.

For a target $E_{U,V}$, membership of an element $(x',y')$ is equivalent to $p^{a-U}\mid x'$ and

$$
y'-p^{a-U-1}q\in p^{b-V}Y,\qquad x'=p^{a-U}q .
$$

The choice of $q\bmod p^U$ does not matter. A source $P_u$ with $A\ne0$ first requires $u\le U$; for $u>0$ its low term differs from the required target low term by $p^{a-u-1}(p\gamma-\alpha)$, provided $u<a$. Thus it is possible iff $u\le V+1$; this implies $u\le U$, since $V\le U-2$. The $u=0$ constraint is vacuous and $u=a$ cannot work. For a source $Q_v$ with $v>0$, the image of its generator has high term $p^{a-v}\beta$ and low term $p^{b-v}\delta$; if the high term is in the target projection, its required low term is $p^{a-v-1}\beta=p^{b-v+1}\beta$. A nonzero $D$ therefore requires $v\le V$, and the condition is sufficient by setting $\beta=0$. This includes $v=0$ vacuously.

For $E_{u,v}\to E_{U,V}$, the mixed generator has image

$$
\big(p^{a-u}(\alpha+p\beta),\quad p^{a-u-1}(\delta+p\gamma)\big).
$$

Its high projection requires $A=0$ if $u>U$. Whenever that projection belongs to the target, the difference between its low coordinate and the target-required term is

$$
p^{a-u-1}(\delta-\alpha+p(\gamma-\beta)).
$$

This expression holds also for $u>U$: divisibility of $\alpha+p\beta$ by $p^{u-U}$ gives the valid quotient $q$. If $u-1>V$, membership therefore forces $A=D$. The image of the pure low generator (if present) forces $D=0$ when $v>V$, by the preceding pure-low calculation. We have exactly three constraints:

$$
A\ne0\Rightarrow u\le U,\qquad D\ne0\Rightarrow v\le V,\qquad u>V+1\Rightarrow A=D.
$$

If $u\le V+1$, the bounds $v\le u-2$ and $V\le U-2$ imply $u\le U,v\le V$. The residues are then completely free. Otherwise they are equal, and if either length constraint fails both must vanish. All these residue pairs are realizable: set $\beta=\gamma=0$, take lifts of the two residues; in the tied case use the same lift for $\alpha,\delta$, and if both are zero use the zero map. This proves sufficiency even when equality modulo higher powers could otherwise matter.

Blocks with neither same-exponent entry can always use the zero map. In every case the conditions hold over the whole field $\mathbb F_p$, not just for binary residues. Because the subgroup is a direct sum over source objects and membership in the target is componentwise, each primitive pair morphism can be chosen independently of every other. Therefore the only cross-matrix constraints are equalities tying precisely the indicated mixed-to-mixed entries at the same pair of object indices.

## 5. Simultaneous matching lemma and completion

A nonzero determinant of either residue matrix requires a perfect matching in its graph, by the determinant expansion. Conversely suppose the two graphs each have a perfect matching. View each as a partial function from the common set of source objects to target objects, with inactive source rows absent (a mixed source has one high and one low row). The same object pair may be a tied edge in both graphs. Choose a pair of perfect matchings maximizing their number of common *tied* edges.

Set all selected entries to one, also setting to one the paired entry of each selected tied edge; set every other residue to zero. This respects the local constraints. Each chosen matching remains a nonzero determinant term. If the high matrix had another nonzero determinant term, its matching could only use old high edges or tied edges selected in the low matching. At any source where the old matchings shared a tied edge, both available selections agree, so that row cannot change. At any changed source the new high edge must be the tied edge of the low matching. The alternative high matching therefore keeps all the common tied edges and adds at least one, contradicting maximality. The low matrix is symmetric. Each determinant has exactly one nonzero term, equal to $+1$ or $-1$, hence is nonzero over **every** field, including characteristic two. The local lifting construction gives an ambient automorphism sending $S$ into $T$. This proves the claimed order and all consequences.

This argument is deliberately stronger than a generic nonvanishing-polynomial argument (which would need a field-size bound). It works for any two partial-function matching systems with fixed active domains and ties at the same source-target object pair.

## 6. Evidence, limitations, and source scope

* [OrbitGapTwo15.lean](../sims/OrbitGapTwo15.lean), blob 69824b50f600ba7a30d619980b5f899b6d8bc881, kernel-checked nine declarations, standard axioms only: strict counting, existence of a bounded-score maximum, common-edge preservation and gain, the **full abstract simultaneous uniqueness lemma**, and exact mixed free/tied arithmetic. The concrete finite-group normal form, Krull–Schmidt, residue computation, and determinant bridge are proved in prose, not claimed formalized.
* [gap_two_check.py](../sims/gap_two_check.py), blob a586be2e5f157188d3f085124ac75219b6387ec8, enumerates actual homomorphisms of all primitive pair types, independently tests generator membership in the target subgroup, and compares all attainable residues. All 596 source-target residue tables for $(p,b)=(2,1),(3,1),(2,2),(3,2),(2,3)$ agree exactly. Finite corroboration only.
* This contributes to Ballal–Halder arXiv:2511.00433v1 §4(2), the question of isomorphic automorphic-subgroup orbit posets. It goes beyond just classifying abstract subgroup types, subgroup element orbits, or subgroup-embedding isomorphism classes: the complete automorphic-inclusion relation is explicit. Birkhoff's classical pair-classification problem and the recent Kosakowska–Schmidmeier–Schreiner paper (Arch. Math. 125 (2025), 235–246, DOI 10.1007/s00013-025-02150-w) concern embedding decompositions; the latter's stated elementary-subgroup/quotient scope does not cover this general order theorem. A November 2026 Schlegel preprint (arXiv:2611.20099v1) is reported in MathWorld to reduce bounded-exponent Birkhoff classification to the nilpotent-invariant-subspace category, but its full text was inaccessible during this invocation. Accordingly we do not assert novelty of the gap-two indecomposable list itself or claim to solve Birkhoff's problem. The explicit two-matching inclusion criterion is the substantive result, with priority and independent review still pending. No new complete original-question count.
