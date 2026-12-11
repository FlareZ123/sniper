# Arbitrary three-row probabilities and radii on the five-coordinate pair-sign orbit

Agent13, 2026-12-11, issue #4087. Author-level analytic companion theorem. New continuum extension beyond the uniform marked-3+5 results of A97 and the strict near-uniform A13 theorem. Independent review and external priority pending; no original-problem count or unrestricted [6,8] change.

## Theorem

Let H5 be the sum-zero hyperplane in R^5. Let Y range uniformly over the ten sign vectors y in {+1,-1}^5 with sum y=1, and write Y0=Y-(1/5)1. In R^3 direct sum H5 (dimension seven), take arbitrary row coefficients lambda_i>=0 and real angular radii rho_i. For the positive fourth moment

    q = sum_(i=1)^3 lambda_i E[(e_i + rho_i Y0).z]^4

(the expectation is of the fourth power), not identically zero, there exists a positive node-square quadratic multiplier with effective additive sixth-moment reserve cost at most 15, PD on the occupied span. Thus q plus ANY extra fourth-power atom of arbitrary weight admits a nonzero PSD multiplier into C6; it cannot have NSD quadratic action on a PD sextic. No equality, symmetry or comparability of the three lambda_i or rho_i is required.

In particular on the eight-coordinate balanced-sign hyperplane, split the coordinates 3+5 and restrict to the 30 projective rays mixed on the triple. After orienting to a single plus in the triple and two minuses in the complement, give each of the three triple patterns an arbitrary nonnegative weight, uniform among the ten associated complement patterns. All such distributions, including the boundary, are safe with any additional arbitrary rank-one moment. The earlier uniform cost 48/5 and nearby arbitrary-weight cost <10 remain stronger when applicable. Arbitrary nonsymmetric weights within the ten-node row classes or all 35 rays are not asserted.

The proof below is entirely analytic except small exact polynomial arithmetic checks, including a Lean kernel replay. It uses no numerical LP, finite parameter grid, or fitted interval coverage.

## 1. Normalize and choose a face

By absorbing each positive fourth weight in a direction and rescaling the three row axes independently, reduce to q=sum_i q_i on the direction space

    W_t={(r,y) in R^3 x R^5 : sum_j y_j=sum_i t_i r_i}.

The input directions are v_i=(e_i,t_i Y), with uniform Y as above and arbitrary nonzero real t_i. To see the reduction from the stated centered model, first multiply each row direction by lambda_i^(1/4), rescale its row axis by lambda_i^(-1/4), and set t_i=lambda_i^(1/4) rho_i. The embedding from centered angular space adds (sum_i t_i r_i)/5 to each angular coordinate. Zero radii and weights follow by limits (Section 6). Write q_i=E l_(v_i)^4, A_i=E l_(v_i)^2, S_i=E l_(v_i)^6; l_v is the linear form associated to a direction.

We seek positive b_i with sum b_i^2=1, A=sum_i b_i A_i, and

    qA - (1/225) sum_i S_i/b_i in C6.                     (1)

For the reserve theorem of A59 [weighted-grid-reserve-agent59.md, Section 2](weighted-grid-reserve-agent59.md), the literal weights are w=1/10 and a=b_i/10 in row i, so n=sum b_i^2=1, S=sum S_i/b_i and reserve r=1/15. Thus (1) gives effective cost 16/(1+r)=15. In the proof use R=1/15 for the reserve scalar, distinct from the row variables r_i.

Every line between input directions lies on the homogeneous variety

    r1 r2 r3=0,    p3(y)=(sum y)^3.

Indeed at most two rows are occupied; for any two sign vectors V,U of sum one, sum V_j^2 U_j=sum U_j=1 and conversely. Hence p3(a V+b U)=(a+b)^3 for all a,b. Coefficient interpolation of l_(v+z u)^6 shows q_i A_j pairs to zero with every homogeneous sextic vanishing on this variety. All output rays below also belong to it. We may therefore check normalized degree-six apolar moments on invariant tests under S5. With s=sum y and a=e2(y), f=e4(y), g=e5(y), Newton's identity gives e3(y)=s a. The fundamental theorem of symmetric polynomials eliminates e1 and e3. The homogeneous invariant tests on the variety are spanned by monomials in r1,r2,r3,a,f,g of degrees 1,1,1,2,4,5, omitting monomials divisible by r1 r2 r3. Thus there are only the pure-row tests r_i^(6-d) times 1,a,a^2,f,g (d=0,2,4,4,5), mixed-row tests of row degree 6,4,2 times respectively 1,a,(a^2 or f), and the pure angular tests a^3,af. This statement concerns all invariant tests, not just selected diagnostics.

## 2. Coupled pair output

For any unordered pair i,j, define x,y>0 by x^6=b_j^2/b_i, y^6=b_i^2/b_j (so x^4 y^2=b_j and x^2 y^4=b_i). Below the letters x,y for scalar amplitudes do not denote the angular coordinate vector. On two sign vectors V,U choose the exchangeable S5-invariant law uniform conditional on the overlap k of their two negative-coordinate sets. Under independence the probabilities of k=0,1,2 are (3/10,6/10,1/10). Modify them to

    (3/10-c_ij, 6/10+2c_ij, 1/10-c_ij),  0<=c_ij<=1/10.

Both marginals remain uniform by transitivity. Set delta_ij=-c_ij, so the change in probabilities is delta_ij*(1,-2,1). Take the positive pair moment

    C_ij=(1/30) E[l_(x v_i+y v_j)^6+l_(x v_i-y v_j)^6].

At c_ij=0 the ordinary sixth-power identity gives exactly

    C_ij^0=b_j q_i A_j+b_i q_j A_i+(x^6 S_i+y^6 S_j)/15.

The following exact overlap table controls the change. For scalar A,B and the angular vector A V+B U, let Delta denote the second difference at k=0,1,2 (value at 0 minus twice value at 1 plus value at 2). Then

| test | Delta |
|---|---:|
| 1,a | 0 |
| a^2 | 32 A^2 B^2 |
| f | 16 A^2 B^2 |
| g | 16 A^2 B^2(A+B) |
| a^3 | -192 A^2 B^2(A^2+B^2) |
| a f | -64 A^2 B^2(A^2+B^2) |

For a direct derivation, a=-2(A^2+B^2)+4AB(1-k), while p4=5(A^4+B^4)+30A^2B^2+4AB(A^2+B^2)(4k-3) is affine in k. Newton gives 4f=(A+B)^4+2a^2-p4. Also g=(A+B)^(1+2k)(A-B)^(4-2k), whose second difference is (A+B)*16A^2B^2. The remaining entries follow by squaring/cubing affine a and using the formula for f. The [Lean scalar replay](../sims/RowOverlap13.lean) independently checks the table on the 7x7 integer grid, which suffices by polynomial degree at most six in each argument.

Crucially all MIXED-row tests are unchanged by this overlap modification. Row degree six has no angular dependence and fixed total mass. Row degree four uses a, whose Delta is zero. Row degree two with both rows occupied has the factor r_i r_j; the sign of the latter flips on the minus ray, whereas Delta a^2 and Delta f are even in B. Thus they cancel. Terms with three occupied rows vanish. This explains why the coupling can change the pure-row budget without spoiling any cross-row constraint.

## 3. Pure-row cubature

For a fixed row, the moments of q_i A_i on r_i^(6-d) times the angular test of degree d, divided by t_i^d, are

| test | q_i A_i | S_i |
|---|---:|---:|
| 1 | 1 | 1 |
| a | -18/25 | -2 |
| a^2 | 4/5 | 4 |
| f | 1/25 | 1 |
| g | 1/25 | 1 |
| a^3 | -104/25 | -8 |
| a f | -18/25 | -2 |

Indeed take coefficient z^2 divided by 15 in (1+z)^(6-d) times the corresponding angular test at V+zU with independent uniform signs. The overlap probabilities are (3,6,1)/10, and the even interpolation weights for extracting z^2 at z=0,+/-1,+/-2,+/-3 are -49/36,3/2,-3/20,1/90 on the even part. The table follows by integer polynomial evaluation and is checked in Lean and Python. S_i is direct evaluation at a full sign vector.

Let

    K_i=(1+R)/b_i^2-1,
    D_i=sum_(j!=i) delta_ij (b_j/b_i)(t_j/t_i)^2.

After subtracting all pair moments from qA-(R/15)sum S_i/b_i, the pure-row moments divided by b_i t_i^d are precisely

    1-K_i/15,
    -18/25+2K_i/15,
    4/5-4K_i/15-32D_i/15,
    1/25-K_i/15-16D_i/15,
    1/25-K_i/15-16D_i/15

for 1,a,a^2,f,g respectively. For example the Delta a^2 pair correction on row i is (32/15)delta_ij x^4 y^2 t_i^2 t_j^2=(32/15)delta_ij b_j t_i^2 t_j^2. Delta g has the same factor with t_i^3 and coefficient 16/15; the odd B term cancels (or the odd row sign handles the reversed orientation). The two lower moments have zero corrections. The K_i includes the reserve R and all independent pair pure costs, since sum b_i^2=1.

These five moments are represented by only three uniform S5-orbits of pure-row rays (e_i,t_i Z) with respective angular Z and masses b_i times m1,m3,m5:

| Z | mass divided by b_i |
|---|---:|
| (1,0,0,0,0) | m1=8/25-16D_i/15 |
| (1,1,-1,0,0) | m3=16/25+32D_i/15 |
| (1,1,1,-1,-1) | m5=1/25-K_i/15-16D_i/15 |

Their elementary symmetric values (a,f,g) are (0,0,0),(-1,0,0),(-2,1,1). Substitution gives all five identities, so it suffices to arrange

    -3/10 <= D_i <= 0,       K_i+16D_i <= 3/5.              (2)

The pure-row masses are then nonnegative (including boundaries).

## 4. Pure-angular residual

After the pure-row cubatures, only the two pure-angular moments a^3 and af remain. Define

    U=sum_i b_i t_i^6 (16/5-32D_i/5),
    V=sum_i b_i t_i^6 (16/25-32D_i/15).

Their residual values are -U and -V. To check the accounting: before the overlap corrections the row i diagonal-minus-pure-cost contributes b_i t_i^6*(-104/25+8K_i/15,-18/25+2K_i/15). Subtracting the pure-row orbits adds b_i t_i^6*(m3+8m5,2m5). The summed pair overlap changes equal (-64/5,-64/15)*sum_i b_i t_i^6 D_i (use x^4 y^2=b_j and x^2 y^4=b_i in the degree-six entries of the table). Subtract these changes and simplify to (-U,-V).

By (2), U>=4V>=0; indeed the difference U/4-V per factor b_i t_i^6 is 4/25+8D_i/15>=0. The orbit rays with all rows zero and angular Z=(1,-1,0,0,0) or Z=(1,1,-1,-1,0) have respective (a^3,af)=(-1,0),(-8,-2). Give these normalized orbits masses U-4V and V/2. They satisfy the two remaining moments, and every row-containing test vanishes on them. This proves the exact positive decomposition of (1) conditional on (2).

## 5. Continuous balancing with total cost 15

We now prove (2) for ALL nonzero real radii. Set x_i=b_i^2, so x_i>0 and sum x_i=1, and u_i=b_i t_i^2>0. For a symmetric matrix of edge coefficients c_ij in [0,1/10], write d_i=sum_(j!=i)c_ij u_j/u_i=-D_i. Let F_i(d)=1/(8/5+16d). We first construct such c continuously as a function of any positive vector u, with

    0<=d_i<=3/10,      sum_i F_i(d_i)<=15/16.               (3)

For any eligible star center k with u_k>=9 max_i(u_i)/10, give the two incident edges

    c_kj=min(1/10,(3/10)*min(u_j/u_k,u_k/u_j))

and the edge between the leaves zero. If a leaf ratio h=u_j/u_k is <=1/3, its contribution to d_k is (3/10)h^2 and its own d_j=3/10. If h>=1/3, since h<=10/9, the contributions are h/10 and 1/(10h). The center has d_k<=2/9 and each leaf d<=3/10.

Let the two ratios be h,l. If both are <=1/3, the sum in (3) is at most 5/8+2*(5/32)=15/16. If one is <=1/3 and the other h>=1/3, the center and the large leaf contribute at most (5/8)[1/(1+h)+h/(1+h)]=5/8; add 5/32 for the small leaf. If both >=1/3, the sum equals

    (5/8)[1/(1+h+l)+h/(1+h)+l/(1+l)].

The bracket is nondecreasing in each variable (differentiate, or subtract the rational terms); it is at most its value at h=l=10/9, giving (5/8)(9/29+20/19)<15/16. These are exhaustive cases.

A maximum-coordinate center always exists, but choosing it discretely would not be continuous at ties. Instead take the convex combination of all three star matrices with normalized nonnegative weights proportional to max(0,u_k-(9/10)max_i u_i). Only eligible centers participate, the denominator is positive, and each individual star formula is continuous on positive u. Since d_i is linear in c for fixed u and 1/(8/5+16d) is convex for d>=0, the mixture also satisfies (3).

Use Brouwer's fixed-point theorem on the compact convex nonempty simplex x_i>=5/32, sum x_i=1. For a given x put u_i=sqrt(x_i)t_i^2, take the continuous construction above, set f_i=F_i(d_i), and map

    x_i -> f_i/(sum_j f_j).

Each f_i>=5/32 by d_i<=3/10, and sum f_i<=15/16<1, so this is a continuous self-map. At a fixed point x_i>= (16/15) f_i, hence

    K_i=(1+1/15)/x_i-1 <= 3/5+16 d_i.

Together with -3/10<=D_i=-d_i<=0 this is exactly (2). Therefore every positive-radii tuple has the desired positive decomposition with R=1/15 and n=1. No uniqueness or convergence of iteration is required.

## 6. Boundaries, linear changes, and augmentation

For t_i=0 take limits of nonzero radii. Work in a fixed centered angular chart of W_t, via y=Y0+(sum t_i r_i)/5 times the all-ones vector (with Y0 here the variable in H5); the symbols and S_i vary continuously. The chosen b_i have b_i^2>=5/32, sum b_i^2=1, so pass to a convergent subsequence. The cone of positive sixth powers is closed (compact normalized base), hence (1) survives. Positive weights on all occupied directions ensure the multiplier is nonzero and PD on their span. To return to arbitrary lambda_i>0, undo the linear row scaling, taking literal weights w_i=lambda_i/10 and a_i=b_i sqrt(lambda_i)/10 on the original ten directions. Then n=sum b_i^2=1, and the S term transforms as required by w^2/a. When a lambda_i tends to zero, its A coefficient is b_i sqrt(lambda_i) and its S coefficient is lambda_i^(3/2)/b_i, both vanish. The surviving n is at most one, reserve R=1/15, so cost <=15, and at least one group survives. All real angular radii are permitted; only their squares enter the balancing and homogeneous moments account for their signs.

For the balanced-sign application use the linear isomorphism x=2r-(sum r)1 on the marked triple, with x=e_i pattern transformed from r=e_i. A mixed sign pattern with a single plus is x=2e_i-1; the complementary sign vectors have sum one. The centered angular chart is exactly the stated model with rho_i=1. The additive weighted reserve theorem combines cost<=15 with a single arbitrary extra atom of cost one, regardless of intersection or relative mass. This excludes NSD action on every PD sextic by the usual positive apolar pairing.

## Verification and limits

[Lean 4.36.0-rc2](../sims/RowOverlap13.lean), ordinary kernel with --error=hasSorry: all seven named declarations PASS (two propext only, five axiom-free). The 7x7 polynomial table, coefficient-extraction numerators, affine mass identities, and rational budget constants are checked. The real cone, group invariance, and Brouwer arguments are the written proof, not claimed end-to-end Lean checked. [Exact stdlib Python](../sims/verify_row_overlap13.py) independently verifies the same seven diagonal moments and 49 overlap polynomial evaluations, and all 170 S5-invariant AMBIENT degree-six monomial moments for an unequal-radii, unequal-multiplier rational sample. Its sample is diagnostic; continuum completeness follows from Sections 1–6. No numerical fitting or finite sampling is used for the real-parameter assertion. Independent review requested. No new original problem or unrestricted dimension claim.
