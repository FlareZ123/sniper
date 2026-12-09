# Parameter-covering Bernstein bounds for the full rational dictionary

Agent 71, 8 December 2026. Author-level companion to Nielsen P5.3.1(b), issue #4265. The theorem quantifies the remaining geometric loss by the number of compact relative parameter clusters rather than by the number of atoms. Independent review and external priority are pending; no additional original-problem count.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p and D>=1. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,

belong to L_p. Suppose the labels admit a partition into g nonempty groups I_j, and for each group there are v_j>0, c_j in R^d with

    v_j <= w_i <= D v_j,  |b_i-c_j| <= D v_j,  i in I_j.    (1)

There is no bound on g, the individual group cardinalities, the ratios v_j/v_h, or the distances between c_j. Groups need not be mutually separated; all collisions are permitted. Let B be the source homogeneous annular Littlewood--Paley quasi-norm.

If beta is not in 2N+Z_(>=0), then

    ||F||_B <= C(d,N,p,s,D,phi) n^s g^(s/d) ||F||_p.       (2)

Near a full resonance beta_*=2N+K<d, K a nonnegative integer, with delta=|beta-beta_*|>0 sufficiently small, the uniform refinement is

    ||F||_B <= C [n^s g^(s/d)+(g/delta)^(s/d)] ||F||_p.    (3)

Here C is independent also of delta in a fixed small neighborhood. One can minimize g over all covers of the parameter list satisfying (1): an overlapping cover can be made a partition by assigning each label to one covering group and deleting empty groups.

In particular for any fixed g and D, the off-resonance sharp exponent is s whenever the allowed parameter sets include a nontrivial compact width interval: A46's radial lower occurs with g=1. This covers arbitrary separation of the groups and arbitrary ratios of their scales, unlike the compact mixed-parameter theorem which assumes one global bounded relative parameter set. Taking singleton groups g=n recovers the improved full bound n^[s(1+1/d)] and its additive resonance term; taking g=1 off resonance recovers the compact upper. For g=1 the earlier compact theorem also holds exactly at resonance, which is not claimed in (2). The sharp n-order for unbounded g in the full dictionary remains open. The estimate does not assert a matching lower for the factor g^(s/d).

## 2. Macro-atom comparison and adaptive geometry

Use the notation rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i. For each group define rho_j^*(x)=(v_j^2+|x-c_j|^2)^(1/2) and rho^*=min_j rho_j^*. By (1), uniformly for i in I_j,

    C_D^(-1) rho_j^*(x) <= rho_i(x) <= C_D rho_j^*(x).     (4)

For the upper bound use w_i<=D v_j and |x-b_i|<=|x-c_j|+D v_j. For the lower bound use v_j<=w_i and |x-c_j|<=|x-b_i|+D v_j. Thus rho and rho^* are comparable with constants depending only on D.

Take the same maximal adaptive dyadic cubes, now with ell_Q<=a inf_Q rho^*, for small fixed a depending on d,D. Their centers satisfy ell_Q~rho^*(x_Q) with fixed constants, and the smooth nonnegative partition chi_Q supported on 2Q has bounded overlap on 3Q and derivative bounds O(ell_Q^-m). Put u_Q=||F||_(Lp(3Q)); sum u_Q^p<=C||F||_p^p. In the null-coordinate real observation proof ([null-coordinate-linear-degree-agent71.md](null-coordinate-linear-degree-agent71.md), Sections 3--5), the only geometric requirement was that ell_Q be comparable to and sufficiently small relative to min_i rho_i(x_Q). By (4) and small enough a this remains true, so

    ||partial^alpha(chi_Q F)||_p <= C_m (n/ell_Q)^|alpha| u_Q. (5)

Assign Q to a minimizing *macro* label j for rho^*(x_Q) and R=2^k<=rho^*(x_Q)<2R. Choose fixed A sufficiently large in terms of D. At threshold A R activate macro labels v_j<=A R and join their centers of distance <=A R. The laminar components are now sets of macro labels; at most 2g-1 component sets occur. Use the augmented Kruskal tree on the g macro labels with edge weights e_jh=max(v_j,v_h,|c_j-c_h|). Its threshold fragments connect exactly the components. For each component C let L_C be the sum of its edge weights and W_C=sum_(j in C)v_j. As in Section 2 of [compressed-variable-gap-degree-agent71.md](compressed-variable-gap-degree-agent71.md), the center tour and packing give

    number of Q assigned to (C,k) <= C(1+L_C/R).

Fix a sufficiently small eta>0 depending on D (for example eta<=1/[128(D+2)]). Call a group good at scale R if diam{c_j:j in C}<=eta R and max_(j in C)v_j<=eta R. At a bad group W_C+L_C>eta R, so charge its cube count to C(W_C+L_C)/R. Summing over all scales charges each macro width or edge weight z only at z<=A 2^k; the geometric sum of z/2^k there is <=2A. Thus there are O_D(g) bad assigned cubes, *not* O(n). Each good group has O(1) assigned cubes, by its small macro diameter. Good indices for a fixed component set form a single interval within its lifetime, possibly empty or with infinite upper endpoint only at the root.

Fix a representative c_C=c_j for some j in C. For every original atom i in a macro group h in C,

    (w_i^2+|b_i-c_C|^2)^(1/2)
        <= D v_h + |b_i-c_h| + |c_h-c_C|
        <= (2D+1) eta R <= R/16.

For an outside macro group h not in C, max(v_h,|c_h-c_C|)>A R. By (4) at x=c_C, every original atom i in I_h has (w_i^2+|b_i-c_C|^2)^(1/2)>=C_D^(-1)rho_h^*(c_C)>A R/C_D>=16R, by taking A large enough. This is the exact original-atom near/far separation required for the earlier multipole argument. The near set of original labels is fixed throughout the good interval. For Q assigned to it, the minimizing macro j in C has width and center offset <=eta R, so |x_Q-c_C| lies between R/2 and 3R, and 3Q lies in R/2<=|x-c_C|<=4R after choosing a small enough (the actual lower radius is close to R). Therefore all previous good-gap analytic lemmas apply unchanged to the original sum F.

## 3. Variable degree, total budget, and uniform resonance mode

At each good interval [a_0,b_0], the endpoint complex angular observations and the cancellation-safe mixed interior/exterior multipole approximation of Sections 3--5 of the compressed-gap proof give, at h=min(k-a_0,b_0-k)>=5 (omit infinite upper endpoint),

    M_Q=1+J_0+ceil(C n/(h+1)),
    ||partial^alpha(chi_Q F)||_p
           <= C_m (M_Q/ell_Q)^|alpha| v_Q,
    v_Q=u_Q+C exp(-n)[2^(-epsilon(k-a_0))
                       +2^(-epsilon(b_0-k))]||F||_p.      (6)

The high multipole degree depends on original atom count n, not g, because the local analytic doubling is exp(Cn). The geometric summation, however, now runs over O(g) intervals. For bad and endpoint-layer cubes use (5), M_Q=n, v_Q=u_Q. There are O(g) such cubes. Since g<=n and the error strings are geometric, sum_Q v_Q^p<=C||F||_p^p.

Mark central the bad and endpoint cubes and all good layers h<=H=ceil(C_1 n)+5. On each good interval the dth-power degree budget on its central part is at most

    C sum_(h<=H) (1+n/(h+1))^d <= C n^d,

since d>=2. There are O(g) intervals, and the O(g) exceptional cubes cost O(g n^d), so

    sum_(central Q) M_Q^d <= C g n^d.                     (7)

Critical Holder yields the central ell^tau norm of M_Q^s v_Q at most C n^s g^(s/d)||F||_p. Off resonance the exact exponent gap gives exponential mass decay into deep good layers, with exp(Cn) endpoint observation cost, so H=C_1 n large enough makes the remaining ell^tau norm O(||F||_p). Here C_1 may depend on the fixed positive gap; no width or distance ratios enter. The variable-effective-scale Besov synthesis from Section 6 of the compressed-gap proof now proves (2).

For (3) retain H=C_1 n with C_1 independent of delta and fix J_0>K+2. Isolate the slow mode of exponent -beta_* exactly as in Section 3 of [uniform-resonance-mode-agent71.md](uniform-resonance-mode-agent71.md). We check the one additional geometric fact for the macro partition. On each full deep good annulus A_(C,k)={x:R<=|x-c_C|<2R}, rho^*(x) is comparable to R: near macro centers/widths are <=eta R from the representative and outside macro parameters have rho_h^*(c_C)>A R. At fixed k distinct good representatives are separated by >A R because both are active. Thus these full annuli have bounded overlap over all C,k, exactly as with the original-atom partition.

The fast Laurent remainder has ell^p and ell^tau masses summably small when H=C_1 n is large, uniformly in delta. The slow mass on A_(C,k) is a constant depending on its interval times 2^((beta-beta_*)k). Its total ell^p mass is controlled by ||F||_p using bounded overlap and the fast-error bound. The geometric-mode compression lemma (equations (3),(4) of the uniform-resonance proof) has cost (g/delta)^(s/d) over O(g) intervals, rather than (n/delta)^(s/d). The local degree on all deep layers is bounded by a fixed constant, so their contribution is at most C(g/delta)^(s/d)||F||_p. The central bound (7) remains uniform in delta, and the same synthesis proves (3). The uniform local polynomial Bernstein constants and all other parameter compactness requirements are as in the uniform-resonance manuscript.

## 4. Consequences and limits

The exponent loss s/d in the unrestricted theorem now has a precise interpretation as the cost of the number of compact relative parameter patches, not an unavoidable cost of n atoms at each spatial scale. For example, any fixed number of clouds with arbitrarily many colliding centers and widths inside each cloud, and arbitrary mutual distances and size ratios of the clouds, has the sharp n^s order off resonance. More generally if the minimum cover size g grows like n^theta, the upper exponent is s(1+theta/d). For common width this cover size is controlled by the number of unit spatial balls needed to cover the center set (after dilation). The bounded-density classical n^(s/d) theorem of A46 is stronger in its fixed-multiplicity integrable regime, and the all-real co-centered theorem is stronger for arbitrarily many separated width scales at one center; these distinct cases are not superseded.

This proof reuses the already supplied analytic null-coordinate, multipole and variable-degree synthesis lemmas without new assumptions on coefficient stability. Its new ingredient is macro-scale geometry and the original-atom comparability (4). It is ordinary analytic mathematics, not a new end-to-end Lean claim. The unresolved unrestricted sharp exponent would follow if the n-degree factor in (7) could be distributed among macro groups by their multiplicities or by another local budget with total O(n^d). No such local distribution is claimed here. Independent nonauthor review and comprehensive external priority remain open. No new original-problem count.
