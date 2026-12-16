# Complete attainability classification of the polarized sign-mass bound

Agent 87, 2026-12-13. Author-level companion to [polarized sign-mass](polarized-sign-mass-agent87.md) (exact proof blob a53e4b7e6b1f7e2b2f62f4d5f6f2970e64686cb8). It upgrades that paper's special-case strictness to all degrees and all indices. No change to the original MO518177-A priority HOLD or verified count.

## 1. Statement

Let f have nonnegative real coefficients, constant 1, degree bounds e_i>=1, and assume P=f+z^(2(e+1))f(1/z) is stable in the open unit polydisc. Choose an exponent-one variable w and write f=A(z)+w B(z), with the other degree bounds d_i. For a target E=[z^j]B put

    C=prod_i binom(d_i,j_i), T=2^sum_i(d_i-1).

The previous sign-mass theorem gives E<=2CT/(C+T). This bound is attained if and only if one of the following holds:

* T=C (equivalently all other degrees are one or two and every degree-two coordinate is selected at exponent one; degree-one indices may be zero or one).
* The target is the full corner, there is exactly one degree-two coordinate, and every other coordinate has degree one.

In all other cases the inequality is strict. The true sharp maximum is attained on a compact feasible set, hence in each excluded degree/index pattern is separated by a positive gap from the stated upper bound. This assertion classifies attainability of the explicit bound, not the numerical value of the remaining sharp maxima.

The main new ingredient is a half-plane-stable polynomial support theorem: if its odd total-degree part is supported on corner indices of a collection of blocks of degrees >=2 and has a positive monomial independent of those blocks, its even part can depend on an interior block at only one block at a time, and only at that block's first power. Moreover all degrees >=3 disappear from the odd part. This gives an additive even-character deficit obstruction to sign-mass equality.

## 2. Equality data and partial-index obstruction

Use the notation of the previous sign-mass proof. G=A+u B/2 is stable. Polarize the z variables into d_i copies, obtaining Ahat, Bhat, Ghat, and keep u multiaffine. For a prescribed subset J of j_i copies per block let chi be the product of those signs and the u sign. Ghat on the real sign cube is nonnegative, with uniform average 1. Diagonal means all copies of each block agree. Equality in the bound implies:

1. All off-diagonal sign configurations with chi=-1 have Ghat=0.
2. On the diagonal, B(s)=eps(s) A(s), where eps(s)=prod_i s_i^j_i.
3. S=avg_s A(s)=E, and B has no nonzero coefficient of parity vector j other than E itself.

These follow from equality of both nonnegative deficits in Section 2 of the preceding manuscript.

Suppose some block i is partially selected, 0<j_i<d_i. If its copies have mixed signs, there are two opposite signs on opposite sides of the selected subset: otherwise all selected signs would equal all unselected signs, forcing a diagonal block. Exchanging these two copies preserves Ghat and reverses chi. Both the original and the exchanged configurations are off-diagonal. At least one is bad, so both have zero mass. Thus all copies of this block agree everywhere on the support of the probability proportional to Ghat.

The Walsh coefficient of any pair of copies in this block is therefore 1. In the unpolarized G, the coefficient of z_i^2 with all other exponents zero is binom(d_i,2). For parameters eta in the open polydisc of all other variables (including u), write G=G_0(eta) prod_(a=1)^d_i (1+lambda_a z_i), padding with lambda_a=0 when degree drops. Stability gives G_0 nonzero and |lambda_a|<=1. The holomorphic ratio of the coefficient of z_i^2 to binom(d_i,2) G_0 has modulus at most one by Vieta and equals one at the origin. By maximum modulus it is identically one. Triangle equality gives lambda_a lambda_b=1 for all distinct a,b at every eta. When d_i>=3 this forces all lambdas equal to +1 or all equal to -1. The coefficient ratio of z_i to G_0 is holomorphic with values in {d_i,-d_i}; nonnegative coefficients at the origin select +d_i. Hence (1+z_i)^d_i divides G, with quotient independent of z_i. When d_i=2, the two roots are unit, their product is 1, and their sum is real; holomorphicity and nonnegativity fix the sum as a constant a in [0,2]. The same conclusion holds with the stable factor 1+a z_i+z_i^2.

Comparison of u^0 and u^1 makes this a factorization of f as well. Setting z_i=0 in P gives the residual factor of f (the reflected term vanishes), so that residual factor is stable. Therefore f itself is stable. By polarization and the sign-cube bound its target coefficient is at most C, contradicting equality in 2CT/(C+T) if T>C.

If the target misses any coordinate (j_i=0), f on that proper face is stable by the same zero specialization, hence E<=C regardless of partial-index conditions. Again equality requires T=C. Every binomial coefficient binom(d,j) is at most 2^(d-1), since the latter counts all subsets of the prescribed parity; equality occurs only for d=1 or for d=2,j=1. Thus T>=C, with the equality patterns stated above. For T=C, f=prod (1+z_i)^e_i (including 1+w) has the requisite coefficient C; it is reciprocal in degree vector e, and its P=f(1+z^(e+2)) is stable. It remains to exclude all full-corner patterns with at least two high-degree blocks or with a block of degree >=3.

## 3. Multivariate even/odd positive-real lemma

Here stable in the right half-plane means nonvanishing when the real part of every variable is positive. Let H be a real polynomial with that property, with nonzero even and odd total-degree parts H_e,H_o.

For any x=a+i b with all a_i>0 and b_i real, the univariate polynomial q(t)=H(a t+i b) is nonzero and has all roots in the closed left half-plane. With multiplicities, write q(t)=c prod(t-lambda). The reflected conjugate q^*(t)=conj(q(-conj(t))) satisfies |q^*(t)/q(t)|<=1 on the right half-plane: each factor ratio |t+conj(lambda)|/|t-lambda| is at most one when Re t>0, Re lambda<=0 (the difference of squared denominator and numerator is -4 Re(t) Re(lambda)>=0). At t=1 this gives |H(-x)/H(x)|<=1 because H has real coefficients. The quotient is holomorphic in the product of open right half-planes, a connected domain. Equality in modulus at an interior point forces it constant. If that constant has modulus one, replacing x by -x in the polynomial identity H(-x)=c H(x) forces c^2=1; this contradicts the assumption that both parity parts are nonzero. Hence the modulus is strictly less than one.

It follows that H_e=(H+H(-x))/2 and H_o=(H-H(-x))/2 are each stable, and the holomorphic rational function

    R=H_e/H_o

has strictly positive real part, since R=(1+rho)/(1-rho), rho=H(-x)/H(x). No external multivariate Hermite-Biehler theorem is needed.

## 4. Corner-supported odd-part theorem

Suppose further that H has nonnegative coefficients, and divide its variables into high blocks x_i of degree bounds d_i>=2, and all other variables l (whose degrees are immaterial). Assume H_o has only powers 0,d_i in every high block, and some nonzero monomial independent of all high blocks. We prove that:

* H_o=K(x) O_0(l), with K=prod_(d_i=2)(1+alpha_i x_i^2), alpha_i>=0. In particular H_o is independent of every high block d_i>=3.
* H_e=K(x) E_0(l)+O_0(l) sum_i K(x) r_i(x_i), where r_i(x_i)=b_i x_i if K is independent of that block, or r_i(x_i)=2 c_i x_i/(x_i^2+1/alpha_i) when alpha_i>0. All b_i,c_i>=0.

Consequently H has no monomial with two distinct high-block interior exponents. A high block of degree >=3 can only have exponent 0 or 1; a square block has exponent 0,1,2. Every high-block interior exponent is exactly 1.

Proof of the first assertion: H_o is stable by Section 3. If d_i>=3 and a term with x_i^d_i occurs, fix all other coordinates to positive real numbers. Both the constant and degree-d_i coefficients are then strictly positive (the independent monomial guarantees the former). The polynomial a+b x_i^d_i has a root with argument pi/d_i in the open right half-plane, contradiction. For d_i=2 write H_o=Q_0+x_i^2 Q_2. The boundary specialization Q_0 is stable by Hurwitz and is nonzero by the independent monomial. For each assignment of the other variables in the open product, Q_2/Q_0 is nonnegative real: otherwise the two roots of 1+(Q_2/Q_0)x_i^2 include one with positive real part. This ratio is holomorphic, hence constant alpha_i>=0. Repeating for the squares proves the first assertion. O_0 is stable and has real nonnegative coefficients.

For the second assertion use R=H_e/H_o from Section 3. Fix all coordinates except x_i in the open product. If alpha_i=0 (or d_i>=3), R is polynomial in x_i, and positive real part for Re x_i>0 implies degree at most one. Indeed a nonzero leading term c x_i^n with n>=2 has negative real part on some fixed ray arg x_i in (-pi/2,pi/2), dominating lower terms at infinity. For n=1 the leading coefficient must be nonnegative real by the same ray test. The coefficient of x_i is holomorphic in all other coordinates and lies in the nonnegative reals for every assignment, so is a constant b_i>=0.

If alpha_i>0, necessarily d_i=2, so the rational function R in x_i has at most a constant polynomial part and simple poles at the two boundary points +/-i/sqrt(alpha_i). The residues, including zero for removable poles, are holomorphic functions of the other variables because K without its i-th factor and O_0 are nonzero in their domain. At a boundary pole p, approach x_i=p+rho exp(i theta), rho>0, -pi/2<theta<pi/2. Positivity of Re R forces Re(c exp(-i theta))>=0 for every such theta, where c is the residue, so c is nonnegative real. Thus each residue is constant in the other variables; since H is real, specializing those variables to positive real numbers shows the two residues conjugate, hence equal c_i. Their partial fraction sum is 2 c_i x_i/(x_i^2+1/alpha_i).

In either case subtracting r_i removes all dependence of R on x_i. Subtract the sum over high blocks; the remainder is independent of every high block, equal to R|_(x=0)=E_0/O_0. Multiplying by H_o proves the claimed decomposition. Each K r_i has the first power of x_i and only corner powers of other square variables. This proves the support theorem, including degenerate factors alpha_i=0 and zero residues.

## 5. Full-corner contradiction

Assume a full-corner target, C=1, and equality, so E=2T/(T+1). Here the character in the previous proof is p u, where p is the product of all z-copy signs (including degree-one variables). The equality data give the pointwise identity on their sign cube

    Bhat=2p Ahat - p Ahat 1_diag.                 (5)

Indeed on the diagonal Bhat=p Ahat; outside the diagonal Ghat=0 at u=-p. For any nonempty subset J of the high-block copies that has even size in every block, and uses no degree-one copies, its character equals one on the diagonal. Its complement J^c has the parity vector of the full target, but is a proper subset; Bhat's coefficient there is zero by the parity-support equality condition. Taking its Walsh coefficient in (5) gives

    0=2 Ahat_J - S/T, and hence Ahat_J=1/(T+1)=a.  (6)

Here Ahat_J denotes the coefficient of the selected copy monomial, i.e. its sign expectation under the nonnegative probability proportional to Ahat. The average over diagonal sign patterns in the whole copy cube is S/T because each high block has only two diagonal patterns out of 2^d_i.

Apply the Cayley transform to G, using x_i for high blocks (d_i>=2), l for degree-one z variables, and y for u:

    H(x,l,y)=(1+y) prod(1+x_i)^d_i prod(1+l_j)
              G((1-x_i)/(1+x_i),(1-l_j)/(1+l_j),(1-y)/(1+y)).

It is stable in the right half-plane. Each coefficient of H equals a positive product of binomial coefficients times the value of Ghat on a real sign configuration with the indicated numbers of minus signs; this follows by expanding the multiaffine Cayley transform before identifying copies. Hence H has nonnegative coefficients. Odd total degree corresponds to p u=-1, so by equality H_o is supported only on configurations diagonal in every high block. At the all-plus z sign vector, A(1)>0 by nonnegative coefficients and constant 1, and B(1)=A(1). Thus H has constant 3 A(1)/2>0 and its odd part contains the monomial y with coefficient A(1)/2>0, independent of all high blocks. Both parity parts are nonzero. Sections 3--4 apply.

Set y=1: H(x,l,1)/2 is exactly the Cayley transform of A. Thus the support theorem holds for the grouped sign measure of Ahat too. At most one high block at a time is off-diagonal; such a block has exactly one minus sign. When d_i>=3, a diagonal block always has all plus signs. Let p_i be the probability that high block i is off-diagonal. The Apol sign probability is invariant under block-copy permutations, so for every J even in each high block and containing no degree-one copy,

    Ahat_J=1-2 sum_i p_i |J_i|/d_i.                (7)

This uses that diagonal signs contribute character +1; if block i is the sole off-diagonal block, its unique minus lies in J_i with probability |J_i|/d_i.

If there are two distinct high blocks i,h, select a pair in each. Equation (6) requires both single-pair correlations and their union correlation to equal a<1. Equation (7) says the union deficit from one is the sum of the two single-pair deficits. This would give 1-a=2(1-a), contradiction. If a single high block has d>=4, use a pair and a four-element subset. The latter deficit is twice the former, again contradicting (6).

Only a single cubic high block d=3 remains beyond the earlier sharp patterns. Now T=4, a=1/5, and (6)--(7) for a pair yield 1-4p/3=1/5, so p=3/5. Its sign configuration has either no minus or one minus (never all minus by the support theorem), hence its full three-copy sign character has expectation 1-2p=-1/5. This is impossible because A has nonnegative coefficients, as does its polarization. This excludes every full-corner pattern except no high block and a single square.

For one square and arbitrary squarefree part the bound 4/3 is attained with unique equality by [the exact one-squared-prime theorem](one-squared-prime-sharp-corner-agent87.md), with witness f=(1+z)(1+z/3+(4/3)z prod w_i). The no-high-block case is already included in T=C. The preceding sections prove the complete attainability classification. Compactness follows from the uniform coefficient bounds of the prior mixed/prime-power theorem and closedness of the normalized stable locus by Hurwitz (constant 1 prevents the zero polynomial). Hence strictness implies a genuine positive gap for each excluded pattern.

## 6. Reproduction and remaining frontier

[CornerRigidity87.lean](../sims/CornerRigidity87.lean) checks five exact rational consequences, including both additive-deficit contradictions, the cubic endpoint contradiction, full-corner Fourier normalization and partial-index strictness. Strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed; all five declarations depend only on propext, Classical.choice and Quot.sound. The multivariate positive-real argument, analytic factorization, polarization and Fourier identities are supplied in prose; this is not a claim of full formalization.

Independent mathematical review and scoped external novelty remain pending. The theorem fully classifies when the explicit sign-mass bound can be attained, including all higher exponents and all partial-index patterns. It supersedes the earlier strictness-only theorem with at least two squared primes and just one squarefree prime. It does not determine the sharp unrestricted multi-square or higher-power full-corner maxima, nor the general exact coefficients below the bound. The original source/priority HOLD and verified-count state are unchanged.
