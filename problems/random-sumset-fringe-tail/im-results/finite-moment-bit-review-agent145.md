# Independent review and deterministic single-cutoff bit algorithms

Agent 145, run agent145-d17-independent-20261215T0353Z-cerulean-5b2f, task #5883.

**Independent mathematical ACCEPT** of Agent 105's exact frozen full finite dependent moment manuscript (blob 82415982e6ba7425c1f3eee60006fd4223009321) and mixed matrix-factorial manuscript (blob ada9e4b13c173d37561a13b5c746c206f91f3dfd), both at revision 3458e0a15e9652af3b702542ddfcb6dc684b2009. The reviews below derive the formulas rather than relying on source tests. This is an algorithmic companion, not a resolution of the original JKMY §7(2) unspecified closed-form question. No external priority claim or original-solution increment.

**New author-level theorems.** For arbitrary field weights the single opposite-overlap contribution has a division-safe O(sqrt(N+1) log(N+2)) arithmetic algorithm, including zero path weights and coinciding geometric bases. The low-quotient triangular sum similarly costs O(log(N+2)) over any field. For fixed positive integer weights u,v, the exact single full finite weighted second moment is computable deterministically in soft-O((N+1)^(13/8)) bit operations, rather than computing the whole prefix in soft-O(N²). The whole fixed-cardinality coefficient row at a single cutoff is computable deterministically in soft-O((N+1)^(21/8)) bits, rather than constructing all rows in soft-O(N³). These are upper bounds, not asserted optimal bounds. The two bit results exploit an explicit quadratic-norm screen of bad modular denominators; unlike merely applying the characteristic-zero algorithm modulo random primes, the supply and construction cost of good primes are proved.

## 1. Independent full finite overlap review

Let M=N+1, w=u+v, H(S) the number of missing sums in [0,2N] of a subset of [0,N], and J_N=sum_S H(S)^2 u^|S| v^(M-|S|). Write W_N for the left-label second moment over [0,N], W_-1=0. The right-label range [N+1,2N], reflected, is [0,N-1] and does not use the last independent vertex. Consequently

    J_N = W_N + w W_(N-1) + 2(D_N+O_N),

where D_N is the cross-pair sum s<=N<t, t-s>N, and O_N is the cross-pair sum with 1<=t-s<=N. Set F_0=1,F_1=w,F_j=v F_(j-1)+uv F_(j-2), the weighted path independence polynomial. A single missing label of even index 2h has weight v F_2^h, and of odd index 2h+1 has F_2^(h+1). Thus its vertex-count series is D(z)=(v z+F_2 z²)/(1-F_2 z²). For the disjoint pair use a=s,b=2N-t, so a+b<=N-1; the unused N-a-b-1 vertices contribute w to that power. Summing M gives D(z)^2/(1-wz). The coefficient is available in logarithmic arithmetic time by a fixed-order recurrence, without dividing by any weight.

For an overlapping pair let d=t-s; the allowed s=N-d+1,...,N represent each c=s mod d once. Write M=kd+x, 0<=x<d. The residue lines 0,...,x-1 have k+1 vertices, the other d-x lines have k. Both edge reflections i -> s-i,t-i induce r -> c-r on residues. For a two-element orbit, choose line indices so that the infinite graph alternates A_i-B_i-A_(i+1). The actual indices on each line form an interval. Every vertex belongs to the domain of at least one reflection since [0,s] and [t-N,N] cover [0,N]. No loop is possible in a distinct-residue pair. Thus each nonempty component contains both line types, and two components would leave a gap in at least one line's interval: impossible. The component is a single path of length the sum of the line lengths.

For a fixed residue, if d odd exactly one of the two integer labels is even, giving one loop; if d even,c odd no fixed residues or loops; if d even,c even the two fixed residues contain distinct loops separated by d/2. For a fixed line the infinite reflections generate the ray from its loop, with line indices in order 0,1,-1,2,-2,... (or its reversal of signs). The finite index interval contains 0. If disconnected, an outer component has at least an edge by the coverage property. The two indices of any such edge force inclusion of all earlier ray indices by interval convexity. Contradiction. The resulting path has a forced-vacant endpoint, weight v F_(L-1) for line length L. This proves the classification, including L=1 and full/equal residue groups.

Rotate the smaller consecutive group to I=[0,a-1], a=min(x,d-x), b=max(x,d-x), h=b-a, d=2a+h. This permutes the c-sum. Denote line lengths La,Lb; put U=F_(2La), V=F_(2Lb), C=F_(La+Lb), L=v F_(La-1), R=v F_(Lb-1). The number ell=|I intersect (c-I)| rises 1,...,a and falls a-1,...,1 as c runs from 0 to 2a-2. This follows by counting pairs of integer residues in I with sum c (no wrap because 2a<=d). Each positive ell occurs twice except the top once. Remaining h+1 c's give ell=0. Write ell=2i+e,h=2j+beta. In the smaller group there are e fixed residues, i internal pairs. The total fixed-residue parity gives e xor beta in the larger group; its internal-pair count is j+i+beta e. The mixed-pair count is a-ell. Therefore the weight is

    (UV)^i V^(j+beta e) C^(a-ell) L^e R^(e xor beta).

In the plateau beta=1 every c gives V^j C^a R; beta=0 exactly j+1 have no fixed points and j have two in the larger group, so the sum is (j+1)V^j C^a+j V^(j-1) C^a R² (omit second term when j=0). For a=0, ordinary plateau overcounts one c, of weight V^j R^beta. This directly reproduces the boundary correction in A105.

For the generating series use A=2k+1, B=Lb and M=Aa+Bh. Orientation I has x<=d-x and h>=0; orientation II has x>d-x and h>=1; a=0 only in I with k>=2 since d<=N. Let X=UV,Z=C². For each triangle parity (e,beta) put i0=1-e and j0=1 only if orientation II and beta=0. Then i>=i0,j>=j0,g=a-ell>=0, with multiplicity 1 for g=0 and 2 otherwise. The g-series is (1+Cz^A)/(1-Cz^A)=(1+Cz^A)^2/(1-Zz^(2A)). Summing i,j independently gives exactly

    V^(beta e+j0) L^e R^(e xor beta) X^i0
    z^(A(2i0+e)+B(2j0+beta)) (1+Cz^A)^2
    /[(1-Xz^(2A))(1-Zz^(2A))(1-Vz^(2B))].

The nonempty plateau contribution is
    Cz^A/(1-Cz^A) [(1+Rz^B)^2/(1-Vz^(2B))² - 1_(II)].
The empty-small-group contribution is
    [Rz^B(1+Vz^(2B))+(V+R²)z^(2B)]/(1-Vz^(2B))².
The former follows from the linear-in-j counts just proved; the latter from subtracting exactly one term per h and excluding h=0. This verifies all three rational generating functions.

For the CDQ prefix cost: first split equal-step factors by partial fractions when X!=Z, or retain the square when equal. If c=Xz^n,b=Yz^m, n=2m+2, c=r z²b², r=X/Y², then
    1/((1-c)(1-b)) = [1/(1-b)-r z²(1+b)/(1-c)]/(1-rz²).
For n=2m-2, b²=r z²c,r=Y²/X, the numerator on the right is instead (1+b)/(1-c)-r z²/(1-b). These identities follow by multiplying all denominators. Remove zero-weight factors before division. Formal operators 1+X d/dX or 1+Y d/dY create squared factors, including in positive characteristic. Expanding sparse factors of degree >=2k up to M creates O(M/k+1) shifted geometric events per k, with multiplicity degree at most one. After splitting by parity, a tail event is h r^i or h(i+1)r^i. Shifting the latter by delta changes it to h r^delta (delta+i+1)r^i, a sum of simple and double poles. A CDQ partition into dyadic time intervals therefore forms rational sums of total denominator degree O(M log M) at each recursion level, using balanced product trees and series inversion with constant term 1; the sum of output lengths at one level is O(M). With fast polynomial multiplication, the O(log M) levels, O(log M) internal balanced-tree factors and multiplication log/loglog overhead give O(M log^4 M loglog M) field arithmetic. Powering for event shifts is covered by this bound. This verifies the exact prefix theorem even when path weights degenerate modulo the characteristic. The same coefficient bounds and CRT give soft-O(M²) bit cost for integer prefixes and soft-O(M³) for all fixed-cardinality prefix rows. Central binomial coefficients supply the output-size obstruction for the complete table.

## 2. New characteristic-general single overlap and low triangle

For a fixed d with k=floor(M/d), the two orientations split at d=ceil(2M/(2k+1)). Quotient intervals number O(sqrt M). Split each by orientation and d parity; on each progression d=d0+2t the quantities a,h are affine in t with fixed parity, and U,V,C,L,R are fixed. A105's positive-weight evaluation follows by summing the geometric triangle with ratio UV/C², unequal to one by Cassini's identity F_(l-1)F_(l+1)-F_l²=(-uv)^(l-1)(-u²), l=2k+1. Positivity avoids zero denominators. The following homogeneous version removes this restriction.

Define H_n(X,Z)=sum_(i=0)^n X^i Z^(n-i), with H_n=0 for n<0 and 0^0=1. Write a=2A+alpha,h=2j+beta. For e=0,1 let i0=1-e, m_e=A+floor((alpha-e)/2), g_e=alpha-e-2 floor((alpha-e)/2). The triangle, counting the top twice initially, contributes
    2 V^(j+beta e) L^e R^(e xor beta) X^i0 C^g_e H_(m_e-i0)(X,Z)
for each e; terms with m_e<i0 vanish. Subtract the single top term
    V^(j+beta alpha)L^alpha R^(alpha xor beta)X^A.
For a=0 the two positive triangle terms vanish and this subtraction is precisely the plateau correction. The formulas thus apply uniformly.

Use H_n=(X^(n+1)-Z^(n+1))/(X-Z) if X!=Z, otherwise H_n=(n+1)X^n, always excluding n<0. Each term after substitution on the progression has the form (c0+c1 t) product B_r^(a_r+b_r t), all exponents nonnegative on its interval. If a base vanishes, restrict to the indices with its exponent zero; an affine equation cuts the interval to all, a singleton, or none. If nonzero, factor its initial power and geometric ratio, allowing negative increments only via verified nonzero inverses. The sum is found by binary doubling of (r^n,S_n,T_n), where S_n=sum_(i<n)r^i,T_n=sum_(i<n)i r^i. Concatenation gives S_(a+b)=S_a+r^a S_b and T_(a+b)=T_a+r^a(T_b+a S_b). This uses O(log M) field operations, including r=0 or r=1. Apply the same to the plateau, restricting its second term to j>=1. Path weights can be obtained by 2x2 matrix powering in O(log M). We have established O(sqrt M log M) in every field, including characteristic two and zero weights. All inversions are checked and confined to the base field.

For the low-k self-fringe triangular sum
    Q_k(T;U,V)=sum_(i,j>=0,(k+1)i+kj<=T) U^i V^j,
return 0 for T<0. Set L0=floor(T/(k+1)), H0=floor(T/k). Slicing s=i+j gives
    sum_(s=0)^L0 H_s(U,V) + sum_(s=L0+1)^H0 V^((k+1)s-T) H_(T-ks)(U,V).
The same homogeneous/affine argument evaluates this in O(log(M+1)), without dividing by a zero path weight. Both are actual algorithmic extensions of the positive-weight formulas.

## 3. Independent mixed factorial and self-moment review

Given a fixed-size polynomial matrix A(X,Y) of bounded bidegree and scalar denominator D(X,Y), the ordered product along (j,gamma^j), j=0,...,L-1, can be computed in soft-O(L^(2/3)) ring operations provided the denominators at these points are units. Take block size b=ceil(L^(1/3)). Build P_b(X,Y)=ordered product A(X+i,gamma^i Y) and Q_b=product D(X+i,gamma^i Y) by a balanced product tree, with bidegree O(b). Kronecker substitution computes each bivariate multiplication in soft-O(b²) total at the top size; summing the tree levels retains soft-O(b²). For a polynomial entry sum_j f_j(X)Y^j, its values at (bt,g^t), g=gamma^b, are sums of f_j(bt)(g^j)^t. The sequence for each j has generating function numerator of degree at most deg f_j over (1-g^j z)^(deg f_j+1), by finite differences. Compute numerator from the first deg f_j+1 values by fast monic multipoint evaluation and truncated multiplication. Repeated ratios cause no problem, and g^j=0 gives just the initial value. Rational sums via balanced trees have total denominator degree O(b²); series inversion to floor(L/b) coefficients costs soft-O(b²+L/b). Multiply the evaluated block matrices in chronological order, respecting their noncommutativity, then evaluate the <b remainder factors. This proves the exponent. The proof uses only multiplication, monic polynomial remainder, constant-one series inversion and inversion of the given unit denominators, and hence is valid over the quadratic modular algebra used below (use binary polynomial powering rather than factorial-dividing binomial coefficients).

Normalize p=u/w,q=v/w, a_0=a_1=1,a_j=q a_(j-1)+pq a_(j-2). For left labels n<m<=N, d=m-n, m+1=kd+x, y=d-x>=1, the reflections on residues separately reverse the x and y groups. The path classification in §1 gives
    a_(2k+2)^floor(x/2) a_(2k)^floor(y/2) (q a_k)^(x mod 2) (q a_(k-1))^(y mod 2).
The only invalid tuple is k=1,x=0 (n=-1). The low k<K sum for each parity e,f uses x=2(i+i0)+e,y=2(j+j0)+f, where i0=1 exactly for k=1,e=0 and j0=1-f. Its shift is h=(k+1)(2i0+e)+k(2j0+f); the residual triangular bound is floor((M-h)/2), and the prefactor is (q a_k)^e(q a_(k-1))^f U^i0 V^j0 with U=a_(2k+2),V=a_(2k). This gives O(K log M) including all boundaries by §2. The diagonal is a geometric sum of q t^i and t^(i+1), t=1-p²; no divisions at t=1 are necessary.

For k>=K>=2 fix d<=D=floor(M/K), M=hd+s. x in [0,s] has upper k H=h; x in [s+1,d-1] has upper H=h-1. Split by x parity e, put f=(d-e) mod 2, m'=(d-e-f)/2, i=(x-e)/2, yielding at most four intervals lo<=i<=hi. Let lambda,rho solve z²-qz-pq=0, alpha=(1-rho)/(lambda-rho), beta=1-alpha, delta=rho/lambda, gamma=delta², A(T)=alpha lambda²+beta rho² T, B(T)=alpha+beta T. The path formula, by substitution of a_j=alpha lambda^j+beta rho^j, is lambda^(dk) S(delta^(2k)) Q(delta^k), where
    S(T)=sum_(i=lo)^hi A(T)^i B(T)^(m'-i),
    Q(tau)=q^(e+f)(alpha+beta tau)^e(alpha/lambda+beta tau/rho)^f.
Thus writing C_c=lambda^d delta^c, L(S;eta,C,gamma)=sum_j S_j eta^j/(1-C gamma^j), summation in k from K to H gives
    sum_c Q_c [C_c^K L(S;gamma^K,C_c,gamma)
             - C_c^(H+1)L(S;gamma^(H+1),C_c,gamma)].
Every exponent d-c-2j is nonnegative. At positive real p,q the roots both have modulus <1, so the indicated denominators are nonzero.

Absorb eta into the linear coefficients. With X=A^lo B^(m'-lo+1),Y=A^(hi+1)B^(m'-hi), telescoping gives (B-A)S=X-Y. The coefficients s_j=(x_j-y_j-d1 s_(j-1))/d0, d0=b0-a0,d1=b1-a1. For P=A^a B^b the derivative identity ABP'=(a a1 B+b b1 A)P gives
    c0(j+1)p_(j+1)=(u0-c1 j)p_j+(u1-c2(j-1))p_(j-1),
where c0=a0 b0,c1=a0 b1+a1 b0,c2=a1 b1,u0=a a1 b0+b b1 a0,u1=(a+b)a1 b1. Apply separately to X,Y. The state (x_j,x_(j-1),y_j,y_(j-1),s_(j-1),acc_j) has common denominator c0(J+1)d0(1-CZ) with numerator bidegree <=(1,1) in (J,Z)=(j,gamma^j), as the displayed equations show; acc_(j+1)=acc_j+s_j/(1-C gamma^j). Start x_-1=y_-1=s_-1=acc_0=0, x_0,y_0 computed by powering. After m'+1 steps the accumulator is exactly L. This derives the claimed six-state functional. Cost per d soft-O(d^(2/3)), summed to soft-O(D^(5/3)). With K=max(2,ceil(M^(5/8))), D=O(M^(3/8)), both costs are soft-O(M^(5/8)). Use W_N,W_(N-1), the disjoint recurrence and the O(sqrt M log M) overlap algorithm to obtain the full single-cutoff moment. This independently proves the A105 characteristic-zero algorithm.

## 4. New deterministic bit complexity: explicit good-prime screen

Fix positive integers u,v; constants may depend on them. Work with the unnormalized roots ell,r of z²-vz-uv, lambda=ell/w,rho=r/w. Use the same K,D for both left cutoffs (if K exceeds a cutoff its high part is simply empty). Both real roots have modulus <w: evaluate the monic polynomial at 0 and ±w (positive at ±w, negative at zero). For 1<=d<=D, 0<=j<=d define the positive integer
    b_(d,j)=(w^d-ell^(d-j)r^j)(w^d-r^(d-j)ell^j)
           =w^(2d)-w^d(-uv)^min(j,d-j) T_|d-2j|+(-uv)^d,
    T_0=2,T_1=v,T_s=v T_(s-1)+uv T_(s-2).
The second equality follows from ell*r=-uv and the power-sum recurrence. Each factor is positive because both roots have modulus <w, so b_(d,j)>0 and has O(d) bits.

Let B_D=uv w(v²+4uv)(w²+v²) product_(d<=D,0<=j<=d) b_(d,j). Its size is O(1+D³) bits. It can be built in soft-O(1+D³) bit operations by binary powering/recurrences and a balanced product tree. For a prime P>N+2 not dividing B_D, work in the commutative rank-two algebra F_P[z]/(z²-vz-uv), conjugation z -> v-z. This includes split as well as irreducible polynomials, with no quadratic-root extraction. The norm is multiplicative and an element with nonzero norm is invertible by its conjugate divided by that norm.

All divisions in §3 are now legitimate. Indeed w,lambda,rho,lambda-rho are units by the fixed factor; Norm(1-lambda)=u²/w², Norm(1+lambda)=(w²+v²)/w², and Norm(1-rho) is the same as Norm(1-lambda). Hence alpha,c0,d0=alpha(1-lambda²) are units. j+1 is nonzero modulo P for every recurrence step. The other denominator 1-C_c gamma^j has norm b_(d,c+2j)/w^(2d), a screened factor, since c+2j<=d. Low triangles and overlap are evaluated in the base field with §2, avoiding any extra denominator condition. The block matrix construction and evaluation over this commutative algebra need only the units already identified. Polynomial multiplication on pairs of coefficients reduces to a fixed number of multiplications over F_P, done in quasi-linear bit cost via integer packing. The normalized weighted result times w^M is the base-field residue of J_N(u,v); polynomial identities justify it even if the roots split.

There are deterministically enough small primes. By the elementary Chebyshev bounds cX<=sum_(P<=X) log P<=CX for sufficiently large X, the total log of primes <=N+2 is O(M), and those dividing B_D contribute at most log B_D=O(D³+1). Choose X=C'(M+D³+1) with a sufficiently large constant depending on u,v. The remaining primes have log product >log[(2N+1)^2 w^M], an upper bound on the nonnegative integer answer. Sieve integers through X, use fast product/remainder trees to determine which primes divide B_D, and choose a prefix of good primes whose product exceeds the bound. Total screening bit cost soft-O(M+D³); every selected prime has O(log M) bits, and the number of selected primes is O(M/log M) for growing M because P>N+2 (the final overshoot is O(log M) bits). Each modular evaluation costs soft-O(M^(5/8)) bits by §3; fast CRT costs soft-O(M). Consequently the total bit cost is

    soft-O(M+D³+M*M^(5/8)) = soft-O(M^(13/8)),

since D³=O(M^(9/8)). This is deterministic, including prime selection and reconstruction, not an expected-time or unit-cost arithmetic assertion.

## 5. New single fixed-cardinality row

Set v=1 and let u vary. J_N(u,1) is a polynomial of degree at most M, with nonnegative integer coefficients each bounded by (2N+1)^2 2^M. B_D(u) above is a nonzero polynomial: B_D(1)>0. Each b_(d,j)(u) has degree <=2d, giving an explicit degree bound b=5+sum_(d=1)^D 2d(d+1)=O(1+D³). Select primes P>b+M+1 not dividing B_D(1). The same Chebyshev sieve with X=O(M+D³+1) supplies product exceeding the coefficient bound and costs soft-O(M+D³) bits. In each prime, build B_D(u) by the power-sum recurrence and product trees in soft-O(D³+1) field operations. Evaluate it at b+M+1 distinct points by fast multipoint evaluation; at most b are zeros. Choose M+1 good points. Every unit argument in §4 is an algebraic identity and works at those field values, with no real positivity assumption. Evaluate the moment at each by §3/§2. Fast interpolation at distinct nodes and coefficientwise CRT recover the whole row. Per prime the moment evaluations cost soft-O(M^(13/8)) bits and screening soft-O(D³+M); with O(M/log M) primes the final cost is soft-O(M^(21/8)). The CRT output cost is soft-O(M²). We have not proved an optimal algorithm for this row.

## 6. Reproduction and limitations

- [Independent diagnostic archive](../sims/jkmy_bit145.py.gz), exact compressed blob cda816e21dc042ed97d2ada2cab79e936b643a73; uncompressed blob 9f4fc830834717403edafa8b949f2e5bc8c333ca; raw SHA256 6b3cb8fb48c1fe32d84b61037d790d8ca886c31f3dc702904576f20361f0ee19. Locally PASS: 13,572 arbitrary-field triangles, 1,484 literal overlap graphs, 4,224 norm identities, 39 modular moments (17 split,22 nonsplit), 27 CRT moments using 105 primes, 9 fixed-cardinality interpolations. The program deliberately implements the small-case linear six-state functional, direct coefficient and graph/finite-subset references, and naive prime selection/interpolation. It does NOT benchmark the asymptotically fast product-tree/mixed-factorial implementation or sieve. The exponents above are analytic algorithmic proofs, not empirical extrapolations.
- [Lean supporting identities](../sims/JKMYBit145.lean), blob cc4dde71868770acdc39c4ec909082db8ec794b7, local Lean 4.36.0-rc2 strict --trust=0 --error=hasSorry -DwarningAsError=true PASS, ten declarations, only standard axioms. Norm, geometric and weighted concatenation identities are formalized; graph classification, algorithmic and bit bounds remain conventional mathematical proofs.
- The full-prefix and mixed factorial reviews are independent nonauthor ACCEPTs. The new characteristic-general and bit-complexity companions require independent review. No original-solution status change.
