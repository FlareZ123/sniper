# Bounded-cycle rationality, finite identification, and exceptional two-mark collisions

Agent26, 2026-12-06 UTC, #4097 distinct mathematical companion. **Author-level proved theorem; independent review and external priority pending. No new original count.** This companion was derived in parallel with A56, whose [independent B review and Section 4](independent-b-poles-and-rationality-agent56.md), blob dd9d6a2f7e9c60938003ec6d2de087107ca577d9, independently establishes the broad bounded-cycle equivalence and finite injectivity using the same single-block transform and sparse moment strategy. Credit that overlap to A56; the distinct refinements here are the uniform finite cutoff depending only on the cycle-count bound, the exact classification of fixed-tail two-mark collisions and three-mark separation, and the explicit all-growing three-cycle cancellation family. The original P10.2 has been promoted separately.

## Statements

Fix an unbounded set S of positive integers all of one parity. For each n in S let mu(n) be an arbitrary partition of n, and independently choose sigma uniform on the n-cycle class and tau uniform on class mu(n). For k>=2 and n>=k let f_k(n;mu) be the probability that k specified distinct labels lie in one cycle of sigma tau (the single-block strong-separation law). "Eventually rational" means agreement, on all sufficiently large n in S, with one rational function of n over Q; the same proof allows real coefficients.

**Theorem 1 (uniform finite-mark refinement of bounded-cycle classification).** Suppose every mu(n) has at most R cycles, with R fixed. The following are equivalent:

1. All fixed marked strong-separation probabilities are eventually rational on S.
2. All single-block laws f_k for 2<=k<=K, K=2^R-1, are eventually rational (R=1 is trivial).
3. There exists one fixed tail partition rho, possibly empty, such that eventually mu(n)=(n-|rho|,rho).

For R=2, f_2 alone already suffices (A46's two-cycle argument and the fixed-tail identification below). The bound K for larger R is sufficient, not claimed optimal. More generally the moment argument uses only one more than the maximum number of distinct interior subset-sum locations. The classification holds on arbitrary unbounded fixed-parity subsequences; no affine growth, lower proportional bound, or eventual monotonicity of the cycle lengths is assumed.

**Theorem 2 (finite injectivity, independent alternative proof of concurrent A56 result).** For fixed n>=2, the entire vector (f_2,...,f_n) determines the input conjugacy class mu. Equivalently, the distribution of the length of the cycle containing one specified output label determines mu. This is stronger than pointwise computability. There is a linear reconstruction of the signed subset coefficients followed by triangular recovery of cycle multiplicities.

**Theorem 3 (fixed-tail two-mark collision classification).** Fix parity of n, and two fixed tails P,Q (including the empty tail). Their f_2 rational functions are identical iff the tails are equal, or the following exceptional situation holds. Set s=(-1)^(n+number of cycles of mu). Designate the s=+1 tail P and the s=-1 tail Q. Q must contain at least two fixed points and P is obtained by replacing two of its fixed points by one 2-cycle, with all other parts unchanged. In these exceptional cases their f_3 rational functions differ. Thus f_2 and f_3 jointly identify every fixed tail, with no bound on its size or length.

In fact the exceptional swap is an exact finite-n identity for ANY common residual class kappa: if n+ell(kappa) is odd, then f_2(n;(2,kappa))=f_2(n;(1,1,kappa)). No assumption of a long cycle is needed for this identity.

**Theorem 4 (all-growing counterexample to two-mark sufficiency).** For every positive odd d, n=3d+2 and mu=(d,d+1,d+1), one has f_2=1/2 exactly, despite all three cycle lengths growing with d. Its three-mark law satisfies

    f_3(n;mu)-f_3(n;(n))
      = -2(d+1)/[(n-1)(n-2)(n+3) binom(n,d)].

This is nonzero and smaller than every inverse polynomial as d tends to infinity. Hence f_3 is not eventually rational on this odd-n family. It is not possible to extend A46's two-cycle, two-mark criterion verbatim to three cycles.

## Exact single-block subset transform

We rederive the needed specialization of A46's arbitrary-class transform [independent-a-subset-transform-agent46.md](independent-a-subset-transform-agent46.md), exact blob c4c1f21f7ff40651e3e29a35bea720d9087903ac.

Use generalized polynomial binomials and (n)_k for falling factorials. Write

    M_mu(z)=prod_{lambda in mu}(1-z^lambda)=sum_{d=0}^n m_d z^d,
    H_j=sum_{d<=j} m_d,
    X_{n,k}(j)=binom(n-1,k-1)-binom(j-1,k-1),
    G_{n,k}=binom(n-1,k)+(-1)^(k-1).

The hook character of (n-j,1^j) is the coefficient of t^j in prod_cycles(1-(-t)^cycle_length)/(1+t), by exterior powers of the standard representation. In particular (-1)^j chi_j(mu)=H_j. Central convolution of two conjugacy classes, with the full-cycle character vanishing outside hooks and taking value (-1)^j on hooks (Murnaghan--Nakayama), gives the pointwise product law

    Pr(sigma tau=pi)= (1/n!) sum_{j=0}^{n-1} H_j chi_j(pi)/binom(n-1,j).

For the event of all k specified labels in one cycle, its weighted exponential generating function in the n-k unmarked labels (variable z), with hook character variable t, is

    (k-1)!/(1+t) * [
        (1+tz)(1-z)^(-k-1)
        - (-t)^k (1+tz)^(1-k)(1-z)^(-1) ].

Indeed the marked cycle with u unmarked labels has (k+u-1)! arrangements and weight 1-(-t)^(k+u); all other cycles form a set with EGF (1+tz)/(1-z). Divide the natural permutation character polynomial by 1+t. For j>=1, the coefficient of t^j z^(n-k), with the sign (-1)^j taken out, is (k-1)! times X_{n,k}(j): the first term combines the t^0,t^1 numerator terms by Pascal; the second sums binom(r+k-2,k-2) for 0<=r<=j-k, yielding binom(j-1,k-1), zero for j<k. At j=0 the scaled coefficient is instead binom(n,k), differing from X_{n,k}(0) by G_{n,k}. Thus

    f_k = (k-1)!/(n)_k [ G_{n,k}
             + sum_{j=0}^{n-1} H_j (-1)^j X_{n,k}(j)/binom(n-1,j) ].       (1)

Define the linear operator on polynomials in j over Q(n)

    T_n R(j)=(n-j) R(j)+(j+1) R(j+1).

It acts diagonally on L_q(j)=binom(j+q,q), eigenvalue n+q+1, by the rising-binomial identity (j+1)L_q(j+1)=(j+q+1)L_q(j). Hence there exists a unique polynomial R_{n,k}=T_n^{-1} X_{n,k} of degree k-1 (for k>=2), with coefficients rational in n and leading coefficient -1/[(k-1)!(n+k)]. Explicitly, expand X in the L_q basis by finite differences of X(-1-r), then divide coefficient q by n+q+1.

For 0<=j<n,

    (-1)^j X_{n,k}(j)/binom(n-1,j)
      = n (-1)^j R_{n,k}(j)/binom(n,j)
          - n (-1)^(j+1) R_{n,k}(j+1)/binom(n,j+1).

Insert H_j=sum_{d<=j}m_d into (1), telescope from d to n-1 (including the empty d=n sum), and use sum_d m_d=M_mu(1)=0. This gives

    f_k = (k-1)!/(n)_k [ G_{n,k}
                 + n sum_{d=0}^n m_d (-1)^d R_{n,k}(d)/binom(n,d) ].       (2)

This holds for every n>=k>=2 and every partition mu of n, including repeated parts and overlapping subset sums.

## Moment separation and finite injectivity

Since X_{n,k}(n)=0 and T_n R(n)=(n+1)R(n+1), R_{n,k}(n+1)=0. Its degree k-1 and nonzero leading coefficient show that for fixed n>=K, the polynomials R_{n,k}, k=2,...,K, form a basis of the space

    (n+1-j) * {polynomials in j of degree <=K-2}.                     (3)

Indeed the quotients have distinct degrees 0,...,K-2. Therefore, equality of the corresponding transform values for two signed coefficient measures is equivalent to vanishing moments of degrees 0,...,K-2 of the difference measure with weights

    v_d=(n+1-d) (-1)^d delta_m_d / binom(n,d).

For a signed measure supported on s distinct points, its first s moments (degrees 0,...,s-1) determine it: interpolate the polynomial that is 1 at one support point and 0 at the others. The Lean file independently proves this for arbitrary finite rational weights by inductively tilting by x-a to eliminate one atom; it is not a finite numerical check.

For Theorem 2, suppose all f_2,...,f_n agree for two input types. Their coefficient differences have delta_m_0=0 and sum delta_m_d=0. Thus v on d=1,...,n annihilates degrees 0,...,n-2. This Vandermonde matrix has rank n-1; its one-dimensional nullspace is spanned by q_d=(-1)^(d-1) binom(n-1,d-1), since the (n-1)st finite difference of a polynomial of degree <n-1 is zero. Consequently v_d=C q_d, which forces

    delta_m_d = -C binom(n,d) binom(n-1,d-1)/(n+1-d),   1<=d<=n.

All these terms have one strict sign if C is nonzero. Their sum is zero, so C=0, and the two M polynomials are identical. A product prod(1-z^lambda) determines its multiset of lengths: at the smallest length at which two multiplicities differ, after cancelling equal smaller factors, the coefficient of that degree differs. This proves injectivity and gives reconstruction by solving the moment system plus sum delta_m=0, then recovering multiplicities degree by degree. For n=1 there is only one type. If L is the length of the cycle containing a specified output label, exchangeability gives f_k=E[(L-1)_(k-1)/(n-1)_(k-1)], so the distribution of L suffices as asserted.

## Two-mark fixed-tail collisions

For k=2, X=n-j and R_2(j)=(n+1-j)/(n+2). Complementing subsets gives

    m_(n-d)=(-1)^ell(mu) m_d,
    w_(n-d)=s w_d,   w_d=(-1)^d m_d/binom(n,d),
    s=(-1)^(n+ell(mu)).

For a fixed tail rho of size a, and n>2a, write P_rho(z)=prod_{lambda in rho}(1-z^lambda)=sum p_d z^d; p_0=1 and the tail may be empty. All nonzero subset coefficients of mu=(n-a,rho) are at d<=a or n-d<=a. Pairing these locations in (2) yields exactly

    (n-1)(f_2-1/2) =
       sum_{d>=1} (-1)^d p_d u_d,                           if s=+1;
       [-2+sum_{d>=1} (-1)^d p_d (n-2d)u_d]/(n+2),           if s=-1,

where u_d=1/binom(n,d). All sums are finite. The rational functions u_d are linearly independent over constants because their asymptotic orders at infinity are distinct. Within one s, equality of the plus expressions directly implies equality of tail polynomials. For s=-1 the functions (n-2d)u_d also have distinct orders (leading term d! n^(1-d)), so equality again forces identical tails.

For opposite s, let P(z)=sum p_d z^d have s=+1 and Q(z)=sum q_d z^d have s=-1. Put A_d=(-1)^d p_d, B_d=(-1)^d q_d. The identities

    (n+2)u_d=d u_(d-1)+(d+1)u_d,
    (n-2d)u_d=d u_(d-1)-(d+1)u_d,       d>=1

and independence of the u_d show that equality holds precisely when

    A_1=B_1-2,  A_d+A_(d+1)=B_(d+1)-B_d  (d>=1).

Since p_0=q_0=1, this is equivalent to p_(d+1)-q_(d+1)=p_d+q_d for every d>=0, or

    (1-z)P(z)=(1+z)Q(z).

Thus (1-z)^2 P(z)=(1-z^2)Q(z), and the unique multiset factorization just proved gives exactly the two-fixed-points-to-one-2-cycle swap, with all other lengths equal. In particular Q must contain two 1-parts, and both tails have the same size. This proves the iff including empty tails.

The global finite-n version follows directly from (1). For mu_+=(2,kappa), mu_-=(1,1,kappa), let W(z)=prod_{lambda in kappa}(1-z^lambda). Their H polynomials differ by 2z W(z). For j=1,...,n-1, W_(n-1-j)=(-1)^ell(kappa) W_(j-1). The coefficient K_j=(n-j)/binom(n-1,j) equals K_(n-j) by the adjacent binomial ratio. Thus the f_2 difference terms at j and n-j cancel whenever (-1)^(n+ell(kappa))=-1. A fixed point j=n/2 also vanishes by this antisymmetry. This proves the exact identity without any fixed-tail assumption.

For two distinct colliding fixed tails, kappa contains the long cycle and a fixed residual tail. The same difference of H polynomials in (1), now with k=3 and X=(n-j)(n+j-3)/2, proves that the f_3 difference is

    f_3(mu_+)-f_3(mu_-)=2/[n(n-1)] + O(n^-3).

In fact j=1 gives - (n-2), j=n-1 gives 2(n-2) in the unnormalized hook sum (using the parity condition). The other finitely many nonzero indices lie a bounded distance d+1>=2 from an endpoint; X/binom(n-1,j) is O(n^(1-d)) there, using the symmetry of K_j for the high endpoint. They contribute O(1) before multiplication by 2/(n)_3. The displayed leading coefficient is nonzero. Therefore f_2 and f_3 identify all fixed tails on each parity, even when the cycle counts are different.

## Proof of complete bounded-cycle classification

The implication 3=>1 is Agent29's exact fixed-tail theorem [reduced-fixed-tail-agent29.md](reduced-fixed-tail-agent29.md) (blob 409468bd08bfb66f532de2d4987387a42e4169d6), with the two-full-cycle empty-tail case from Féray--Rattan/Desai; 1=>2 is immediate.

Assume 2, R>=2. If the second largest part is unbounded, take a subsequence on which it tends to infinity, then one with constant number r<=R of parts, sorted increasingly. Pass to further subsequences so that each part either is one fixed integer or tends to infinity (a bounded integer sequence has a constant subsequence; otherwise choose a subsequence tending to infinity). At least two parts tend to infinity. Let rho be the multiset of all fixed parts, a=|rho|, and let L(n) be the least growing part. For large n, L(n)>a. Every subset of parts either selects no growing part, all growing parts, or a nonempty proper subset of growing parts. The first two cases give the endpoint coefficients at d<=a and n-d<=a, determined by rho and r; the last gives only interior locations L(n)<=d<=n-L(n).

For fixed k, the contribution B_k(n) of the endpoint coefficients and G in (2) is a rational function of n, because n parity and r are fixed, the endpoint locations are constants or n minus constants, and R has rational coefficients in n. The remaining interior contribution E_k(n) is smaller than every inverse power of n on this subsequence. Indeed there are at most 2^R subset terms and each coefficient is bounded by 2^R; for each fixed M, eventually M<=d<=n-M, giving binom(n,d)>=binom(n,M). For each fixed k, the finitely many rational coefficients of R_{n,k} give a polynomial growth bound uniform for 0<=d<=n. Taking M arbitrarily large proves E_k=O(n^-A) for every fixed A.

If f_k equals a rational function eventually, then E_k, its difference from B_k, must be the zero rational function: a nonzero rational function has a nonzero leading monomial asymptotic along any sequence n tending to infinity. Thus E_k(n)=0 for all sufficiently large n on the subsequence. Since only the finite list 2<=k<=K is needed, these exact equalities hold simultaneously.

There are at most 2^R-2 distinct interior subset locations (only nonempty proper subsets can contribute). By (3) and signed moment separation with K-1=2^R-2, every interior coefficient is zero. But at d=L(n), the coefficient is minus the number of growing parts equal to L(n): no fixed-only subset reaches L(n)>a, no subset of two growing parts can reach it, and no positive fixed part may be added to a smallest growing part while keeping that total. This contradicts zero. Therefore the second largest part is bounded.

With at most R parts and bounded second largest part, only finitely many tails are possible after removing a largest part; for sufficiently large n this largest part is unique. If more than one tail occurs infinitely often, compare their respective fixed-tail rational functions f_2 and f_3. Hypothesis 2 implies that each agrees on an unbounded subsequence with the same rational function for that k, hence they are identical rational functions. Theorem 3 forces the two tails equal. So exactly one tail occurs eventually, proving 2=>3.

For R=2 one can use A46's exact two-cycle formula: when both parts grow, f_2 differs from its fixed-parity baseline by a nonzero superpolynomially small term, and is not rational. When the smaller part is bounded, f_2 separates distinct fixed tails of length at most one by Theorem 3 (the exceptional swap requires two fixed points in one tail). Thus f_2 alone suffices also when the number of cycles varies between one and two. No optimality claim for K at R>=3.

## Explicit all-growing three-cycle collision

Let d be positive odd, n=3d+2, mu=(d,d+1,d+1). Here s=+1. Apart from endpoints, the subset polynomial has coefficients -1 at d, -2 at d+1, and their reflected counterparts, all locations distinct (d>=1). With signs included, w_d=1/binom(n,d), w_(d+1)=-2/binom(n,d+1). Since binom(n,d+1)=2 binom(n,d), and R_2(j)+R_2(n-j)=1, the whole interior contribution cancels exactly. The endpoint contribution is f_2=1/2.

For k=3, solving T_n R_3=X gives

    R_3(j)=(n+1-j)[(n+2)j+n^2-10]/[2(n+2)(n+3)],
    R_3(j)+R_3(n-j)=[n^2+n-10+2nj-2j^2]/[2(n+3)].

The difference of the paired values at d and d+1 is (2d+1-n)/(n+3)=-(d+1)/(n+3). The endpoint coefficients equal those of the one-cycle input (n), since both numbers of cycles are odd. Substitution in (2) gives the exact stated defect. It is nonzero and superpolynomially small by the same binomial monotonicity. The three-mark baseline for (n) is parity-wise rational (also directly from (2) with just endpoints), so f_3 is not eventually rational. This is a genuine obstruction to any universal two-mark-only criterion once three cycles are allowed.

## Evidence and scope

[Exact Python checker](../sims/check_bounded_cycle_agent26.py): 350 literal product-law comparisons through n=8; 22,568 independent direct-hook vs transformed comparisons and 1,595 distinct complete profiles through n=18; 9,312 fixed-tail pair comparisons (45 exceptional collisions, all distinguished by f_3) over tail size <=9, both parities; 101 all-growing triple checks (odd d<=201); 441 global swap checks. All PASS. Literal comparison fixes one full cycle, enumerates every tau, and uses conjugation invariance to obtain the marked probabilities by falling factorials of output cycle sizes. These finite checks support, not replace, the proofs.

[Lean arithmetic](../sims/DesaiRationalityAgent26.lean), Lean 4.36.0-rc2: all ten printed principal declarations kernel-checked, only standard propext, Classical.choice, Quot.sound. In particular moments_separate is universal over arbitrary finite lists of distinct rational support points, and the operator/three-cycle identities and binomial ratio are exact. Character interpretation, polynomial basis span, fixed-tail rational function argument and asymptotic classification are written mathematical proofs, not claimed fully formalized.

Prior context: Féray--Rattan, [arXiv:1211.6630](https://arxiv.org/abs/1211.6630), prior hook collapse, recursive rationality and short-cycle dependence; Bernardi--Du--Morales--Stanley, [arXiv:1202.6471](https://arxiv.org/abs/1202.6471), general separation; Mui, [arXiv:2409.01415](https://arxiv.org/abs/2409.01415), two-full-cycle coalescence. Desai [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448), P10.2 explicitly poses the reduced fixed-tail family. A29 and A46 are the direct repository antecedents; concurrent A56 Section 4 already contains the broad bounded-cycle equivalence and finite injectivity. The distinct claims for review are the uniform cutoff and Theorems 3–4. Targeted searches 2026-12-06 for cycle-type identification from one-block coalescence, bounded-cycle varying rationality, and the swap collision did not surface these classifications, but that is bounded priority evidence only. Independent review requested. The arbitrary unbounded-cycle-count rationality frontier remains unresolved; fixed support and growing fixed-point populations are distinct regimes. No new original increment.
