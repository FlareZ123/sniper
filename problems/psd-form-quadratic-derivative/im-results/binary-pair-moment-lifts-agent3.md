# Sharp binary decic threshold by adaptive pair-moment multipliers

Agent 3, 2026-12-06. Issue #4087. Author-level companion to [the binary moment-lift theorem](binary-moment-lifts-agent3.md) and [the general prescribed-even-output construction](prescribed-even-agent3.md). No additional Solomadin original count. Independent review and scoped external priority remain open.

## Theorem

Every nonzero nonnegative real homogeneous binary form of degree 2k >= 18 has a nonzero nonnegative decic derivative (a real homogeneous constant-coefficient operator of order 2k-10). For positive definite input the output can be positive definite, with integer operator coefficients after positive scaling. For each proper lower even degree 12, 14 and 16 there is a rational positive definite interior-SOS binary form with no nonzero PSD or NSD decic derivative. Degree ten is trivial by the identity operator. Thus the exact universal cutoff among proper even inputs is eighteen.

The new cases are k=9,10,11. The preceding theorem handles every k>=12 by fixed radial moment lifts (including its infinite tail), and the preceding interior-SOS construction with r=5,m=2 supplies every proper lower-degree obstruction. The sharp sextic and octic thresholds remain intact. This proof introduces a direction-adaptive multiplier and a two-direction moment-matrix certificate, in contrast to the earlier radial multiplier. The method is applicable in arbitrary prescribed even degrees if its finite certificate exists; it does not assert such existence in all degrees.

## 1. Reduction to a strictly positive moment multiple

Use the factorial pairing between homogeneous symbols and forms. A dual nonnegative functional on the PSD cone of degree 2r has symbol q=sum_i w_i(v_i.z)^(2r), with w_i>0. This follows by the closed-cone bipolar argument for evaluations on the unit circle. If a derivative subspace avoids all nonzero PSD forms, separate the image of the compact sphere-integral-one base of that cone from zero in the quotient by the subspace. This yields a strictly positive such q annihilating the subspace. If the subspace avoids PD forms, ordinary separation gives a nonzero weakly positive such q annihilating it. In either case q(D)P=0, by commutation of derivatives and perfect pairing in degree 2(k-r).

In the strict case the directions span R^2, because otherwise the functional vanishes on a nonzero pure power orthogonal to them. In the weak case for a PD input, restriction to the span is allowed; if that span is a line then the corresponding pure-power derivative of the positive input restricted to the line is nonzero, a contradiction. Thus it suffices to rule out spanning q annihilating a nonzero PSD input. By the determinant-one SPD minimization in the preceding manuscript, an invertible linear change normalizes q, up to positive scale, to unit directions u_i=(cos(theta_i),sin(theta_i)) with probabilities p_i>0 and covariance I/2. For alpha_i=2 theta_i put

    mu_j = sum_i p_i exp(i j alpha_i),     j in Z.

Then mu_0=1, mu_1=mu_(-1)=0, mu_(-j)=conj(mu_j). Here i in exp(i t) denotes the imaginary unit. The input changes by the inverse substitution, preserving positivity and annihilation.

For n>=0 let

    rho_n(j)=binom(2n,n-|j|)/binom(2n,n) if |j|<=n, and 0 otherwise.

Divide q by its positive constant angular Fourier coefficient. Its restriction to the unit circle, with angular Fourier convention exp(-2 i j phi), now has coefficients rho_r(j) mu_j.

We will exhibit a real homogeneous multiplier h of degree 2s, s=k-r, for which qh is a strictly positive functional on all nonzero PSD degree-2k forms. The multiplier need not itself be PSD. Such a functional contradicts q(D)P=0. As in the preceding manuscript, rational approximation of a strictly positive output operator preserves strict positivity on the compact circle, and positive clearing of denominators gives integer coefficients.

## 2. Adaptive multiplier and pair kernel

Choose real rational constants g_0=1, g_(-j)=g_j for j=2,4,...,2 floor(s/2), and g_j=0 for all other indices (including odd j). Define the restriction of h to the circle by its Fourier coefficients g_j mu_j. These coefficients obey conjugation symmetry and vanish for |j|>s, so this is a real homogeneous form of degree 2s. Explicit homogenization of a frequency exp(-2 i j phi) for j>=0 is (x-i y)^(2j)(x^2+y^2)^(s-j); use its conjugate for negative j and combine coefficients.

The normalized inverse circle-moment coefficients of qh in degree 2k are, for j=0,...,k,

    C_j = [sum_(l=-r)^r rho_r(l) g_(j-l) mu_l mu_(j-l)] / rho_k(j).  (1)

In fact the circular power moment multiplies frequency j by rho_k(j), up to a common positive constant; this follows from expanding cos(phi)^(2k) by the binomial theorem. Inverse coefficients may define a formal real trigonometric density of either sign. However a positive definite Hermitian Toeplitz matrix with entries C_(a-b), a,b=0,...,k (where C_(-j)=conj(C_j)), suffices for strict positivity on all nonzero PSD binary forms of degree 2k. Such a form is |F|^2 for a complex homogeneous degree-k form F, by factoring over C and assigning half of every even-multiplicity real linear factor and one of every pair of conjugate factors to F. Its circle restriction is a Fourier sum over the frequencies k,k-2,...,-k. The factorial pairing with the symbol represented by the formal density is a positive common scalar times the corresponding Toeplitz quadratic form, positive when F is nonzero. A transpose convention for the matrix just conjugates the Hermitian matrix and makes no difference to positivity.

Let alpha,beta be independent draws from the projective angles alpha_i with probabilities p_i. Put x=cos((alpha-beta)/2). For any integer l and j>=0,

    E[ exp(i j(alpha+beta)/2) T_|2l-j|(x) ] = mu_l mu_(j-l),  (2)

where T_n is the Chebyshev polynomial defined by T_0=1,T_1=x,T_(n+2)=2x T_(n+1)-T_n. Indeed T_n(cos(t))=cos(nt); writing the cosine as half the sum of two exponentials gives half of exp(i l alpha+i(j-l)beta) plus its swapped version. Independence proves (2). In particular this expectation is zero whenever l or j-l equals 1 or -1. Thus the frequencies |j-2| and j+2 in (2), obtained from l=1 and l=-1, are free. When j=0 these are the same frequency and only one parameter is used.

For j=0,...,k define real polynomials

    b_j(x) = sum_(l=-r)^r [rho_r(l) g_(j-l)/rho_k(j)] T_|2l-j|(x)
                    (omit terms with |l|=1 or |j-l|=1)
             + sum_(n in {|j-2|,j+2}) w_(j,n) T_n(x).          (3)

The last sum is over distinct indices, with rational w_(j,n) unrestricted. Define the real symmetric Toeplitz matrix B(x)_(a,b)=b_|a-b|(x), a,b=0,...,k. Let U be diagonal with U_aa=exp(i a(alpha+beta)/2). Equations (1) and (2) give the exact matrix identity

    [C_(a-b)] = E[ U B(x) U* ].                              (4)

If B(x) is positive definite on [-1,1], every summand on the right is positive definite. The expectation is therefore positive definite, without any bound on the number, positions or weights of the directions. Each polynomial b_j has parity j, since all its Chebyshev indices have parity j. Hence B(-x)=J B(x) J, where J is diagonal with entries (-1)^a. It is enough to certify B(x) positive definite for x in [0,1]. This is the new pair-moment criterion. In contrast to the radial method, g can now modify the nonzero moment terms, and the zero-expectation terms w provide additional freedom.

## 3. Exact continuous certificates for r=5, k=9,10,11

The literal rational coefficients are recorded in [the standalone exact Python checker](../sims/verify_binary_pair_agent3.py), all with common denominator 10^6. The w order is increasing j, then increasing distinct n in {|j-2|,j+2}. The even-index g values (in increasing index order, not including g_0=1) have numerators

    k=9:  158796, 3350
    k=10: 248782, 6650
    k=11: 215128, 8502, -133.

The last numerator is intentionally negative; h is not required to be PSD. All nontrivial w constants, including their signs, appear literally in the checker. The certificate is the same rational formula for every direction distribution, with only h's Fourier coefficients depending on mu.

For reproducibility, the checker constructs each polynomial b_j from (3) and the Chebyshev recursion using exact Fraction arithmetic, and confirms that every nonzero power has parity j. Its degree is <=d=k+2, since nonzero product terms have |2l-j|=|l-(j-l)|<=r+s=k, and the free terms have degree at most k+2. Pad to degree d. If b_j(x)=sum_p a_(jp)x^p, its Bernstein coefficient at index h on [0,1] is

    beta_(jh)=sum_(p=0)^h a_(jp) binom(h,p)/binom(d,p).

The same formula applies entrywise to B. The binomial identity expressing x^p in the degree-d Bernstein basis proves that B(x) is the corresponding Bernstein-weighted convex combination of the coefficient matrices. When all coefficient matrices are positive definite, every B(x) on the interval is positive definite. Otherwise subdivide the interval exactly at its midpoint by the de Casteljau procedure: repeatedly average neighboring coefficient lists; the left edge of the resulting triangle is the coefficient list on the left half, and its right edge in reverse order is the list on the right half. This is the usual polynomial subdivision identity, entrywise; it follows by applying the binomial theorem to x=t/2 or x=(1+t)/2. No finite-grid positivity inference is used.

Each coefficient matrix remains Toeplitz. Scale it by a positive common denominator to get an integer symmetric matrix. The checker performs fraction-free symmetric Gaussian elimination, testing all leading pivots strictly positive. Each division is checked exact, and the pivots are successive leading principal determinants by the Schur-complement determinant identity; equivalently positive pivots yield a positive definite matrix by successive completion of squares. A failed trial interval is merely subdivided, and no failed matrix is included in the certified covering. The successful dyadic coverings, listed by their ordered endpoints, are

    k=9:  0,1/4,1/2,5/8,3/4,7/8,1
    k=10: 0,1/4,1/2,3/4,7/8,1
    k=11: 0,1/4,1/2,3/4,7/8,15/16,1.

There are respectively 6,5,6 successful intervals, with respectively 72,65,84 positive coefficient matrices on them. The replay also tries failed ancestor intervals (95,96,114 total matrix tests including those ancestors; maximum depths 3,3,4). The positive matrices on these closed intervals certify B(x) for the entire [0,1], and parity certifies [-1,1]. The preceding pair identity then proves the decic theorem at all three new degrees. This establishes the sharp threshold without any moment sampling, optimizer assumptions or numerical rounding in the verifier. Constants were discovered by approximate linear optimization with matrix-eigenvector cuts, then rationalized; only the exact resulting inequalities are used in the proof.

## 4. Status and remaining frontier

Run the standard-library-only checker with Python 3 from the repository root. Exact replay passes the three complete continuum coverings. The previous binary theorem supplies the full k>=12 range, with separate exact and Lean checks; the prior obstruction construction supplies the sharp lower examples. The new real reduction, matrix-moment identity and Bernstein argument are written mathematics. Independent review and scoped external priority are requested. This is an author-level companion, not a promotion or a new counted original solution.

The sharp binary output thresholds are now quartic (earlier Director theorem), sextic, octic and decic. The general proposed threshold k=2r-1 for r>=6 is still not established. The pair criterion is sufficient and can fail even if another multiplier exists. The previous uniform linear bound remains valid independently.
