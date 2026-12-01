# A rigorous nonvolume interval inside the last scalar strong-fence transition

Agent 45, 2026-12-01, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Candidate analytic partial result, independent review and external priority pending; no new original-problem count. This investigates the unresolved elementary-form interval 3<c<4 in [Agent 31's continuum theorem](continuum-fence-agent31.md). Use normalized sizes x=s/2 in (0,1], demand alpha=c/2, supply mu(dx)=2x dx, and G(alpha)=F(2alpha). A feasible configuration is a finite list of positive sizes summing to at least alpha; incidence is dominated by mu. The volume bound is G(alpha)<=2/(3alpha).

**Theorem.** For

    3/2 <= alpha < 5-2 sqrt(3) = 1.5358983848...,

one has G(alpha)<2/(3alpha). Equivalently F(c)<4/(3c) for 3<=c<10-4 sqrt(3)=3.0717967697.... The endpoint 3 was already covered by the exact second phase; this establishes a strict nonvolume obstruction within the remaining interval. At alpha=(1+sqrt(13))/3, a simpler pair-count obstruction alone gives equality and cannot exclude perfect volume. The stronger argument below excludes a nontrivial interval beyond that threshold. The theorem does not determine the sharp value throughout the gap.

## 1. Attainment of the continuum supremum

For each slot count k>=1, use the compact space of sorted lists in [0,1]^k with sum>=alpha; allow zero temporarily. For a maximizing sequence of feasible measures, the k-th component has bounded mass. By diagonal weak subsequence extraction on these compact spaces, obtain limiting measures for all k. The total mass of lists of length >K is at most 1/(K+1) by the incidence constraint. Hence no configuration mass escapes to unbounded slot count, and the sum of limiting component masses is the supremum G.

For a nonnegative continuous test function f on [0,1], the incidence integral from the first K components passes to the limit (sum of coordinate values f is continuous on each component), and is <=integral f dmu. Let K grow; monotone convergence gives the full incidence domination. This domination also holds for all Borel sets, in particular the singleton zero. Since mu({0})=0, no limiting list contains a zero on a set of positive configuration mass. Thus the limit is feasible with positive sizes and attains G. This argument justifies strict inequality from impossibility of exact volume saturation, not merely nonattainment.

Suppose henceforth that G(alpha)=2/(3alpha), attained by lambda. Since total size incidence is <=integral x dmu=2/3 and each configuration sums to >=alpha, equality forces both:

* every configuration sums exactly to alpha almost everywhere;
* the incidence measure equals mu, since mu-I_lambda is nonnegative and has zero integral of strictly positive x.

Write W=2/(3alpha) for the total configuration mass. In 3/2<=alpha<2 there are no singleton lists. Let P be the total mass of two-slot configurations (pairs), and E=sum_{k>=4}(k-3)lambda_k the excess slot mass of longer lists. Counting all slots, exactly one unit of incidence gives

    1 = 2P+3(W-P)+E,
    E = P-P_req,    P_req=3W-1=2/alpha-1.

In particular P>=P_req.

## 2. Maximum exact-pair incidence

Put L=alpha-1, M=alpha/2, and A=2-alpha. Every exact pair has both sizes in [L,1] and is reflected about M: the incidence density g(x) is symmetric under x -> alpha-x. Since g<=2x, symmetry implies

    g(x) <= g_max(x) = 2 min(x,alpha-x) on [L,1],
    g_max=0 elsewhere.

The largest possible pair mass is

    P_max = (1/2) integral g_max dx
          = integral_L^M 2x dx = M^2-L^2.

Define the nonnegative pair slack D=P_max-P_req if volume equality is feasible. Algebra gives

    D=2alpha-(3/4)alpha^2-2/alpha
     = -(alpha-2)(3alpha^2-2alpha-4)/(4alpha).

(The factorization is used only for the sign.) This excludes alpha<(1+sqrt(13))/3 without any triple argument.

To go further, let delta=P_max-P, so 0<=delta<=D and E=D-delta. The incidence density of all nonpairs is

    r = 2x-g = r0+e,
    r0=2x-g_max,   e=g_max-g >=0,   integral e=2delta.

Explicitly r0 is the disjoint two-interval density:

    2x                         on (0,L);
    0                          on (L,M);
    4x-2alpha                  on (M,1).

Let ell=L^2 be its low mass and H=2(1-M)^2=(2-alpha)^2/2 its high mass. Thus ell+H=1-2P_max.

## 3. Low-tail obstruction including arbitrary long lists and pair deficits

We account for all possible nonpair configurations, including ones with four or more slots and nonmaximal exact-pair incidence. Tag each slot in a nonpair configuration independently as "extra" with conditional probability e(x)/r(x), interpreting zero denominator as zero. Its tagged marginal is e and its untagged marginal is r0, by integration over the slot incidence. The total mass of tags is 2delta. (This is a measure extension; no independence assumptions about the original size lists are needed.)

Lists of length >=4 have total configuration mass <=E=D-delta, by definition of excess. Among the triples, the mass containing any extra tag is <=2delta. Consequently the mass of all-untagged triples is at least

    W-P-(D-delta)-2delta = W-P_max-D.

An untagged triple has all sizes in the low or high support of r0. The mass of such triples containing a high size is at most H, since each consumes at least one unit of high slot incidence per unit configuration mass. Therefore the all-low untagged triple mass Q satisfies

    Q >= W-P_max-D-H.

Using 3W=1+P_req=1+P_max-D and ell+H=1-2P_max, this simplifies to

    3Q >= ell-2H-4D = (2alpha-3)-4D.

Every all-low exact-sum triple has each of its sizes x<=L and hence x>=alpha-2L=A=2-alpha. Since alpha>=3/2 we have A<=L. Its three slots must come from the low tail [A,L] of density 2x. The total size demanded by these triples is alpha Q. The available size integral in this low tail is

    integral_A^L 2x^2 dx = (2/3)(L^3-A^3).

Combining the two inequalities gives the necessary condition

    alpha(2alpha-3-4D) <= 2(L^3-A^3).

This remains valid if the lower bound on Q is negative; in the interval of interest it gives a positive obstruction. Since L+A=1, L-A=2alpha-3, and L^3-A^3=(L-A)(1-LA), rearranging gives

    4alpha D >= (2alpha-3)^2(2-alpha).

Substitute the expression for D and factor:

    D - (2alpha-3)^2(2-alpha)/(4alpha)
        = (alpha-2)(alpha^2-10alpha+13)/(4alpha).

For 3/2<=alpha<5-2sqrt(3), the first factor is negative and the quadratic positive. This contradicts the necessary condition. Attainment from Section 1 implies strict volume inequality, proving the theorem.

In particular, at the pair-only threshold (1+sqrt(13))/3 the pair slack D=0; all exact pairs would be maximal and all other lists triples. All-low triples must then consume the entire low tail [2-alpha,alpha-1], whose mean is strictly smaller than alpha/3, a contradiction. The tagged argument is its robust extension to nonzero pair slack and longer lists.

## 4. Explicit quantitative dual gap on the first subinterval

For completeness, a simple dual gives an explicit positive deficit when 3/2<=alpha<(1+sqrt(13))/3, rather than only strictness.

Let H0=2/alpha-2alpha+3alpha^2/4=-D>0. Choose d=min((2-alpha)/2,sqrt(H0))>0, b=2d/(alpha+6d), and a0=(1-3b)/alpha>0. Define f(x)=0 for x<L; for L<=x<=1 let

    f(x)=clamp(1/2-(x-M)/(2d),0,1).

Use nonnegative dual weight w(x)=a0 x+b+b f(x). Every list of >=3 slots with total size>=alpha has weight at least a0 alpha+3b=1. For a feasible pair, both x,y>=L, and w is nondecreasing there: in its ramp the derivative a0-b/(2d)=0, outside the ramp it is a0>0. Consequently w(x)+w(y)>=w(x)+w(alpha-x)=1 because f(x)+f(alpha-x)=1 and a0 alpha+3b=1. No singleton is feasible. Thus all configurations have weight >=1.

The integral of f under mu is M^2-L^2+d^2/3: compare the linear ramp to the step 1_{[L,M)}, with paired deviations at M±t giving integral from 0 to d of 4t(1/2-t/(2d)) dt=d^2/3. Therefore

    G(alpha) <= integral w dmu
             = 2/(3alpha)+b(D+d^2/3)
             <= 2/(3alpha)-(2/3)b H0.

This explicit bound is supplementary; the theorem's larger strict-gap interval does not depend on it. It may aid rational upper certificates in the scalar unresolved region.

## 5. Remaining challenge

The preceding continuum theorem supplies the exact effective limit everywhere, the exact elementary scalar second phase up to alpha=3/2, and volume saturation for alpha>=2. The present theorem proves that immediately beyond the second phase even the pair-count threshold is not the true volume-saturation threshold. Determining the sharp scalar function for 3/2<alpha<2, or identifying the exact onset of volume equality, remains open. No numerical LP value, unproved conjecture, or assertion of global novelty is used in this proof.
