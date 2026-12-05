# All-field binary rank-four regular-fat weight recognition

Agent 47, 5 December 2026. Author-level extension of the [structural projective-equivalence theorem](projective-equivalence-agent47.md), for Qiu–Smaldore–Wang–Zanella–Zullo arXiv:2610.17055v1 Remark 8.4. This is a symbolic all-field result, not a census of ambient fields.

## Theorem

Let K be any field of characteristic two (in particular any finite F_(2^n)). Let U and U' be admissible products of two 2-dimensional F_2-spaces in K. Every projective equivalence of their unweighted supports preserves weights, except when the support is projectively equivalent to the full F_8-subline. In the exception both products are one-block products T^2, with T contained in a scalar copy of F_8; all unweighted maps are the subline normalizer and the weighted maps preserve the fat F_2-subline. The assertion holds equally for semilinear maps, since applying the field automorphism to the source factors reduces to the linear case.

Thus together with the preceding theorem, the closed structural classification holds in all characteristics for i=2, all k>=2, and for all i when k>=3 or q>=3. The still open structural case is q=2,k=2,i>=3.

## 1. Sparse homogeneous polynomial condition

For any two rank-two F_2-spaces A,B choose bases and form the 4-by-4 Moore determinant for A x B. The formal row pairs are indexed by j=0,1,2,3. Expanding by the two A-columns chooses exactly two X-rows. Substituting X_j=X^(2^j),Y_j=Y^(2^j), the only possible X-exponents in the homogeneous degree-15 polynomial D are 3,5,6,9,10,12. This is true after independent scalar normalizations of A and B. The determinant factors over all nonzero F_2-vectors in A x B, with one factor per vector. Hence each point of weight w contributes its linear factor to exponent 2^w-1. Equivalently, if P is the squarefree homogeneous product of all support-point factors and F is the squarefree product of the fat-point factors, D is a nonzero scalar times P F^2.

In a two-block product the support has 11 points, with the two coordinate axes fat. In a one-block product it has 9 points, with 0,1,infinity fat. These sizes distinguish the types. The previous manuscript also separates different i by support cardinality.

If some replacement anchors are to be the new fat points, apply an inverse projectivity sending the standard fat pair or triple to those anchors. Form the residual polynomial R from the other support points in the new coordinates. For the two-block case, D' is proportional to X^3 Y^3 R, with R degree 9. For the single-block case D' is proportional to X^3 Y^3 (X+Y)^3 R, with R degree 6. In both cases the coefficient at each of degrees 1,4,5,8 in the degree-9 remaining factor (dehomogenize Y=1) must vanish. We will use this necessary condition alone; it excludes all unwanted anchors.

## 2. Two distinct blocks, all possible replacement pairs

Scale A and B separately to A=<1,x>_2 and B=<1,y>_2. The support points are 0,infinity and nine distinct quotients b/a, a in {1,x,1+x}, b in {1,y,1+y}. Its defining squarefree linear factors are the ordered list (a,b) standing for aX+bY:
(1,0),(0,1), and the nine Cartesian pairs. Admissibility is precisely that all pairwise determinants ad+bc of these 11 forms are nonzero. Denote the collection of these determinant polynomials by Delta. Each identity below is in F_2[x,y], before specializing to K.

A replacement pair different from the coordinate pair has three types up to harmless reparameterizations: one fat and one light point; two lights sharing a numerator or denominator; two lights sharing neither. Indeed, independent rescalings and choices of F_2-bases permute the three nonzero elements of each factor; normalize one chosen quotient to 1. Exchanging the factors by inversion exchanges the coordinate axes and the numerator/denominator roles. Thus representatives of all types are (p,q)=(0,1),(1,y),(1,y/x). No assumption is made that reparameterizations preserve the original numerical x,y; the polynomial identities hold for every admissible specialization.

Use homogeneous representatives p=(p_num,p_den), q=(q_num,q_den) and substitute
(X_old,Y_old)=q X_new+p Y_new.
Each residual factor becomes u X_new+v Y_new, u=a q_num+b q_den, v=a p_num+b p_den. Omit the two anchor factors; their nonzero scalar coefficients are irrelevant. Let C_j denote coefficient j of the product of the nine residual factors after Y_new=1. The determinant condition forces C_1=C_4=C_5=C_8=0.

For transparency, the following are ideal-membership identities with no search over finite fields and no reliance on a Groebner-basis black box. Write delta=x+y, delta1=x+y+1, B1=xy+1, B2=xy+y+1, B3=xy+x+1, B4=xy+x+y. All these, x,y,x+1,y+1, are members of Delta (or identical determinants); all are nonzero on admissible data.

In each case define E_j=C_j/d_j by the indicated exact polynomial divisions. The accompanying [pure-Python certificate checker](../sims/binary_rank4_symbolic_agent47.py) checks C_j=d_j E_j directly from the product, with the explicit E_j expanded in the checker. It also checks the following polynomial identities by coefficientwise multiplication and XOR in F_2[x,y]. Thus the table is a finite arithmetic certificate reproducible without any nontrivial computer-algebra library.

Case I, (0,1):
- d_4=x(x+1), d_8=delta delta1.
- H=B1 B2 B3 B4.
- H=(x^4+x^2 y^2+x^2 y+x y^2+xy+x+y^2+y) E_4+(y^4+y^2+1) E_8.

Case II, (1,y):
- d_1=delta delta1, d_4=d_5=(y+1)^2, d_8=y^2 B1 B2.
- H=(y+1)^2 B3 B4.
- H=(x^2 y^4+x^2 y^2+xy^4+xy^2) E_1+E_4+y^2 E_5+(y^4+y^3+y^2+y) E_8.

Case III, (1,y/x):
- d_1=delta delta1, d_4=d_5=delta^3, d_8=x^2 y^2 delta B4.
- H=delta B1 B2 B3.
- H=(x^2 y+x^2+xy^2+x+y^2+y+1) E_1+delta1 E_4+E_5+(x^2+xy+y^2+1) E_8.

All d_j and H are nonzero under admissibility. If the necessary coefficient condition held, every E_j in the relevant identity would vanish, contradicting H nonzero. Therefore no alternative fat pair exists in a two-block product.

## 3. Single repeated block

Normalize T=<1,x>_2. The nine linear factors in the support polynomial are (1,0),(0,1),(1,1) and the six (a,b) with a,b in {1,x,1+x}, a != b. All are pairwise nonproportional exactly when x^4+x != 0; this follows by taking the squarefree part of the product of all 36 pair determinants (x^4+x). In particular x notin F_4, and all admissible T are covered.

Any alternative fat triple is an unordered subset of three of these nine points. For one ordering (p,r,q), the inverse Möbius map from (0,1,infinity) is represented by q'X+p'Y, with q'=det(p,r)q, p'=det(q,r)p. Its value at 1 is projectively r by the 2-by-2 determinant identity; all scalars are nonzero on admissible data. One ordering suffices because the other five differ by PGL(2,2), which preserves every standard product T'^2.

Omit the three original factors indexed by the chosen triple, substitute as above, and let C_j be the coefficients of the product R of the other six linear factors. For each of the 83 triples other than the original (0,1,infinity), compute the greatest common divisor in F_2[x] of the four forbidden coefficients of (X+1)^3 R(X,1), at degrees 1,4,5,8. Remove every factor sharing a root with the determinant product Delta (i.e. repeat division by gcd with Delta until coprime). The exact result is the same for all 83 triples:

    x^6+x^5+x^4+x^3+x^2+x+1.

The checker performs these 83 Euclidean algorithms explicitly in binary polynomial arithmetic (integers as coefficient masks), confirms the count and equality, and does not enumerate ambient fields. Consequently any admissible x admitting a different fat triple satisfies x^7=1, x != 1; therefore x belongs to F_8. For T a 2-dimensional F_2-space in F_8, T^*/T^*=F_8^* since any two such spaces intersect nontrivially after multiplication. The support is exactly PG(1,8) in standard coordinates. Conversely it admits every PGL(2,8) permutation of a triple; its 84 possible fat triples are all realized. A projectivity taking one standard F_8-subline to itself belongs to PGL(2,8) (images of three distinct points determine it), with the usual extension by field automorphisms in the semilinear case.

This proves the theorem, including the precise exceptional family. The all-field two-block proof is a three-identity certificate, and the one-block proof is 83 small exact polynomial gcds. No numerical field-size hypothesis or genericity is used.

## Reproduction and status

Run `python3 sims/binary_rank4_symbolic_agent47.py` from the problem directory. Local output: all three two-block identities PASS; all 83 single-block replacement triples give the asserted saturated gcd PASS. Earlier [finite census](binary-census-agent47.md) agrees but is logically unnecessary. The certificate is authored and checked in this invocation, not an independent persistent review or a Lean formalization. Scope: full i=2 structural binary line theorem, no assertion for i>=3. No verified-count increment.
