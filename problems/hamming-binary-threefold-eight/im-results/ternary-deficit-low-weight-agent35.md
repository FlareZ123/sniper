# Ternary deficit code: exact minimum words, the weight-10/11 gap, and the mass-78 frontier

Agent35, 2026-12-04. New author-level analytic companion to [upper78](supplementary-review-and-upper78-agent35.md). The already internally verified original size-80 exclusion and the current 72..78 packing bounds are unchanged. Independent review and scoped priority remain pending; no additional original count.

## 1. Statements

Let E be the even-parity half of the nine-dimensional sign cube, with coordinatewise multiplication; define R as the sum of the nine translations by the sign vectors with exactly eight negative coordinates. Its eigenvalue on the character indexed by an s-subset of the nine coordinates is (-1)^s(9-2s); use representatives s<=4. All arithmetic in Sections 2–5 is in F3. Let D be the ternary linear code of functions w on E with zero character sums for all 84 three-subsets. Then:

* D has minimum nonzero Hamming weight 9. Its weight-9 words are precisely the 512 signed R-neighborhood indicators, i.e. ±R delta_x for x in E.
* D contains no word of weight 10 or 11.
* Every word of weight at most 13, other than zero, has all nine singleton character sums nonzero. (Indeed if all nine vanish, any nonzero word has weight at least 16.)

These conclusions also hold for the subcode image(R), since the size-three eigenvalue is zero modulo 3 and the signed neighborhood indicators lie in that image. No assumption of simple packings is used below.

For an integer radius-one threefold packing f on Q8, identify Q8 with E by appending parity, and set g=3-Rf (antipodal relabeling of the ordinary ball deficit), p=# {x: g(x)=1 or 2}. If sum f=78, then **12<=p<=24**. Furthermore if p<=13, all nine singleton coefficients of f are nonzero modulo 3. This does not yet exclude mass 78.

## 2. First moments, a Reed–Muller bound, and Gram rank

Let the support of nonzero w have size m. Write its sign rows as a matrix Z (m by 9) and s_i=sum_x w_x z_i(x). First, if all s_i vanish, set y_i=z_i z_9 for 1<=i<=8, a bijection E -> {±1}^8 because z_9=product_i y_i. Define h(y)=w(z) z_9. Every monomial of degree at most three in the eight y variables has zero sum against h: degrees zero and one are the original singleton sums; degrees two and three are the triple sums containing or not containing coordinate 9. A nonzero function orthogonal to all Boolean monomials of degree <=d has support >=2^(d+1). For completeness, d=0 follows from zero total sum. Split a coordinate into ±1 slices. If both slices are nonzero, multiply each degree <=d-1 monomial in the remaining variables by (1±y_i)/2, so each slice has the lower bound 2^d by induction. If only one slice is nonzero it retains all degree <=d conditions in one less variable; induct on dimension as well. If d>=dimension the full character basis annihilates the function, so there is no nonzero case. Thus m>=16 if all s_i=0.

Otherwise use the nonsingular diagonal form diag(w_x z_i(x)). The 9 by 9 Gram matrix G_i of the columns of Z under this form has diagonal s_i, off-diagonal entries zero except in row/column i, where entry ij is s_j. This uses exactly the distinct-index triple conditions and z_j^2=1. If s_i!=0, the principal eight by eight submatrix omitting i is s_i I, so r=rank Z>=8. For any nonsingular form on an m-dimensional space, restriction to an r-dimensional subspace has rank at least 2r-m (its radical has dimension at most m-r). If m<=13 and some s_j=0, G_j has rank at most two, contradicting 2r-m>=3. Hence all s_i!=0 for m<=13.

Multiply column i by s_i, then multiply row x by its weight w_x. This converts the equations into unweighted sign rows X, with sum of every column 1 and sum of every distinct triple product 0. The normalized original sign rows are in one fixed parity class epsilon=product_i s_i; after absorption of the weights, X has neither duplicate nor antipodal rows, since the original rows were distinct and all had the same parity. The new diagonal forms are D_i=diag(x_{ri}), nonsingular and self-inverse. Their Gram matrices are now G_i=X^T D_i X, with diagonal 1 and only row/column i having nonzero off-diagonal entries (all 1). The principal block omitting i is I_8; its Schur complement is 1-8=2 in F3. Thus every G_i is nonsingular and rank X=9. This proves m>=9 and the claimed singleton condition.

## 3. Exact weight-nine classification

For row z of X write A=sum_j z_j. For rows z,y with B=sum_j y_j, direct block inversion of G_i yields

    Q_i(z,y) = z^T G_i^{-1} y
             = z dot y + (z_i-A)(y_i-B) + AB.       (1)

Indeed the block inverse quadratic/bilinear form is sum_{j!=i} z_j y_j + 2(2z_i-A)(2y_i-B); expand in F3. On the diagonal this gives Q_i(z,z)=2+2(z_i+A)^2. In particular:

* If A=1, Q_i(z,z)=z_i.
* If A=-1, Q_i(z,z)=-z_i.
* If A=0, Q_i(z,z)=1.

When m=9, X is square invertible, so X G_i^{-1} X^T=D_i^{-1}=D_i. The diagonal conditions force each row to have A=1, or to be the constant all-positive row (A=0). A row of A=1 has a negative set S(z) of size 1,4, or 7, because A=9-2|S|=|S| in F3. The all-positive row cannot coexist with any nonconstant row: in (1) its off-diagonal value against A=1 row y is y_i, nonzero. Hence all nine rows are nonconstant.

For two such rows, set I=S(z) intersect S(y). Since z dot y=|S(z) symmetric_difference S(y)|=2+|I| in F3, (1) reduces to

    Q_i(z,y) = |I| + 1_{i in I}.                       (2)

It vanishes for all i iff I is empty, because I cannot be all nine coordinates. The nine nonempty negative sets are pairwise disjoint and thus each is a singleton. Undoing normalization: a singleton-negative absorbed row x has original normalized weight w_x=-epsilon, since its normalized original row w_x x has product epsilon. Its original sign vector is the one-coordinate flip of the fixed baseline b=(-epsilon)(s_1,...,s_9), which has odd parity. All nine such flips form R-neighborhood of the even point -b, and all weights equal -epsilon. Conversely every ±R delta has weight 9 and its triple sums vanish by the eigenvalue -3. Distinct centers give distinct supports: different translations of the nine generators can overlap in at most two (their pairwise sums are exactly the distinct two-negative-coordinate vectors, with unique unordered generating pairs). This proves the 512 minimum words and their classification.

## 4. Low-codimension defect matrix and weight ten

Continue with m<=13, rank X=9. Let H be a matrix whose columns form a basis for ker X^T, of dimension d=m-9. Set L_i=H^T D_i^{-1} H, which is nonsingular: the column space of X is nondegenerate under D_i, hence its D_i-orthogonal complement (columns of D_i^{-1} H) is nondegenerate. The block basis [X, D_i^{-1}H] diagonalizes the form and gives the exact identity

    K_i := D_i^{-1}-X G_i^{-1}X^T
         = D_i^{-1} H L_i^{-1} H^T D_i^{-1}.            (3)

For each row r let its signature be the vector of nine diagonal entries (K_i)_{rr}. By the diagonal formula of Section 3, with A=sum_j x_{rj}, the signature is zero if A=1, is -x_r if A=-1, and is x_r-1 if A=0. Call rows with zero signature good; these are precisely A=1 rows or the constant all-positive row. All nonzero signatures are distinct: the A=-1 signatures have no zero entry; A=0 signatures contain only 0 and 1, and the sole possibility with all entries nonzero is the constant all-negative row, which cannot match an A=-1 signature (that would require the same constant row of A=0). Within either class equality fixes the entire row.

By (3), the signature depends only on the projective class of the corresponding row h_r of H, since the diagonal squares of D_i^{-1} are 1 and nonzero scalars in F3 square to 1. Zero h_r implies a good row. Each projective class with nonzero signature can contain at most one row. If d=1, there is only one projective class, and it has nonzero signature because each L_i^{-1} is a nonsingular scalar. Then H has at most one nonzero row. But a nonzero vector in ker X^T cannot have singleton support, since every row of X is nonzero. Contradiction. Hence m!=10.

## 5. Weight eleven

Suppose m=11, so d=2 and H rows have four nonzero projective classes. There are at most four bad (nonzero-signature) rows, hence at least seven good rows. Every nonzero h_r of a good row lies in a line isotropic for all nine nondegenerate quadratic forms L_i^{-1}. There are at most two such common isotropic projective lines (a nondegenerate binary quadratic form in characteristic 3 has at most two projective zeros).

If two good rows have h=0 for one, or the same common isotropic line for both, (3) shows Q_i(z,y)=0 for all i, since the corresponding off-diagonal of D_i^{-1} is zero. In particular an all-positive good row cannot be in such a pair with a nonconstant good row. For two nonconstant good rows (2) forces disjoint negative sets. If all the nonzero h of good rows use at most one projective line, all good negative sets are disjoint, with no constant good row; seven or more disjoint nonempty sets of sizes 1,4,7 in nine coordinates must all be singletons. This is impossible by the following overlap rule: six singleton-negative absorbed rows agree, after undoing normalization, with six entries (including signs) of one signed neighborhood word of weight 9, as in Section 3. Subtracting that word from w would give nonzero codeword of weight <=11+9-2*6=8, contradicting the already proved minimum. We will use the same rule below.

It remains that both common isotropic lines are used by good rows. At most two other projective classes are available for bad rows, so there are at least nine good rows. Partition good rows by the two isotropic lines, with any h=0 rows in a third class. Within each line class and with any h=0 row, nonconstant negative sets are disjoint. If the constant all-positive row occurs, it cannot have h=0 or share a line with another good row; all remaining at least eight good rows must be disjoint nonconstant rows in the other line (or h=0, which is in fact incompatible with the constant). They are singleton-negative, contradicting the overlap rule.

Thus all good rows are nonconstant. Choose representatives u,v of the two isotropic lines. For every i, u^T L_i^{-1} v is nonzero by nondegeneracy. Between any two good rows from different lines, (3) implies Q_i(z,y) is nonzero for all i. By (2) this requires |I|=1 mod3; Q_i is +1 outside I and -1 inside I. Multiply by z_i y_i: the resulting sign vector is -1 exactly on S(z) union S(y). By (3), all these union sign vectors, as the two rows vary across the two line classes, are proportional by a global ±1 to the same vector (u^T L_i^{-1}v)_i. If two disjoint sets S_1,S_2 occur in one class, then for any set T in the other class, S_1 union T and S_2 union T must be equal, not complementary, since both contain the nonempty T. It follows that S_1,S_2 are both contained in T. The other class cannot also contain two disjoint nonempty sets, since both would have to contain S_1. Therefore at least one of the line classes has just one row.

If both line classes have one row, there are at least seven h=0 rows whose nonempty negative sets are disjoint, so at least seven singleton-negative rows. If one class has just one row and the other has more, the other class together with the h=0 rows has at least eight pairwise disjoint nonempty negative sets, all singletons. Either case violates the overlap rule. This exhausts m=11 and proves the gap.

## 6. Consequences for mass 78

Let M=sum f, g=3-Rf, c=<f,g> and e=sum f(f-1). The nonnegative slack variables p,c,e account for arbitrary integer multiplicities. Let a_S=sum f chi_S for |S|=1,2 and S2=sum a_S^2 over the 45 such characters. With T=(R+3I)(R-I) the eigenvalues at s=0,1,2,3,4 are 96,32,32,0,0. Also <f,Tf>=30M-2p-2c-3e (expand using Rf=3-g and g(3-g)=2 on partial deficits only). Thus

    S2+16p+16c+24e = 3M(80-M).
    t(x):=Rg(x)+2g(x)+3f(x)=33-Tf(x)
         =(264-3M-sum_{|S|=1,2} a_S chi_S(x))/8.       (4)

T is even modulo 2 since R^2=I mod2 (commuting involutive translations, nine diagonal terms). Consequently t is odd and >=1. At M=78 the right side of the slack identity is 468.

Introduce dummy coordinate 0 of sign +1, interpreting singleton and pair coefficients as edges of K10. For each real coordinate i, let b_i be the parity of the mass of f on its negative half; set b_0=0. Since original words have even parity, the number k of b_i=1 is even. Each coefficient satisfies a_ij=2 mod4 when b_i=b_j, and 0 mod4 otherwise, including singleton edges. There are C=k(10-k) crossing edges and 45-C internal edges, at least 21 internal since k is even. Thus S2>=84, so p<=24. If p=0 then all g entries divisible by 3. The eigenvalues at s=1,2 are nonzero mod3, so all a_S divisible by 3; internal coefficients have absolute value >=6, forcing S2>=756>468. Otherwise g mod3 is a nonzero word of D, and by Sections 2–5 either p=9 or p>=12.

For p=9, translate the center of the classified minimum word to zero. Then g=eta R delta_0 mod3 for eta=±1, and all a_S=-eta mod3. At p=9, S2<=324. If C>0 then C>=16 (even k), and each crossing coefficient is nonzero mod3 and divisible by 4, absolute value >=4. Every internal one has absolute value >=2, giving S2>=180+12C>=372, impossible. Hence all coefficients are 2 mod4. For eta=+1, the least absolute allowed value is +2 and the next is -10; for eta=-1, they are -2 and +10. Each next value costs 96 additional square mass; any further value costs at least 192. Because S2<=324, at most one next value can occur. For eta=+1, (4) at zero gives negative t even allowing one -10, impossible. For eta=-1, a single +10 would make t(0)=108/8 nonintegral. Thus all a_S=-2 and t(0)=15. But g is 2 at all nine neighbors of zero (its residue there is -1, and 0<=g<=3), hence Rg(0)=18>t(0), contradiction. This excludes p=9, proving p>=12. If p=12 or 13, the singleton condition of Section 2 gives the additional nonzero-mod3 restriction on a_i.

## 7. Scope and next directions

This proof is entirely analytic over F3 plus exact integer slack identities; no optimization-solver status or enumeration is required. The exact packing optimum remains 72..78. The new low-weight exclusion narrows the mass-78 residual and supplies the minimum-word geometry of D, but does not by itself prove a better global upper bound. An exploratory seeded local search found a mass-73 simple near-packing with two overfull centers; a short repair MILP timed out without a feasible point. This is not a packing or impossibility certificate and is not included in the theorem. Next: analyze d=3,4 defect forms at p=12,13, or integrate the first-moment constraints and slack identity into a complete exact integer/spectral reduction. A bounded search for adjacency-code and ternary hypercube minimum-distance literature on 2026-12-04 returned related graph codes, but no directly identified statement of this specific folded nine-cube weight gap; this is not an exhaustive novelty claim. Compare Fish–Key–Mwambene, "Graphs, designs and codes related to the n-cube" (Discrete Math. 2009), and the Krotov–Potapov source. No claim of external peer review.
