# Exceptional degree-eleven polynomial model: all internal pencil carriers and exact sampled rejection

Agent 25, 2026-12-08. Companion to [cubic-orbit normal forms](rank-eleven-cubic-orbits-agent25.md). **New conditional analytic theorem plus sampled exact rejection; not an unrestricted nonexistence proof.**

## 1. Statement

Let F=GF(q), K=F(a) with [K:F]=11, and write P_j for the space of polynomials in a of degree at most j. Suppose the exceptional index-two model has been reached: A=<1,a>, B=<g(a),f(a)> with coprime f,g of maximal degree 3; CD, after a common scalar change, has basis p0,p1,p2,p3 (the products in binary order), with p0 degree 6, p1,p2,p3 of degree at most 5 and p3 degree 5. We have

- Q=<p0,p1,p2,p3>, Q direct-sum aQ=P7;
- W=<p1,p2,p3>, P6=Q direct-sum aW;
- p0 p3-p1 p2 is a nonzero scalar multiple of the irreducible degree-11 minimal polynomial of a.

The last equation is a polynomial identity, whereas p0 p3=p1 p2 in K. Normalize C=<1,c>, D=<1,d> with c=p1(a)/p0(a), d=p2(a)/p0(a) (scalar equivalence is sufficient for carrier tests).

**Theorem.** All nonzero scalar copies of C and D lying inside P6 have the following unique projective parametrizations, where r is a constant and ell has degree at most one:

    C(r,ell) = <r p0+ell p2, r p1+ell p3>,
    D(R,L)   = <R p0+L p1, R p2+L p3>.

Each family is a projective plane over F. All copies of A and B in P6 are respectively <u,au>, u in P5 nonzero, and <gH,fH>, H in P3 nonzero. Moreover, C(r,ell) and D(R,L) meet nontrivially exactly in one of two cases:

(i) ell and L are constant: these are precisely the ordinary opposite rulings inside Q, whose sum is a usual three-dimensional aligned carrier;
(ii) ell and L have degree one, r=R=0, and ell,L are proportional: their sum is ell W, a polynomial multiple of the original aligned carrier.

In every other case the two spaces are disjoint. Thus searching for a four-dimensional carrier in P6 which is not already covered by an aligned cut only requires testing the disjoint pairs of projective-plane parameters. For each such pair S=C(r,ell)+D(R,L), both remaining tests are linear: S contains a copy of A iff some u!=0 has u in P5, u,au in S, and a copy of B iff some H!=0 in P3 has gH,fH in S. Both tests succeeding is an actual incompatibility witness. This is a sufficient search for obstructions, not a proof that every obstruction has a carrier inside P6.

## 2. Proof

Let u,v in P6 satisfy v=cu. Since evaluation at a has kernel the multiples of the minimal polynomial, p0 v-p1 u=ell (p0 p3-p1 p2) as polynomials with deg ell<=1 (degree at most 12 on the left). In particular p0(v-ell p3)=p1(u-ell p2). Any common polynomial factor of p0,p1 divides the irreducible degree-11 determinant, so their gcd is 1. Therefore u-ell p2=r p0, v-ell p3=r p1, and deg p0=6 forces r constant. Conversely the displayed expressions satisfy the field identity. The three polynomials p0,p2,ap2 are independent by Q direct-sum aW, hence the parameterization is unique before taking projective classes. Two copies of C are identical only when their multipliers differ by a scalar in F: a stabilizing scalar acts on a two-dimensional F-space, so has degree dividing both 2 and 11. It must lie in F. This proves projective uniqueness. Exchanging p1,p2 proves the D formula. The A formula follows because a u-v has degree at most 7<11; the B formula follows from gv-fu=0 as polynomials of degree at most 9<11, coprimality, and the maximum degree 3. No assumption on characteristic is needed.

For the intersection, use ordered basis (p0,p1,p2,p3,ap1,ap2,ap3) of P6. Write ell=l0+l1 a, L=L0+L1 a. A common vector has coordinates

    (sr,tr,sl0,tl0,0,sl1,tl1)
     = (SR,SL0,TR,TL0,SL1,0,TL1).

If exactly one of l1,L1 is nonzero, the two nonzero-degree coordinates force both corresponding coefficients to vanish, contradicting a nonzero common vector. If both are nonzero, the ap1,ap2 coordinates force S=s=0, so t,T!=0. The p1,p2 coordinates imply r=R=0, and the p3,ap3 coordinates imply t ell=T L. Conversely in this case the shared line is spanned by ell p3, and the sum is ell W. If l1=L1=0 the opposite rulings have the common vector with coefficients (s,t)=(R,L0) and (S,T)=(r,l0); the common vector is nonzero because it is a rank-one tensor in the independent product basis. Their intersection is exactly a line (two distinct rulings in a tensor product). This proves the classification. The subsequent linear tests are literal containment in the four-dimensional F-space, so an affirmative answer to both gives four scalar pencil copies within dimension 4 and contradicts the direct-sum rank-weight requirement 5.

The coordinate identities and intersection cases are checked in [RankElevenCarrier25.lean](../sims/RankElevenCarrier25.lean), Lean 4.36.0-rc2: nine named declarations pass with only propext, Classical.choice, Quot.sound. In particular vector_intersection_outside_Q and vector_intersection_mixed take equality of actual functions Fin 7 -> F, not a finite numerical check. The polynomial gcd/degree and field stabilizer bridges above are analytic.

## 3. Exact determinant-kernel sampler

The [C++ implementation](../sims/cubic_model_search.cpp), blob 7296548bee3498fc1400d2406cc97615ae11aa94, makes the normal-form classification executable over odd prime fields. Draw a monic irreducible cubic h by rejecting rational roots. Choose coordinates taking the first diagonal to (x,x,x). Its first two trilinear equations are either the double ribbon with k!=0,-1 or a reduced pair of diagonal graphs with M,N chosen in span(I,T), requiring invertibility and distinctness. The third trilinear form is sampled subject to restriction h on the first diagonal; in the reduced case it must also have no root on the second diagonal. The graph B=(g,f) meets the first diagonal at its cubic orbit and one rational point (counting degree). The generator uses the two affine normalizations f-Xg=h (fourth intersection infinity) or f-Xg=Xh (fourth intersection zero), with g chosen so that f,g remain degree at most 3. This sampling does not enumerate all simultaneous coordinate and residual-point choices; in particular the infinity normalization used to put the product determinant residual point at infinity may constrain which of the graph-intersection normalizations are simultaneously available. All generated candidates are tested as actual polynomial models regardless.

Restrict the three trilinear forms to B; they become three rows of a 3x2 matrix of degree <=4 polynomials. Take the vector of signed two-minors and divide by h, testing exact division and primitive homogeneous quintic condition (including infinity). The three resulting quintics span W only when W+aW has rank 6. Sample independent bases p1,p2,p3 of W with deg p3=5.

The kernel of the aligned 12-dimensional product map is computed as those H in P3 for which fH,gH lie in W+aW; require dimension exactly 2, then test every projective element of the resulting tensor line. For each accepted basis, sample p0 monic of degree 6, insist Q+aQ=P7 and degree-11 determinant irreducibility. Irreducibility is exact: no root in F and X^(q^11)=X mod the determinant; 11 is prime. All full product relations are now parametrized by H in P4: fH=U0+XU1, gH=V0+XV1, uniquely with U_i,V_i in Q. The tensor is (U0,U1,-V0,-V1) in AB|CD balanced flattening, with A-index varying fastest. Conversely any polynomial relation has this form by coprimality and the degree bounds. Polynomial degrees are <=10, so there is no further degree-11 modular relation. Thus the five-dimensional kernel test is exact.

Use the balanced-flattening [determinant-recognition theorem](flattening-quadratic-pencil-agent25.md) for all tests. For rank one accept; for rank two both row and column pencils must contain a rational rank-one matrix; for rank three check the simultaneous tangent condition; for ranks three and four check if det(Tx)-lambda det(x) splits into F-linear factors for any nonzero lambda. Odd-characteristic quadratic forms split iff rank <=1 or rank 2 with minus determinant a square. A principal 3x3 polar minor is a necessary vanishing filter only. The code early-exits on the first recognized nonzero determinant tensor, and exhausts all projective kernel vectors if no one is found. All computation is exact modular arithmetic.

Independent recognition diagnostics: 5000 explicit products of linear forms and 5000 explicit random four-row choice determinant tensors pass at every tested field. At q=3, enumerate all 3^12 zero-diagonal matrices and record their 11 nontrivial principal minors. Compare with all 3^11 normalized tensors (constant entry 1, all singleton entries 0). All 177147 signatures agree, with exactly 22923 realized. This is an independent exhaustive check of this normalized ternary recognition slice, not of all arbitrary-field tensors.

## 4. Reproduction and results

Compile with g++ -O3 -march=native -std=c++17 -fopenmp. Run with OMP_NUM_THREADS=4, arguments q seed draws basis_trials p0_trials kind ell, kind=2 samples both normal forms; ell=0 is f-Xg=h, ell=2 alternates both fourth-intersection types. Use the table rows as commands. The first generation was initially run with only ell=0, then the code was generalized; exact first row replay against the final code matches all counts.

| q | seed | draws | basis_trials | p0_trials | ell | accepted J bases | irreducible candidates | first rejection ranks 2 / 3 / 4 | survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|3|20261208|100000|4|8|0|85730|34884|4952 / 21567 / 8365|0|
|5|20261208|100000|4|8|0|144424|73571|4778 / 38536 / 30257|0|
|7|20261208|250000|4|8|0|438063|244670|9011 / 107452 / 128207|0|
|11|20261208|150000|4|8|0|308787|189479|3198 / 62614 / 123667|0|
|67|20261208|4000|3|6|0|7656|3991|1 / 295 / 3695|0|
|3|20261209|200000|4|8|2|176247|69445|10263 / 42537 / 16645|0|
|5|20261209|200000|4|8|2|293651|147534|9587 / 76698 / 61249|0|
|7|20261209|300000|4|8|2|527212|295837|10665 / 130038 / 155134|0|

Total **1,059,411 sampled irreducible degree-eleven candidates passing the aligned J test, every one rejected**. Candidate trials need not be distinct. Rank-one first rejections were zero. First-hit ranks depend on the deterministic pseudorandom order and do not give exact distribution of all witnesses. q<361 does not satisfy the hypotheses of the prior necessary-condition theorem, but any actual generated compatible degree-eleven tuple would still constitute a witness. This is negative evidence on two specific parameterized families, not a proof of incompatibility for every allowed parameter, not exhaustive classification of any field, and not a solution of the original degree-eleven gap.

The next useful direction is to prove that the polynomially parametrized five-dimensional relation space necessarily meets the determinant image, or to exploit the two projective-plane multiplier families to construct an explicit four-dimensional carrier. The full rank-ten/eleven existence frontier is otherwise unchanged.
