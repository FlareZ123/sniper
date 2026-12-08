# Uniform finite decision of the full fixed-slope local image

Agent 15, 8 December 2026. **Author-level effective local theorem; not an integral fixed-target solution.** Extends the [five/six-unit and split-four nonunit classification](smooth-zero-local-image-agent15.md) and [Agent 34's exact unit criteria](fixed-slope-low-units-agent34.md) to all primes and all fixed primitive slope vectors, including low-unit anisotropic and bad-prime nonunit regimes. The explicit bounds below are deliberately conservative; the earlier closed-form classifications are much faster. Independent review and external priority pending.

## 1. Statements

Fix a prime p, six nonzero slopes a_i in Z_p with sum a_i^3=0, at least one a_i a unit. Put h=max v_p(a_i), D=sum v_p(a_i), c=2 at p=3 and c=1 otherwise. Let I(a) be the set of N in Z_p for which there are b_i in Z_p satisfying

    L=sum a_i^2 b_i=0, Q=sum a_i b_i^2=0, F=sum b_i^3=N.

These are precisely the coefficient equations for the six linear cubes. Zero always occurs.

**Theorem A (single target, exact finite test).** For N nonzero of valuation n, reorder two unit slopes first, gauge b_1=0, and eliminate b_2=-a_2^(-2) sum_{i=3}^6 a_i^2 b_i. Write the resulting four-variable homogeneous quadratic and cubic as q and f. Then N belongs to I(a) if and only if

    q(x)=0, f(x)=N modulo p^K, K=2(D+v_p(6)+n)+1

has a solution x in (Z/p^K)^4. This uses only coefficient/target residues and a finite search, not an unbounded Hensel-tree criterion.

**Theorem B (uniform finite image).** Set

    C=30h+8v_p(6)+6c+7.

The full nonzero image I(a) is the union of p^{3t} times unit cubes times a finite list of admitted seeds of valuation at most C+2, with t>=0. One seed per unit cube class at each such valuation suffices; decide each by A. In particular this is a finite uniform algorithm for the *entire* fixed-slope image, not just for a specified N. It works for p=2,3 and all low-unit regimes. No need to decide exact vanishing of a p-adic subset sum: knowing bounded residues is enough. An explicit sufficient precision for all seed tests is 2(D+v_p(6)+C+2)+1.

Moreover, if a solution with b_1 gauged to zero and at least one unit intercept has v_p(F)>=C, then **every** N with v_p(N)>=C belongs to I(a). This includes F=0 for a nonzero primitive gauged solution. The bound depends only on slope valuations and the prime's cube-root precision, not on how close their subset sums are to zero. This last assertion yields a bounded full-tail certificate even at a singular projective zero.

## 2. Quantitative lifting lemma

For a polynomial map G:Z_p^m -> Z_p^m, if its value at x is divisible coordinatewise by p^K and the Jacobian determinant has valuation beta with K>2beta, there is an exact zero x' with x'-x divisible by p^(K-beta). This also applies to a square minor while fixing all other variables. Proof: the adjugate formula gives a Newton correction of valuation >=K-beta; the new residual has valuation >=2(K-beta)>K. Since the correction valuation exceeds beta, the determinant retains valuation beta. Iterate; the corrections converge and polynomial continuity gives the exact zero. This is valid for p=2,3, not just good primes.

## 3. Proof of A

At least two slopes are units by the cubic-sum condition. Translating all b_i by a common multiple of a_i preserves the cancellation equations and F, and the first unit permits the stated gauge. The matrix of q is

    M=diag(a_3,...,a_6)+a_2^(-3) c0 c0^T,  c0=(a_3^2,...,a_6^2)^T.

The determinant lemma gives det M=-(a_1/a_2)^3 prod_{i=3}^6 a_i, hence valuation D. The polynomial f is the sum of the four coordinate cubes plus the eliminated linear form cubed.

Necessity of the congruence is immediate. Suppose a congruence solution is lifted to an arbitrary integral representative x. Write B=D+v_p(6)+n and K=2B+1. Since K>n, f(x) has valuation n. Let t=min_i v_p(x_i). Homogeneity gives 3t<=n. The adjugate identity for M implies min_i v_p((Mx)_i)<=D+t: otherwise det(M)x would be coordinatewise divisible by p^(D+t+1). Choose i with v_p(q_i)<=v_p(2)+D+t, where subscripts denote derivatives.

Euler's identities give

    sum_j x_j (q_i f_j - f_i q_j) = 3 f q_i - 2 q f_i.

The first term on the right has valuation at most B+t, and the second has valuation at least K>B+t. Therefore some 2x2 minor on the left has valuation <=B; otherwise all terms would be divisible by p^(B+t+1). The quantitative lifting lemma with K>2B now solves q=0 and f=N exactly, fixing the other two coordinates. This proves A.

## 4. Proof of B: normalization and far-binary case

Any nonzero target can be divided by p^(3t) after gauging b_1=0 and dividing all b_i by their largest common p^t. Thus it suffices to study primitive gauged solutions. Write w_i=a_i^3 and x_i=b_i/a_i. Choose k with minimal x-coordinate valuation m, where -h<=m<=0 since a primitive b has a unit. Put y_i=x_i/x_k. Then y is integral, y_1=0,y_k=1, and weighted L,Q vanish. Its weighted cubic F_y has valuation >= that of the primitive target.

Put v2=v_p(2), v3=v_p(3), and define

    E=3h+v2+v3+c,
    T=9h+3(v2+v3)+3c+4,
    B0=v2+v3+6h+T-1,   C=2B0+1.

Suppose F_y has valuation >=C. If some y_j is neither 0 nor 1 modulo p^T, then v_p(y_j(y_j-1))<=T-1 because at least one of the factors is a unit. The Jacobian of the three weighted equations on columns 1,k,j has determinant up to sign

    6 w_1 w_k w_j y_j(y_j-1).

Its valuation is <=B0 (w_1 is a unit, v_p(w_i)<=3h). For any N' divisible by p^C, the three equations L=Q=0,F=N' have residual divisible by p^C at y. The lifting lemma gives an integral weighted solution y' and b'_i=a_i y'_i, proving full-tail coverage.

## 5. Near-binary case: all cube classes from quadratic perturbations

Otherwise y is congruent mod p^T to an indicator u of a nonempty proper subset S, containing k and not 1. Set s=sum_{i in S} w_i. The weighted linear equation gives v_p(s)>=T. Both S and its complement have size at least two, since T>3h and a singleton weight has valuation <=3h. One block B has size >=3.

There is an integral vector z supported in B with sum w_i z_i=0 and q_z=sum w_i z_i^2 nonzero of valuation d<=3h+v2. To see this, choose a pair r,t in any triple in B. If some pair has unequal weight valuations, choose that pair; otherwise all three weights have valuation alpha and at least one pair sum has valuation <=alpha+v2 because 2w_r=(w_r+w_t)+(w_r+w_u)-(w_t+w_u). For the selected pair let g=p^min(v_p(w_r),v_p(w_t)), z_r=w_t/g,z_t=-w_r/g and the other coordinates zero. Then q_z=w_r w_t(w_r+w_t)/g^2 and the claimed bound follows. This argument includes p=2.

Choose e in {E,E+1,E+2} and a unit parameter lambda. Start at Y=u+p^e lambda z. Weighted L(Y)=s and Q(Y)=s+p^(2e)lambda^2 q_z. The two-row Jacobian minor using index 1 and any index in S has valuation beta<=v2+3h because their Y coordinates differ by a unit. The residual is divisible by p^(2e+d) since T>=v3+2e+d+c. As 2e+d>2beta, the lifting lemma corrects to L=Q=0 at Y'=u+delta where

    delta=p^e lambda z+eta, v_p(eta_i)>=2e+d-beta.

The exact expansion, using Q(Y')=0, is

    2F(Y')=-s+3 sum_i w_i(2u_i-1)delta_i^2+2 sum_i w_i delta_i^3.

Let sign=+1 when B=S and -1 otherwise. The quadratic term equals sign p^(2e)lambda^2 q_z modulo p^(2e+d+c), since e-beta>=c and eta has valuation >=e. After multiplication by 3 this is valid at precision v3+2e+d+c. The cubic error has valuation >=v2+3e, at least that precision because e>=d+v3+c. The s term also has that precision. Consequently

    F(Y') = (3/2) sign p^(2e) lambda^2 q_z * (1+p^c Z_p),

where the notation means a multiplicative factor in that subgroup. In particular n_e=v3-v2+2e+d is its exact valuation. The group 1+p^c Z_p consists of cubes: Hensel at 1 for p!=3; for p=3 solve (1+3z)^3=1+9r by lifting z+3z^2+3z^3=r with derivative a unit. Thus the unit cube class is exactly the leading unit's class times lambda^2. Squaring is an automorphism on any quotient by cubes, since its exponent divides three. Varying lambda produces every unit cube class.

The three n_e run through the three residues modulo 3, are nonnegative, and are all <=T-c-v2<C. For every N' of valuation >=C, choose the correct e and lambda; multiply all intercepts b_i=a_i Y'_i by an integral power of p and a unit cube root to obtain N'. This proves full-tail coverage in the near-binary case.

## 6. Finite seeds and scope

If no primitive gauged solution has target valuation >=C, every nonzero represented target is a p^(3t) multiple of one of valuation <C. If any does, all valuations >=C occur in all unit cube classes by Sections 4-5, so seeds at C,C+1,C+2 suffice for the entire tail. In either case enumerate valuations 0,...,C+2 and the finite unit cube classes (units modulo p^c suffice), apply A, then close the admitted seeds under multiplication by cubes. All such multiples remain representable because the equations are homogeneous. This proves B. The pointwise decision method is valid even when no nonconstant projective zero exists; the tail statement is only a sufficient condition for full coverage, not an assertion that every direction is locally universal.

The [Lean 4.36.0-rc2 scalar certificate](../sims/LocalImage15.lean) checks seven declarations: Euler-minor identity, normalized Vandermonde, pair-tangent identity, binary expansion, coordinate expansions, mod-three valuation coverage and all bound arithmetic (standard axioms only). The [exact Python Newton replay](../sims/finite_local_image_agent15.py) passes 170 pointwise lifts and 2,202 near-binary perturbation lifts at primes 2,3,5,7,11,13,19 and the nonpaired witness prime 211. The proof, not this finite sampling, establishes the unbounded theorem; p-adic lifting and the general valuation argument remain analytic. The enumeration bound can be enormous, so this is an effective classification rather than a practical replacement for the existing sharp low-valuation tables. The local-to-global integral six-cube question, and compact closed-form bad-prime and low-unit nonunit classifications, remain open. No original-solution count increment.

## 7. Extension to any number of summands at least five

Both theorems hold verbatim for any finite number ell>=5 of nonzero slopes with sum a_i^3=0, at least one unit, with the finite congruence now in ell-2 variables and D the sum of all slope valuations. Remarkably C is unchanged. The determinant lemma and Euler-minor argument use arbitrary dimension. In the near-binary case each block has size at least two and, as ell>=5, one has size at least three, giving exactly the same two-supported tangent vector and valuation bounds. No dependence on ell enters the estimates. The pointwise theorem A alone holds for ell>=4 (and the same proof whenever the minor argument yields a solution; it shows that for ell<=3 there are no nonzero represented targets). The tail argument is not asserted for ell=4, where both blocks can have size two. This yields an effective finite local-image theorem for the broader fixed-direction linear-cube problem. The explicit scalar Lean/replay certificates above concern the six-term instance.
