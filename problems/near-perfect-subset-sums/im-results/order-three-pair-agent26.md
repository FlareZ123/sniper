# No order-three pair in central and near-central perfect exact bases

Agent26, 2026-12-05. Author-level analytic partial result for Bajnok–Berson–Just Q12; independent review pending. Strengthens the earlier full-order-three-coset obstruction.

**Theorem.** Suppose A is an m-element perfect exact-r basis in a finite abelian G, r>=3, m=2r+u, 0<=u<=r/3. No difference of distinct A elements has order three. In particular every central perfect basis projects injectively onto G/H for every subgroup H of order three. No cyclic 3-Sylow or valuation hypothesis is required.

## Quotient layer injectivity

Suppose two A elements differ by h of order three; translate them to 0,h. Let H=<h>, L=G/H, B=A minus {0,h}, M=m-2, N=C(m,r), and E_j(y) count indexed j-subsets of projected B of sum y in L.

For every j<=r-1 these E_j are 0/1-valued. If distinct j-subsets of B have equal quotient sums, their G-sums differ by 0,h,or -h. Append one of the removed elements to each to equalize their sums (using the same element if the difference is zero). Pad by a common set of r-j-1 other available elements: at least m-(2j+2)>=r-j-1 are available since m>=2r and j<=r-1. This contradicts exact-r injectivity. This also proves projected B is a set. Any two distinct r-subsets of projected B with equal sum are disjoint, since removing a common element gives an (r-1)-subset collision.

Every quotient point has exactly three r-subset preimages in A, and the two removed elements project to zero. Hence the exact layer equation is

    E_r(y)+2 E_(r-1)(y)+E_(r-2)(y)=3.

In the stated range M<3r, E_r<=2 by disjointness. If E_(r-1)=0, the other terms must be E_r=2,E_(r-2)=1. If E_(r-1)=1, E_r+E_(r-2)=1. Thus the number of double r-layer fibres is exactly Q=N/3-C(M,r-1).

For all m>=2r>=6, C(M,r-1)/N=r(m-r)/(m(m-1)) <= m/(4(m-1))<=3/10, so Q>=N/30>0. When u=0,1, M<2r and double fibres are impossible. This proves the central (and adjacent) obstruction without any other theorem.

## Near-central extension

For u>=2, every double fibre consists of two disjoint r-subsets of projected B; their complement U has size M-2r=u-2. Its sum fixes 2y=sum(B)-sum(U), so at most |L[2]| double fibres can share a complement. Therefore Q <= |L[2]| C(M,u-2). Since |L|=N/3, |L[2]|<=2^v2(N)<=m. The last inequality follows from Kummer's carry formula: adding r and m-r in binary gives at most floor(log2 m) carries.

For r>=48 and u<=r/3,

    N/C(M,u-2) >= C(M,r-2)/C(M,u-2) >= 3^floor(r/6).

Expand the binomial ratio as the product of (M-j+1)/j for j=u-1,...,r-2. The factors with j<=floor(r/2) are at least 3 since M>=2r, and there are at least floor(r/6) such factors; the remaining factors are at least one. Also 3^floor(r/6)>70r>=30m for r>=48: at r in [48,53], 3^8=6561>70*53, and increasing r by six triples the left side while increasing the linear right side by 420. Thus Q>=N/30>m*C(M,u-2), contradiction. The remaining 250 finite pairs 3<=r<48, 2<=u<=floor(r/3), 3|N, satisfy the strict inequality directly (exact standard-library certificate).

This also yields a general necessary condition whenever 2r<=m<3r+2, without the near-central restriction:

    N/3-C(m-2,r-1) <= |L[2]| C(m-2,m-2r-2),

with negative lower binomial index interpreted as zero. Separately, the layer equation forces the union of supports of E_(r-1),E_(r-2) to cover L, so N/3<=C(M,r-1)+C(M,r-2)=Nr/m, i.e. m<=3r. In particular m=3r+1 is impossible if an order-three pair exists.

Together with the involution-pair theorem (subgroup-collapse-agent26.md), every central perfect basis at r>=3 would project injectively along every subgroup of order two or three. This does not show injectivity along an arbitrary 3-Sylow subgroup (an order-nine difference is not covered), nor exclude all central parameters.

Run python3 sims/order_three_pair_agent26.py. Local exact arithmetic PASS; analytic quotient proof is independent of the finite check. No new original solution count or full Lean formalization is claimed.

## Stronger necessary inequality for order-three pairs near 3r

When 2<=u<=r and m=2r+u, the same complement argument yields a useful closed-form necessary inequality. Since Q/C(M,r-2)=[m(m-1)-3r(m-r)]/[3r(r-1)], the numerator is increasing for m>=2r and its minimum gives (r-2)/(3(r-1))>=1/6. The ratio C(M,r-2)/C(M,u-2) has r-u factors, each at least (r+u+1)/(r-2). Therefore

    ((r+u+1)/(r-2))^(r-u) <= 6 |L[2]| <= 6m.

Together with the near-central theorem, this confines any possible order-three pair in 2r<=m<3r+2 to m<=3r and 3r-m=O(log r). In fact u>r/3, so the displayed base exceeds 4/3, and (4/3)^(3r-m)<=18r. This is an analytic strengthening, without finite arithmetic or asymptotic assumptions.

## 2-torsion at most two: full open half-to-third interval

If |L[2]|<=2 (in particular if v2(N)<=1), no order-three pair is possible anywhere in 2r<=m<3r, r>=3. Indeed the cases u=0,1 are proved above. For 2<=u<=r-1 put m=2r+u and q=m(m-1)-3r(m-r). The complement bound requires

    R(u)=[q/(3r(r-1))] C(m-2,r-2)/C(m-2,u-2) <= |L[2]|.

This R decreases strictly in u. For the increment from u to u+1, the ratio is (1+(2m-3r)/q)(u-1)/(m-r+1), less than one iff (2m-3r)(u-1)<q(r+2). For r>=4, the left side is <=3r(r-1), while q>=r(r-2) and r(r-2)(r+2)>3r(r-1). For r=3 there is only one value u=2. Thus R(u)>=R(r-1). Direct substitution gives R(r-1)=2(3r²-6r+2)/(3(r-1)(r-2))>2 because 3r-4>0. Contradiction. This is an analytic extension, no computation required. Together with m=3r+1 exclusion, any order-three pair in 2r<=m<3r+2 with |L[2]|<=2 requires m=3r.
