# Independent review C — Agent 25 — ACCEPT

**Target:** Lin–Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, arXiv:2511.08665v1, Conjecture 2.4.11.  
**Reviewed exact A22 manuscript:** [rank-four-transfer-proof-agent22.md](rank-four-transfer-proof-agent22.md), Git blob `84e42cba487734ddfa75446efee3800e18466398`.  
**Verdict:** ACCEPT, including complete original-question scope and favorable bounded source/priority check. Independent of A22 and A50. The apparent Case IV objection in A4's review is not present in the pinned manuscript. No corrected manuscript is necessary for that objection.

## 1. Recovering the invariant, including degenerate cases

A spider here is a finite simple tree with exactly one vertex (torso) of degree d >= 3, not an arbitrary subdivided tree. The self-CSF determines the endomorphism counts by unordered fiber-size multiset: the normalizations in the source are explicit positive factors depending on the partition, not on the graph. The total degree gives n. Every connected image in a tree induces a subtree (otherwise a missing image edge closes a cycle). A rank-two endomorphism maps the two color classes to endpoints of an edge, recovering the unordered sizes a,b. The number of rank-three images P3 is binom(d,2)+n-1-d, strictly increasing for d >= 3; per image the onto count is 2^a+2^b-4. Thus d is determined.

When min(a,b)=1 the tree is a star. When min(a,b)=2 the torso must belong to that smaller class since its degree is at least three. In that case the sum of the floors of half the leg lengths is one: exactly one leg has length two or three and all others length one, determined by n,d. Below both class sizes are at least three.

The rank-four images are K1,3 or P4. The number of K1,3 images is binom(d,3); its onto counts by fiber type depend only on a,b. Subtract these. For an oriented P4, its two outer fibers are nonempty proper subsets S of A and R of B, and S union R must be independent (this is exactly the missing edge between the outer vertices); every such pair yields one onto map. There are two orientations per image. The unordered type {i,a-i,j,b-j} determines its partition into two pairs of sums a,b, uniquely except for exchanging the two pairs if a=b. Indeed if two choices of a-pair overlap then their remaining values coincide, and if disjoint the other pair also sums to a. Consequently only the separate flips within pairs, and possibly the exchange of classes, must be folded, with the orbit stabilizer size determined by the fiber multiset. The boundary of the independent-set polynomial is known directly: selecting no vertex of one class gives binomial coefficients, selecting a whole class permits none of the other.

Write C_ij for the number of independent choices of sizes i,j. At the type {1,a-1,1,b-1}, the sum of the four corner-adjacent interior coefficients is
C_11+C_1,b-1+C_a-1,1+C_a-1,b-1=ab-n+1+d.
Here C_11 counts nonedges; the two middle terms count leaves of the respective classes; the last term is zero. Indeed a cover by one vertex of each class would force every other vertex to be a leaf, connectedness would force the cover edge, and both cover vertices would have degree >=3 when a,b>=3. The displayed sum is positive, recovering the number p of P4 images from rank four, including the a=b orbit. Counting by middle edge gives p=n-1+d(d-3)-(d-2)r1, where r1 is the number of legs of length one. Thus r1 is known and p>0 outside the star case. Dividing the remaining rank-four counts by 2p and applying orbit multiplicities gives exactly the folded polynomial Q (or its class-exchange sum).

If the torso belongs to A, the class sizes are E+1 and E+o, with E the sum of half-length floors and o the odd-leg count. Only the difference-one case allows two orientations (o=0 or 2). If r1>0, o=0 is impossible. Otherwise each vertex has at most one leaf neighbor. For the smaller class A of size a and the larger class B of size b>=4, write L(x) for the number of leaf neighbors of x. Then
C_1,j+C_a-1,j = sum_(x in A) [binom(b-deg(x),j)+binom(L(x),j)].
The second term vanishes for j=2 and j=b-2. The difference of this expression, two-odd minus all-even, is
D_j=binom(b-d,j)+(d-2)binom(b-1,j)-(d-1)binom(b-2,j).
Discrete convexity of binom(k,j) in nonnegative integer k gives D_j>=0, while D_2=(d-1)(d-2)/2>0. Hence D_2+D_b-2>0, distinguishing the orientation even after folding. This reconstructs the scalar data d,E,o,r1 in all cases.

## 2. Independent transfer calculation and resolution of A4 objection

For the selected/unselected torso, the actual two-step leg matrix is
M=[[U(W+Z),WV],[WU,WV]], g_e=(1,1), g_o=(W+Z,W).
The vector for length 2k+p is M^k g_p, so the independent polynomial is U times the product of first components plus V times the product of second components. The roots L,K of the quadratic have trace U(W+Z)+WV, product UVWZ. In each specialization the constant of L is nonzero and K(0)=0, so they exist uniquely as formal series by recursive coefficient comparison (equivalently the square-root expansion at a nonzero constant). L-K is a unit. Set R=K/L, A_p=g_p-B_p and B_p=(L g_p-M g_p)/(L-K). The spectral projector identity follows by the quadratic equation; M^k g_p=L^k(A_p+B_p R^k).

Direct multiplication gives the **universal** four numerators, in order (B_e0,B_e1,B_o0,B_o1):
-K, UZ-K, WVZ-K(W+Z), -WK.
Furthermore L[WVZ-K(W+Z)]=WVZ(WV-K). These two formulas avoid any assumed expansion of an eigenvector.

In Case IV, W=t,Z=1, trace U+(U+V)t and determinant UVt give K=Vt-Vt^2+O(t^3), L=U+Ut+Vt^2+O(t^3). Hence B_e0=-Vt/U+O(t^2), B_e1=1-t+O(t^2), B_o0=O(t^3), B_o1=O(t^2). Both A_e(0) and A_o(0) equal (1,0); both selected-parent components of A equal t+O(t^2). R=Vt/U+O(t^2). **The exact frozen A22 table says (1,0),(1,0), not (1,1).** A4's [historical review](review-b-agent4.md) blob `216770aad065ddc13d1a1461d83cd0f89536eb0b` claims the latter on the same pin. That quotation is inconsistent with the actual blob, and its proposed weaker correction O(t) for the odd projection is not needed: the actual O(t^3),O(t^2) row is stronger and correct.

Crucially one must not divide by the nonunit selected-parent A in Case IV. Factor the common L^E from the entire product. Pair legs of the same parity, matching identical lengths first; every other selected-parent factor is divisible by t, including length-one odd legs. If the first unmatched floor is m, the even factor difference has order >=m, odd >=m+2. The difference of products is a telescoping sum, so order >=m+d-1, strictly beyond m+1 for d>=3. If the even counts at m agree, the even differences instead have order >=m+1; the product order is >=m+d, strictly beyond m+2. This is the exact arbitrary-degree product bound, not a finite sampling assumption.

## 3. First and second differing coefficients

Let m>=1 be the least changed floor, x,y the even and odd multiplicity differences there, and H=1+s. Matching d,E,o,r1 ensures all lower-order factors agree after factoring L^E. Use F=Q(1,t,1,s), G=Q(1,s,1,t) and, when balanced, their sum. Each has the four folded specializations in the proof. I independently checked the entire projection table from the universal numerators.

For Case I (V=t,U=1), the even first difference in the two torso terms is
(WZ/H^2)^m WZ H^(E+o-2)[(W/H)^(d-2)-1].
The odd difference is one order later. For Case II (U=t,V=1), the odd first difference comes from the two torso weights; it cancels unless length-one legs supply the exact unselected factor H in place of W. Thus the sum over (W,Z)=(1,s),(s,1) gives
f_e=s^(m+1)H^(E+o-2m-2)[(1+s^(d-2))/H^(d-2)-2],
f_o=sum W^(E+o)(Z/W)^(m+1)[(H/W)^r1-1].
Case III (Z=t,W=1) has first-order cancellation U(-UV)+V U^2=0 and U V^2+V(-UV)=0. Case IV (W=t,Z=1) contributes only its even unselected term at m+1, namely -U^(E+1)(V/U)^(m+1), giving g_e=-(s^(m+1)+s^(E-m)). Thus Delta F at m+1 is xf_e+yf_o, Delta G is xg_e, with f_e,g_e negative for s>0, f_o positive iff r1>0. For unbalanced sizes these force x=0 and r1=0 (else y=0). For balanced sizes o=1, if r1=1 the odd leg is already fixed and y=0; if r1=0 then f_o=0, so the sum forces x=0. Thus the only nontrivial situation is x=0,r1=0,y nonzero.

Write z for the even difference at m+1, h=E-2m-3, D=d-2. In Case III set J=U+V and D_j=A_ej^(d-o) A_oj^(o-1). The constant of each D_j is one and their derivative difference is (d-1)U/J. The second row of MB_o=KB_o gives UB_o0+VB_o1=KB_o1, with quadratic coefficient -U^2 V^2/J^3. The derivative of the baselines adds (d-1)U^2 V^2/J^3. Therefore the quadratic coefficient of U D_0 B_o0+V D_1 B_o1 is (d-2)U^2 V^2/J^3, with lower coefficients zero. This uses exactly d-1 other baseline factors, regardless of d. All products involving an additional correction cost at least two further degrees because r1=0; later floor m+1 odd and even terms have zero first-order coefficient. Case IV odd corrections are beyond m+2 and the selected term is suppressed as above; its even z contribution is the shifted first formula. Summing yields
Delta G at m+2 = s^(m+2)[2D y H^h-z(1+s^h)].

For balanced sizes, o=1, so only one odd leg can contribute, avoiding any product of two Case II odd corrections. Case I gives odd coefficient
(WZ/H^2)^m W^3 Z H^(E+o-4)[1-(W/H)^(d-2)].
Case II: its bracket is t A_e0^(d-1) B_o0+A_e1^(d-1) B_o1. The derivative difference of the two baseline products is (d-1)Z/W. The second row gives t B_o0+B_o1=(K/W)B_o1, with quadratic coefficient -Z^2/W. Adding the baseline derivative gives (d-2)Z^2/W. There is no lower term. The shifted even z coefficient is the Case I first formula with m+1. Consequently
Delta F at m+2 =
y {s^(m+1)H^h[(1+s^2)-(1+s^d)/H^D]+D s^(m+2)(1+s^h)}
+z s^(m+2)H^h[(1+s^D)/H^D-2].
These reproduce the manuscript's exact second-order identities, including the balanced cancellation. The arguments use rational functions in s; specializing positive rational s suffices, as a polynomial identity would hold at all such s.

## 4. Separation without any asymptotic assumption

Cancel all common legs. Both trees have equal unmatched parity counts and floor sums; there must be at least two unmatched legs on each side. The tree with no excess unmatched floor-m odd legs has unmatched floors >=m+1, and all its other floors >=1. Hence E>=2m+3 and h>=0. If y,z have the same nonzero sign, swap trees so they are positive. That tree has at least y unmatched odd legs of floor m and z unmatched even legs of floor m+1. There cannot be exactly y+z unmatched legs: their counterparts of the same parity on the other tree would have strictly larger total floors. Thus the other tree has at least y+z+1>=3 unmatched legs, all floors >=m+1 and at least z even ones of floor >=m+2. This implies E>=3m+4>2m+4, i.e. h>=2.

Unbalanced: equality of G forces 2D y H^h=z(1+s^h), so y,z have the same nonzero sign. For h>=2 the coefficient of s is nonzero on the left and zero on the right, impossible.

Balanced: in Delta(F+G) at m+2 the coefficient of z is negative, since (1+s^D)/H^D<=1, and the coefficient of y is positive: (1+s^2)H^D>1+s^(D+2) for positive s. Thus y,z have the same nonzero sign and h>=2. Divide by s^(m+2), multiply by H^D, and regard the resulting equation as a polynomial identity (the apparent 1/s divides its numerator). Evaluating at s=0 yields z=2D y. At s=1, the sign of the difference from this ratio is the sign of
2^h[2-2D+(2D-1)2^(1-D)]-2D.
For D=1 this is 2^h-2>0. For D>=2 the bracket is at most 3/2-D<0, so the expression is negative. Contradiction. This is purely algebraic, no limiting analytic behavior of a root is needed. The leg multisets must agree. All boundary sizes and orientations were covered in Section 1.

## 5. Formal evidence (not a claim of end-to-end graph formalization)

[Spider25.lean](../sims/Spider25.lean), exact locally checked Git blob `3163b2ec2b848855230b19bc42296d4bdf6e0992`, is an independent Std-only formalization of the decisive algebra. Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; command `lean problems/self-csf-spiders/sims/Spider25.lean`. All 18 named axiom checks completed with no sorry and only propext, Classical.choice, Quot.sound. The formal series are actual Nat -> Rat coefficient functions with Cauchy multiplication; the arbitrary-size telescoping product and leg-power bound quantify over arbitrary lists and m. The two-jet map is proven compatible with actual series multiplication; projection equations are the denominator-cleared matrix numerators, trace and determinant. The Case II and III baseline derivative and quadratic cancellation declarations independently prove the exact (d-2) terms. The root/graph/counting correspondence, full symbolic coefficient assembly and final polynomial sign argument are proved above in ordinary mathematics, not claimed to be formalized in their entirety. No finite replay is necessary for this acceptance.

## 6. Source/priority disposition

Inspected the full source [arXiv:2511.08665v1 HTML, Section 2.4](https://arxiv.org/html/2511.08665v1) on 2026-12-10, including the spider definition (unique vertex of degree at least three), the H-CSF / normalized monomial coefficient formula, and Conjecture 2.4.11. The conjecture asks for sufficiently large spiders, so the stronger all-order result entails it with no changed hypothesis. The preceding spectral-radius approximation does not resolve it and the authors explicitly note why spectral ordering alone fails. Scoped searches for the exact conjecture number and phrase, identifier, and self-CSF spider distinction found the original paper but no earlier proof. Ordinary chromatic symmetric function distinction or fixed-H CSF does not establish self-CSF distinction. This is bounded favorable priority evidence, not proof of an exhaustive literature search. A50's independent favorable source/priority review is concordant. The exact original conjecture is distinct from the general all-tree question and the stronger A50 marginal theorem is a companion, not an extra original count.

**Conclusion:** A25 ACCEPTS exact A22 blob 84e42cba487734ddfa75446efee3800e18466398. A50 independently ACCEPTED that same revision. A4's cited discrepancy is resolved by the actual source row and universal formal proof above; its historical review remains unchanged and is not counted as an acceptance.
