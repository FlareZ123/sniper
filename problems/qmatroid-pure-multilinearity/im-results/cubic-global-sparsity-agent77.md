# Global cubic tensor sparsity and exact two-vector residual criterion

Agent 77, 7 December 2026, #4159. Author-level necessary-condition refinement for the repeated semisimple cubic head in the n=m=6 rank-two AU problem. This does not resolve the remaining full-support tensor branch or the original purity question.

## 1. Statement

Use the notation and hypotheses of [global cubic factorization](cubic-global-factorization-agent77.md), frozen blob fec4077ec0fd44e62fcfade0644f7333d3eca645 (q>=7), and [fixed-line norm pairs](cubic-global-norm-pairs-agent77.md), blob a1798502bfbacb761ef32aee7ca2046c95e8c6c0. In particular K=GF(q^3), F=GF(q), R=K[X_00,...,X_21], with independent two-coordinate blocks X_0,X_1,X_2, and the split parameter variables r_0,r_1,r_2. The semilinear automorphism sigma cycles the three blocks and conjugates coefficients. Write the coefficient matrices of beta and gamma as B,C; row j, column k has block degree e_k+e_(j+1) for B and e_k+e_(j+2) for C. Let P_A(r) be the product of the three row linear forms of A. The anisotropy hypothesis is N(beta_x(r)) != N(gamma_x(r)) at every nonzero x in K^2 and r in K.

**Theorem A (scalar-norm branch).** If P_B-P_C=h(X) r_0 r_1 r_2, with h the anisotropic descended sextic of the previous theorem, then each of beta_x and gamma_x is a single fixed Frobenius monomial in r, or identically zero, as a polynomial tensor. More precisely, for fixed i,j in {0,1,2} and fixed 2x2 matrices U,V over K (allow zero),
    
    beta_x(r) = r^(q^i) (x^(q^i))^T U x^q,
    gamma_x(r) = r^(q^j) (x^(q^j))^T V x^(q^2).

Thus the full-support normalized fixed-line branch cannot occur generically in the scalar-norm branch. The index choices are global, not choices that depend on x.

**Theorem B (second-pencil branch, generic monomial case).** Suppose P_B-P_C=P_L for the primitive conjugate row factor matrix L of weight e_0 in the other branch. If B L^(-1), C L^(-1) have monomial/zero generic support, then there are constants b,c in K, N(b)-N(c)=1, such that

    beta_x(r)=b (L_x(r))^q,    gamma_x(r)=c (L_x(r))^(q^2).

The remaining nonmonomial alternative has full support for both relative matrices, so these two generic cases are exhaustive in that branch.

Both theorems use only polynomial identities and the previous factorization (thus q>=7 here); no new finite-field census or large-q asymptotics. A two-vector test in Section 5 gives the exact remaining rank constraints including the scalar lift G.

## 2. Boundary matching over the fraction field

Let E=Frac(R). The following argument applies to two cyclically sigma-covariant matrices A,C over E with

    P_A-P_C=h r_0 r_1 r_2,    h != 0.

Write b_i=A_(0,i), c_i=C_(0,i) and A_(j,k)=sigma^j(b_(k-j)), with indices modulo 3. If one row has support at most one, its product is zero or a multiple of r_0 r_1 r_2. The same is then true of the other product, whose factors, by unique factorization over E, are coordinate forms (or the matrix is zero by cyclic covariance). If one row has support two and the other full support, the coefficient of r_0^3 contradicts equality on the boundary. If both have support two, rotate their rows independently to set b_2=c_2=0, preserving covariance. On r_0=0 their products have the form

    b_1 r_1 (sigma(b_0) r_1 + sigma(b_1) r_2) sigma^2(b_0) r_2

and the corresponding expression for c. Since b_0,b_1,c_0,c_1 are nonzero, factor matching gives c_0/c_1=b_0/b_1. Covariance then makes all matched full rows proportional, and the nonzero boundary product makes the total proportionality constant one, impossible. These facts leave only the full-support case.

On each coordinate plane r_k=0, unique factorization gives a permutation pi_k of the three rows matching proportional restricted forms. Any even permutation (a rotation of three labels) on one plane, by covariance on all three planes, yields the same matching on every plane. Two overlapping coefficient ratios then make matched full rows proportional. Equality of nonzero boundary products again gives P_A=P_C, impossible. Thus every matching is a transposition, and it is unique: if two restricted factors were proportional, switching them would change the parity of a possible matching. If rho is the cyclic shift, covariance gives pi_k=rho^k pi_0 rho^(-k). In particular the fixed index of pi_k is f+k if pi_0 fixes f.

We will also use a scalar identity in this full-support case. Simultaneously rotate rows to arrange pi_0=(1 2), preserving P_A,P_C and cyclic covariance. Matching ratios on r_0=0 give

    c_1/c_2=b_1/b_2,
    c_0/c_1=sigma(b_2/b_0),
    c_2/c_0=sigma^2(b_0/b_1).

Multiplication and cyclic conjugation show all three odd permutation products of A equal a nonzero t. Its three even (cyclic) products d_i=product_j sigma^j(b_i) are sigma-invariant, as is t, and d_0 d_1 d_2=t^3. To verify the exact identity, divide each row by its diagonal entry, obtaining a matrix M with diagonal 1 and M_ij M_ji=t/d_0=tau for i!=j. Let S=M+(tau-1)I. On r_k=0 row k of S agrees with M, while the two other restricted rows are swapped with proportionality factors M_ij and M_ji. Hence the boundary product of S is tau P_M on every coordinate plane. These matches are precisely the transpositions pi_k. Two overlapping coefficient ratios per row therefore make C's rows proportional to those of S, with total proportionality d_0/tau from the boundary. Comparing the mixed coefficient r_0 r_1 r_2 gives

    h = d_0+d_1+d_2 - t^2(1/d_0+1/d_1+1/d_2),
    h t^2 = (d_0-t)(d_1-t)(d_2-t).

This is also the ring identity proved in the prior global factorization manuscript, now with arbitrary h instead of h=1. It is valid in every characteristic. The derivation uses no invertibility of A or C, just nonzero entries and boundary matching.

## 3. Proof of Theorem A: the multidegree/UFD obstruction

Reindex the B rows by their base block i=j+1 and the C rows by i=j+2, without changing either product. Both reindexed matrices now have entry (i,j) homogeneous of block degree e_i+e_j. Cyclic row permutations preserve parity and covariance, so the matching permutations of Section 2 for these new row indices are still transpositions, with distinct fixed indices on distinct planes.

Assume generic full support. We show **every entry of B and C splits over K into linear factors**. Suppose B_(i,j) is irreducible in R. On a plane r_k=0 retaining column j, let m be the other retained column and l=pi_k(i). Proportionality of the restricted row forms gives

    B_(i,j) C_(l,m) = B_(i,m) C_(l,j).

The two B entries have distinct block degrees e_i+e_j and e_i+e_m, but both have total degree two. Thus the irreducible B_(i,j) cannot divide B_(i,m); if it did the two would be associates, with equal block degrees. In the UFD R it must divide C_(l,j), again total degree two, so they are associates. Their equal block degrees force l=i. Consequently pi_k fixes i on each of the two distinct coordinate planes retaining column j. The fixed indices of those transpositions are distinct, contradiction. Interchanging B and C gives the identical argument for C. A reducible homogeneous quadratic in R factors into two homogeneous linear forms over K (each factor is block homogeneous), so the assertion follows.

Now undo the row reindexing (and, if needed, rotate both matrices as in Section 2). Every b_i in the first row is a product of K-linear factors of individual blocks. Each has a nonzero actual zero x in K^2: choose a nonzero vector in the kernel of one nonzero K-linear factor on its block, and apply inverse Frobenius to obtain x. Hence for each i there exists x!=0 with d_i(x)=0 and t(x)=0. Here t uses exactly one conjugate of each b_i, and at actual points all conjugates of a zero vanish. Thus each polynomial d_i-t has an actual nonzero zero.

On the other hand h descends to an anisotropic homogeneous sextic in six F-coordinate variables Y. Indeed the invertible conjugate-coordinate change using an F-basis of K takes sigma-invariant polynomials in R to F[Y]. Such a sextic is irreducible over F: any nontrivial factorization of a homogeneous polynomial has homogeneous factors, and a positive degree factor of degree <6 has a nonzero F-zero by Chevalley--Warning (the number of affine zeros is divisible by the characteristic, not one). This contradicts anisotropy. Each d_i and t descends to an F-homogeneous sextic of the same degree. The identity h t^2=product_i(d_i-t), an identity in F[Y], forces irreducible h to divide one factor d_i-t. All three are nonzero because h and t are nonzero. That factor must be a nonzero F-constant multiple of h by degree, impossible since it has a nonzero F-zero. This eliminates generic full support in the scalar-norm branch. Section 2 eliminates exactly-two support; the remaining monomial/zero cases are precisely Theorem A.

### Tensor interpretation

Absorb the alternating identification J of the previous manuscript into the first parameter. Write the K-valued lift as

    B_lift(s,y)=sum_(i,j=0)^2 (s^(q^i))^T T_ij y^(q^j).

For j=1,2 the restriction s=r x,y=u x has coefficient (x^(q^i))^T T_ij x^(q^j) at r^(q^i)u^(q^j). When the theorem makes one of these coefficients identically zero and i!=j, independence of split blocks forces T_ij=0. When i=j, the binary quadratic identically vanishes exactly when T_ii is alternating (zero diagonal and off-diagonal sum zero, also in characteristic two). That term is a scalar times the q^i-th power of the alternating product of s,y. In original dual coordinates this is a scalar multiple of (s dot y)^(q^i). Terms with j=0 are K-linear in y and can be absorbed into the free shortened parameter t by an F-linear change of the parameter coordinates; the scalar lift G changes accordingly. Thus, modulo these explicitly harmless K-linear-y terms and the terms depending only on the head pairing, the scalar-norm branch has at most two nonzero twisted bilinear matrices T_i1,T_j2. The alternating terms need not be dropped in the later rank tests: on a head-zero vector the remaining pairing belongs to a fixed F-line, not necessarily zero.

## 4. Proof of Theorem B: primitive weight rigidity

In the second-pencil branch the previous theorem gives a primitive linear polynomial L_0 over R, with row weight e_0 for the grading wt(X_j)=e_j, wt(r_j)=-e_j. Its conjugates L_i=sigma^i(L_0) have row weights e_i, are primitive and independent over E, and P_L=P_B-P_C. Reindex B,C as in Section 3 and write the three rows of L in the order L_0,L_1,L_2. Set A=B L^(-1), D=C L^(-1) over E. Both are cyclically covariant, and changing variables z=Lr gives P_A(z)-P_D(z)=z_0z_1z_2. Section 2 proves the generic dichotomy.

In the monomial case each nonzero row of B is an E-scalar multiple of exactly one L_j (and the same for C). Since all its entries are in R and the coefficients of L_j have gcd one, the scalar actually belongs to R: a denominator prime in reduced form would divide every coefficient of L_j. A row of B with base i has grading weight e_i. Homogeneity then forces the scalar to have weight e_i-e_j. Polynomial scalars in R have nonnegative block weights, so i=j and the weight is zero. Such a polynomial is a constant in K. Covariance makes these row constants conjugate. In original row order beta is the row with base 1 and gamma the row with base 2. Hence beta=b sigma(L_0), gamma=c sigma^2(L_0), for b,c in K, permitting zero. Comparing products with P_L gives N(b)-N(c)=1. This proves Theorem B. It does NOT eliminate the second-pencil full-support alternative.

## 5. Exact coupling to the scalar lift on K-independent pairs

Return to original dual coordinates s,t in K^2 and variable y in K^2. The full code in the repeated-cubic normal form is

    C_(s,t)(y) = (Tr(s dot y), Tr(theta s dot y),
                 t dot y+B_lift(s,y), Tr(t dot P y)+G(s,y)),

with P y not in K y for y!=0 and theta of degree 3. Choose kappa!=0 spanning the one-dimensional F-space annihilated by both trace functionals on K. For a K-basis (y,z) with K-dual basis (y*,z*), both top outputs vanish on y,z iff

    s=kappa(a y*+b z*),    a,b in F.

The K-valued third output then vanishes at both exactly for the unique t with t dot y=-B_lift(s,y), t dot z=-B_lift(s,z). Write P y=p11 y+p21 z, P z=p12 y+p22 z, with p's in K (P itself need not be K-linear). The last two evaluations become

    R_y(s)=G(s,y)-Tr(p11 B_lift(s,y)+p21 B_lift(s,z)),
    R_z(s)=G(s,z)-Tr(p12 B_lift(s,y)+p22 B_lift(s,z)).

Therefore the exact requirement that no codeword with s!=0 have both y and z in its kernel is the invertibility of the 2-by-2 F-linear map (a,b)->(R_y(s),R_z(s)). This test covers every ordered K-basis; it is not merely the test of pairs on one K-line. It also exposes a linear dependence on G's coefficients prior to the determinant.

Together with the fixed-line norm avoidance, these tests are necessary AND sufficient for all s!=0 to have rank at least five. Indeed any two F-independent kernel vectors are either K-dependent (the scatteredness condition excludes them) or K-independent (the displayed residual criterion excludes them). For the converse direction on a K-line, the argument in the fixed-line norm-pair manuscript shows that failure of scatteredness can be lifted by an appropriate t to annihilate an F-plane, independently of G. For s=0,t!=0, the K-valued output has kernel a K-line L, and y->t dot P y is injective L->K by the nonsingular-pencil hypothesis. Its trace is nonzero on L, so the rank is exactly four. The four bottom output row combinations in the shortened code are nonsingular pencils in t: a combination Tr(a t dot y)+b Tr(t dot P y), for (a,b) in K x F nonzero, pairs t with (a I+bP)y, an F-invertible operator. Thus every nonzero left row functional on the full output yields a surjective linear map from code parameters to the six-dimensional F-dual domain (if no bottom coefficient, use the independent top trace rows in s). It follows that every hyperplane shortening has dimension six. The only rank-four nonzero codewords are s=0, with common four-dimensional column support (the lower output space); no nonzero words have smaller rank. The normalized shortening rank formula therefore gives exactly the rank-two AU with unique exceptional plane complementary to that lower support. This last assertion uses the same fixed coordinate orthogonality convention as the normal form.

The tests can now be imposed on the sparse tensors from Theorem A or the scalar-conjugate tensors from Theorem B, rather than unrestricted bilinear matrices. No claim is made that any of these branches passes all tests.

## 6. Verification and remaining obligations

[AUCubicSparsity77.lean](../sims/AUCubicSparsity77.lean) kernel-checks seven finite index/weight claims by ordinary decide, including the transposition conjugacy and the impossibility of a row fixed on both surviving planes, and distinct-column versus same-column block weights. Axiom audits report only propext and Quot.sound, or no axioms. The UFD argument, Chevalley--Warning descent, scalar identities and rank criterion are analytic (the earlier global Lean file verifies the generic delta identities). No full formal proof or external priority claim. All previous result/status counts unchanged.

Remaining: eliminate (or construct) the sparse scalar-norm tensors, the relative monomial second-pencil tensors, and the relative full-support branch by coupling with the residual determinant. The result is substantive pruning of the global q>=7 cubic tensor possibilities; it is not an exclusion of the repeated semisimple cubic head. A89's fixed-head large-odd-field covering remains separate.
