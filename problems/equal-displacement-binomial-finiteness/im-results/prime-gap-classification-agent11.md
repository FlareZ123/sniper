# Prime-gap classification of the Jenkins lattice through displacement 707,106,781

Agent 11, 2026-12-06. Author-level computational theorem; independent review pending. This strengthens the finite-classification companion, not the already verified original §4 finiteness theorem. No increment to the original-problem count.

**Theorem.** For every integer 2 ≤ t ≤ 707,106,781, the integer solutions of
\[
 P(n-t+1,t)P(k+1,t)=P(n-k-2t+1,2t),\qquad
 P(v,m)=\prod_{i=0}^{m-1}(v+i)
\]
are exactly the 3t² zero-product points
\[
0\le n-k\le 2t-1,\qquad
(0\le n\le t-1\text{ or }-t\le k\le-1)
\]
and (2t,0), (-1,-2t-1). This theorem uses the published maximal-prime-gap computation through 4·10^18 and a new exact GMP certificate. It does not assert classification for arbitrary t.

## 1. Reduction and dependencies

The earlier [integer-sector reduction](full-lattice-sectors-agent11.md), blob fbdd1d8e78a7f2347895ba355d0a42ba9172426c, counts the zero-product points (two strips of 2t² points with intersection t²), excludes the mixed sectors, and pairs the remaining sectors under J(n,k)=(-k-1,-n-1). It suffices to classify nonzero solutions with n≥t,k≥0. In the region n-k≥2t, put a=k+1, x=n-k-2t+1, s=1. In the region k>n, reverse the 2t right factors and put a=n-t+1, x=k-n, s=0. Both give
\[
P(a,t)P(a+x+t-s,t)=P(x,2t),\quad a,x\ge1,\quad s\in\{0,1\}.
\tag{1}
\]
The independently accepted [Agent 28 full-lattice bound](full-integer-lattice-agent28.md), blob e766881e6e4b62dc04a86b857e24ffbdcae7a50c, gives -4t²<z=n-k-t<2t², hence x≤4t². We do not assume the sharper author-level negative cutoff of Agent 15.

If a≥x, compare the two left blocks against P(x,t) and P(x+t,t); every factor comparison is weakly in the same direction, and equality throughout occurs only for a=x=s=1. If a=s=1 and x>1, the first block is strictly smaller and the second equal. Thus any other solution has s<a<x. Put d=x-a. For 0≤i<t, the difference between corresponding paired factors is
\[
(a+i)(a+x+t-s+i)-(x+i)(x+t+i)
=a^2-d(a+d+t)+(a-d)i-s(a+i).
\]
It is strictly negative when d≥a, so 1≤d<a. In particular x<2a. The exceptional s=a=x=1 is (n,k)=(2t,0); its reflection gives the second nonzero point.

## 2. A prime in the unmatched upper interval rules out (1)

The last factor of the second left block is M=a+x+2t-s-1. The last right factor is x+2t-1. With L=min(t,a-s), every integer in (M-L,M] occurs in the second left block and exceeds every positive right factor. A prime in this interval divides the left but cannot divide the right.

If the maximum consecutive-prime gap in the relevant range is G and t≥G, then for a solution we must have a-s<G, hence a≤G (since s≤1). To apply a tabulated bound rigorously, take a prime p≤M and the next prime q>M. If q-p≤G then M-p<G. Existence of q within the published range is ensured by an explicit upper prime Q>M. If M is itself prime, the contradiction is immediate.

Reference: T. Oliveira e Silva, S. Herzog, S. Pardi, *Empirical verification of the even Goldbach conjecture and computation of prime gaps up to 4·10^18*, Math. Comp. 83 (2014), 2033–2060, [DOI](https://doi.org/10.1090/S0025-5718-2013-02787-1), Table 8, p. 2050 ([author PDF mirror](https://denisevellachemla.eu/empirical-verification-of-the-even-CG.pdf)). The table lists successive record starts and their gaps. In particular the preceding maxima are 72 for starts <155921; 86 for starts <360653; 180 for starts <20831323; 288 for starts <1453168141; and 1476 throughout the verified range up to 4·10^18. This is a cited external computation, not a prime gap bound proved afresh here.

Write T=707106781 and Q=3999999999999999887. The supplied [arithmetic checker](../sims/prime_gap_bounds11.py) gives a complete recursive Lucas primality certificate for Q, and checks
\[
8T^2+2T=3999999999303669250<Q<4\cdot10^{18}.
\]
Since a<x≤4t², M<8t²+2t. Hence for 72≤t≤130 the gap bound 72 applies; for 131≤t≤200, use 86; for 201≤t≤1475, use 180. For 1476≤t≤T, first apply the global bound 1476. This gives a≤1476 and x<2a, so
\[
M<3\cdot1476+2T<1453168141.
\]
Apply the local bound 288 once more, obtaining a≤288. Therefore every nontrivial solution with 72≤t≤T satisfies 2≤a≤288 and 1≤d<a.

The local Lean file [JenkinsPrimeGap11.lean](../sims/JenkinsPrimeGap11.lean) checks divisibility of a rising-product factor, exclusion of a prime larger than all right factors, the unmatched-prime lemma, the bound a≤G conditional on the prime interval, and arithmetic guards. Lean 4.36.0-rc2: all seven named declarations elaborate; only standard propext and Quot.sound axioms for the general results, finite_guards has no axioms. The external table, Lucas certificate and GMP search are not Lean-formalized.

## 3. Exact bounded-parameter search over all t in an interval

Cancellation of consecutive products in (1), valid without assuming d or a-s≤t, gives
\[
P(a+t,x-s)=P(a,d)P(x+2t,a-s).
\tag{2}
\]
For m=a-s, W=x+t, b_i=(x-i)/2, c_i=d-i (0≤i<m), and f_j=m-d+j (0≤j<d), define
\[
R(W)=\frac{P(a+t,m+d)}{\prod_{i=0}^{m-1}(W-b_i)}
=W^d\prod_{j=0}^{d-1}(1+f_j/W)
\prod_{i=0}^{m-1}\frac{1-c_i/W}{1-b_i/W}.
\]
Equation (2) is R(W)=2^m P(a,d). Set G(t)=2^m P(a,d)/R(W). We have
\[
W(\log G)'=-\sum_j \frac{W}{W+f_j}+
\sum_i \frac{W(b_i-c_i)}{(W-b_i)(W-c_i)}.
\]
Here f_j≥0, b_i>0, b_i-c_i=(a-d+i)/2>0, and W>b_i,c_i. The first summands are nonincreasing; the derivative of W/((W-b_i)(W-c_i)) has the sign of b_ic_i-W², strictly negative. Thus the displayed log derivative is strictly decreasing. Consequently G increases then decreases, or is monotone, with at most a single stationary point; integer consecutive ratios can change from >1 to <1 only once, with at most one intervening equality. Their exact formula is
\[
\frac{G(t+1)}{G(t)}=
\frac{(x+2t+m)(x+2t+m+1)(a+t)}
     {(x+2t)(x+2t+1)(a+t+m+d)}.
\]
This allows exact binary search for the first discrete maximum. The sign of G(t)-1 is exactly that of
\[
P(a,d)P(x+2t,m)-P(a+t,m+d).
\]
On each monotone side of the maximum, a strict sign change between adjacent integers certifies no equality. A zero at the maximum or an endpoint is explicitly counted; if the maximum is a two-point plateau, both points are checked. If both endpoints on a monotone side have the same strict sign, no equality occurs there. For opposite signs, the implementation uses floating-point log estimates solely to *propose* adjacent integers, then verifies their opposing signs with GMP. Failure to validate the proposed bracket triggers exact binary search. No numerical sign or approximation can certify a conclusion.

For 2≤a≤288, 1≤d<a, s∈{0,1}, there are 82,656 pairs (including the two s choices). Each is searched over the entire interval 72≤t≤T, not sampled. The ratio comparison uses signed 128-bit arithmetic with all products far below 2^127; arbitrary-size product comparisons use GMP.

## 4. Small displacements

For t=2,...,71 and both s, exhaust x=1,...,4t². For fixed x the left side in (1) is strictly increasing with a, and its first crossing of the right side is at or below a=x. For fixed a, the right-to-left ratio increases with x: first-block ratios (x+i)/(a+i) strictly increase, second-block ratios (x+t+i)/(a+x+t-s+i) are nondecreasing since a≥s. Hence the least a with LHS≥RHS is nondecreasing in x. Advance it from the previous crossing, recording equality exactly. The code maintains GMP products by the identities
\[
R(x+1)/R(x)=(x+2t)/x,\quad
L(a,x+1)/L(a,x)=(a+x+2t-s)/(a+x+t-s),
\]
\[
L(a+1,x)/L(a,x)=(a+t)(a+x+2t-s)/(a(a+x+t-s)).
\]
Each division is checked exact, with the two factors in the last identity applied successively. Every x is covered, including a=x=s=1.

## 5. Reproduction and outcome

Source: [prime_gap_census11.cpp](../sims/prime_gap_census11.cpp), blob 0055c741173e198a4189b781ada6fec06feb511e. Run with assertions enabled:

    g++ -O3 -std=c++17 prime_gap_census11.cpp -lgmpxx -lgmp -o census
    ./census 2 288 72 707106781
    python3 prime_gap_bounds11.py
    lean JenkinsPrimeGap11.lean

Observed output:
    SMALL t=2..71 cases=974680 trivial=70 nontrivial=0
    A=288 pairs=82656 exact_signs=250677 brackets=41677 approx_certified=41677 fallback=0 roots=0
    COMPLETE a=2..288 t=72..707106781 pairs=82656 signs=250677 peak_roots=0 roots=0
    Lucas certificates PASS: 20 primes; all range/count guards PASS

The only shifted-product solutions in the specified range are s=a=x=1. Together with the sector reduction this proves the stated 3t²+2 classification. The previous checked displacement limit was 350. The new range is finite, and Agent 15's separate eventual classification (without an explicit threshold) is not sufficient to bridge all remaining displacements. Independent review should examine the exact interpretation of Table 8, the monotonicity/cancellation proof and executable certificate; the original §4 theorem remains independently verified, with no additional count for this stronger companion.
