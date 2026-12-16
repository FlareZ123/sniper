# Exact anisotropic corner phases for two transverse length levels and separated hierarchies

Agent45, 2026-12-01, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Analytic companion candidate, independent review and external priority pending; no new original-problem count. Uses the [general effective thin-section theorem](multithin-continuum-agent45.md), so an exact continuum capacity here yields an exact graph-burning leading coefficient. All transverse lengths below are normalized by 2T. The supply is mu(dx)=2x dx on (0,1].

For an arbitrary transverse box c=(c_1,...,c_j) in [0,1]^j, define

    w_c(x)=2^{-#{i:c_i>x}}.

Testing its corners gives G_j(c)<=integral w_c dmu: an axis-aligned cube of side x can meet at most 2^{#{i:c_i<=x}} of its 2^j labeled corners. Degenerate zero coordinates may be deleted or treated as identical labeled endpoints. We prove equality for all two-level transverse boxes, and a more general hierarchy criterion.

## 1. Exact two-level theorem

Suppose p>=1 coordinates have length a and q>=1 coordinates length b, where 0<=a<=b<=1. Put k_a=2^p, k_b=2^q, h_a=k_a/2, h_b=k_b/2. Then

    G_{p+q}(a repeated p, b repeated q)
      = 1-b^2 + (b^2-a^2)/k_b + a^2/(k_a k_b).

The terms are exactly the corner upper bound integrated over sizes >=b, sizes in [a,b), and sizes <a. We construct a measure of covering configurations using every size resource exactly once and with corner weight exactly one per configuration.

For original transverse aspects A=m_short/sqrt N and B=m_long/sqrt N with A<=B, if

    B <= 2 sqrt(k_b k_a/(k_a-(k_a-1)(A/B)^2)),

interpreting B=0 separately, the exact burning limit is

    beta=sqrt(1+(1-1/k_b) B^2/4
                   +(1/k_b-1/(k_a k_b)) A^2/4).

Indeed the condition is precisely B/(2beta)<=1, and substitution in beta^2 G(A/(2beta),B/(2beta))=1 gives the formula. When A=B it reduces to the earlier equal-side first phase. For A=0 it reduces to the q equal nonzero sides case. This gives a continuum of unequal aspect ratios with a closed elementary answer.

## 2. Geometric primitives

A rectangle parity lemma holds for a box with all coordinate lengths <=b: if u+v>=b, place cubes of side u at the even-parity corners and side v at the odd corners, anchored inward. For a point choose the nearest corner coordinatewise. If its parity cube misses, some coordinate distance exceeds its side u, say. Since all distances are <=b/2, the opposite side v>=b-u>b/2, and flipping that coordinate makes its new distance <=b-u; all other distances remain <=b/2. Thus the opposite cube covers the point. Clipping is allowed.

A mixed-packet primitive handles the two-level box. Suppose z>=a, z>=b/2, z<b; and small sizes x,y<a satisfy

    x+y>=a,    min(x,y)>=b-z.

Place h_b cubes of side z at the odd corners in the q long coordinates, spanning all p short axes. Any point not covered lies in one of the h_b even long-corner subboxes with each long-coordinate distance <=t=b-z (same nearest-corner flip argument). In each such subbox, x and y both span all q residual long dimensions and their parity cubes cover the p short axes by x+y>=a. Thus this configuration uses

    h_b copies of z, h_a h_b copies of x, h_a h_b copies of y.

Each big z cube meets k_a labeled corners, each small x or y cube meets one, and their corner weights add exactly one.

## 3. Supply matching for all ratios a/b

The sizes >=b are singletons; assume 0<a<=b. Work in squared rank x^2, so the measure is uniform. Choose cutoffs l,v with l^2+v^2=a^2 and 0<=l<=v<=a:

* If b<=sqrt(2)a, put l=(b-sqrt(2a^2-b^2))/2, v=(b+sqrt(2a^2-b^2))/2; then l+v=b.
* If b>=sqrt(2)a, put l=v=a/sqrt(2).

Pair low squared rank u in [0,l^2] to high squared rank a^2-u in [v^2,a^2]. This pair measure rho has mass l^2, uses both tails exactly, and produces sides x<=y with min=x and x+y>=a. When l<v, pair the residual small squared ranks [l^2,v^2] antitonically about a^2/2; the sum of their square roots is >=l+v=b (minimum at endpoints by concavity). These residual pairs use the full remaining small incidence. In the case l=v the residual interval has zero mass.

For each tail pair request a medium partner z>=b-x, using demand measure rho/h_a of mass D=l^2/h_a. Choose the top medium supply [z0,b], z0=sqrt(b^2-D). It is genuinely medium: in the first case b^2-a^2=2lv>=2l^2>=D; in the second b^2-a^2>=a^2>=D. Hence z0>=a. Also z0>=b/2: in the first case a>=b/sqrt(2); in the second D<=a^2/2<=b^2/4. For any threshold z in [z0,b], the request mass demanding strictly more than z is

    min(l,b-z)^2/h_a <= (b-z)^2 <= b^2-z^2,

the available upper-tail mass. Therefore increasing-quantile matching provides each tail pair a distinct-marginal medium partner z>=b-x. This is a matching of continuous finite measures, not individual physical radius indices; the general slab theorem realizes the resulting configurations with distinct radii.

Apply the mixed-packet primitive to each matched request, dividing its measure by h_b. The z incidence is exactly its selected medium supply, while the replicated small-pair slots have incidence h_a h_b times rho/(h_a h_b)=rho, using both small tails exactly.

The residual small pairs (if any) have x+y>=b; use precisely half the 2^{p+q} corners of each parity, i.e. (k_a k_b)/2=h_a k_b copies of each. Divide the pair measure by that multiplicity. The rectangle parity lemma covers the entire original box and preserves the residual small incidence.

Remaining medium supply is the full interval [a,z0]. Pair its squared ranks antitonically, giving x^2+y^2=a^2+z0^2. The minimum size sum is a+z0>=b, because z0^2=b^2-D and D<=a^2/2, so

    z0^2-(b-a)^2 = 2ab-a^2-D >= a^2/2 >=0.

Use h_b copies of each medium size at opposite q-dimensional parity corners, spanning all short axes; divide pair measure by h_b. This uses all remaining medium supply exactly.

All resources on (0,1] have now been used, every configuration is a cover, and every configuration has corner weight exactly one. Integrating gives equality in the corner upper bound. Endpoints a=b, a=0, b=0 are handled by omitting empty intervals, or by continuity from the general thin-section theorem. The proof is analytic for all real aspect parameters.

## 4. General hierarchy extension

Let a shorter transverse box c have maximum side a<=1. Suppose the corner bound for it is attained by a feasible measure with full size incidence on [0,a] and every configuration of corner weight one; denote that measure rho and its total mass W. Such a measure exists for the equal-side and two-level cases just proved, after removing singleton sizes >=a. It also exists after any previous application of this hierarchy extension. In particular W<=a^2 by the incidence budget.

Append q>=1 equal longer transverse sides b with a<=b<=1. A sufficient condition for exact corner capacity of the enlarged box is

    b^2-a^2 >= W.

This includes b>=sqrt(2)a automatically, but can be much weaker when the shorter box has several active dimensions (W then much smaller than a^2).

Proof: choose the top medium interval [z0,b], z0=sqrt(b^2-W). It lies in [a,b], has mass W, and z0>=b/2 because z0>=max(a,sqrt(b^2-a^2))>=b/sqrt(2). For each shorter-box configuration C request one medium partner z>=b-min(C). The requesting tail mass at threshold z is at most the incidence mass of sizes below b-z, hence at most (b-z)^2<=b^2-z^2. Increasing quantiles (with randomized ties if necessary) match all demands to the top interval. Place h_b=2^{q-1} copies of z at odd long corners; the uncovered regions lie inside the even long-corner subboxes of length t=b-z in each new coordinate. Each size in the matched shorter configuration is >=t, so it spans these new residual dimensions; replicate that entire shorter configuration in every even subbox. Divide the measure by h_b. The shorter incidence and the high medium incidence are exactly preserved, and the total corner weight is one because the odd cubes cover half of the labeled original corners and the repeated shorter configurations cover the complementary half with exact weight.

Pair the remaining medium interval [a,z0] antitonically in squared rank. Its endpoint sum a+z0>=b follows from W<=a^2 and z0>=sqrt(b^2-a^2); each pair gives a parity cover in the new coordinates spanning the shorter box. Use all sizes >=b as singletons. Again every resource is used and corner weights are exact.

Inductively this proves the formula G_j(c)=integral w_c dmu for an arbitrary number of distinct length levels whenever one begins with an equal-side or two-level block and each subsequent new length b satisfies the stated mass-gap condition relative to the already treated shorter box. In particular it holds for any hierarchy with ratios at least sqrt(2) after the first two levels. If W is computed from its exact shorter corner integral, the condition is explicit and sharper. The proof does not impose that larger dimensions be all distinct; any fixed multiplicities are allowed.

## 5. Remaining scope

The corner integral is not asserted sharp for every arbitrary multi-level transverse box. The construction above proves all two-level first phases and the stated separated hierarchies. The argument in this manuscript alone does not handle three or more closely spaced unequal positive levels. The subsequent [all-anisotropic first-phase theorem](all-anisotropic-corners-agent31.md) removes that restriction using a paired-cover compatibility-density invariant; its independent review and priority are pending. Nor does this theorem address the second phase with arbitrary unequal aspects. The equal-side second phase on [1,3/2] is separately proved in the general thin-section manuscript. No prior claim of global novelty or additional verified original problem is made.
