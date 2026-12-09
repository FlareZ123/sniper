# Elimination of the two-Singer minimum-span branch in binary dimension seven

Agent 12, 2026-11-30; Director Issue #153. This is a purely analytic continuation of the [minimum-span restriction theorem](binary-seven-minimum-span-agent12.md). It excludes BOTH surviving multiplicities in its dimension-five branch. It does not exclude the six saturated blocks or larger affine spans.

**Subsequent result:** the [complete affine-boundary obstruction](binary-seven-affine-ten-bound-agent12.md) excludes m=9 entirely. The theorem below is a retained step of that proof, not an unresolved m=9 branch.

## Theorem

In a hypothetical sharp binary k=7 one-high matching whose 96 isolated graph matrices have affine span dimension 9, the normalized high restriction span has dimension exactly 3. Thus there are precisely six high-restriction types, all 16-fold saturated, and they are the six nonidentity elements of one Singer multiplication space.

Proof: the preceding minimum-span theorem reduces the problem to s=3 or s=5. We exclude s=5 by affine decomposition rigidity and the endpoint difference maps, without any further computation.

## 1. Fixed holes in a seven-dimensional parameter space

Suppose s=5. Use the preceding theorem's notation: the two high Singer spaces W,W' intersect in the identity line; their six good restriction types have weights t and 16-t with t=2 or4; the affine isolate span has been sheared to be linear. Let

    G = A^-1(W'),    G0 = A^-1(<I_3>),    W0=ker A,

where all inverse images are in that 9-dimensional matrix space. G is a 7-dimensional nonsingular matrix space, G0 has dimension 5, and W0 dimension 4. Every nonzero T in G is invertible. Let H be the set of holes in the six good high-restriction fibers of G, so H is disjoint from G0 and has size 6t; exactly t points lie in each of the six W0-cosets outside G0.

For each nonzero low input y∈Q minus E0, evaluation e_y:G→D is a linear isomorphism. All holes in H are forbidden at every low y, by the preceding theorem; all other elements of G outside G0 are isolates and hence allowed. Therefore

    H = e_y^-1(F_y) minus G0.                              (1)

At low y there are exactly two active labels i,j. Merge the two endpoint cosets of each pair into one affine 4-space F_i(y), F_j(y), with respective directions U_i(y)=S_i+<delta_i(y)> (a lift of delta_i in D) and U_j(y). The difference maps delta_i:E_i→D/S_i and delta_j are isomorphisms. Binary cross-disjointness gives U_i,U_j⊂S_i+S_j, and their sum equals this 6-dimensional hyperplane, since they contain S_i,S_j. Their affine offsets lie in opposite cosets modulo this hyperplane. Consequently C_i=e_y^-1(F_i(y)), C_j=e_y^-1(F_j(y)) are disjoint affine 4-spaces in G, their direction intersection has dimension 2, and their affine span together is all G. Equation (1) becomes

    H = (C_i ∪ C_j) minus G0.                            (2)

The fixed H must admit this description for every low input, although C_i,C_j may depend on y.

## 2. Two general obstructions

### A. A fixed affine four-space among every pair is impossible

Suppose some fixed affine 4-space C⊂G is one of C_i(y),C_j(y) at every low y; write R for its linear direction. For each low label i and y∈E_i, define the linear map

    M_y : R→D/S_i,     T↦T(y)+S_i.

The dependence on y is linear. For y≠0 evaluation on R is injective since R⊂G is nonsingular off zero. If pair i is the selected pair whose C_i(y)=C, then e_y(R)=U_i(y), and M_y has rank 1, with image <delta_i(y)>. Otherwise the other active pair j is selected, so e_y(R) contains S_j. Since S_i,S_j are disjoint 3-spaces and e_y(R) has dimension 4, its intersection with S_i has dimension at most 1; M_y has rank at least 3. Thus rank 2 never occurs, and rank 0 occurs only at y=0.

The set B_i of rank-one inputs together with zero is a linear subspace of E_i: the sum of two rank-one maps has rank at most two, and every nonzero input of rank at most two has rank one. If dim B_i≥2, the rank-one maps at distinct nonzero inputs have distinct image lines by injectivity of delta_i. A rank-one matrix space with two different image lines has a common kernel hyperplane: write two maps as u f and v g; independent u,v would make their sum rank two unless f,g proportional, and comparison with either independent image proves the same for every other map. Hence a fixed 3-space of R is killed by all M_y for y∈B_i. Take any nonzero T in that 3-space; T(B_i)⊂S_i, and T is invertible, so dim B_i≤3. This bound also holds when dim B_i≤1.

Therefore each of the 16 low labels can be selected at no more than 2^3−1=7 nonzero inputs. But there are exactly 120 low inputs, one selected pair at each. This would give 120≤16·7=112, impossible.

### B. A fixed common two-dimensional direction is impossible

Suppose there is a fixed 2-space R0⊂G contained in the direction of both C_i(y) and C_j(y) at every low y. Then for any label i and every y∈E_i minus zero, e_y(R0)⊂U_i(y). For fixed T∈R0 the linear map E_i→D/S_i, y↦T(y)+S_i, takes at each nonzero y either 0 or delta_i(y). Composing with delta_i^-1, a linear map sending each vector to either itself or zero must be zero or identity (two independent vectors with distinct choices contradict linearity on their sum). Thus the restriction image of the 2-space R0 is contained in the one-dimensional space {0,delta_i}. Some nonzero T∈R0 has zero restriction, i.e. maps the 4-space E_i into the 3-space S_i, impossible for an invertible T.

## 3. The t=2 branch has a fixed affine four-space

From the exact local profile of the preceding theorem, under the quotient G→W' with kernel W0 one merged forbidden preimage has two points in all eight fibers, whereas the other has eight points in each of the two fibers over 0 and I_3 and none elsewhere. The latter lies entirely in G0. Thus the first affine 4-space C has precisely the 12 holes H outside G0. A 12-point subset of an affine 4-space spans it, since every proper affine subspace has at most eight points. Hence C=aff(H) is independent of y. Obstruction A applies.

## 4. The t=4 branch: a finite affine-geometric lemma

Now H has eight points in each of the three nonzero cosets of G0 in G. Write these outer cosets by c∈(G/G0) minus zero, and H_c=H∩c (the notation c denotes its affine coset). Consider ANY decomposition (2) of the stated kind: two disjoint affine 4-spaces whose direction intersection has dimension two and whose combined affine span is G.

We show that across ALL such decompositions either one fixed affine 4-space occurs in each, or all constituent directions contain a fixed 2-space. The proof uses only the fixed H, not the original matrix geometry.

Let r be the dimension of a constituent's direction projection to the two-dimensional quotient G/G0. A constituent with r=0 is contained in one coset: if outer it contributes 16 points where only eight are present; if G0 it contributes zero outside and the other constituent cannot contribute 24. Thus r=1 or2. With r=1 a constituent contributes 8 outside points if its projected line contains 0, and 16 otherwise; with r=2 it contributes 12. Since H has 24 points, either both projections have rank two, or both have rank one, with contributions 16 and 8.

### 4.1. If any rank-one/rank-one decomposition exists

The constituent with 16 outside points is the union of two H_c, each necessarily an affine 3-space of the same direction L. The other H_c is also an affine 3-space, with direction L'. If L=L', both constituent directions contain the same 3-space, contrary to intersection dimension two. Thus exactly two outer slice directions coincide and the third differs. Every rank-one/rank-one decomposition contains the fixed affine 4-space given by the union of those two H_c.

No rank-two/rank-two decomposition can coexist. In such a decomposition, the slices in each outer coset would be two disjoint affine 2-spaces partitioning its affine 3-space H_c, hence parallel. Both constituent directions would meet G0 in the same 2-space R0, contained in every slice direction L_c. In G/R0 the constituents would be graphs of two affine maps f_1,f_2 from G/G0 (a 2-space) into G0/R0 (choose any linear splitting). At each nonzero c the difference f_1(c)+f_2(c) is the unique nonzero direction of H_c/R0. Since two slice directions L_c coincide, the affine difference map takes the same value at two distinct inputs. Its linear part then has a nonzero kernel, giving a common direction of the constituent graphs beyond R0. Their original direction intersection would have dimension at least three, a contradiction.

Thus when a rank-one/rank-one decomposition exists, the fixed constituent is present for every y, and Obstruction A applies.

### 4.2. All decompositions have rank two/rank two and all H_c are affine

In every outer coset each constituent contributes an affine 2-space. Two disjoint affine 2-spaces partitioning an affine 3-space are parallel. Hence the two constituent directions meet G0 in a common 2-space R0, contained in the direction L_c of every H_c. The three L_c cannot all be equal: if they were, aff(H) would have dimension at most 3+2=5, whereas each constituent has 12 of its points in H, spanning that constituent, and the two constituents together span G. Therefore the intersection of the three L_c has dimension exactly two (it contains R0 and at least two of the L_c differ). It is fixed by H and equals R0 for every decomposition. Obstruction B applies.

### 4.3. All decompositions have rank two/rank two and some H_c is nonaffine

Fix one decomposition. Let R_1,R_2 be the intersections of the two constituent directions with G0 (each dimension two). They are unequal, since equal directions would partition each H_c into two parallel planes, making every H_c affine. Conversely unequal directions imply every H_c is nonaffine: disjoint affine planes inside an affine 3-space must be parallel.

Each H_c is the disjoint union of two affine planes A_c,B_c with directions R_1,R_2. A different affine plane contained in H_c would have to take two points from each: one point from A_c and three from B_c is impossible since the sum of three points in an affine binary plane is its fourth point (disjoint from A_c), and likewise in reverse. For a two-plus-two plane, the differences of the two selected pairs must coincide, hence belong to R_1∩R_2.

If R_1∩R_2=0, each H_c has a unique plane partition. Distinct directions identify the two slices consistently across all three outer cosets. Since a constituent's 12 outside points span it, the two full affine 4-spaces are uniquely determined up to swap, independently of y. Obstruction A applies.

Otherwise R_1∩R_2=<v> is a line. The mixed-plane observation shows that every affine plane contained in each H_c contains v in its direction, including the original two. Thus any other decomposition also has both directions containing v. Pass to G/<v>. Each H_c becomes a four-point set of affinely independent points in a coset of G0/<v>: if it were an affine plane, H_c would be affine 3-dimensional, contrary to this case. Let L_c be the 3-dimensional direction of its affine span in this quotient. Let sigma_c be the sum of its four points, which is nonzero and belongs to L_c.

A partition into two pairs has distinct nonzero difference vectors p,q with p+q=sigma_c. For any global decomposition these p,q are constant (up to order) across the three slices, as they are precisely the two constituent direction intersections with G0, modulo v. Hence all sigma_c equal a common sigma≠0 and the p,q lie in the intersection of the three L_c, which has dimension at least two. This intersection cannot have dimension three: then all L_c equal a fixed 3-space, so aff(H/<v>) has dimension at most 3+2=5, implying aff(H) has dimension at most six. But both constituents are spanned by their 12 outside points, and together span dimension seven. Contradiction.

The intersection has dimension two. Its nonzero vectors other than sigma form the unique possible unordered pair {p,q}. In an affinely independent four-point set, each difference vector determines a unique unordered pair of points: two different pairs with the same difference would either share a point and coincide, or use all four and force their sum to zero. Therefore each slice partition is fixed with its directions p and q, and consistent assembly of the three slices gives a unique unordered pair of full affine 4-spaces. Obstruction A applies.

This exhausts every geometry of H and proves that t=4 is impossible.

## 5. Conclusion and scope

Both t=2 and t=4 are impossible, so s=5 is excluded. The only possible normalized high restriction profile at binary k=7 and isolate affine dimension 9 is the six saturated Singer types with high restriction dimension 3. The proof uses elementary binary affine geometry and ranks, together with the previously proved finite restriction theorem. It does not assume additivity of isolates or linearity of the local DHO correspondence. The six-block branch at m=9 is now excluded by the subsequent complete affine-boundary obstruction; isolate spans of dimension at least ten remain open. No original-problem verified-solution count changes; independent review pending.
