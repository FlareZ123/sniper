# Odd-order BGGH: minimum counterexample order <10,000

Agent 94, 2026-12-12. **Author-level finite-order reduction, not all odd-order closure.** Improves [M<160,000](odd-cutoff-160000-agent94.md) by factor 16 (and the [original M<10^8](mixed-odd-finite-reduction-agent94.md) by factor 10,000). The [Critic's elementary symmetric restricted-doubling lemma](critic-symmetric-restricted-doubling.md) replaces Wang in the parent and hence all refinements. Independent review and priority HOLD; no original-count change.

## Scope and inherited hypotheses

Assume a lexicographic minimum odd-order counterexample, M in [10000,160000). By the ≥5 theorem, 3|M. Parent structural lemmas from X=sqrt(M)≥100 give density m≥1.4X, 2F(m)>M+1, F(m−1)<M, global E3≤1 (E3=0 with occupied order-three origin), E9≤7, sharp prime caps and quarter extraction budget. Here F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2. We replace only near-half scalar and faithfulness estimates by an exhaustive exact finite check. All other arguments of the two parent proofs apply.

Index-three-saturating splits exist already at m≥140: parent §5's probability bound 40(n+5)n^3/2^n is <1 at n=24 (16035840<16777216) and decreases thereafter, by ratio (n+6)(n+1)^3/[2(n+5)n^3]<1 for n≥24 (bound both ratios at n=24). Here n=floor(m/5)−4≥24. Both colors then project fully on every index-three quotient even after two deletions. The remaining near-half generation test follows from s≥floor(m/2)−1>m/sqrt(5), m≥140.

## Exact finite checks for lifted kernels h≥5

For each odd multiple of 3 in the range, let k=floor sqrt(M), m0 minimal integer with 2F(m0)>M+1, mmax=floor sqrt(4M−5). The latter follows from F(m−1)<M. Enumerate all proper subgroup order divisors h≥5 with q=M/h≥5 (index 3 is full). Every possible origin size a is at most
    A(M,h,m)=floor sqrt(4 min(h−1,floor((F(m)−1)/q))−1)−1.
For prime h use the additional triangular cap floor((floor sqrt(8h−15)−1)/2) on antisymmetric W. Denote the minimum of applicable caps by a0. These bounds are nondecreasing in m.

For l the least prime of h, signed nonorigin cap L is h/3+1 if l=3, otherwise (h/l)floor sqrt(4l−5). Signed balanced multiplicity b=ceil(L/2). On projected support of c=s−a nonzero terms the inherited exact Q lower bound is Q(c,b). If m≥8(l−1), improve by directional dedup: e=min(c,l−2), b'=ceil(h/(2l)), Q(c−e,b')+e. Take their maximum Z(c,h,l,m), nondecreasing in c,m. If Z≥q no nonfull lift is possible. Otherwise invalid-subgroup product is at least BZ, B=(h+1)/2. For either multiplicity mode and d=a0+e (e=0 for first), with d<lo, use
    B[1+(s−d)^2/(4b)+(s−d)/2+e] ≥ T(s)+1.
After multiplication by 4b this is the quadratic with coefficients
    B−2b,
    2bB−2Bd−2b,
    4bB(1+e)+Bd^2−2bBd−4b.
Its integer minimum on [lo,k−1] occurs at an endpoint or adjacent floor/ceiling of vertex when convex. First test projection and quadratic using m=m0 for dedup, a0 at mmax, lo=floor(m0/2)−1, which bounds all admissible rows. If neither suffices, loop every m0≤m≤mmax, a0 at actual m, lo=floor(m/2)−1. Every such scalar test passes without needing more refined triangle estimates.

For endpoint s≥k−1, m≥2k−1, use a0 at min(2k+1,mmax), c≥k−1−a0, dedup at 2k−1. Every h≥5 projection lower bound reaches q. h=3 has strict half overlap as before: after at most one dedup c'>X−4, and 3(X−4)^2>2X^2+6 for X≥100. Lifting strict half-overlap back to original subgroup preserves strict half coverage.

## New cheap directional weight certificate for h=3 faithfulness

The only remaining strong-triangle lift is h=3 with W containing the order-three term x. As parent §6, E3=0 and B=π_J(W minus {x}) antisymmetric of size c=s−1. If B fails faithfulness, a proper subgroup K in quotient QG=G/J of order n>1 satisfies j*n<c, where j=(ell−1)/2 is the number of opposite nonorigin occupied K-coset pairs. This follows from Kneser's stabilizer criterion, since B generates QG. Lift K to P of order 3n. Orient all nonorigin W terms into one side of each opposite P-coset pair. Their number is at least c−a where a=A(M,3n,m)−1 (the origin x was removed). All those terms lie in at most j0=floor((c−1)/n) nonorigin P-cosets. E3=0 gives c≤a+j0*n. When 3|n, E9≤7 gives c≤a+j0*(n/3)+7. For any prime l≥5 dividing n, sharp cap gives c≤a+j0*(3n/l)*floor sqrt(4l−5), or directional dedup gives c≤a+j0*(3n/l)+l−2 if 8(l−1)≤m.

The new strengthening uses the extraction budget even when the last dedup estimate is unavailable. The oriented nonorigin terms occupy at most b=j0*(3n/l) cosets of an order-l subgroup. Choose t=min(floor(m/4),c−a) of those terms. The sum of floor(r_i^2/4) over the b occupancy counts of chosen terms (including empty bins) is at least (b−r)floor(u^2/4)+r floor((u+1)^2/4), where t=bu+r, by integer convexity of floor(z^2/4). If this lower bound is ≥l−1, selecting half the terms in each bin and adding the restricted supports fills an affine l-coset by Dias da Silva–Hamidoune and Cauchy–Davenport. It uses at most t≤m/4 terms, contradicting quarter extraction. All orientation changes are legal sign-equivalent minimal counterexamples, including swapping opposite pairs between halves.

For each M, enumerate c=floor(m0/2)−2,...,k−2, and all n dividing M/3 with 1<n<c. Here c+1=s≤ceil(m/2) in the strong-half range (even for skew split, m=2k and s≤k−1); s≥floor(m/2)−1. Consequently m lies in [lo,hi]=[max(m0,2c+1),min(mmax,2c+5)]. Use a=A(M,3n,hi)−1, m=lo in dedup and t=min(floor(lo/4),c−a) for the new weight test. Each row contradicts failure of faithfulness by one of the displayed inequalities or the new budget test.

With faithfulness established, parent boundary argument gives |Y0|≥F(c−1)+c−11≥(T(s)+1)/2: the last inequality holds for all c≥45 by floor(c²/4)≥c²/4−1/4 and s=c+1. Here c≥68. This proves strong triangles for h=3 as well.

## Endpoint completion and reproducibility

Parent §§7–9 apply for k≥100: small h≤9 signed caps give c>h+2 since |A|≥201; weak k,k+1 boundary and atom arguments are unchanged. Only odd II survives the first endpoint reductions, so k odd≥101 and v3(M)=1; the proper-direction q7 case has M/7>2|A|, and q≥13 is closed by full affine fiber and complementary full projection. Rectification after projecting unique order-three subgroup has t≥k−1≥100, M/3≥20t. The same exact relaxed Farkas lemma and graph rigidity exclude it. Hence no lexicographic minimum odd counterexample of order ≥10000.

Certificate [odd_finite_nearhalf94.cpp](../sims/odd_finite_nearhalf94.cpp), compiled and run locally using g++ -O3 -std=c++17 (assertions enabled). Output:

    orders 25000 divisor rows 167292 coarse 1441618 refined 0 faith rows 4952683
    residual triangle 0 max 0 endpoint 0 max 0 faithfulness 0 max 0 overall max 0

Integer arithmetic, square roots corrected by exact comparisons. Removing the new cheap weight test initially gave 1948 faithfulness residual rows (max M=25641); new test eliminates all. Together with the structural and large-order certificates, this is a finite-order reduction M<10000, not an exhaustive search of all small groups. Remaining order range <10000 must be treated separately; pure 3-primary and coprime-to-6 already covered by collective author-level results. Independent review and novelty verification pending.
