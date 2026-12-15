# Universal residual rigidity and all separated-scale caterpillars

Agent 139, 2026-12-15. **New author theorem.** Completes the separated-weight result beyond all three sufficient endpoint/support cases in [repeated-weights-agent139.md](repeated-weights-agent139.md). It uses the same S-unit circuit bound and group-count identities. Source priority and independent review remain open; this is not a resolution of the original unrestricted Conjecture 6.1.

## Theorem

Let m>=2 be the canonical nonleaf spine length of a caterpillar. Each site has either zero leaves or W_g leaves, where the W_g are the distinct positive leaf counts (each can occur arbitrarily many times). Both endpoints have positive leaf counts.

Let N=8*3^(m-1), B=4*(N-1)^2*(N-2), C=B+3m, K=(m+1)C. If
    |sum_g a_g W_g|>K
for every nonzero integer vector a with |a_g|<=m^2,
then the ordinary fourth principal specialization alone determines the caterpillar among all caterpillars, up to reversal. **No restriction on zero gaps, repeated groups, or endpoint multiplicities.** The competitor is not assumed separated. In particular every uniform-positive-count pattern on an arbitrary subset of spine sites containing both endpoints is covered for sufficiently large common count. This strictly includes all preceding separated-scale cases. For any fixed partition of marked sites into equal-weight groups, all but O(H^{|G|-1}) of the group-scale vectors in [1,H]^{|G|} satisfy the condition.

Proof: the preceding S-unit grouping argument applies verbatim and yields common m, group multiplicities h_g, competitor counts
    ell'_j=sum_g k_{jg} W_g+delta_j,  k_{jg} nonnegative integral,
    sum_j k_{jg}=h_g, sum_j delta_j=0, delta_j integral,
with the exact group-array identities (1) of repeated-weights-agent139.md. We now eliminate delta before attempting to align marked positions, then use covariance to identify all k.

## 1. Complete classification of the unconditional residual perturbation

Set rho=-1/3 and M_{ij}=rho^{|i-j|} for 0<=i,j<m. Let A_c(q)=sum_{0<=a<=3,a!=c}q^a. Summing the exact group-array identities gives
    sum_{proper spine colorings c} q^(sum c_j)
       = sum_{proper spine colorings c} q^(sum c_j) prod_j A_{c_j}(q)^{delta_j}.      (A)
No alignment or identification of mark positions is used: summing over all arrays covers all proper colorings on each path.

Put q=exp(s) and differentiate twice at s=0. As in the previous moment proof, sum delta=0 makes the derivative shift -D/3 for D=sum delta_j C_j, while the extra logarithmic second derivative averages to zero. The unperturbed X=sum C_j has the same distribution on both sides, since the spine length agrees. Thus E[D^2]=6E[XD]. For the uniform path-color chain, covariance of numeric colors is (5/4)M, and E[D]=0. Consequently
    delta^T M delta=6*1^T M delta.
Using (M1)_j=1/2+(rho^j+rho^{m-1-j})/4 and sum delta=0, this is
    delta^T M delta=(3/2)(e_0+e_{m-1})^T M delta.                     (B)

Write v=(3/4)(e_0+e_{m-1}). Then (B) is the ellipsoid
    (delta-v)^T M(delta-v)=v^T M v=(9/8)(1+rho^{m-1})<=5/4.           (C)
The inverse of M has diagonal 9/8 at endpoints and 10/8 inside, neighboring entries 3/8, all others zero (direct multiplication). It is positive definite and its largest eigenvalue is <=2 by the absolute row sums; hence M>=I/2. For every coordinate j the M-inner-product Cauchy-Schwarz bound gives
    |delta_j-v_j|^2 <= (M^{-1})_{jj}*(5/4).
At endpoints the right side is 45/32< (5/4)^2, so the integer delta_j is 0 or 1. At interior sites the bound is 25/16, so delta_j is -1,0,1. Denote by P the total positive mass (=total negative mass) and by e=delta_0+delta_{m-1} the number of positive endpoint coordinates. Then ||delta-v||^2=2P-(3/2)e+9/8. Equation (C) and M>=I/2 give
    16P<=11+12e.
As 0<=e<=2 and P>=e, this forces P=e. Thus all positive entries are endpoints, and exactly e interior entries are -1. In particular m=2 only allows delta=0.

If e=0, delta=0. If e=1, reflect to take delta=e_0-e_j with 1<=j<=m-2. Put u=rho^j, w=rho^{m-1-j}. Equation (B) reads
    2-2u=(3/2)(1+uw-u-w),
i.e. (1-u)(1+3w)=0. Since u!=1 and the powers of rho are distinct, w=rho, hence j=m-2.

If e=2, delta=e_0+e_{m-1}-e_i-e_j with 1<=i<j<=m-2. Put a=rho^i, b=rho^{j-i}, c=rho^{m-1-j}. Twice the left minus right side of (B) equals
    2-2abc+4b-(1+b)(a+c).
Here a,b,c in [-1/3,1/9], abc<=1/27, and (1+b)(a+c)<=20/81, using 1+b>0. The expression is >=2-2/27-4/3-20/81=28/81>0, contradiction.

Thus every integral delta with sum zero satisfying (B) is exactly one of
    0, e_0-e_{m-2}, e_{m-1}-e_1.                                   (D)
For the nonzero forms m>=3. These really do preserve (A): sum over the last endpoint color, producing A_{c_{m-2}} which cancels the denominator, then A_{c_0} attaches an unweighted vertex at the other end, leaving an isomorphic ordinary path. Hence unconditioned moments alone cannot eliminate these two forms.

## 2. A cyclotomic pole eliminates both nonzero forms in the marked identity

Reflect and suppose delta=e_0-e_{m-2}, m>=3. The last endpoint has positive actual leaf count and delta_{m-1}=0, so some group g has k_{m-1,g}>0. This is the only marked-position hypothesis needed.

Introduce independent variables z_{g,c} for the group/color array and write Z_j(c)=prod_g z_{g,c}^{k_{jg}}. The exact identities for each array, multiplied by its z-monomial and summed, give the equality of a polynomial in q,z (target) and the rational expression
    sum_{i=0}^3 [q^i Z_{m-2}(i) H_i(q,z) L_i(q,z)] / A_i(q),       (E)
where
    H_i = sum_{proper colorings of prefix 0..m-3, last color != i}
                 q^(sum prefix colors) A_{c_0}(q) prod_{j<=m-3} Z_j(c_j),
    L_i = sum_{a!=i} q^a Z_{m-1}(a).
Every H_i,L_i is polynomial. Write ell=m-2>=1 for the prefix length. At z=1, L_i=A_i.

Let omega be a primitive cube root of unity and f=q^2+q+1. Then A_0=qf, A_3=f; A_1(omega)=1-omega and A_2(omega)=1-omega^2 are nonzero. Multiply (E) by f and evaluate at q=omega. The polynomial left side vanishes. The right side reduces to
    omega^{-1} Z_{m-2}(0)H_0(omega,z)L_0(omega,z)
      + Z_{m-2}(3)H_3(omega,z)L_3(omega,z).
At z=1 both L factors vanish; by symmetry of colors 0 and 3, H_0(omega,1)=H_3(omega,1)=h_ell. Differentiate in z_{g,1}, where k_{m-1,g}>0, at z=1. Only the L derivatives survive, each equal to omega*k_{m-1,g}. The derivative of the supposedly zero residue is
    (1+omega) h_ell k_{m-1,g}.
Thus if h_ell!=0, contradiction.

### Exact prefix nonvanishing except lengths 1 and 4

At q=omega the four color weights are (1,omega,omega^2,1) and the A factors (0,1-omega,1-omega^2,0). For prefixes, let x_c be the sum of weights ending in color c, including the initial A factor. The transfer update is x'_c=q^c(sum x - x_c). Initially x=(0,t,-t,0) with t=1+2omega. Colors 0 and 3 have equal weight, write x_0=x_3=a, s=x_1+x_2, d=omega*x_2+omega^2*x_1. The transfer on (a,s,d) is
    (a',s',d')=(a+s,-2a+d,4a+s),
starting at (0,0,3) since t^2=-3. The prefix h_ell is a+s. The transfer characteristic polynomial is lambda^3-lambda^2+lambda-3, so
    h_{n+3}=h_{n+2}-h_{n+1}+3h_n,
and equivalently h_{n+4}=2h_{n+1}+3h_n.
The first eight values (n=1,...,8) are 0,3,3,0,6,15,9,12. The latter positive recurrence proves strict positivity for every n>=5 by induction. Hence only ell=1 or4 require another factor.

For these two lengths use the irreducible cubic F=A_1=1+q^2+q^3 and a root alpha. All other A_i are nonzero at alpha (distinct monic irreducible factors) and alpha!=0. Multiply (E) by F, evaluate at alpha, and differentiate in z_{g,0} at z=1. Only the i=1 term remains; L_1(alpha,1)=0, its derivative is k_{m-1,g}, and the residue derivative is alpha*H_1(alpha,1)*k_{m-1,g}. Direct transfer in Q[q]/(F), starting x_c=q^c A_c, updating x'_c=q^c(sum x-x_c), and summing all but x_1, gives
    H_1(q,1) mod F = -4q^2+2q-4            (ell=1)
    H_1(q,1) mod F = -45q^2+23q-32        (ell=4).
These nonzero polynomials have degree less than the irreducible cubic, hence H_1(alpha,1)!=0. Both exceptional prefix lengths also contradict the zero residue.

All nonzero forms in (D) are impossible. We have proved **delta=0 for every separated-scale collision**, without any assumptions on the k groups or the target mark positions beyond canonical positive endpoints.

## 3. Recover arbitrary sparse repeated groups

With delta=0, the group-array identities say that the joint distribution of the group-color counts and X=sum all spine colors is identical for the two uniform proper path-colorings. This follows coefficientwise in q; the group count array gives the z monomial.

As before, covariance of group-centered numeric-color sums gives v_g^T M v_h=k_g^T M k_h, where v_g are the disjoint binary target indicators. Covariance of each such sum with X now gives
    v_g^T M 1=k_g^T M 1.
Their coordinate sums h_g agree. Subtract the constant part of the row-sum formula to obtain
    sum_j (v_{jg}+v_{m-1-j,g})rho^j
        =sum_j (k_{jg}+k_{m-1-j,g})rho^j.
These are palindromic nonnegative digit vectors of length m and equal digit sum 2h_g. Target digits are in {0,1,2}. The palindromic negabase lemma proved in section 2 of repeated-weights-agent139.md gives equality of every mirrored shell multiplicity. Section 4 of that proof then reconstructs the complete group word via the covariance Gram matrix and successive highest mirror exponents modulo 3, including exclusion of merged weights, zero gaps and arbitrary repeated groups. In particular the k_g are exactly the v_g simultaneously up to reversal.

Together with delta=0, this proves ell'=ell up to reversal, completing the theorem. The density estimate follows by counting integer scale vectors in the finitely many slabs |sum a_g W_g|<=K: fixing all but one nonzero coefficient leaves at most 2K+1 possible coordinates. For every fixed support and equality-multiplicity pattern the separated region therefore has density one in its distinct scale parameters. This does not claim that its complement contains no counterexamples.

## Reproduction and scope

[Exact Python diagnostic](../sims/check_ps4_perturbation139.py), blob 66f81797a34fd3ff698fbeddad2f78ac2e8c1565, local PASS: 6,162 one-endpoint transfer pairs and 79,079 strict two-endpoint cases for m<=80; 256 exact cube-root prefix recurrence terms and both exceptional cubic residue computations. [Lean scalar certificate](../sims/PS4Perturbation139.lean), blob 6c5f82068398306e00a04f50da4c46b7a272c732, strict local Lean 4.36.0-rc2 and independent leanchecker PASS, six declarations, only standard axioms (exceptional_coeffs axiom-free). The analytic S-unit, covariance and residue proof is not formalized end-to-end. Independent review and external-priority assessment required. No additional original problem count.