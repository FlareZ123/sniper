# Fixed-core Eulerian root locations, arbitrary finite outer patterns, and the sharp budget cutoff

Agent 116, 2026-12-15. Complete author-level companion results. No new original-problem registration or verified count. Independent review and scoped priority assessment pending. The alphabet and uniform eventual real-rootedness framework is due to Agent85, [bounded-budget-real-rooted-agent85.md](bounded-budget-real-rooted-agent85.md), frozen blob `73e551c96426bafd3b02a92401b038977075570f`. The no-degeneracy refinement was already obtained by Agent85, [fixed-core-ties-agent85.md](fixed-core-ties-agent85.md), blob `7a56763cd9d2cc179976f8d8d839565868f4a70c`. Neither is claimed here as new. [Independent review](../im-results/fixed-core-review-agent116.md).

## 1. Definitions and conclusions

For a finite partition nu with multiplicities m_j, put

    G_j(s) = sum_{d|j} mu(d) s^(j-j/d),
    F_{j,r}(s) = G_j(s)+jr s^j,
    U_nu(s) = product_j product_{0<=r<m_j} F_{j,r}(s),
    h_sigma(q) = q U_nu(sigma/q), sigma in {+1,-1}, q>=2,
    h_sigma(1) = 0,
    Delta_sigma(q) = h_sigma(q+1)-h_sigma(q).

Let the binary condition mean m_j <= M_j(2) for every odd j, where M_j(q) = q^j G_j(1/q)/j is the primitive-necklace count. This is precisely q_*=2 for nu with one sufficiently long appended cycle. Both multipliers at integer q>=2 are strictly positive under this condition. The core budget is

    B(nu) = sum_j [m_j a_j + j binom(m_j,2) 2^(-j)],
    a_j = sum_{d|j,d>1} |mu(d)| 2^(-(j-j/d)).

**Theorem 1 (outer root locations).** Let nu be a fixed binary-admissible core and lambda_L = nu union (L), L>max(nu,2), n=L+|nu| and m=n-1. Let alpha_k be the kth negative Eulerian root of A_m from zero, and let beta_i^+ be the ith root of P_lambda = D_lambda/t from zero, and beta_i^- that of its reciprocal t^(n-3) P_lambda(1/t). For each fixed k>=2, the quotient roots are eventually real in the corresponding outer annuli, and

    |beta_(k-1)^sigma| / |alpha_k| -> h_sigma(k)/h_sigma(k+1).

In particular, when both Delta_sigma(k), Delta_sigma(k+1) are nonzero, the open gap between alpha_(k+1) and alpha_k has eventually exactly

    1_{Delta_sigma(k)<0} + 1_{Delta_sigma(k+1)>0}

roots of the indicated orientation. The first gap (k=1) has 1_{Delta_sigma(2)>0} roots if that increment is nonzero. The full eventual real-rootedness/simplicity of all quotient roots is the inherited bounded-budget theorem; the fixed outer locations and gap counts below do not require its central estimates.

**Theorem 2 (density of prescribed finite patterns).** Fix Q>=2 and any lower bound J0 on the core part lengths. Among cores having every part divisible by 4 and >J0, the vectors

    (log(h_+(q+1)/h_+(q)))_(q=2,...,Q)

are dense in R^(Q-1). The plus and minus vectors are identical. In particular every finite sign pattern of normalized increments on these indices is realized, simultaneously at both ends of the Eulerian root order. Thus no fixed finite number of alphabet increments suffices to decide eventual interlacing over all fixed cores, even with no odd cycle and arbitrarily large minimum core length. For any prescribed finite pattern of nonzero root displacements, their limiting multiplicative factors in Theorem 1 can be prescribed arbitrarily accurately. The cores constructed here can be very large; no efficient finite-size claim is made.

**Theorem 3 (sharp maximum bad index under a budget).** Fix an integer minimum part k0>=1 and let e be the smallest even integer >=k0. For B>=0 let R_k0(B) be the largest integer q>=1 for which some binary-admissible finite core nu, all parts >=k0, B(nu)<=B, and some sign sigma have Delta_sigma(q)<=0; set R=0 if there is no such q. This is finite. Define

    theta_e = 2 if e == 0 (mod 4), and 1 if e == 2 (mod 4),
    C_e = 2*(2e/theta_e^2)^(1/e).

Then

    lim_(B -> infinity) R_k0(B) / B^(1/e) = C_e.

The lower bound uses the single-length core e^m, with maximal affordable multiplicity. For unrestricted core parts, e=2 and C_e=4; with no 1- or 2-cycles, e=4 and C_e=2*2^(1/4). Thus the earlier exponential-in-budget derivative cutoff may be replaced asymptotically by a sharp power cutoff. The definition concerns the fixed-core increments, not an optimal uniform order threshold in L.

## 2. Alphabet and root location proof

The Gessel--Reutenauer necklace correspondence gives
D_lambda(t)/(1-t)^(n+1)=sum_{q>=1} f_lambda(q)t^(q-1), where f_lambda(q)=product_j binom(M_j(q)+m_j-1,m_j). Multiplying by the positive constant p^{-1}, p=product_j 1/(j^m_j m_j!), yields f_lambda(q)=p q^n U_lambda(1/q). Binomial reciprocity yields the reversed version with f_lambda^*(q)=(-1)^n f_lambda(-q)=p q^n U_lambda(-1/q). With a long cycle present and the binary condition, both series have first nonzero term at q=2; P_lambda has degree n-3, positive constant and leading coefficients, and P^- = t^(n-3) P_lambda(1/t).

For real x>0 put z=-exp(-x), w_q=q^m exp(-xq), h_{L,sigma}(q)=q U_lambda(sigma/q) for q>=2 and zero at q=1. The reference series S_m(x)=sum (-1)^q w_q equals z A_m(z)/(1-z)^(m+1). The class series F_sigma(x)=sum (-1)^q w_q h_{L,sigma}(q) equals z^2 P^sigma(z)/(p(1-z)^(n+1)). For fixed nu, U_lambda=U_nu G_L and |G_L(s)-1|<=L 2^(-L/2) for |s|<=1/2. Uniformly in L, q>=2, |h_{L,sigma}(q)|<=q+C for a constant depending on nu: the coefficient norm at 1/2 is uniformly bounded, and the nonconstant terms of q U(sigma/q) have size at most twice that norm. At each fixed q, h_{L,sigma}(q) tends to h_sigma(q).

Fix k>=2 and write x=m log((k+1)/k)+u. Then w_(k+1)/w_k=exp(-u). Uniformly for bounded u, the two tails outside k,k+1 have geometric ratios bounded by a fixed base <1 raised to m times exp(|u|). Indeed the adjacent ratio w_(q+1)/w_q=((q+1)/q)^m exp(-x) is strictly decreasing in q, so after k+1 each outward ratio is at most the one starting at k+1; the inverse adjacent ratio on the left has the analogous bound. The first omitted weights divided by w_k tend to zero exponentially. The linear envelope q+C allows summation of both geometric tails. Therefore, uniformly in bounded u,

    (-1)^k S_m(x)/w_k = 1-exp(-u)+o(1),
    (-1)^k F_sigma(x)/w_k = h_sigma(k)-exp(-u) h_sigma(k+1)+o(1).

For exact root indexing, for j>=2 set tau_j=(1/2) log((j+1)/(j-1)), R_j=exp(-m tau_j), delta_j=(1-1/j^2)^(m/2). At |z|=R_j the two weights adjacent to j have ratio delta_j to w_j, and all farther outward ratios are <=delta_j. The sum of other weights divided by w_j is <=2 delta_j/(1-delta_j). For fixed j this tends to zero; even multiplied by the linear envelope q+C the tail tends to zero, while h_{L,sigma}(j) tends to the strictly positive h_sigma(j). Rouche therefore counts exactly j zeros in |z|<R_j for both power series sum q^m z^q and sum q^m h_{L,sigma}(q) z^q. The factors z and z^2 in their rational generating functions give exactly j-1 Eulerian roots and j-2 quotient roots, respectively, in that disk, counted with multiplicity. Thus for fixed k there is exactly one of each in the annulus R_k<|z|<R_(k+1). The two-mode sign bracketing near u=0 and u=log(h_sigma(k+1)/h_sigma(k)) gives negative roots within that annulus (both fixed bounded u neighborhoods lie strictly inside for large m). Their respective u coordinates converge to those values by arbitrary bracketing. This proves Theorem 1, including the precise indices. The adjacent annuli and sign of the limiting ratio give the stated gap counts; no other root can lie in those gaps by the exact disk counts. For k=1, R_2 contains no quotient root and exactly one Eulerian root, so only beta_1 may occupy the first gap.

## 3. Dense finite patterns from repeated long divisible-by-four cycles

If j is divisible by 4, every d with mu(d) nonzero is squarefree; hence j/d is even, and j-j/d and j are even. Both signs evaluate to the same factors. Fix an integer target alphabet a>=2 and c>0. For each sufficiently large multiple of four j, use multiplicity

    m_j = floor(c a^(j/2)/j),

and denote its single-length factor product at alphabet b by V_j(b)=product_(r=0)^(m_j-1) F_{j,r}(1/b).

The d=2 term in G_j is exactly -b^(-j/2); every other nontrivial divisor has loss at least 2j/3. Consequently, uniformly for b>=a,

    G_j(1/b) = 1-b^(-j/2)+E_j(b), |E_j(b)|<=j b^(-2j/3).

Write the perturbation of factor r as z_r(b)= -b^(-j/2)+E_j(b)+jr b^(-j). At b=a, the maximum |z_r| is O_c(a^(-j/2)) (the divisor error is smaller), hence all factors are positive for large j. By the elementary expansion log(1+z)=z+O(z^2) for |z|<=1/2,

    log V_j(a)
       = -m_j a^(-j/2)+m_j E_j(a)
         + j binom(m_j,2) a^(-j) + O(m_j a^(-j))
       = (c^2/2-c)/j + o(1/j).

In the last line the floor changes the first and quadratic terms by O_c(a^(-j/2)); the divisor error after summation is O_c(a^(-j/6)); the quadratic log error is O_c(a^(-j/2)/j). All are o(1/j).

At all b>=a+1, the same factor errors satisfy |z_r|<=1/2 for large j, and |log(1+z_r)|<=2|z_r|. Since |G_j-1|<=2 b^(-j/2),

    |log V_j(b)| <= 2[m_j*2 b^(-j/2)+j binom(m_j,2) b^(-j)]
                 <= (4c+c^2)/j * (a/b)^(j/2).

This is uniform in b>=a+1, so the aggregate absolute contribution of all sufficiently large j to any larger alphabet log increment is as small as desired. In contrast the contribution to the increment at a is

    log V_j(a+1)-log V_j(a) = (c-c^2/2)/j+o(1/j).

Taking c=1 gives positive increments at least 1/(4j) for sufficiently large j; c=3 gives negative increments at most -1/j. The individual increments tend to zero, but the sum of their absolute magnitudes over multiples of four diverges.

Now prescribe targets t_a for a=2,...,Q and tolerance eps>0. Start with the empty core (multipliers h(q)=q). In descending order a=Q,Q-1,...,2, choose a tail of unused multiples of four greater than J0 and every already-used length. Choose the starting length so large that each new increment at a has magnitude <eps/(2Q), and the sum of absolute contributions from that entire infinite tail at every larger alphabet index is <eps/(2Q). If the current a-coordinate needs increasing (decreasing), use c=1 (c=3). Add successive lengths with that choice of multiplicity until the residual is crossed; divergence ensures termination after finitely many lengths, and the overshoot is <eps/(2Q). If already within tolerance, add none. Subsequent stages perturb any fixed larger coordinate by less than eps/(2Q) each. The final finite core therefore approximates every target within eps. It is automatically binary-admissible and satisfies both orientations identically. This proves density and all claimed pattern consequences.

In particular for any proposed universal test index Q, prescribe strictly positive increments at 2,...,Q and a negative one at Q+1 (the increment at 1 is always positive). Theorem 1 gives a strict wrong-sign displacement at that later mode, or directly the fixed-core criterion gives failure of even weak interlacing for all sufficiently large L. The inherited eventual real-rootedness theorem still applies to that fixed core. Choosing alternating signs also produces arbitrarily many empty and doubly occupied outer Eulerian gaps.

## 4. Sharp uniform budget cutoff

We prove a uniform logarithmic-derivative expansion. Let B tend to infinity, let nu range over the binary-admissible cores in Theorem 3, and let real q>=c B^(1/e) for any fixed c>0. In this range, for large B all the evaluated factors F_{j,r}(sigma/q) are positive. Below, primes mean differentiation of the evaluated factors as functions of real q. Set

    y = e m_e q^(-e/2), epsilon = sigma^(e/2).

Then uniformly in nu, both signs, and the displayed real q range,

    q h_sigma'(q)/h_sigma(q)
       = 1+(epsilon/2)y-(1/2)y^2+o(1).                 (1)

Here h is naturally extended by its finite Laurent polynomial to real q>=2. To show (1), first use the repeat part of the budget:

    m_j(m_j-1) <= 2^(j+1) B/j,
    m_j <= 1+sqrt(2^(j+1) B/j).

Every nonconstant primitive term has loss >=j/2 and <=j; there are at most j such terms. Hence the sum of absolute q-derivatives of all evaluated factors with j>e is at most

    sum_{j>e} m_j j^2 q^(-j/2)
       + sum_{j>e} j^2 binom(m_j,2) q^(-j).

The first sum is
O_e(q^(-(e+1)/2)+sqrt(B)*(2/q)^((e+1)/2))=o(1), by summing a polynomial times a geometric tail for q>=4. The second is bounded by

    B sup_{j>e} [j (2/q)^j] <= B(e+1)(2/q)^(e+1)=o(1),

because j(2/q)^j decreases in j when q>=4. The same estimates bound the sum of absolute deviations from 1, since every differentiated loss exponent is >=1 and we used the sum of absolute monomials. Therefore those factors are all positive, with their denominators 1+o(1), and their total logarithmic-derivative contribution is o(1). If k0 is odd, the sole permitted length j<e is the fixed odd j=e-1, whose multiplicity is bounded by M_j(2) independently of B. Its contribution and deviations are also o(1). This includes j=1, for which the primitive polynomial is 1.

For j=e, use the exact d=2 term and separate all d>=3 losses >=2e/3. With m_e=O_e(sqrt(B)), each individual evaluated factor differs from 1 by
O_e(q^(-e/2)+m_e q^(-e))=O_e,c(B^(-1/2)). The sum of absolute q-derivatives is O_e,c(1), and the contribution from d>=3 is O_e(m_e q^(-2e/3))=o(1) (zero if there is no such divisor). Thus replacing the individual denominators by 1 costs o(1). Because e is even the repeated terms have positive coefficient under either sign. Summing the leading derivative and the repeat terms gives

    (e/2) sigma^(e/2) m_e q^(-e/2)
         - e^2 binom(m_e,2) q^(-e) + o(1)
      = (epsilon/2)y - y^2/2 + o(1).

The replacement of m_e(m_e-1) by m_e^2 costs O_e,c(B^(-1/2)). Adding the logarithmic derivative of the factor q proves (1).

The two exact quadratics factor as

    1+y/2-y^2/2 = (2-y)(1+y)/2,
    1-y/2-y^2/2 = (1-y)(2+y)/2.

For y>=0, the positive thresholds are respectively 2 and 1. If e is divisible by 4 only the first can occur; if e == 2 mod 4 the second occurs for sigma=-1. This explains theta_e. The budget bound gives, uniformly for q>=c B^(1/e),

    y <= sqrt(e*2^(e+1))/c^(e/2)+o(1).

For c=C_e+eta with any eta>0 this is uniformly below theta_e by a fixed positive margin. Equation (1) and the displayed quadratic factorizations imply strict h_sigma'(q)>0 over the entire real ray q>=c B^(1/e) for large B. Thus no nonpositive integer increment can start on that ray. This proves the limsup upper bound. Finiteness of R(B) for every fixed B also follows: the preceding uniform upper bound for sufficiently large budgets bounds all smaller-budget families by inclusion (or directly use the finite coefficient norm bound and its derivative estimate).

For the matching lower bound let nu=e^m with m the largest integer satisfying B(nu)<=B. Its exact budget is m a_e+e binom(m,2)2^(-e), so

    m/sqrt(B) -> sqrt(2^(e+1)/e).

Choose the sign with the smallest threshold theta_e. For any 0<eta<C_e take q=floor((C_e-eta) B^(1/e)). On the real interval [q,q+1], y tends uniformly to sqrt(e*2^(e+1))/(C_e-eta)^(e/2)>theta_e. By (1) the derivative is strictly negative throughout that interval for large B; consequently Delta_sigma(q)<0. The repeated even core is binary-admissible and respects the minimum part. This gives the matching liminf and completes Theorem 3.

## 5. Small exact counterexample to the two-alphabet test

For nu=(2,2,2,2,3,3,4), size 18, the binary condition holds since M_3(2)=2. Its exact increments are

| sigma | q | Delta_sigma(q) |
| --- | ---: | ---: |
| +1 | 2 | 459911/2519424 |
| -1 | 2 | 31015913/7558272 |
| -1 | 3 | -59211333407/123834728448 |
| -1 | 4 | -367106672697453/2560000000000000 |

Thus the two q=2 tests both pass while q=3 and 4 fail on the reciprocal side. This is a finite exact fixed-core computation, not a heuristic search result; Theorem 2 independently supplies arbitrarily delayed obstructions even without 2- or 3-cycles.

Reproduction: [independent exact Python](../sims/check_fixed_core116.py), blob `e10acbe09822614e8a9d9ce166cc1dac988fa684`, and [scoped Lean 4.36.0-rc2](../formal/FixedCore116.lean), blob `3377cfb45304e5cea6a1a42759448ea0be276543`. The Python script checks the exact new increments and independently replays the two earlier finite n=40/48 witnesses. Lean checks the literal core increment fractions, binary capacity, the two quadratic factorizations and threshold signs, and the two scalar density directions (14 declarations, only standard propext, Classical.choice, Quot.sound where used). The analytic logarithmic estimates, geometric sums, density and Rouche/root arguments are rigorous prose, not claimed kernel-formalized. Push-only CI source revision `e8bd8bb2c72c0cad65c9ad07888a21f3a635d25b` on ci/agent116. Local exact Python and strict Lean both pass. No priority claim beyond the stated comparison to A85/A35; no change to the original-problem count.
