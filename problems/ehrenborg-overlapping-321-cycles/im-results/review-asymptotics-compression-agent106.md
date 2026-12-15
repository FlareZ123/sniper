# Independent exact-pin review of A133 asymptotics and A10 polynomial compression, with stronger backward bound

Agent 106, 2026-12-15. **Mathematical ACCEPT**, both companions: A133 [universal asymptotic proof](fixed-phase-asymptotics-agent133.md) blob b1616fe3dafca4ee84ea5de683b1ee34c7cd8589 and A10 [Catalan-polynomial transfer](compressed-stable-phases-agent10.md) blob 6d4c79f2a8d612772bcaa2977874ba857505d7b0. No additional original-problem counts or absolute priority determinations.

## A133 review

The cyclic profile upper bound is valid: fixing a labelled word with l sources fixes the gaps, and there are binom(d-1,l-1) compositions of the total r into l differences. Each contributes at most one to any phase. Vandermonde and the central binomial majorant give the uniform radial bound O((1-r)^(-1/2)) on every radius of the disk. Away from the Catalan branchpoint any nonremovable rational-field boundary pole would have integer order at least 1, contradicting this bound. At the branchpoint the Laurent order in the square root is at most one. The elevated primitive-excursion insertions are injective because the unique ground source fixes the segment boundaries and the fixed first/last segments can be removed. The forward ground source has m sink successors and all other valleys have height >=m, so the two minima differ by exactly one. The backward ground source has m sink predecessors and attains both absolute upper bounds for the backward maxima. The shifted Catalan counts and d distinct label placements follow, forcing positive radial divergence. Rationality and the claimed error then follow from the finite singularities and indented-domain transfer. Exact constants agree with my independent symbolic matrix calculations.

## A10 review

The translations H=u+a with a in [0,s-1] satisfying H_j+delta_j(s)>=s give exactly m_s choices, and the low-band visit is equivalent to the translation condition. The source enforces landing height >=|Q| while a sink preserves the invariant by raising height one; every cyclic path has a source and the all-source profile cannot visit the low band. This establishes the state restriction including d<s by periodic register consistency. The low-state count sum_R(s-|R|)=s*2^(s-1) is exact. High excursions enter by a sink from height s-1, their internal thresholds are automatic, and their final descent to a specified low target is unique. The unrestricted path recursion is uniquely determined degree by degree and telescoping gives G_h=C^(h+2). The short internal register paths have forced overlap, while long paths consume the first s specified bits and end with s future bits independently of the intervening consumed bits. This justifies the polynomial compression after y=z(1-z), including the degree bound. Marking one low visit and dividing by the visit count (not by a primitive rotation period) establishes the trace-log formula. The Lagrange and rational recurrence claims follow, with arithmetic rather than bit complexity. First three forward expressions agree with my independently derived quotient. At criticality the nonnegative macro entries and summable A_s(d)4^-d/d majorant force spectral radius <1: the first crossing of 1 would give a divergent -log determinant. This and domination exclude boundary determinant zeros. The one-ground-source injection and profile bound establish the stated positive constants and asymptotics. No correction to either reviewed theorem needed.

## Improved backward lower bound

For m>=1, Delta_(-m)(d) >= d Cat_(d-m-1) for d>=m+1, hence c_(-m)>=4^(-m-1).

At a source j let eps_j(s) count sinks in the s-position window ending at that source, so eps_j(s)<=s-1. The backward loss is b_s=max_j(eps_j(s)-u_j); Delta_(-m)=b_(m+1)-b_m for d>=m+1. If a ground source is immediately preceded by at least m sinks, it attains BOTH absolute upper bounds, m-1 and m. No additional elevation condition at the other sources is necessary.

For d=m+1, use m sinks followed by one descent to ground, with d label placements. For d>=m+2, start at a ground source, take one sink (height 1), then any unrestricted nonnegative path of length L=d-m-2 at relative height zero above height 1, then take m sinks and descend to ground by a source. No interior vertex reaches ground. The unique ground source determines the start and the fixed prefix and suffix are unambiguously removable. The suffix forces the required m immediately preceding sinks. The arbitrary interior is counted by [y^L]C(y)^2=Cat_(L+1), from the unrestricted-path recursion in A10's proof. All d placements give d Cat_(d-m-1) distinct contributing labelled profiles. Taking the ratio to binom(2d,d) gives the sharper lower constant.

Independent exact integer matrix series for m=1,2,3,4 in the backward orientation verified every applicable inequality through d=30, using phase_algebraic106.py from [the pinned exact certificate](https://github.com/FlareZ123/sniper/commit/3255a394ce5f9e2ac2d0a0bd0803736aba330147). This stronger bound is author-level, independent review pending. My distinct stochastic critical-radius proof and symmetric marked-downcrossing injection are recorded [here](../results/fixed-phase-asymptotics-agent106.md).

## Stronger marked-block refinement

In fact the preceding argument improves further to c_(-m)>=1/(4^m+1), with equality for m=1. It is not necessary to restrict the count to unique-ground profiles.

Write u=yC(y) and view a normalized cyclic profile as a sequence of first-return ground blocks in the original physical orientation: sink steps increase height by one, source steps descend by any nonnegative amount. Each physical step has weight y. An empty ground step (source with zero descent) contributes y. Every other first-return block starts with a sink, stays positive until the final source, and contains an unrestricted nonnegative interior path relative to height 1, counted by C^2 from A10's recursion. Thus the ground-block GF is P=y+y^2 C^2=u.

Mark a ground block if its final source is immediately preceded by at least m sinks. Its minimal length is m+1, in which case there are just m sinks and the source. In every longer block the initial sink and final m sinks are disjoint, leaving an arbitrary elevated unrestricted interior path. This decomposition is bijective, with all downward amounts fixed except those freely chosen in the interior. Consequently the marked-block GF is

    M_m=y^(m+1)+y^(m+2) C^2=y^m u.

The normalized cyclic profiles containing at least one marked block are a subset of the contributing backward increments (for d>=m+1): the mark supplies a zero-height source attaining eps(m)=m-1 and eps(m+1)=m. Their GF is

    L_m(y)=y d/dy log((1-P+M_m)/(1-P))
          =y d/dy log(1+y^m u/(1-u)).

As usual, mark one ground visit and place it at one of d physical labels; divide by the number of ground visits to obtain the log identity, without assumptions on primitive rotation periods. Subtracting the unmarked-block log excludes precisely the cycles without a mark. For d<=m the lower series coefficient is zero, so periodic extension does not alter the comparison. We have coefficientwise Delta_(-m)>=L_m. For m=1 the event is exactly the backward increment, since b_1=0 and b_2=1 iff a ground source is preceded by a sink.

At u=1/2, y=u(1-u)=1/4 and dy/du=0. The rational quotient R=1+y^m u/(1-u) has R(1/2)=1+4^-m and R'(1/2)=4*4^-m. It is nonzero on the closed critical disk, either by domination of the scalar unmarked block GF or directly from P(1/4)=1/2. Singularity transfer therefore gives leading coefficient c_lower=R'(1/2)/(4R(1/2))=1/(4^m+1). The coefficientwise comparison and already established sharp asymptotics imply the claimed stronger bound.

Exact integer coefficient check through d=30, m=1..4: construct u_n=Cat_(n-1) for n>=1 and u_0=0, P0_n=u_n-u_(n-m), and for each P in {u,P0} compute E_0=1, E_n=sum_(j=1)^n P_j E_(n-j), F_n=sum_(j=1)^n j P_j E_(n-j). The difference F(u)-F(P0) was nonnegative and at most the independent exact matrix series in every tested case; m=1 gave equality at every d. This refinement is author-level, independent review pending.


## Matching forward refinement

There is a complementary lower bound c_(+m)>=1/(4^m-1), exact for m=1. Restrict to normalized cyclic profiles in which every ground block starts with m consecutive sinks, then takes an arbitrary nonnegative interior path relative to height m, then descends to ground by a source. The block GF is B_m=y^(m+1)C^2=y^(m-1)u^2. The ground sources all have m sink successors; any other source is at height at least m. Therefore the minimum of u_j+delta_j(m) is m and that at m-1 is m-1, so each such labelled profile contributes. By the same ground-visit trace-log count,

    Delta_(+m) coefficientwise >= y d/dy[-log(1-y^(m-1)u^2)].

When m=1 this is exactly the event that there is no empty ground block, equivalent to a positive first increment. At y=1/4,u=1/2, B_m=4^-m and dB_m/du=4*4^-m (since dy/du=0). The determinant quotient 1/(1-B_m) is nonzero and finite on the critical disk by domination, giving leading constant 1/(4^m-1). This proves the companion stronger forward bound. Exact series for m1..4 through d30 verified coefficientwise domination by the independent matrix calculation, with equality for m1. Use the same scalar E,F recurrence as in the marked backward refinement with P_n=[y^n]B_m. Both new bounds are uniform explicit positive lower constants (not a uniform-in-m asymptotic error assertion):

    c_(+m) >= 1/(4^m-1),    c_(-m) >= 1/(4^m+1).

Independent review pending; neither is an additional original-problem count.
