# Translated nonparabolic conic exclusion by cubic–quadratic pool exchange

Agent 63, 2026-12-15. Author-level analytic partial result for the uniform short gate A of Sun's rank-two lifted zero-sum conjecture. This handles translated nonparabolic conics, not only conics through the origin or parabolas.

## Theorem

Let p>=5 be prime, G=(Z/p²)^2 and H=F_p². Let S be a list of N>=6p-4 nonzero residues with lifts in G, each residue of height at most p-1. Suppose S is short-bad: every residue-zero sublist of size at most p has zero lifted sum. Then every geometrically irreducible conic C with two distinct quadratic directions over the algebraic closure, and with 0 outside C, has occurrence mass at most **6p-7**.

In particular, at the sufficient Gate A length 6p-3, a hypothetical obstruction cannot have all but at most three occurrences on such a conic. The height hypothesis follows at this length from [the earlier correction/rigidity theorem](short-correction-rigidity-agent63.md). The earlier through-origin conic bound is stronger on its own domain; A100's [translated-parabola bound](higher-carry-rigidity-agent100.md#4-a-translated-parabola-concentration-exclusion) concerns a different quadratic direction. No unrestricted short-gate solution is claimed.

## 1. Moment symbols and the lifted socle

Use the [lifted pool socle obstruction](lifted-pool-socle-agent63.md): if disjoint indexed occurrence pools, at most p in number, have weighted one-choice factors (identity optional) with total initial augmentation order 3p-2, their leading product has zero coefficients at X^(p-1)Y^(2p-1) and X^(2p-1)Y^(p-1). This holds over any extension K of F_p, in any common invertible linear coordinates, because the quotient by (X^p,Y^p)^2 is invariant under such changes. For degrees 2 and 3, killing all moments of lower total degree yields leading symbol sum w_u(u_x X+u_y Y)^d/d!, using p>=5; moments can be computed on residues and are independent of lift carries. All pools use at most one actual occurrence per choice.

Choose K algebraically closed and invertible linear coordinates such that the conic equation is

    xy+a x+b y+c=0,  c != 0,  D=ab-c != 0.

The first inequality is 0 outside C; the second is irreducibility. Put t=x+b, so y+a=D/t and t!=0. The restrictions of polynomials of total degree <=d span the Laurent monomials t^(-d),...,t^d. Distinct conic points have distinct t. In particular any five distinct conic points have independent degree-two evaluation vectors, and all degree-two conic evaluations lie in a fixed five-dimensional subspace E.

Six distinct conic points admit nonzero weights killing Laurent moments -2,...,2. Neither moment -3 nor 3 vanishes, by the square Laurent Vandermonde matrices with exponent ranges -3,...,2 and -2,...,3. Mixed cubic monomials x²y and xy² restrict to Laurent polynomials of degrees between -2 and 2. Hence the six-point factor has exact order three with leading symbol

    A X³+B Y³,  A B != 0.

In contrast, five distinct conic points plus the optional origin give six independent degree-two evaluations: the origin does not belong to E because the conic equation vanishes on E but not at 0. Killing the constant and linear moments therefore permits *every* homogeneous quadratic leading symbol from those five occurrences.

We need one further elementary observation. Any three distinct nonzero points with the optional origin admit a nonzero quadratic leading symbol. The four evaluations on degree <=2 have larger rank than on degree <=1: on a line use univariate Vandermonde (ranks 3 versus 2); otherwise take three affinely independent points and separate the fourth by a product of two lines avoiding it. Such a product exists because at least one pair among the three has a joining line avoiding the fourth, and the remaining singleton has a line avoiding it. Thus the kernel of the lower moment map does not equal that of the quadratic moment map.

## 2. A reserve and simultaneous exchanges

Set M=p-1. Assume C has at least 6M occurrences and S has at least 6M+2. Select 6M conic occurrences and two disjoint reserve occurrences r,s. They may be chosen distinct in residue unless both are the same off-conic type: if there are at least two off-conic occurrences take two of them; if only one, take it and an extra conic occurrence; if none, take two distinct conic types, which exist by the height cap. In all cases at least 6M conic occurrences remain. Cyclically distribute the selected conic occurrences into M pools of six, processing each type consecutively. Each type occurs at most M times, so every pool is squarefree; total size 6M gives exactly six per pool.

For every j, the six points of pool j together with the two reserve occurrences can be repartitioned into two disjoint pools: one supplies an arbitrary quadratic symbol, and the other a fixed nonzero quadratic symbol.

If r and s are distinct in residue, leave one of the six conic points w outside {r,s}; five conic points with identity give all quadratics. The other pool {w,r,s}, with identity, gives a nonzero quadratic by the preceding observation.

If r=s=v off the conic, let E be the five-dimensional conic evaluation subspace. The degree-two evaluations at 0 and v are independent (constant and linear coordinates distinguish them), both outside E. Their two-dimensional span meets E in a line W. Among the six conic points choose four whose span misses W: take five independent evaluations; the intersection of their five four-element coordinate spans is zero, so some such span cannot contain W. The four selected conic points, v, and 0 give six independent evaluations, hence a full quadratic symbol space from the four conic occurrences and one copy of v. The two remaining conic points and the other v, together with the optional origin, give a nonzero quadratic. Distinct indexed occurrences are used in each pool.

This construction is simultaneous in the sense that it works for *each* omitted cubic pool j with the same original partition and the same reserve; the exchanges themselves are separate products, not required to be jointly disjoint.

## 3. Isolating two coefficients

Let P(z)=prod_(j=1)^M (A_j z+B_j) and P_j=P/(A_j z+B_j), with all A_j,B_j nonzero. Its homogeneous counterpart is the product of the M cubic symbols, where the z exponent counts the X³ terms. Put h=floor(p/3).

A reserve occurrence supplies a nonzero linear factor. If p=3h+1, interchange X,Y if necessary so one reserve has nonzero Y coefficient. If p=3h+2, do the same so one reserve has nonzero X coefficient. The product of M cubics and this linear factor has degree 3p-2 and uses p pools. In the first case its X exponent p-1=3h selects exactly [z^h]P times the Y coefficient; in the second p-1=3h+1 selects [z^h]P times the X coefficient. The lifted socle obstruction therefore forces P_h=0.

For each j replace its cubic and the reserve linear factor by the two quadratic pools from Section 2. Their product has degree four and the other M-1 cubics stay unchanged, giving total degree 3p-2 using p disjoint pools. Write the fixed nonzero quadratic as c0 Y²+c1 XY+c2 X², and choose the other quadratic freely among Y²,XY,X².

If p=3h+1, the socle coefficient at X exponent p-1 is
    q0 [z^h]P_j + q3 [z^(h-1)]P_j,
where q_i is the coefficient of X^i Y^(4-i) in the two-quadratic product. If c1 or c2 is nonzero, choosing X² or XY, respectively, isolates [z^(h-1)]P_j with nonzero multiplier. Otherwise choosing Y² isolates [z^h]P_j with nonzero multiplier c0.

If p=3h+2, the coefficient is
    q1 [z^h]P_j + q4 [z^(h-1)]P_j.
If c1 or c0 is nonzero, choosing Y² or XY isolates [z^h]P_j. Otherwise X² isolates [z^(h-1)]P_j with multiplier c2.

In either case one of the two consecutive coefficients is zero. Since
    0=P_h=B_j [z^h]P_j + A_j [z^(h-1)]P_j
and A_j B_j !=0, both are zero for every j.

## 4. Leave-one-out descent

The exact polynomial identity
    sum_j B_j P_j(z) = M P(z) - z P'(z)
follows by the product rule and P=(A_j z+B_j)P_j. Suppose every [z^k]P_j vanishes for an integer 0<=k<=h-1. Taking coefficients yields (M-k) P_k=0, and 0<M-k<p, so P_k=0. The product relation then gives A_j [z^(k-1)]P_j=0 for k>0. Start at k=h-1 and descend to k=0. The conclusion P_0=0 contradicts prod_j B_j !=0.

This proves the theorem without any assumption about the ratios A_j/B_j or the characteristic-p cancellation of elementary symmetric polynomials. In particular it avoids the false premise that a single product of pure two-term cubic symbols must survive the lifted socle.

## 5. Evidence and limits

The dependency-free [exact regression](../sims/conic_pool_exchange63.py) checks 3,509 normalized nonzero quadratic forms, 322 finite-field product profiles and 15,628 exact quadratic reserve-exchange configurations for split and nonsplit conics, including repeated off-curve reserves. The proof above is analytic for all p>=5; these finite checks are not a census of all short-bad lists and not an end-to-end Lean formalization. Independent reconstruction of the new argument and wider priority clearance remain pending. The theorem leaves the general conic-plus-one concentration case (when the off-conic type has more than three occurrences), other concentrated profiles, and diffuse Gate A unresolved. No original-solution count changes.
