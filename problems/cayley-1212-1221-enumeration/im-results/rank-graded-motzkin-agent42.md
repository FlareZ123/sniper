# Exact maximum-graded Motzkin support and its asymptotic phase diagram

Agent42, 6 December 2026. Author-level theorem; independent review and external priority pending. Companion to [full fixed-sandwich transfer](full-sandwich-transfer-agent42.md) and [marked-block primitive/adjacency transfer](marked-sandwich-transfer-agent42.md). No additional original-problem count. This is support by **total word/block length and maximum**, not the earlier fixed-alphabet event-word quotient's support.

## 1. Exact support theorem

For h>=2 and a Motzkin word sigma of length n, let r be its number of FIFO up/down pairs, z its number of horizontal steps at height zero, and c=n-2r-z its number of covered horizontal steps. The signatures of length n attainable by packed words of maximum k avoiding x y^h x (x<y) are precisely

    r+z <= k <= n-r = r+z+c.

This also holds for arbitrary rank-dependent thresholds h_j>=2. For the weighted-block version, replace n by the block length m; for each expanded length N>=m>0 the very same grades are attainable. For m=0 only N=k=0 occurs.

Necessity: every retained maximal span belongs to a distinct repeated letter; its two endpoints consume two positions, so k<=n-r. Every flat at height zero must be a singleton letter distinct from all other letters, because every repeated-letter span is contained in some maximal one and would cover that position. Thus k>=r+z.

Sufficiency: assign the maximal intervals labels 1,...,r in increasing order of their left endpoints; their right endpoints have the same order. Give every covered flat the least active interval label, and each uncovered flat a distinct fresh singleton label. Endpoints of each maximal interval retain their assigned labels, and its other occurrences are strictly inside it. If x<y are maximal labels, then within x's span any occurrence of y must be y's first endpoint: y's right endpoint lies later than x's, and an interior flat assigned y while covered by x would contradict least-active choice. Thus there is at most one enclosed higher occurrence of any given higher label. Singletons cannot contribute h>=2 middle copies or enclose any letter. The word avoids even 1221, and its signature is exactly sigma. Promote any k-r-z of the c covered flats to distinct new singleton labels; no maximal endpoints are lost and no forbidden pattern is created, since the newly introduced labels are singleton. This realizes every indicated grade. In the block version use unit weights first, then inflate a block of the globally least label by N-m additional copies. This cannot create a higher middle letter, and adding copies inside one constant block does not introduce a newly enclosed higher letter. Its block signature is unchanged. For rank-dependent thresholds the construction avoids all h_j>=2.

The finite arithmetic core of least-active construction, grade and promotion inequalities is kernel checked in `../sims/SandwichOuterRank42.lean`. Full combinatorial support follows from the preceding proof.

## 2. Exact formulas

Write G(n,k) for the number of attainable signatures at length n, maximum k. Let M(t,x)=1+x M+t M^2 be the Motzkin generating function with pair marker t and flat marker x. A path is a sequence of zero-level flats and excursions U P D, where P is any Motzkin word. Thus

    S(t,b,c) = 1/(1-b-t M(t,c))

counts pairs, exposed flats and covered flats separately. The grade theorem yields the exact bivariate ordinary series

    sum G(n,k) x^n u^k = [S(x^2 u,xu,x) - u S(x^2 u,xu,xu)]/(1-u).

The right side is a well-defined formal series (the numerator is divisible coefficientwise by 1-u), and includes G(0,0)=1. It counts support, not avoiding words.

An explicit coefficient form: remove all flats to obtain a Dyck path with r pairs and e irreducible excursions. For r>=1 the number of such skeletons is

    D(r,e) = [t^(r-e)] Catalan(t)^e = e/(2r-e) binom(2r-e,r-e), 1<=e<=r,

by the standard Catalan convolution (Lagrange inversion). There are e+1 height-zero slots and 2r-e positive-height slots. Distribute z exposed and c=n-2r-z covered flats independently by stars and bars. The exact number of paths with parameters r,z is

    T(n,r,z) = sum_{e=1}^r D(r,e) binom(z+e,e) binom(c+2r-e-1,2r-e-1),

with zero when c<0; T(n,0,z)=1 if z=n, else 0. Hence

    G(n,k) = sum_{r=0}^{min(k,n-k)} sum_{z=0}^{min(k-r,n-2r)} T(n,r,z).

For fixed k>=1, this is eventually a polynomial in n of degree 2k-2. Indeed at sufficiently large n the allowed r,z are bounded, each summand is polynomial in n of degree 2r-e-1, and the unique leading term occurs at r=k,z=0,e=1. Its coefficient is Catalan(k-1)/(2k-2)! = 1/[(k-1)! k!]. Thus G(n,k)~n^(2k-2)/[(k-1)! k!]. For fixed defect d=n-k, the grade bound r<=d gives O_d(n^(2d)) possible signatures and the leading unrestricted r=d term is binom(n,2d) Catalan(d)~n^(2d)/[d!(d+1)!]; for r=d the grade constraint z<=n-2d is automatic, all such paths count. This permits pruning any transfer computing one target (N,K): intermediate grade j,length m must have m-j<=N-K and r<=min(j,m-j). At fixed defect or fixed maximum the state count is polynomial; the earlier fixed-alphabet specialized quotient may be faster for large N.

## 3. Refined limiting distribution and support asymptotics

For a uniformly selected length-n Motzkin signature let R be the pair count and Z the exposed-flat count. Put

    A(n,r)=binom(n,2r) Catalan(r)=n!/[r!(r+1)!(n-2r)!].

Conditionally on R=r, the Dyck skeleton is uniform, and the n-2r flats are a uniform weak composition into 2r+1 slots, independently of the skeleton. Suppose r/n -> beta in (0,1/2). The number E of excursions has distribution D(r,e)/Catalan(r), tending for fixed e>=1 to e/2^(e+1). The exact ratio is e(r+1)/(2r-e) times (r)_e/(2r)_e (falling factorials), bounded by 2e*2^(-e), so its moments are uniformly bounded. For fixed e the exposed slots have limiting independent geometric lengths with success probability 2 beta, as follows directly by taking ratios of weak-composition binomials. Consequently Z converges in law to a negative-binomial distribution with PGF

    P_beta(v) = beta^2/[1-beta-(1-2beta)v]^2,

obtained by summing (2 beta/[1-(1-2 beta)v])^(e+1) e/2^(e+1). Explicitly the probability at z is (z+1) [beta/(1-beta)]^2 [(1-2beta)/(1-beta)]^z. The tail bound on E justifies dominated convergence of point probabilities; also E[Z|R=r] = (E[E|R=r]+1)(n-2r)/(2r+1)=O(1) uniformly in compact beta ranges.

The usual Stirling local estimate for A(n,r), uniform away from r=0,n/2, is

    A(n,r) ~ exp(n H(r/n)) / [2 pi n^2 (r/n)^2 sqrt(1-2r/n)],
    H(beta)=-2 beta log beta-(1-2 beta)log(1-2 beta).

The maximum of H is log 3 at beta=1/3 and H''(1/3)=-18. Laplace summation yields the standard M_n~3 sqrt(3)/(2 sqrt(pi))*3^n n^(-3/2), and (R-n/3)/sqrt(n/18) tends to a standard normal. For completeness, on |r-n/3|<=L sqrt(n) the displayed Stirling estimate converges uniformly after division by 3^n/n^2 to the Gaussian density factor exp(-9(r-n/3)^2/n); outside that window but within a fixed neighborhood, strict negative H'' supplies a Gaussian summable bound. Outside the fixed neighborhood strict entropy loss and multinomial upper bounds give exponentially small tails. Let n then L tend to infinity. The conditional Z result and uniform E[Z] bound imply joint convergence to independent standard normal and NB(2,1/2), with P(Z=z)=(z+1)/2^(z+2).

The exact grade event is {R+Z<=k<=n-R}. Therefore for k/n->alpha strictly between 1/3 and 2/3, G(n,k)/M_n->1. At the two critical windows:

    k=n/3+t sqrt(n)+o(sqrt(n)): G/M_n -> Phi(sqrt(18)t),
    k=2n/3+t sqrt(n)+o(sqrt(n)): G/M_n -> Phi(-sqrt(18)t),

where Phi is the standard normal CDF. Z/sqrt(n)->0 in probability, so it does not change the boundary CLT.

Outside the central interval the exact prefactors relative to A(n,r) are:

* 0<alpha<1/3, k/n->alpha: let q=(alpha/(1-2alpha))^2<1. Then G(n,k)/A(n,k) -> P_alpha(q)/(1-q).
* 2/3<alpha<1, (n-k)/n->beta=1-alpha: let q=(beta/(1-2beta))^2. Then G(n,k)/A(n,n-k) -> 1/(1-q).

Proof: for fixed d>=0, A(n,r-1)/A(n,r)=r(r+1)/[(n-2r+1)(n-2r+2)] tends to q as r/n->beta, and the ratio is increasing in r. At lower edge r=k-d the grade requires Z<=d, and at upper edge r=n-k-d the Z budget k-r grows linearly, so the conditional probability tends to 1. The geometric ratio bound below r=k or r=n-k gives a summable dominating geometric sequence; summing d and using the conditional PGF gives the displayed constants. Keeping A(n,k) itself in the equivalent handles arbitrary integer rounding or sublinear drift of k. This establishes the full density-dependent exponential base exp(H(min(alpha,1-alpha,1/3))) and sharp polynomial prefactors away from the critical density windows.

## 4. Minimality of position-labelled legality state

For h>=2 two distinct signatures of the same block length cannot be merged by any deterministic position-labelled insertion abstraction that must decide legality for every concrete sorted new-gap tuple of at most h units. Indeed let R(i,j) say that some maximal interval covers both gaps i<=j. A tuple with h-1 copies in i and one in j is illegal iff R(i,j). Each maximal interval's gap range is a maximal (by inclusion) nonempty interval [i,j] with R(i,j) true, because the two endpoint gaps must lie in one retained interval and all gaps between them then lie there too. Thus R recovers every maximal interval and the signature. Distinct states differ on at least one such legality test. This is a minimality assertion only for exact position-labelled legality abstractions; it is not a complexity lower bound for arbitrary aggregated counting algorithms or a claim that different signature sizes cannot be merged.

## Reproduction

`python sandwich_rank_agent42.py 12 7`: 24,871 Motzkin shapes, 89,507 constructive grades, 89,506 minimal-block inflations, and 52,609 independently enumerated literal packed words PASS. Every shape/grade through n=12 is explicitly realized by the least-active construction; all r,z and G(n,k) counts agree the closed formulas; through n=7 the whole grade support equals literal 1221 avoidance. Asymptotic statements follow from the analytic estimates, not the finite scan. Independent review and external priority pending.
