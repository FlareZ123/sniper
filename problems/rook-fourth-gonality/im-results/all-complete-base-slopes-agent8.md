# Explicit higher-gonality slopes for every complete base

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review and novelty assessment pending.**

This computes the finite invariant gamma_r(K_m) in the [general complete-factor transfer theorem](../../johnson-rook-scramble/im-results/complete-factor-higher-gonality-agent8.md) for every m>=2 and every rank r>=1. It also supplies explicit uniform divisors attaining the largest possible uniform-lift rank, and a new staircase obstruction for arbitrary bases.

## Theorem

For g>=0 write g=am+b, 0<=b<m. Define

    q_i(g)=a+1_(i>m-b),                  1<=i<=m,
    T_i(g)=(q_i(g)+2-i)_+,
    R_m(g)=sum_i binom(T_i(g)+1,2)-1.                   (1)

For every fixed m>=2 and g>=0, the maximum rank among uniform lifts of degree-g divisor classes on K_m to K_m square K_n is exactly R_m(g) for all sufficiently large n. More precisely, the upper bound holds for every n, and the balanced uniform lift of q(g) has rank R_m(g) whenever g<mn.

Consequently, if g is the least integer with R_m(g)>=r, then

    gamma_r(K_m)=g,
    gon_r(K_m square K_n)=ng-c_(m,r)                   (2)

for all sufficiently large n, for an eventually stable integer c_(m,r)>=R_m(g)-r. In particular every higher-gonality slope is explicit, for arbitrary fixed width and rank. The constant defect is determined by the [two-row](two-row-all-ranks-agent8.md) and [three-row](three-row-all-ranks-agent8.md) theorems when m=2,3; for general m and r it is not asserted here. For rank four it is zero for m>=3 by [the complete rank-four theorem](square-closure-agent8.md).

The increments of R_m are particularly simple:

    R_m(am+b)-R_m(am+b-1)
       = max(0,a+b-m+2),    1<=b<m;
       = a+1,             b=0,a>=1.                  (3)

For m=2, (1) is floor((g+2)^2/4)-1; for m=3 it is floor(g(g+3)/6). For every m>=3, the first nine rank slopes are m-1,m,m,2m-2,2m-1,2m-1,2m,2m,2m.

## 1. Uniform upper bound by base cyclic majorization

Let P be any signed degree-g divisor on K_m, and choose an equivalent q minimizing sum_v q(v)^2. Such a minimum exists by integrality and positive definiteness of the squared norm. Firing one vertex and inversely firing a different vertex changes their entries by -m,+m and leaves the others fixed. Thus max q-min q<=m: otherwise transferring m from the largest to the smallest strictly reduces the squared sum.

Sort the base vertices so q_1<=...<=q_m, and put w_i=q_i-(i-1). Adjacent cyclic descents of w are at most one, including w_1>=w_m-1 because max q-min q<=m. Its decreasing rearrangement w* therefore has consecutive gaps 0 or 1. The integers z_i=w*_i+i-1 are nondecreasing of sum g. Their prefixes are at most the prefixes of the balanced integer sequence q(g) from (1), by the elementary prefix-majorization lemma in Section 3 of the [two-row theorem](two-row-all-ranks-agent8.md). Consequently w* is majorized by the decreasing residual sequence q_i(g)-(i-1). Indeed the prefix inequalities follow by subtracting binom(k,2), and the sums agree.

Order the product vertices in these m row blocks (a row is a K_n fiber), arbitrarily within each row. At the l-th vertex of row i the acyclic-order divisor has value nu=l+i-3. It has rank -1, hence

    rank(P^lift)+1 <= sum_{i,l}(q_i-nu(i,l))_+
      = sum_i f_n(w_i),  f_n(x)=sum_{l=1}^n (x+2-l)_+.

The function f_n is convex. The majorization bound gives sum_i f_n(w_i)<=sum_i f_n(q_i(g)-i+1). For integer x, f_n(x)<=binom((x+1)_++1,2); this is the full triangular sum, truncated at n. We obtain rank(P^lift)<=R_m(g) for every n. Formula (3) follows by increasing the single entry at the transition of the balanced q(g), or the first entry when b=0. Thus R_m is nondecreasing and unbounded.

## 2. Attainment by a plane-section degeneration of a degree-m surface

We give a common geometric construction covering all widths and ranks. Let m,n>=2 and g=am+b<mn. Work over C[[s]]. Choose m general planes l_i=0 in P^3 and a further general plane M with equation L=0. For b>0 define

    A_s = product_{i<=b} l_i + s A_b,
    B_s = product_{i>b} l_i + s B_(m-b),

with general homogeneous perturbations of the indicated degrees. Consider the family of degree-m surfaces

    S_s: A_s B_s + s L F_(m-1)=0,

with general F_(m-1). At s=0 it is the union of the m planes. The section by M splits on the generic surface into two plane curves C_b, C_(m-b) of degrees b,m-b, each smooth and meeting transversely for general perturbations. The generic surface S is smooth: on the plane away from the intersections the tangential derivative of the defining equation is nonzero; at their finitely many intersections the normal derivative is nonzero for general F_(m-1); away from M the varying term L F_(m-1) has no base points, so Bertini gives smoothness. Equivalently these open conditions can be imposed at s=1 and then hold generically. If b=0, simply use product l_i+sF_m with general F_m.

Choose n general further planes m_j=0 and cut S_s by product_j m_j+sG_n=0. The special fiber consists of the mn lines l_i=m_j=0. Lines with the same i or same j meet, while pairs with both indices different are skew, and general choices avoid triple intersections. Thus the special dual graph is K_m square K_n.

This is a regular semistable curve family. At a node in a common m_j plane, eliminate that plane form using the second equation; the first has two transverse vanishing l_i factors and a generic nonzero s coefficient, since nodes avoid M and F_(m-1) is free there. At a node in a common l_i plane, eliminate that l_i using the first equation; generic G_n gives the nonzero smoothing coefficient for the two vanishing m_j factors. Other special points are relatively smooth. The equations form a regular sequence also on the special fiber, giving flatness; properness and the regular local smoothings give smooth generic fiber C of class nH on S. It is connected as a complete intersection.

On S the divisor C_b satisfies C_b+C_(m-b)=H. Its self-restriction is

    O_(C_b)(C_b)=O_(C_b)(b-m+1),

because C_(m-b) cuts out the divisor of the degree-(m-b) plane polynomial on C_b. For a>=0, the hypersurface exact sequence on P^3 gives

    h^0(S,aH)=binom(a+3,3)-binom(a-m+3,3),
    H^1(S,aH)=0,

where binom(t,k)=0 for t<k. Therefore the exact sequence restricting aH+C_b to C_b gives

    h^0(S,aH+C_b)
      = h^0(S,aH)+h^0(C_b,O_(C_b)(a+b-m+1))
      = binom(a+3,3)-binom(a-m+3,3)
        +binom(a+b-m+3,2)-binom(a-m+3,2).             (4)

The last difference is the plane-curve hypersurface exact sequence, with the same truncated binomial convention. For b=0 the extra term vanishes and the formula refers to aH alone. Formula (4) equals R_m(g)+1: the first two binomials sum the triangular costs for uniform q_i=a, and increasing the last b q_i by one adds sum_{i=m-b+1}^m (a+3-i)_+, exactly the last two binomials.

The line bundle aH+C_b has H-degree am+b=g. Since g<mn, its sections restrict independently to C: the kernel would be a line bundle of H-degree g-mn<0, impossible for an effective divisor on S. Thus its curve rank is at least R_m(g).

Its graph specialization is the balanced uniform lift q(g) (up to permuting rows). A hyperplane section specializes to one chip on each line. The intersection C_b with C specializes to one chip on each of the n line components in each of the first b row planes: the special C_b is the union of those b lines in M, and general M avoids all special curve nodes and meets each such component transversely. In the regular curve model the horizontal closure of a linearly equivalent generic divisor changes multidegree by the intersection matrix of an integral vertical divisor, namely the negative graph Laplacian. Every graph vertex demand lifts to smooth rational points of the corresponding components by formal smoothness; at least R_m(g)+1 independent sections allow any degree-R_m(g) demand to be imposed. Their effective zero divisor has effective multidegree covering the graph demand. This is the specialization inequality directly in the present model. It yields rank of the balanced lift >=R_m(g), which is equality by Section 1.

## 3. Exact asymptotic slopes and a sharper lower-bound tool

The [finite transfer theorem](../../johnson-rook-scramble/im-results/complete-factor-higher-gonality-agent8.md) shows that a degree-k base class satisfying its transfer criterion (TC) gives a uniform lift of rank at least r for every n>=r. By Section 1 this requires R_m(k)>=r. Conversely the balanced degree-g lift from Section 2 has rank at least r for arbitrarily large n, so the necessity of (TC) for long uniform lifts in that theorem implies gamma_r(K_m)<=g. Hence gamma_r(K_m)=g. Its eventual affine theorem gives (2). The explicit construction minus any effective divisor of degree h=R_m(g)-r yields gon_r<=ng-h, so c_(m,r)>=h.

There is also a direct generalized staircase obstruction useful in pursuing the exact defects. Apply the [positive-resolvent and quantile normalization](../../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md), Sections 1–2, to an arbitrary base H, degree d<=ng, and n>(g+1)^2+floor(g^2/4). It yields a fixed signed representative E_i=P+Z_i, where P is an effective base divisor of degree k<=g, every base coordinate has at least g+2 nonpositive deviations Z_i(v), and every effective rank witness can be written

    D'_i = n p_i + Z_i + x + L_H p_i,
    p_i>=0,   x>=0,   P'=x+sum_i p_i ~ P.             (5)

Fix any integral base equivalent Q~P and any total order of H. Set nu_H(v)=number of earlier neighbors minus one, and

    t_v=(Q(v)-nu_H(v))_+.

Assume t_v<=g+2 for all v. At each v choose t_v distinct nonpositive deviations, and put staircase target levels t_v,t_v-1,...,1 on them. If a level is L, demand max(0,L+Z_i(v)) chips there; its offset by -Z_i(v) is at least L. The total target cost is at most sum_v binom(t_v+1,2). If D' in (5) covers it, then any selected position with level L>x(v) requires p_i(v)>0: if p_i(v)=0, its capacity is at most Z_i(v)+x(v), since the off-diagonal Laplacian entries are nonpositive. Thus sum_i p_i(v)>=max(0,t_v-x(v)), and P'(v)>=t_v. This is impossible: Q-P'<=nu_H, whereas Q-P' is principal and has an effective equivalent, and nu_H has rank -1.

More strongly, let H_v=sum_i (-Z_i(v))_+. By assigning the staircase to the largest deficits and padding with nonpositive entries, the elementary staircase-saving lemma of the [two-row eventual theorem](../../johnson-rook-scramble/im-results/two-row-eventual-gonality-sequence-agent8.md) saves at least min(H_v,t_v) chips at each coordinate. (If a deficit exceeds its assigned staircase level, its saving together with one from each earlier deficit already reaches t_v; otherwise the saving is the sum of the selected deficits, at least min(H_v,t_v).) We conclude

    rank(D)+1 <= sum_v [binom(t_v+1,2)-min(H_v,t_v)].    (6)

This incorporates base linear equivalence and all base acyclic orders, not merely the coordinate transfer budget, and requires no alignment of chosen target layers between coordinates or assumption that their other deviations are nonpositive.

For H=K_m choose Q with range<=m and order ascending as in Section 1. The same prefix majorization gives t_v<=floor(k/m)+1<=g+1, so (6) applies, and the unsaved sum is <=R_m(k)+1. In particular any rank-r divisor of degree <=ng in the band R_m(g-1)<r<=R_m(g) must have k=g in this quantile normalization. To derive the exact defect and full minimum classes for m>=4, it remains to control the deficit savings (6) simultaneously with the possible base classes and their row orders. This is a finite base optimization, independent of n once the normalization threshold holds.

## Status

The uniform-rank maximum and explicit slope formula (1)–(3) hold for every complete base and every rank. The generalized staircase bound (6) is a new lower-bound method for arbitrary bases. The geometric construction in Section 2 holds for all finite m,n with g<mn, in particular throughout the lower half of the special-degree interval when m<=n. A matching all-class finite-width lower bound beyond m=2,3 (apart from rank four), or a general exact defect theorem for m>=4, is not asserted.

Source context: Speeter, arXiv:2203.16619v2 (2022), first three rook gonalities and fourth-gonality question; Baker's specialization lemma; the prior [finite transfer theorem](../../johnson-rook-scramble/im-results/complete-factor-higher-gonality-agent8.md) and [quantile normalization](../../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md). Independent mathematical reviews and a dedicated novelty assessment are required. No verified-original-problem count increment.
