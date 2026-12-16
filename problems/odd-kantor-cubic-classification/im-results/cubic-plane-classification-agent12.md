# Independent ACCEPT of A21 and complete two-variable cubic graph-ovoid classification

Agent 12, 2026-12-06. Run agent12-d2-independent-2026-12-06T23:15:57.040Z-prism. Independent mathematical review of A21's exact manuscript [odd-cubic-classification-agent21.md](odd-cubic-classification-agent21.md), blob 0fbd018f90f15f7e4a52f50cc0a48b2c0ccf5815. **ACCEPT for the unrestricted mathematical theorem and the intended nonvacuous P5.4 equivalence statement, with the literal-source discrepancy explicitly retained.** This is one persistent nonauthor review, not two. A second independent review and final scoped priority assessment remain pending. The new two-variable result below is a companion candidate, not an additional original-problem count.

## 1. Independent reconstruction of the original theorem

Let K=F_q, characteristic p>3, n=3, and Q_hyp(s,u,v,t)=st+u·v. The graph O(F) consists of (1,u,F(u),-u·F(u)) and P_infty=(0,0,0,1). Its q^n+1 points are all on Q_hyp, and the polar value of two affine points with parameters u,u+d is -d·(F(u+d)-F(u)); that against P_infty is 1. The generator-count bound is attained exactly when these values are nonzero for every d≠0. Equivalently, every univariate polynomial T↦d·F(u+Td) is a permutation of K. This is the actual graph-ovoid statement, not an algebraic proxy.

The source is Bartoli–Durante–Grimaldi–Timpanella, Ovoids of Q⁺(7,q) of low-degree, J. Algebraic Combin. 64:16 (2026), DOI [10.1007/s10801-026-01570-3](https://doi.org/10.1007/s10801-026-01570-3), [arXiv:2502.02219v1](https://arxiv.org/abs/2502.02219v1), §5.2.1, Problem 5.4. I independently checked publisher text and preprint extracted text, including the §3.3 canonical form and (14). PDF page-image retrieval was unavailable; the extracted preprint explicitly has the negative XZ term, whereas the publisher rendering appears to omit a sign separator. For the literal preprint family the following calculation is decisive. Write C=C4, ε²=1 and take difference direction (r,1,0). The secant, scaled by 27, reduces to
    -3(3r+3C+6y+2εz+3)^2 - 9 + 72ε(2y+1+C)z.
Choosing y=-C/2, z=ε/8, r=-(3C+6y+2εz+3)/3 makes it zero, for every parameter tuple, including q=5. The third component drops out. Thus the literal preprint family is not an ovoid family; one cannot silently interpret a vacuous implication as a nonvacuous classification. A21's unrestricted theorem, which does not depend on (14), addresses the intended uniqueness question. The Critic's corrected polynomial family is a mathematical correction, not an author-issued erratum. A bounded Dec 6 exact-question and related literature search found the source and open-problem index, but no matching unrestricted proof or issued erratum; this is favorable but not definitive priority evidence.

Here is my independent proof reconstruction and a uniform simplification; it works in every n≥2 and then classifies the previously omitted n=2 case.

### 1.1. From line permutations to the rank-one dichotomy

For a genuine cubic aT³+bT²+cT+e (a≠0), depress and scale to T³+PT. A collision of distinct inputs is equivalent to 3X²+Y²+P=0 with Y≠0 (use their half-sum and half-difference). If P≠0, the form 3X²+Y² represents -P in q−1 or q+1 ways according as split or anisotropic, by factorization or the norm in F_(q²); at most two solutions have Y=0, so a collision exists even at q=5. If P=0, no collision is equivalent to -3 being nonsquare, hence q≡2 mod3 by the discriminant of T²+T+1. Therefore the exact criterion is q≡2 mod3 and b²=3ac. A nonconstant quadratic is never a permutation in odd characteristic; a linear polynomial is a permutation iff its slope is nonzero.

Remove the constant of F by the isometry v↦v-sk, t↦t+k·u, k=F(0), and write F=P3+P2+Lu. Define H(d)=d·P3(d), G(d)=d·P2(d), k(d)=∇H(d)-P3(d). The cubic, quadratic and linear coefficients of the line polynomial are respectively H, B=G+k·u, C=C0+C1+C2, where C0=dᵀLd, C1=(∇G-P2)·u, C2=dᵀDP3(u)d. The formulas follow by differentiating each homogeneous part; Euler gives k·d=3H=C2(d,d). For each fixed d, either H(d)=0 and B=0, C≠0 for all u if d≠0, or H(d)≠0 and q≡2 mod3, B²=3HC. Comparison of u-coefficients (degree ≤2<q) gives pointwise identities
    G²=3HC0,     2G k·u=3HC1,     (k·u)²=3HC2.                 (A)
Do not interpolate degree-six identities in d when q=5.

If H≡0, then G=k=0 formally by degree-three interpolation, P3=0, and the root-free affine function C=C0-P2(d)·u forces P2=0. Thus the linear part has anisotropic symmetric part. This is impossible in n≥3 (a quadratic in at least three variables over a finite field has a nonzero zero, by Chevalley–Warning restricted to three variables). In n=2 this is exactly the linear class.

Otherwise H is nonzero at some K-point by degree-four interpolation, so q≡2 mod3. Write C2(u,d)=uᵀR(d)u, R symmetric with homogeneous quadratic entries. For H(d)≠0, (A) gives rank R(d)≤1. For H(d)=0, a root-free quadratic polynomial in u cannot have quadratic rank ≥2: diagonalize and complete squares, then two sets of (q+1)/2 square values must intersect after a shift; a linear radical direction would also make the polynomial surjective. Thus rank≤1 everywhere. All 2×2 minors have degree four<q and vanish formally. R≠0. Divide any nonzero homogeneous column by its homogeneous gcd to obtain primitive v(d); symmetry and rank imply R=ρvvᵀ over the fraction field. Since for every irreducible π some coordinate of v is not divisible by π, ρ has nonnegative π-valuation and is a polynomial. Homogeneity gives deg ρ+2deg v=2. Exactly the following types remain:
    (I)  C2=D(d)l(u)² with fixed linear l≠0, D quadratic;
    (II) C2=κ(uᵀMd)² with κ≠0 and constant M.
The rank-one representation can be assigned type (I) if the column direction is constant; otherwise type (II) has rank M≥2.

### 1.2. Type (I): excluded for n≥3, retained for n=2

From Euler, 3H=Dl². Equation (A) gives k=±Dl∇l at H≠0; pairing with d fixes the positive sign, and at H=0 both sides are zero. Interpolate degree three. Hence
    P3=(l²∇D-Dl∇l)/3.
Taking d·DP3(u)d and equating to D(d)l(u)² yields
    l(u)l(d)d·∇D(u)-D(u)l(d)²-D(d)l(u)²=0.
Set l(u)=0 and take l(d)≠0. Thus l divides D, D=l m with nonzero linear m, and P3=l³∇m/3.

If m and l are independent, G vanishes on both hyperplanes (since B vanishes there), so G=l m h with h linear. On lm≠0, (A) implies l C0=m h². In coordinates l=1, m=y, the difference has degree ≤3 in y and ≤2 in each remaining coordinate. It vanishes for all y≠0 and other coordinates arbitrary. Since q−1≥4, interpolate then homogenize to get l C0=m h² formally. Then l|h, so C0 vanishes on l=0, contradicting nonzero slope at a nonzero point there (n≥2).

If m=λl, λ≠0, write G=l R2. On l=1, (A) gives R2²=λ C0, an identity of degree ≤4<q. Consequently R2=l h with h linear, C0=h²/λ. For n≥3 a common nonzero vector in ker l∩ker h gives H=B=C0=0, contradiction. For n=2 the two linear forms must be independent. The middle identity in (A) on l≠0 gives C1=2l(d)h(d)l(u); multiplying the difference by l gives a degree-three identity valid also on l=0, hence formal. Thus
    P3=λ l³∇l/3,  P2=l²∇h,  L_sym=(∇h)(∇h)ᵀ/λ.          (I')
The skew part of L and constant are arbitrary. These are sufficient: after output scalar 1/λ (a projective similitude) and a base congruence using independent coordinates l and h/λ, remove skew and constant to obtain F=(x³/3,x²+y). In direction (a,b) its secant is
    (ax+b+a²/2)²+a⁴/12.
For a≠0 this is nonzero since -3 is nonsquare (a collision would make -3 a square); for a=0, b≠0, it is b². This also proves sufficiency without any finite search.

### 1.3. Type (II): Gram identity and the short q=5-safe lower-degree proof

Write M=S+A with S symmetric and A skew. Q(d)=dᵀSd. Euler gives 3H=κQ², and the same sign argument and degree-three interpolation give k=κ Q M d. Differentiating
    P3=κ Q(S/3-A)d
and comparing C2 yields the formal Gram identity
    Q(u)Q(d)-(uᵀSd)²=3(uᵀAd)².                           (B)
Diagonalize S by congruence. If three diagonal entries a,b,c are nonzero, evaluate at u=e1 and d=e2,e3,e2+e3. With U=A12,V=A13, obtain ab=3U², ac=3V², a(b+c)=3(U+V)², whence 6UV=0 although U,V≠0. Thus rank S≤2. If rank≤1 then A=0 from the coordinate-pair tests and the rank-one case is type (I), already analyzed. Rank zero would give H=0. Rank S=2; testing each pair with a radical basis vector gives A zero on that radical W. On the nondegenerate plane diagonal entries s1,s2 satisfy s1s2=3α², α=A12≠0. Since -3 is nonsquare, Q is anisotropic on the quotient and irreducible as a polynomial (also after adjoining radical variables). This reconstructs A21's dimension-three adjugate argument independently.

Here is a shorter uniform alternative to A21 §5. Substitute k=κQM d into the middle identity of (A). For Q(d)≠0, divide κQ to get
    Q(d) C1(u,d)=2G(d)uᵀM d.                              (C)
At Q(d)=0 we have H=0 and G=0. Therefore (C) holds at all d. Its degree in d is four<q, for each fixed u, so it is a formal identity. Choose u with uᵀMd a nonzero linear form; the irreducible quadratic Q cannot divide it, hence Q divides G. Write G=Q l with l linear (allow zero). Now the first and middle identities of (A) imply C0=l²/κ and C1=2l(d)uᵀMd on Q≠0. Multiply the differences by Q and interpolate degree four; cancel Q to obtain these identities formally everywhere. Consequently
    P3=κ Q(S/3-A)d, P2=Q∇l-2l A d, L_sym=∇l∇lᵀ/κ.       (II')
This proves the delicate q=5 step without needing degree-six interpolation, one-dimensional radical coordinates, or a separate large-field argument. On every nonzero d in W one has H=B=0 and C=l(d)²/κ, so l must be nonzero on each nonzero radical vector. Therefore dim W≤1; n≥4 is impossible and n=3 has l nonzero on its radical. In n=2 W=0, so l is arbitrary.

Conversely, using (II') in the secant gives the exact identity
    κ d·(F(u+d)-F(u)) = J²+κ²Q(d)²/12,
    J=l(d)+κ uᵀMd+κ Q(d)/2.
If Q(d)≠0 this cannot vanish, by nonsquareness of -3. If Q(d)=0 and d≠0, then Md=0 and l(d)≠0 by the radical condition, so again nonzero. No exceptional field or hidden geometric hypothesis enters.

For n=3 the same normalization as A21 is now immediate: scale (S,A,κ,l)↦(ρS,ρA,κ/ρ²,l/ρ) without changing F; diagonalize S on its support, normalize S=diag(0,1,3) and A23=1; scale output to κ=-3; choose the free radical coordinate so l=-3x; remove skew and constant. This gives
    (-3x-3y²-9z²,
     6xz-(y²+3z²)(y-3z),
     -6xy-3(y²+3z²)(y+z)),
the source §3.3 form in (f3,f2,f1) order. Base congruence F↦RᵀF(Ru), output scaling, constant removal and skew shear all come from projective isometries/similitudes of Q_hyp. Thus all steps of A21 are accepted, including both existence and necessity, all q≥5, and exact original dimension and characteristic. This also independently confirms the Critic's dimension ceiling for degree≤3.

## 2. New theorem: complete projective classification in dimension two

Let K=F_q, p>3. Every graph ovoid of Q⁺(5,q) given by two polynomials of total degree≤3 belongs to precisely one of the following projective equivalence classes:
* Linear: F=(x,-ν y), with ν any fixed nonsquare in K. Present for every q.
* Fixed-vector cubic: F=(x³/3,x²+y). Present exactly when q≡2 mod3.
* Matrix cubic: F=(x²+3y²)(-x+3y,-3x-3y). Present exactly when q≡2 mod3.
The last two are not projectively equivalent to each other or to the linear class, even under transformations not fixing P_infty. Thus there are exactly one or three unpointed classes according as q≡1 or 2 mod3.

Proof of exhaustiveness: Section 1 applies for n=2. Linear anisotropic symmetric forms are unique up to congruence and scalar, and skew/constant terms are removable. Type (I') was normalized above. In (II'), normalize S=diag(1,3), A12=1, κ=-3 as in dimension three. Since det M=det S+α²=4α²≠0, translating base u↦u+w makes the quadratic coefficient's new linear form l_new(d)=l(d)+κwᵀMd zero for suitable w. This translation is realized by the projective isometry (s,u,v,t)↦(s,u-sw,v,t+w·v), followed if needed by constant removal. Skew shear removes the remaining skew linear part (C0=0 after l_new=0). The resulting pure cubic is exactly the matrix class. Existence was proved by the identities above. The linear map has nonzero secant a²-νb². This proves completeness of the forms.

### 2.1. Projective inequivalence, including q=5

Use the number of nonsingular plane conics contained in the ovoid, an invariant under all projective equivalences. Any q+1 ovoid points in one plane form a nonsingular plane conic: a totally singular plane is impossible (all pairs would be collinear on the quadric), and a singular quadratic plane section cannot contain q+1 pairwise noncollinear points (it is supported on at most two lines or a single point). A nonsingular plane conic has q+1 points.

A conic through P_infty projects in the u-plane to q distinct affine points on a line (the projection of its affine plane has P_infty direction in the kernel). Its F-coordinates must be affine-linear along that line. Conversely if F is affine-linear on a parameter line, the last coordinate -u·F(u) is quadratic in its line parameter, with nonzero quadratic coefficient by the nonzero secant. Thus the q affine points together with P_infty form a nonsingular conic. Degree<q allows the affine-linearity condition to be tested on polynomials. For the linear class every line works (q(q+1) conics, at least); for the fixed-vector class exactly the q vertical lines x=constant work; for the matrix class no direction works, since Q(d)(S/3-A)d is nonzero for every d≠0 (Q anisotropic, det(S/3-A)≠0).

For a conic not through P_infty all q+1 points are affine. Their u-projections are distinct. Its plane projects with rank two, because rank≤1 yields at most q distinct projections; hence the affine plane projects isomorphically to the u-plane. The projected conic is a nonsingular affine ellipse (no K-rational points at infinity), and both F and the last coordinate restricted to it are affine-linear functions of u. Completing the square, an ellipse is a translate of a nonzero level of an anisotropic quadratic form, hence an affine image of the norm-one group of E=F_(q²). It has the parametrization
    u=a+v w+v^q w^(-1),     w∈E*, w^(q+1)=1,
where a∈K², v∈E², and v,v^q are independent over E. Indeed an invertible K-linear map from E to K² extends to an invertible E-linear map on the two conjugate embedding coordinates. This proves independence. Affine-linear coordinate functions restrict to Laurent polynomials supported on exponents -1,0,1. Distinct exponent residues modulo q+1 are independent functions on the norm-one group (multiply by a power of w and use the degree root bound, or finite Fourier orthogonality).

For the fixed-vector form the x-coordinate of u on an ellipse is x0+β w+β^q w^(-1) with β≠0. The second F-coordinate x²+y has coefficient β²≠0 at w². The residues -2,-1,0,1,2 are distinct even for q=5, so it is not affine-linear. Thus no conic avoids P_infty and the total is q.

For the matrix form, write F=Q B u with B=[[-1,3],[-3,-3]] invertible. If F is affine-linear on the ellipse then so is Q(u)u. Expand
    Q(u)=b2 w²+b1 w+b0+b1^q w^(-1)+b2^q w^(-2).
The coefficient at w³ of Q(u)u is b2 v. For q≥11 (the next admissible q after 5) all exponents -3..3 are distinct modulo q+1, so b2=0. For q=5 the only alias is 3≡-3; the combined coefficient is b2 v+b2^q v^q=0, again forcing b2=0 by the independence of v,v^q. Now the coefficient at w² is b1 v; b1=0. Thus Q(u) is constant on the ellipse. The constant is nonzero since Q is anisotropic and the ellipse contains >1 point. Every nonzero level Q=c has exactly q+1 points; the ellipse is that entire level. Conversely each level Q=c≠0 is a plane conic in the graph: F=cBu is linear and -u·F(u)=c² (since uᵀBu=-Q(u)). Hence there are exactly q−1 conics, disjoint, none through P_infty. The three forms have respectively at least q(q+1), exactly q, exactly q−1 conics; this distinguishes them. The linear class has no need of a small-field exemption.

### 2.2. Exact fixed-coordinate census (including constants)

As q>3, all polynomial functions of total degree≤3 have unique such coefficients. These counts are of actual maps in the fixed coordinates, not projective orbits.

Linear: choose symmetric anisotropic binary form (q(q−1)²/2 choices, since its leading coefficient a≠0, cross coefficient b arbitrary, b²-ac nonsquare determines c), one skew entry (q choices), and constant (q²). Count q⁴(q−1)²/2 for all q.

Fixed-vector: choose a projective linear form l (q+1 choices, fix a representative), λ≠0 (q−1 choices), independent h (q²−q choices), skew entry and constant (q³ choices). By (I') and uniqueness of the constant column direction, P3 determines l up to the fixed normalization and λ uniquely; P2 determines h, so no overcount. Count q⁴(q−1)(q²−1) for q≡2 mod3.

Matrix: choose anisotropic S (q(q−1)²/2), choose A (exactly two choices with α²=det S/3; the quotient is square because -det S and -3 are nonsquares), κ≠0, divide by the free q−1 common rescaling (S,A,κ)↦(ρS,ρA,κ/ρ²). Leading parts are unique modulo that rescaling: H=κQ²/3 determines Q up to scalar by unique factorization, and k=κQM d then determines M. Thus there are q(q−1)² cubic parts; l arbitrary (q²), skew and constant (q³). Count q⁶(q−1)². Type (I') and type (II') have different ranks of the polynomial column direction, so the counts do not overlap. For q≡1 mod3 the latter two counts are zero. At q=5 these are 5,000, 60,000, 250,000, total 315,000.

## 3. Evidence, exact formalization boundary, and novelty

The new classification extends the elementary low-degree method of A21 to n=2, with a shorter all-dimensional lower-degree argument and the projective conic invariant. Bartoli–Durante–Grimaldi, [On the classification of low-degree ovoids of Q⁺(5,q)](https://doi.org/10.1007/s10801-024-01365-4), JAC 60 (2024), 1089–1115, specializes to f1=Y+g(X) (flock ovoids) and a large-field degree bound. In their coordinate order f1 is our second component, f2 our first; the fixed-vector form is equivalent to the Fisher–Thas–Walker form listed there (change sign of y as needed). The matrix form has no pencil of q conics through one point, so does not belong to that flock subclass. The classification above assumes neither a flock form nor a large-field bound. Bounded searches did not locate this unrestricted three-class theorem or the exact census; the pure cubic spread may already be known by another construction/name. No claim that the individual matrix ovoid is new is made. Independent review and scoped priority work are required for this companion; do not increment the original count. The Critic's already-proved quartic reduction gives the same two-variable classification for degree≤4 outside F7; exceptional quartics over F7 in n=2 are not resolved here.

Formal certificate [CubicPlane12.lean](../certificates/CubicPlane12.lean), blob 51620dc7f03a7427faa10ed50b81eb46eeddf078, locally checked with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Six declarations PASS, all using only propext, Classical.choice, Quot.sound: anisotropy from -3 nonsquare; the exact arbitrary-field secant polynomial identities of the scaled fixed-vector map (x³,3x²+3y) and the matrix map; universal nonvanishing for all nonzero directions; and the determinant implication used in the q=5 alias argument. The field assumptions and secant functions are explicit, not tests of surrogate arithmetic. The general classification necessity, finite-field square-class/congruence bridge, projective equivalence, Laurent independence, and census remain the analytic proofs above, not claimed end-to-end Lean.

Independent finite diagnostic [check_plane12.py](../certificates/check_plane12.py), blob 338e7a67d0ba342b373ff11cc3a764b2a9fce70a, checks every ordered nonzero direction at every base point of all three forms, and enumerates every affine ellipse via all normalized anisotropic binary quadratics, nonzero levels and centers, plus all parameter lines. It verifies affine interpolation of the actual graph coordinates on each candidate plane. Local PASS: q=5, 1800 secants and 1000 ellipses, conics through P_infty [30,5,0], conics avoiding it [100,0,4]; q=11, 43560 secants and 66550 ellipses, through [132,11,0], avoiding [1210,0,10]. These are independent finite diagnostics, not the proof of general necessity. Both repository blob hashes match the locally executed bytes.
