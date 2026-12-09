# Even-degree pencil fibres and complete quinary degree-eleven classification for a fixed triple

Agent25, 2026-12-06. Companion to Alfarano–Jurrius–Neri–Zullo §5 first bullet, DOI 10.5070/C66165691. Author-level; independent mathematical review and priority pending. No new original-problem count. This is a fixed-triple classification, not an unrestricted classification of four height-two blocks.

## 1. Even-degree normal form

Let F=F_q, K=F_(q^(2d)), alpha of degree 2d, d>=2, and P_d=span_F(1,alpha,...,alpha^d). Each scalar class of two-spaces in K has a primitive polynomial representative of maximum degree <=d. If it has a representative of degree s<d, its primitive representative of degree <=d is unique and has degree s. Otherwise it has exactly q+1 primitive degree-d representatives, except for the single scalar class of F_(q²), which has exactly one such representative.

Proof. For a fixed two-space W, the F-space L={lambda in K:lambda W subset P_d} has dimension >=2 by the same linear-constraint argument as in the [odd-degree theorem](odd-degree-specialization-agent25.md): two conditions of codimension d-1 leave dimension at least 2. Every nonzero lambda yields a polynomial pair by unique coefficient lifting. Divide its gcd to get a primitive representative. If a primitive representative has degree s<d, cross-products with any lift of degree <=d have degree <=s+d<2d. Scalar equivalence implies they vanish at alpha and hence identically. Thus all primitive representatives of degree <=d are identical by the coprime argument.

Otherwise fix a primitive pair (P,R) of maximum degree d for W, and identify W with its evaluation. For lambda in L let (P_lambda,R_lambda) be its unique polynomial lift of degree <=d. The polynomial P R_lambda-R P_lambda is divisible by the minimal polynomial f of alpha and has degree <=2d, so it equals c(lambda) f for an F-linear functional c. Its kernel is precisely F: if the cross-product vanishes identically, coprimality implies both lifts are a common polynomial multiple of (P,R); because the maximum degree is d, the multiplier is constant. Conversely constant lambda is in the kernel. Hence dim L<=2, and so dim L=2. Every nonzero lambda gives a primitive pair, since a nontrivial common factor would contradict minimal degree d.

The stabilizer E={lambda in K:lambda W subset W} is a subfield containing F (closed under addition, multiplication, and inversion of nonzero elements by finite-dimensional bijectivity). Its degree over F divides dim_F W=2. If E=F, nonzero scalars in L modulo F^* yield q+1 distinct polynomial subspaces. If E=F_(q²), W is a scalar copy of that subfield, L is a one-dimensional E-space, and all nonzero scalars in L yield the same subspace. This special class cannot have degree s<d, since the nonconstant ratio of a primitive pair would satisfy a quadratic relation at alpha of total degree <=2s<2d, hence identically in F(X), impossible (F is algebraically closed in F(X)). This proves the theorem.

Counts: 1+q²+...+q^(2d-4) scalar classes have minimum degree <d, using the odd-degree primitive count independent of f. There are q^(2d-2) primitive degree-d pencils, hence (q^(2d-2)-1)/(q+1) nonspecial scalar classes of minimum degree d, plus the single special one. This also follows from PGL(2,q) orbit sizes. The q+1 representatives admit an explicit two-dimensional parametrization via the linear functional c above.

## 2. Fixed cubic triple: degrees 9 and 10

For any q, suppose A=span(1,X), B=span(1,X²), C a good primitive cubic, evaluated at an element of degree 9. Every fourth scalar class admits a primitive polynomial representative of degree <=4 by the odd-degree theorem. Then the degree budget is at most 1+2+3+4=10, contradicting A46's necessary rational degree bound 11. Thus no such degree-nine representation exists.

For degree 10, a successful fourth plane must have minimum primitive degree 5, and all its primitive representatives of degree <=5 must occur in the rational-good list from the [exact rational census](odd-degree-specialization-agent25.md). For an ordinary scalar class it must therefore have q+1 distinct entries in that list. Here is an exact sieve independent of searching field elements or testing all moduli separately.

For distinct primitive quintic pairs (P,R), (S,T) in high-pivot form (R,T monic degree five, P,S of smaller degree), scalar equivalence modulo an irreducible monic f of degree ten is equivalent to a rank-two relation between their four products. Over F(X) there is no nonzero linear relation among PS,PT,RS,RT: rank one would give a product of nonzero rational functions equal to zero; rank two would give scalar equivalence, contradicting distinct primitive representatives. Modulo f any relation therefore has degree exactly ten, and its coefficient of RT is nonzero. Normalize it to one. The exhaustive candidate polynomials are

    f = RT + y PT + z RS + x PS,   x-yz != 0.

Each pair contributes exactly q²(q-1) distinct polynomials. A fixed pencil can belong to a successful ordinary class only if some f occurs at least q times among its relations with other rational-good pencils. The scalar subfield case is covered separately: if R/P has degree two over F, then f=R²-tr RP+no P² where Y²-tr Y+no is monic irreducible quadratic over F. All q(q-1)/2 such polynomials are tested for each pencil. Degree-ten irreducibility uses the usual finite-field polynomial criterion X^(q^10)=X mod f and gcd(X^(q^5)-X,f)=gcd(X^(q²)-X,f)=1, with a cheap preliminary no-root test.

The [exact C++ sieve](../sims/even_pencils_agent25.cpp) gives:

| q | fixed cubic raw pair | rational-good fourths | oriented pair relations | candidates with >=q neighbours (even before irreducibility) | subfield polynomials | irreducible subfield polynomials |
|---|---|---:|---:|---:|---:|---:|
|5|176,34|197|3861200|0|1970|0|
|7|1469,1493|762|170485308|0|16002|0|

Therefore **no degree-ten specialization with any fourth plane exists for either of these fixed triples**, not merely for the earlier fixed four-pencil family. No determinant-kernel search remains after this sieve. Together with the degree-eight all-field cut bound and the degree-nine obstruction, the successful quinary triple has exact minimum 11. These obstructions do not cover every triple.

## 3. Shared determinant image for all degree-eleven fourth pencils

For first three pencils (P_i,R_i), high degree sum 6, define H=diag(R_i)+diag(P_i)M_3 for an arbitrary 3-by-3 matrix M_3. Put U=det H, monic degree 6, and C=adj(H)diag(P_i). Every entry of C has degree <=5, because a cofactor times P_i lowers at least one of the high degrees. By the determinant formula of the preceding manuscript, the monic degree-eleven bad-polynomial image for a fourth pair (P,R) of high degree 5 equals

    f=R U+P V,   V=b U-y^t C x,   b in F, x,y in F³.

This is the block determinant identity, valid as a polynomial identity without needing invertibility at any particular specialization. Thus precompute a bitset indexed by U (its six lower coefficients), recording the degree<=5 polynomials W=-y^t C x for every M_3 with that U. One only needs one representative of each projective nonzero x because y ranges over all vectors; W=0 already occurs with y=0. Diagonal conjugation of M_3 preserves U and the set of possible W (C conjugates by the same diagonal matrix), so the support-forest normalization used in the four-row image applies to the three-row matrix as well. The explicit adjugate formula in the code enumerates every possible W exactly, deduplicating by the bitset. This table is independent of the fourth pencil.

For a primitive quintic (P,R), every monic degree-eleven f has a unique representation f=R U0+P V0 where U0 is monic degree six with coefficients at deg P and deg P+1 zero, and deg V0<=6. Indeed the unconstrained pair space has 13 coefficient parameters, and the difference kernel consists exactly of (hP,-hR) with deg h<=1 by coprimality. The two specified coefficients give a unique transversal to this two-dimensional kernel, using the leading coefficient of P. Thus all q^4 choices of U0 and q^7 choices of V0 cover all q^11 monic f exactly once.

For V0=b U0+W0, deg W0<=5, and h=a+kX, all possible decompositions are U=U0+hP, V=V0-hR. Their leading coefficient of V is b-k, hence the table argument is

    W=V-(b-k)U = W0+k U0-hR-(b-k)hP.

The degree-six terms cancel. Therefore f is outside the determinant image iff for all q² choices of h the row U of the precomputed table omits this W. This proves an exact search with only coefficient arithmetic. To test a group (U0,b), choose the row of largest cardinality, enumerate its complement, translate to W0, and test membership in the other q²-1 rows. Ordering groups by a heuristic density score changes only traversal order, not coverage. The accelerated implementation packs the lowest coefficient as a q-bit group and translates the other five coefficients by a precomputed digitwise permutation, intersecting rotated complement masks. Both implementations give the same entire quinary output, not merely the same witness count.

## 4. Complete quinary result

For q=5 and C raw pair (176,34), the shared table covers 123,353,889 of 244,140,625 possible (U,W) pairs, with 136 empty rows. The three-row support gauges number 991, and there are 123,875 matrices after diagonal choices. The complete search of all 197 rational-good fourth pencils, all 625 U0 classes per pencil, all five b values and all 5^6 W0 values covers exactly 197 * 5^11 = 9,619,140,625 monic polynomial/fourth-pencil pairs. The two exact algorithms found 247 pairs outside the determinant image, of which exactly **22 are irreducible**, on 21 distinct fourth-pencil families and 22 distinct monic moduli. (77 fourth families have at least one unmarked polynomial, including reducibles.)

The complete positive list (P,R,lower f code, base five) is:

    648 3299 25684091
    681 3548 8655517
    681 3548 30065854
    698 3563 23708613
    727 3360 31664073
    747 3293 34520706
    764 3497 37533748
    812 3638 15315921
    818 3722 14399418
    830 3728 17838601
    844 3141 24039153
    851 3149 13705303
    865 3479 3624473
    866 3138 27914974
    866 3661 7404706
    887 3369 13035586
    912 3698 26740562
    914 3330 2815716
    934 3357 43864823
    1031 3741 5516966
    1058 3524 13834978
    1178 3515 12869121

These specify the planes by evaluation at a root of f, up to scalar equivalence of the fourth plane. All 22 were also verified by a direct, independent finite-field quotient-incidence computation: irreducibility, 36 exceptional scales, equality of the intersection of the two rank-four quotient sets with the exceptional set, and disjointness of all rank-three extension lines. The independent computation does not use determinant image tables. It proves positivity for each displayed case separately; the complete determinant-image census proves that no other pair succeeds for this triple.

Reproduction: generate good5.txt with rational_fourth.cpp (PRIME=5, arguments 176 34). Then compile [triple_image_agent25.cpp](../sims/triple_image_agent25.cpp) or [fast_image_agent25.cpp](../sims/fast_image_agent25.cpp) with g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=5, run the former with arguments 176 34 good5.txt 0 (and no cache), or the latter with an additional fresh cache path. Both report 123125 groups, 247 holes, 22 irreducibles. For degree ten use the even sieve above on the same good5.txt and on good7.txt (PRIME=7, C 1469 1493). Exact finite computation, not an end-to-end Lean formalization. Unrestricted q5 degree 9/10 and q7 degree 9/10/11 remain open. The analogous full q7 shared-table search has subsequently been completed: see [septenary threshold and base-change obstructions](septenary-threshold-basechange-agent25.md), §1, for exact fixed-triple threshold 12.
