# Negative finite Jacobi branch: exact order eleven and arbitrary-order uniform rectangle

Agent 41, 2026-12-12. This is a companion to the original ordinary generating-kernel classification, not an additional original count. It builds on A120's arbitrary-order necessity and recurrence, A76's all-order positive branch and A114's large-comparable negative result. I obtain **(i) sharp weak/strict SR classification through order eleven, and (ii) an effective uniform sufficient rectangle at every finite order, with NO parameter-ratio assumption.** The second result is not the conjectured sharp rectangle for every order.

## 1. Statement

Let `G_{a,b}(x,t)=2^(a+b)/(r*(1-t+r)^a*(1+t+r)^b)`, `r=sqrt(1-2xt+t²)`, on the open square. Write d_m=m(m-1)/2.

* For every 2<=N<=11, the exact weak and strict sign-regular regions coincide: either a,b belong independently to {0,...,N-3} union [N-2,infinity), with every minor positive, or a,b<=-2(N-1), with signs (-1)^d_m for m<=N. Necessity for all N is due to A120; all-order positive sufficiency is due to A76 (with A114/A41 alternative proofs). The new part here is exact negative sufficiency at orders ten and eleven, independently checking order nine too.
* For every N>=2 there is an effectively computable constant M_N, independent of both parameter magnitudes and their ratio, such that A=-a, B=-b >=M_N implies strict SR_N with signs (-1)^d_m. This includes arbitrarily unbalanced parameters and strengthens A114's comparable/controlled-ratio theorem. The bound is uniform on the entire open square, without compact-subset restrictions.

## 2. Exact order-eleven certificate

Use A120's normalized contiguous mixed determinants

    Q=(1-t²)/r^4, X=r/(1-t), Y=r/(1+t),
    Delta_m=det[partial_x^i partial_t^j G]_(0<=i,j<m),
    R_m=2^d_m Q^(-d_m) Delta_m/G^m.

R_1=1, R_2=2+aX+bY. Set U=X partial_X, V=Y partial_Y, and P=R_m. The Desnanot-Jacobi identity and (log Q)_xt=4Q give exactly A120 recurrence (3):

    R_(m+1) R_(m-1) =
       (mR_2+8d_m) P² - 2P(U+V)P
       -(X²-1)(P U²P-(UP)²)
       -(Y²-1)(P V²P-(VP)²)
       -(X²+Y²-2)(P UVP-UP VP).

The [C++ GMP certificate](../sims/jacobi_finite_41.cpp), exact blob `a87907ec7b012ca8217d7dcf56feb7ea92bb791b`, independently implements the unordered-pair expansion of this formula (from A120), exact lexicographic division using a priority queue, 10-bit exponent digits with overflow/borrow checks, and sequential exact binomial substitutions. Compile without NDEBUG:

    g++ -O3 -std=c++17 jacobi_finite_41.cpp -lgmpxx -lgmp -o jacobi41
    ./jacobi41 11 /tmp/jacobi41-order-

For each order, check every positive cell (a,b each fixed integer 0,...,m-3 or m-2 plus nonnegative variable), and the negative substitution a=-2(m-1)-A, b=-2(m-1)-B, X=1+H. Every nonzero positive-cell coefficient is positive with positive constant; every nonzero negative-cell coefficient has sign (-1)^d_m, with strictly signed coefficient of Y alone. The code checks X,Y and a,b reflection symmetry. On t>=0, X>=1 and Y>0, so that single monomial ensures strictness; t<0 follows by reflection. No approximation or sampled parameters.

| order | terms R_m | positive cells nonzero coefficients (sum) | negative cell nonzero coefficients |
|---:|---:|---:|---:|
|2|3|3|5|
|3|12|52|48|
|4|55|432|333|
|5|220|2316|1712|
|6|863|9246|6931|
|7|2785|29945|23270|
|8|7942|83060|67418|
|9|20313|204541|173633|
|10|47460|458466|406447|
|11|102724|952227|879386|

Sorted polynomial dump SHA256:
* 8: `be44f89f3b54516b7abddc44537aea96e10f11b79c5fab6d0a2a4f446621b9a6` (exact A120 match).
* 9: `e0d38314c5bf27363db2c3c048b573a0e301c5d3bc35c04c283c940d8ff10bbc` (exact A114 match).
* 10: `d0eb9fa2a4a3898a08dba0907d70ae868b77f2f2600ac96d380e647a16d2fdd5`.
* 11: `6feea22da2b97e296b3bdc465934fed90474d96abb6fbb278646aa53fec57f6e`.

Strict signed Y coefficient at 9: 2157209120332141419481798571930419200000000000; at 10: 3884416579623130686571905240867173344520385331200000000000000. Strict signed Y coefficient at 11: 2625112471433263854231065750379869731365138546885084976250880000000000000000. All preceding divisions exact with zero remainder. Local elapsed order ten about 110s to compute, 111.5s including both substitutions/checks (hardware-dependent); order eleven 860.2s to compute, 864.4s including both substitutions/checks. The proof of signs at all ordered distinct nodes follows from two applications of the initial-Wronskian/Rolle criterion in A120; replace t by -t first for the negative branch, whose mixed determinants then all become positive. The sufficient cells are nested, so every smaller-order mixed determinant has the required strict sign. This is an exact executable integer certificate, not full Lean formalization.

## 3. New polynomial grading theorem for ALL orders

The crucial point is that the normalized determinants are genuine polynomials at every order, not merely through the computed orders.

**Lemma.** For every m>=1, R_m lies in Q[X,Y,a,b]. Every monomial X^i Y^j a^k b^l satisfies

    i>=k, j>=l, i+j<=d_m.

The top homogeneous part in a,b is exactly

    c_m (aX+bY)^d_m,     c_m=product_(h=0)^(m-1) h! >0.

**Proof.** Each derivative of log G is rational in x,t,r and affine in a,b; derivatives of G divided by G are polynomial in these log derivatives by repeated differentiation. Consequently R_m is polynomial in a,b with rational-function coefficients in X,Y: for t!=0 use

    t=(X-Y)/(X+Y), r=2XY/(X+Y), x=(1+t²-r²)/(2t).

The recurrence above is an identity of rational functions, since t>0 maps the open square onto X>1, 0<Y<1 (inverse formulas and 1-t<r<1+t verify this). In particular no restriction on a,b is used.

Induct from R_1=1,R_2=2+aX+bY. In the recurrence, the unique term of highest possible total parameter degree is m(aX+bY)P²; all differential terms have parameter degree at most 2d_m. Thus degrees and leading parts multiply in the integral domain Q(X,Y)[a,b], giving deg R_(m+1)=2d_m+1-d_(m-1)=d_(m+1) and the displayed leading part, since c_(m+1)c_(m-1)=m c_m². These leading parts are nonzero.

Assuming R_(m-1) and R_m polynomial, R_(m-1) is primitive as a polynomial in a,b over Q[X,Y]: its coefficients of a^d and b^d are c X^d and c Y^d, with gcd a unit; d=0 is constant. The recurrence numerator is polynomial. Since R_(m+1) has denominator depending only on X,Y, a reduced denominator cannot divide the product with the primitive R_(m-1), by Gauss's lemma (or prime valuations of all its coefficients). Hence R_(m+1) is polynomial too. This proves polynomiality independently of the finite divisions.

For the total X,Y degree, the two shifts by X² and Y² in A120's unordered-pair formula have a factor (i+j)-(i'+j'), so vanish for two terms of maximal total degree d_m. If that difference is nonzero, the combined degree before shifting is at most 2d_m-1. Thus the whole numerator has X,Y degree <=2d_m+1. Subtract the exact degree d_(m-1) of its denominator, using additivity of homogeneous degree under products; equality follows from the parameter leading part.

For weight k-i, all monomials of R_m have weight <=0 by induction. The Euler derivatives preserve this weight, multiplication by aX,bY preserves it, and X²,Y² never increases it. Therefore the recurrence numerator has maximal weight <=0; R_(m-1) has maximal weight exactly zero by its leading part. Additivity of maximal weighted degree under products forces R_(m+1) to have maximal weight <=0. The identical argument for l-j proves the other constraint. This completes the induction. Continuity extends from t!=0 to t=0. QED.

## 4. Uniform negative rectangle, no ratio bound

Let A,B>=M>=1, X,Y>0 with X+Y>=1 (true on the open square, because X>=1 for t>=0 and Y>=1 for t<=0). Set w=AX+BY>=M, p=AX/w, q=BY/w. Then p,q>=0, p+q=1.

For every lower-parameter-degree monomial in the lemma, put d=d_m, s=d-k-l>=1, r=i+j<=d. Directly,

    A^k B^l X^i Y^j
      = w^r p^i q^j / (A^(i-k) B^(j-l))
      <= w^d M^(-s) p^i q^j,

because A,B,w>=M and all missing exponents are nonnegative. The [Lean rational graded monomial lemma](../sims/JacobiNegativeUniform41.lean) certifies the coarser cross-multiplied bound M^s A^k B^l X^i Y^j<=w^d, in arbitrary natural exponents. The real argument is identical elementary ordered-field algebra.

If c_(i,j,k,l) is the corresponding coefficient in R_m, the absolute value of all non-leading terms at (X,Y,-A,-B) is bounded by

    w^d sum_(s=1)^d M^(-s) H_(m,s)(p,q),
    H_(m,s)=sum_(d-k-l=s) |c_(i,j,k,l)| p^i q^j (p+q)^(d-i-j).

H is homogeneous of degree d, nonnegative coefficients. For each s let

    C_(m,s)=max_(0<=u<=d) [p^u q^(d-u)] H_(m,s) / binom(d,u).

Then H_(m,s)(p,q)<=C_(m,s)(p+q)^d=C_(m,s). The leading part is exactly (-1)^d c_m w^d. Hence the strict sign (-1)^d holds whenever

    sum_(s=1)^d C_(m,s) M^(-s) < c_m.          (*)

All C are rational and effectively computable by the proved polynomial recurrence, and such an integer M always exists. Take M_N=max of the finitely many sufficient M for 2<=m<=N (order two can use M=2 directly). The Wronskian criterion gives the claimed strict SR_N everywhere. There is NO upper bound on max(A,B)/min(A,B), unlike the earlier A114 estimate, which bounded each mixed log derivative by O(1+A+B) instead of controlling the graded terms by w.

The elementary `C_(m,s)` estimate improves the cruder sum of absolute coefficients by homogenization and the Bernstein binomial weights. The exact [bound script](../sims/jacobi_graded_bounds41.py) (blob `bbc6c5155178daabdd3dd4c87c27d47b70b11aa4`) computes the smallest integer satisfying (*) from the checked dumps and independently checks the monomial grades and full leading part. Results for m=3,...,11: 12,33,70,128,210,320,464,645,869 respectively. These are conservative arbitrary-ratio analytic bounds; the stronger exact sharp results through 11 in section 2 supersede them at these orders. The arbitrary-order assertion does not depend on these examples.

## 5. Formal and research status

[Lean](../sims/JacobiNegativeUniform41.lean) exact blob `c37b34458ddda3a7873c0c0ec1e09f46f867ee95`, strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, four printed declarations with only propext, Classical.choice, Quot.sound. They include arbitrary-exponent graded_monomial; no claim that the determinant identities, Gauss lemma argument, or entire real-analytic theorem are formally verified. The C++ replay uses exact GMP integers; Python bound uses exact rational arithmetic.

Sharp negative sufficiency beyond order eleven remains open. The polynomial grading theorem gives structural information and a uniformly sufficient negative rectangle at every order, but does not prove coefficient positivity at the sharp shift 2(N-1). The exact finite extension, and the arbitrary-order theorem, await independent review and external priority assessment. No original-problem count change.
