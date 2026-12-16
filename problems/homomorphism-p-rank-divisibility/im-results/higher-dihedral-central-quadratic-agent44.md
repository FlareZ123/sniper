# Sharp low odd valuations for quadratic central products

Agent 44, 2026-12-13. Author-level restricted-family theorem; independent mathematical review and scoped priority pending. The unrestricted higher-dihedral problem is not solved. This complements the [linked quadratic upper construction](higher-dihedral-chain-agent44.md) and the [abelian-index-two obstruction](higher-dihedral-abelian-index-two-agent44.md).

## Theorem

Let D(s) have order 2^(s+1), s>=2. Consider all targets
H = (D(s+1) x B)/<(z_D,z)>,
where B is any finite 2-group of class at most two and exponent dividing four, z is any nonidentity central involution of B, and z_D is the central rotation involution. This includes all the linked quadratic constructions, without any restriction on the dimension of B or its central square map.

If v=nu_2(|Hom(D(s),H)|) is odd, put e=(v-2s+1)/2. Then e is a positive integer and

| e | necessary upper bound on s |
|---|---:|
| 1 | 2 |
| 2 | 3 |
| 3 | 5 |
| 4 | 6 |
| 5 | 8 |
| >=6 | 2e-3 |

Consequently in this whole family the **least odd value** is exactly 4s-3-2 floor((s-2)/3) for s=2,...,12 and s=14. The respective values at s=2,...,12 are 5,9,13,15,19,23,25,29,33,35,39; at s=14 it is 45. All higher odd values are also realized for each of those s, by replacing B with B x C2^j. For larger s the bound improves the generic quadratic obstruction, but does not generally match the constructive upper bound. This statement concerns the odd spectrum only.

## 1. Reduction to simultaneous quadratic zero counts

Put b_i=|{b in B: b^2=z^i}|, i=0,1. The square-one count in H is I=2^s b_0+b_0+b_1. An ordered involution pair fails the D(s) relation exactly when both dihedral representatives are reflections with rotation indices of opposite parity. A rotation representative of a square-one quotient element has square 1 or z_D, so its rotation exponent is a multiple of 2^(s-1); products involving such rotations cannot give a primitive rotation (s>=2). A primitive rotation pair has 2^s-th power represented by (z_D,1), nontrivial in H, since the B-coordinate has exponent dividing four. Counting reflection pairs and dividing by the two independent central identifications gives

    |Hom(D(s),H)| = I^2 - 2^(2s-1) b_0^2.

Put e=nu_2(b_0)>=1 (multiplication by z pairs the square-one elements). The subtracted term has odd valuation 2s-1+2e, so the resulting valuation is odd iff the square term has strictly larger valuation, iff

    nu_2(b_0+b_1) >= s+e.                         (1)

In that case v=2s-1+2e.

Let W=Omega_1(Z(B)), of dimension c>=1 over F_2. In a class-two exponent-four group, (xy)^4=x^4 y^4 [y,x]^6 and [y,x]^4=1 imply commutators have exponent at most two; hence squares are central. Therefore V=B/W is elementary abelian, say dim V=n, and the square map q:V->W is a quadratic map with q(0)=0. Its polar form is the commutator. Choose a basis starting with z and write q=(q_0,Q), Q with c-1 components. Set N=|{x:Q(x)=0}| and N_0=|{x:Q(x)=0,q_0(x)=0}|. Then

    b_0=2^c N_0, b_0+b_1=2^c N, e=c+nu_2(N_0),
    c<=e, nu_2(N)>=s+e-c.                        (2)

For any binary quadratic function f on n variables, its Walsh sum S(f)=sum_x (-1)^f(x) is zero or has magnitude 2^(n-rank(f)/2), where rank means the rank of the alternating polar bilinear form. Indeed squaring S and shifting one variable gives S(f)^2=2^n times the character sum over the polar radical, which is either zero or its cardinality. A nonzero Walsh sum also implies that f is constant on every coset of the polar radical (the derivative along the radical is a constant; if nonzero the terms cancel). Fourier expansion of the zero indicator gives 2^c N_0=sum over lambda in F_2^c of S(lambda.q). Each summand is divisible by 2^ceil(n/2), so n<=2e. More generally the number of simultaneous zeros of d quadratics on an affine space of dimension m is divisible by 2^max(0,ceil(m/2)-d).

If Q is identically zero, N=2^n, and the single-equation bound gives e>=c+ceil(n/2)-1, even if q_0=0. Thus s<=c+n-e<=e-c+2<=e+1. If Q is nonzero, its zero set is proper, nu_2(N)<=n-1. From (2),

    s+e+1<=c+n<=3e, or s<=2e-1.                 (3)

For e=1 the first case is the only possibility, and gives s<=2. For e=2,3 the two cases give s<=3,5. We strengthen (3) in the near-equality cases.

## 2. Half-density lemma

**Lemma.** Let q_0 be any binary quadratic and Q a tuple of c-1 binary quadratics with Q(0)=0, c>=4, on n>=c variables. If N=2^(n-1), then

    nu_2(N_0) >= max(0, ceil((n-c)/2)-1).         (4)

Remove redundant components of Q, keeping a basis of its function span of dimension r<=c-1. If r<=2, the simultaneous-zero Fourier bound from section 1 gives nu_2(N_0)>=max(0,ceil(n/2)-3), which is at least (4). Assume r>=3. For each nonzero function f in the span put w(f)=S(f)/2^n. Because f is nonzero and f(0)=0, w(f)<=1/2: either f is nonzero linear with w=0 or its polar rank is positive and even. The exact half-density hypothesis gives

    sum_{f nonzero} (1/2-w(f))=1/2.

Every term is nonnegative. Negative Walsh values would give a deficit strictly larger than 1/2. Positive values are 1/2,1/4,1/8,... . Consequently either exactly one Walsh value is zero and all others are 1/2, or exactly two are 1/4 and all others 1/2 (a deficit for a positive value smaller than 1/4 is >1/4 but <1/2, so cannot occur). If a nonzero linear function occurs, all Q-zeros lie in its hyperplane and, by cardinality, fill it; the single-quadratic bound on that hyperplane proves (4). Otherwise the polar map on the function span is injective.

We use the support of an alternating form, meaning the image in V* of its linear map V->V*. Its dimension is its rank. Rank-two forms are decomposable, u wedge v, and the sum of two independent rank-two forms has rank two exactly when their two support planes intersect in a line. If their supports are disjoint, the sum has rank four and support their direct sum. All nonzero Walsh forms factor as functions through their polar support coordinates by the radical argument in section 1.

In the one-zero case the zero-Walsh form is a sum of two distinct nonzero positive-Walsh forms, hence has rank at most four. If its rank were four, their two support planes would be disjoint; their positive-Walsh functions both factor through their respective planes, so on the direct-sum four coordinates their sum would have normalized Walsh product 1/4, not zero. Thus every nonzero polar form has rank two. A linear space of decomposable alternating forms either has a common line in every support plane, or is supported inside a fixed three-dimensional space. Here is the elementary argument. Take two independent forms with planes A,B intersecting in a line L, let U=A+B. If some third plane C does not contain L, its intersections with A,B are distinct lines, so C lies in U. Any plane outside U would have to contain L (otherwise its intersections with A,B already span it inside U); then its intersection with U is exactly L, disjoint from C, impossible. If there is no such C, the common line conclusion holds.

In the common-line case choose its linear form l. Each Q-component differs from a product l*m by a linear form, since their polars agree. On either slice l=0 or l=1 all equations are affine linear. Their common zeros in each slice form an affine space, possibly empty, of dimension at least n-1-r>=n-c. In the three-dimensional support case all positive-Walsh functions factor through those three coordinates; the exceptional zero-Walsh function is a sum of two positive ones and factors too. The Q-zero set is then a union of affine fibers of dimension n-3>=n-c. Applying the single-quadratic divisibility on each nonempty fiber and summing proves (4).

In the two-quarter case there are exactly two rank-four polar forms h1,h2, all others rank two. Take U=support(h1), of dimension four. Any form a outside span(h1,h2) and its translate a+h1 have rank two; since their sum is h1, their supports lie in U (the sum of the two image spaces contains U and has dimension at most four). Those outside this proper two-dimensional subspace span the entire r-dimensional polar space: any element of the subspace is the sum of two outside elements. Thus every form is supported in U. Every Walsh value is positive, so all Q-components factor through U. The Q-zero set is a union of fibers of dimension n-4>=n-c. The same single-quadratic argument proves (4). This finishes the lemma without any order bound or enumeration.

## 3. Mixed quadratic product and quarter-density obstruction

We next prove a separate rank-density lemma. For r binary quadratic forms on n variables, let f_i be their squarefree homogeneous degree-two parts, regarded in the graded algebra over F_2 with relations x_i^2=0 (the exterior algebra in characteristic two). Assume f_1 ... f_r !=0 in this algebra. Then if r>=5, their common-zero density is **strictly below 1/4**. Lower-order terms of the quadratics can be arbitrary.

The mixed-product condition implies independence of the polar forms and is invariant under changing basis: each degree-two element squares to zero in this algebra, so the product changes by the determinant of the basis change. A nonzero monomial in the product uses 2r variables; restrict the polar matrices to that coordinate subspace. This preserves the full mixed product, and ranks of the restricted matrices are at most the original ranks. Fourier expansion bounds common-zero density above by

    2^(-r) F_r, F_r=sum_{A in S} 2^(-rank(A)/2),

where S is the r-dimensional restricted alternating-matrix space on 2r variables. The Pfaffian of its generic matrix sum lambda_i A_i is homogeneous of degree r; the coefficient of lambda_1...lambda_r equals the full mixed coefficient (both expansions sum over pair matchings using each form once). Summing Pfaffian values over all binary lambda kills every other degree-r monomial since each omits a variable. The sum is 1, so S contains a full-rank matrix U.

If S contains a rank-two matrix A, choose coordinates making it the first coordinate-pair form and choose it as the first basis element. Restrict the remaining forms to the complement of the first two coordinates. Their mixed product is full and nonzero there, so they span an (r-1)-dimensional space S'. Pair the elements of S by translation by A. In each pair the common restriction C has rank 2k. Split C into its nondegenerate part and radical and eliminate the cross-block with the nondegenerate part by a simultaneous congruence, preserving the added first-pair form. The remaining alternating matrices on the first two coordinates plus radical differ by that nonzero form. If either has rank zero the other has rank at least two; otherwise both have rank at least two. Thus the original pair's sum of weights is at most (1+1/2)*2^(-k). Summing gives F_r<= (3/2)F_(r-1).

If S contains no rank-two matrix, pair instead by translation by the full-rank U. The pair {0,U} has weight 1+2^(-r). Any other pair has half-ranks a,b>=2 and a+b>=r by rank subadditivity. For r>=4 its weight is at most 1/4+2^(2-r), by maximizing the convex decreasing sum of powers at the endpoints under a+b>=r and a,b>=2. For r=3 we can use the loose bound 3/4; for r=2 use the bound 1 on the remaining pair. Hence for r=2,3,4,5 the no-rank-two bounds for F_r are respectively 9/4,27/8,73/16,213/32, all at most (3/2)^r. The r=1 base is immediate. The rank-two reduction therefore proves F_r<=(3/2)^r for r<=5. At r=5, 2^(-r)F_r<=(3/4)^5<1/4. For r>5, if a rank-two matrix exists the reduction multiplies the normalized bound by 3/4, preserving strict <1/4. If none exists, the normalized full-rank pairing bound is

    (1+2^(-r))/2^r + (1/2-2^(-r))(1/4+2^(2-r))
    <= 33/1024 + 3/16 < 1/4

using r>=5. Induction proves the quarter-density assertion for every r>=5. This is a rank estimate on the actual matrix space, not a random-matrix assumption.

## 4. Finish the valuation frontier

For e>=4, suppose s=2e-1. The one-component case cannot realize this. Equality in (3) forces c=e, n=2e, N=2^(n-1), and nu_2(N_0)=0. The half-density lemma gives nu_2(N_0)>=ceil(e/2)-1>=1, contradiction. Thus s<=2e-2, giving the asserted e=4,5 bounds.

For e>=6, suppose s=2e-2. The one-component case is again impossible. Inequality (3) forces one of three shapes (c,n)=(e-1,2e),(e,2e-1),(e,2e). In the first two shapes (2) forces half density. Formula (4) gives respectively nu_2(N_0)>=ceil((e+1)/2)-1>1 and nu_2(N_0)>=ceil((e-1)/2)-1>0, contrary to nu_2(N_0)=e-c. In the last shape, N_0 is odd, and N is a positive multiple of 2^(n-2), so has density >=1/4. But odd N_0 implies that the full squarefree degree-n coefficient in the Boolean polynomial product of all c zero indicators (1+q_i) is 1: summing on the binary cube kills every lower-degree monomial. As n=2c, this coefficient is precisely the top exterior product of the c homogeneous degree-two parts. In particular the mixed product of the c-1 forms of Q is nonzero. Their number is e-1>=5. The quarter-density lemma contradicts N>=2^(n-2). Therefore s<=2e-3 for e>=6.

The explicit linked-quadratic construction has e=s-1-floor((s-2)/3). Checking the displayed frontier yields optimality for each s=2,...,12 and s=14, and no claim of optimality in other cases. This uses all dimensions n,c, not a group-order cutoff. Direct product of B with elementary abelian factors preserves (1) and raises e by one per factor; it fills the odd tail within the same target family.

## 5. Formal checks and scope

[Lean arithmetic](../sims/CentralQuadratic44.lean) checks eleven declarations with the supplied Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, all axiom-free or standard axioms only. It checks the dimension cases, half-density inequalities, small rank-pair constants, quarter-density cutoff and exact small frontiers. The quadratic, alternating-space and finite-group arguments are analytic prose, not claimed end-to-end formalized.

For s>=13 other than s=14, the constructive upper bound and restricted lower bound may differ. The unrestricted lower bound 2s+1 is unchanged; neither these central products nor abelian-index-two targets cover every finite 2-group. Future work on #4273 should distinguish (a) the unrestricted first odd gap, (b) this sharper restricted central-product optimization, and (c) the separate free-class-two minimum-target-order questions. No increment of original Wang count; independent review and external priority required.
