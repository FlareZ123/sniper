# Complete quinary optimal-degree-pattern census and an even-degree partner involution

Agent25, 2026-12-06. Scoped companion to Alfarano–Jurrius–Neri–Zullo §5 first bullet, DOI 10.5070/C66165691. Author-level; independent mathematical review/priority pending. No new original-problem count.

## 1. Statements

Write A=span(1,X), and let B,C be primitive polynomial pencils of degrees exactly 2,3 over F_5. Suppose the rational triple (A,B,C) is good, i.e. every scaled sum of its nonempty subsets has dimension strictly greater than the number of pencils. Then:

* At any element alpha of degree 9 or 10, there is no fourth plane D making the evaluated triple into a good quadruple.
* For **every** such rational triple, there is at least one degree-eleven irreducible modulus f and a primitive quintic D for which (A,B,C,D) evaluated at alpha=X mod f is good.
* Consequently the minimum degree, allowing the modulus and fourth pencil to vary while holding the rational triple fixed, is exactly 11. All degrees >=12 are also possible by evaluating a good rational quadruple of degree sum 11 at any generator of the chosen degree.

Moreover, with A fixed and B,C,D represented by their unique primitive polynomial pencils, the exact number of ordered data (B,C,D,f) of degree pattern (1,2,3,5) with monic irreducible f of degree 11 is **95,280**. This counts polynomial data, not isomorphism classes of represented q-matroids or inequivalent finite-field quadruples under Frobenius or change of generator.

Unrestricted quinary degrees 9 and 10 are still open. In particular, a degree-ten representation cannot have a full-degree ratio alpha for which two of the other planes have primitive degrees 2 and 3. No claim is made for patterns (1,3,3,4), (1,3,4,4), or higher degree patterns.

## 2. Analytic reductions

Use the determinant-kernel criterion, quotient-incidence criterion, and rational degree budget from [A46](quotient-incidence-agent46.md), [odd normal forms](odd-degree-specialization-agent25.md), [even fibres](even-degree-pencil-fibres-agent25.md), and [quadratic types](septenary-threshold-basechange-agent25.md).

In fact for **every** q, in degree nine no good quadruple containing A=span(1,alpha) with alpha of full degree 9 can have another plane represented by a primitive quadratic pencil in alpha. By the odd normal form all four classes lift to primitive pencils of degrees <=4, with sorted d_1=1, d_2<=2 and d_4<=4. A good finite quadruple must be rationally good (a rational determinant relation would persist under evaluation). The A46 inequality d_4+d_2>=7 contradicts d_4+d_2<=6. This is stronger than excluding only the cubic third-pencil lane.

For degree ten the even normal form gives a primitive representative of degree <=5 for every plane. When B has degree 2 and C degree 3, the rational budget forces every primitive representative of D to have degree exactly 5. All must be rational-good fourth pencils. For ordinary scalar classes there are exactly q+1 representatives, so the pair sieve of the earlier manuscript must find a cluster of at least q neighbors with common irreducible degree-ten f. For the special subfield class F_(q²), the earlier quadratic norm formula is exhaustive. Thus zero irreducible clusters and zero irreducible norm candidates suffice for nonexistence at m=10.

For odd q, the primitive quadratic pencils have two PGL2 orbits; over F_5 take split B=(1,25) and nonsplit B=(5,27), in little-endian base-five coefficient codes. Their orbit sizes are 15 and 10. Their stabilizers partition the 192 and 193 good cubic pencils into 28 and 22 orbits, respectively. A fractional linear variable transformation changes alpha by a bijection on elements of degree m, and gives a bijection on monic irreducible degree-m moduli; on primitive homogeneous pencils it preserves degree and rational goodness. Consequently every pair (B,C) is covered by one of the 50 representatives, and its number of successful pairs (D,f) is constant throughout that orbit. The degree-three product-map anisotropic criterion proves no rationally bad triple can yield a good specialization.

## 3. Exact computations

For each representative, enumerate all primitive degree<=5 rational fourth pencils by the exact incidence method. Test degree ten using the complete even-fibre sieve and degree eleven using the shared three-row determinant image. The full affine group search examines q^4 groups per rational fourth family; each group covers q^7 monic f. No probability threshold or sampling is used for rejection.

| Count across representatives | Split | Nonsplit | Total |
|---|---:|---:|---:|
| Cubic orbits | 28 | 22 | 50 |
| Rational fourth families | 5337 | 4434 | 9771 |
| Degree-ten oriented pair relations | 102160800 | 90666600 | 192827400 |
| Degree-ten candidate clusters | 0 | 18 | 18 |
| Irreducible clusters | 0 | 0 | 0 |
| Quadratic-subfield norm candidates | 53370 | 44340 | 97710 |
| Irreducible norm candidates | 0 | 0 | 0 |
| Degree-eleven groups | 3335625 | 2771250 | 6106875 |
| Monic modulus/fourth pairs | 260595703125 | 216503906250 | 477099609375 |
| Outside determinant image | 7041 | 6005 | 13046 |
| Irreducible positive pairs | 572 | 468 | 1040 |

Every one of the 50 cubic representatives has between 11 and 40 successful irreducible pairs. Every positive pair was checked independently by direct finite-field quotient incidence (not the determinant image table), all 1,040 PASS. Each certificate checks degree-eleven irreducibility, 36 exceptional scales, equality of the intersection of the rank-four quotient sets with the exceptional set, and disjointness of all rank-three extension lines. The table [orbit5_representatives25.txt](../sims/orbit5_representatives25.txt) gives all representatives, orbit sizes, exact census counts, and one independently checked positive for each representative. Columns are explained in the header; s/n mean split/nonsplit. The complete positive list is regenerated by the script below.

Weight by the cubic orbit size, then by the quadratic orbit size (15 or 10). The numbers of good pairs (D,f) summed over all C at a fixed representative B are 3848 and 3756. Hence 15*3848+10*3756=95280. The full weighted rational candidate count is 917520, representing 44800781250000 monic modulus/fourth pairs prior to the irreducibility filter. The exact negative degree-ten statement is for every primitive quadratic/cubic triple, not merely 50 isolated fixed triples.

Reproduction: from sims run `bash replay_quinary_orbits25.sh /tmp/a25-quinary-replay`. The script independently reconstructs the orbit representatives, exact rational lists, all degree-ten candidates, all degree-eleven positive pairs and verifies them with the generalized direct quotient checker. It asserts the summary counts and the specified positive in each row. Output includes all individual logs and all 1040 explicit certificates. The computation is finite exact C++ arithmetic, not end-to-end Lean.

## 4. General even-degree partner involution

Let K=F_(q^(2d)), alpha have degree 2d, d>=2, and P_j=span_F(1,alpha,...,alpha^j). For a two-space U put

    S(U)={lambda in K: lambda U subset P_d}.

If U has minimum primitive degree s<d, scale it to its unique primitive representative span(P,R). Then S(U)=P_(d-s). Indeed for every lambda the polynomials S,T lifting lambda P,lambda R have degree <=d, and PT-RS vanishes at alpha with degree <2d. Coprimality forces S=hP,T=hR for a polynomial h of degree <=d-s, and the converse is immediate.

If U has minimum primitive degree d, the even-fibre proof shows dim S(U)=2, and S(U) likewise has minimum primitive degree d. Otherwise scale S(U) to a primitive low-degree pencil of degree t<d. By the preceding paragraph its own partner space is a scalar copy of P_(d-t); but U subset S(S(U)) by commutativity, so U would admit a representative of degree at most d-t<d, contradiction. It follows that S(S(U))=U, since the inclusion is between two-spaces. Scaling U by c scales S(U) by c^(-1), so S induces an **involution on scalar classes of minimum primitive degree d**. In particular it fixes the scalar quadratic-subfield class. This gives a second, dual polynomial-cap description of every high-degree class, independent of enumerating all q+1 representatives.

For a primitive degree-d basis P,R of U, find polynomial S,T of degree <=d with PT-RS=f, where f is the minimal polynomial of alpha. Such a solution exists: the linear map (S,T) -> PT-RS from two copies of P_d over F[X] has kernel exactly the one-dimensional space of constant multiples of (P,R), so its image has dimension 2d+1 and equals all polynomials of degree <=2d. The partner S(U) has basis 1, S(alpha)/P(alpha), since R(alpha)S(alpha)=P(alpha)T(alpha); the ratio cannot be constant (then PT-RS would be identically zero by degree <2d). This is an explicit linear-algebra computation of the involution. If the two partner scalar classes differ, the four products of their bases are independent (a relation would have rank two and imply scalar equivalence); hence their product span is a four-space inside P_d containing copies of both classes. If the classes coincide, the product span has dimension at most three. This duality can organize future searches in even degree; it does not by itself rule out arbitrary degree-ten quadruples.

In characteristic two there is always an ordinary fixed class, explicitly: write the monic irreducible degree-2d polynomial f=R(X)^2+X P(X)^2 using the unique coefficient square roots over F_q. Then deg R=d, deg P<=d-1, P!=0 (separability), gcd(P,R)=1 (irreducibility). For U=span(P(alpha),R(alpha)), the ratio r=R(alpha)/P(alpha) satisfies r^2=alpha, so has full degree 2d and is not in the quadratic subfield for d>=2. The two products r P(alpha)=R(alpha) and r R(alpha)=alpha P(alpha) lie in P_d. Thus S(U)=span(1,r), which is scalar-equivalent to U. The high degree of U follows from primitive uniqueness against any lower-degree representative by cross multiplication. This gives a direct fixed-point construction rather than just the parity argument from the odd number (q^(2d-2)-1)/(q+1) of ordinary high-degree classes when q is even.

## 5. Next open lane

The fixed septenary triple C=(1469,1493) has exact threshold 12, by the prior full census. A structurally different split cubic C=(57,390) has 793 rational fourth families; its full degree-ten pair/fibre sieve tested 184648464 oriented relations and 16653 subfield polynomials, with zero clusters and zero irreducible subfield candidates, proving degree-ten exclusion for this alternate triple too. The first 1,100,000 of 1,903,993 ordered groups of its degree-eleven search found 1,434 image holes, all reducible: [0,400000) gives 1167, [400000,1000000) gives 267, [1000000,1100000) gives zero. Reproduce with the split fast-image executable, arguments 57 390 altgood7.txt 0 /tmp/altTab7.bin lo hi, using a fresh triple-specific table and the rational census for altgood7.txt. The remaining interval [1100000,1903993) was not searched. This is a partial search only, and the unrestricted q7 degree-eleven question remains open. The next substantial targets are the remaining degree-pattern families in q5 degrees 9 and 10 and septenary triples beyond this optimal-degree pattern. No new original count.
