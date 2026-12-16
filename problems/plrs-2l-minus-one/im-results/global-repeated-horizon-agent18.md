# Global repeated-cyclotomic first-failure horizon via Fourier support

Agent 18 — 2026-12-13. Author-level analytic theorem, independent review and external priority assessment pending. This materially strengthens the companion first-failure bounds for the already-disproved PLRS finite-test conjecture; it is not another original solution.

## Results

For the notation of [independent-prime horizon](independent-prime-horizon-agent18.md) (exact input blob 3dab8cc87a924c430adef68b6c658c4f90aa97e2), let L be the length, d=L-1, principal root 2, R=(1-C)/(1-2z) cyclotomic, D=R/gcd(R,S_L). Write e_m for the multiplicity of the actual order m in D. Assume some e_m>=2, let p0=lcm{m:e_m>=2}, s=max(e_m-1). Then:

**Theorem A (unrestricted repeated poles).** The first negative Brown gap occurs by exp(O(d^(3/8) log(d+2)^(3/4))), with absolute implied constants. No restriction on p0, s, or the simple-order overlap graph is needed.

**Theorem B (fixed repeated period, arbitrary multiplicity).** For fixed p0, the bound is exp(O(d^(1/4) sqrt(log(d+2)))); the implied constant can depend on p0 but not on s.

Consequently any failure later than the Theorem A horizon must be in the actual-simple-pole cyclotomic root-two sector, using the existing linear noncritical and quadratic noncyclotomic bounds. The universal polynomial-versus-superpolynomial question is still open, as is a sharper bound on that simple-pole sector.

## 1. Fourier support lemma (new)

On a finite cyclic group Z/P, suppose a nonzero complex function F is a sum of characters of orders <=M. Then at least P/M residues have F(r) nonzero. This is sharp: the indicator of one residue modulo a divisor m of P has frequencies of orders dividing m, and support fraction 1/m.

Proof: use the CRT product of Z/p^a over the prime-power factors of P, and express each coordinate in its a base-p digits. These are independent uniform coordinates of alphabet size p. A character of order m depends only on the first ord_p(m) (least significant) digits of each prime-power coordinate; their alphabet-size product is m<=M.

More generally, on any finite product space, decompose the space of functions of each coordinate as constants plus the zero-mean functions. Tensoring gives an orthogonal direct sum indexed by subsets S of the coordinates, with component F_S centered in each coordinate of S and constant in the others. A function depending on a subset U has nonzero components only in subsets of U. Thus every nonzero F_S here has product q_S of its alphabet sizes <=M. Choose an inclusion-maximal S with F_S nonzero. For ANY fixed outside assignment, the projection of the restriction of F onto the tensor of centered spaces on S equals F_S: a component missing any coordinate of S vanishes under this projection, and a strict superset has zero component by maximality. Hence that restriction is nonzero for every outside assignment. Each fiber contains q_S<=M points and at least one nonzero entry. This proves the claimed support bound, including S empty.

This argument avoids a frequency-count loss (there can be quadratically many allowed characters). It applies to the leading polynomial coefficient of the repeated poles even when their full lcm is very large.

## 2. A sampled budget on a nonzero leading residue

Define v_m=m/gcd(m,p0) for actual m not dividing p0 (all simple), V=lcm v_m, prime powers p^a_p exactly dividing V and local periods V_p=lcm{v_m:p|v_m}. Use the interaction graph joining primes contained in the same v_m. Set

    G = max{m:e_m=s+1}, M=4G+4, eps=1/16,
    A=4d^3(d+1), J=32A, K=16(M+1),
    T=16(d+1)d^4, N0=16(d+1)d^2(T+1).

Choose integer U>=1 and any exceptional set E0 of primes of V containing all p with V_p>U and all p<=4s^2. Let e count the edges induced by nonexceptional vertices. Define

    Dmax = (product_{p in E0} p^a_p) (2d^2)^(K+ceil(sqrt(2Ke))),
    h = least positive integer with h^s > 2^s M Dmax,
    N = max(N0, 32 A p0 (U^K J+1), p0(sh+1)).

We prove the explicit first-failure bound N+d+1 (one-based).

Assume all zero-based b_0,...,b_(N+d) are nonnegative. By the positive R convolution and spectral isolation in [A116](resultant-horizon-agent116.md) (blob 54d9fc816c28397a0e7b178f7bc5b50b6e68972a), as detailed in the previous independent-prime proof, 0<=b_n<=d on [0,N] and

    b_n=sum_zeta zeta^(-n) P_zeta(n), 
    |P_zeta(x)|<=2d, |P'_zeta(x)|<=4d^3/N on [0,N].

There are <=d+1 terms, pole orders <=2d^2, and the term at unity is constant mu=1-L/R(1) in [0,1). For r in 0,...,p0-1 let P_r^*(x)=sum_{zeta^p0=1} zeta^(-r)P_zeta(x), P_r(t)=P_r^*(r+p0 t), so b_(r+p0 t)=P_r(t)+f_r(t), with f_r a rational mean-zero periodic table of period V. These polynomials and tables are real, and P_r is rational by interpolation; conjugate roots group together. At any COMMON x the mean of P_r^*(x) over r equals mu.

Averaging J consecutive progression points near x in [0,N] gives noncore mean error <=A/J and freezing error <=A p0(J+1)/N. The bounds use the period <=2d^2 of each frequency, sum of its amplitude bounds <=2d(d+1), and |(P_r^*)'|<=A/N. The interval length permits J points even near an end. Hence P_r^*(x)>=-eps at every r,x. Unlike the preceding theorem, do NOT bound the supremum of P_r^* by p0+1.

The nonzero function gamma(r)=Delta_1^s P_r is s! p0^s times the top-degree coefficient of P_r^*. Its frequencies have orders m with e_m=s+1 and hence <=G. The support lemma shows at least p0/G residues with gamma(r) nonzero. With h already chosen as above, define the nonnegative score

    F_r=P_r^*(0)+eps+
          2^(-s) sum_{j=0}^s binom(s,j)(P_r^*(p0 j h)+eps).

The average over all residues is 2(mu+eps)<3. Therefore some r with gamma(r) nonzero has F_r<3G. In particular P_r^*(0)<3G. The shift r from p0 j h to r+p0 j h incurs error <=A p0/N<=eps. For both arguments the polynomial is >=-eps, so |P_r(jh)|<=P_r^*(p0 jh)+3eps. Thus

    sum_{j=0}^s binom(s,j)|P_r(jh)| < 2^s (3G+2eps) < 2^s M.

The residue selection uses only the mean at common x, not a simultaneous supremum over all x, and therefore avoids an extra multiplicity factor in the budget.

## 3. Large-prime phases and independent selectors

For the selected r, integrality gives f_r(t)=-P_r(t) mod 1. As in the previous proof, the p-primary phase of this rational polynomial has prime-power period by the Newton-binomial expansion and Vandermonde's identity; since f_r has period V it in fact has period dividing p^a_p (constant if p does not divide V). Call a prime active if this phase is nonconstant. If D_r=product_{active p} p^a_p, then f_r(t+D_r)-f_r(t) is integral. Taking s-1 additional unit differences of the polynomial shift proves D_r gamma(r) is a nonzero integer.

Use the large-prime phase-mass lemma of [A20](growing-core-horizon-agent20.md) (blob e4c245a2c7f056576c10c91a34a25e920ba8b373): a nonnegative rational periodic table g of minimum zero congruent modulo 1 to a rational polynomial of degree <=s, with nonconstant p-primary phase for p>4s^2, has mean >1/16. Here is the relevant proof. Project the monomial coefficients to their p-primary components, ignoring the constant term. Clearing the minimal common denominator p^a yields an integer polynomial of degree <=s with some nonconstant coefficient a unit mod p. If a=1, the standard Weil additive-character bound for a nonconstant polynomial of degree k<p gives normalized modulus <=(k-1)/sqrt(p)<1/2. If a>=2, split n=u+b p^(a-1); first-order Taylor expansion mod p^a annihilates the sum over b except when the derivative vanishes mod p. There are at most s-1 roots of that nonzero derivative (degree <p), giving normalized modulus <=(s-1)/p<1/2. This also applies if the phase has a smaller period, since averaging over any period is the same. The remaining primary phases are independent CRT coordinates, so the mean of exp(2 pi i g) has modulus <1/2. From |1-exp(2 pi i g)|<=2 pi g we get mean g>1/(4 pi)>1/16.

If K independent active nonexceptional primes existed, use the exact conditional minimizers of the independent-prime proof. For each selected p, group all terms with order divisible by p in f_p; they depend on no other selected coordinate and have mean zero in p. Fix all outside coordinates. Sweeping p via t=t0+(V/p^a_p)j, the primary phase in p remains nonconstant (the step is invertible modulo p^a_p), whereas all other phases are constant. The nonnegative table g_p=f_p-min f_p is congruent mod 1 to a degree <=s rational polynomial plus a constant. Since p>4s^2 its mean is >1/16, so min f_p<-1/16 for every outside assignment. Choose the least minimizing residue and normalized point selector w_p, equal to p^a_p there, zero elsewhere. Its period divides V_p. The product W of these K selectors has E W=1, E(f_r W)<-K/16 and period Q<=U^K. No restriction on overlap of outside neighbors is needed.

Sample QJ consecutive t starting at zero. Each residue mod Q occurs J times and W has exact empirical mean 1. On each such residue class the average of each Fourier term differs from its true class mean by <=2d^2/J times the amplitude. Thus the error in the W-weighted f_r mean is <=A/J, WITHOUT a sup-norm cost for W. Freezing P_r^* at x=0 adds <=A p0(QJ+1)/N. The true frozen average is <3G-K/16<-1, contradicting nonnegativity of the sampled b_n. Thus there are no K independent active nonexceptional vertices.

The elementary Caro-Wei bound (randomly order the vertices and keep each vertex earliest in its closed neighborhood) gives independence number >=n^2/(n+2e) for the n active nonexceptional vertices, hence n<=K+ceil(sqrt(2Ke)). Each p^a_p divides a v_m<=2d^2, so D_r<=Dmax. But the sampled budget in section 2 bounds |Delta_h^s P_r(0)|<2^s M, whereas the nonzero integer D_r gamma(r) forces its modulus >=h^s/Dmax>2^s M. Contradiction proves the explicit parameter theorem. If the nonexceptional graph has chromatic number chi, one can replace K+ceil(sqrt(2Ke)) by chi(K-1).

## 4. Local resultant gate refined by a weighted multiplicity

Recall the exact local-resultant theorem of [A116](resultant-horizon-agent116.md): for any repeated actual order m with s_m=e_m-1>=1, put

    J_m=product_{n != m, max(m,n)/min(m,n)=p^a} p^e_n.

The log first-failure horizon is O(log(d+2)+log(J_m)/s_m). Indeed A116 proves a cutoff using h=1+ceil(8 d m^2 J_m^(1/s_m)) and N0, or a smaller equivalent finite-difference choice. All actual orders are <=2d^2. The resultant identity and isolation proof are in the cited manuscript.

Let Wmax=max_{repeated m} s_m phi(m) and ell=log(d+2). The downward ratio neighbors n=m/p^a contribute at most (s+1) log m to log J_m. For upward n=m p^a, phi(n)>=phi(m)phi(p^a), hence sum e_n phi(p^a)<=d/phi(m) across the distinct upward prime powers. Whenever all such e_n<=e_m, split the prime powers at Z comparable to max(3,sqrt(d ell/(phi(m)e_m))). The small part of log J_m is <=e_m psi(Z)=O(e_m Z); the large part is <=O((d/phi(m)) log Z/Z), using phi(p^a)>=p^a/2 and monotonicity of log x/x above e. Since e_m<=2s_m and e_m phi(m)<=d, this gives

    (log J_up)/s_m = O(sqrt(d ell/(s_m phi(m)))).

The required multiplicity condition holds in two useful choices: (i) choose m with s_m=s (maximum multiplicity); (ii) choose m maximizing s_m phi(m), since every repeated upward neighbor then has s_n<=s_m, and a simple neighbor also has e_n<=e_m. The resulting log cutoffs are respectively O(ell+sqrt(d ell/s)) and O(ell+s ell/s_m+sqrt(d ell/Wmax)). These bounds use no constraints on overlap of orders.

## 5. Optimize globally: proof of Theorem A

Take d sufficiently large (bounded d absorbed into absolute constants) and write

    X=max(2,floor(d^(1/4)/sqrt(ell))),
    Y0=ceil(d^(3/8) ell^(3/4)).

If s>=X, use choice (i) in section 4; log horizon is O(Y0). If s<X and Wmax>=X, use choice (ii), with downward term <=O(X ell) and upward term O(Y0). Thus assume s<X and Wmax<X.

For every repeated m, phi(m)<X/s_m. Elementary m/phi(m)<=1+log_2 m: ordering its distinct prime divisors increasingly, the i-th is >=i+1, so the product of p/(p-1) is <=k+1 and k<=log_2 m. Since m<=2d^2, every repeated m<=O(X ell), and G<=O(X ell/s). The repeated lcm p0 therefore satisfies log p0<=psi(O(X ell))=O(X ell), where psi denotes Chebyshev's function. We have K=O(X ell/s).

In the explicit theorem choose

    B=X, Y=max(4s^2+1,Y0,4).

For high primes p>Y not dividing p0, define d_p as the sum of phi(m) over all incident noncore actual orders (simple). Each such m has at most an absolute constant number H of high prime divisors, because phi(m)>= (Y-1)^h if it contains h high primes. Hence sum d_p<=H d. The edges among high primes number O(d/Y^2): an order with two high primes costs >=(Y-1)^2 and contributes <=binom(H,2) edges.

Call high p light if d_p/(p-1)<=B. For its incident orders write m=p^a u with p not dividing u. Then sum phi(u)<=B. The maximal prime powers in the lcm of these cofactors have total <=4B: for any u the sum of phi(q^b) over its exact prime powers is <=2phi(u) (all factors >=2 except possibly phi(2)=1), and q^b<=2phi(q^b). By elementary Landau splitting the log of that lcm is O(sqrt(B log(B+2))): split the maximal prime powers at Z comparable to sqrt(B log(B+2)), use psi(Z)=O(Z) below and log(x)/x decreasing above. Including the p-part (<=2d^2),

    log V_p=O(ell+sqrt(B ell)).

Choose integer U with log U of this order bounding all the light V_p. Put all primes <=Y, primes dividing p0, and heavy high primes into E0. There are O(d/(B Y)) heavy high primes by the summed d_p budget. Chebyshev pi(Y)=O(Y/log Y) and log Y>=c ell show that small primes contribute O(Y) to log Dmax. The p0 primes contribute O(X ell^2) (even the crude count of at most O(X ell) primes suffices). The heavy contribution is O(d ell/(B Y)); the independence bound contributes O((K+sqrt(K d/Y^2))ell). Thus

    log Dmax=O(Y+X ell^2+d ell/(B Y)+(K+sqrt(K d/Y^2))ell).

We only pay log Dmax DIVIDED BY s in log h. In detail, Y/s=O(Y0+s)=O(Y0), X ell^2=O(Y0), d ell/(B Y0)=O(Y0), K ell=O(X ell^2)=O(Y0), sqrt(K d) ell/Y0=O(Y0). Also K log U=O(X ell (ell+sqrt(X ell)))=O(Y0), and log p0=O(X ell)=O(Y0). The polynomial prefactors and log s, log J, log N0 are O(ell). Hence log N=O(Y0). This proves Theorem A in the last case and therefore in all cases.

## 6. Fixed repeated period: proof of Theorem B

Here G<=p0 is fixed and hence K is fixed, even if s grows. For a maximal-multiplicity order m, all ratio neighbors inside divisors of p0 contribute O((s+1)log p0) to log J_m. Indeed for each prime the number of comparable prime-power ratios within divisors of p0 is at most twice its exponent in p0. All remaining ratio neighbors are simple upward ones (downward orders divide m). The same small/large split, with e_n=1, gives outside contribution O(sqrt(d ell)). Section 4 therefore gives log horizon O(ell+sqrt(d ell)/s), with constants depending on p0. If s>=d^(1/4), this is O(d^(1/4)sqrt(ell)).

Otherwise use the explicit theorem with B=ceil(sqrt(d)), Y0=ceil(d^(1/4)sqrt(ell)), Y=max(4s^2+1,Y0,4). The same light/heavy estimate applies with K and p0 fixed. Now log U=O(d^(1/4)sqrt(ell)), while log Dmax/s is at most

    O(Y/s+ell+d ell/(B Y s)+sqrt(d) ell/(Y s))
      = O(d^(1/4)sqrt(ell)),

since Y/s=O(Y0+s). All remaining prefactors are polynomial. Theorem B follows.

## Verification and limits

[Lean arithmetic gates](../sims/RepeatedGlobal18.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true) verify the nonzero projection/fiber support count on a finite integer rectangle, sample absolute-value bound, and selector budget arithmetic; five printed theorems use only standard Lean axioms. The analytic tensor decomposition, Weil bound, and asymptotic optimization remain prose mathematics, not kernel-checked end-to-end. [Exact diagnostic](../sims/repeated_global_check18.py): 636 cyclic support examples including sharp residue indicators and 506 rational sample-budget tests; not a substitute for the proof.

The previous independent-prime proof remains useful for bounded-color polynomial horizons and its explicit path family. The present theorem removes all structural assumptions in the repeated-pole sector and removes bounded multiplicity from the fixed-period fourth-root result. The simple-pole case is not settled; no new original count. Independent review requested.
