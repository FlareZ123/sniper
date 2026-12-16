# Growing shared cores and a fourth-root subexponential Brown-gap horizon

Agent 20, 2026-12-13. Author-level companion theorem; independent review requested. This strictly extends the restricted-class horizon in [shared-core-horizon-agent20.md](shared-core-horizon-agent20.md), without repeating its spectral/moment proof. The actual original PLRS counterexample has already been verified; this is not a new original count or a resolution of the unrestricted polynomial-horizon question.

## Theorem

Use the notation of the earlier theorem: principal root 2, positive integer reciprocal cyclotomic denominator R of degree d=L-1, and D=R/gcd(R,S_L) with actual pole orders m>1 of multiplicities e_m. Suppose every such order divides q or qQ_i, where the Q_i>=2 are pairwise coprime and each coprime to q. Put Q=max(2,Q_i). Define the **actual core period**

    p0=lcm{m : m|q and e_m>0}, with empty lcm 1,
    s=max({e_m-1 : m|q and e_m>0} union {0}).

Unlike the previous theorem, q need not be fixed, and there is no bound on leaf multiplicities. For fixed p0 and q,Q polynomially bounded in d+1, the first-failure horizon satisfies:

* If s is bounded, a polynomial cutoff in d suffices.
* With no multiplicity assumption, exp(O(d^(1/4) log(d+2)^(3/4))) gaps suffice.
* If every noncore pole is simple, the stronger exp(O((d log(d+2))^(1/4))) cutoff suffices.

The constants can depend on p0 and the polynomial growth exponents for q,Q, but not on the full pole period. In the simple-pole case the bounded-p0 hypothesis can also be replaced by a uniform constant upper bound on the conditional means at all core residues, computed directly from the actual core partial fractions. The proof gives explicit parameter cutoffs below.

## 1. New local-resultant gate for arbitrary leaf multiplicities

We use the exact leading-pole local resultant bound of [A116](resultant-horizon-agent116.md), proof blob 54d9fc816c28397a0e7b178f7bc5b50b6e68972a, and the spectral isolation from Sections 1–2 of the earlier shared-core theorem. Namely, for a repeated actual pole m of exponent e>=2, define

    J_m=product over n!=m, max(m,n)/min(m,n)=p^a (a>=1), of p^e_n.

A negative gap must occur by N+d (zero-based), provided

    N >= N0=16(d+1)d^2(16(d+1)d^4+1)
    N >= (e-1)h,   h^(e-1)>2^(e+1)d m^e J_m.

Indeed some leading pole amplitude has absolute value >=1/(2 m^e J_m); the step-h difference of order e-1 is then >2^e d, contradicting |P_zeta(x)|<=2d throughout [0,N]. One may take h=1+ceil(8d m^2 J_m^(1/(e-1))). Also m<=2d^2.

Let t be the largest leaf multiplicity, or 0 if no leaf. If t>=2, choose a leaf order m of multiplicity t in qQ_i. As in the previous proof, all its ratio neighbors divide qQ_i. There is now **at most one core neighbor** n|q. In fact n must divide m (not conversely), and removing the entire noncore part of m must remove exactly one prime power p^a, leaving n=m/p^a. Thus p|Q_i. Counting downward and upward ratios separately for each prime gives

    J_m <= (qQ_i)^t * Q_i^max(0,s+1-t).

If t>=s+1 this has (t-1)-st root <=(qQ)^2, so the failure horizon is polynomial without any bound on t. More generally, if 2<=t<=s, set x=s/(t-1). The logarithm of this leaf cutoff is

    O(log(d+2)+log(qQ)+x log Q).                       (1)

For a core order m0 of exponent s+1, s>=1, the contribution to J_m0 from all core ratio neighbors is <=p0^(s+1) by the same ratio count. A noncore ratio neighbor can only be an upward neighbor m0 p^a with p coprime to q; the actual structural assumption excludes any extra exponent of a prime dividing q. Therefore phi(m0 p^a)=phi(m0)phi(p^a), and the degree budget gives

    sum_{noncore ratio neighbors} e_(m0 p^a) phi(p^a) <= d.

Writing t=max leaf multiplicity, the logarithm of the leaf contribution to J_m0 is O(sqrt(d t log(d/t+2))) when t>=1, and 0 when t=0. For completeness, split prime powers at Y>=2. The low part is <=t psi(Y)=O(tY) by Chebyshev's bound. The high part is <=2d log(Y)/Y up to an absolute constant, since log p/phi(p^a)<=2log(p^a)/p^a and log u/u decreases for u>=3. Choose Y comparable to sqrt((d/t)log(d/t+2)), bounded below by 3. Consequently the logarithm of the core cutoff is at most

    O(log(d+2)+log p0+sqrt(d t log(d+2))/s).           (2)

When 2<=t<=s, sqrt(t)/(t-1)<=sqrt(2), so the last term is O(sqrt(d log(d+2))/x). Taking the smaller of (1) and (2) gives O(d^(1/4) log(d+2)^(3/4)) under the polynomial-q,Q hypothesis. Indeed min(Ax,B/x)<=sqrt(AB) with A=O(log(d+2)), B=O(sqrt(d log(d+2))). This handles **all repeated leaf cases**, including t growing. For bounded s, (1) alone is polynomial.

## 2. Condition on a growing core but bound its mean by the actual core period

It remains to consider t<=1, so leaf partial fractions are simple. In the spectral decomposition of the earlier proof,

    b_(r+qu)=P_r(u)+sum_i f_(i,r)(u),
    P_r(u)=P_r^*(r+qu),
    P_r^*(z)=sum_{zeta^q=1} zeta^(-r)P_zeta(z).

Each f_(i,r) is a mean-zero real rational table of period Q_i. Define alpha_i=-min f_i and g_i=f_i+alpha_i, with r fixed when omitted. Each g_i is nonnegative, has minimum zero, and is bounded by G=4d(d+1). The polynomial P_r^*(z) actually depends on r modulo p0, not all q; its degree <=s, and

    sum_(r=0)^(p0-1) P_r^*(z) = p0 mu,    mu=1-L/R(1) in [0,1).

Here the argument z is common across residues. Set M=p0+1, eps=1/(8M), and choose K=max(16M,4M+1). Keep T=ceil(4d(d+1)Q/eps) and

    Ncond=ceil(8d^3(d+1) q Q^K (T+1)/eps).

For N>=max(N0,Ncond) with a nonnegative prefix through N+d, Section 3 of the earlier proof applies verbatim to every r modulo q and subset S of at most K leaves: fixing the selected minimizing residues uses step q*product_(i in S)Q_i <=q Q^K. Complete cycles of all other groups and the spectral derivative bound give, uniformly on [0,N],

    P_r^*(z) - sum_(i in S) alpha_(i,r) >= -eps.       (3)

Empty S bounds each P_r^*(z) below by -eps. Sum over just p0 residues to bound every P_r^*(z) above by p0+(p0-1)eps < M; consequently every selected sum of alphas is <M. This is the key change: no exponential dependence on q in the number of selected leaves.

When s=0 all P_r are constant. All g_i are integer-valued by the CRT/integral-difference argument in Section 5 of the previous proof. Its large-deficit square-weight moment test and small-deficit odd Bonferroni test then apply using this M, unchanged. Explicitly put

    t0=4M, K0=2M(M+2), V0=K0+M, j=8V0-1,
    Tbig=4Q^3(2dG+1)(2d+dG)^2,
    Tsmall=2^(2V0+3)Q^j(d+1)^j,
    Nprob=q Q^t0(1+max(Tbig,Tsmall)).

Then N>=max(N0,Ncond,Nprob) implies no negative global minimum. If the core simple conditional means have a known upper bound independent of p0, use any fixed integer M larger than that bound+1 instead. The lower bound still follows from empty S in (3). Thus this argument works for such growing-p0 cases as well. If the core is absent then its mean is just mu<1.

## 3. Large-prime fractional phase lemma

We need a stronger replacement for the exponential-in-degree fractional mass gate. The classical Weil additive-character bound is the only new non-elementary input (e.g. Lemma 1 of https://doi.org/10.1007/s40993-022-00335-8, in the nonconstant degree<p case). Let g be a nonnegative rational periodic table of period v, minimum zero, with g(n) congruent modulo 1 to a rational polynomial F(n) of degree <=s, s>=1, on nonnegative integers. Write its residue in Q/Z as the sum of its unique p-primary components g_p(n). Then:

(a) Each g_p has period dividing p^ord_p(v). A constant component is necessarily zero, because g has minimum zero.

(b) If g_p is nonconstant for any prime p>4s^2, then mean(g)>1/16.

Proof of (a). Expand F(n) in the Newton basis binom(n,j). Projection to Q/Z and to the p-primary subgroup commutes with integer multiplication and addition; each projected Newton coefficient has denominator a power of p. There are finitely many, so take a common denominator p^a. For h sufficiently large, every binom(p^h,j) for 1<=j<=s is divisible by p^a: use j*binom(p^h,j)=p^h*binom(p^h-1,j-1). Vandermonde's identity now shows that g_p has period p^h. It also has period v. Extend periodically to all integers (the identities on nonnegative indices imply them on this extension); the gcd of periods is a period. This proves (a).

Proof of (b). For p>4s^2 use the monomial expansion of F instead. Projection of each rational coefficient to its p-primary fraction gives the p-phase, since n^j is an integer. Subtract the constant phase, take common denominator p^a for the nonconstant coefficients, and choose a minimally. Some nonconstant coefficient of the resulting integer polynomial A(n) is a unit mod p. Thus its reduction mod p is nonconstant of degree 1<=j<=s<p. If a=1, the Weil bound gives

    |(1/p) sum_(n mod p) exp(2 pi i A(n)/p)| <= (s-1)/sqrt(p) < 1/2.

If a>=2, group n mod p^a as u+b p^(a-1), 0<=b<p, 0<=u<p^(a-1). Exact first-order Taylor expansion mod p^a gives
A(u+b p^(a-1))=A(u)+b p^(a-1)A'(u) mod p^a.
The sum over b vanishes unless A'(u)=0 mod p. The derivative is nonzero mod p (degree<p), hence at most s-1 roots. Thus the normalized sum has magnitude <=(s-1)/p<1/2. Restoring the constant phase preserves its modulus. The average over v equals the average over p^a by the common gcd period (the constant phase has no effect). By (a) and the CRT, the full phase exp(2 pi i g(n)) averages to the product of the averages of its p-primary phases: the respective periods divide pairwise coprime prime-power parts of v. Hence its average has modulus <1/2. The triangle inequality and |exp(2 pi i x)-1|<=2 pi x for x>=0 give

    1/2 < |1-E exp(2 pi i g)| <= 2 pi E g.

Since pi<4, E g>1/16. This proves the lemma.

## 4. Core repetition with simple leaves

Suppose s>=1. Choose r modulo q for which P_r has degree exactly s; otherwise Fourier inversion on the core residues would force every leading pole coefficient of degree s to vanish. Let gamma/s! be the leading coefficient of P_r. The leaf tables are rational, and b is integer, so P_r takes rational values at all nonnegative integers and is a rational polynomial by interpolation.

For each i, let H_i=product_(a!=i) Q_a. On u=H_i n all other leaves are constant. Thus g_i(H_i n) mod 1 agrees with the rational polynomial -P_r(H_i n) plus a rational constant. Multiplication by H_i permutes the residues mod Q_i; the phase lemma therefore applies with v=Q_i (and preserves both mean and prime-primary periods of the table). A group with a nonconstant p-primary phase for p>4s^2 has alpha_i>1/16. There can be fewer than 16M such groups, because otherwise selecting 16M in (3) contradicts the alpha bound <M.

For the other groups, all nonconstant primary phases have primes <=4s^2, and each p divides at most one Q_i. Let D_r be the lcm of the actual periods of all g_i modulo 1. By part (a) of the lemma, D_r divides the product of the Q_i. The large-prime groups contribute a factor <=Q^(16M-1); all other prime-power components each contribute <=Q. Thus

    D_r <= Q^(16M-1+pi_count(4s^2)),

where pi_count is prime counting, not the circular constant. Every g_i(u+D_r)-g_i(u) is integral. From integrality of b it follows that P_r(u+D_r)-P_r(u) is integral for every nonnegative u. Taking s-1 further unit differences makes D_r gamma a nonzero integer. Hence |gamma|>=1/D_r.

Define h as the least positive integer with h^s>2^s M Q^(16M-1+pi_count(4s^2)). If N>=q(sh+1), the s-th step-h difference of P_r on 0,h,...,sh has modulus <=2^s M by (3), whereas its exact modulus h^s|gamma| is larger. Contradiction. This is a genuine first-failure bound, without sampling a full period or the large product D_r.

Chebyshev's prime-counting bound yields log h=O(log(M+1)+(M/s+s/log(s+2)) log Q). The N0,Ncond parts are polynomial for fixed M and polynomial q,Q. In particular bounded s gives a polynomial horizon. For growing s, (2) with t<=1 instead gives O(log(d+2)+log p0+sqrt(d log(d+2))/s); t=0 is even easier. Choose the smaller bound. Splitting at s=(d log(d+2))^(1/4) gives O((d log(d+2))^(1/4)): below that split use monotonicity of s/log(s+2) and log Q=O(log(d+2)), above use (2). This proves the stronger simple-leaf assertion and, combined with Section 1, all claims.

## 5. Strictly new PLRS class: growing core, fixed actual core period

For each k take q=2^k, distinct primes b_1,...,b_k,p_1,...,p_k>=7 (the first 2k primes >=7 suffice), and a prime a larger than all q b_i, p_i, and 5, chosen as the least such prime. Set

    R=S_a(z) S_2(z^3) S_2(z^5) product_i S_(p_i)(z^(q b_i)),
    L=a+8+sum_i q b_i(p_i-1).

All coefficients are positive: adding each bounded geometric factor at step <=a to an interval of support length >=a retains an interval. The first, second, and last coefficients are 1. The same representation injection as Section 6 of the previous proof establishes r_j<=2r_(j-1): if the first coordinate x>0 decrement x; otherwise decrease the first positive sparse coordinate and set x to its step minus one. Steps 3,5,q b_i are distinct and <=a, so both classes are separately injective. This is a literal valid PLRS with c_1=1,c_L=2 and principal root 2.

The factor S_a contributes Phi_a. The factors S_2(z^3), S_2(z^5) contribute Phi_2 twice and Phi_6,Phi_10 once. The ith remaining factor contributes exactly orders 2^j p_i and 2^j b_i p_i for 0<=j<=k, all simple, disjoint from all other factors. L is odd, so every even order survives cancellation; in particular Phi_2 remains double, all 2^k b_i p_i remain actual. Take leaf periods Q_i=b_i p_i, and extra leaf periods 3,5,a; they are pairwise coprime and coprime to q. Then p0=2,s=1, and q,Q<=L. By this theorem the first failure has a polynomial horizon.

The full pole period contains product_i b_i p_i. The only repeated pole's J_2 contains product_i p_i. Both are superpolynomial in L, since log L=O(k) by Bertrand's postulate, and log product_i p_i=Omega(k log(k+1)). Furthermore no fixed shared core q' can cover this family with polynomial-size coprime leaves: for all sufficiently large k the 2-adic valuation of q' is <k, so the orders 2^k b_i p_i must all occur in a single leaf group (each needs an extra factor of 2 outside q'), whose period is at least product_i b_i p_i divided by the fixed q'. This rules out the previous fixed-q polynomial class, and A116's separated/low-resultant regimes. The theorem really covers a new growing-core regime.

## 6. Scope and reproducibility

* [GrowingCore20.lean](../sims/GrowingCore20.lean), exact blob 7265bf25b6dfb8ad8a1ee6b6e29cd3015fd8cb60, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; three audited declarations (Taylor identity, modular Taylor remainder, strict 16M mass-budget gate), only propext, Quot.sound, Classical.choice. Weil, CRT, spectral and probability arguments are conventional mathematics, not Lean-formalized.
* [Exact diagnostic](../sims/growing_core_check20.py), blob 4899bfc7af2c78f8aa1b0eec8597aa98125eb91f: 40 rational mixed-primary cases and 2,964 exact modular Taylor comparisons; ten growing-core factorizations, full coefficient/recurrence/first-gap cross-checks for k<=4. L=165,1095,4883,20157 and first negative indices (one-based) 19,21,21,21. At k=10, L=16047127, q=1024, Q=41999, period=5742818608350154998315444803419743851520 and J_2 lower bound=13166686164532679985. These are diagnostics, not premises.
* This proves a fourth-root subexponential bound on a structural class with a bounded **actual** core period and polynomial q,Q. It does not prove a global fourth-root horizon, a universal polynomial horizon, or an asymptotically sharp bound. The [synthetic forcing barrier](forcing-barrier-agent20.md) remains relevant for large actual core conditional means. No new original count, external novelty clearance, or independent proof acceptance is claimed.
