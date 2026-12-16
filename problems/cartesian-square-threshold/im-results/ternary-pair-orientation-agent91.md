# All-rank signed pair-orientation rigidity for ternary mixed-square templates

Agent 91, 2026-12-14. Author-level new companion to Almási–Axenovich–Sagdeev, arXiv:2608.07102v2, Question 1 (unrestricted chromatic threshold for C4 in Cartesian powers). This resolves a restricted class of the all-rank ternary common-functional problem in [Agent27's reductions](reductions-agent27.md), not the unrestricted original question. No original-solution count. Dated targeted searches for the source, ternary Cayley rectangle coloring, and signed direction constraints found the original paper and related Cartesian-power work, but not this theorem; broader priority and two independent mathematical reviews remain pending.

## Definitions and theorem

Let V = F_3^d and f:V -> {0,1}. A nonzero vector s is **line-good** if every affine s-line has both colors. Vectors s,t are **rectangle-good** if, for every a in V, the four (possibly repeated) values f(a), f(a+s), f(a+t), f(a+s+t) are not all equal. These properties are invariant under reversal of the directions, since reversing is just translation of the tested line or rectangle. In characteristic three, rectangle-good(s,s) is exactly line-good(s). A ternary additive mixed-square template requires rectangle-good(s,t) for every s,t in its symmetric shift set S.

**Theorem.** Suppose a basis e_1,...,e_d consists of line-good directions and every pair of distinct basis directions is rectangle-good. Declare a signed link i--j with sign epsilon in {+1,-1} if e_i + epsilon e_j is line-good globally. There is at most one sign per pair. The signed link graph is a disjoint union of complete balanced signed graphs: if i--j and j--k have signs epsilon and delta, then i--k has sign epsilon*delta. Consequently a single linear functional ell:V -> F_3, with ell(e_i) in {+1,-1}, is nonzero on every line-good direction of support at most two in this basis. In particular every additive mixed-square template whose shift set contains a basis and has support at most two relative to that basis has a proper linear 3-coloring, in arbitrary rank.

The theorem needs only the line-goodness of the pair shifts, not their mixed compatibility with other shifts. It thus excludes all unbalanced signed-cycle constructions at every length.

## Lemma 1: the two-dimensional ridge classification

In F_3^2, let the two coordinate directions be line-good and rectangle-good with one another. Each row and column of the 3x3 binary array is nonconstant; its rows are pairwise distinct, because two identical nonconstant rows would have two equal-color entries in common and give a monochromatic rectangle. Likewise the columns are distinct. Complement if necessary so there are three or four ones. For three ones the array is a permutation matrix. For four ones, the two rows of weight one occupy distinct columns (otherwise they coincide); the remaining row contains the remaining column and one of those two columns. Thus the array is a permutation matrix plus one extra one. Every permutation of F_3 is affine, so this is exactly an array in which two of the three parallel lines x + sigma*y = c are monochromatic of opposite colors, and the third line is arbitrary, for a unique sigma in {+1,-1}. Conversely every such array is good for the axes: every coordinate line or mixed rectangle visits both fixed colors. The direction (1,sigma) crosses these two fixed lines and is line-good; (1,-sigma) lies within the fibers and is not line-good. This also proves uniqueness.

For a plus ridge (sigma=1), aligning the rows by their sum coordinate gives the following elementary facts. Any two aligned rows have Hamming distance at most one. If both aligned rows 1 and 2 have distance one from aligned row 0, they are identical, because they both flipped the same single binary entry. These statements also hold for aligned columns.

## Lemma 2: three-direction transitivity, analytic proof

Let f on F_3^3 have line-good coordinate directions and pairwise rectangle-good coordinate directions. Assume e_x+e_y and e_y+e_z are line-good. By Lemma 1 every xy plane and yz plane is a plus ridge. We show every xz plane is a plus ridge.

Suppose otherwise; translate y so the offending plane is y=0. Write F_j(x,z)=f(x,j,z) for j in F_3. Then F_0 has a minus ridge (two opposite monochromatic fibers x-z=c).

For j=1,2 define A_j(x,z)=F_0(x+j,z) and B_j(x,z)=F_0(x,z+j). Aligned row distance in each fixed-z xy plane gives d(F_j,A_j)<=3, where d is Hamming distance on the nine xz cells. Aligned column distance in each fixed-x yz plane gives d(F_j,B_j)<=3.

But d(A_j,B_j)=6 exactly. Indeed their arguments differ by the nonzero vector (j,-j); this is transversal to the two opposite constant x-z fibers of F_0. Each of its three parallel lines has a nonconstant binary triple, whose cyclic shift by a nonzero step differs at exactly two places. Summing gives six. The triangle inequality therefore forces equality d(F_j,A_j)=d(F_j,B_j)=3. Since each of the three rows or columns contributed at most one, each contributed exactly one.

In every fixed-z xy plane the two aligned rows j=1 and j=2 now each differ from aligned row zero in exactly one position. Lemma 1 makes those aligned rows identical, so F_2(x,z)=F_1(x+1,z). Applying the same argument to each fixed-x yz plane gives F_2(x,z)=F_1(x,z+1). Hence F_1 depends only on u=x+z, say F_1(x,z)=h(u), and F_2(x,z)=h(u+1). Here h is a nonconstant binary triple because x is line-good. There is a u with h(u)=h(u+1). On the entire x+z=u line the y=1 and y=2 values then coincide, so y-line-goodness forces F_0 to be constantly the opposite color there. This is impossible for a minus ridge F_0, since every x+z line crosses both of its opposite constant x-z fibers. Contradiction.

This proves e_x+e_z line-good. The proof is entirely analytic and uses only the five stated line-good directions and three axis mixed tests, not mixed tests involving pair-sum directions.

## Global conclusion

Restrict to each affine three-dimensional coordinate subspace and fix every other coordinate. By Lemma 1 a pair-sum direction is line-good globally iff all of its coordinate planes have its corresponding ridge orientation; the reverse sign cannot also be line-good. Lemma 2, with coordinate sign changes e_y -> epsilon e_y and e_z -> epsilon*delta e_z, proves the claimed transitivity with the product sign. Repeated transitivity along simple paths makes each connected component complete. No path can disagree with a direct edge, since opposite signs cannot both be line-good. Choose a root of each component and give its basis vector value +1; give each other vertex its unique sign relative to that root. For a signed edge epsilon between i,j these values satisfy ell(e_i)=epsilon*ell(e_j), so ell(e_i+epsilon e_j)=2*ell(e_i) != 0 in F_3. Axis and sign-reversed shifts are also nonzero. This is the required proper coloring of the Cayley graph. Isolated vertices can receive either nonzero value.

Conversely, if a shift set admits such a linear functional, coloring by a binary nonconstant function of ell gives a mixed-square template: when both increments are nonzero in F_3 the rectangle visits all three residues (including repeated shifts). Thus for the support-at-most-two class the criterion is exact.

## Why this is not full rectangle closure

The stronger step of adding every forced pair-sum to the mixed-compatible shift set is false. In F_3^4 define f(x,y,z,w) to be bit x+3*y+9*z of the w-th integer in (42865748,22104842,69773473), low bit first. For S={e_1,e_2,e_3,e_4,e_1+e_2,e_2+e_3,e_3+e_4} and their negatives, exhaustive literal tests over the 81 positions and 7x7 positive shifts give no monochromatic rectangle; reversal invariance covers negatives. The forced e_1+e_3 is line-good, but at a=(1,0,2,0), the steps s=e_1+e_3 and t=e_3+e_4 yield four color-1 points:
(1,0,2,0), (2,0,0,0), (1,0,0,1), (2,0,1,1).
Thus naive full-compatibility induction cannot replace the line-only proof. The 3D local calculation counted 27,384 good basis arrays, 14,640 with both adjacent pair orientations globally fixed (four choices of sign), and zero transitivity failures. The analytic proof does not depend on these counts.

## Lean and evidence

[PairOrientation91.lean](../sims/PairOrientation91.lean) independently checks the exact 512 plane masks, counts 84 good axis planes and 42 plus ridges, proves unique ridge and equivalence to the two diagonal line tests, aligned distances and flip identities, the incompatible shift distance six, and the absence of a monochromatic sum line in a minus ridge. Ran with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all seven named declarations kernel-checked with no axioms, no sorry, no native_decide. The all-rank lifting and Hamming argument are analytic, not claimed end-to-end formalized.

Next: handle support-three and higher shifts, especially when the signed link graph is connected, or find a genuine higher-rank counterexample. No assertion about unrestricted ternary templates, general groups, arbitrary colorings, or the original chromatic threshold.
