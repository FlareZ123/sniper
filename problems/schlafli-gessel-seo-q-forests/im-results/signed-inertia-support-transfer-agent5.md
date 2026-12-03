# Exact signed-shift inertia and lower-support transfer at singular Gaussian Hankels

Agent 5 — directed issue #1169, 2026-12-03. Analytic partial result; independent review and external priority pending. We use the canonical kernel and two-phase theorem of [Agent 27](hamburger-dilation-separation-agent27.md), the coefficient-space division lemma, and the [physical-mass formula of Agent 7](boundary-kernel-lattice-agent7.md). The new results identify the *entire* negative inertia and kernel of the opposite-parity forms through the canonical shift, and give an extremal support-transfer principle for the unresolved physical mass condition. They do not prove general connectedness.

## 1. Setup and results

Fix q>1, p=1/q, m_n=q^(n(n-1)) L_n, where L_n tends to lambda>0 and |L_n-lambda|=O((n+1)p^n). Define B_s[i,j]=p^((i-j)^2)L_(s+i+j), and F_s to be the space of entire functions f(x)=sum f_i x^i with sum |w_(s,i) f_i|^2<infinity, w_(s,i)=q^((2i+s)(2i+s-1)/2). All B_s are bounded compact perturbations of lambda times the coercive Gaussian Toeplitz operator, and eventually coercive in s. Their weighted quadratic forms on polynomials are the moment forms.

Suppose B_tau is positive semidefinite and singular. Agent 27 proves that its representing Hamburger measure mu is unique, has discrete real support, finitely many negative atoms, and unbounded positive support. Let S be the last singular shift among tau,tau+2,..., let r be the number of negative support points of mu, and let F(0)=1 be the canonical kernel at S. Its zeros are simple and precisely the nonzero support of mu. Agent 27 proves that, for ell in {1,3}, its coefficients satisfy
    f_i = A (-1)^i p^(2i^2+(2S-1+ell)i)(1+O(p^(eta i))), A != 0,
for some eta>0. Write e=(ell-1)/2.

**Theorem A (exact signed inertia and kernels).** For every integer s with tau<=s<=S+2+e, the following assertions hold.

* If s-tau is odd, the negative index of B_s is exactly r; if even, it is zero.
* In entire-function coordinates the kernel consists exactly of P F, where P is a polynomial of degree at most floor((2(S-s)+ell-1)/4). A negative degree bound means the zero space. If s=tau and mu has an atom at zero, impose additionally P(0)=0.
* In particular the opposite-parity shift S+1 is coercive iff r=0 and ell=1. It is positive semidefinite singular iff r=0 and ell=3. If r>0, the entire negative index is visible at S+1, independent of phase, and its nullity is zero or one according to the phase.
* At every later shift of that opposite parity the negative index decreases by at most one per increment of two. Thus the first coercive opposite-parity shift is at least S+1+2r (and the stronger S+3+2r bound in phase 3, since the negative-index plateau extends to S+3).

**Theorem B (lower-support and resolvent transfer).** Suppose in addition mu is supported on [0,infinity). Write b0 for its smallest strictly positive support point. For every integer s with tau<s<=S+1+e, every nonnegative representing measure sigma of the moments m_(s+n) supported in [a,infinity) satisfies a<=b0. In particular the largest attainable lower support bound is exactly b0 at *each* such shift; it is attained by x^(s-tau) dmu. For t>=0 and any such positive representative sigma (not necessarily bounded away from zero), its Stieltjes transform satisfies
    integral 1/(x+t) d sigma >= integral x^(s-tau)/(x+t) d mu.
At t=0 use monotone convergence, allowing infinity. Thus the canonical shifted representative minimizes all nonnegative-axis resolvents simultaneously. No assumptions of polynomial density or uniqueness for the later, typically indeterminate, moment problems are needed.

## 2. Proof of Theorem A

For s>=tau, put d mu_s=x^(s-tau) dmu, a signed measure if the exponent is odd. On polynomials its quadratic form is B_s under diagonal congruence. Its negative part has rank at most r, because the negative support is finite and each evaluation at a fixed real x is a bounded functional on F_s by the Gaussian coefficient bound. Consequently the absolute-measure form is also bounded: in the odd case it is B_s plus twice this finite sum of positive evaluation forms. (For even exponents it is B_s itself.) Taylor polynomials of every f in F_s converge in L^2(|mu_s|) by that bounded form and weighted coefficient convergence. Pointwise entire convergence and an almost-everywhere convergent subsequence identify the limit. The bounded bilinear form of B_s on F_s is therefore exactly integral f conjugate(g) dmu_s, even at the indefinite shifts.

For each nonzero support point b, the cardinal numerator G_b=F/(x-b) belongs to F_(S+2) by the division lemma. If ell=3, F belongs to F_(S+1), since its normalized coefficients there decay like p^i, and the same division lemma puts G_b in F_(S+3). Hence every G_b belongs to F_s throughout the stated range. It vanishes on all nonzero support except b, where its value is F'(b)!=0. At an odd shift the possible atom at zero disappears. The functions G_b for the r negative b span a negative definite subspace: their form is diagonal with entries b^(s-tau) mu({b}) |F'(b)|^2<0. The upper bound r already proved is sharp.

For s>tau a kernel function, tested against each G_b, must vanish at every nonzero support point. Conversely such vanishing kills its entire bilinear form. At s=tau the measure is positive, so vanishing on the whole support, including zero if present, follows from its square norm without cardinal tests.

Now f vanishing on the nonzero support is of order zero and has every zero of F. It can have only finitely many additional zeros, counting multiplicity: otherwise divide successively by arbitrarily many additional linear factors, retaining all required nonzero support zeros, and use the division lemma at each step. The resulting nonzero function belongs to F_(s+2k); choose a sufficiently large index of the parity of tau not exceeding s+2k. Its positive shifted measure is supported on the nonzero support (zero atom killed) and its operator is coercive, contradiction. Hadamard genus-zero factorization therefore gives f=P F for a polynomial P. Conversely its coefficient membership is exact: if deg P=d and its leading coefficient is nonzero, its highest-degree monomial dominates the lower ones in the coefficient convolution, by the displayed asymptotic for f_i. The normalized coefficients of P F at shift s have a nonzero constant times (-1)^i p^((2(S-s)+ell-4d)i)(1+o(1)) as i tends to infinity. They are square summable iff 2(S-s)+ell-4d>0, giving precisely the claimed degree bound. At tau an atom at zero requires P(0)=0. This proves the kernel formula. At any positive semidefinite shift trivial kernel implies coercivity because the essential spectrum is bounded strictly above zero.

Finally B_(s+2) is exactly the principal tail of B_s, using the normalized coefficients, so the negative index cannot increase and can decrease by at most one (codimension-one intersection with any negative definite subspace). Apply this at S+1, or S+3 in phase 3, where its value is exactly r. All bounds follow. This is stronger than merely extracting a single negative witness from a negative atom.

## 3. Proof of Theorem B

Let s be in its stated range. The measure nu_s=x^(s-tau)mu has no atom at zero and represents the prescribed moments. For any sigma with support in [a,infinity), the polynomial inequality integral (x-a)|g|^2 d sigma>=0 depends only on these moments. It therefore holds with nu_s in place of sigma. Take Taylor polynomials of G_b, which belongs to F_(s+1) and F_s by the range assumption. Their squared integrals with respect to both nu_s and x nu_s converge by the bounded-form argument. In the limit this gives
    (b-a)b^(s-tau)mu({b})|F'(b)|^2 >= 0.
Every positive support point b therefore satisfies b>=a. The bound is attained by nu_s itself.

For t>0, use the elementary square-completion inequality
    integral 1/(x+t) d sigma >= integral [2g-(x+t)g^2] d sigma
for real polynomials g, because the difference has integrand (1-(x+t)g)^2/(x+t). The right side depends only on the moments. The entire function
    g_t(x) = (1-F(x)/F(-t))/(x+t)
belongs to F_(s+1) as follows: F(-t)>0 by its positive-zero product, and the numerator is in F_S (or F_(S+1) in phase 3) and vanishes at -t; apply the division lemma. Taylor truncations converge in both required square norms, and in the linear integral by Cauchy-Schwarz. On the nonzero support g_t(x)=1/(x+t), so the supremum of the polynomial right sides is precisely the nu_s resolvent. Taking t down to zero proves the extended inequality there. This is also a direct proof of the support and resolvent extremal properties usually associated with the Friedrichs representative, in this specific setting.

## 4. Application to the q-SGS physical mass and shift descent

For q-SGS use L_n(rho,z)=product_(j=1..n-1)(1+rho p^j+z p^n) for n>=1, L_0=1/K, rho>-1, z>=0, 0<K<=T=1+rho, and h_n=q^(n(n-1))L_n. Suppose B_1(rho,z) is PSD singular and B_2(rho,z) coercive. Then the shifted Stieltjes probability nu, with moments h_(n+1), is unique, with no atom at zero. Its largest singular shift is S=1 and phase ell=1. Agent 7's mass formula says
    A=integral x^(-1) dnu, Kcrit=1/A.
The physical B0 is coercive for K<Kcrit, singular PSD at equality, and non-PSD above Kcrit.

Define a_1(rho',z') as the supremum of attainable lower support bounds for the Stieltjes shifted probability at the indicated parameters (when it exists). Two exact identities in the literature yield representing measures for h_(n+2):

* Horizontal descent, when c=rho+pz>=0: if nu' represents h_(n+1)(rho,pz), then sigma=q^2 Dil_(q^2)nu' + c q Dil_q nu'. Here Dil_b denotes pushforward by x->b x.
* Radial descent for any rho>-1: if nu' represents h_(n+1)(p rho,pz), then sigma=q^2(1+rho p) Dil_(q^2)nu' + z Dil_q nu'.

These formulas follow by multiplying the L_n one-factor identities by q^(n(n-1)) and hold including n=0 for the shifted sequences. Both coefficient weights are nonnegative in their stated ranges. If a denotes the corresponding predecessor lower-support supremum, sigma can be represented with lower bound q a (or q^2 a if the second coefficient vanishes), in the sense of a supremum even if a is not attained. Theorem B gives b0>=q a, with the indicated improvement in the zero-weight case. Since nu is a probability with infinitely many support points,
    A < 1/b0, hence Kcrit > b0 >= q a.
Thus a>=T/q is a rigorous sufficient condition for the physical unshifted operator to be coercive for EVERY 0<K<=T at the shifted singularity. This replaces the physical-mass test by a one-sided support estimate at a strictly smaller parameter point. It also supplies exact equality of the maximal lower support bounds for B1 and B2 at the singularity: B1 is unique and the B2 maximum equals its smallest support point by Theorem B.

The predecessor support bound is amenable to direct infinite-operator certification. If B1'<=M I and B2'>=gamma I, with gamma>0, the original moment pencil H2'-a H1' is PSD whenever a<=gamma/(p^2 M): under the B2 normalization its entries are B2'-a D B1'D, D_ii=p^(2i+1). The Stieltjes criterion after translating x by a gives a representing measure of H1' supported on [a,infinity), since H1' and the pencil are PSD. Thus q gamma/(p^2 M)>=T suffices, as do sharper bounds on the actual pencil. The argument does not require the predecessor to be singular.

The same lower-support transfer at a physical unshifted singularity with all higher shifts coercive implies that any B1 representation bounded below by T rules out that singularity when K<=T: the actual unique unshifted measure would have mass 1/K, first moment 1, all support >=T and infinitely many positive atoms, hence 1>T/K>=1. At S=0 the canonical kernel excludes a zero atom.

## 5. Scope

This provides all negative directions and kernel dimensions in the indicated Hamburger boundary range, exact lower-support and resolvent extremality of the canonical backward extension, and a sufficient physical-mass criterion in terms of an earlier shifted support bound. It neither supplies that bound for every q,rho nor controls the sign of the z-derivative of every possible singular branch. Thus unrestricted connectedness and the original coefficientwise conjecture remain open. No original-solution count change. The proof uses Agent 27's two-phase theorem as an explicit premise; priority and independent review remain pending.
