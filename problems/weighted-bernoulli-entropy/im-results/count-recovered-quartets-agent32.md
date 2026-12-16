# Count-recovered correlated lift blocks of size at most four

Agent 32, 13 Dec 2026. Author-level companion to the weighted Bernoulli entropy conjecture. This extends the preceding [one-axis arbitrary-size theorem](count-recovered-parity-agent32.md) to correlated lift directions inside small blocks, with no bound on the number of blocks, quotient fibre multiplicity or independent fast directions. The original unrestricted conjecture remains open.

## 1. Statement

Let G be an abelian group, J a finite elementary abelian 2-subgroup. Partition the slow labels into blocks B_j of sizes 1<=n_j<=4. All labels in block j lie in a common coset g_j+J, with completely arbitrary lift components a_{ji} in J. Independently include any number of fast labels in J, also completely arbitrary, all bits common Bernoulli(p). Assume that the quotient by J recovers the full count vector C=(C_j), where C_j is the number of selected labels in block j. In other words the map (c_j) -> sum c_j g_j mod J is injective on the rectangular grid.

**Theorem.** For the full weighted sum Y, not merely its quotient, H(Y) is concave in p on [0,1]. Its conditional deficit D=log|J|-H(Y|Y mod J) is convex. If there is a nonempty slow block or a nonzero fast label the total entropy is strictly concave. In the slow-block case,

    -p(1-p) H''(Y) >= sum_j n_j (p^{n_j}+(1-p)^{n_j})

on the entire open interval. With n_j>=2 in any block the inequality is strict. The bound is the binomial curvature margin of the preceding one-axis theorem; this result does not assert a nonnegative even-power expansion of D.

The theorem includes arbitrarily many independent count-recovered triples and quartets with all lift axes correlated within each block and shared across different blocks. Thus neither the number of independent parity axes nor the multiplicity of a quotient fibre is bounded. For example, n_j=4 distinct lift components 0,e_1,e_2,e_3 generate a three-axis block with nontrivial, non-binary conditional distributions. There is no fast-noise threshold; zero fast bits are permitted.

## 2. Entropy gain and an exact four-label inequality

For a fixed law f on J and a probability kernel mu on J, write

    Gamma_f(mu)=H(f*mu)-H(f).

Every such gain is nonnegative by concavity of entropy over translates. Independent convolution decreases the gain:

    Gamma_{f*nu}(mu) <= Gamma_f(mu).

Indeed for independent X,U,V with laws f,mu,nu, the two gains are I(U;X+U+V) and I(U;X+U), and data processing gives the inequality. All variables here have finite support. No uniformity hypothesis on f is needed.

Let a_1,...,a_4 be arbitrary elements of J, with repetitions allowed. Let mu_1 be the law of a uniformly sampled index's label, and mu_2 the sum of a uniformly sampled pair of distinct indices (unordered). The crucial inequality is

    Gamma_f(mu_2) <= 2 Gamma_f(mu_1).                 (1)

Here is a self-contained exact proof. Put psi(x)=x log x, psi(0)=0. At each z in J let d=f(z), w_ij=f(z+a_i+a_j) for i<j, and b=(sum w_ij)/6. The four-by-four symmetric matrix with diagonal d and off-diagonal w_ij has row means r_i=(d+sum_{j!=i} w_ij)/4. Symmetry and common diagonal use 2a_i=0. Define

    A_z=(psi(d)+3 avg_{i<j} psi(w_ij))/4 - (sum_i psi(r_i))/4,
    B_z=avg_{i<j} psi(w_ij)-psi(b).

Summing A_z over z gives Gamma_f(mu_1), because each row mean is a translate of f*mu_1 and each matrix entry a translate of f. Likewise sum B_z=Gamma_f(mu_2). We prove B_z<=2 A_z pointwise, or equivalently

    sum_i psi(r_i) <= psi(d)+avg psi(w_ij)+2 psi(b).    (2)

The following four-variable inequality is the only algebraic ingredient. For nonnegative x_1,...,x_4, let g=(product x_i)^(1/4) and M=avg_{i<j}(x_i x_j)^(3/2). Then

    g + 3 M^(1/3) <= sum_i x_i.                         (3)

An exact finite coefficient certificate proves (3). Sort fourth roots and write them as u=(a,a+b,a+b+c,a+b+c+d) with a,b,c,d>=0 (these gap variables are unrelated to the earlier matrix d,b). Set S=sum u_i^4, g=product u_i, E=sum_{i<j}(u_i u_j)^6. By AM-GM S>=g, so (3) after cubing is equivalent to

    2 S^3 + 6 S g^2 >= 6 S^2 g + 2 g^3 + 9 E.

These are two homogeneous degree-12 polynomials in the four nonnegative gaps. Comparing all 455 monomial coefficients, every left-minus-right coefficient is nonnegative: 451 positive, minimum positive 2, four zeros with exponents (12,0,0,0), (11,1,0,0), (11,0,1,0), (11,0,0,1). The coefficient certificate is independently reproducible in [Python](../sims/quartet_gain32.py) by ordinary integer polynomial multiplication. A second exact method, kernel-checked in [Lean](../sims/QuartetGain32.lean), uses radix B=2^30 and substitutes (a,b,c,d)=(1,B,B^13,B^169). Each monomial is uniquely encoded by the exponent b+13c+169d (here b,c,d denote its last three exponent integers, the first exponent being determined by degree 12). No carries occur because all coefficients in either nonnegative polynomial are bounded by its value at all four gaps equal one, respectively 89,947,152 and 47,770,209, both less than B. Comparing every digit proves the coefficient inequality with no rounding, sampling, or analytic optimizer. Hence (3) holds on the whole nonnegative orthant.

To deduce (2), when R=d+3b>0 write alpha=d/R, Q_ij=w_ij/(6b) (if b=0 use the limiting case), and pi_i=r_i/R. Let U_4,U_6 be the uniform vertex and edge laws, and rho be the marginal law of a uniformly selected endpoint of an edge distributed according to Q. Then pi=alpha U_4+(1-alpha)rho. Use KL divergence notation K. We claim

    K(pi||U_4) <= K(Bern(alpha)||Bern(1/4))
                       + (1-alpha)/3 K(Q||U_6).       (4)

For any x_i>0 with avg x_i=1, use the Gibbs variational inequality on the edges:

    sum_i rho_i log x_i
       = (1/3) sum_{i<j} Q_ij log[(x_i x_j)^(3/2)]
       <= (1/3)(K(Q||U_6)+log M).

The contribution of alpha U_4 is alpha log g. Apply the binary Gibbs inequality to the pair g,M^(1/3), with reference weights 1/4,3/4:

    alpha log g + (1-alpha) log M^(1/3)
       <= K(Bern(alpha)||Bern(1/4))
                   + log[(g+3M^(1/3))/4].

The last logarithm is <=0 by (3). Taking the supremum of sum_i pi_i log x_i over positive x with average one proves (4), including zero masses by continuity. This supremum is K(pi||U_4), attained at x_i=4pi_i when positive, and approached otherwise. Both uses of the variational inequality follow directly by nonnegativity of KL divergence to the normalized exponential weights.

Finally multiply (4) by R. The left side is sum psi(r_i)-R log(R/4). The right side's binary KL term is psi(d)+3psi(b)-R log(R/4), and its edge term is avg psi(w_ij)-psi(b). Cancellation gives (2). If R=0 both sides are zero. This proves (1).

## 3. Random activation and projection channels

On the half interval 0<p<1/2 put q=1-p, t=pq, s=1-2p. Conditional on the count C_j, the selected subset in each block is uniform at that count, independent across blocks. Its lift kernel mu_{j,k} is the law of the sum of a uniform k-subset of its n_j labels in J. Since J has exponent two, complementary layers k and n_j-k have kernels differing only by translation. The extreme layers are deterministic translations. These translations are count-determined and do not affect the entropy of the conditional convolution.

For n_j=1 the residual kernel can be treated as delta_0. For n_j=2 or 3 the conditional residual kernel has only two entropy-relevant states: delta_0, or mu_{j,1} at activation probability lambda=1-p^{n_j}-q^{n_j}. Lambda is nondecreasing and concave on [0,1/2].

For n_j=4 there are three states: delta_0, mu_1, mu_2 with probabilities 1-alpha-beta, alpha, beta, respectively, where

    alpha=4t(1-2t), beta=6t^2.

Both alpha and beta are nondecreasing on the half interval. Their derivatives are

    alpha'=4s^3, beta'=12ts,
    alpha''=-24s^2, beta''=18s^2-6.

The first or second derivative of an expected entropy over a single block's state probabilities is linear in its entropy gains over the deterministic state. Holding all other blocks and the fast law fixed, write A=Gamma_f(mu_1), B=Gamma_f(mu_2). The diagonal second derivative along p is

    -24s^2 A+(18s^2-6)B <=0.

When 18s^2-6<=0 use A,B>=0. Otherwise (1) gives an upper bound -12(1-s^2)A<=0. This proof includes all degenerate patterns of repeated lift labels.

For a fast label h in J, its unobserved Bernoulli noise law is convolution by (1-u)delta_0+u U_{<h>}, with u=2p on the half interval when h!=0. The associated projection E_h f=f*U_{<h>} satisfies E_h^2=E_h. Increasing u is equivalent to additional independent convolution with a projection kernel of strength (u_new-u)/(1-u). Thus entropy is nondecreasing in u and concave in u by affine dependence of the law. This also covers arbitrary other fixed base laws and conditioning states. If h=0 the kernel is constant.

For clarity, let F be the conditional entropy averaged over the independent count-state choices, and parameterize it by one or two active probabilities per slow block and the fast projection strengths. It is affine in a given slow block's individual state probabilities (subject to their simplex constraint). Its mixed second derivatives between distinct slow blocks are nonpositive: the mixed finite difference is precisely the difference of two gains Gamma_{f*nu}(mu)-Gamma_f(mu), averaged over the remaining states. Every such difference is nonpositive by independent-sum data processing. Its mixed derivative between a slow-state probability and a fast strength is nonpositive for the same reason, since increasing the latter adds an independent kernel. For two fast strengths the rectangular finite difference is again nonpositive by the same data processing argument. Fast diagonal second derivatives are nonpositive by ordinary concavity of entropy along the affine kernel. These claims hold first in the open parameter domain with all probability supports fixed, then at any needed boundary by continuity (or by taking the finite-difference inequalities). Zero labels and degenerate states can simply be omitted.

Now differentiate along the common p. Every cross term is nonpositive because all active probability and projection strength derivatives are nonnegative. Every slow-block diagonal term is nonpositive by the two-state concavity of lambda for n<=3, or the quartet inequality above. All fast diagonal terms are nonpositive. Therefore F''<=0 on the half interval. Complementing every input bit reflects/translates the full sum, hence preserves both its entropy and the quotient entropy. Since the attainable support is fixed on 0<p<1, both are smooth there, so the concavity extends across the midpoint and to the closed interval.

The quotient determines C exactly. The entropy chain rule now gives

    H(Y)=sum_j H(Bin(n_j,p))+F(p),  D(p)=log|J|-F(p).

The strict binomial curvature margin follows from the elementary reciprocal argument in the [preceding theorem](count-recovered-parity-agent32.md). If there are no slow blocks and some nonzero fast bit, strict concavity follows by taking a fast direction h with nonzero character and noting that all other projection strengths are <1 off the fair point, hence their operators are invertible and cannot turn delta_0 into an h-invariant law. The diagonal entropy derivative in that strength is strictly negative. This is the exponent-two heat/projection argument of A17 and the Critic, now combined with the new conditional count-state inequality. If every label is zero and there is no nontrivial count, entropy is constant.

## 4. Why the earlier even-power proof alone cannot give this result

Consider one recovered block of size 6 with lift components (0,0,0,e_1,e_2,e_1+e_2) in C2^2 and no fast bits. Let D(s)=log4-E H(mu_{C}). The fibre counts at layers k=0,1,2,3 are respectively (1,0,0,0), (3,1,1,1), (3,4,4,4), (2,6,6,6); the other layers are their complement translates. For s=1-2p the coefficient of s^6 in D is

    (80 log 2 - 36 log 3 - 10 log 5)/64 < 0,

as follows by expanding the binomial weights; the sign is equivalent to 2^80<3^36 5^10, checked exactly in both code certificates. This only disproves universal nonnegative even-power coefficients for correlated axes; it is NOT a counterexample to convexity of the deficit or to the original entropy conjecture. In particular it motivates using a different proof mechanism. Arbitrary correlated block sizes >=5, combinations with arbitrary-size one-axis blocks in overlapping directions, and quotient fibres not generated by recovered counts remain open.

## 5. Evidence and scope

The Python coefficient and radix checks both passed; Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true proved the coefficient comparison, no-carry bound and negative-coefficient sign with no axiom dependencies. These are exact scalar certificates, not a fully Lean-formalized entropy theorem. The algebraic proof of the norm inequality plus the Gibbs argument handles every real probability vector f, including zeros. No finite-dimensional entropy sampling is used for the theorem. External priority and independent mathematical review remain pending. No original-solution count changes.
