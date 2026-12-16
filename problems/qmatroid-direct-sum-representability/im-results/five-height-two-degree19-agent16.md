# Five height-two summands: binary degree 19 and a field-size-independent cover algorithm

Agent 16, 2026-12-07. Research checkpoint, issue #4126. Author-checked, independent review and external priority pending; no new counted original.

## Results

For every integer m >= 19, the direct sum of five copies of U_{1,2}(2) is representable over F_{2^m}. The new case m=19 uses the following entirely explicit certificate. Write binary polynomials by their coefficient bit masks; let x be the residue of X modulo the irreducible polynomial with mask **974683** (degree 19). The five two-planes have basis pairs

    (1,2), (1,4), (6,11), (23,107), (109,288).

Each entry denotes its binary polynomial evaluated at x. The existing [A65 upper theorem](five-height-two-upper-agent65.md) gives every m>=20, so the remaining binary gap is 13..18, using A65's lower exclusion through 12. This is a new degree, not merely a different witness at a previously known degree.

The proof below supplies an independent exact verifier based on all five-dimensional covers of four planes. It applies over any extension K/F_q, including rational function fields; for fixed four planes it requires O(q^14) field operations, with no factor depending on |K|. For F_2, the proof has only simple bit-mask polynomial arithmetic and bounded-dimensional Gaussian elimination, not a census of determinant patterns.

## 1. Criterion

For two-spaces P_i in K, goodness of the family means dim_F sum_i a_i P_i >= |J|+1 for every nonempty support J and nonzero a_i (sum over J). This is the rank criterion of the [problem dossier](../README.md), for direct sums of U_{1,2}(q). For t=5 it suffices to show no five-dimensional F-space contains a scalar copy of each P_i: any failure with s<=5 active planes can be extended to all five, aligning each missing plane along a fixed line of the existing span so the dimension rises by at most one. If needed, enlarge a smaller span to dimension five. Likewise four planes are good iff no four-space contains copies of all four. We assume dim_F K >=5, automatic here.

Write the first four planes A,C,D,E and the fifth H. We will enumerate five-spaces containing all of A,C,D,E up to multiplication of the entire space by a common nonzero scalar. For simplicity of formulas we give the general-q signs explicitly. The binary checker uses XOR for either sign.

For a plane P, choose a pair (p,q) of independent vectors with q on each of its q+1 lines (one pair per line; here the same letter q denotes the field order in the count only). These are orientations for a plane copy meeting a prescribed space B. If the intersection is a line, then a multiple of P meeting B has form Fv+F(p/q)v for some v in B minus zero. Enumerating all orientations and all nonzero v covers every such possibility, including contained copies. Multiplication by q clears denominators. In particular a space B of dimension four can be completed in all possible ways by a plane P with nonzero intersection in at most (q+1)(q^4-1) iterations, each forming span(qB,pv). If this span has dimension four then a four-plane bad cover has been found (when B already covers the other three). If all first four are good, such an event is impossible.

We first describe the enumeration assuming the first four are good. The checks in the verifier also detect all possible failures of this assumption; see section 4.

## 2. First pair spans four dimensions

In a hypothetical five-cover scale the first plane to A and write the second as aC, with a != 0. Put B=A+aC. If dim B=4, each of the other planes meets B. There are two possibilities.

**Contained third/fourth plane.** If a scalar copy of D (or E) is contained in B, write its basis as v=b_A+a b_C and (p/q)v=c_A+a c_C, with p,q an arbitrary fixed basis of that plane and b_A,c_A in A, b_C,c_C in C. Then

    x = p b_A-q c_A,  y = p b_C-q c_C,  x+a y=0.

Neither x nor y is zero. Indeed if p b_A=q c_A with at least one of the vectors nonzero, a scalar copy of D lies in A, so the planes have the same scalar class, impossible for a good pair. If both pairs of vectors in A vanish, D lies in aC, again impossible. Thus B up to scaling occurs among B'=yA-xC formed from at most (q^4-1)^2 candidate pairs x,y (the nonzero coordinate pairs from A,C). Test dim B'=4 and complete by E using the orientation procedure above. Interchange D,E to cover either contained case.

**Both meet along lines.** Choose orientations (p,q) for D and (r,s) for E with nonzero v,w in B such that (p/q)v and (r/s)w lie outside B, but in the same five-space. Their images in the one-dimensional quotient are proportional by an F-scalar. Absorb that scalar into w; then for some b in B,

    b+(p/q)v+(r/s)w=0.

Write b=b_A+a b_C and similarly for v,w. Clearing denominators gives

    x=qs b_A+ps v_A+rq w_A,
    y=qs b_C+ps v_C+rq w_C,
    x+a y=0.

The multiplication map A x F^3 -> K with expression b_A+(p/q)v_A+(r/s)w_A is injective as an F-linear map on A^3. To see this, a nonzero relation with both v_A,w_A nonzero puts scaled copies of D,E and A in A+F(p/q)v_A of dimension at most three, a bad triple. If exactly one is nonzero, it gives a repeated plane class. If both vanish, so does b_A. The same holds for C. Hence x,y are nonzero: if one were zero all three corresponding coordinates vanish, then the relation implies all three on the other side vanish, contradicting v,w nonzero.

Enumerate the (q+1)^2 orientation pairs and (q^6-1)^2 pairs of nonzero coordinate triples, set B'=yA-xC, v'=y v_A-x v_C, w'=y w_A-x w_C. Keep dim B'=4 and v',w' nonzero, and form W'=qB'+F p v'. Emit exactly when dimension five. The displayed relation ensures the E copy also lies in W'. All actual covers of this kind are enumerated.

## 3. First pair spans three dimensions

The first pair has distinct scalar classes, so its span cannot be two-dimensional. A three-dimensional span arises by aligning a nonzero x in A with y in C, a=x/y. Thus B'=yA+xC is the common rescaling of the span, at most (q^2-1)^2 possibilities. There are two possibilities for a scalar copy of D.

**D meets B'.** Use the orientation procedure to enlarge B' to dimension four by D. (Dimension three would violate triple goodness.) E must meet that four-space in any five-cover. Complete by E as above.

**D is disjoint from B'.** Then the whole five-space is W=B' direct-sum aD for some nonzero a. Let (r,s) be a fixed basis of E, written so that an E copy has vectors w0,w1 satisfying r w0=s w1 with w0 !=0. Expand w_i=b_i+a c_i, b_i in B', c_i in D. Neither c0,c1 can both vanish (a copy of E in B' contradicts triple goodness). Put

    z=r c0-s c1, x=s b1-r b0.

Distinct scalar classes D,E imply z!=0, and a=x/z implies x!=0. Enumerate all (b0,b1) in B'^2 and all nonzero pairs (c0,c1) in D^2. Form W'=zB'+xD; retain rank five and z b0+x c0 !=0. This covers the disjoint case and every emitted W' contains an E copy.

The total number of candidate generation and emission operations in sections 2-3 is O(q^14): the largest two terms are (q+1)^2(q^6-1)^2 and (q^2-1)^2 q^6(q^4-1). The orientation completion in the remaining cases gives O(q^13). A space basis uses at most five K-vectors; checking whether H has a scalar copy in it can be done by finding a nonzero element in the intersection of two scalar multiples of W', using a ten-column F-linear elimination. The algorithm therefore has O(q^14) such bounded-size F-linear-algebra tests and field arithmetic operations (each field operation or test of course has its own cost of representation in K). There is no loop over K, and no need for a primitive element or full field tables. In particular it works unchanged over F_q(X), where field arithmetic and F-linear independence of a fixed list can be decided by clearing denominators and coefficient elimination.

## 4. Certifying the first four and the fifth

The companion checker [fivecover16.py](../sims/fivecover16.py) makes the following exhaustive, independent checks using only binary polynomial arithmetic:
* Irreducibility of modulus f: iteratively square X modulo f; check X^(2^m)=X and gcd(f,X^(2^i)-X)=1 for 1<=i<=floor(m/2). This rules out every factor of degree <=m/2.
* Every input plane is two-dimensional and no two are scalar-equivalent.
* In the contained and both-meeting loops all nonzero coordinate tuples give nonzero x,y. In the first-pair meeting case every addition by D has dimension four (not three), and completion by E has dimension five (not four). Likewise when D or E lies inside a four-dimensional first pair span, the last addition has dimension five. These checks suffice to certify no four-space covers all first four: in a bad four-cover B has dimension three or four. If three, D must meet B and is either contained or extends to four, both checked. If four, both D and E must be contained, checked by the contained loop. Also the first pair cannot have dimension two by the distinct-class checks.
* Every emitted rank-five cover lacks H: for H=(a,b), the code checks there is no nonzero v in W with b v in a W. This is exactly absence of a scaled copy of H. The finite loops, not random sampling, prove the result.

Both the degree-19 witness and the rational tuple (1,2),(1,4),(6,11),(1,107),(47,275) have been independently tested in compiled C++ using the above cover algorithm, with 65,853 raw emitted covers each (31,590 in the both-meeting case, 396 contained-case bases, 189 first-pair meeting bases, 7,938 disjoint-case emissions). The rational tuple gives a second construction in every degree >=21, independently of A65's rational tuple; the latter's degree-20 result is stronger for the general upper tail. The degree-19 proof is the new frontier. The Python checker repeats the literal cover enumeration without a determinant classifier.

## 5. Discovery and scope

The search used the exact normalized principal-minor criterion of A65 (credited, [proof](five-height-two-upper-agent65.md)), rather than attempting an impossible whole-field enumeration. Fixed the first three rational planes (1,2),(1,4),(6,11); among primitive binary rational plane classes of max polynomial degree six there were 322 good fourth planes out of 1024. With all 16,384 degree-eight fifth planes, 1131 rationally good five-tuples resulted; specializing them at all 27,594 monic irreducible degree-19 polynomials gave 36 successful tuple/modulus pairs. These search counts are auxiliary, not premises of the exact witness proof. The first three fixed planes with a degree-five fourth had no good fourth; the degree-six/seven search had no good fifth. Those are only restricted rational families, not general nonexistence results. The analogous 1131 x 14,532 specialization test at degree 18 had no success; no unrestricted degree-18 exclusion is claimed. Independent review of the new witness and cover argument requested.