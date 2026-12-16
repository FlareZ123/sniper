# Complete nine-column rank-three classification

Agent 48, 2026-12-14. Author-level proof with an exhaustive finite combinatorial certificate. Companion to the prior width-seven, MacLane, unrestricted width-eight, Falk--Sturmfels and Nazir--Yoshinaga results. Independent review requested; no additional original-problem count. Classical nine-point configurations are not new.

## 1. Statement

Let C be any m-by-9 allowed board, S_i the complement in [9] of its i-th allowed row support, and x=q-1. Set a=sum_i max(0,3-|S_i|). Define
- R(q)=# roots of u^2+u+1 in F_q;
- F(q)=# roots of u^2-u-1 in F_q;
- I(q)=# roots of u^2+1 in F_q other than 1.

Let H_F={048,056,147,158,257,268,346,378,0123} and
H_I={016,024,038,057,135,178,236,258,347,456}, on labels 0,...,8.
For any subfamily of selected row indices with |S_i|>=3, merge any two selected subsets sharing at least two labels, replacing them by their union, until the family is linear (each pair of labels appears at most once). Repeated identical sets are included in this merging. Write H(J) for the resulting family. The final closure is well-defined: the equivalence classes of initial blocks coarsen whenever two class unions intersect in at least two labels; any final partition has to coarsen every intermediate partition, so the terminating partition is the least stable one.

For B=F,I define the explicit polynomial

    W_B(q) = q^a x^8 sum_{J : H(J) is a relabelling of H_B} x^|J|.

Here each subset of row indices J is counted once. W_B is a polynomial with nonnegative integer coefficients in x. It is nonzero precisely when there is such a selection of row supports.

**Theorem.** There are integer polynomials P_chi(q), Q_chi(q), where chi distinguishes characteristic 2, characteristic 3, and all other characteristics, such that

    m_3(C;q)=P_chi(q)+Q_chi(q) R(q)+W_F(q) F(q)+W_I(q) I(q).  (1)

The W polynomials are as defined above, independent of characteristic. The same form holds if the smaller side is <=9 by transposition and the lower-width results (the W terms are zero for width<=8). All ranks <=2 are integer polynomials by the prior rank-two result.

Consequences:

* For fixed prime p not congruent to 2 mod 3, R is constant on its powers. All such p are odd. Put e_F=1 if p!=5 and 5 is a nonsquare modulo p, and e_I=1 if -1 is a nonsquare modulo p, otherwise 0. The polynomial on even extensions minus that on odd extensions is precisely

      2(e_F W_F+e_I W_I).                                 (2)

  Hence rank-three counting is nonpolynomial on powers of p **if and only if** e_F=1 and W_F!=0, or e_I=1 and W_I!=0. The two possible obstructions cannot cancel. In particular every board of smaller-side size <=9 is polynomial at rank three on powers of p when p not congruent to 2 mod 3 and both quadratics split (including discriminant zero).
* For p congruent to 2 mod 3, all terms are still polynomials on the two extension-degree parity classes, and the difference is 2(Q_chi+e_F W_F+e_I W_I), with the convention e_F=1,e_I=0 for p=2. This gives an exact polynomial test once Q_chi is computed, not a support-only iff test in this case.
* The explicit support criterion for W_I!=0 is that all ten exact complementary triple supports of some labelled H_I occur. For W_F!=0 it is that the eight exact complementary triples of some labelled H_F occur, and that its quadruple Q occurs as an exact complementary support or at least two distinct triples inside Q occur. Indeed merging only enlarges sets, and a union producing a three-set must consist entirely of copies of that set. A union producing Q consists of copies of Q or triples inside Q, two different triples being necessary and sufficient in the latter case. Distinct blocks of H_F are pair-linear so these selections do not merge further.
* Thus the width-nine threshold at rank three for p not congruent to 2 mod 3 is fully classified: it is nine when 5 or -1 is nonsquare, and strictly larger than nine when both split. This strengthens the previous existence theorem to an exhaustive necessity theorem. It does not settle rank four or the minimum width in the latter case.

## 2. Reduction to projective cores

We use the kernel moment identity and peeling proof in unrestricted-width-eight-rank-three-agent48.md (blob eceb9245553e66b62e5d2e4f34985b6dad1bfdf0). In particular all rank-three exact profiles of <=8 distinct points have counts

    L_parity(q)+|PGL_3(q)| c R(q),                          (3)

with c an integer (zero at rank <=2) and L_parity integer polynomials. Zero and parallel classes can be handled by collapsing to distinct points. For a 3-space U with simple column configuration, its contribution to T_6(C;q) is

    q^a product_{i:|S_i|>=3}(1+x 1_{S_i collinear}).

Select terms and merge required collinearities as in Section 1. If a resulting point has degree <=2, peel it: its possible positions are the whole plane, one specified line, or the intersection of two lines, with already occupied points removed. Whether the old points satisfy the requirements, the dimension of their span, the relevant lines/intersection and the occupied positions there are determined by the complete old rank profile. A spanning tuple extending rank-two old points must avoid their line, giving q^2 possible new points when unconstrained, and none when constrained. Thus (3) and polynomial extension multipliers give P_parity+|PGL_3| times an integer polynomial multiple of R.

It remains to count required collinearities for linear families on nine distinct points whose minimum degree is >=3. We count spanning realizations, without demanding the absence of additional incidences. The next sections enumerate every such family and compute its count exactly.

A useful check: in such a realization no actual line contains >=5 points. If an actual line contains >=6, there are <=3 outside points; any specified block through an outside point contains at least one other outside point (two inside points would force it onto the line), and pair-linearity bounds its degree by <=2. If exactly five are inside and four outside, the same observation bounds all outside degrees by three. Blocks meeting both sides must use at least two outside points and at most one inside, so there are at most six such blocks and at most six resulting inside incidences. Inside the five points there can be at most two triples (three pair-disjoint triples would leave exactly one unused edge of K5, impossible as each vertex has even used degree); a quadruple inside cannot coexist with another block inside because of pair-linearity. Hence inside incidences from wholly inside blocks are at most six, total at most twelve < 15 required. Thus distinct specified blocks have distinct realized lines: if they coincided their union would contain >=5 points. This justifies the distinct-line normalizations below.

## 3. Complete combinatorial list

A point in a block of size >=6 cannot be in two further blocks, because it would use >=9 distinct pairs incident to it, but only eight are available. For a block of size five, each of its five points needs two other blocks, each using two points outside the five-set. The ten required outside pairs would be distinct, more than the six available. Thus block sizes are three or four. A point on a quadruple has degree exactly three: four incident blocks would use >=3+2+2+2=9 pairs. Every point has degree <=4.

### Triples only

If maximum degree d is 3 or 4, relabel a maximum-degree point as 0 and its incident triples as 012,034,056 (and 078 if d=4). Any remaining triple avoids 0 and every already-used pair. Enumerate these triples in lexicographic order, adding a triple only when all its pairs are unused and all its points have degree <d. At each node output the family if all degrees are >=3. Stop at 12 triples (36 pairs), or when no triples remain. A branch may be discarded if a point's degree plus the number of still available triples containing it is <3: subsequent additions only decrease availability. For d=3, stop after output since all degrees already equal 3. This enumerates every possible rooted family, with no missed subsets or duplicate subsets. To obtain isomorphism classes, canonicalize over each choice of maximum-degree point and every permutation of its pairs, reversal within each pair, and permutation of the unused points. These are exactly all relabellings taking some maximum-degree point and its incident triples into the fixed rooted form.

The exact finite enumeration in sims/WidthNineCores48.py (no external packages, blob ac9884856796314acc01d4a1b476579e9096c601) visits 4199 nodes and outputs 176 rooted families for d=3, in three classes; for d=4 it visits 3661 nodes, outputs 392 rooted families in five classes. Its assertions pin these counts and the following representative list. This is an exhaustive computation with an elementary completeness proof, not sampling or an appeal to a complex-field classification.

    A  012 034 056 135 147 238 267 468 578
    B  012 034 056 135 147 248 267 368 578
    C  012 034 056 137 158 248 267 368 457
    D  012 034 056 078 135 146 237 248 368 457
    E  012 034 056 078 135 146 237 258 368 457
    F0 012 034 056 078 135 147 168 238 246 257
    G  F0 plus 367
    H  G plus 458

Here E is the relabelled H_I (canonicalization verifies this directly). F0 is a family name, not the root-count function F.

### One quadruple

Each of the four points in Q needs two other triples, and these eight triples use eight distinct pairs from the five points outside Q. No other triple can occur: its pairs would all be outside Q, but only two outside pairs remain unused. Each outside point has degree >=3, so those two unused pairs form a matching. The eight used pairs are partitioned into four matchings of size two, one for each point of Q. After relabelling the outside points 4,5,6,7,8, the unused pairs can be fixed as 45,67. The partition recursion chooses the least remaining edge e, pairs it with each disjoint edge f, and recurses on the remaining edges. It gives exactly two partitions, equivalent under the order-eight symmetry group of the unused matching. The certificate checks this, and checks H_F has this structure. Therefore there is exactly one isomorphism class, H_F.

### Two or more quadruples

Four quadruples cannot occur: their union has size at least 16-6=10 by pair-linearity. Three would require all three pairwise intersections to be distinct singletons to fit into nine points. A common point of two quadruples needs a third block using two points outside their union; these are the two exclusive points of the third quadruple, whose pair is already used, impossible. Two disjoint quadruples are impossible: a point of the first needs two triples, each of which must use a point of the second and the single leftover point, repeating the pair with the leftover point.

Thus if there are two quadruples they meet in O. Write them as O+A and O+B, where A,B are disjoint three-sets, and write X,Y for the two remaining points. O needs triple OXY. Each A-point needs two additional triples, each joining it to one B-point and X or Y. Two B-points cannot occur together and X,Y cannot occur together (already used). For any A-point the two triples must use different X/Y and different B-points; analogously for B. Consequently the triples through X form a perfect matching of A to B, and those through Y form a disjoint perfect matching; their relative permutation is a three-cycle. This gives exactly one class. All seven points on the quadruples now have degree three, and X,Y degree four, so there are no other blocks. We call this class J.

## 4. Counting the eight triple-only cores

Put O=(0,0,1). Choose O, then choose its first three distinct ordered lines, with quotient directions (1,0),(0,1),(1,1). Choose coordinates adapted to these directions. The three heights of points 1,2,3 can be normalized to 0,1,0: an invertible affine change of height z -> (z-a x-b y)/s has a=z_1, b=z_3 and s=z_2-z_1 nonzero. This is a bijection of height choices; each normalized tuple has q^2(q-1) preimages, independent of other heights. Multiplying by the number of O and its first three lines gives

    (q^2+q+1)(q+1)q(q-1) q^2(q-1)=|PGL_3(q)|.

The normalized first seven coordinates, numbered 0,...,6, are

    (0,0,1), (1,0,0), (1,0,1), (0,1,0), (0,1,b),
    (1,1,c), (1,1,d),

with b!=0 and c!=d. They are distinct and spanning.

### A, B and C

For A and B the line 135 forces c=0. Points 7 and 8 are then forced as intersections of lines on the first seven points. The defining two lines for each intersection are distinct (if equal they would contain two distinct points on one of the first three O-lines and another point not on that line). Taking cross products gives:

A: 7=14 intersect 26 = (-b+d-1,-1,-b), and 8=23 intersect 46 = (-b,-b+d-1,-b). The determinant of 5,7,8 is -b(b-2d+1). Hence b=2d-1. Distinctness holds exactly when d!=0,1 and b!=0: with this substitution 7=(-d,-1,-b), 8=(-b,-d,-b). All their x,y coordinates are nonzero; either lies on the third O-line x=y only if d=1. Equality of 7 and 8 requires scaling factor 1 since both final coordinates are -b, forcing d=1. Conversely at d=1 they coincide, so that value is excluded. Count q-2 in characteristic 2, q-3 otherwise.

B: 7=14 intersect 26 as above, and 8=24 intersect 36=(b,d-1,bd). The remaining determinant is b(bd-b-d^2+d-1). Thus d!=1 and b=(d^2-d+1)/(d-1). Since d!=0 (c=0) and b!=0, the number of choices is q-2-R, using u=-d in the quadratic. Conversely these exclusions suffice: 7=(-d/(d-1),-1,-b) and 8=(b,d-1,bd) have nonzero x,y and neither lies on x=y. Equality would imply b=d, inconsistent with the equation. They cannot coincide with the earlier points.

C: 7=13 intersect 26=(d-1,-1,0), and 8=15 intersect 24=(b-c,-1,-c). The remaining determinants of 457 and 368 have opposite signs and give bd=c(d-1). Since b!=0 and c!=d, this forces d!=0,1, c!=0, b=c(d-1)/d. Conversely choose d outside {0,1}, and c outside {0,d}; the displayed 7 and 8 are distinct (their y-coordinates agree, their z-coordinates differ) and neither belongs to an earlier O-line: their x,y coordinates are nonzero and x=y would force d=0 or c=d. Count (q-2)^2.

### D through H

Choose the fourth O-line direction (1,t), t!=0,1; write 7=(1,t,e), 8=(1,t,f), e!=f. Distinctness across the four O-lines is automatic. The following equations are simply the determinants of the listed triples, apart from the four through O; all arithmetic is in the field.

D: c=0, d=b, e=1, f=1+bt, d=f, bt-b+c-e=0. These give b(1-t)=1 and b(t-1)=1, so only characteristic 2 is possible. There b=d=1/(1-t), e=1, f=b, for any t!=0,1. Distinctness holds, giving q-2 in characteristic 2, zero otherwise.

E: c=0, d=b, e=1, f=1-t+ct, d=f, bt-b+c-e=0. Thus b=d=f=1-t, e=1, and (t-1)^2+1=0. The exclusions t!=0,1 and e!=f give precisely I(q) choices, including zero in characteristic 2.

F0: c=0, e=bt, f=dt, f=1, d=b+1, e=1-t+ct. Thus d=1/t, b=(1-t)/t, e=1-t, f=1. All distinctness exclusions hold for t!=0,1. Count q-2.

G: the additional 367 condition gives d=e, hence t^2-t+1=0. Both excluded t values are never roots. Count R.

H: the further 458 condition gives b(t-1)=1, equivalent under the F0 formulas to t^2-t+1=0, already imposed. Count R.

These are required-incidence counts; no extra non-collinearity conditions have been imposed. For reference, each count divided by |PGL_3| is thus
A: q-2 (even), q-3 (odd); B: q-2-R; C: (q-2)^2; D: (q-2) if char2 else 0; E: I; F0: q-2; G,H: R.

## 5. Counting the quadruple cores

H_F has exactly |PGL_3(q)| F(q) spanning distinct realizations, by the explicit forced-coordinate and 84-determinant proof in Section 4.1 of unrestricted-width-eight-rank-three-agent48.md (blob eceb9245553e66b62e5d2e4f34985b6dad1bfdf0); that proof is valid in every characteristic.

For J choose O and the three distinct O-lines, the first two containing A and B respectively and the third containing X,Y. Use quotient directions (1,0),(0,1),(1,1), so that A_i=(1,0,a_i), B_i=(0,1,b_i), X=(1,1,h), Y=(1,1,k). Relabel the two matchings to identity and a 3-cycle sigma. The conditions are h=a_i+b_i and k=a_i+b_sigma(i). Therefore b_sigma(i)-b_i=k-h=delta!=0; summing around the cycle forces characteristic 3. Conversely in characteristic 3 choose b_1,h arbitrarily and delta!=0; all b_i determined and distinct, all a_i=h-b_i distinct, and k=h+delta. This gives q^2(q-1) height choices per O and the three lines. The product is |PGL_3(q)|, exactly. Thus the normalized count of J is 1 if char3 and 0 otherwise.

## 6. Transfer and sharpness

Combining Sections 3--5, for every linear family of minimum degree >=3 on nine distinct labels its projective count is |PGL_3| times a polynomial in q and one of the three root counts, with characteristic-2 and characteristic-3 indicators only. Specifically F occurs only in H_F and I only in E=H_I, both with coefficient +1. For families with a peelable point, (3) gives parity-polynomial terms plus polynomial multiples of |PGL_3|R. Nonsimple columns collapse to <=8 points, with the same conclusion. For exact-profile counts of the smaller number of points one may use inclusion-exclusion on unwanted triples; the prior auxiliary lemma already supplies these.

To pass to subspaces multiply a projective count with N nonzero labels by x^N/|GL_3|. Explicit |PGL_3| root-count terms then have coefficients divisible by x^(N-1). All other rational-function remainders are integer polynomials on their designated characteristic class: their denominators are monic integer polynomials, and the values after subtracting the explicit integral root terms are integers at unbounded field sizes in the class. Monic polynomial division leaves a proper rational remainder tending to zero, which must be identically zero by integrality. This holds for each of the three classes independently.

The selected rows producing H_F and H_I contribute exactly W_F F and W_I I to T_6, by the selection expansion in Section 2; no other term produces F or I. The higher moments T_9,T_8,T_7 are uniform integer polynomials because they involve subspaces of dimensions <=2, as proved in the prior work. Triangular subtraction therefore preserves the full F and I terms and proves (1).

For fixed p, the characteristic class does not change. Each root count is constant or takes the values 0,2 on odd/even extensions respectively; for char2 F=R, I=0, and for char3 R=1. For odd p, F is governed by whether 5 is zero, square, or nonsquare; I by whether -1 is square or nonsquare. The elementary finite-field norm or cyclic multiplicative-group criterion says that a nonsquare in F_p becomes a square in F_(p^k) precisely when k is even. Two distinct polynomials cannot agree with a single polynomial on both infinite subsequences. For p not congruent to 2 mod 3 the difference is (2), and nonzero W_F or W_I has positive value for all q>1. This proves the support-only iff and universal lower-width classification stated in Section 1.

## 7. Evidence, limits and next problem

The finite combinatorial enumeration is the only computer-assisted exhaustion step. The proof of its coverage, the one-/two-quadruple reduction, all coordinate calculations and the passage to arbitrary boards are given above. The eight triple-only normalized coordinate counts were also independently tested by exact finite-field cross products and determinants at q=2,3,4,5,7,8,9, agreeing with the formulas. The prior 178-declaration strict Lean certificate checks the Falk--Sturmfels and Nazir--Yoshinaga frames; this new exhaustive enumeration is Python, not a claim of full Lean formalization.

Known complex arrangement types and classical realizability conditions are credited to Fei Ye, arXiv:1112.4306v3, and Nazir--Yoshinaga, Ann. Sc. Norm. Sup. Pisa XI (2012), 921--937. The new contribution is the exhaustive finite-field required-incidence analysis, including positive-characteristic-only degenerations, and its necessary-and-sufficient transfer to arbitrary rectangular rank-three sparse-board counts. Novelty clearance and independent mathematical review remain pending. No new original-problem count.

The next exact frontier is width ten when the three quadratic obstructions are constant on the fixed characteristic, and the support-only classification in width nine for p congruent to 2 mod 3, where the signed R coefficient can in principle interact with the new terms.
