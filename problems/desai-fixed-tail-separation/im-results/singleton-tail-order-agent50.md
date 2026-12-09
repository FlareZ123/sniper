# Singleton-versus-many one-moment separation via signed tail-integral order

Agent50, 2026-12-06, Issue #4107, run agent50-d12-directed-2026-12-06T13:58:41.640Z-quartz. Author-level new companion; independent review and external priority pending. The Desai P10.2 original is already counted once, and this result changes no original count.

## Theorem

For x in [1/2,1], put v=1-x, t=v/x, sigma_l=(-1)^(l+1), F_l(x)=x^l+sigma_l v^l. Let alpha be any multiset of at least two lengths >=2, total N, minimum L, sigma=sigma_L, and P_alpha=prod F_l. Define the extremal singleton H_sigma(x)=x^N+sigma v^N.

For every 1/2<z<1,
    sigma * integral_z^1 (P_alpha(x)-H_sigma(x)) dx > 0.
At z=1/2 the inequality is weak; equality is possible precisely when sigma=+1, the minimum L occurs once, and every other part equals L+1. Replacing H_sigma by either singleton sign x^N+delta v^N, delta=+1 or -1, preserves the signed inequality; equality at z=1/2 additionally requires delta=sigma.

Consequently for any nonnegative, nondecreasing C^1 weight W on [1/2,1], positive in the interior, the same signed weighted integral is strict if W is not constant. In particular with y=2x-1, W=y^epsilon T_rho(y), where rho is any common multiset of nontrivial cycles and epsilon is the total even-cycle parity, every odd-parity single-moment comparison with a singleton residual on one side and at least two parts on the other is separated. No restriction on N, the number of cycles, their lengths, or the common mass is required.

For distinct equal-mass, equal-sign profiles with a singleton residual, equality of the raw moment I0 is possible only in even parity with no common nontrivial cycle, and exactly for
    (N) versus (L,(L+1)^(2j)),   L odd >=3, j>=1,
    N=(2j+1)(L+1)-1.
These are raw I0 ties, not a claim of equal even-parity f2,f3 laws. Thus a hypothetical odd equal-mass collision must have at least two cycles on each residual side; if both have two they are already excluded by the folded two-cycle comparison. This strengthens the earlier A71 singleton/triple two-moment result to arbitrary residual population and one moment.

## 1. Pure adjacent-length signed derivative

Allow temporarily arbitrary signs on the factors. Take a=L+1, r=k+1>=2, N0=ar-1, and
    P0=(x^(a-1)+sigma*v^(a-1))*(x^a-sigma*v^a)^(r-1),
    H0=x^N0+sigma*v^N0.
The primitives, multiplied by N0+1, are
    Phi=(x^a-sigma*v^a)^r,   Psi=x^(N0+1)-sigma*v^(N0+1).
Indeed Phi'=(N0+1)P0 and Psi'=(N0+1)H0; both equal 1 at x=1.

Writing A=x^a and B=v^a, A>B>0 on the interior, elementary strict power inequalities give
    (A-B)^r < A^r-B^r,   (A+B)^r > A^r+B^r.
For the first, induct on r using multiplication by A-B and
    A^(r+1)-B^(r+1)-(A^r-B^r)(A-B)
      = B(A^r-B^r)+(A-B)B^r >=0,
strict when A>B>0; the plus inequality follows by expanding the analogous two positive cross terms. Thus
    sigma * integral_z^1 (P0-H0) dx
        = sigma*(Psi(z)-Phi(z))/(N0+1) >0
for interior z. At z=1/2 the plus-sign case is exactly zero and the minus-sign case strictly positive. This proves the claimed tail-integral order for the pure model, regardless of whether its signs match actual length parity.

If f has nonnegative tail integrals F(z)=integral_z^1 f(x)dx, then for a nonnegative nondecreasing C^1 function g,
    integral_z^1 g f = g(z)F(z)+integral_z^1 g'(x)F(x)dx.
This integration-by-parts identity preserves the tail order, including strictness for interior z when g(z)>0. It also makes the full integral strict at z=1/2 if F is strictly positive in the interior and g is nonconstant.

## 2. Arbitrary unique-minimum lengths

Suppose L appears once, and the other k lengths b_i>=L+1. Replace their signs by -sigma, leaving the minimum sign sigma. In t coordinates the resulting difference from the extreme singleton is
    D(t)=(1+sigma*t^L)*prod_i(1-sigma*t^b_i)-(1+sigma*t^N).
On 0<t<1, sigma*D(t) increases when any b_i increases: for sigma=+1 each factor (1-t^b) increases and t^N decreases; for sigma=-1 each factor (1+t^b) decreases and the baseline 1-t^N increases. All factors are positive. Therefore sigma*D(t)>=sigma*D0(t), where all b_i=L+1 and D0 corresponds to the pure model. The inequality is strict everywhere in the interior if any b_i>L+1.

The actual x-polynomial difference is x^N D(t). Hence
    sigma*x^N D(t) >= x^(N-N0)*sigma*(P0-H0).
The multiplier x^(N-N0) is positive and nondecreasing. Section 1 proves the tail comparison, with the full integral strict if any length increased. Restoring any original sign equal to sigma rather than -sigma increases sigma times the product strictly on the interior, so it only strengthens the order.

## 3. Repeated minima and arbitrary singleton sign

If every part equals L, the result follows pointwise from (1+t^L)^m>1+t^(mL) for sigma=+1 and (1-t^L)^m<1-t^(mL) for sigma=-1, m>=2, 0<t<1.

Otherwise keep one distinguished minimum and all minimum factors of sign sigma, set the other signs to -sigma, and merge each additional minimum into one chosen nonminimum factor. For b>L,
    (1+t^L)(1-t^b) > 1-t^(L+b),
    (1-t^L)(1+t^b) < 1+t^(L+b).
These follow by expanding and t^L>t^b (the second also has a negative cross term). The resulting opposite-sign factor has length L+b, so the step can be repeated. The mass N is unchanged, and the resulting signed product has a unique minimum and every remaining length >=L+1. Each step improves sigma times the original difference strictly relative to the new model. Section 2 gives the result and excludes equality when the minimum repeats.

Finally sigma*(H_sigma-H_delta)>=0 pointwise, strictly if delta!=sigma and x<1. Hence the extreme comparison implies the same tail order for either singleton sign. The strictness/equality conditions stated above exhaust every modification: if the full integral vanishes, no modification may have been strict, so sigma=+, exactly one L, every other part L+1 with sign -, and delta=+. Conversely the pure derivative gives equality directly. This proves the theorem.

## 4. Consequences for Desai moments

Use the usual I0=lambda -> integral_0^1 y^epsilon T_lambda(y)dy with F_l(y)=((1+y)/2)^l-(-1)^l((1-y)/2)^l. After maximal common-multiset cancellation, the difference equals twice the x-integral of W(x) times the residual difference, W=(2x-1)^epsilon T_rho(2x-1). Every F_l(y) has nonnegative coefficients and is positive for 0<y<1. For epsilon=1 or rho nonempty W is nonconstant and increasing, so the strict weighted comparison applies. For epsilon=0 and rho empty, W=1, and the equality condition from Sections 1–3 gives L odd and all other lengths L+1. Equal residual sign with the singleton requires the number of even L+1 parts to be even, say 2j. All these pairs indeed have equal I0, independently of any asymptotic or computational conjecture.

There is also a coarsening corollary: if a multiset is obtained from another by a finite sequence of sign-preserving merges of two or more cycles, and every merged block has the same minimum-length parity, each step has the same strict direction in odd total parity. Thus such pairs cannot collide. The new result does not compare arbitrary incomparable residual multisets or settle global odd K=3.

## 5. Evidence

[Lean scalar core](../sims/DesaiSingletonMergeAgent50.lean): six kernel-checked declarations for weak/strict power inequalities and both signed merge inequalities, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Differentiation, integration by parts and the general monotone comparisons above remain analytic, not end-to-end formalized.

[Exact diagnostic](../sims/check_singleton_merge_agent50.py) enumerates 37,298 non-singleton residual populations through N=40; 384,055 exact signed tail/monomial integrals at four rational cutoffs and weights y^d (d=0..3 at zero) PASS, including 27 unweighted ties of which 10 are equal-sign ties. Integer polynomial coefficients and cleared integral denominators only; the general theorem is the analytic proof, not an extrapolation. This is a new bounded-family diagnostic rather than a repeat of the global M<=105 census.

Credit: prior A71 [log-crossing proof](log-crossing-moments-agent71.md) handles singleton/triple with two moments; A50 [large residual ratio](folded-residual-single-moment-agent50.md) handles a different high-R necessary shape. The derivative primitive and tail order remove the entire singleton residual lane. Independent review requested; no count increment.
