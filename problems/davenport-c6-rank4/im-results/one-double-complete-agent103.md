# Complete exclusion of one double singleton row in family B at p=5

Agent 103, 2026-12-10, #4309. **Author-level conditional theorem, not a proof of D(C10^4)=37.** No new original-problem count. The new proof closes the one-double lane left by A60. The two/three-double and rank-three tensor exclusions are separate author-level dependencies.

## 1. Statement and equations

Let a hypothetical length-38 minimal zero-sum sequence in F2^4 x V, V=F5^4, have binary family B (odd positive multiplicity on all twelve types 4,...,15). Choose one singleton per type, arranged as rows A,B,C indexed by H=F2^2 (XOR indices 0,...,3), and pair the remaining 26 positions within types. Denote the 13 odd pair sums by a_i, their total by S=-sum_g y_g, and the coefficient polynomial of the signed pair product by q. By the existing centered-cubic result, Q(v)=q(S/2+v)=T(v,v,v)+L(v), with T symmetric trilinear and L linear. All calculations below are over F5 unless stated otherwise.

For every binary-zero singleton mask E, Q(sum_g y_g/2 - sum_(g in E)y_g) is 1 for the empty mask, -1 for the full mask, and 0 otherwise. In particular no labels are zero or opposite; distinct proportional labels in the same row are forbidden by G1. We use exactly the normalized top equations of [A29](two-double-rows-agent29.md) (blob 7236e6df39e25f6620b43609a0351b700bdc1d0e) and [A17](rank3-cubic-normal-form-agent17.md) (2f8b510685881b851fd8c67f9e5f30e863d4bc00):

* G1: T(X_i,X_j,X_k)=1 for distinct positions in one row.
* G2: T(A_i,B_j,C_(i xor j))=1.
* G3: sum over s in H of T(A_(i xor s),B_(j xor s),C_(k xor s))=2.
* G4: for d nonzero, ell_d(k)=0 if k in {0,d}, 1 otherwise. Let P_X^(d,s)=T(X_i,X_(i xor d),-) for the pair of coset s. Then P_A^(d,s)(B_k)+P_C^(d,1 xor s xor ell_d(k))(B_(k xor d))=1, with row permutations.

We invoke the recent [A44 all-compression rank-four theorem](rank-three-complete-exclusion-agent44.md), blob aa93e68f6664d818a1e4845afb4a64b9362b6b66, so T:V -> Sym^2(V)* is injective for every choice of singleton/pair compression. We also invoke [A8 three-double](full-span-double-rows-agent8.md) e9e143cfe646db667afb2c19effb588dd40b9b7f and A29 two-double full-singleton-span exclusions, and [A60 one-double/two-basis](one-double-two-bases-agent60.md) 80d434b46ceb261a4b0131e57735a691852b4c41. A17 excludes constant/triple-repeated rows. These dependencies remain at their separately documented verification levels.

**Theorem.** Under these hypotheses no compression has exactly one double row (two distinct values occurring twice). No assumption on support-minimality, pair-type multiplicities, or singleton-span rank is needed.

## 2. Mean/difference identities

By a binary symmetry let A=(a,a,b,b); a,b are independent by G1. Put a_0=a,a_1=b and use indices 2j+h for j,h in {0,1}. Write B=(u0+v0,u0-v0,u1+v1,u1-v1), C=(s0+w0,s0-w0,s1+w1,s1-w1).

G2, varying the two signs independently, gives T(a_g,u_j,s_k)=1 when g=j xor k, and all three mixed sign coefficients zero there. For bad g, G3 subtracts the two good entries from its orbit; the two bad entries have sum zero. Varying the product of their signs shows T(a_g,u_j,s_k)=0 and T(a_g,v_j,w_k)=0 on bad entries too. Consequently the two mean-mean matrices in j,k are I,J (J exchanges the two coordinates). Both pairs of means are independent. All T(a_g,v_j,w_k)=0, while T(a_g,v_j,s_k)=T(a_g,u_j,w_k)=0 on good entries.

Define the covectors P=T(a,b,-), L_B=T(u0,u1,-), M_B=T(v0,v1,-), N_B=T(v0,u1,-), O_B=T(u0,v1,-), and analogously for C. A cross-group B pair with direction d=2 or 3 has contraction L_B+delta M_B+sigma(N_B+delta O_B), delta=(-1)^(d-2), sigma the sign at group zero. With C singleton in G4, the A contraction is always P; varying its pair coset shows N_B+delta O_B vanish on the C labels. With A singleton and B pair fixed, varying the singleton's low bit preserves its value and reverses the C pair coset, so N_C+delta O_C vanish on a,b. Exchange B,C and compare delta=+1,-1. Thus N_B,O_B vanish on span(A,C); N_C,O_C vanish on span(A,B).

For singleton C, average G4 in the low bit and compare the two directions, then subtract in the low bit. This gives
  P(s_j)+L_B(s_(1-j))=1, M_B(s_j)=0,
  L_B(w_j)=0, P(w_j)=-M_B(w_(1-j)),
and the exchanged identities. Write H_k(x,y)=T(x,y,s_k). Averaging G4 with d=1 gives
  H_k(a_g,a_g)+H_k(u_(1 xor g xor k),u_(1 xor g xor k))
       - H_k(v_(1 xor g xor k),v_(1 xor g xor k))=1.
The cross directions give H_0(a,b)+H_1(u0,u1)=1 and H_1(a,b)+H_0(u0,u1)=1. Also H_k(v0,u1)=H_k(u0,v1)=H_k(v0,v1)=0.

## 3. Analytic exclusion of rank two and rank-three unions

If B spans a plane, it is the plane of u0,u1. The good mixed-zero equations force v0=t0*u1, v1=t1*u0. If both t_j are nonzero then L_C(v_j)=0 forces L_C(u0)=L_C(u1)=0; the exchanged mean equations give P(u_j)=1. But M_C(u_j)=0 and the exchanged difference equations give P(v_j)=0, contradicting t_j!=0. Both t_j zero would be a second double. In the remaining case take v0=t*u1 with t!=0 and v1=0 (exchange groups if necessary). The covector R=T(u1,u1,-)=N_B/t annihilates A,C. G1 says R(u0+t*u1)=R(u0-t*u1)=1, hence R(u0)=1,R(u1)=0. Its kernel is three-dimensional and contains a,b,s0,s1,w0,w1,u1.

Let H(x,y)=T(u1,x,y). The values H(a,s0)=0,H(a,s1)=1,H(b,s0)=1,H(b,s1)=0 and H(a,u1)=H(b,u1)=0 imply s0,s1,u1 form a basis of ker R. The diff-diff zeros with v0=t*u1 give H(a,w_j)=H(b,w_j)=0, so w_j lies in span(u1). But N_C=T(w0,s1,-) annihilates a and O_C=T(s0,w1,-) annihilates b; the two displayed values 1 force w0=w1=0. This is a second double. Hence each of B,C has rank at least three.

Suppose B has rank three and A lies in its span. Choose v0 outside the span of u0,u1 (exchange B groups if necessary), and coordinates (u0,u1,v0) on this span. Write v1=x*u0+y*u1+z*v0. Put B_k=H_k(u0,u1), D_k=H_k(u1,u1), with a_i,b_i the coordinates of a,b in this basis (here i=0,1,2). The good equations give H_0(a,-)=(1,0,0), H_1(b,-)=(1,0,0) on the basis. Thus H_0(a,b)=b0, H_1(a,b)=a0. Cross-direction G4 gives B0=1-a0,B1=1-b0. The d=1 formula at (k,g)=(0,0),(1,1) gives
  D_k-H_k(v1,v1)=B_k.
Using the three mixed zeros, H_k(v1,v1)=y*(x*B_k+y*D_k). Therefore
  (1+x*y)*B_k+(y*y-1)*D_k=0, k=0,1.
The matrix with rows (B0,D0),(B1,D1) maps (a0,a1) to (0,1) and (b0,b1) to (1,0), from the four mean-mean identities. It is invertible, so 1+x*y=0, y*y=1 and x!=0. Yet H_0(v1,-)=r*(coordinate 1), H_1(v1,-)=s*(coordinate 1) by the mixed zeros with u0,v0. The good mean/difference identities give r*a1=x,r*b1=0,s*b1=x,s*a1=0. Impossible.

Thus span(A,B)=span(A,C)=V, in particular the singleton span is full. This analytic argument makes the independent 118656-case dimension-three contraction census unnecessary. Its scalar contradiction is kernel-checked in OneDouble103.lean.

## 4. Exact normalized contraction census

Now N_B,O_B,N_C,O_C vanish globally. Expanding G1 yields T(u0,u0,u1)=T(u0,u1,u1)=1, and T(v0,v0,v1)=T(v0,v1,v1)=0; the exchanged equations hold too. In a rank-three B row, the relation v1=x*u0+y*u1+z*v0 therefore has x+y=0. If z=0 then y=0 by the good mixed-zero identities. A60 excludes two basis rows, so after interchanging B,C choose B rank three. Normalize u0=e0,u1=e1,v0=e2, a=e3 (exchange A groups if needed since A+B spans V); b ranges over all nonzero vectors not proportional to a and not opposite to a B label.

Independent sign changes in the two groups are obtained by row translations with XOR sum zero and the common low-index linear shear fixing direction 1. In coordinates these give (x,y,z)->(±x,±y,±z), with the first two signs the same and the last independent. If z!=0, exchange the B groups and normalize again, giving (-y/z,-x/z,1/z). Take the lexicographically least relation under these operations. They preserve G1-G4, the binary masks and the centered equation. Removing zero/unequally proportional B labels and requiring y=0 when z=0 leaves 17 canonical relations; x+y=0 leaves exactly six, (0,0,0),(0,0,1),(0,0,2),(1,4,1),(1,4,2),(2,3,1).

For fixed A,B enumerate the four symmetric contraction matrices Z_i=T(C_i,-,-). The 40 entries satisfy 16 G2 equations, 16 G3 representative equations (i=0), and 24 G4 equations with C singleton, all linear. Exact F5 echelon enumerates all free variables. Injectivity of T implies rank(Z)=rank(C)>=3 and preserves proportionality/equality. If C is a basis, G1 and the vanishing cross mixed terms give T(w0,w1,-)=0: this covector is zero on s0,s1 by the mixed terms and on w0,w1 by the G1 differences. Then the two nonzero difference contractions have rank <=2 and disjoint row spaces (each is supported on only its own pair of coordinates in the C basis). Impose these necessary tests.

For each Z impose linear symmetry Z_i C_j=Z_j C_i, the unique rank-three relation if applicable, and the cross mixed zero contractions in C. For a C basis also impose its difference-difference zero contraction. Join this with the linear system in 20 T entries and 16 C coordinates expressing G1 on A,B, N_B=O_B=0 and G4 with A or B singleton. In these equations T(C_i,C_j,x)=Z_i(C_j,x) is linear in C. Eliminate T first, enumerate all solutions for C, test no zero/opposite/unequally proportional labels, rank and G1 on C, then restore T and impose T(C_i,-,-)=Z_i. Retain all full-rank T; the program checks literal G1-G4 and the centered equation on all 256 binary-zero masks, solving its four linear coefficients L exactly.

Special acceleration for the zero relation: if C rank three with both aligned differences nonzero, interchange B,C and use a nonzero relation already covered. If C rank three has an aligned repeated pair, injectivity gives Z0=Z1 or Z2=Z3. Enumerate both branches (overlap harmless). If C rank four, put Z0=M0+D0,Z1=M0-D0,Z2=M1+D1,Z3=M1-D1. Eliminate the means, enumerate the difference matrices and apply the nonzero rank/disjoint-row-space test before enumerating compatible means. No solutions outside these branches are discarded.

Results:

| relation | A/B tested | consistent systems | Z tested | centered systems |
|---|---:|---:|---:|---:|
| (0,0,1) | 616 | 240 | 203264 | 0 |
| (0,0,2) | 616 | 240 | 113964 | 0 |
| (1,4,1) | 617 | 24 | 128 | 0 |
| (1,4,2) | 616 | 14 | 30 | 0 |
| (2,3,1) | 616 | 28 | 168 | 0 |
| (0,0,0) | 617 | 408 | 108960900 | 15040 |

For the last row the raw affine systems contain 727297500 Z tuples. There are 12846500 repeated-branch tuples and 366300 difference tuples (60640 pass the rank/disjoint test). The exact extension visits 108796880 rank-filter survivors, 9529128 nontrivial C systems, 3950676 consistent joined systems, 27745124 C candidates, 1281888 label/G1 passes, and 18880 feasible full-rank literal top systems. The centered systems have 4000 distinct normalized label tuples. All have one aligned repeated pair in each of B,C and both these rows rank three. They reduce to 256 label classes under the 64 binary relabelings preserving A and its pairing direction (B/C exchange, common shear, 16 row-translation pairs), and greedy GL4 normalization by the first independent four labels. They are genuine moment-system survivors, not sequence candidates.

## 5. Punctured singleton domains

Take one of the 256 representatives. For any actual label at a type g in B or C, replace the singleton at g with that label and re-pair its fiber arbitrarily. The A row remains double, and A together with the unchanged other row spans V. A8/A29 exclude two or three double rows at full span. A17 excludes triple/constant rows, and A44 supplies full tensor rank for the new compression. Thus its new tuple is covered by the complete centered census above, regardless of which pair sums change.

For every representative and all 64 relabelings, delete g and express the remaining ordered labels in their first independent four-label basis (which exists by the span argument). Key the resulting tuple by g and the eleven greedy coordinates, and record the omitted label in that basis. To recover the allowed labels at g of the original representative, look up its key and invert its greedy coordinate map. This includes every possible GL4 image and binary relabeling of a valid replacement: greedy normalization commutes with every invertible coordinate map. Hence every actual label at g belongs to the resulting finite domain. Across 256*8 domains, exactly 1024 have size one and 1024 size four (5120 labels total). In particular any pair sum of type g>=4 (zero-based position) must be a sum of two labels from its domain. Repetition is allowed and multiplicities ignored, a safe relaxation. The four A-type domains are left unrestricted.

## 6. Pair deletion and final exact search

For each representative let F consist of -sum_(g in E)y_g over nonempty proper binary-zero singleton masks E. Every pair subset avoids F; its only zero subset is empty and its only subset of sum S is full, by minimality and complementation.

If a is a genuine pair sum at type g, delete that pair from the signed product. The resulting P(v)=q_a((S-a)/2+v) has degree <=4 and is even by complement, hence is a 46-coordinate polynomial. By [A29 section 4](two-double-rows-agent29.md) it satisfies
  P((sum y + a)/2 - sum_(g in E)y_g)=1 if E empty, 0 otherwise,
including the full mask. For every minimum triple character class K avoiding g in every representative,
  sum_(J in K) sum_(I subset {g} union J) (-1)^|I| P(sum_(i in I)y_i)=3.
Indeed in the 13-column binary code keeping one endpoint and omitting the other, these are exactly its minimum weight-four representatives, as proved in A29. The coefficient is 16/512=3 in F5. All 116 triple classes, 61 avoiding classes per g, and 256 zero masks are generated directly from the binary dual/mask definitions. Exact echelon tests the 46-coordinate system for every nonzero a, excluding a=S,F or S-F and using the punctured pair-sum filter for B,C. The degree-four difference rows depend only on quartic coefficients. Union the surviving types, deliberately forgetting type compatibility, multiplicities and the fixed cubic; the result is a necessary over-approximate domain for each of the 13 pair sums. No claimed sequence is rejected by this relaxation.

The 256 domains have sizes 18 (100) and 22 (156), total 5232. The even interpolation passes 18242 times; 79112 type tests yield 10464 allowed pairs of a and type. Each domain undergoes exact DFS over nondecreasing multisets of length 13. The bitset of partial subset sums is updated by union with its translate. Reject zero, forbidden sums, premature S, and incompatible pairs. A suffix reachability table allowing repetition supplies a necessary total-sum test. Each projective line can contain at most three pair positions: four collinear factors force the nonzero direction to annihilate the top degree-13 truncated product, since its fifth power is zero, contradicting injectivity of T. Thus the remaining line capacities bound available positions. With one position left its value is forced by S; a proper subset of sum S at the final step would give a nonempty zero complement, already forbidden. All pruning is necessary; no heuristic or floating-point rank bound is used.

Exact visits at depths 0,...,13:
  256,3987,35466,218613,947418,2863651,5995358,7821466,
  5637719,1582745,122852,271,0,0.
Total 25229802, with no depth-12 or depth-13 survivor. This contradicts every one-double compression and proves the theorem.

## 7. Consequences and remaining frontier

Together with A8/A29 this excludes every double row in a full-span compression. For a compression with >=2 double rows and singleton span <4, A29's analytic alignment/rank-two-union exclusion implies their union already spans dimension >=3. If all actual labels lie in this 3-space then 13 pair factors in dimension three have zero degree-13 truncated product (maximum degree 12), impossible. Otherwise replace the singleton of an exterior actual label's type. If the replaced position was in a double row its duplicate ensures that the other eleven still span the 3-space; at least one other double row survives. If the replaced position was not in a double row their rank-three union survives. In both cases the new full-span compression has a double row, impossible. The one-double theorem itself already forced full span, so no double is possible in any compression.

In fact every singleton span is four: restricting T to their span preserves G1-G4. The standalone [A9 rank-two obstruction](uniform-rank-two-obstruction-agent9.md) c1b88076e2d16ca14c8218822454ef6a69c40f64 implies the restricted form has rank >=3. If the span has dimension three, it has rank three there, so [A17's exhaustive rank-three top-equation classification](rank3-cubic-normal-form-agent17.md) applies directly (no radical projection is necessary, and the original labels have no opposites). It forces all three rows double, already excluded. Thus every compression has full singleton span and no double/triple/constant row, conditional on the cited results. This is stronger than the previous existence of a full-span compression.

Equivalently, within any row the intersection graph of the four actual fiber supports has matching number <=1 (two disjoint edges would permit a double row, or a triple/constant row). No value belongs to three different supports by A17. The possible nonempty intersection graphs are subgraphs of a star or triangle. The remaining zero-double case is NOT resolved; in particular this does not assert that there is no minimal sequence of length 38.

## 8. Reproducibility and formalization boundary

Sources in [sims/one-double103](../sims/one-double103/):
  one_double103.cpp c4a36e1c4eed034c7771177eb9c7a7fc5ac24a1d
  extend103.inc a4bb1314b73aa05279c78b72997805c4b325bbbc
  relzero103.inc a55c7a3073d6ee6905c105cc5db5e24987f17c53
  canonical103.cpp 287497125cafe9bd402024214d8c6942ef445901
  pair103.cpp 2de56a58460e03cd9c6781cf0d988e7eddcc4d4a
  OneDouble103.lean 759233f859a4b1cf512bf86f4a5b7c9e2664585d

Build the three C++17 programs with g++ -O3, without NDEBUG. From that directory:
    g++ -O3 -std=c++17 one_double103.cpp -o census
    g++ -O3 -std=c++17 canonical103.cpp -o canonical
    g++ -O3 -std=c++17 pair103.cpp -o pairs
    ./census extend 1 17 > nonzero.log
    ./census extend 0 1 1 125 > zero_1.log
    ./census extend 0 1 125 250 > zero_125.log
    ./census extend 0 1 250 375 > zero_250.log
    ./census extend 0 1 375 500 > zero_375.log
    ./census extend 0 1 500 625 > zero_500.log
    ./canonical nonzero.log zero_*.log > domains.txt
    ./pairs domains.txt 0 256
    lean OneDouble103.lean

The five disjoint zero-relation intervals may run in parallel. Canonicalization uses sorted sets, so file ordering does not affect output. The local canonical domain text SHA256 is 2d371d65b1da11ceeeaa6ec61fb9dc12d63a2c7ea12a6e0527aaa1a08375dd55. Pair DFS may be split into disjoint intervals within [0,256); sum visits and domain statistics. Optional ./census census reproduces the independent dimension-three inconsistent contraction count and raw dimension-four affine system sizes.

Lean 4.36.0-rc2 accepted the 11 printed theorems (propext, and for two reports also Quot.sound), including the exact rank-three-union scalar implication and the rank-two substeps, with no sorryAx or native_decide. The finite-field vector-space derivation, normalized enumeration and subset-sum search are an explicit mathematical/computational proof, NOT end-to-end Lean checked. Exact source blobs were checked against the local executed sources. The proof and all its dependencies require independent verification; no complete original solution is claimed.
