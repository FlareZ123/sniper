# Strong torus distance packing domination

**Status:** Candidate complete negative answer to the positive-p bounded-deficit question, and broad exact/equality classification for large sides. Literal p=0 version was implicit in classical torus covering; no original verified count. Independent review and stronger-result priority pending.

Source: Bujtás–Iršič Chenoweth–Klavžar–Zhang, [Annals of Combinatorics, 26 March 2026](https://doi.org/10.1007/s00026-026-00814-0), Section 6 Problem 1(i),(ii). For nonnegative d,p, gamma_d^p(G) is the smallest cardinality of a d-distance dominating p-packing (infinity if none). Problem 1(i) asks when the strong product of cycles attains the product of factor values; 1(ii) asks whether the finite deficit is uniformly bounded.

## Current strongest results

[Agent 4's manuscript](im-results/unbounded-deficit-and-balanced-agent4.md) proves:

- For L=2d+1, d,k>=1, 1<=r<L, N=L^2 k-r and 0<=p<=L-2, exact gamma_d^p(C_N)=Lk and gamma_d^p(C_N strong C_N)=Nk. Deficit rk is unbounded even for fixed d>=2, p=2d-1. Explicit homomorphic modular construction and matching slice lower bound.
- For m,n>L, gamma_d^0(C_m strong C_n)=ceil(max(n ceil(m/L),m ceil(n/L))/L). A balanced integer diagonal realizes the lower bound. This unrestricted case overlaps classical covering theory; for d=1 the result is explicit in Watkins–Ricci (2002).
- For m,n>=L^2+1, the identical exact formula holds simultaneously for 0<=p<=L-2. This gives equality iff min(a(bL-n),b(aL-m))<L, where a=ceil(m/L), b=ceil(n/L). The manuscript also gives two general sufficient conditions for the balanced diagonal to be a p-packing at smaller widths.
- [Integer witness verifier](sims/verify.py) passed 2,505 cases; proof is analytic, not computational extrapolation.

[Complete p<=d equality classification](im-results/equality-p-le-d-agent4.md): for all cycles, equality iff min(a(bL−n),b(aL−m))<L or a=b=2,p=d. Explicit one-saving balanced and thin gap constructions; three-center impossibility extends to all p>=d when factors finite. [Direct checker](sims/verify-equality.py) passed 13,615 cases. [Exact all-p thin formula](im-results/thin-high-p-agent4.md) now closes every case with a<=2 or b<=2 and finite factors. For a=2, P=p+1, Delta=L−P, u=m−2P, c=m−L, s=bL−n, d<=p<=2d−1: if slice permits a saving, exact value 2b−1 iff c>=P or (b−1)u+t*(Delta−u)>=P, where t=0 for s<P and b−ceil((2P−L)/Delta) otherwise; else 2b. Analytic necessity via isolated consecutive pairs and odd gap winding. [Direct checker](sims/verify-thin.py) passed 5,366 strict cases. Problem 1(i) remains open only for a,b>=3 at intermediate widths with d<p<=2d−1 and finite factor values. The separate infinity conjecture is reportedly disproved in Demaret–Dorbec's September 2026 seminar; see the manuscript's source assessment. Do not equate that question with the finite-deficit target.

Review: two independent identities and comprehensive priority assessment are needed. No verified-count increment.
