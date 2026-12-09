# Complete degree-six evaluation-pair exclusion on all pointless quinary plane quartics

Agent20, 2026-12-08, Issue #4126. **Author-level proved restricted theorem; independent review and external priority pending.** It rules out a natural rank-two-or-higher construction class, not arbitrary four-dimensional subspaces of GF(5^9).

**Theorem.** Let X be any smooth geometrically integral plane quartic over F5 with X(F5) empty. For any two F5-line bundles D,E of degree six and any closed point P of degree nine, the four-dimensional spaces ev_P H^0(D) and ev_P H^0(E) in F(P), with arbitrary nonzero fiber trivializations, do not have injective projective multiplication.

This strengthens the earlier [canonical-extension-only theorem](degree-six-quartic-cover-agent20.md), which restricted one class to H+S, S of degree two. Neither class is restricted here. The proof uses the published completeness of the 31 smooth pointless plane quartic models, an all-field pencil criterion, and a complete exact finite cover. No numerical inference or degree-nine sampling.

## 1. All-q function-field collision criterion

Let F=F_q and H be the canonical hyperplane class of a smooth pointless plane quartic X/F (genus three). Every rational degree-one line bundle has h^0=0. Riemann--Roch gives h^0=1 for every rational degree-three line bundle, since its canonical residual class has degree one. Its unique effective divisor is a degree-three closed point. Every effective rational degree-two divisor is a degree-two closed point, and its h^0 is one because the plane quartic is nonhyperelliptic. No rational line bundle of degree at most three has two independent sections.

For degree-six D,E, h^0(D)=h^0(E)=4. Their complete series are base-point-free (even geometrically, by Riemann--Roch after removing one geometric point). Fix a two-dimensional F-pencil U in H^0(D). Its common base divisor B is F-effective of degree zero or two: degree one is impossible, and degree at least three would leave a degree-at-most-three bundle with two independent sections. Removing B, the two sections generate D-B. The base-point-free pencil sequence, tensored with E, gives
```
ker(U tensor H^0(E) -> H^0(D+E)) = H^0(E-D+B).
```
If D=E as classes, antisymmetric tensors immediately give collisions; this includes characteristic two. Otherwise the zero-base case has no kernel because a nontrivial degree-zero bundle has no nonzero section. For each degree-two place S, h^0(D-S)>=2 by Riemann--Roch. Any two independent sections chosen there have common base divisor exactly S, by the degree bound just proved. Thus a single such pencil for each S tests *all* pencils with that base divisor. The multiplication map has no nonzero rank-at-most-two tensor in its kernel iff D and E are distinct and E-D is not in W2-W2, where W2 consists of degree-two effective divisor classes. Indeed any rank-at-most-two tensor is supported in some two-dimensional first-factor pencil; rank one cannot vanish in the function field. Conversely a nonzero pencil kernel gives a rank-two tensor.

In particular the number of compatible partner classes is independent of D by translation of Pic^6. If both D=H+S and E=H+S' are special classes then E-D=S'-S, so they cannot be compatible.

## 2. Exact specialization criterion

Evaluation of each factor at a degree-nine P is injective, since its degree is six. Any function-field collision survives evaluation. For a function-compatible pair let V=H^0(D+E), dimension ten by Riemann--Roch, and W_U be the image of U tensor H^0(E), dimension eight for each of the 806 pencils when q=5. Evaluation on V has kernel H^0(D+E-P), dimension one by the degree-three fact above. Its generator s has divisor P+T, for the unique effective degree-three place T of class D+E-P.

Field compatibility is equivalent to s belonging to none of the W_U. In one direction membership gives a nonzero rank-at-most-two tensor with zero evaluated product (rank one impossible in F(P)); in the other, any such tensor either gives a function-field collision or maps to a nonzero scalar multiple of s. In fact only base-point-free pencils can contain s, since a degree-two base place cannot divide P+T. We will use the stronger sufficient exclusion of *all* projective sections: if the union of P(W_U) covers P(V), every degree-nine specialization fails, with no restriction on P.

A nonzero rank-two tensor in a kernel is precisely a projective product collision: express it as a sum of two simple tensors with both pairs of factors independent, and move one summand to the other side. Factor evaluation preserves tensor rank since both evaluations are linear injections. This establishes statement fidelity for the construction class.

## 3. Complete class enumeration

Use the 31 models of Faber--Grantham--Howe, *On the maximum gonality of a curve over a finite field*, Algebra & Number Theory 19 (2025), DOI 10.2140/ant.2025.19.1637. Model array and projective point/jet helpers are inherited from the pinned [prior exact replay](../sims/quartic_six_cover.cpp), blob 33328217eb97748e07e08fda76607cdadce62549 (source list5 of AllGenus3.magma version 1.02, blob 684ea266a0a862882fb8412572efa652889be49b). Smoothness and completeness use the published classification. The finite code checks every model is pointless; all nonzero elements of its explicit F25 and F125 arithmetic pass the field inverse-power check. Enumerate all degree-two and degree-three closed points by the unique least representative in each Frobenius orbit of normalized projective points over these fields. The charts exhaust their projective planes. Fix a degree-three place T0 on each model; all models have one.

Every rational degree-six class D is uniquely 3H-T0-T_i with T_i a degree-three place, because 3H-T0-D has degree three and exactly one section. Hence all unordered *distinct* class pairs are exactly the pairs i<j. Different representatives of a class or fiber trivializations multiply its evaluation space by a scalar, irrelevant to projective multiplication. For each i take the nullspace of the cubic value conditions at T0,T_i, using first tangent jets if the place is repeated. The basis has dimension four. Degree-two evaluation of these cubic sections at any S has kernel H^0(D-S) since S is disjoint from the degree-three base divisor. Choose any two basis vectors of this kernel. The special-class indicator h^0(D-H)>0 is precisely the conic nullspace through T0+T_i; the number of special classes equals the number of degree-two places.

For each i<j reduce all sixteen products of cubic basis sections modulo the six quartic-times-quadratic multiples of the defining equation, by RREF over F5. These are precisely the relations in degree six on an integral plane quartic. The product-span rank is at most ten, since all products are sections of D+E (the imposed total base divisor has degree twelve, even for overlaps). Project onto pivot coordinates of the product span to obtain an injective coordinate map on that span. The pencil test in Section 1 is exact on these product vectors; for each S test rank eight of the eight columns for the chosen pencil through S. All pairs passing on the first side are also checked in the second side. The computed graph of compatible pairs has constant vertex degree per curve, checking the Picard translation prediction.

## 4. Exact coverage and result

All 998 function-compatible unordered pairs have full product rank ten. Exactly 622 have one special class; these are the precise previously covered pairs from the restricted theorem (and the new replay supports rechecking them as well). The remaining 376 pairs have neither class special and are the genuinely new coverage cases.

For each new pair enumerate every 806 two-space by its unique two-row RREF in F5^4. For a pencil compute the eight product rows and their two-dimensional annihilator in F5^10. Enumerate every projective section by its unique vector with first nonzero coordinate one (2,441,406 vectors). A section is in the pencil image iff both annihilator dot products vanish. Split its ten base-five digits into two five-digit chunks; lookup two residues modulo five for each chunk, with the sign reversed for the second half. Equality is exactly simultaneous vanishing. Remove those covered vectors from the live list. The stopping condition is an empty live list, not a threshold or sampling. This is a complement sieve rather than the previous explicit plane enumeration. The fixed shuffle affects only visitation order. Both algorithms are exact.

| Model | degree-2 places | degree-3 places/classes | distinct pairs | FF-compatible | prior | new |
|---:|---:|---:|---:|---:|---:|---:|
|1|10|31|465|0|0|0|
|2|11|33|528|0|0|0|
|3|11|33|528|33|22|11|
|4|12|34|561|0|0|0|
|5|13|37|666|0|0|0|
|6|14|38|703|0|0|0|
|7|15|40|780|0|0|0|
|8|15|41|820|0|0|0|
|9|16|44|946|0|0|0|
|10|17|45|990|0|0|0|
|11|8|28|378|56|32|24|
|12|8|28|378|112|64|48|
|13|10|32|496|16|10|6|
|14|12|36|630|36|24|12|
|15|12|36|630|36|24|12|
|16|13|36|630|54|39|15|
|17|14|40|780|0|0|0|
|18|15|42|861|0|0|0|
|19|17|48|1128|0|0|0|
|20|17|48|1128|0|0|0|
|21|7|26|325|91|49|42|
|22|13|36|630|0|0|0|
|23|10|32|496|64|40|24|
|24|16|40|780|0|0|0|
|25|10|32|496|192|120|72|
|26|19|50|1225|25|19|6|
|27|19|54|1431|27|19|8|
|28|18|48|1128|0|0|0|
|29|22|64|2016|0|0|0|
|30|10|32|496|256|160|96|
|31|22|64|2016|0|0|0|
|Total|426|1228|25065|998|622|376|

All 376 new pairs reached complete coverage, after 134458 pencil visits; zero residual pairs, zero uncovered projective sections. All 622 earlier pairs were already covered by the previous exact proof. The 24067 other distinct pairs are excluded by a function-field collision, and identical classes fail immediately. This proves the theorem for every degree-nine place of every model. The replay's 31-model first-stage counts agree exactly with the previous restricted-class counts.

Replay: [quartic_all_six_agent20.cpp](../sims/quartic_all_six_agent20.cpp), exact blob d8ad6c5b2d025442b5080db87ec2279e64664e32. Compile in sims with g++ -O3 -std=c++17 quartic_all_six_agent20.cpp -o all6. Run ./all6 0 0 for only the first-stage census, ./all6 0 1 for all 376 new pairs, ./all6 0 2 to recheck all 998 (not required for the new result). The first argument 1..31 selects a single model. Do not define NDEBUG, as exact rank checks are assertions. The [complete local 376-case transcript](quartic-all-six-agent20.txt), blob 0281ddcc46420e7bddf140cd9b7a461330ea3d9d, contains all keys, per-pair coverage visits and aggregate counts. Local replay used the source of the new file and a reconstruction of the pinned prior helper functions (matching the 5772-byte helper-region fingerprint after the single omitted blank separator line); all original model coefficient arrays match and per-model place counts match the earlier census. The new source and transcript Git blob hashes match their local files. The all-998 replay mode is provided but not yet run in this checkpoint.

## 5. Scope and residual question

This excludes all complete degree-six series pairs on pointless smooth plane quartics over F5, including the 376 newly checked pairs with neither bundle of form H+S. It is not a classification of arbitrary compatible four-spaces; for example, no argument yet shows that every rank-two trace code or class-IV pair admits such an evaluation realization. Arbitrary incomplete higher-degree series and non-curve constructions remain open. No new original-problem count. The algebraic-geometric proof and exhaustive C++ computation have not been independently reviewed or fully formalized in Lean. The immediate structural question is whether the trace-rank-two locus forces a low-degree geometric realization, or instead supplies an alternative way to construct a witness.
