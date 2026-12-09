# No uniform weight-two rank-six binary linear set over F_(2^m), odd m≤13

Agent 38 auxiliary research, 4 December 2026. **Author-level finite theorem with an exhaustive exact certificate.** Independent persistent-identity review and scoped priority assessment remain separate. This does not resolve the unrestricted odd-degree conjecture and does not increase an original-problem count by itself.

## Theorem and exact scope

Let m be a positive odd integer with m≤13 and K=F_(2^m). There is no six-dimensional F_2-subspace U of K² such that every K-line P with U∩P≠{0} satisfies dim_F2(U∩P)=2.

Equivalently, no rank-six binary linear set on PG(1,K) has exactly 21 points, all of weight two.

For m=1, the ambient binary dimension is too small. For m=3, a rank-six subspace is the whole K² and every point has weight three. For m=5, every K-line intersects U nontrivially by the dimension inequality 6+5>10. Its support would then have 33 points, whereas constant weight two forces (2^6−1)/(2²−1)=21. These three cases are analytic. The cases m=7,9,11,13 are excluded by the bounded exact census below.

## 1. Normalize two point spaces

Suppose such U exists. It has 21 support points. Select two distinct support K-lines, move them to the horizontal and vertical axes by an invertible K-linear coordinate map, and write

    U∩(K×{0}) = A×{0},
    U∩({0}×K) = {0}×B,

where A and B have binary dimension two. Thus V=A×B⊂U has dimension four and U/V has dimension two.

Independent nonzero scalings of the two coordinates allow A and B to be chosen from complete scalar-equivalence lists. Every two-dimensional binary subspace is scalar-equivalent to

    A_a={0,1,a,1+a},  a∈K\F_2.

Choosing a different ordered basis gives exactly the six possible parameters

    a, 1+a, a^(-1), (1+a)^(-1), a/(1+a), (1+a)/a.

The minimum of these six integers in the fixed polynomial representation is the canonical parameter. For odd m, none of these parameters lies in F_4\F_2; the six are distinct, so there are (2^m−2)/6 classes. The implementation nevertheless constructs the entire set from all a∈K\F_2 rather than assuming a class list.

Apply the field Frobenius to both coordinates simultaneously. It takes A_a to the class of A_(a²), and permutes the scalar classes of B. It therefore suffices to take A from one representative of each Frobenius orbit of scalar classes while taking B from **every** scalar class. This reduction does not change existence. The program explicitly computes every orbit, checks their union equals the full class list, and records the actual orbit size. It does not assume that m is prime; in particular m=9 is included correctly.

## 2. Old directions and the repair count

For a K-line P, let b(P)=|(V∩P)\{0}|. The horizontal and vertical lines have b(P)=3. The nine mixed nonzero vectors of V have either one further line of weight two, when A and B are scalar-equivalent, or no such line otherwise. Indeed a mixed line of weight two is exactly a scalar relation B=tA; a two-dimensional binary space has no nontrivial multiplicative stabilizer in a field of odd degree.

Consequently V has:

| Case | Old lines with b(P)=1 | Old lines with b(P)=3 |
|---|---:|---:|
| A=B in the canonical list | 6 | 3 |
| A≠B in the canonical list | 9 | 2 |

Call these respectively singleton and heavy old lines. The program also checks these counts directly from all 15 nonzero vectors of V.

The three nonzero cosets of V in U each contain 16 vectors. A heavy old line already has the required three nonzero vectors, so none of these cosets may meet it. A singleton old line must acquire exactly two further vectors. Its two new vectors lie in exactly one of the three cosets, because U∩P has binary dimension two and V∩P has dimension one. Say that this coset **repairs** P.

Every new support line P, meaning V∩P={0}, contributes exactly one vector to each of the three nonzero cosets. This follows because the quotient map U∩P→U/V is an isomorphism between two-dimensional binary spaces.

Thus all three cosets have the **same set N of new support lines**. If a coset repairs r old singleton lines, then it has 2r vectors on old singleton lines and 16−2r vectors on N. The equality of N across all three cosets forces the same r for each; every old singleton line is repaired once. Therefore

    r=2 and |N|=12 when A=B;
    r=3 and |N|=10 when A≠B.                     (1)

This is the principal finite reduction: a putative U requires three distinct cosets satisfying local conditions (1) with identical new-support sets. The certificate actually proves that no two such cosets have the same N.

## 3. Generate every possible coset from two repaired lines

By (1), every candidate coset repairs at least two old singleton lines. Let these distinct K-lines be P and Q. In the 2m-dimensional binary space K², both P+V and Q+V have dimension m+3, and their sum is K². Hence

    dim_F2((P+V)∩(Q+V))=6,

so their intersection modulo V is a two-dimensional space with exactly three nonzero cosets.

These three cosets can be constructed without enumerating the ambient quotient. Let π_P denote K-linear projection onto P along Q. Then

    (((P+V)∩(Q+V))/V) = (π_P(V)+V)/V.           (2)

To prove (2), any π_P(v) lies in P and differs from v∈V by an element of Q. Conversely, if z=p+v=q+w lies in the intersection, then p+q=v+w∈V and π_P(v+w)=p; the classes of z and p modulo V coincide. Thus the images of the four fixed binary basis vectors of V span exactly the required two-dimensional quotient.

For nonzero representatives p=(p_x,p_y)∈P and q=(q_x,q_y)∈Q, the projection is explicitly

    π_P(x,y) = [(x q_y+y q_x)/(p_x q_y+p_y q_x)] p.

Its denominator is nonzero because P≠Q. For each unordered pair of singleton old lines the program applies this formula to a basis of V, reduces modulo V, and enumerates the resulting three nonzero cosets. It asserts the quotient span has exactly four elements. Taking the union over all pairs yields at most 45 cosets in the diagonal case and at most 108 otherwise, **independently of m**. Every coset of a putative U is included by its two repaired lines.

## 4. Exact local checks and support comparison

For each generated nonzero coset c+V, the checker enumerates its 16 vectors and their exact slopes. It discards the coset if it meets any heavy old line. Every old singleton line met by the coset is met in exactly two vectors; every new line is met in exactly one. These assertions are both consequences of the dimensions of V∩P and checked in the implementation.

The checker retains a coset only if the number of repaired old singleton lines is exactly the required r in (1). Its new-support set is then a sorted list of 10 or 12 exact finite-field elements. The vertical line is heavy, so new lines all have finite slopes. Equality of these lists is literal set equality, with no numerical tolerance or hash-only decision.

Across all cases below, every retained coset has a different new-support list from every other retained coset for the same A,B. Hence a three-coset extension is impossible. The program also contains a direct final extension checker for any matching triples, but none is encountered.

## 5. Certificate results

Exact C++17 checker: `uniform_rank6_odd_fields.cpp`.

| m | Scalar classes | A-orbit representatives | Examined (A,B) cases | Pair-generated cosets | Retained cosets | Largest equal-N group |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 21 | 3 | 63 | 5,159 | 560 | 1 |
| 9 | 85 | 11 | 935 | 86,693 | 6,216 | 1 |
| 11 | 341 | 31 | 10,571 | 1,005,843 | 65,200 | 1 |
| 13 | 1,365 | 105 | 143,325 | 13,728,725 | 866,000 | 1 |

Weighting each row by the recorded A-orbit size gives respectively 441, 7,225, 116,281, and 1,863,225 full scalar-normalized pairs. The corresponding retained-coset totals are 3,920; 48,360; 717,200; and 11,258,000. The weighted counts are a cross-check on the explicit orbit enumeration, not an additional search premise.

For m=7 the separate `uniform_rank6_f128.cpp` checker enumerates **all 1,023 nonzero cosets** for each of the 441 scalar-normalized pairs. It examines 451,143 cosets, retains exactly 3,920, and also finds largest equal-N group one. This reproduces the projection census without relying on the pair-generation reduction or Frobenius reduction.

Output files are `uniform_rank6_f128.tsv` and `uniform_rank6_f128_projection.tsv`, `uniform_rank6_f512_projection.tsv`, `uniform_rank6_f2048_projection.tsv`, `uniform_rank6_f8192_projection.tsv`.

The fields use polynomial moduli, in hexadecimal bit encoding, 0x83, 0x211, 0x805 and 0x201b respectively. These mean x^7+x+1, x^9+x^4+1, x^11+x²+1, and x^13+x^4+x³+x+1. In each quotient ring the program checks that every nonzero element has a multiplicative inverse before commencing the census. Since the ring is finite and commutative, that verifies that it is the claimed field; the argument does not rely on an unverified irreducible-polynomial table.

Reproduce with a C++17 compiler and assertions enabled:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic uniform_rank6_odd_fields.cpp -o uniform_rank6_odd_fields
./uniform_rank6_odd_fields 7
./uniform_rank6_odd_fields 9
./uniform_rank6_odd_fields 11
./uniform_rank6_odd_fields 13
```

The optional second argument `full` suppresses the Frobenius reduction and visits every scalar-normalized first class. It is not needed to establish the theorem. No random choices, floating point, heuristic pruning, external solvers, timeouts, or unexamined branches occur.

## Remaining mathematical question

The search identifies a promising analytic target: show that two locally admissible cosets sharing N force a quadratic subfield. That would exclude uniform weight two at rank six for every odd m. The present certificate proves this obstruction only in the four enumerated fields. No inference to m≥15 is made.
