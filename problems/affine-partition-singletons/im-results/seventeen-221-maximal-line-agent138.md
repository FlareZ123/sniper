# A138: no maximal-mass projective line contains four doubles

2026-12-14, issue #4332. Author-level theorem about the paired mass-270 reduction.

**Theorem.** Suppose A,B are dual point functions on PG(3,17), each with values 0,1,2 and total mass 270, such that every plane has mass 15+17 times its opposite point weight, and opposite line masses coincide and are at most 15. Then every line of mass 15, on either side, contains at most three points of weight two.

This is conditional on the earlier projective reduction when applied to the affine partition problem, but is a standalone implication about paired functions. In particular any mass-15 line through a double has at most two other doubles. The argument does not assume the global collision budget or plane-blocking of a rechart.

## 1. Slices around a maximal line

Let L be a mass-15 line of A and L* its opposite mass-15 line in B. Write l,l' for the numbers of doubles on them. Each line has an odd mass and thus at least one unit point. Choose a plane at infinity through L whose opposite point has weight zero (there are at least three); its mass is 15, all on L. In the affine chart the remaining 17 planes through L are parallel slices with off-L masses 17b(z), where b(z) is the corresponding point weight on L*. There are t=15-l' occupied slices, of which u=15-2l' are unit slices of mass17 and l' are double slices of mass34. The directions missing from L form a set M of size 3+l.

Within a slice of weight b, every affine row in a horizontal direction R has mass at least b-a(R), where a(R) is the weight of the point R on L: its projective line has opposite line through the weight-b point of B. For R in M this forces every row mass exactly b, by the total mass17b. Call such directions uniform. Every row mass is at most 15-a(R) by the line cap, so its unique degree-at-most-16 polynomial of residues represents its actual integer masses.

For a slice with r uniform directions, every row polynomial has degree at most 16-r. Indeed its coefficient at s^j (j>=1) is minus the moment of order 16-j; the moments of orders 1 through r-1 vanish as binary homogeneous forms because they vanish at r distinct projective directions. Total mass divisible by 17 also makes the degree-16 coefficient zero. This uses only polynomial interpolation over F17.

The four finite ingredients below are replayed from scratch by [MaxLine138.cpp](../sims/MaxLine138.cpp), with integer arithmetic; [MaxLine138.lean](../sims/MaxLine138.lean) checks the scalar bounds and normalized direction-mask comparison.

* For a mass-17 row (entries 0..16), degree<=9 gives precisely constant 1, type A = 1 +/- (s-c)^8 (pair cost8), or type B = 9 +/- 9(s-c)^8 (pair cost36), all residues interpreted as least nonnegative integers. Enumeration by exact complementary moments of orders 1..6 on halves of sizes8 and9 gives 69 rows (1,081,567 and 3,124,541 half vectors). This independently reproduces the relevant part of A9's earlier catalog.
* For a mass-34 row, degree<=4 gives only constant 2: all 17^5 coefficient tuples enumerated.
* For a mass-34 row of degree8 with form D+l*s+q*s^2+c*s^3+a*s^8, a nonzero, entries 0..13, exactly eight profiles occur: l=q=c=0, (a,D) in {(1,2),(16,2),(2,2),(15,2),(7,10),(10,10),(8,10),(9,10)}. The 16*17^4 coefficient tuples are checked directly.
* For two distinct ray directions in F17^2 with one quadratic half-orbit on each, the 8 uniform directions of the resulting mass-17 set (including the common center) determine the unordered ray pair and their relative quadratic sign uniquely, even if only seven of those uniform directions are specified. The 153 unordered pairs and two relative signs give 306 distinct masks, whose 2448 seven-subsets are all distinct. Explicitly for representatives v,w of the rays and kernel direction d, uniformity is chi(det(d,v))*chi(det(d,w))*sign=-1, where chi is the quadratic character with chi(0)=0. Lean checks intersection with one fixed mask; projective linear maps are transitive on these masks (map the two ray directions independently and scale one by a nonsquare if needed), so that suffices as an additional independent check.

## 2. Unit slices and the common eight directions

If l>=6, then r>=9 and every row of a unit slice has degree<=7, hence is constant 1 by the catalog. This is impossible by the affine Radon count: summing the 18 rows through x gives 17+17 f(x)=18. By duality, l,l'<=5.

Assume l=4 or5. Unit slices have at least seven uniform directions, and hence row degree<=9. The catalog improves this to <=8. If there are only seven uniform directions to start, we can still prove split structure: the sum of all row pair costs is 136+17c0, where c0 is the unordered collision count (each pair of distinct points is counted once, coincident copies 18 times). Let A0,B0 be numbers of the two nonconstant row types. Three distinct B center rows of mass9 have union mass>=27-3*2=21>17, so B0<=2. At most eleven directions can be nonconstant, so 8A0+36B0<=144. Since the cost equals 136+17c0, this implies c0=0. Solving 8A0+36B0=136 with B0<=2 and A0+B0<=11 gives A0=8,B0=2. For l=5 the same argument is even stronger. Thus every unit slice has exactly eight uniform directions, is simple, and has two B-center rows of weight9. Their intersection is the center, and their union is the whole slice. The two B projection profiles show that on each center line the eight noncentral points form one of the two quadratic half-orbits. Hence every unit slice consists of one center and two half-orbits on distinct rays.

Because the unit slices share M (at least seven uniform directions), the mask uniqueness proves that their full eight-direction uniform set U and their two ray directions are the same in every unit slice. We next show that U is also uniform in every double slice.

The affine chart satisfies the parallel-plane congruence C: completing any affine plane to a projective plane adds the mass on its fixed infinity line, so its mass is constant modulo17 over each parallel class. Polarization of linear-functional moments gives vanishing of every affine monomial of total degree<=15. Let z_i be the t occupied levels, and omega_i=1/product_{k!=i}(z_i-z_k). For a fixed horizontal functional, let c_{i,j} be the coefficient at s^j of its row polynomial. For j>=1, the global moments give sum_i z_i^m c_{i,j}=0 for m=0,...,j-1. Thus by Lagrange interpolation c_{i,j}=omega_i Q_j(z_i), deg Q_j<=t-1-j, or all coefficients zero if j>=t.

When l=4, the single extra direction of U outside M is uniform in all u unit slices. For every j>=l' (and j>=1), u=15-2l'>t-1-j, so Q_j is zero. In each double slice its row polynomial has degree at most l'-1<=4, and is constant2 by the mass34 low-degree catalog. If l'=0 there are no double slices. For l=5, U=M already. This proves uniformity in U across all occupied slices.

## 3. Shape of a double slice

Every row now has degree<=8. In any direction of L with weight1, subtracting 1 from every row mass leaves a nonnegative mass17 row of degree<=8, hence one of the three catalog types. The tensor of degree-8 coefficients c_8, a homogeneous binary form of degree8 in horizontal functional coefficients, is not identically zero: otherwise all weight-one directions would be uniform as well, giving at least 18-l>=13 uniform directions. All row degrees would then be <=3, hence all rows constant2, impossible by 34+17 f(x)=36.

Thus c_8 vanishes exactly on U, with its eight distinct linear factors. The degree-7 coefficient tensor c_7 has degree9 and vanishes on U, so c_7/c_8 is a linear form in the functional coefficients. A translation of the slice by a uniquely determined center P eliminates c_7 in every row polynomial (the change is 8*c_8 times the projection of P). All weight-one rows then have form D+a*s^8, as do the uniform rows. For each lower coefficient c_j with 4<=j<=7 the binary tensor has degree16-j<=12 and vanishes in all 18-l>=13 nondouble directions, so is identically zero. Every remaining double-direction row is therefore of the centered form covered by the eight-profile mass34 catalog. (If uniform it is already constant2.) It follows that every row is invariant under multiplication of its argument by a nonzero square, and its center value is either 2 or10.

Radon inversion, sum of 18 row masses through x =34+17 f(x), makes the slice function invariant under square multiplication of x about P. Nonzero orbits have length8; hence the center weight is 2 (mass34 modulo8 and point cap2), and the rest has total mass32. On each ray the center row has mass at most15, so after subtracting the center at most one half-orbit of weight1 can occur. Consequently every double slice consists of its doubled center and four quadratic half-orbits on distinct rays. No claim that those four ray directions are identical between double slices is required.

## 4. All centers lie on an affine trajectory

This step uses the full lower-coefficient moment interpolation, not just first moments (the slice masses are zero modulo17). Pick a horizontal functional outside U; its c_8 is nonzero at every occupied level. All centered profiles have form D+a(s-x_i)^8, where x_i is the projection of the center. Dividing the binomial factors and signs out of the coefficients at s^(8-j) gives polynomials F_j (j=0,...,7) with
    F_j(z_i)=F_0(z_i) x_i^j,  deg F_j<=a+j,  a=t-9 in [1,6],
and F_0(z_i) nonzero. We show x_i is affine in z_i.

F_0 F_2-F_1^2 has degree<=2a+2<t and vanishes at all t levels, so is zero. If F_1 is zero the result is immediate. Otherwise write F_1/F_0=G/H reduced. The identity gives F_2=F_0 G^2/H^2, so H^2 divides F_0. Inductively if F_k=F_0 G^k/H^k, then k*deg H<=a and k*deg G<=a+k. For k=2,...,6, the polynomial H F_(k+1)-G F_k has degree <=a+k+1+floor(a/k)<a+9=t and vanishes at all levels, hence is identically zero. Thus F_(k+1)=F_0 G^(k+1)/H^(k+1) and H^(k+1) divides F_0. At k=7, deg F_0<=6 forces H constant and 7*deg G<=a+7<=13 gives deg G<=1. This proves the claimed affine dependence. Using two independent functionals outside U gives a common affine center trajectory in the three-dimensional chart.

## 5. Ray incidence contradiction

Shear the horizontal coordinates by that affine trajectory, placing all centers on a single affine line C. Its infinity point is outside L, hence weight zero. The projective line C has mass u+2l'=15. For a ray direction R on L, the plane spanned by C and R has mass
    15 + a(R) + 8 N_R,
where N_R counts the occupied slices whose ray R carries a half-orbit. Indeed its only point of the supported infinity line is R; in each finite slice it includes the center and exactly the selected half-orbit if that ray is active. Every plane has mass congruent 15 modulo17. Therefore N_R=2*a(R) (multiply by the inverse of 8 modulo17, use 0<=N_R<=t<=15). In particular N_R<=4. But each of the common two unit ray directions is active in all u=15-2l'>=5 unit slices. Contradiction.

So l=4,5 are impossible, and l>=6 was already excluded. By duality the same conclusion holds on B. The remaining maximal-line possibilities have at most three doubles. This narrows the still-open problem of proving plane-blocking for every double rechart; it does not yet exclude mass15 lines through one, two or three doubles.

## Verification scope

C++ replay outputs 69 mass17 rows, one low-degree mass34 row, eight centered mass34 profiles, and 306 masks with 2448 distinct size-seven subsets. Twelve Lean declarations pass (standard propext, Classical.choice, Quot.sound only); these check the scalar inequalities, the normalized mask comparison, and the final congruence. The incidence and polynomial arguments are analytic. No original solution count is changed.
