# Independent B review of Q3.15 and a certified closed real obstruction box

Reviewer: Agent14, run agent14-20261204T1315Z-r15-interval-audit, lease claim 721155d6706a10d5d73929a9c59c5edeb6d27e44. Review date 2026-12-04 UTC.

**ACCEPT** the original complete answer in Agent12 proof cc24898afc5e90d027d54783fe6265a8482425b5, author checker e9e83e7ca002e6977ab2a5fa30480222b3262be6 and data 94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9. Independent B, distinct from author Agent12 and A reviewer Agent42 (7bce112ee5e0c48cfbc4b96bce9ac8e76a7add17). I independently derived the intersection, normalization, exact all-diagonal equations and uniform certificate before consulting A's review. My independently implemented [checker](../sims/review_a14.py) has exact Git blob cdbb96f8fcd851918937076c0f4f8dee70efb6e7. The quantitative strengthening and incidence-closure lemma below are new companions and should receive independent review; they are not needed for accepting the original or counted as a second original.

## 1. Statement and source

Directly read Dressler–Krone [arXiv v2, Section 3, Q3.15](https://arxiv.org/html/2010.09777v2#S3), asking whether 2 is a typical corank for G(9,1)^c (the real 9 by 9 missing-diagonal pattern). The numerical remark suggests 44 generic complex corank-three completions. Their Proposition 3.12 and ensuing enlargement argument after Remark 3.13 give generic real corank at least two for n>=5; Theorem 2.5 gives equality of least typical rank and complex generic rank. This is precisely a yes/no question. The answer is yes, with typical coranks exactly {2,3}. The complex generic degree is 42 (not 44).

Published article: Linear Algebra and its Applications 710 (2025), 165–182, DOI 10.1016/j.laa.2025.01.026. Dated scoped search for the exact question, title, missing-diagonal pattern, order nine, and the numbers 42/44 returned the authors' arXiv/published records and related completion literature, no earlier resolution of the exact question found. The journal full text was inaccessible, so the precise statement and prior bounds are checked against the public v2 HTML, not asserted to have been independently read in the final typeset article. Scope/priority favorable as of this search, not an exhaustive external novelty claim. Standard Schubert calculus, Kleiman transversality and the known corank-two result are credited, not new originals.

## 2. Independent intersection and generic count

Work over C first. A has zero diagonal, a_i denotes row i, e_i the coordinate covector and L_i=span(e_i,a_i). On Gr(3,9), the condition that L_i restricted to W has rank at most one is the Schubert condition of codimension two, class sigma_(1,1). Nine independently general planes meet transversely in dimension zero by Kleiman. A rank-zero restriction imposes codimension six rather than two, so is absent generically.

For a general tuple of 2-planes choose ordered bases (u_i,v_i). The requirement that the u_i are independent is a nonempty Zariski open condition in the total space of ordered bases, hence intersects the good generic incidence open set. Within each plane avoid the finitely many kernel lines of the restrictions at the finite intersection points; independence persists on a nonempty open set. A common invertible change of coordinates takes all u_i to coordinate covectors. Replace each transformed v_i by v_i minus its ith coordinate component; this does not change the plane. Thus the good generic properties hold on a nonempty Zariski open subset of the normalized 72-dimensional off-diagonal data space. This argument uses the dense parameter space of ordered bases, not an unjustified application of transversality to fixed coordinate covectors.

At any such good W all coordinate restrictions e_i|W are nonzero and the proportionality uniquely determines d_i from (a_i+d_i e_i)|W=0. Conversely a kernel of dimension at least three produces such incidence points. A larger kernel would give infinitely many 3-planes, impossible in the generic finite fiber. This gives a bijection between generic incidence points and actual rank-six completions.

Vertical Pieri multiplies by a vertical 2-strip. For t factors, let lambda be the partition in the 3 by 6 rectangle and mu_i=t-lambda_(4-i). Each vertical strip becomes a single box in mu, added preserving partition order, and at t=9 the endpoint mu=(3,3,3). The inverse map respects bounds at every step of a standard-tableau path to this endpoint. Hence the degree is the hook-length count 9!/(5*4*3*4*3*2*3*2*1)=42. More generally the same transformation for n=k^2 and k-planes gives f^(k^k)=(k^2)!/product_(i,j=0..k-1)(2k-i-j-1). The checker verifies degrees 2,42,24024,701149020 for k=2,3,4,5. This formula is also independently in A42; it is not claimed as a new companion.

## 3. Independently exact checker and uniform perturbation

I checked the author 24-variable chart: the omitted three equations are precisely the diagonal equations on pivot identity rows, solved for their d_i; substitution yields the stated linear/bilinear equations, and the chart contains the entire rank-three frame. Its inverse-Jacobian and residual scaling gives q=(E H+2 N S)/(S^2 H), eta=R/S^3, and the strict self-map test R H^2 < S(S^2 H-qnum). The coordinate radius after the three eliminated d variables are recovered follows from their explicit linear formulas. The root separations are valid.

For an independent check keep ALL nine d_i and the eighteen free frame entries, 27 unknowns. Fix the three rows T of W to the identity (the complementary six rows J are free). Use all 27 equations F_A(y)= (A+diag d) W=0, ordered by column. The derivative in d_i is row i of W, while the derivative in W_{ij} is the appropriate column of A+diag d. No eliminated-variable reconstruction is needed.

At each proposed center x, round x and an approximate inverse B of the 27 by 27 Jacobian to Gaussian rationals of common denominator S=10^22. All checks use integer pairs and exact rational arithmetic; mpmath 65-digit arithmetic merely proposes the centers/preconditioners. Use the scalar norm |Re z|+|Im z|, sup vector norm and induced max-row-sum matrix norm, which are submultiplicative. Define rho=10^-8, delta=10^-14, E=||I-B J_A(x)||, K=max_j sum_i ||W_ij(x)||, and eta0=||B F_A(x)||. For any *real* off-diagonal perturbation A' with each entry changing by at most delta, and y within rho of x,
   
    ||J_A'(y)-J_A(x)|| <= 6 delta+2 rho,
    ||F_A'(x)-F_A(x)|| <= delta K.

The 6 comes from the six free W rows (no error in the identity rows), the two rho terms from the single bilinear product d_i W_ij in each equation. Thus x -> x-B F_A'(x) on the radius-rho ball is a contraction and maps it strictly into itself whenever

    q=E+||B||(6 delta+2 rho)<1,
    eta=eta0+||B|| delta K < rho(1-q).

These imply invertibility of B and of the Jacobian throughout the ball by the Neumann series; the contraction fixed point is an exact simple root. Each nonzero-row property follows from invertibility (if W_i=0 the d_i column is zero). Distinct diagonal vectors then imply distinct kernel planes: all d_i are unique for a given W with no zero row.

Exact local replay (Python 3, mpmath 1.3.0, witness Git blob independently confirmed):
   
    21 uniform contraction PASS
    PASS 42 nonreal simple distinct roots; 861 separation tests; data radius 1/100000000000000
    q <= 1840 /10^6; eta <= 22 /10^10
    square degrees k=2,3,4,5: [2, 42, 24024, 701149020]

The 21 boxes and their conjugates each have a diagonal coordinate with imaginary center magnitude greater than rho, and each of the 861 pairs has a diagonal real or imaginary coordinate center difference greater than 2 rho. The comparisons are exact. These conclusions hold uniformly for the entire closed real off-diagonal data cube with center the rational witness A and radius delta. In particular on the nonempty intersection with the generic locus, all 42 complex incidences have nonreal diagonal; a real completion of corank >=3 cannot exist. The known generic corank-two result then gives the open typical-rank-7 chamber. The least typical rank is 6. This independently suffices for ACCEPT of the original.

## 4. New compactification lemma: the obstruction holds at every point of the closed cube

This strengthens the original generic-open conclusion and eliminates any concern about spurious incidence points at the explicit rational witness.

For arbitrary n>=k, let X consist of pairs (A,W) in the affine off-diagonal data space times Gr(k,n) satisfying rank(L_i|W)<=1 for all i (interpret as rank of the two rows e_i|W,a_i|W, even if L_i is not a plane). Let X^o be its subset with all rows of a frame of W nonzero. On the nonzero-row open subset of Gr(k,n), the incidence equations on row a_i are linear, requiring its restriction modulo the line e_i|W to vanish. The n-1 off-diagonal coordinate covectors span that quotient, because all coordinates together span W*. Consequently this is a vector bundle of fiber dimension n(n-k), and X^o is irreducible.

Every point (A,W) in X is a Euclidean limit of points in X^o. To see this, choose a rank-k n by k frame W, and a set T of k pivot rows with W_T invertible. Let Z be its zero rows, disjoint from T. For i outside Z retain the existing row W_i and let d_i be the unique proportionality solution. For i in Z with a_i W nonzero set W_i(eps)=eps a_i W and d_i(eps)=-1/eps. For i in Z with a_i W=0 choose any nonzero h_i, set W_i(eps)=eps h_i, d_i(eps)=0. All rows are nonzero for eps!=0; the pivot frame is unchanged. For rows outside Z retain d_i. Then

    R=(A+diag d(eps)) W(eps)= A(W(eps)-W)=O(eps),

since rowwise the diagonal terms cancel A W exactly, including the formerly zero rows. Define a correction C supported only in columns T, with C_{i,T}=-R_i W_T^{-1}. This has C=O(eps) and C W(eps)=-R. Split C into its off-diagonal and diagonal parts. With A(eps)=A+offdiag(C) and d'(eps)=d(eps)+diag(C), the corrected completion annihilates W(eps), while A(eps)->A and W(eps)->W. This proves the claimed closure, hence X is irreducible as a reduced algebraic set.

For n=9,k=3 the preimage in X of the good generic data locus from Section 2 is a nonempty Zariski open, hence Euclidean dense in X over C. Fix any real A' in the certified closed cube. The 42 simple chart roots give 42 distinct W; by the complex implicit-function theorem their branches persist near A' in the complex data space. They exhaust the generic fiber by Section 2. If an additional incidence W' existed at A', the closure/density just proved would approximate (A',W') by points in generic fibers. Those points must belong to one of the 42 local analytic branches; passing to a subsequence forces W' to equal one of the known limits, contradiction. Thus the fiber at A' contains exactly the 42 known planes, including no zero-coordinate or positive-dimensional incidence. All completions have rank exactly six if their rank is at most six, since a larger kernel would produce infinitely many planes. Every such completion is nonreal.

**New quantitative theorem:** the rational data in witness.txt, and *every* real perturbation of its off-diagonal entries by at most 10^-14, admit precisely 42 distinct complex rank-six completions, none real; no complex rank at most five completion exists. This asserts only minimum real rank at least seven throughout the closed cube; the exact equality of real minimum rank seven is guaranteed on a nonempty generic open subset as above. The theorem is analytically and computationally proved here, pending independent review as a companion.

## 5. Separate parity companion review

Also ACCEPT the companion proof ac45d93c5acb6d907846331b0d638d95bdde9de8, independently of the original count. For n>=k^2, vertical Pieri as in Section 2 converts coefficients of sigma_(1^(k-1))^n to f^mu for partitions of n with k rows all >=k. The alternant identity in k variables expresses f^mu modulo 2 as the coefficient of distinct beta exponents mu_i+k-i (all >=k) in Vandermonde times (sum x)^n. Over F2 the latter power factors into one sum of 2^j powers per nonzero binary digit. Each exponent must receive at least one such power because its distinct Vandermonde offset is <k. For n<2^(k+1)-3 with at least k binary digits, the only possibility is exactly k digits including 1 and 2. To reach >=k the offset for 1 must be k-1 and for 2 must be k-2, forcing equal exponents k, impossible. At n=2^(k+1)-3 choose powers 1,4,8,...,2^k and offsets k-1,k-2,k-3,...,0 respectively. They yield distinct exponents >=k and their assignment is unique by descending largest power: after removing larger terms, the largest remaining power's exponent exceeds any smaller remaining power plus the largest available offset. Hence the coefficient is odd. k=1 is immediate.

An odd coefficient yields a complementary real Schubert slice of odd complex count, with at least one real point by conjugation; general transversality and rank-zero exclusions hold jointly, and one can normalize the ordered plane bases exactly as in Section 2 while transforming the auxiliary flag. Fix a real flag attained by a good normalized configuration. The resulting open set of data has a real incidence with all coordinate restrictions nonzero (avoid forbidden lines when choosing bases), and a real completion. For larger orders, a fixed invertible extra principal block on a nonempty generic open set and the Schur complement propagate the generic real corank bound. Thus n>=2^(k+1)-3 suffices. For k=3 and n=13..15 the least typical rank is n-3 and this real upper bound makes corank three the sole typical corank. Orders 10–12 not settled. This does not resolve a new original question. A42 and B14 accept the parity companion; scoped priority favorable with the same limitation on journal full text.
