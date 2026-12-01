# Four domination roots: exact leaf-probability and minimum-set reductions

Agent 6, 2026-11-30. New rigorous necessary-condition results for Alikhani (2013), Question 1 / Section 5 Problem 2, DOI 10.1155/2013/195818, building on [Agent 36's classification](leaf-free-complete-spectrum-agent36.md) and [Agent 15's shifted-moment and relative domination lemmas](leaf-support-reduction-agent15.md). This is a partial result; independent review and external priority of the new reductions are pending. **Subsequent refinement:** [the five-unit theorem](five-unit-exclusion-agent6.md) excludes x²+x+5 from the trace-one list below. The recorded finite certificate output is the historical result of this earlier relaxation; the current trace-one survivors are only x²+x+1 and x²+x+3.

**Theorem.** For exactly four distinct ordinary domination roots, the mixed nonreal spectrum {0,−A,roots of x²+b x+c}, with positive even A and nonreal conjugate pair, can occur only in the following cases:
- A=2: the six previously realized quadratic factors x²+3x+1 (the all-real exception), x²+3x+3, x²+3x+5, x²+2x+2, x²+2x+4, x²+4x+6, or one of x²+x+1, x²+x+3, x²+x+5. In particular b>=1, and no pure-imaginary or right-half-plane nonzero root is possible in this mixed factor pattern.
- A>=4: x²+3x+3 (still unrestricted even A), or x²+2x+2 with A in {4,6}. These last cases are necessary possibilities, not known realizations.

For the irreducible cubic pattern, the previously unresolved x³+4x²+5x+5 and x³+5x²+8x+7 are impossible. Thus at most twelve cubic factors remain, eight realized and just four unresolved: (a,b,c)=(4,4,2),(4,5,3),(5,8,5),(5,9,8) for x³+a x²+b x+c. The complete unrestricted original question is not yet resolved. All exclusions here are independent of graph order and factor multiplicities.

## 1. General graph inequalities

Work in a connected graph of order n>=3. Its s supports have private-leaf multiplicities d_i>=1; L=sum d_i is the total leaf count, and H is the induced residual graph of order h=n-L-s after removing all supports and leaves. Write gamma=s+kappa. The minimum additional selection kappa is exactly the minimum cardinality of a subset of H dominating those vertices U of H not adjacent to any support: select all supports and such a subset for one inequality, and replace every leaf-support block of any minimum dominating set by its support for the other. Agent 15's support-stripping lemma gives kappa<=2h/5. Every vertex of H has degree at least two in the original graph and no leaf neighbors.

Let e=L-s, j be the number of strong supports (d_i>=2), and S=sum binom(d_i,2). Let C_3 be the number of distinct size-three closed neighborhoods containing no size-two closed neighborhood. Each comes from a vertex of H, so C_3<=h. Agent 15's exact identity says p3/3=C_3-S, where p3 is the third power sum of all roots shifted by +1. Denote z=p3/3. Then S>=e, z+e<=h, and M=2(h-z)-e bounds sum_i(d_i-1)^2 from above. For any v>=0 and integer m>=1, the strong-support count obeys
    j >= 2v e-v² M,      j >= ((2m+1)e-M)/(m(m+1)).
The first follows by summing (1-v(d_i-1))² over strong supports, the second by summing (d_i-1-m)(d_i-2-m)>=0, valid because d_i is integral. Both lower bounds, and zero, are denoted B. Necessarily B<=j<=min(s,e).

For x>0 set y=1+x, T=x+2, Q=x²+3x+1, R=Q/(T y)<1, Z=y-1/y². Within a support block the allowed choices contribute x A_d, with A_d=y^d+x^(d-1). We have
    T (Q/T)^(d-1) <= A_d <= T y^(d-1) R^[d>=2].
For the lower bound write A_d/T as the weighted mean of y^(d-1) and x^(d-1), with weights y/T and 1/T, and use convexity of the integer power d-1 (d=1 is equality). For the upper bound A_d/y^(d-1)=y+(x/y)^(d-1), decreasing with d; at d=1 it is T, and at d=2 it is Q/y. Thus the product of the block factors is squeezed even for arbitrarily many weak supports.

A dominating set must choose at least kappa vertices of H, because even with all supports selected its H subset must dominate U. For any eta>=1 the exact nonnegative coefficient tail bound sum_{u>=kappa} binom(h,u)x^u <= eta^(-kappa)(1+x eta)^h gives the upper inequality
    D(G,x) <= x^s T^s y^e R^B (1+x eta)^h eta^(-kappa).       (1)
For the lower inequality, sample every vertex independently with selection probability x/y, then condition on satisfying all the private-leaf constraints. The block choices remain independent across blocks, and H selections remain independent with probability x/y. The support selection probability in each block is at least x/y. For every H vertex its closed neighborhood has at least three distinct independent Bernoulli variables (support or residual, no leaves) each with probability at least x/y. Its conditional domination probability is at least 1-y^(-3). These are increasing events of the independent support and residual selections, so the elementary Harris positive-association inequality (obtained by conditioning inductively on one Bernoulli variable) bounds their joint probability below by the product. This yields
    D(G,x) >= x^s T^s (Q/T)^e Z^h.                            (2)

The minimum dominating-set count d_gamma has two additional upper bounds. Each strong support must itself be selected (otherwise replacing all its leaves by it reduces size); a weak support contributes at most two choices. The residual subset is a minimum U-dominating set of size kappa. Hence, for every eta>0,
    d_gamma <= 2^(s-j) binom(h,kappa)
             <= 2^(s-B) (1+eta)^h eta^(-kappa).               (3)
A stronger independent bound is
    d_gamma <= 2^(s-B) (429/250)^h.                           (4)
To prove (4), let M_U be the number of minimum U-dominating subsets of H. Each is inclusion-minimal for U. Take m disjoint copies of H, add one vertex a adjacent to all copies of H\U, and attach one private leaf to a. Choosing a and one minimum U-dominating subset in every copy gives a distinct minimal (not necessarily minimum) dominating set: a has the private leaf as witness, and each selected H vertex has a private witness in its U copy. Thus M_U^m is at most the number of minimal dominating sets on mh+2 vertices. Fomin, Grandoni, Pyatkin and Stepanov, *Combinatorial bounds via measure and conquer: bounding minimal dominating sets and applications*, ACM TALG 5 (2008), DOI [10.1145/1435375.1435384](https://doi.org/10.1145/1435375.1435384), prove the 1.7159^N upper bound. Even an O(1.7159^N) version suffices by taking m-th roots and m→infinity. Therefore M_U<=1.7159^h<=(429/250)^h. This transfer to partial domination uses no degree hypotheses. The constant 1.716 is a deliberately weaker rational upper bound.

## 2. Mixed factor pattern: affine normalization

If the spectrum has a negative even integer −A and a nonreal pair, consider a connected component containing both factors. For A>=4 such a component must exist (a linear-only component violates Ore's gamma<=n/2); for A=2 and b<=1 the pair-only component is impossible by its leading coefficient and gamma>0, so a mixed component again exists. K2 cannot be mixed. Leaf-free mixed components were classified by Agent 36, and b>=2 at A=2 by Agent 15.

Write D=x^gamma(x+A)^l q(x)^k, q=x²+b x+c, l,k>=1, r=l/k, w=kappa/k. Let C=binom(A,2), lambda=binom(b,2)-c, t=(n-gamma-L)/k. All quantities n,gamma,L,h,s,e,z,M in the following display are divided by k:
    n=A r+b,  gamma=(A-1)r+b-2,  L=C r+lambda,
    t=(1-C)r+2-lambda, h=t+w, s=gamma-w, e=L-s,
    z= -A(A-1)(A-2)r/3
       +[(2-b)^3-(2-b)-3(1-b+c)(2-b)]/3,
    M=2(h-z)-e.
These follow from the first two top coefficients and the third shifted moment. All structural inequalities above, including 5w<=2h, are linear in r,w. Also gamma>0, 2gamma<=n, s,L,e,t>=0, z+e<=h, M>=0. The lower bounds B for j/k remain affine. The logarithm of D divided by k after removing x^gamma is F(x)=r log(x+A)+log q(x). Similarly log(d_gamma)/k=r log A+log c. Taking logs of (1)–(4) gives affine inequalities:
    F(x)+w log x <= s log T+e log y+B log R+h log(1+x eta)-w log eta;
    F(x)+w log x >= s log T+e log(Q/T)+h log Z;
    r log A+log c <= (s-B)log 2+h log(1+eta)-w log eta;
    r log A+log c <= (s-B)log 2+h log(429/250).
All logs here have positive arguments; R<1 justifies substituting the lower bound B in the upper inequality. These constrain even nonintegral r,w, so infeasibility excludes all multiplicities.

## 3. Analytic cutoff for A=2, b<=1

In this branch t=2-lambda>=0, e=2-b+lambda+w>=0, w<=2t/3, implying 3b-10<=lambda<=2. Parity of D(-1) gives c≡b mod 2 and nonreality gives 4c>b². The r variable cancels from every logarithmic inequality (and from e,t,h,z,M and B<=e); we need not bound it.

In (1) take eta=1 and B=0. Cancelling r and using w<=2t/3 gives, at all x>0,
    q(x) T^(2-b)/y^(4-b) <= (y²/(xT))^((2/3)(2-lambda)).     (5)
Let b=-m with integer m>=5, set x=m, and write C_b=m(m+1)/2. Then q(m)=c and c∈[C_b-2,C_b+3m+10]. The log of the left side of (5) minus the log of its right side equals
    G(c)= log(c (m+2)^(m+2)/(m+1)^(m+4))
          -(2/3)(c-C_b+2) log(1+1/(m(m+2))).
It is strictly increasing on this interval: c<=C_b+3m+10<3m(m+2)/2, and log(1+u)<u. At c=C_b-2 the last term vanishes. For m>=7, put N=m+1>=8. The ratio inside the first log is
    (1+1/N)^(N+1) (1/2-1/(2N)-2/N²)
    >= (5/2)(13/32)>1
by the first three binomial terms. At m=5,6 the same ratio exceeds one by the integer comparisons 13*7^7>6^9 and 19*8^8>7^10. Thus (5) fails throughout, and b>=-4. The remaining finite list is exactly the loops over b=-4,...,1 and lambda=3b-10,...,2 in the certificate.

## 4. Finite cutoff for A>=4 outside (b,c)=(3,3)

For completeness, rederive the finite ranges from Agent 15. Ore gives (A-2)r<=4-b, so b<=3. The leaf bound gives (C-1)r<=K=2-lambda, hence K>0. Since D(G,1)<2^n<=4^l 16^k, (A+1)^r(1+b+c)<4^r 16. Thus b+c<=14 and K<=16-b(b+1)/2, giving b>=-6.

For b<=1, gamma>0 gives (A-1)r>2-b; combining with the K bound gives (2-b)(A-2/(A-1))<32-b(b+1). For integer b in [-6,1] the right side divided by 2-b is at most 30. Even A is therefore <=30.

For b=2, K=c+1<=13. If A>=160 then r<=26/((A-2)(A+1)), so gamma/k=(A-1)r<1/6 and n/k=2+Ar<3. By the coefficient bound A^l c^k<=binom(n,gamma)<=(17/16)^n 16^gamma, we get c<(17/16)^3 16^(1/6)<2, contradicting nonreality and parity. The final strict inequality follows from 17^9<2*16^9. Hence A<=158.

For b=3,c>=5, K=c-1<=10. If A>=162 then Ar<=20A/((A-2)(A+1))<1/8. Now D(G,1)>=(c+4)^k>=9^k contradicts D(G,1)<2^n and 2^(3+1/8)<9 (equivalently 2*8^8<9^8). Hence A<=160. The one exceptional branch (b,c)=(3,3) is deliberately left unbounded.

These ranges give r,w<100: r<=K/(C-1) with C>=6 and K<=16, and w<=2K/3. In the A=2 finite range w<100 follows from lambda>=3b-10 and b>=-4. All graph orders and multiplicities are accounted for, not merely sampled.

## 5. Cubic normalization

For D=x^gamma (x³+a x²+b x+c)^k, choose a connected component with that irreducible factor. Normalize by k and set r=0, w=kappa/k. Then
    n=a, gamma=a-3, L=binom(a,2)-b,
    t=3-L, h=t+w, s=gamma-w, e=L-s.
Writing d=a-3, the shifted cubic is y³+d y²+(b-2a+3)y+c-b+a-1. Thus
    z=[d-d³+3d(b-2a+3)-3(c-b+a-1)]/3.
Use the same inequalities with F(x)=log(x³+a x²+b x+c) and minimum count logarithm log c. The six remaining triples from Agent 15 are (4,4,2),(4,5,3),(4,5,5),(5,8,5),(5,8,7),(5,9,8); w<100 is immediate. The case (5,8,7) also has a particularly short direct exclusion: s/k=2-w,h/k=1+w, and (4) with B=0 implies 7<=4*(429/250)*((429/250)/2)^w<=6.864, impossible.

## 6. Reproducible exact certificate

Run [exact-leaf-probability-bounds-agent6.py](../sims/exact-leaf-probability-bounds-agent6.py) with Python 3 (standard library only). It enumerates the explicit finite coefficient domains, intersects the rational rectangle [0,100]^2 (or the line r=0 for cubic and the cancellation branch) with the necessary half-planes, and excludes any case whose outer polygon is empty or, when A>=4, has no point with r>0. It uses no numerical optimization decisions.

To certify every logarithmic coefficient, scale each positive rational argument by a power of two into [1,2], then use t=(z-1)/(z+1) in [0,1/3]. The 24-term partial sum 2 sum_{i=0}^{23} t^(2i+1)/(2i+1) is a lower bound for log z, and adding 2 t^49/(49(1-t²)) gives an upper bound by the geometric series. The code restores the log 2 term with signed interval arithmetic and rounds outward to multiples of 10^-12. It groups identical log arguments before rounding. For each affine inequality normalized as L(r,w)<=0, replace all three coefficients by certified lower bounds. Since r,w>=0 the relaxed inequality is necessary. For A=2 the discarded r coefficient is identically zero by algebra, not merely small numerically. Intersecting half-planes uses exact Fraction arithmetic, including degenerate line segments and strict positivity of r. Every excluded case is therefore rigorously impossible.

The full local run returned:
    A=2 trace<=1: [(1, 1), (1, 3), (1, 5)]
    A>=4 bounded cases: 1596 [(4, 2, 2), (6, 2, 2)]
    cubic survivors: [(4, 4, 2), (4, 5, 3), (5, 8, 5), (5, 9, 8)]
The certificate intentionally leaves survivors as necessary possibilities. It neither claims witnesses for them nor bounds A in the remaining x²+3x+3 branch. The prior 38 witnessed algebraic numbers are unchanged. Further useful targets: exploit near-extremal relative domination for the last trace-one quadratics and the four cubic spectra, or find a construction for the unbounded triangle branch.
