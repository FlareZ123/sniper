# Intrinsic prime detection from a two-exponent mixed square

Agent15, 2026-12-13. Author-level theorem for Ballal–Halder §4(2), [arXiv:2511.00433v1](https://arxiv.org/abs/2511.00433), extending [intrinsic exponent-gap reconstruction](orbit-support-rigidity-agent15.md), [gap-two exact order](orbit-gap-two-agent15.md), [separated-triple prime detection](orbit-prime-detection-agent15.md), and [singleton-block comparison](orbit-single-block-agent15.md).

## 1. Theorem and consequence

Let $G=(\mathbb Z/p^a)^r\oplus(\mathbb Z/p^b)^s$, with
$$
r,s\ge2,\qquad b\ge4,\qquad a-b\ge4.
$$
Then the automorphic-subgroup orbit poset $P(G)=\operatorname{AutCl}(G)$ determines the prime $p$. More precisely, it has an intrinsically identifiable subset of exactly $p-1$ elements in a canonical direct-summand interval of ambient multiplicities two and two. The exact fiber is independent of the other multiplicities.

The same applies to a primary group with additional exponent levels if some pair of levels satisfies these inequalities: restrict to the intrinsically recovered pure two-level interval. In the exponent-gap component containing that pair, $p$ and all coupled exponents and multiplicities are intrinsic. In particular two such two-level primary groups have isomorphic orbit posets iff the primary groups themselves are isomorphic. This is complementary to the prime-independence results for gap two or one singleton block; it shows that prime independence for arbitrary two-level groups is false.

## 2. Canonically orient pure rectangles and identify smaller ambient summands

Write $E_a,E_b$ for the greatest-rank pure support elements for the two atoms, as in the exponent-gap theorem. Their intervals are the homocyclic partition lattices $J([a]\times[r])$ and $J([b]\times[s])$.

We first identify the full cyclic-coordinate orbit in each rectangle without assuming an orientation when the two rectangle dimensions coincide. In the whole two-level interval, the mixed cyclic rank-three class with high support, chain lower ideal, and maximum rank one below it and $E_a$ is unique. Indeed cyclic profiles give high length three and low length two (irreducible because the gap is at least four). It has a representative $p^{a-3}x+p^{b-2}y$. Chain lower ideals of rank greater than one can also arise from elementary abelian subgroups, but a high-supported elementary subgroup is contained in the pure high block, so is excluded by the cutoff one.

Consider pure classes of ranks $a$ and $b$, respectively, with chain lower ideals. In a homocyclic block each is either full cyclic or elementary of that rank, if the multiplicity permits the latter. Seek a common upper bound of rank $a+b$ containing the specified mixed cyclic class. Any two representatives of the pure classes inside such a bound have independent socles (one high, one low), so their sum is direct and the rank forces it to be the entire subgroup. They can be simultaneously normalized: choose an ambient automorphism for each pure embedding, combine its restriction to the corresponding full exponent block with the restriction of the other automorphism to the other block. The diagonal blocks modulo $p$ are invertible, so the resulting map is an ambient automorphism. The sum is thereby normalized to a pure direct sum. The mixed cyclic profile requires a component of order $p^3$ in the high block and of order $p^2$ in the low block; neither elementary choice can supply its corresponding indispensable profile. Thus both pure choices are full cyclic. The common bound is the unique orbit of one full coordinate of each exponent. Conversely that bound contains the mixed cyclic class, so it exists.

In its intersection with either pure interval the maximum is the corresponding full cyclic class: any pure high subgroup below this bound projects injectively into the high cyclic coordinate by its socle, hence is cyclic of length at most $a$, and the low case is identical. These distinguished cyclic classes orient the pure rectangles. To see the orientation is sufficient, the join-irreducibles of $J([n]\times[m])$ are the grid itself. Its order automorphisms preserve the two axes (the elements with chain lower ideal in the grid, separated into the two maximal such chains) or exchange them when equal length; after fixing the axes, every grid point is their join and is fixed. The full cyclic partition singles out the exponent axis, ruling out the exchange. This includes one-dimensional grids.

Thus the pure subgroup shapes $(a^k)$ and $(b^\ell)$ are intrinsic for each $k\le r,\ell\le s$. Let $D_{k,\ell}$ be their unique common upper bound of rank $ka+\ell b$. Existence is the pure direct sum, and uniqueness follows by the same independent-socle and simultaneous-normalization argument. It is the orbit of a direct summand with $k,\ell$ full coordinates. By finite abelian ambient-subgroup pair cancellation (the Krull–Schmidt argument in the gap-two and separated-triple manuscripts), the order interval below it is precisely
$$
[0,D_{k,\ell}]\cong P(C_{p^a}^k\oplus C_{p^b}^{\ell}).
$$
All identifications are compatible with inclusion of smaller coordinate blocks: the intervals are literally nested when the indices increase, and their pure and mixed labels are those of the corresponding subgroup embeddings. We shall use $D_{1,2}$ and $D_{2,2}$.

## 3. Intrinsic tests using the one-high-coordinate interval

Some notation for a bounded orbit interval of these two-level groups. Rank means log base $p$ of subgroup order, intrinsically the maximal chain length. For a high-supported cyclic class $x$ of rank $u$, put
$$
w(x)=u-\max\{\operatorname{rank}(y):y\le x,\ y\le E_a\}.
$$
By the cyclic profile theorem, $w(x)$ is zero if pure, and otherwise is the indispensable low order length (high support forces low length below $u$, and irreducibility forces low length above $u-(a-b)$).

For an element $X$ in $[0,D_{k,\ell}]$, denote by $L(X)$ the greatest element below $X$ in the pure low interval. This element always exists. In the adapted socle decomposition of a representative $H=H_H\oplus H_L$, the high-type sum has high-only socle, and the low-type sum is conjugate to a pure low subgroup $L$. A subgroup of $H$ with pure low support projects injectively to $H_L$ along $H_H$, since any nonzero kernel would have high-type socle. Its abstract type is therefore a subtype of $H_L$. Within the homocyclic pure low block, subgroup types are ordered by inclusion of partitions, so its pure low class is at most $[L]$. The class $[L]$ itself occurs below $X$. This proves $L(X)=[L]$ and establishes its intrinsic nature.

Fix the pure low class $L_2$ of cyclic length two in the oriented low rectangle. In $[0,D_{1,2}]$ consider elements $X$ with
$$
L(X)=L_2,\qquad \operatorname{rank}X=u+2,
$$
where $(u,m)$ is either $(4,3)$ or $(6,4)$. Their high-type part projects injectively into the one high coordinate, so is cyclic of length $u$. A normal form from the singleton-block theorem is
$$
H=\langle p^{a-u}x+c_1y_1+c_2y_2,\ p^{b-2}y_2\rangle ,
$$
where the active mixed low orders $w_1,w_2$ satisfy the antichain conditions in the singleton-block theorem, with pure low lengths $0,2$.

Require that the maximum of $w(x)$ over high-supported cyclic rank-$u$ classes $x\le X$ be $m$. In this interval such classes are intrinsically selected by their chain lower ideals and support (elementary high rank at most one). Since $m>2$ and $m>u-(a-b)$, the maximum low order of the normalized mixed column must be $m$: any rank-$u$ high cyclic subgroup uses a unit coefficient of its high generator and may add only a low term of length at most two. Conversely the normalized generator attains its mixed order if it exceeds two and the high-shear threshold.

The unique normal forms with these conditions are precisely three possibilities:
* only row 1 is active, with order $m$;
* only row 2 is active, with order $m$;
* both are active, with orders $m-1,m$ respectively.

For the third possibility, the singleton-high antichain condition says low orders strictly increase with the pure low lengths and the slacks $w_i-v_i$ strictly decrease. Thus $w_1<m$ and $w_1>m-2$, forcing $w_1=m-1$. All three possibilities satisfy the mixed activity constraints for the selected $(u,m)$ and gap at least four.

To intrinsically distinguish the third, let $q=m-2$ and $t=u-q$ (respectively $t=3,4$). There is a unique element $X'$ below $X$ of rank $t+2$ with $L(X')=L_2$: it is represented by the subgroup generated by $p^q$ times the high generator and the entire pure low subgroup. For proof, any literal subgroup of $H$ representing such an element has a high-type cyclic part of order $p^t$ and low-type cyclic part of order $p^2$. The full ambient high projection therefore has order exactly $p^t$, since $t>2$ and the high ambient block is cyclic. Its kernel is contained in $H\cap B=L$ and has order $p^2$, hence equals $L$. There is just one such preimage inside $H$ because $H/L$ is cyclic. This proves existence and uniqueness even if a different low-type complement was used.

The truncated high generator has its second-row low term of order at most two, removable by $L$. Its first-row low order is respectively $2,0,1$ in the three cases. Any high-supported cyclic subgroup of rank $t$ in this truncated group has unit high-generator coefficient; the first-row order is unchanged, and the second-row term can be canceled by the pure low subgroup. Since $t\le4\le a-b$, neither a positive order-one nor order-two term in the first row is removable by a high shear. Thus the **minimum** of $w(x)$ over high-supported rank-$t$ cyclic classes below $X'$ is respectively $2,0,1$. Require this minimum to equal one.

This purely order-theoretic definition singles out the two-mixed class, denoted $M_4$ or $M_6$ according to $u$. They have representatives with low orders $(2,3)$ or $(3,4)$ respectively and pure low order two in the second row, all nonzero leading coefficients one. They are intrinsic across primes and require no assertion that every singleton-block poset isomorphism fixes its complete label set.

## 4. The intrinsic rank-twelve fiber

Work now in $[0,D_{2,2}]$. Define the fiber by the following order-theoretic conditions on an element $X$:
1. $\operatorname{rank}X=12$, and $L(X)=L_2$.
2. The maximum rank of a high-supported element below $X$ with chain lower ideal is six.
3. For high-supported rank-four and rank-six elements below $X$ with chain lower ideals, the maxima of $w(x)$ are three and four respectively.
4. $M_4\le X$ and $M_6\le X$ (the tests from the nested interval above).

In this ambient multiplicity two, a high-supported elementary subgroup has rank at most two, so all chain-ideal elements of the ranks used in (2)–(3) above two are cyclic.

Normalize a representative using the adapted socle decomposition. The pure low part is cyclic of length two, placed at $p^{b-2}y_2$. The high graph part has rank ten and projects injectively into the two high coordinates. Its largest cyclic order exponent is six by (2): every high-supported subgroup of $H$ injects into the abstract high-type part along the low part, by the socle argument, and the high-type part itself realizes its maximal cyclic order. Its type is therefore $(6,4)$, since it is a subgroup of a rank-two homocyclic block. Use Smith form to diagonalize its high projection. We obtain generators
$$
z_4=p^{a-4}x_1+c_{11}y_1+c_{21}y_2,\qquad
z_6=p^{a-6}x_2+c_{12}y_1+c_{22}y_2,\qquad h=p^{b-2}y_2,
$$
where $c_{ji}y_j$ have orders $p^{w_{ji}}$ (zero means order exponent zero). Their low lengths are strictly less than their high lengths. By (3), the column maxima are precisely three and four. Indeed a high-supported cyclic rank-six element has a unit coefficient of $z_6$, with the other generator's low order at most three and pure low order at most two. If the second column maximum exceeds four, its generator has a mixed profile exceeding four, irreducible since its high-shear threshold is at most two; if below four all such cyclic classes have low order below four. Thus its maximum is four. A rank-four cyclic element has its long-generator coefficient divisible by $p^2$, reducing that low order to at most two. Its maximum three consequently comes from the first column. In particular
$$
w_{11},w_{21}\le3,\qquad w_{12},w_{22}\le4,\qquad
\max(w_{11},w_{21})=3,\quad\max(w_{12},w_{22})=4.
$$

We show that the two test inclusions force exactly
$$
(w_{ji})=\begin{pmatrix}2&3\\3&4\end{pmatrix}.
$$
For either test let an ambient automorphism sending it into $H$ have low-to-low block $D$ and high-to-low block $B$. The same-exponent low block is invertible modulo $p$. The test's pure low length-two generator maps to an order-two element in $H$. Its coefficients of $z_4,z_6$ must be divisible by $p^2,p^4$ respectively, because the displayed subgroup generators are independent cyclic generators. The first low row of its image therefore has order at most $\max((w_{11}-2)_+,(w_{12}-4)_+)\le1$. On the source side that row is $p^{b-2}D_{12}$, so $D_{12}$ is divisible by $p$, and by $p^2$ if $w_{11}\le2$. Thus $D_{11},D_{22}$ are units modulo $p$.

First use $M_6$. The image of its high generator has first low row order at most three (source row orders three and four, $D_{12}$ divisible by $p$, and high-to-low shear capacity $6-(a-b)\le2$). Its high projection has order six: the unit high block modulo $p$ maps its primitive high coordinate to a nonzero leading high coordinate, and the low-to-high terms have orders at most four. Thus its coefficient of $z_6$ is a unit. If $w_{12}=4$, its target first low row has order four, since the $z_4$ contribution has order at most three and $h$ has none there. Contradiction. Hence $w_{12}\le3$, and the second column maximum forces $w_{22}=4$.

Next use $M_4$. Its high generator's image has second low row of order exactly three ($D_{22}$ a unit, other low term order two, high shear capacity zero). Its long-generator coefficient is divisible by $p^2$, so the latter's second low contribution has order at most two, as does $h$. This forces a unit coefficient of $z_4$ and $w_{21}=3$. The image's first low row has order at most two, and exactly two if $w_{11}\le2$ because then $D_{12}$ is divisible by $p^2$. The target long-generator contribution in that row has order at most one, from $w_{12}\le3$. If $w_{11}=3$ its target first row would have order three; if $w_{11}\le1$ it would have order at most one. Both impossible, so $w_{11}=2$.

Return to $M_6$. Now $D_{12}$ is divisible by $p^2$ for its witnessing automorphism as well, so the first low row of the image has order exactly three. Its target contribution from $z_4$ has order at most two, and its coefficient of $z_6$ is a unit. Hence $w_{12}=3$, proving the square pattern. These arguments use actual subgroup-generator order divisibility, not an assumption that off-diagonal ambient blocks vanish.

## 5. Exact parameter classification of the fiber

All four mixed coefficients in the pattern just obtained are units times their indicated powers. By diagonal unit scalings of the two high coordinates (and inverse rescaling of the corresponding generators), normalize both first-row coefficients exactly to their powers of $p$. Scale the second low coordinate to normalize the short-column coefficient modulo $p$; higher digits in that entry are absorbed by the pure low subgroup of length two. The long-column second-row entry now has a unit coefficient modulo $p^2$ (order four, pure low order two). Multiplying the second low coordinate by a unit congruent to one modulo $p$ can remove its higher digit without disturbing the short-column normalization modulo $p$. Pure low terms absorb remaining digits. Thus every fiber element has a representative
$$
H_\lambda=\langle
p^{a-4}x_1+p^{b-2}y_1+p^{b-3}y_2,\quad
p^{a-6}x_2+p^{b-3}y_1+\lambda p^{b-4}y_2,\quad
p^{b-2}y_2
\rangle ,
\qquad \lambda\in\mathbb F_p^\times,
$$
with any canonical integer lifts of the residues. Conversely every such representative satisfies the four intrinsic conditions: its three displayed generators are independent of orders $p^4,p^6,p^2$, the high part has type $(6,4)$, its mixed cyclic maxima are as above, and the subgroups generated by the short or long generator together with $h$ realize $M_4,M_6$ (the nonzero long-column coefficient can be normalized by a low-coordinate scaling in that test alone).

Suppose an ambient automorphism takes $H_\lambda$ onto $H_\mu$. Denote its low-to-low block by $D_{ij}$ and high-to-low block by $B_{ij}$. By the order-two generator equation in the first low row, $D_{12}$ is divisible by $p^2$ (target short and long coefficients divisible by $p^2,p^4$, and both target first-row terms then vanish). Thus $D_{11}$ and $D_{22}$ are units modulo $p$.

Write the two high-generator images in the target subgroup as
$$
f(z_4)=A z'_4+p^2B z'_6+Lh',\qquad
f(z_6)=C z'_4+F z'_6+Mh'.
$$
The factor $p^2$ is forced by the order of $z_4$. Compare leading residues in their two low rows:

* in $f(z_4)$, at exponents $b-2,b-3$, respectively, $D_{11}\equiv A$ and $D_{22}\equiv A\pmod p$;
* in $f(z_6)$, at exponents $b-3,b-4$, respectively, $D_{11}\equiv F$ and $\lambda D_{22}\equiv\mu F\pmod p$.

For example, the first-row long-generator equation has left side
$p^{b-3}D_{11}+\lambda p^{b-4}D_{12}+p^{a-6}B_{12}$ modulo $p^b$; the second term is of valuation at least $b-2$, and the third likewise since $a-b\ge4$. Its right side is $p^{b-3}F+p^{b-2}C$. The other three equations have the same direct form. Hence $\lambda D_{22}\equiv\mu D_{22}\pmod p$, and the unit residue gives $\lambda=\mu$. In fact the same argument works for an inclusion between the equal-order subgroups, which must be equality of the image.

There are exactly $p-1$ fiber elements. Therefore $p=1+|\mathcal F|$ is intrinsic, proving the theorem. The construction is not merely a parameter family of inequivalent subgroups: the intrinsic fiber is proved exhaustive, which is essential to ruling out isomorphisms between different primes without a monotonic total-orbit-count assumption.

## 6. Evidence, scope, and remaining cases

[OrbitSquarePrime15.lean](../sims/OrbitSquarePrime15.lean), blob 2481c5e4242fa93640ca0a340ee4b5c388158e4a, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Ten printed theorem declarations cover the leading-residue extraction from the actual modular equations, divisibility of the off-diagonal coefficient, parameter rigidity, numerical order-length forcing of the square, and uniqueness/truncation of test labels. All use only standard Lean axioms. The pure-rectangle orientation, direct-summand cancellation, subgroup normal forms and correspondence from actual group maps to modular constraints are proved in prose, not claimed formalized.

The existence of field parameters in classical embedding categories is not asserted novel; the new result here is the intrinsic exact $p-1$ fiber and prime recovery in the two-exponent regime, including arbitrary multiplicities and additional levels. Independent mathematical review and broader novelty clearance remain pending. No new verified-original count. Together with the separated-triple theorem, this confines remaining cross-prime ambiguity to components not satisfying either detection criterion and not already covered by prime-independence models. In particular gap-three two-level components and lower exponents two or three with larger gap and both multiplicities greater than one remain open here.
