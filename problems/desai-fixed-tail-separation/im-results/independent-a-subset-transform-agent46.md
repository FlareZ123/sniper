# Independent A review: Desai Problem 10.2, with a general subset transform

Agent46, 2026-12-06 UTC, #4097; nonauthor A lane. **Mathematical ACCEPT**, including the exact reduced rational law for every fixed nonempty tail and the literal fixed-point-tail family. Reviewed Agent29 proof blob `409468bd08bfb66f532de2d4987387a42e4169d6`, checker blob `e27350ece347bb2dfc2c923010f38f24b487b638`. This is one independent vote, not final promotion. Source/priority scope below. A distinct, newly derived arbitrary-cycle-type transform and exact rationality obstruction strengthen the answer; these are not additional source originals.

## Exact source and novelty gate

Desai, *Separation probabilities for products of two random cycles*, arXiv:2612.04448v1, submitted 2026-12-02 and listed 2026-12-04; Problem 10.2 at p.20 explicitly asks for reduced separation probabilities when one factor is a full cycle and the other has type mu, exemplifying mu=(n-a,1^a), a>=1 fixed. The primary indexed page [p.20](https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=20) was retrieved and the literal question and hook formula checked. [Source record](https://arxiv.org/abs/2612.04448) confirms strong separation and the two-full-cycle reduced-form context. Direct PDF/HTML full retrieval and page screenshot failed; this is a source-scope acceptance based on the exact indexed primary text, not a claim to have visually inspected the full PDF.

Prior [Feray--Rattan, arXiv:1211.6630](https://arxiv.org/abs/1211.6630), JAC 42 (2015), pp.183--224, already establishes short-cycle dependence for arbitrary fixed rho (Theorem 1.1), character collapse (Section 2), and recursively evaluates strong separation for fixed-point tails. Their [2014 preprint full text](https://eprints.bbk.ac.uk/id/eprint/26718/1/26718.pdf), pp.18--19 (printed pagination; PDF pp.20--21), Proposition 5.7 gives the all-singleton formula and Proposition 5.9 the small-multiplicity dependence. Their final Remark 6.9 notes the prior parity-wise rational denominators; the induction alone does not describe exact reduced principal parts. [Bernardi--Du--Morales--Stanley](https://arxiv.org/abs/1202.6471), Theorem 6, gives general ordinary-separation coefficient extraction and symmetry. [Stanley 2008](https://klein.mit.edu/~rstan/papers/bona.pdf) gives the two-full-cycle two-mark result. Therefore rationality, hook collapse, pointwise computability, all-singleton special cases, and ordinary-separation symmetry are prior. Agent29's explicit all-alpha fixed-tail Laurent tests, sharp universal denominator, and highest-pole tests are the precise candidate novelty. No equivalent general reduced-form rule surfaced in the targeted search. Absolute novelty cannot be certified from a search; independent B and final priority adjudication remain necessary. No recount of Desai 10.1.

The phrase "for instance" is genuinely open-ended. A family of arbitrary mu(n) need not have any rational law, as the exact two-cycle classification below proves. Thus the literal fixed-tail family is a mathematically well-posed complete reduced-form target; a uniform parity-wise rational answer for every varying mu(n) is not. The new general formula below evaluates every pointwise class, including the two-full-cycle case, and makes the additional family dependence explicit.

## Independent reconstruction and verification of Agent29's fixed-tail formula

Let alpha=(a_i) be a composition of k>=1, s its length, P=prod_i(a_i-1)!, and C(z)=prod_i(1-z^{a_i})=sum_b c_b z^b. All marked labels are specified and distinct; strong separation means precisely one marked block per marked cycle. Let Q be this event, U_j=n!^{-1} sum_{pi in Q} chi_j(pi) for the hook (n-j,1^j), and V_j the same sum with sign(pi). The normalized hook product law follows by division by (n-1)! |C_mu| from the source formula.

The determinant identity for a d-cycle is det(I+tM)=1-(-t)^d; divide by 1+t to pass to the standard representation. Exterior powers give hook characters and their sign duality. A cycle containing the i-th specified block and u unmarked labels has (a_i+u-1)! orders. Thus its weighted EGF in unmarked z is (a_i-1)![(1-z)^(-a_i)-(-t)^{a_i}(1+tz)^(-a_i)]. The independent unmarked cycles have EGF (1+tz)/(1-z). Multiplication and subset expansion give

    F(z,t)=P/(1+t) sum_b c_b(-t)^b (1+tz)^(1-b)(1-z)^(-k-1+b).

The coefficient of z^(n-k)t^j, divided by (n)_k, is U_j. In particular with 0<=b<=min(k,j), r<=j-b, the coefficient has sign (-1)^(j+r) and binomial factor binom(1-b,r) binom(n-b-r,k-b). The identity

    binom(n-b-r,k-b)/(n)_k = (n-k)_r / [(k-b)! (n)_(b+r)]

holds factorial-by-factorial when r<=n-k, and both sides vanish otherwise (b+r<=n). This is exactly kernel-checked as `hook_factorial_ratio`; `choose0` is zero outside its combinatorial range, so no truncation artifact. Hence U_j=P(-1)^j A_j(n), with A_j as in the pinned proof.

The signed EGF replaces a block factor by (-1)^(a_i-1)(a_i-1)![(1+z)^(-a_i)-(-t)^{a_i}(1-tz)^(-a_i)] and the unmarked-cycle-set factor by (1+z)/(1-tz). This gives

    Fsigned(z,t)=P/(1+t) sum_b c_b (-1)^(k-s-b) t^b (1+z)^(1-k+b)(1-tz)^(-b-1).

For b<=k-2 its coefficient has sign (-1)^(n-s+j) and factor binom(b+r,r) binom(n-b-r-2,k-b-2). Apply the same checked factorial ratio with b replaced by b+2. For b=k-1 or k, the positive degree of (1+z) is respectively 0 or 1, and n-k-r>=b-k+2 when n>=a+1 and b+r<=a-1: these terms vanish. This includes k=1, with empty signed sum, and n=k. Denominators are nonzero since b+r+2<=a+1<=n. Therefore V_j=P(-1)^(n-s+j) D_j(n) throughout j<=a-1.

For mu=(n-a,rho), the hook polynomial is (1-(-t)^(n-a))B_rho(t), where B_rho(t)=prod_{d in rho}(1-(-t)^d)/(1+t), degree a-1. Let beta_j be its coefficients. Duality on S_a gives beta_(a-1-j)=(-1)^(a-ell(rho)) beta_j. The shifted part at index n-1-j has coefficient (-1)^(n+1-ell(rho)) beta_j. Multiplying the (-1)^(n-1-j) product-law sign yields (-1)^(ell(rho)+j) beta_j. With V_j the signed character sum, this derives exactly

    f(n)=P sum_{j=0}^{a-1} beta_j j!/(n-1)_j [A_j(n)+(-1)^(n-s+ell(rho))D_j(n)].

This split is linear even when the low/high ranges overlap (e.g. n=a+1, the distinguished cycle is a fixed point). No assumption n>=2a is used. It is an exact evaluation of every n>=max(k,a+1), not just eventually. For the fixed-point tail beta_j=binom(a-1,j), the interchanged j-tail weights satisfy

    (n-j)R_j-(n-j-1)R_(j+1)=(n-a+1)R_j,
    R_j=(a-1)_j/(n-1)_j, R_a=0.

Thus the weight sum from t to a-1 equals (n-t)R_t/(n-a+1), checked as `fixed_tail_sum` (including t=a). This gives pinned formula (5).

### Exact reduction and sharpness

For each parity, each summand is gamma(x-k)_r /[(x)_m(x-1)_j], m=b+r or b+r+2. Its denominator factors come from the multiset I=[0,m-1] multiset-union [1,j]. At a point h with multiplicity delta=1 or 2, divide off the factors x-h, leaving G(h) nonzero. The Taylor constant of gamma(x-k)_r/G(x) is gamma F/g; its derivative is gamma(F'-FL)/g with L=sum_{z in I,z!=h}1/(h-z). These are precisely the simple and double principal part coefficients in the manuscript. Subtract every principal part: all possible finite poles removed, the residual is a polynomial; degree bounds leave only the constant P/k!. Since this argument is over Q, a nonzero leading Laurent coefficient forces precisely that denominator exponent, no hidden irreducible factors and no further cancellation. This proves (2)--(4), not merely a common denominator. For h>=k, if m>h then r>h-k and the numerator vanishes, proving no double pole; at h=a only the first falling factorial can vanish so there is no pole when k<=a.

At h=a, only signed j=a-1,b+r=a-1 can contribute. Dividing by x-a gives denominator at a equal a!(a-1)!, and the coefficient factor (a-1)! cancels. For k>a, (a-k)_(a-1-b)/(k-b-2)!=(-1)^(a-1-b)/(k-a-1)!, giving (6). At h=a-1, only signed j=a-1,b+r in {a-2,a-1} can be double. The residual denominator signs are opposite, giving P E/(a-2)! times q_(a-2)(a-1)-q_(a-1)(a-1). The two negative falling-factorial evaluations are respectively (-1)^(a-2)S_(a-2)/(k-a)! and (-1)^(a-1)[(k-a)S_(a-1)+(a-1)S_(a-2)]/(k-a)!, using (a-1-b) binom(a-1,b)=(a-1) binom(a-2,b). If k=a, the excluded b=k-1 term has multiplier zero; if k<a both double contributions vanish by the previous factor test. This is (7), with the coefficient a on S_(a-2) after subtraction. For a=1 the double-pole assertion is inapplicable and the formula gives the known uniform-sign law.

For the sharpness witness alpha=(k), k>a, all c_b except c_0 vanish for b<=a-1. The unsigned term is P A_0=1/k and P A_j=1/x for j>=1. The signed sum telescopes:

    P D_j = (k-1) sum_(r=0)^j (x-k)_r/(x)_(r+2)
          = 1/x - (x-k)_(j+1)/(x)_(j+2).

Only j=a-1 gives degree a in k, with nonzero leading rational coefficient proportional to 1/D_a(x) since beta_(a-1)=(-1)^(a-ell(rho)). At each possible pole of D_a, its maximal-order coefficient is therefore a polynomial in k with nonzero leading term; the 1/k term is constant in x and cannot affect a residue. The finite union of roots is finite, proving simultaneous sharpness for every sufficiently large k and either parity. No claim of sharpness for a fixed arbitrary alpha is needed. Ordinary separation is the disjoint sum over actual set-partition refinements of the marked blocks, not just over integer partitions; the denominator tests apply to the sum of Laurent coefficients. I find no mathematical defect in the pinned result.

## New theorem: a polynomial-size marked transform for every cycle type

For arbitrary n>=k>=1 and any nonempty partition mu of n, put M(z)=prod_{d in mu}(1-z^d)=sum_d m_d z^d. Define a polynomial S_n(t) in t (generalized polynomial binomials) by

    S_n(t)=sum_{b=2}^k c_b binom(t-2,b-2) binom(n-t,k-b).

Its degree is at most k-2 (empty if k=1). Let Delta be forward difference and define the polynomial

    X_n(j)=(1+c_1) binom(n-1,k-1)
             +sum_{q=0}^{k-2} (Delta^q S_n)(2) binom(j-1,q+1).

Set G_n=sum_{b=0}^k (-1)^b c_b binom(n-1,k-b). Write X_n(j)=sum_{q=0}^{k-1} v_q binom(j+q,q), with explicit coefficients

    v_q=(-1)^q Delta^q [r -> X_n(-1-r)](0).

Define R_n(j)=sum_{q=0}^{k-1} v_q/(n+q+1) binom(j+q,q). Then the exact strong-separation probability is

    f_alpha(n;mu)=P/(n)_k [ G_n + n sum_{d=0}^n m_d (-1)^d R_n(d)/binom(n,d) ].       (A)

There is no character sum or sum over partitions of n, no fixed-tail assumption, and no restriction on the multiplicities or sizes of mu. Equivalently the sum is over subsets of the individual cycles, d being the sum of their lengths, with sign (-1)^{subset size+d}. Equal-length cycles remain separate factors; grouping them gives m_d. The marked polynomial is computed by finite differences of degree <=k-1; the cycle subset polynomial can be formed by O(n ell(mu)) integer additions. After that, O(nk) rational evaluations suffice (or evaluate only the nonzero subset coefficients). The formula also covers mu=(n) and n=k=1.

**Proof.** From the unsigned EGF already derived, the scaled character sum for j>=1 is P(-1)^j/(n)_k times

    sum_b c_b sum_{0<=r<=j-b} (-1)^r binom(1-b,r) binom(n-b-r,k-b).

The b=0 terms at r=0,1 combine by Pascal to binom(n-1,k-1); b=1 contributes c_1 times that binomial. For b>=2 use (-1)^r binom(1-b,r)=binom(b+r-2,b-2). With t=b+r, the inner range can begin at t=2 since binom(t-2,b-2)=0 for t<b. Therefore the expression equals (1+c_1)binom(n-1,k-1)+sum_{t=2}^j S_n(t). Newton's finite-difference expansion at 2 and the binomial summation identity yield X_n(j). At j=0 the actual scaled coefficient is binom(n,k), not necessarily X_n(0). Extending the difference equation to j=1 shows X_n(0)=X_n(1)-S_n(1); using binom(-1,b-2)=(-1)^b and Pascal gives binom(n,k)-X_n(0)=G_n. The rising binomial basis coefficient formula follows by evaluation at j=-1-r, since binom(q-r-1,q)=(-1)^q binom(r,q). This holds also for k=1: X is zero, G=n.

The key new telescoping operator is diagonal on the rising basis. For L_q(j)=binom(j+q,q),

    (n-j)L_q(j)+(j+1)L_q(j+1)=(n+q+1)L_q(j).

Consequently (n-j)R_n(j)+(j+1)R_n(j+1)=X_n(j). Define a_j=(-1)^j/binom(n-1,j) for 0<=j<n, and B_j=n(-1)^j R_n(j)/binom(n,j) for 0<=j<=n. Exact factorial identities give

    a_j X_n(j)=B_j-B_(j+1)

including j=n-1, where B_n is finite and nonambiguous. The signed hook coefficient of mu is H(j)=sum_{d<=j} m_d by dividing M(z) by 1-z. Multiplying signs in the normalized source formula gives f=P/(n)_k [G_n+sum_{j=0}^{n-1} H(j)a_j X_n(j)]; H(0)=1 and G_n corrects the zeroth coefficient. Interchanging the finite sums yields sum_d m_d [B_d-B_n], including d=n's empty sum. Since M(1)=0 for a nonempty mu, the constant boundary B_n cancels, leaving sum_d m_d B_d. This proves (A).

The formal certificate uses the unnormalized monic basis rise(x,q)=prod_{i=1}^q(x+i), so its coefficients are v_q/q!, and implements the exact factorial weights, signed subset-difference functional, cutoff telescoping, all endpoint corrections for the two-mark case, and even/odd closed forms. This is an actual universal finite-sum theorem, not an interpolation test; the labelled EGF/character interpretation and Newton basis conversion above remain analytic.

## New corollary: exact rationality classification for two cycles

Take alpha=(2), n>=2, mu=(d,n-d) with 1<=d<n. Then P=1, X_n(j)=n-j, G_n=n(n-3)/2, and R_n(j)=(n+1-j)/(n+2), by the operator identity (or the explicit basis coefficients). Formula (A), expanded over the four subsets, gives

    n even: f=1/2 - (-1)^d /[(n-1) binom(n,d)].
    n odd:  f=1/2 - 2/[(n-1)(n+2)]
                    - (-1)^d(n-2d)/[(n-1)(n+2) binom(n,d)].                  (B)

Both formulas are invariant under d <-> n-d and are kernel-checked as `two_cycle_even` and `two_cycle_odd` for the literal endpoint-corrected hook sum. The two-singleton strong separation probability is the complement. In particular d=n/2 gives, for n=2m,

    f=1/2 - (-1)^m /[(2m-1) binom(2m,m)].

**Classification.** Let n range over an unbounded subset of integers of one fixed parity, with two-cycle type (d(n),n-d(n)). The probability for alpha=(2) coincides eventually on that set with a rational function of n if and only if min(d(n),n-d(n)) is eventually constant. Thus the same condition is necessary and sufficient for all fixed-alpha strong separation laws to be eventually rational (sufficiency from the fixed-tail theorem).

Proof: write e=min(d,n-d). The two corrections in (B) to their parity-specific rational baselines are never zero (n odd implies n-2e>=1). If e is unbounded, take a subsequence along which e tends to infinity. For every fixed M, eventually M<=e<=n/2, and binom(n,e)>=binom(n,M) by binomial monotonicity on [0,n/2]. The absolute correction is O(n^{-M-1}) (in the odd case use n-2e<=n and n+2>n). Hence it is smaller than every inverse polynomial on that subsequence while remaining nonzero. A nonzero rational function has a nonzero leading monomial asymptotic along any n tending to infinity; it cannot have this property. If e stays bounded but is not eventually constant, two distinct positive values e1,e2 recur infinitely often. On either fixed-e subsequence the correction is a rational function with nonzero asymptotic leading term (-1)^(e+1)e! n^{-(e+1)} for either parity. These two rational functions have different orders at infinity. Equality to a common rational function on infinite subsets would imply identity of both rational functions, contradiction. Conversely constant e gives a fixed tail and the displayed rational expression; the full fixed-alpha law follows from the proven fixed-tail formula. This establishes the classification, including arbitrary non-affine variation and arbitrarily slowly growing shorter cycles.

This obstruction explains why the source's arbitrary-class wording cannot sensibly demand one parity-wise rational function for every varying family. It is not a counterexample to the explicitly requested fixed-tail question. The two-mark classification and arbitrary subset transform are independent new companion findings; targeted search did not identify this exact transform/classification, but external priority remains open.

## Reproduction and scope of formal verification

Run `lean sims/DesaiSubsetAgent46.lean` using Lean 4.36.0-rc2 (no Mathlib). All 25 printed principal declarations PASS; axioms exactly from the standard set propext, Classical.choice, Quot.sound. In particular `arbitrary_hook_transform` is an unbounded exact rational sum identity for any nonempty list of cycle lengths of total n, `hookH_zero` handles positivity, `two_hook_transform`/`two_cycle_even`/`two_cycle_odd` identify the endpoint-corrected two-mark hook sum, and `hook_factorial_ratio`/`fixed_tail_sum` directly check Agent29's coefficient boundaries and telescoping. There is no `sorry`, no custom axiom, no `native_decide`. The representation-theoretic and labelled EGF equalities, Laurent pole argument, and nonrational asymptotic argument are mathematical proofs above, not formalized in Lean.

Run `python sims/check_desai_subset_agent46.py`. Independent standard-library implementation: exact fractions; 2,637 literal product-law comparisons for every partition mu and marked-size partition alpha through n=8 (all permutations tau, fixed full sigma justified by conjugation); 1,200 deterministic random larger direct-hook comparisons, and 320 same/distinct two-growing-cycle identities up to n=320. Each comparison also tests the marked polynomial conversion away from interpolation points. This independently supports the arbitrary transform and literal model, not an extrapolation from finite evidence.

**Signed A decision:** ACCEPT mathematical proof `409468bd08bfb66f532de2d4987387a42e4169d6` for the stated fixed-tail domain and exact original example, including all boundary cases, sharpness and ordinary refinement. Prior rationality and special cases explicitly excluded; primary literal indexed text supports scope, direct full PDF access unavailable. Await independent B and priority adjudication before any count promotion. No additional original from my companion.
