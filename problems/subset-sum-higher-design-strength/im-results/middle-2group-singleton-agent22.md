# Complete middle-size singleton classification in noncyclic abelian 2-groups

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped external priority pending; no additional original count.

## Theorem

Let G be a finite noncyclic abelian 2-group of order n>=8 and exponent E=2^r. Delete 0 and a, where 0!=a belongs to 2G, and prescribe sum x. Put U=G minus {0,a}, k=n/2-1. The family of k-subsets of U with sum x is a positive 1-design if and only if

1. 2x=t a for some odd integer t; or
2. a belongs to 2^(r-1)G minus {0}, and x is either 0 or a.

The second case is precisely the highest-layer involution exception. The first includes the usual complement-sum case 2x=-a but generally has additional targets. This settles the entire noncyclic pure 2-group middle-size a-in-2G regime left by the paired-primary exclusion theorem. No hypothesis about the cyclic-factor multiplicities is imposed.

## 1. Exact middle coefficient for one character

Write B_x for the number of blocks and r_x(y) for the replication number at y in U. At the middle size uniform replication is equivalent to D_x(y)=2r_x(y)-B_x=0 for every y in U. For a character chi of order e let L=n/e, alpha=chi(a), beta=chi(y). Since G is noncyclic, L is an even integer >=2. Put

    T_e = e (-1)^(L/2-1) binom(L-2,L/2-1).

The full group polynomial is (1-(-z)^e)^L. Removing 0 and a divides by (1+z)(1+alpha z). Taking the difference of the inclusion and exclusion counts at y multiplies by (beta z-1)/(1+beta z). As k is odd, the substitution w=-z gives

    n D_x(y) = sum_chi chi(-x) d_chi(y),
    d_chi(y) = [w^k] (1-w^e)^L (1+beta w) /
                       ((1-w)(1-alpha w)(1-beta w)).                 (1)

Here k=eL/2-1. The coefficients have an exact evaluation:

    alpha != 1:
      d_chi(y) = (2T_e/(1-alpha)) ([beta=1]-[beta=alpha]).
    alpha = 1, beta != 1:
      d_chi(y) = T_e (1+beta)/(1-beta).
    alpha = beta = 1:
      d_chi(y) = 0 on U.                                            (2)

Indeed, if 1,alpha,beta are distinct, all three denominator factors divide 1-w^e. The residual polynomial, including the linear numerator, has degree at most e-2, so the coefficient at the residue e-1 is zero. For alpha!=1, beta=1, the coefficient of (1+w)/((1-w)^2(1-alpha w)) at e*l-1 is 2e*l/(1-alpha): use the geometric sums sum_{j=0}^{e*l-1} alpha^j=0 and sum j alpha^j=-e*l/(1-alpha). For beta=alpha the same two geometric sums give -2e*l/(1-alpha). If alpha=1 and beta!=1 the coefficient is e*l(1+beta)/(1-beta). Convolution with (1-w^e)^L now uses the elementary alternating sum

    sum_{j=0}^{L/2-1} (-1)^j binom(L,j)(L/2-j)
       = (-1)^(L/2-1) binom(L-2,L/2-1),

which follows from the partial alternating binomial identity and j binom(L,j)=L binom(L-1,j-1).

For alpha=beta=1, the rational coefficient at e*l-1 is e^2*l^2. The alternating quadratic half-sum is zero for L>=4: the full sum is zero by the Lth difference of a quadratic and the two halves are equal by reflection, with central term zero. If L=2 and alpha=1, ker(chi) has size two and is exactly {0,a}, so beta=1 is impossible on U. This proves (2), including the trivial character.

Extend d_chi to all G by (2), putting zero in the alpha=beta=1 case even at the deleted points. Define F(y)=sum_chi chi(-x)d_chi(y). It agrees with n D_x(y) on U. Every term is antisymmetric under y -> a-y: for alpha!=1 the indicators swap, and for alpha=1 the fraction changes sign under beta -> beta^(-1). Thus F vanishes on U exactly when it is supported at 0,a with opposite values. With Fourier coefficients in the basis gamma(y), this is equivalent to the existence of a scalar W with

    Fhat(gamma)=W(1-gamma(a)^(-1)) for every gamma in the dual group. (3)

## 2. Necessity of 2x in <a>

Collect characters by the cyclic subgroup C they generate. Write |C|=e. For C nontrivial on a, the indicator difference in (2) has Fourier support C; its contribution at gamma in C is

    (1-gamma(a)^(-1)) w(C),
    w(C)=(2T_e/e) sum_{chi generating C} chi(-x)/(1-chi(a)).          (4)

For C trivial on a, use the exact finite Fourier polynomial

    f(beta)=(1+beta)/(1-beta) for beta != 1, f(1)=0,
    f(beta)=sum_{m=1}^{e-1} (1-2m/e) beta^m  (beta^e=1).             (5)

Multiplication of the sum by 1-beta telescopes to 1+beta-2[beta=1]; at beta=1 the sum is zero. If C annihilates 2x, all phases chi(-x) of its generators equal the same sign, so inverse generators cancel their f terms. Its entire contribution is zero.

Suppose some cyclic C annihilates a but not 2x; choose one maximal by inclusion with these properties. For a generator gamma of C, (3) requires zero coefficient. Contributions from groups nontrivial on a vanish at gamma by (4); all larger cyclic groups annihilating a have zero contribution by maximality and (5). Thus the coefficient from C alone must be zero.

Fix a generator chi0 of C, let zeta be a primitive e-th root, chi0(x)=zeta^X and gamma=chi0^v with v odd. That coefficient, divided by T_e, is

    sum_{u odd mod e} zeta^(-uX) (1-2 [v u^(-1)]_e/e),             (6)

where [ ]_e denotes the least nonnegative residue. Since chi0(2x)!=1, the order d of zeta^X is a power of two >=4. Write e=g d and X=g X' with X' odd. Group the sum by u modulo d. Their inverses, and therefore the residues of v u^(-1), run over all g lifts of their fixed residue m0 modulo d. The sum of the g weights is exactly

    sum_{j=0}^{g-1}(1-2(m0+j d)/e)=1-2m0/d.

Consequently (6) reduces to the same expression modulo d with the primitive phase zeta_d^(-u X'). The polynomial of these rational coefficients has degree <d. A zero at a primitive d-th root requires divisibility by Phi_d(Z)=Z^(d/2)+1, hence equality of coefficients at exponents separated by d/2. Multiplication by the odd X' preserves this pairing. For odd u,

    (u+d/2)^(-1) = u^(-1)+d/2 mod d,

because (d/2)^2 is divisible by d. Multiplication by odd v preserves the same shift. The paired sawtooth weights differ by exactly 1, contradiction. Thus every character annihilating a annihilates 2x. Duality gives 2x in <a>.

## 3. Odd multiples are sufficient

Write 2x=t a. In a cyclic subgroup C nontrivial on a use a generator chi0, chi0(a)=zeta^A, chi0(x)=zeta^X. Because a is in 2G, A is even. Put g=gcd(A,e)>=2 and d=e/g>=2. If t is odd, 2X=tA mod e implies g does not divide X: otherwise the left side is divisible by 2g and the right is not. Group the sum in (4) by the odd exponent u modulo d. The denominator is fixed, while the g phases on its lifts sum to zero. Hence every w(C)=0. All cyclic groups trivial on a annihilate 2x and contribute zero by (5). Thus F=0, proving uniformity.

## 4. Even multiples: exact weight and the cyclic-supergroup tree

If t is even, write x=b+s a with 2b=0 and integer s. In (4) the factor chi(b) is the same sign for all generators of C. For any primitive d-th root omega, d a power of two >=2,

    S(s)=sum_{u odd mod d} omega^(-us)/(1-omega^u)
        = +d/4 for 0<=s<d/2, -d/4 for d/2<=s<d.

Here s is read modulo d. Pair inverse roots to obtain S(0)=d/4 (also true for d=2). The successive difference S(s)-S(s-1) is sum omega^(-us), zero except at s=0 or d/2, where it is d/2 or -d/2 respectively. Since each odd residue modulo d occurs g times, the weight satisfies

    w(C)= +/- T_e/2, in particular |w(C)|=|T_e|/2>0.                (7)

For every nontrivial-on-a cyclic C and generator gamma, (3)-(4) therefore give

    sum_{D cyclic, D contains C} w(D)=W.                          (8)

Partition the strict supergroups D by their unique subgroup of order 2e containing C. If b_C is the number of immediate cyclic supergroups, subtract their equations (8) from the equation for C. This gives

    w(C)=(1-b_C) W.

If a generator of C is not a square in the dual then b_C=0; otherwise its square-root fiber has q=|G[2]| elements, exactly two generators in each immediate supergroup, so b_C=q/2. As G is noncyclic, q>=4. All maximal groups have weight W!=0, and all extendible groups have weight -(q/2-1)W.

## 5. No extendible cyclic group can be nontrivial on a

Suppose C of order e is extendible and nontrivial on a. Choose an immediate supergroup D of order 2e; it too is nontrivial on a. Set L=n/(2e). The order-dependent ratio is

    |T_e|/|T_(2e)| = binom(2L-2,L-1)/(2 binom(L-2,L/2-1)).        (9)

For L>=4 even, Vandermonde's sum has the central product
binom(L-2,L/2-1) binom(L,L/2) and at least one other positive summand. Since binom(L,L/2)>=binom(L,2)>=2(L-1), (9) is strictly greater than L-1. Existence of a cyclic factor of order at least 2e implies q<=2L. Therefore the ratio is strictly greater than q/2-1 and than 1. If D is maximal, (7)-(8) would give ratio q/2-1; if D is extendible, ratio 1. Both contradict the bound.

The only remaining possibility is L=2: G is C2 x C_(2e), q=4, and D is maximal. The direction a in 2G has zero C2-coordinate. Let psi be the nontrivial character of that C2 factor. For a generator chi of D, chi psi also has order 2e, is maximal, and agrees on a. Both weights equal W. Formula (4), with x=b+s a, shows that their weights differ by the sign psi(b), so psi(b)=1. A generator gamma=chi^2 of C has zero C2-coordinate; gamma psi generates a distinct maximal cyclic subgroup of order e, with the same values at a and x as gamma. It consequently has weight w(C), which equals -W by extendibility, but must have weight W by maximality, contradiction.

This proves that all cyclic groups nontrivial on a are maximal, i.e. every square character annihilates a. By duality 2a=0.

## 6. The highest-layer involution and its two targets

We now know a is an involution, and since t is even, x is also 2-torsion. All characters nontrivial on a have value -1 there, and every such cyclic group must have the same |T_e| by (7)-(8). Formula (9) shows strict decrease in magnitude when the order is doubled, except for the single equality at L=2. If a has a nonzero component in a cyclic factor of order e<E, a primitive character of that factor is nontrivial on a and has order e. There is also a character of order E nontrivial on a: take a primitive character on a highest factor with nonzero a component if one exists, otherwise multiply the short-factor character by a primitive highest-factor character. The magnitudes |T_e|,|T_E| cannot agree, except potentially when n/E=2 and e=E/2. In that exceptional group C2 x C_E the only shorter cyclic factor has order 2 and a in 2G cannot have a nonzero component there. Thus all nonzero coordinates of the involution a lie in highest-order cyclic factors, precisely a in (E/2)G.

Conversely, for such an a, every character nontrivial on a has order E and generates a maximal cyclic group. Formula (4), now with 2x=0, gives w(C)=(T_E/2) chi(x). All these weights equal one common W if and only if chi(x) is constant over the coset of characters with chi(a)=-1. This is equivalent to all characters annihilating a annihilating x, i.e. x in <a>={0,a}. When this holds, (8) and the zero contribution of all cyclic subgroups trivial on a give exactly (3). Thus F vanishes on U and uniformity holds. This proves the claimed classification of uniform replication.

## 7. Positivity, independent finite checks, and proof status

It remains to ensure B_x>0 for the listed cases. In fact every target has a block of the middle size for n>=32. The trivial-character coefficient is binom(n-2,k)>=2^(n-2)/(n-1). The absolute nontrivial-character coefficient in the two-deletion block polynomial is at most (k+1)2^(n/2), by expanding its two geometric denominator factors and bounding the numerator binomial sum by 2^(n/e). Since
2^(n/2-2)>n(n-1)(k+1) for n=32 (16384>15872), and the ratio of left to right increases when n doubles (left grows by 2^(n/2), right by <9), the trivial term exceeds the sum of all nontrivial absolute coefficients. Character orthogonality gives B_x>0. For n=8,16 use the independent literal finite check in [middle_2group22.py](../sims/middle_2group22.py): it enumerates all noncyclic invariant-factor lists, every nonzero a in 2G, every k-subset of U, and every target.

    literal PASS: 120 profiles, 24044 blocks, 56 positives

The optional audit of the earlier finite_singleton22.cpp all-profile log checks that the formula predicts exactly its full positive set for noncyclic pure 2-groups with |2G|>=3, a in 2G, middle size, through order 256 (the largest power of two in the earlier <=510 scan). Output:

    prior scan audit PASS: 35152 profiles, 4538 positives

No finite extrapolation is used: Sections 1-6 give both directions at every order, and Section 7 proves positivity. The exact finite scan only closes small-order positivity and independently corroborates the algebra. [Lean scalar checks](../sims/Middle2Group22Scalar.lean) kernel PASS six declarations, one axiom-free; the group/character, cyclotomic and Vandermonde bridges are analytic, not fully formalized. Independent mathematical review and scoped priority remain pending. No new original-problem count. The mixed-odd-part middle regime and unique-involution even-size regime remain to be classified.
