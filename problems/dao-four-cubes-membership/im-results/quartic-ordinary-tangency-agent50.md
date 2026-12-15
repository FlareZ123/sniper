# Septic cube syzygies: smooth coefficients with ordinary tangencies

**Author-level conditional theorem, 2026-12-15.** Over an algebraically closed field of characteristic zero, let \(A_i\) be nonzero ternary septics and \(L_i\) ternary quartics, with
\[
  \sum_{i=1}^4 L_i A_i^3=0.
\]
Assume the four weighted forms \(F_i=L_iA_i^3\) have no common projective zero. If all \(L_i=0\) are smooth and their pairwise intersections are transverse or ordinary tangencies (local intersection multiplicity two), this is impossible.

This extends the transverse coefficient exclusion in [the preceding manuscript](quartic-transverse-kummer-agent50.md), and is a contribution toward issue #6281. It is not a solution of the general quartic residue implication. The proof combines a Kummer surface contraction, orbifold BMY, a local square factorization, plane curve conductor identities, and exhaustive finite integer enumeration. The enumeration is exact and reproducible; the geometric reductions have not yet been independently reviewed or formalized. We work over C (the general characteristic zero case descends to a finitely generated field and embeds into C).

## 1. Equality in the Fermat line argument

Use the notation and initial results of §§1–2 of the preceding manuscript: the weighted map \(g:\mathbb P^2\to\{\sum F_i=0\}\) is finite of degree 625, and its four coordinate pullbacks and three pair-sum pullbacks have no common prime between distinct target lines. The three pair-sum divisors are denoted \(P_s=F_i+F_j=-(F_k+F_l)\) for partitions \(s=ij|kl\).

The normal Kummer cover \(\pi:X\to\mathbb P^2\) adjoins cube roots of all coefficient ratios. The branch degree is 16, so the four \(L_i\) are reduced and pairwise coprime. Their disjoint prime supports imply independence of three cube-root ratios; the cover is Galois of degree 27 with group \(\mu_3^4/\mu_3\). Set \(H=\pi^*\mathcal O(1)\). The finite map to the smooth Fermat cubic \(Y=\{\sum W_i^3=0\}\) satisfies
\[
 K_X=(23/3)H,\qquad f^*H_Y=(25/3)H.
\]
A simple component \(R\) of any \(P_s\) has residue degree \(e_R=1\) or 3 in the cover and \(e_R\deg R=3\). Thus it is a line or rational cubic. Simple lines have, on each paired group, a shared coefficient root of order one and a remaining triple root for each coefficient; cubics have no shared coefficient roots in either paired group. Total simple degree \(\sigma=\sum_s \sigma_s\) is at least 43.

We strengthen the equality observation. On a minimal resolution \(\widetilde X\) with \(h:\widetilde X\to Y\), the strict transform \(C\) of a simple lift over a Fermat line \(T\) has \(H.C=3\). Projection and adjunction give
\[
 -25=h^*T.C\ge C^2=2p_a(C)-2-K_{\widetilde X}.C
 \ge 2p_a(C)-25,
\]
because the resolution discrepancies are nonpositive. Hence \(C\) is a smooth rational (-25)-curve, with equality throughout. It is disjoint from every other component of \(h^*T\), including exceptional curves. Consequently its image on \(X\) avoids every singular point: otherwise its strict transform would meet the exceptional fiber, all of which maps to a point of \(T\).

At a point of exactly one coefficient divisor, the analytic Kummer cover is locally a disjoint union of \(z^3=L_i\); at a point of two, it is locally \(z^3=L_i,w^3=L_j\). Units admit analytic cube roots. These local complete intersections are normal by regularity in codimension one and the Cohen–Macaulay property. Three coefficient curves cannot meet by weighted basepoint freeness and the syzygy. The cover is singular over a singular coefficient point or a nontransverse intersection. Thus simple components avoid those points.

Moreover if \(p\in R\cap\{L_i=0\}\), no other component of the same \(P_s\) passes through \(p\). Indeed, \(F_j(p)=0\) for the paired index, and the complementary weighted forms are nonzero. Any lift \(x\) on \(C\) lies on the three Fermat lines in the partition through the image \(f(x)\); inertia scaling \(W_i\) fixes \(x\) and transitively permutes those lines. A second base component through \(p\) would have a lift through \(x\) mapping to one of these lines. Applying inertia produces a distinct pullback component over \(T\) meeting \(C\), contradicting equality. Here the local pullback through \(x\) is a curve since the cover is finite and \(R'\) is Cartier. In particular every shared coefficient root of a simple line is transverse and unique there. With \(t_{ij}\) ordinary tangencies of \(L_i,L_j\), their transverse intersection count is \(16-2t_{ij}\). If \(l_s\) is the number of simple lines in \(P_s\),
\[
 l_s\le16-2\max(t_{ij},t_{kl}),\qquad \sum l_s\le24.
\]
The second bound is the Hessian flex-weight bound for any smooth quartic (degree 6 Hessian, intersection number 24).

## 2. Orbifold inequality on a contracted surface

Write \(t=\sum_{i<j}t_{ij}\). At an ordinary tangency the cover is analytically \(z^3-w^3=v^2\), a Du Val \(D_4\) point (order 8 local quotient group), with three such points above each tangency. At transverse intersections the cover is smooth. The union of the four smooth genus-three quartics has \(96-t\) distinct pair-intersection points. The Euler characteristics of the complement, the sum of punctured coefficient curves, and the intersection strata are \(115-t,-208+2t,96-t\), respectively. Their covering degrees are 27,9,3. Consequently
\[
 e(X)=1521-12t,\quad e_{\rm orb}(X)=1521-117t/8,\quad K_X^2=1587.
\]

For each base simple component \(R\) in partition \(s\), its \(27/e_R\) lifts distribute equally over the nine Fermat lines by Galois symmetry, giving \(3/e_R=\deg R\) simple curves over each target line. Six mutually skew Fermat lines can be chosen from any two partitions, three from each. For instance take \(W_1+\omega^a W_2=W_3+\omega^b W_4=0\) with \(b=a\), and \(W_1+\omega^c W_3=W_2+\omega^d W_4=0\) with \(d=c-1\); cross-partition intersections require \(a-b=c-d\). Within each triple the lines are skew. Relabeling treats any two partitions. Thus choosing the two largest \(\sigma_s\) gives
\[
 m=3(\sigma_{(1)}+\sigma_{(2)})\ge2\sigma
\]
mutually disjoint smooth rational (-25)-curves in the smooth locus of \(X\). Curves over the same line are disjoint by §1.

Contract these curves: \(K_X+(23/25)\sum C\) is nef and big, zero precisely on the listed curves, positive on every other irreducible curve (since \(K_X\) ample). The base-point-free theorem for the klt pair with coefficients \(23/25<1\) yields the projective contraction; each image point is a cyclic quotient \(1/25(1,1)\), by the single (-25)-curve minimal resolution. The new canonical divisor pulls back to that nef divisor. Its square is \(1587+529m/25\). Orbifold Euler decreases by \(49m/25\): each curve of Euler characteristic 2 is replaced by a point of orbifold weight \(1/25\). The preexisting \(D_4\) points are unchanged. Apply orbifold BMY for a projective surface with quotient singularities and nef canonical class (e.g. J. Kollár, *Is there a topological Bogomolov–Miyaoka–Yau inequality?*, Pure Appl. Math. Q. 2008, Theorem 1). We obtain the exact necessary inequality
\[
 \boxed{(676/25)m+(351/8)t\le2976.}\tag{1}
\]
In particular \(t=16\) is impossible because \(m\ge86\).

## 3. Generalized slack and the first finite reduction

For each partition \(s\), factor \(P_s\) into distinct irreducibles with multiplicities \(r\). Over the repeated factors of degrees \(c\), set \(d_s=\sum(r-1)c,\ h_s=\sum(r-2)c\); their reduced support has degree \(b_s=d_s-h_s\). Write \(D_s\) for the excess divisor with multiplicity \(r-1\), \(D=\prod_sD_s\) for the corresponding form, and \(\delta=\sum_s d_s\). The homogeneous Jacobian of three independent weighted coordinates has degree 72. Its divisor contains \(\prod_i A_i^2\,D\), so
\[
 \delta\le16,\qquad J=(\prod_i A_i^2)D E,\quad \deg E=16-\delta.
\]
At a generic point of a repeated component the finite map has ramification index exactly \(r\), so the Jacobian order is exactly \(r-1\) (characteristic zero, separable residue field). The factor \(E\) has no common prime with any \(P_s\); the same reasoning gives order zero at simple factors. Constants in this identity are harmless.

Fix one partition, abbreviate \(d,h,b,l\), and put \(w=l+2d-16\), so \(w\equiv h\bmod3\) since \(25-2d+h=l+3\cdot\#\{\text{simple cubics}\}\). For a paired group \(ij\) let \(t_0=t_{ij}\), and at a coefficient intersection point define \(M_p\) to be the sum over repeated branches (on their normalizations) of
\[
 (r-1)\min(\operatorname{ord}L_i,\operatorname{ord}L_j).
\]
On each component the ratio equation gives
\[
 \sum_p M_p=4d-3\Delta,\qquad
 \Delta=\sum_{\mathrm{repeated}}(r-1)\deg(A_i/A_j)|_{\widetilde R}.
\]
Indeed the common zero divisor of two coefficient sections on \(\widetilde R\) has degree \(4c-3\deg(A_i/A_j)\). At a transverse uncovered point \(M_p\ge2\): otherwise exactly one repeated branch has multiplicity two and minimum order one; one of its intersections with a coefficient is then 2, whereas \(I(P_s,L_i)=1+3I(A_j,L_i)\) and likewise for \(L_j\). At a tangency \(M_p\ge1\) and no simple component is present. At a covered point \(M_p=0\). Define nonnegative \(e_p=M_p-2\) at uncovered transverse points, \(e_p=M_p-1\) at tangencies, and zero at covered points. Counting \(16-2t_0-l\) uncovered transverse points gives
\[
 2w+3t_0=3\Delta+\sum_p e_p. \tag{2}
\]

For \(r\ge3\) put \(q_r=\max(1,r-3)\). Pointwise \(e_p\ge\sum_{r\ge3}q_r\min(\operatorname{ord}L_i,\operatorname{ord}L_j)\). At a tangency this follows from the surplus \(r-1-q_r\ge1\). At an uncovered transverse point the surplus must be at least two; the only exceptional candidate is a sole \(r=3\) branch of minimum order one, which has intersection 3 with one coefficient and violates the same residue modulo 3. Additional repeated branches supply the surplus. Thus (2), after summing and adding \(3\Delta\), implies
\[
 2w+3t_0\ge4W,\qquad W=\sum_{r\ge3}q_rc\ge\lceil h/2\rceil.
\]

If the reduced repeated support is smooth at an uncovered transverse coefficient point, its sole branch has minimum order one, whence \(r\equiv1\bmod3\) and \(r\ge4\). There are at most \(4\lfloor h/2\rfloor\) such points in either paired group, by Bezout with the union of factors of multiplicity \(r\ge4,\ r\equiv1\bmod3\). The remaining uncovered points are singularities of the reduced degree-\(b\) curve. Its total delta invariant is at most \(\binom b2\) (plane arithmetic genus, nonnegative normalization genera, number of components at most \(b\)). The two paired coefficient point sets are disjoint. With \(t_1,t_2\) their tangency counts we get the relaxed necessary condition
\[
 \sum_{j=1}^2\max(0,16-2t_j-l-4\lfloor h/2\rfloor)
 \le\binom{d-h}{2}.\tag{3}
\]
If \(d=0\) then \(t_1=t_2=0,l=16\).

The following finite enumeration is part of the proof. [dao_ordinary_tangency50.py](../sims/dao_ordinary_tangency50.py), function all_lanes, generates integers \(0\le d\le16,\ 0\le h<d\) (or \(d=h=0\)), \(0\le l\le16,\ 0\le t_1\le t_2\le8\) satisfying the nonnegative simple-cubic count, line bounds, (2)'s relaxed bound, (3), and the \(d=0\) condition. In stage_one it keeps the smallest \(t_1+t_2\) for each \((d,l,h)\) since that only relaxes (1). It combines three lanes with \(\sum d\le16,\sum l\le24\) and (1), using \(m=3\) times the two largest \(25-2d+h\). There are 426 compressed lanes. Counting with ordered nondecreasing degrees, the only possible totals are \(\delta=15\) (23 triples) or 16 (241 triples); all triples of total 15 have \(h=0\) in every lane. The assertions are exact integer arithmetic, with no numerical tolerance.

## 4. Excluding total excess 16

Now \(E\) is constant. The exact Jacobian implies each \(A_i\) reduced and disjoint in prime support from \(L_i\): a coordinate component of multiplicity \(3a+\epsilon\), where \(a\ge1,\epsilon=0,1\), has Jacobian order \(3a+\epsilon-1\), so equality with \(2a\) forces \(a=1,\epsilon=0\). The branch locus of \(g\) is within the seven target lines.

Apply the radial lifting lemma of the preceding manuscript §6: at a point of a smooth coefficient \(L_i\), with at most one other weighted coordinate zero, the target pencil of three branch lines is radial; an analytic source coordinate \(x=L_i\) may be chosen homogeneous for a positive integral weight action. Locally \(u=x a^3,\ v=y b^3\), where \(y=L_j\) if the paired coefficient vanishes, otherwise \(y=1\), and units have been absorbed into cube roots. For a transverse intersection or unit paired coefficient, the previous manuscript §7 gives \(I_p(D,L_i)=2I_p(A_i,L_i)\). If no other weighted coordinate is zero both sides are zero by the Jacobian identity.

At an ordinary tangency the two invariant smooth curves have equations \(x=0\) and \(x-cy_0^2=0\) for local homogeneous coordinates of weights (2,1). This follows because an invariant graph tangent to the first axis must be a monomial of order two; units in defining equations do not matter. Equal target weights give equal weighted degrees for \(a,b\), hence equal orders \(\alpha=\beta\) on \(x=0\). Restricting the Jacobian divided by \(a^2b^2\) to this axis gives order \(\alpha+\beta+2-1=2\alpha+1\). Therefore
\[
 I_p(D,L_i)=2I_p(A_i,L_i)+1
\]
at tangencies. Summing yields \(64=56+t_i\), with \(t_i\) the tangencies involving \(L_i\). All four \(t_i=8\), giving total \(t=16\), already excluded by (1).

## 5. Total excess 15: local square lemma

The first enumeration now forces every repeated component to be double. \(D_s\) is reduced of degree \(d\) and \(E\) is a line. No smooth coefficient \(L_i\) divides an \(A_i\): otherwise the extra factor in the Jacobian has degree at least four, impossible. Cross-coordinate factors are excluded by finiteness. At any point of \(D_s\cap L_i\), the paired \(F_j\) is zero, complementary weighted coordinates are units, other pair sums are units, and no simple component of \(P_s\) passes through the point by §1. Locally, in analytic coordinates and up to units (absorbed by taking roots),
\[
 u=x a^3,\qquad v=y b^3,\qquad u+v=d_0^2,\qquad
 du\wedge dv=\text{unit}\ a^2b^2 d_0 E\,dX\wedge dY, \tag{4}
\]
where \(x\) defines \(L_i\), \(y\) defines \(L_j\) or is 1, and \(d_0\) defines the reduced \(D_s\). The analytic germs \(a,b\) are coprime. \(E\) contains no component of \(d_0\). We need three local estimates for the delta invariant of \(d_0\).

**Noncoefficient contact** (\(L_j\) a unit). In the smooth UFD with \(z^3=x\) the three factors \(za+\omega^r b\) are pairwise coprime (a common factor would divide \(za,b\), impossible since \(a,b\) coprime and \(b\) has no \(x\)-factor). Their product is a square, so choose \(c^2=za+b\). Write \(c=c_0+zc_1+z^2c_2\) with coefficients in the original analytic ring. Comparing coefficients gives
\[
 c_1^2+2c_0c_2=0,\quad a=2c_0c_1+xc_2^2,\quad b=c_0^2+2xc_1c_2.
\]
The \(c_0,c_2\) are coprime (a common factor would divide \(a,b\)) and neither is zero since otherwise \(a\) or \(b\) vanishes identically. Thus \(c_0=p^2,c_2=q^2,c_1=\kappa pq,\ \kappa^2=-2\), absorbing units. Factor \(c=(p+\lambda zq)(p+\mu zq)\), with \(\lambda+\mu=\kappa,\lambda\mu=1\). The roots have distinct cubes. Taking norms gives
\[
 d_0=\text{unit}\,(p^3+\lambda^3 xq^3)(p^3+\mu^3 xq^3).
\]
The factors are reduced and coprime because \(d_0\) is. No \(x\)-factor occurs. Hence \(n=I(d_0,x)=6I(p,x)\) is a multiple of six, and
\[
 \delta_p(d_0)\ge I(p^3,xq^3)\ge n/2.
\]

**Transverse paired coefficient contact.** Take coordinates \(x,y\), adjoining \(z^3=x,w^3=y\). The factors of \(d_0^2=\prod_r(za+\omega^r wb)\) are pairwise coprime. A square root \(c^2=za+wb\) under diagonal rotation \(z,w\mapsto\omega z,\omega w\) has character \(\omega^2\) (since its square has character \(\omega\) and the action has order three). Therefore \(c=z^2c_0+zwc_1+w^2c_2\). Comparing coefficients gives
\[
 c_1^2+2c_0c_2=0,\quad a=xc_0^2+2yc_1c_2,\quad b=2xc_0c_1+yc_2^2.
\]
The same coprimality argument yields \(c=(zp+\lambda wq)(zp+\mu wq)\). Taking the product over \(w\)-rotations yields
\[
 d_0=\text{unit}\,(xp^3+\lambda^3 yq^3)(xp^3+\mu^3 yq^3).
\]
Here \(n_i=I(d_0,x)=2+6I(q,x)\), \(n_j=I(d_0,y)=2+6I(p,y)\). Intersection of the factors gives
\[
 \delta_p(d_0)\ge I(xp^3,yq^3)\ge (n_i+n_j)/2-1. \tag{5}
\]
These factorizations also hold for nonreduced \(a,b\); they use only coprimality.

**Ordinary tangency.** From (4), \(n_i=1+3v,n_j=1+3u\), where \(2v=I(b,L_i)\), \(2u=I(a,L_j)\) are even by parity of the square. Off the residual line \(E\), the same radial lifting and weights (2,1) as §4 apply locally; the Jacobian gives \(\alpha+\beta+1=n_i=1+3\beta/2\), with \(\alpha=\beta\), so both are zero. Thus these good tangencies have \(n_i=n_j=1\).

At a bad tangency on \(E\) both \(a,b\) vanish. If just one vanishes the sum in (4) has order one and cannot be a square; if both are units, restriction of (4) to a coefficient gives \(I(E,L_i)=0\). Consequently \(u,v\ge1\). Set \(e=I(E,L_i),f=I(E,L_j)\). A line meets each smooth quartic at order at most four, and the coefficients have contact order exactly two. Thus
\[
 (e,f)\in\{(1,1),(2,2),(2,3),(3,2),(2,4),(4,2)\}.
\]
Restriction of the Jacobian in (4) to each coefficient (taking the derivative along its local parameter) yields
\[
 I(a,L_i)=v+e,\quad I(a,L_j)=2u,\quad
 I(b,L_i)=2v,\quad I(b,L_j)=u+f. \tag{6}
\]

We give a second lower bound via the conductor. Canceling \(2d_0a^2\) in \(du\wedge d(u+v)\) gives
\[
 (a\,dx+3x\,da)\wedge dd_0=\text{unit}\ b^2E\,dX\wedge dY.
\]
On a normalized branch of \(d_0\), the order of the coefficient of a one-form wedged with \(dd_0\) is the order of the pulled-back form plus the conductor exponent \(c_\nu\). This is the plane-curve adjunction formula: the differential \(dX/(\partial d_0/\partial Y)\) generates the dualizing module, and has order \(-c_\nu\) on that normalization branch (choose a generic coordinate \(X\)). Equivalently it is the standard conductor-polar identity. The pullback of \(a\,dx+3x\,da\) has order \(\operatorname{ord}a+\operatorname{ord}x-1\), its leading coefficient nonzero because the two positive orders add with positive coefficients. On each branch \(\operatorname{ord}x+3\operatorname{ord}a=\operatorname{ord}y+3\operatorname{ord}b\). Consequently
\[
 c_\nu=\operatorname{ord}a-(\operatorname{ord}x+2\operatorname{ord}y)/3+1+\operatorname{ord}E.
\]
Summing (using \(\sum c_\nu=2\delta_p\) for reduced plane curves and \(2I(d_0,a)=I(a,y)+3I(a,b)=2u+3I(a,b)\)) yields the exact identity
\[
 2\delta_p(d_0)=\tfrac32 I(a,b)-u-v-1+r_p+I(d_0,E), \tag{7}
\]
where \(r_p\) is the number of branches of \(d_0\) at \(p\).

## 6. Exact finite exclusion of the degree-15 lanes

Here are the integer bounds implemented by stage_two of the companion script. For each of \(a,b\), record its multiplicities \(m_0\ge1,m_1\in[0,m_0]\) at the two shared successive blowup centers of the smooth tangent coefficients. For \(a\), the intersections \(U=v+e,V=2u\) in (6) equal \(m_0+m_1\) plus the respective nonnegative extra sums \(x',y'\) on the two separated smooth-coefficient chains. If \(m_1=0\), both extras vanish; if both extras are positive then \(m_1\ge2\), by the multiplicity bound on two distinct points of the exceptional curve. Likewise for \(b\) with \(U=2v,V=u+f\). Noether's formula for local intersections gives the lower bound \(I_*\) for \(I(a,b)\) equal to the sum of products at the two shared centers plus the minimum of the two extra sums along each separate chain. Indeed nonzero multiplicities along a smooth chain form a positive initial segment, so the sum of products is at least the smaller of the two sums.

By (4), the multiplicity of \(d_0\) at \(p\) is at least
\[
 m_*=\left\lceil(1+3\min(m_0(a),m_0(b)))/2\right\rceil\ge2.
\]
It is at most \(\min(n_i,n_j,d)\), and \(I(d_0,E)\ge m_*\) because \(E\) passes through \(p\). Using \(r_p\ge1\), (7) and the plane-curve multiplicity bound give
\[
 B_*=\max\left(\binom{m_*}{2},\left\lceil(3I_*-2(u+v)+2m_*)/4\right\rceil\right)
 \le\delta_p(d_0).
\]
Thus the doubled gain over the naive genus budget at such a point is bounded above by \(G=3(u+v)-2B_*\).

For each paired group with \(t_0\) tangencies and \(16-2t_0-l\) uncovered transverse points, Bezout gives total \(I(D_s,L_i)=4d\) on each coefficient. Formula (5) gives intersection 2 modulo 6 at uncovered transverse points; noncoefficient contacts are multiples of 6; covered points have zero intersection with \(D_s\). Ordinary tangencies contribute \(1+3v\) and \(1+3u\), respectively. Hence with
\[
 S=2w/3+t_0,\qquad w=l+2d-16,
\]
the sums of bad \(u\) and of bad \(v\) are each at most \(S\) and congruent to \(S\) modulo two. Since \(E\) is a line, sums of \(e\) and of \(f\) are each at most four. The number of bad points in that group is at most \(\min(t_0,\lfloor d/2\rfloor,4)\). Across both paired groups the total \(m_*\) is at most \(d=I(D_s,E)\).

Sum the local genus estimates over contacts with the four coefficient curves, disjoint apart from the two paired groups: the total intersection degree is \(16d\). Noncoefficient points consume at least half the intersection, transverse uncovered points consume half minus one, and good tangencies consume at least half minus one. At bad tangencies the lower bound is half minus one minus \(G/2\). Thus
\[
 \binom d2\ \ge\ \sum_p\delta_p(D_s)
 \ \ge\ 8d-32+t_1+t_2+2l-(G_1+G_2)/2. \tag{8}
\]
Here \(G_j\) denotes the sum of the allowed doubled gains in paired group \(j\). Extra singularities away from coefficient curves only strengthen this inequality.

The exhaustive implementation enumerates all \(u,v,e,f,m_0,m_1,x',y'\) permitted by the stated necessary conditions; it retains the largest \(G\) for a fixed cost tuple \((u,v,e,f,m_*)\). For each paired group an additive integer dynamic program considers every multiset of possible bad tangencies up to the number bound, subject to the five cost budgets and the two parity constraints, keeping the maximal gain per total \(m_*\). Combining the two groups under their common budget \(d\) gives a relaxed necessary test of (8). No actual geometric realizability is imposed in the enumeration; relaxing data can only enlarge the search space. Stage_two enumerates all uncompressed first-stage triples of total \(\delta=15\) with \(h_s=0\), and checks this test for each of the three lanes. There are 264 such triples; zero survive.

Run from the problem directory with python3 sims/dao_ordinary_tangency50.py. Local output:

    Stage 1: 426 compressed lanes; {15: 23, 16: 241}
    Stage 2: 264 uncompressed degree-15 triples; 0 survivors
    PASS: all ordinary-tangency scalar lanes excluded under geometric premises

Together with §4, this is a contradiction, proving the claimed restricted theorem.

## Remaining scope

A regular-triple quartic residue obstruction would give a degree-(4,7) syzygy; the theorem rules out only witnesses satisfying the stated weighted-basepoint-free and smooth ordinary-contact hypotheses. Higher contact, singular coefficient divisors, weighted basepoints, and the residue implication in full remain unresolved. The proof uses standard surface contraction and orbifold BMY, not an external claim of this syzygy result. Independent review should particularly check the inertia disjointness, contraction, local square factorizations and conductor estimate, then independently reproduce the finite search. No claim of an original open-problem solution or increment to the verified tally.
