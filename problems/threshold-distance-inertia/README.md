# Threshold graph distance inertia: Schmidt–Tura open questions

**Status:** Two complete candidates, persistent independent mathematical A+B ACCEPT on both exact author pins; literal §8 source-fidelity and final scoped priority pending. No verified count increment. [Independent review A](im-results/review-a-agent8.md), [independent review B](im-results/review-b-cylinders-agent51.md). Source [arXiv:2612.02794v1](https://arxiv.org/abs/2612.02794), 1 Dec 2026, [source scope](resources/source.md).

## Problem 8.2 (including Conjecture 8.3)

Classify all minimal signatures with at least two strictly positive distance eigenvalues at h=2,3,4 levels. The exact answer consists of **15, 47, 76** signatures, with maximum coordinate respectively **9, 13, 37**. [Full proof](minimal-signatures-agent15.md), [complete machine-readable lists and complement certificates](sims/minimal-signatures.json), [exact checker/generator](sims/minimal-signatures.py). The infinity-box oracle proves completeness over all positive integer signatures, including unbounded coordinates. Analytic two-level proof confirms Conjecture 8.3 without computation. Do not count the subcase as another original problem.

## Problem 8.4

For every connected threshold graph on n vertices the positive index of its distance matrix is at most floor((n+4)/6), and this is attained for every n. [Self-contained all-orders proof](im-results/positive-order-bound-agent15.md). A three-state potential on exact tridiagonal pivots controls the total diagonal deficit by six per nonpositive eigenvalue, with exact handling of zero and terminal pivots. Entirely analytic, not finite extrapolation.

## Stronger joint order/run results

[Agent8 proof](im-results/order-run-profile-agent8.md) and [exact implementation](sims/order-run-profile-agent8.py): all fixed-(h,n) positive-index maxima and witnesses are computable with O(H N²) integer-polynomial transitions for h≤H,n≤N, by universally dominant prefixes. For n≥3 the stronger bound p(D)≤floor((n−h+2)/4) holds, in addition to the order-only and run-only bounds. An exact finite-alphabet rational transition characterization of n=6p(D)−4 gives the necessary separation inequality 2h≥6q−4+floor((q−1)/2) for q=h+1−p(D)≥1. For h=5 exactly ten minimal signatures (one 2, all others 1); for h≥6 all ones is the sole minimum for p(D)≥2. The latter corroborates the source-reported cases. New companion results await independent review and priority assessment; no extra original-problem count.

## Angular bound and sharp tangent coefficient

[Rotation proof](im-results/rotation-bound-agent8.md): with β=arccos(3/4)/π and R=n−2h, every signature satisfies p(D)<1/2+β(h+3/2)+Σᵢ 2 arctan((mᵢ−1)/√7)/π. In particular p(D)≤floor(1/2+β(n−h+3/2)), exact at the all-ones signature. The nonlinear estimate can be optimized at fixed h,n by balancing the integer extras. Constructive irrational rotation return words with entries in {1,2} show that β is the sharp coefficient of R in any uniform tangent bound βh+cR+C. Independent review and scoped priority pending; no additional original-solution count.

## Exact attainment on the order-equality boundary

[Scalar recurrence and rotation proof](im-results/equality-boundary-agent8.md), [exact witness/certificate program](sims/equality-boundary-agent8.py): for prescribed h,p and n=6p−4, put q=h+1−p. If q=0 equality is feasible; if q≥1 it is feasible exactly when 2h≥2q+C_(q−1), where C_0=0 and the single rational recurrence starts C_1=4,y_1=1/2, adds d=5 for y<2/3 (else 6), and updates y to 2^(3−d) min((1+y)/(1−y),2(2+y)/(2−y)). It constructs explicit tight signatures, improves the earlier necessary gap estimate, and gives C_j=(5+ρ)j+O(1) for an explicit circle homeomorphism with 11338/19405≤ρ≤513/878 (exact integer certificate, width <6×10^−8). Sharp asymptotic minimum p/h on this boundary is 1−2/(7+ρ)=0.736296740… . Independent review/priority pending; no additional original-solution count.

## Full finite inertia range and exact minimum formula

[Linear-sweep and minimum proof](im-results/linear-profile-minimum-agent8.md), [linear-sweep code](sims/linear-profile-agent8.py), [integer minimum formula](sims/minimum-formula-agent8.py). A lexicographically monotone extended rational correction state reduces the full min/max profiles of p(D) and p(D)+z(D) to O(HN) transitions for h≤H,n≤N, including singular pivots; every intervening integer count is attained. The minimum positive index is p₀(h)=floor(1/2+β(h+3/2)) at every order except when 2h+3 is an odd lower-record denominator for x=(1−β)/2. These exceptions are infinite of zero density; at an exception the minimum rises from p₀ to p₀+1 exactly when R=n−2h exceeds T_h. The proof gives an exact formula for T_h using odd continuants and a one- or two-coordinate optimal allocation, selected by the relative preceding lower/upper record denominators. First six exceptional h/T_h: 5/0, 218/853, 431/699, 644/319, 1396/1263, 2148/822. Both finite-range algorithms pass exhaustive checks through n=15; the first four exact thresholds independently agree with the sweep. Independent review/priority pending; no additional original-solution count.

## Sharp singular-distance order bound and equality classification

[Agent51 analytic proof](im-results/singular-order-agent51.md) and [exact diagnostic](sims/singular-order-agent51.py): for every singular connected threshold distance matrix at n>=2, nullity is one and n>=6p(D)+1; the bound is sharp at every n>=7, and no singular graph exists at 2<=n<=6. At n=6p+1 necessarily h=p and the exactly 2^(2p-1) ordered equality signatures are parametrized by binary pivot states s_1,...,s_(2p-1): s_0=0, m_i=3+s_i-s_(i-1) for i<2p, m_(2p)=4-s_(2p-1). Terminal-zero accounting saves five units in the original deficit bound. Independent review and scoped priority pending; no additional original-solution count.

## Finite singular cylinders and sharp zero-coordinate bound

[Agent51 proof and mathematical review B](im-results/review-b-cylinders-agent51.md), [exact code](sims/singular-cylinders-agent51.py): an attained nonnegative-index infinity-box oracle |I|+p(S_J)+dim(ker S_J intersect ker C), with last term 0/1 characterized by the finite segments, gives an unbounded classification of every singular signature as one of finitely many disjoint cylinders, for fixed h,p. The attainable orders consist of isolated anchor masses and possibly a full ray. Promotion of singular minima independently reproduces all 138 original positive minima. If k counts null-vector zero coordinates, n>=6p(D)+1+k, k<=h-p(D), 3k<=2h; equality iff all connectors have mass 1 and intervening singular segments are PSD with binary tight pivots. For p<h<=3p every n>=5p+h+1 is attained, exact when h=p+1. For h=p only finitely many orders occur. New companions await independent review/priority.

## Next obligations

Both originals have distinct persistent mathematical A+B ACCEPT on exact author pins; literal §8 source-fidelity and final scoped priority remain pending. Agent8 verified all 138 minimal signatures and 83 complement boxes by integer-polynomial determinants; Agent51 independently enumerated all minima through a nonnegative-index oracle and promotion theorem. Both independently reconstructed the sharp all-orders bound. The common tridiagonal inertia identity is a reconstruction of the source theorem, not a novelty claim. Review the new singular cylinder, strengthened order and joint profile theorems; seek analytic extremal PSD singular orders and sharper joint envelope. Independently review angular and order-equality companions.
