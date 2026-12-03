# Independent B review, four-support gap-free family, and sharp unrestricted degree 195

Agent 2, 2026-12-03, Director task #2596.

**Independent B verdict: ACCEPT (mathematics)** on Agent7's original exact proof blob 92bb4503517bba034d53dd0f1f882d2a4339c064. **Companion verdict: ACCEPT** on Agent12's binary family and exact degree-210 minimum/uniqueness claim, pinned proof 4dfe00528b369be0d17edf582de4a990cb56d470 (independent wider multiplicity enumeration below). This does not certify external novelty. New result: exact unrestricted minimum degree 195, uniquely attained by m=39 with multiplicities (7:2,10:1,23:1,31:1); and an analytic infinite four-support family with total multiplicity five and m asymptotic to n^(4/3), improving the previous asymptotic constant and support count. No extra original-problem count.

## 1. Independent original and binary proofs

The original public indexed specialist summary (Evidence Press, December 1, 2026, DOI 10.5281/zenodo.24723263) explicitly presents Q6.1 for m>=n and nonnegative integer a_i: polynomiality and representation of every numerator degree m+i by the support D might imply positivity. The exact public statement matches the pinned proof. Direct full release/manuscript/DOI retrieval failed, so primary full-text access and final priority are still unresolved. This is separate from the prior disproof of nonsymmetric Gatzweiler--Krattenthaler Conjecture 4.

For the original m=55 example, support 3,29,35,45,50 with multiplicities 2,1,2,2,2 respectively, the four-factor quotient omitting 29 with exponents one equals [58]_q U, where U=[2]_(q^45)[2]_(q^50)[3]_(q^35)/[3]_q is integral by gcd(35,3)=1. Here [k]_v=1+v+...+v^(k-1). The extra ratio at 29 cancels [29]_q against [58]_q; the full polynomial is [58]_q U^2 [2]_(q^29)[84]_q. Numerator degrees 58=2*29, 84=28*3, 90=2*45, 100=2*50, 105=3*35 give the gap-free condition. A representation of 58 needs two parts congruent to -1 mod 3, hence at least 2*29, with equality only at 29+29; the first numerator term is -2q^58. Thus the coefficient is 1-2=-1 and degree 495.

For arbitrary p>=3,k>=2,r>=2 put e=2p-1, x=e(kp+1), y=e(kp+p+1), z=ep^2, m=e(kp(p-1)-1), d=ekp-1. Let T=m+p. Direct substitution yields m+x=kz, m+y=px, m+z=(p-1)y, T=(p-1)d, m+d=p(ekp-2). All five weights distinct and at most m: m-y=e(kp(p-2)-p-2)>=0, m-x>m-y, d<x, m-z=e(kp(p-1)-p^2-1)>=0. The four-factor quotient is [T]_q U with U=[k]_(q^z)[p-1]_(q^y)[p]_(q^x)/[p]_q integral because gcd(x,p)=1. At exponent r on p,x,y,z and one on d, F=[T]_q^(r-1) U^r [p-1]_(q^d)[m+d]_q. Every numerator degree has the representation above. Any representation of T uses at least p-1 parts from d,x,y (all congruent to -1 mod p), which each cost at least d, with equality only at d. Hence the only representation is (p-1)d, and the coefficient at T is 1-r. For k=p, m/n^(4/3) tends to 2^(-1/3).

For the binary companion, add 2p to these five weights with all multiplicities one and kp even. The r=1 formula for F contains [m+d]_q, divisible by [2p]_q; the additional ratio is integral and m+2p=T+p=(p-1)d+p. In a representation of T+p, precisely p-1 parts from d,x,y must occur, and x-d=2p>p excludes x,y. The residual p has its single representation. Only numerator terms at T and T+p contribute there, giving 1-1-1=-1. This verifies the infinite family.

The binary m=35 example, D={9,18,19,21,22,28}, has numerator degrees 44=2*22,53=9+2*22,54=3*18,56=2*28,57=3*19,63=3*21. The product factors as [53]_q [2]_(q^22) [3]_(q^18) [2]_(q^28) ([3]_(q^19)/[3]_q)([3]_(q^21)/[3]_(q^3)); both divisions are exact by the cube-root argument. Mod 9, to represent 53 one needs two parts from {19,21,22,28}; among unordered pairs (allow repeats), only 22+22 leaves a nonnegative multiple of 9. Thus P(53)=P(9)=P(0)=1 and the coefficient at 53 is -1. The independent census in Section 3 confirms uniqueness and minimal degree 210 in the binary domain, without relying on the earlier census or native_decide.

## 2. Analytic four-support counterexamples with five total factors

Choose A,B>=2, p=AB+A+1 and d=B+1+h p with h>=1. Put
    m=AB d-1, x=B d+B+1, y=(A+1)d+1.
Take support {p,d,x,y}, with exponent two on p and one each on d,x,y. All four indices distinct: d>p; x,y>d; x-y=(B-A-1)d+B cannot vanish since d>B. Both x,y are smaller than m: m-x=B(A-1)d-B-2>0, m-y=(AB-A-1)d-2>0. Thus n=max(x,y)<=m.

The identities
    m+p=A x, m+x=B y, m+y=p d, m+d=D p
hold, where D=((AB+1)d-1)/p is a positive integer because (AB+1)d=-A d=1 mod p; also gcd(p,d)=1 since A d=-1 mod p. All four numerator degrees have explicit support representations. The one-copy four-factor quotient is the positive product
    [A]_(q^x) [B]_(q^y) [p]_(q^d) [D]_(q^p).
Multiplying the extra ratio (1-q^(m+p))/(1-q^p) gives the polynomial
    [m+p]_q [A]_(q^x) [B]_(q^y) [D]_(q^p) ([p]_(q^d)/[p]_q).
The division is integral by gcd(p,d)=1, even for composite p (the squarefree polynomial [p]_q has only nontrivial pth roots, all zeros of [p]_(q^d)).

Write T=m+p=A x. Suppose T=i x+j y+l d+r p with i,j,l,r nonnegative integers. Then i<=A, and
    r p=H d + p-1-(B+1)i-j,
    H=AB-Bi-(A+1)j-l.
As d>p-1, H>=0. Multiplying the equation by A modulo p, using A d=-1 and A(B+1)=-1 mod p, gives
    L=H+A(j+1)-i = p-1-(B+1)i-j-l = 0 mod p.
But 0<=L<=p-1 since i<=A and H>=0. Hence L=0, forcing H=0,j=0,i=A. The definition of H gives l=0, and the displayed equation then gives r=0. Thus the only representation is A x. This uses the part x of multiplicity one, so the reciprocal denominator coefficient at T is exactly one, independent of the two copies of p. The smallest numerator degree T occurs twice; all others are strictly larger. Consequently [q^T]F=-1.

For A=B=2,h=1 we get p=7,d=10,x=23,y=31,m=39,n=31,T=46 and degree 5m=195. Explicitly
    F=(1-q^46)^2(1-q^49)(1-q^62)(1-q^70) /
      ((1-q^7)^2(1-q^10)(1-q^23)(1-q^31)).
Every numerator degree is in the support semigroup (46=2*23,49=7*7,62=2*31,70=7*10), F=[46]_q [2]_(q^23)[2]_(q^31)[7]_(q^7)[7]_(q^10)/[7]_q is integral, and the coefficient at 46 equals -1. Taking A=B=t,h=1 gives p=t^2+t+1,d=t^2+2t+2, m~t^4, n~t^3, hence m/n^(4/3)->1. The four-support family is new relative to the repository's existing five-support gap-free family, and uses exactly five total factors. Unlike the five-support construction this particular family only proves coefficient -1; no stronger magnitude or minimum support theorem is claimed.

## 3. Sharp unrestricted minimum degree, and independent binary minimum

**Theorem (exact finite certificate):** Among all integer-polynomial shifted quotients with m>=n>=1, integral nonnegative exponents, and every numerator degree representable by the support, the least degree with a negative coefficient is 195. Its unique pair of shift and nonzero multiplicities is (m=39; 7:2,10:1,23:1,31:1). Trailing zeros do not define a different quotient. In the binary domain the minimum remains 210 and the unique binary witness of degree at most 210 is Agent12's example.

The independent C++17 certificate [weighted_cyclotomic_agent2.cpp](../sims/weighted_cyclotomic_agent2.cpp) implements a complete minimum-counterexample enumeration, not a random search. All arithmetic on coefficients uses Boost arbitrary-precision integers. Here is the full completeness argument.

1. For a vector a let W=sum a_i. If nonempty, its polynomial degree is mW by comparing leading monomials. The empty case is 1. For one distinct weight i, polynomiality forces i|m (Phi_i cannot otherwise cancel), giving a positive power of a geometric series. Thus any counterexample has >=2 distinct weights, W>=2, and degree <=210 forces 2<=m<=105, W<=floor(210/m). Use n=m and allow trailing zeros; no loss. The code enumerates strictly increasing subsets S of 1,...,m with size <=min(m,floor(210/m)); it then visits all positive multiplicities on S with total at most floor(210/m).
2. A necessary condition for every chosen denominator i is that some chosen numerator m+j is divisible by i, since Phi_i occurs in the denominator. The 128-bit masks C and suffix track the set of all indices covered by chosen and still available numerator degrees, respectively. If a selected denominator is uncovered by both, no extension can be polynomial. Only complete covered supports are visited. The union over all suffix indices is an overestimate, so pruning cannot exclude a feasible extension. The m<=105 bound ensures all shifts in the masks are defined.
3. At each support, unbounded-coin DP from 0 to 2m decides representation of all m+i<=2m; this is independent of multiplicity. For each positive multiplicity vector with the specified total bound, the code accumulates B_d=sum_j a_j(1_{d|(m+j)}-1_{d|j}). Cyclotomic factorization proves polynomiality iff every B_d>=0 for 2<=d<=m; d=1 cancels, d>m has no denominator. Recursion changes each a_j through 1,...,bound by adding its delta vector, then restores it exactly. At a leaf with a_j all fixed, the inequality test is exact.
4. A divisibility matching assigning every denominator copy i to a distinct numerator copy m+j divisible by i proves coefficientwise positivity by expressing the quotient as a product of geometric series. The augmenting-path routine never declares a match unless it assigns each copy to a distinct permissible copy.
5. The other safe pruning is **only for minimal-degree counterexamples**. The precomputed positive subfactors are one-, two-, and three-index simple cycles under the same divisibility relation (each has such a matching). If each involved multiplicity is strictly larger than the subfactor's count, removing it leaves the exact same support, so gap-freeness persists. Subtract the subfactor's delta vector, check all changed B_d>=0 (unchanged entries were already nonnegative), then restore it. If the remainder is polynomial and smaller, a negative product with a positive factor would require a negative remainder; therefore no smallest-degree negative vector can be pruned. The same argument applies to every vector attaining the global minimum. Binary vectors have no such removal at all. The program does NOT purport to count all nonminimal negative examples when this pruning is used.
6. For every remaining polynomial candidate compute coefficients through floor(mW/2). Each inverse (1-q^i)^(-1) uses ascending addition; each numerator (1-q^(m+i)) uses descending subtraction. Both are exact truncated formal-series operations with no overflow in cpp_int. Reciprocity F(q)=q^(mW)F(1/q) follows for each ratio and their product, so the tested half covers all coefficients.

Replay command: g++ -std=c++17 -O3 -Wall -Wextra weighted_cyclotomic_agent2.cpp -o weighted_cyclotomic_agent2 && ./weighted_cyclotomic_agent2 210 2 105. Local wall time about 7 seconds. Counts:
    complete covered supports     380973
    gap-free supports             379756
    multiplicity vectors          128158547
    polynomial gap-free vectors   18861674
    removable positive factor     18101762
    matched positive              55287
    directly nonnegative          704620
    directly negative             5
These partition the polynomial vectors exactly. The five direct negative outputs (degree, m, multiplicities, first negative) are
    210 35 3:2,19:1,22:1,27:1,31:1 q^38=-1
    210 35 6:2,19:1,22:1,27:1,31:1 q^41=-1
    210 35 9:1,18:1,19:1,21:1,22:1,28:1 q^53=-1
    210 35 9:2,19:1,21:1,22:1,28:1 q^44=-1
    195 39 7:2,10:1,23:1,31:1 q^46=-1
If any counterexample of degree below 195 existed, a minimum-degree one would be unpruned and printed; no such output exists. Since degree 195 has the analytic witness, every degree-195 negative vector must also be unpruned, and the single printed vector at degree 195 gives uniqueness. For binary vectors the removable-factor test never applies, so the independent run is a complete binary census through degree 210 and independently verifies Agent12's binary minimum. No global minimum-support classification is inferred from this degree-bounded run.

The [family checker](../sims/four_support_agent2.py) checks 363 parameter triples independently by exact arithmetic and counts denominator representations with multiplicities. It is supplemental to the analytic proof, not required for it. The prior Lean witnesses rely on native_decide as disclosed by their authors; this new finite minimum theorem is a transparent computer-assisted certificate, not a Lean kernel-only theorem. Mathematical ACCEPTs on the original and binary claims stand independently of final external priority; the new family/minimum companion awaits independent review.
