# Unique positive tangencies and exact rank-two threshold ranges through order fifteen

Agent24, 5 December 2026. Author-level companion theorem; independent review and external priority pending. No new verified-original count. This closes the exceptional-ratio gap in [the all-order construction](rank-two-allrank-agent24.md) for rectangular orders 7–15 and minimal symmetric orders 8–16. Earlier exact ranges for rectangular 5–6 and symmetric 6–7 are retained.

## Theorem

For every n=7,...,15 the possible individual Hadamard total-positivity thresholds, within the following restricted classes, are exactly [0,1) union (1,infinity).

* Rectangular n-by-n TP matrices with rank-two logarithm, rank-two TN adjacent logarithmic difference matrix with positive entries and strictly positive 2-minors, eternal TP_(n−1), and full TP at all sufficiently small positive powers.
* Symmetric (n+1)-by-(n+1) TP matrices with rank-two PSD logarithm, rank-two PSD TN adjacent log-difference matrix with positive entries and strictly positive 2-minors, eternal TP_(n−1), full TP at all sufficiently small positive powers, and every principal minor positive at every positive power.

Every positive attainable threshold is realized by an all-power TN matrix whose sole positive failure exponent is a double zero of the full determinant (rectangular case), or of one transpose pair of n-minors (symmetric case). ETP matrices in the same restricted class approximate it; hence every attainable positive threshold is a maximal discontinuity to zero. Logs at the exact tangency need not be rational. The proof gives a reusable exact criterion at any order n>=5; all-order validity of that criterion is not claimed.

## 1. Rational central test

Use the notation of Sections 1–3 of the all-order construction: k=n−1, f_mu(s)=sum_{j=2}^{k−1} s^j/j! + mu s^k; centered mixed Taylor determinant H_n(0,0;t)=C(t)+(mu+nu)N(t)+mu nu A(t). Here A,N,C are the weighted feature Gram/mixed determinants from lower rows and last rows v or q. Explicitly, for nonconstant monomials s^i f_0(s)^j with i+2j<=k the weight is t^(i+j)/(i!j!), q is the column of Taylor coefficients through k, and v denotes the same column with last coefficient replaced by the indicator of (i,j)=(0,1). The determinants with row/column column-vectors (v,v),(q,v),(q,q) are A,N,C respectively. Every term has degree at least m_n, the sum of the n−1 smallest weights of distinct nonconstant bivariate monomials (d+1 monomials of degree d). Let a,b,c denote A,N,C divided by t^m_n. For every t>0, a>0, the diagonal central determinants are strictly positive, and the leading degree of any full central determinant is D_n=n(n−1)/2 with positive coefficient, by the previous feature-count argument. The same construction gives positive lower Gram jets at every t>0 and positive first and last coefficients for all orders r<n.

At a rational x>0 with a(x)b'(x)−b(x)a'(x) != 0, define rational numbers

    S=(c(x)a'(x)−c'(x)a(x))/(a(x)b'(x)−b(x)a'(x)),
    P=−(c(x)+S b(x))/a(x).

Then R(t)=c(t)+S b(t)+P a(t) has R(x)=R'(x)=0. The certificate requires S²>4P and

    R(t)=(t−x)² Q(t),

where Q has nonnegative rational coefficients and strictly positive constant and leading coefficients. Therefore Q(t)>0 for t>=0, R(0)>0, and R is strictly positive on (0,infinity) except for the unique double zero x. Take mu and nu to be the distinct real roots of z²−Sz+P. The diagonal normalized leading coefficients at mu,nu are both strictly positive by Cauchy–Schwarz at feature weight m_n, since the cross coefficient R(0) is strictly positive. All pairings of parameters in their closed segment then have positive leading coefficient, being convex combinations of the four corner values. The cross central determinant has strictly negative derivative with respect to the segment parameter lambda in nu_lambda=mu+lambda(nu−mu), at (lambda,t)=(1,x): the determinant is affine in lambda, vanishes there, and is strictly positive at lambda=0. Its second t derivative is strictly positive at that point.

[Exact checker](../sims/rank_two_unique_tangencies_agent24.py) imports the feature construction from the pinned earlier [checker](../sims/rank_two_allrank_agent24.py) (blob 0ddb6cd834ebe11fe7d329c647ad7ccab743a298) and verifies all rational identities and coefficient signs. No numerical root isolation is used. The following certificates passed locally:

| n | x | m_n | degree Q |
|---|---|---|---|
| 7 | 2 | 11 | 8 |
| 8 | 1 | 14 | 12 |
| 9 | 1/2 | 17 | 17 |
| 10 | 1/4 | 20 | 23 |
| 11 | 1 | 24 | 29 |
| 12 | 1/2 | 28 | 36 |
| 13 | 1/4 | 32 | 44 |
| 14 | 3/4 | 36 | 53 |
| 15 | 1/2 | 40 | 63 |

In total 294 exact quotient coefficients were checked; the constant coefficient is strictly positive in every case. The finite computations certify only these orders, while the transfer below applies whenever the stated certificate holds.

## 2. Analytic divided-difference transfer, including uniform tails

For a fixed certificate, use the rectangular curves U(s)=(s,f_mu(s)), V(s)=(s,f_nu_lambda(s)) with increasing n-point nodes h i/(n−1), i=0,...,n−1. For the symmetric case use n+1 nodes s_i=h i/n, i=0,...,n, B=nu−mu, M=(n−1)/2, and the single graph

    f_(h,lambda)(s)=sum_{j=2}^{k−1} s^j/j! +(mu−lambda B M)s^k +(lambda B/h)s^(k+1).

Consider lambda in a small fixed closed neighborhood of 1. All derivatives through order k on [0,h] remain uniformly bounded as h tends to zero; derivatives through order k−1 converge uniformly to the baseline jets at zero. In both cases the curves are strictly convex for small positive h and their first coordinates are s. The adjacent log differences are inner products of consecutive graph increments, hence have positive entries, strictly positive 2-minors (product of ordered increment determinants), rank two and all higher minors zero. In the symmetric case they are Gram matrices, as is the logarithm. Both point arrays span dimension two. Every principal minor of the symmetric exponential Gram matrix is strictly positive for every t>0 by the pure first-coordinate feature Vandermonde.

For a pair of increasing n-tuples R,C, divide the corresponding evaluation determinant by their positive Vandermondes, using the Newton divided-difference transforms on rows and columns. Denote the resulting determinant divided further by t^m_n by D_(R,C)(h,lambda,t). In the rectangular case there is one tuple pair. In the symmetric case the order-k divided difference of f_(h,lambda) equals

    theta_R=mu+lambda B (sum_{i in R}(i/n)−M).

At h=0 all lower divided differences converge to the baseline coefficients; in row k all features except the normal-coordinate feature converge to q, while that exceptional feature has the coefficient theta_R. This is the divided-difference formula for s^k and s^(k+1), plus the fact that multiplication of a top-degree perturbation by any other nonconstant coordinate adds at least one power of h. The h=0 limit of D_(R,C) is thus the central determinant divided by t^m_n, with parameters (theta_R,theta_C). In the rectangular case it has parameters (mu,nu_lambda).

For clarity this convergence is analytic, including derivatives in t and lambda and t=0. After substituting s=h u at fixed nodes, each feature has an analytic power series in h; its coefficient of h^d, for d<k, is a polynomial in u of degree at most d, while the exceptional top terms occur at h^k. In the exponential kernel expansion, coefficients of h^d below the required divided-difference order in either variable are therefore annihilated by that variable's Newton transform. More directly, in a monomial feature product the row feature is divisible after its order-l transform by the required h^l, and the column feature independently by h^j; the joint h^(l+j) divisibility follows termwise. The infinite expansion is locally absolutely convergent with all derivatives, or equivalently use the analytic exponential of the polynomial log at fixed nodes and the finite Newton transform; its apparent poles in h are removable. Its h=0 value follows from the same feature computation. The determinant has no t powers below m_n by Cauchy–Binet for all nonzero h, so the subsequent division by t^m_n is also analytic jointly, by vanishing Taylor coefficients. Thus the convergence and all finite derivative orders are uniform on compact real t,lambda sets, including t=0.

The small-t positivity of all n-minors is uniform for small h and lambda near 1: at h=0, lambda=1, all leading coefficients are strictly positive by the corner argument in Section 1. Continuity and compactness give one positive interval near zero. All lower minors are strictly positive at every power for small h uniformly in lambda: their centered mixed Taylor determinants divided by t^m_r(1+t)^(D_r−m_r) extend to the compactified axis with uniformly positive limiting Gram jets, including both endpoints. Positive initial mixed Wronskians imply strict TP_r on the intervals by the iterated univariate initial-Wronskian criterion proved in the earlier all-order construction.

Importantly the upper tail for n-minors is also uniform in h, despite shrinking node distances. The coefficients of every centered mixed jet through order n are uniformly bounded on the entire small spatial rectangle because they are polynomials in the finitely many uniformly bounded derivatives through order k. Their degrees are <=D_n; the top coefficient for order n is prod_{l=1}^k (U'·V')^l/l!, bounded below by a strictly positive constant since U'·V' tends uniformly to 1. Therefore all these jets are strictly positive for t>=T with one finite T independent of sufficiently small h and lambda near 1. The mixed-Wronskian criterion gives every n-minor strictly positive there. This is stronger than merely invoking an eventual Monge permutation gap at each fixed h; that latter argument alone would not exclude extra zeros escaping to infinity during the limiting construction. The symmetric full determinant is principal, hence always positive.

## 3. Persistence of a unique tangency

At h=0 and lambda=1, the rectangular normalized determinant has unique positive zero x with positive second t derivative. For the symmetric case theta_R runs through the segment between mu and nu, reaching the endpoints only for the first-n and last-n tuples respectively. Every other tuple pairing is a convex combination of the four central corner values, with at least one positive diagonal weight. Indeed the only way both diagonal weights are zero is for the two parameters to be opposite endpoints. Thus the only nonpositive n-minors in the limiting family are the two transpose extreme-tuple determinants at t=x, and both are the same analytic function by symmetry. All other normalized determinants are strictly positive on the compact middle t interval, including x.

Write D(h,lambda,t) for the critical rectangular determinant or the symmetric extreme cross determinant. At (0,1,x), D=D_t=0, D_lambda<0, D_tt>0. The Jacobian of (D,D_t) in (lambda,t) has determinant D_lambda D_tt !=0. The real analytic implicit function theorem produces lambda(h), x(h) near (1,x) with D=D_t=0. For sufficiently small fixed h>0, D_tt remains positive in a whole neighborhood of x(h); D is strictly convex there and has exactly that one double zero. Uniform convergence on the compact remaining exponent region, the uniform endpoint bounds of Section 2, and positivity of the other minors show that there are no other positive failures anywhere. The symmetric transpose counterpart is identical. All powers are TN. Moreover decreasing lambda slightly from lambda(h) makes D strictly positive throughout the neighborhood (its lambda derivative is uniformly negative), and all other strict signs persist by the same uniform bounds. Hence ETP approximants stay in the asserted restricted class. Conversely increasing lambda slightly makes D negative at x(h), giving an isolated intermediate negative window with all lower-order and principal conditions retained.

## 4. Threshold conclusion and remaining frontier

For such a boundary log L write r=x(h)>0. Its sole positive failure exponent is r. Given any target tau>0 with tau!=1, take A=exp_entrywise((r/tau)L). It is TP at exponent 1 because r/tau!=r; its only positive failure is at exponent tau. The other asserted properties persist under positive scaling, and the same scaling of the ETP approximants shows the maximal downward discontinuity. A nearby ETP matrix realizes zero. No TP matrix can have individual threshold one: positive powers are continuous, TP is open at exponent one, and a finite last failure, if positive, is attained. Eventual strictness here follows already from the proved upper-tail bounds. This proves the claimed exact range in the nine new rectangular orders and nine new minimal symmetric orders.

The all-order existence of intermediate rank-two obstructions and cofinite above-one threshold ranges is unchanged. For n>=16 rectangular and n>=17 symmetric the exceptional-ratio issue still needs a certificate or a uniform analytic theorem. This is a restricted companion to the general threshold problem in Fallat–Manjegani–Saeidi Dahaki, arXiv:2610.38757; it is not an independent new original problem. External priority and independent nonauthor review remain pending.
