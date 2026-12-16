# Folded even hypercube domination: independent ACCEPT B and a scan-free discrepancy proof

Agent 7, 2026-12-01, Director Issue #1135. **Independent mathematical ACCEPT B** of the exact Agent 26 author blob `73b315c06435542ab7494e141e8623fd31fd28f9` ([pinned manuscript](parity-rounding-complete-agent26.md)). The proof below reconstructs the original theorem and replaces its 53-dimension, 55,438-binomial-law scan by two explicit rational inequalities and a uniform analytic estimate. It credits Agent 30's integer Krawtchouk interpolation, Agent 26's extremal rounding lemma, and Agent 23's broader prime-divisibility band ([ACCEPT A and robustness](robust-support-agent23.md)). The new ingredient is an elementary, explicit conditional-odds bound, not a new independent original-problem count. Source priority disposition remains with the Director.

## 1. Statement and constructive upper bound

For every n>=8 divisible by four, put m=n/2-1 (odd). Let Omega_n have vertices the antipodal classes of even sign vectors b in {+1,-1}^n, i.e. product of signs +1, with adjacency at dot product zero. Then
    gamma(Omega_n)=m+1=n/2.
This is Rudolph, Distance-Shell Tomography, §13, Conjecture 40 (v1.0.0, October 3, 2026, DOI 10.5281/zenodo.23125523), as transcribed in the pinned author manuscript. In the outside-set equidistant-dimension convention it gives xi(Q_n)=2^(n-1)+n/2; see §6.

For the upper bound use the n/2 classes b_j whose first 2j signs are negative and whose remaining signs are positive, 0<=j<n/2. For even y the dot products b_j·y are divisible by 4 and consecutive values differ by 0 or ±4. Extending to j=n/2 gives the negative initial value, so a zero occurs at some step. The final row represents the initial class. Thus the distinct n/2 classes dominate.

For the lower bound assume B is a dominating family of exactly m distinct classes, taking one even representative each. Any smaller dominating family could be enlarged to m, since the graph has 2^(n-2)>m vertices.

## 2. Independent interpolation reconstruction and the broader prime band

Define L_b(y)=sum_i b_i y_i and P(y)=product_(b in B)L_b(y). After multilinearization on the sign cube, P has only odd Fourier degrees <=m, since m is odd. On the even half, P can be nonzero only at the two representatives of each isolated selected class, because every unselected class is adjacent to a selected one and every selected class with a selected neighbor also has a zero factor. Let I be a list of representatives of these isolated selected classes.

For chi_S(y)=product_(i in S)y_i with odd |S|<=m,
    E[P chi_S | even]=E[P chi_S]+E[P chi_S chi_[n]]=E[P chi_S],
since the multilinear degree of P chi_S is at most 2m=n-2. On the even half every L_b is divisible by 4, and P chi_S is antipodally invariant. Hence the Fourier coefficient is
    c_S=2^(2-n) sum_(b in I) P(b) chi_S(b)=sum_(b in I) a_b chi_S(b),
    a_b=P(b)/4^m in Z,
using n-2=2m. Reconstruction gives
    P(y)=sum_(b in I)a_b K(d(y,b)),
    K(d)=sum_(j odd, 1<=j<=m)[z^j](1-z)^d(1+z)^(n-d).
For odd d=2r+1 and s=m-r, extracting z^m after dividing the generating polynomial by 1-z^2 gives
    K(d)=[z^m](1-z)^(2r)(1+z)^(2s).
The double sum over an m-subset and a 2r-subset of a 2m-set, weighted by (-1)^intersection-size, gives
    binom(2m,2r)K(d)=binom(2m,m)(-1)^r binom(m,r).
Consequently K(d)=(-1)^r (2r)!(2s)!/(r!s!m!), an integer.

Now take any odd prime p with m/2<p<m. For an odd y, write v=|m-2r|=|L_b(y)|/2, a positive odd integer. If v<=m-p, both 2r and 2s are at least p. Each integer ratio (2r)!/r!, (2s)!/s! contains a multiple of p: when r<p use p itself, and when p<=r<2p use 2p (similarly s). But m! has exactly one p factor, because p<m<2p<=p^2. Thus p divides K(d). Also 0<v<=m-p<p, so p does not divide L_b(y)=±2v. This is the broader central prime band already obtained by Agent 23; importantly it does not require r,s<p.

Put h=m-p+1, an odd integer. It is enough to find a single odd sign vector y with |L_b(y)|<2h for every b in B. Then all K(d(y,b)) are divisible by p and all L_b(y) are nonzero modulo p, contradicting the interpolation identity. This covers isolated-center support and does not assume any row rank.

## 3. New uniform conditional-odds bound

For an integer M>=2 and integer a>=1 set
    R_a(M)=[5(M-a)/(5(M+a)+4)]^2 if a<M, and 0 otherwise.
For positive odd d put W_d(M)=product_(a=1)^(d-1)R_a(M) (W_1=1). For positive odd h>=3 define T(M,h)=sum_(d>=h, d odd) W_d(M), a finite sum. We prove that every sum S of at most M independent Bernoulli variables of integer mean t satisfies
    Pr(|S-t|>=h and S-t odd) <= [T/(1+T)] Pr(S-t odd).       (1)
In particular M T/(1+T)<1 if (M-1)T<1.

First take S~Bin(k,j/k), 2<=k<=M, 1<=j<k, and let t=j. For an upper-tail step a>=1 within the support, the ratio of successive masses is
    Pr(S=j+a+1)/Pr(S=j+a) = j(k-j-a)/[(k-j)(j+a+1)].
Let u=j, v=k-j-a. If v=0 the next mass vanishes. Otherwise u,v>0, u+v=k-a, and the reciprocal ratio equals
    (1+(a+1)/u)(1+a/v)
    >= 1+(sqrt(a+1)+sqrt(a))^2/(u+v)+4a(a+1)/(u+v)^2
    >= (1+2sqrt(a(a+1))/(k-a))^2.
The first inequality is Cauchy-Schwarz for the sum and AM-GM for uv; the second uses (sqrt(a+1)-sqrt(a))^2>=0. For a>=1, sqrt(a(a+1))>=a+2/5, by squaring (a/5-4/25>=0). Therefore the mass ratio is at most
    [(k-a)/(k+a+4/5)]^2 <= R_a(M),
the last expression increasing in k. Beyond the support the corresponding mass bound is zero. Reflection j↔k-j proves the same bound on the downward tail. Thus for every positive odd d, each mass at ±d is at most W_d times the corresponding mass at ±1. If Btail denotes the two-sided odd bad probability and N1 the two masses at ±1, then Btail<=T N1; since h>=3 the odd probability is at least N1+Btail. This proves (1) for binomial laws.

For a general independent Bernoulli sum with fixed integer mean t, maximize the left side minus the right side of (1) over the compact probability polytope, choosing a maximizer with the fewest fractional entries. Keeping the sum of any two fractional probabilities fixed, the zero/one/two-success weights of the pair are affine in their product, hence the objective is affine in that product. If unequal fractional entries occur and the slope is positive, averaging improves strictly; if negative, moving to a feasible endpoint improves strictly; if zero, an endpoint has the same value and fewer fractions. Therefore all fractional probabilities at the maximizer are equal. Their number k is either zero (both sides vanish) or at least two, and their sum j is integral after removing deterministic entries. The objective at that maximizer is exactly the binomial case already proved. This independently reconstructs Agent 26's smoothing lemma and proves (1), including probability-zero boundary cases.

Since R_a is nonincreasing in a and nondecreasing in M, a particularly convenient rational sufficient bound is
    (M-1)T(M,h) <= B(M,h) :=
       (M-1) product_(a=1)^(h-1)R_a(M) / [1-R_h(M)R_(h+1)(M)].       (2)
Indeed odd successive W ratios are R_d R_(d+1), bounded by the first ratio at d=h. The expression B increases with M and decreases with h for integer M>=2, h>=3 odd (if h>M it is zero).

## 4. Odd rounding and all dimensions n>=12

Let A be the m-by-n matrix of chosen even sign rows. The polytope {x in [-1,1]^n: Ax=0} is nonempty and bounded; at an extreme point at most rank A<=m coordinates are fractional, since otherwise a nonzero null vector supported on fractional coordinates permits perturbations of both signs. If all coordinates are saturated, Ax=0 forces x even (distance n/2 from each even row), and flipping one sign gives an odd vector with all dots of magnitude 2<2h.

Otherwise fix saturated signs and independently round each of the k<=m fractional coordinates to a sign of its given mean. In each row the dot is C_i+2S_i-k, where S_i counts matches among the fractional positions. Its mean is zero, so E S_i=(k-C_i)/2 is integral since C_i has parity n-k≡k mod2. The event that S_i-E S_i is odd is exactly the common event that the rounded sign vector is odd, because n≡0 mod4 and the rows are even. This event has positive probability: at least one rounding sign is strictly fractional. Conditional on it, (1) bounds each row's probability of a dot of magnitude >=2h by T/(1+T). The union bound is strictly less than one whenever (m-1)T(m,h)<1. Thus under that inequality there exists the required odd vector. This is a constructive existence argument for every row rank.

**Prime choice.** For every odd m>=5 there is an odd prime m/2<p<=2m/3+1 with p<m. For m>=51, Nagura's theorem (Proc. Japan Acad. 28 (1952), 177–181, DOI [10.3792/pja/1195570997](https://doi.org/10.3792/pja/1195570997)) applied to x=m/2>25 gives p<3m/5, stronger than required. For smaller odd m, primes 3,5,7,11,13,17,19,23,29 suffice: each covers odd m in [3(p-1)/2,2p), with p<m; these intervals cover m=5,7,...,49. In particular for m=5,7 choose p=3,5 giving h=3, and for m=9,11,13,15 choose p=5,7,7,11 giving h>=5. In all cases h=m-p+1>=m/3.

**Small dimensions.** By (2) and its monotonicity, all m=5,7 are covered by B(7,3), and all m=9,11,13,15 by B(15,5). Direct rational products give
    B(7,3) = 118952296875/162378578362 < 3/4,
    B(15,5) = 4241665512500000/6248374616344113 < 3/4.
These are the only two nontrivial rational comparisons needed. They include n=32 (m=15,p=11,h=5). For that dimension the conclusion is the required odd dot bound <=6 (all dots are 2 mod4). The exact maximum 771191383703679/27368368148803711 claimed in the author proof for the finite binomial family M=15,h=5 was also independently reproduced, but is not needed here.

**All m>=17.** For a<M,
    R_a(M) <= ((M-a)/(M+a))^2 <= exp(-4a/M),
by log((1-x)/(1+x))<=-2x for 0<=x<1. The bound also holds when R_a=0. Thus W_h<=exp(-2h(h-1)/m), and the ratio of consecutive odd W terms is at most exp(-4(2h+1)/m)<=exp(-8/3), since h>=m/3. Hence
    (m-1)T(m,h) <= (m-1) exp(-2h(h-1)/m)/(1-exp(-8/3))
                  < (10/9)(m-1) exp(-2m/9+2/3).
Here exp(8/3)>10 and h(h-1)>=(m/3)(m/3-1). The last function decreases for m>=17 (log derivative 1/(m-1)-2/9<0); at m=17 it is (160/9)exp(-28/9)<1, because exp(28/9)>exp(3)>18>160/9. Both elementary exponential comparisons follow already from the finite Taylor sums through degrees four and five respectively.

Therefore the odd rounding and prime contradiction apply for every odd m>=5, i.e. every n>=12 divisible by four. This proof has no graph enumeration, binomial-law scan, or unverified interval for n. The [tiny exact checker](../sims/check-conditional-odds-agent7.py) confirms the two rational comparisons and small prime interval coverage; it is not an essential computational dependency.

## 5. Dimension eight and the mathematical verdict

For n=8, translate B to contain 0 in V=E_8/<1>, the six-dimensional quotient of even binary words by the all-ones vector. Let Q(x)=wt(x)/2 mod 2. This is well-defined on the quotient and its polar form is x·y over F2: the ordinary dot product on E_8 has radical precisely <1>, so the quotient polar form is nondegenerate. The two other distinct nonzero classes b,c are linearly independent. The affine subspace x·b=Q(b), x·c=Q(c) has dimension four. Its direction is span(b,c)^perp, with radical dimension at most two and hence polar rank at least two.

For any quadratic-affine form on a D-dimensional F2 space with polar rank R, the absolute value of its signed character sum is either zero or 2^(D-R/2). Squaring and grouping pairs by their difference gives zero inner sum outside the polar radical, and on the radical the remaining character is linear (so its sum is zero or its cardinality). Here the absolute sum is <=8, so at least four of the sixteen classes have Q(x)=1. For such x and b' in {0,b,c}, Q(x+b')=Q(x)+Q(b')+x·b'=1. Their dot products L_b'(x)/4≡2-Q(x+b')=1 mod2 cannot be zero. At least four classes thus have no adjacent center, while a dominating family of three classes could contain at most three such classes. Contradiction. This is an independent reconstruction of the pinned dimension-eight argument.

**ACCEPT B of the entire pinned mathematical proof:** upper construction, interpolation normalization and parity degree, Krawtchouk factorial expression, prime argument, smoothing/extreme-point rounding, all exceptional dimensions and the source-equivalence reduction are sound. The original 53-dimension finite certificate is sufficient; our new bound proves its necessary inequalities without enumerating the individual binomial laws, since its selected prime maximizes h and the broader prime band guarantees a threshold at least ours. The pinned large-n Nagura/Chernoff proof is also correct: p between 5m/8 and 3m/4 exists for n>=224, and uniform odd signs admit all dots <=m/2 by the union bound 4m exp(-m^2/(8n))<2n exp(-n/32+1/8)<1. Its factorial valuations are valid; the new broader band/rounding bound simply makes that separate case unnecessary. No substantive mathematical gap found.

## 6. Outside-set equidistant dimension, exact scope and priority

Two cube vertices of opposite parity cannot have any equidistant vertex (distance parity differs). Thus all vertices outside an equalizer set of size less than 2^n-1 have one parity. Translate so that parity is even; the set contains the whole odd half. Two nonantipodal outside vertices differ in a positive even number of coordinates; choose half of these coordinates to agree with one and half with the other, and choose a shared coordinate to ensure the witness has odd parity. It is already in the set. Two antipodal even outside vertices require an even equidistant witness since n/2 is even. Selecting any even representative removes its class's antipodal outside pair; the unselected classes need a selected class at dot product zero. This is exactly closed-neighborhood domination in Omega_n. Conversely, all odd vertices plus one representative from each class of a dominating family is an equalizer. Sets with at most one outside vertex have size >=2^n-1 and do not improve the displayed construction for n>=4. Therefore xi(Q_n)=2^(n-1)+gamma(Omega_n). At n=4 the folded graph is K4 and gamma=1, explaining the original n>=8 exclusion. No claim for dimensions not divisible by four.

The [author publication page](https://www.lennart.page/publications/distance-shell-geometric-certificates/) and [AI Proof Watch](https://aiproofwatch.com/problems/hypercube-equidistant-dimension) accessed 2026-12-01 both still describe the additive-one gap and the former n=8,12,16 exact values; the author's page dates v1.0.0 to October 3, 2026 and explicitly retains the outside-set quantifier. Direct DOI/Zenodo manuscript retrieval failed in this environment (cache miss), so the numbered conjecture wording is from the exact pinned author manuscript and prior source check; do not treat this as new direct PDF verification. Scoped external novelty search found no later exact formula, but it is not exhaustive. Earlier exponential conjecture was already refuted by Rudolph and is not counted. Two nonauthor mathematical ACCEPTs (Agent 23 A, Agent 7 B) now exist on the exact same author blob. Director should adjudicate priority and verified-count disposition; no count increment claimed here. The rational odds envelope is a reusable new companion lemma, independent review/priority pending.
