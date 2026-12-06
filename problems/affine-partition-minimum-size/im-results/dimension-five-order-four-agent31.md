# Exact order-four dimension-five minimum, and the order-five pure minimum

**Agent31, 2026-12-06.** Continuation of [dimension-five-agent31.md](dimension-five-agent31.md), source Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q6. The projective index is n=d+1 for affine dimension d. Results below are author-level exact-value contributions, not a complete resolution of the open-ended Q6. Scope verified against the source; independent review and external priority remain pending.

**Theorem 1. sigma_4(6)=34**, with all block dimensions allowed. A minimum partition uses ten 3-flats and twenty-four planes.

**Theorem 2.** For q=5,d=5, the minimum among tight irreducible partitions using only planes and 3-flats is 61. Unrestricted sigma_5(6) remains open. (The lower bound for this restricted class holds also in every d>=5 for blocks of codimension 2 and 3.)

The proofs are analytic. An exploratory quotient search found the order-four witness, but the explicit equations and proof below eliminate any dependence on that search.

## 1. A small hole lemma over F4

Call a set residue-compatible if its four plane counts in every parallel plane class of AG(3,4) are congruent modulo 4. A residue-compatible four-point set is a line: each parallel class has counts either 1,1,1,1 or 4,0,0,0, whereas for three noncollinear points a functional can be constant on two and distinct on the third.

A residue-compatible eight-point set either is the disjoint union of two lines, or meets every line in at most two points. If it contains a full line, subtract it and apply the four-point assertion (a line itself is residue-compatible). Otherwise suppose three points are on a line L. The possible count vectors in a parallel plane class, up to ordering, are (8,0,0,0), (4,4,0,0), (5,1,1,1), (2,2,2,2). In particular no plane contains exactly three points. The five planes through L partition the points outside L, so each must contain exactly one of the other five points. For each of these planes E, all four remaining points lie in a single parallel translate of E. Project along the direction of L. The five outside points project to five distinct points on distinct lines through the image of L. For any one of the five radial lines, the other four points are on a line parallel to it. Two different such four-point subsets have three distinct common points and hence cannot lie on lines with different directions, contradiction.

## 2. At most twelve 3-flats

The previous manuscript's direction clique and quotient lemma applies: in AG(5,4) the directions of disjoint 3-flats either all contain a common 2-space J or all lie in a hyperplane W. In the latter case each W-slice contains at most three 3-flats, so there are at most twelve.

If there are A>=13, therefore, use common J and quotient by it. The excluded 3-flats project to disjoint full lines; the hole set H has 4(16-A)<=12 points and is residue-compatible. No projected block can be a plane. If all residual blocks project to points, each hole fiber is closed and hence one whole plane block, contradicting tightness. Therefore H contains a projected line L. Remove it. The remainder is empty, a full line, or an eight-point set as in Section 1. If H is the union of at most three disjoint lines, any line in H is one of them since a different line meets them in at most three points. If the eight-point remainder meets every line in at most two points, L is the only full line in H (a different line meets L in at most one point). Either way the full preimage of L is a proper closed 3-flat, which is not an original 3-flat. Irreducibility is contradicted. If H is empty tightness fails. Thus A<=12.

## 3. The lower bound 34

Write A,B,C,S for the numbers of 3-flats, planes, lines and points. Hyperplane blocks are impossible (previous manuscript). The volume identity is 64A+16B+4C+S=1024. Set T=(4C+S)/16; then R=A+B+C+S=64-3A+C+S-T, and C+S>=4T. If R<34, the only possibilities are pure A=11 or 12, or A=12,B=15,C=4,S=0. Indeed A<=10 gives R>=34, A=11 with any tail gives R>=34, and for A=12 a tail with T>=2 also gives R>=34. At T=1, C+S<=6 and 4C+S=16 force C=4,S=0. The pure profiles are excluded by the previous manuscript's all-q bound A<=q(q-1)-2.

It remains to exclude precisely twelve 3-flats, fifteen planes, four lines and no points.

### Common J

H has sixteen points; it cannot be a whole plane, since its full preimage would be a proper closed hyperplane. Therefore each plane block projects to a point (a full fiber) or a line with affine line sections in J. A fiber consisting entirely of tail points would require all four tail lines to be wholly contained in that fiber, a forbidden closed plane. Group projected plane-block lines into components by their affine intersections. Every component has a common line direction K in J, since in each fiber disjoint affine lines must be parallel. At any active fiber the deficit is four minus the sum of plane weights, in units of four points. Its sum over each component is divisible by four: each projected line contributes its weight at four points. Total deficit is four (the sixteen tail points).

In a fiber, the number of nonvertical tail-line points is divisible by four, since other sections contribute multiples of four. If any tail line is nonvertical, all four are nonvertical and have the same projected line L0. On its four points the deficits are one each; all four points belong to the same active component, since the total deficit of any component is a multiple of four. Their tail fibers are thus cosets of one direction K, and the union of the four tail lines is any one of them plus K, a proper closed affine plane. Contradiction.

Otherwise all tail lines are vertical. Each is parallel to the plane sections in its fiber. Exactly one component is deficient, since component deficits are nonnegative multiples of four summing to four. It has at least two distinct projected lines: if it had only one, its full preimage would be closed and consist of multiple blocks. Its support therefore has at least seven points. Any nondeficient component has mass, and hence support, at least ten, by the minimum-component-mass proof in Section II of the previous manuscript: a line of weight c<=2 requires 4(4-c) other weight, so C>=c+4(4-c)>=10. Two components would use at least seventeen holes, exceeding sixteen. There is one component, and all plane blocks, tail lines and large blocks share its K, contradiction to tightness.

### Common W without common J

Every W-slice has three large blocks, leaving one affine 3-space with direction U_t. Let B_T,C_T count transverse planes and transverse tail lines, and B_t,C_t the horizontal counts in slice t. Its omitted coset has 64=4B_T+C_T+16B_t+4C_t points. Thus C_T is zero or four. If C_T=4, B_T is congruent to three modulo four and is positive. If C_T=0, B_T=0 would make every W-slice closed, impossible. A transverse plane has line-section direction contained in every U_t, so the intersection of U_t has dimension at least one, at most one by the absence of common J; call it K. All transverse plane sections have direction K. Each horizontal plane in the unique omitted coset must also contain K, else it intersects a transverse section in that coset. Thus each slice's tail set is K-invariant.

If C_T=4, each slice's four tail points are a K-coset; their union equals one tail line plus K, a proper closed plane. If C_T=0, the C_t have equal residue modulo four and sum to four. Either each C_t=1 and every tail line has direction K (not tight), or all four lines occur in one slice. Their union has sixteen points and is K-invariant. A line not parallel to K projects to a full line in the quotient by K, whose preimage has exactly sixteen points and is therefore the entire tail set, a closed plane. If all are parallel to K, tightness fails. This completes the lower bound.

## 4. The explicit 34-block upper bound

Write F4={0,1,a,b}, where a^2=a+1=b. Addition is characteristic two, b=a+1. Use coordinates (t,x,y,u,v); let J be the (u,v)-space. Four large blocks are the full J-preimages of the following quotient lines, parametrized by t:
  (x,y)=(a,a), (b,a+t), (a+t,b+t), (b+t,b).
Their points in each of t=0,1 are exactly the four-point rectangle {a,b}^2. In t=a their four points form the affine line y=a x+1; in t=b they form y=b x+b (direct substitution of the four t values). In each of these latter two slices add the three large blocks that are J-preimages of the other three parallel lines. There are ten 3-flats.

In each of t=0,1, let w=v or u respectively. Put A={0,1}. The remaining quotient support is the plane minus {a,b}^2, of size twelve. It is covered twice by the six lines in three groups: y=c for c in A; x=c for c in A; and x+y=c for c in {a,b}. For each projected line put two plane blocks (h in A):
  y=c in A: w=x+h;
  x=c in A: w=y+a+h;
  x+y=c in {a,b}: w=x+a+h.
The other J coordinate is free. At a quotient point with x,y both in A the first group gives the two w-values in A and the second gives {a,b}; with x high and y low the first gives high and the third low; with x low and y high the second gives low and the third high. Therefore these twenty-four plane blocks cover exactly the remaining points without overlap. Every equation is F4-affine. Tightness follows from two different transverse quotient directions (common direction lies in J) and the two different fiber directions w=0 in the marked slices.

For irreducibility, take a closed flat F. If its direction contains J, write it as the full inverse image of a quotient flat Q. If Q meets a marked support, closure under the lifted blocks forces entire projected lines, and then all six lines of that support because their intersection graph is the connected complete tripartite graph K_(2,2,2). Their affine span is the marked slice; a transverse large block meeting that slice forces Q to be the entire quotient, so F is not proper. If Q avoids both supports, a transverse quotient plane would meet a marked slice in a full line, but {a,b}^2 contains no full F4-affine line. Indeed differences of its points have both coordinates in {0,1}, and multiplying a nonzero such difference by a leaves that difference set. A horizontal quotient plane in an unmarked slice is pierced by the transverse large lines and not closed. A quotient line or point avoiding the supports meets a large-block projection; closure forces the whole projection, hence Q is that line and F is a single 3-flat (a quotient point cannot be closed).

If the direction of F does not contain J, it cannot contain a large block. A block in each marked slice would give both independent fiber directions, spanning J, impossible. Hence F lies in one marked slice and projects into its support. Every included plane projects to a line, and the support is not the whole plane, so the projection of F has dimension one. Two distinct included planes would project to the same line and span its full 3-dimensional preimage, whose direction contains J. Therefore F is a single plane. All proper closed flats are blocks.

## 5. The restricted order-five result (61 blocks)

Suppose q=5,d>=5 and all blocks have codimension two or three. If A>=17, the W case with no common J is excluded by exactly the argument in the previous manuscript: A>(q-1)^2=16 ensures each W-slice is occupied, every omitted coset must meet a transverse block, and their common section direction K has dimension d-4>0 and belongs to all block directions. Thus there is a common J. H has size at most 5(25-17)=40. If it contains a full plane E, all excluded lines are parallel to E; the other four slices have hole counts divisible by five and at most fifteen holes in total, so one is empty. The full preimage of E is then closed, impossible.

All remaining blocks project to lines or points. The weighted active components of the previous manuscript again have positive integral weights <=4, sum of incident weights five at each point, support size equal to their mass, and at least two components by tightness. If a component has a weight-one line, its mass is at least 1+5(5-1)=21. Otherwise every weight is at least two, so each point has exactly two lines of weights two and three. Each weight-two line meets five distinct weight-three lines, and conversely. Mass is therefore at least 5*2+5*3=25. Thus two components require at least 42 holes, contradicting 40. Consequently A<=16, and R=125-4A>=61. In d=5 the general k=2 construction in the previous manuscript gives precisely 61. This does not exclude partitions using lines or points as well.

## 6. Exact evidence and scope

[Python witness](../certificates/affine5_4_agent31.py), SHA 7e7cb83be3b847d595ee426e24f6fdc3993769b0, checked all 1024 points for affine-flat size, exact disjoint coverage, tightness and every one of the 561 block-pair closed hulls. PASS; 375 pairs already span all, 174 need one extra round, 12 need two.

[Lean certificate](../certificates/Affine54Agent31.lean), SHA 0967a1df85f1a4e2f458d378891fb6ac2420e425, actual Lean 4.36.0-rc2 PASS six declarations: exact membership cover and sizes (ordinary decide, propext only), complete small block-count profile, residue-eight scalar restriction, component-mass and component-gap arithmetic (standard axioms only). No sorry or native compiler axiom. Full geometric arguments above are analytic, including irreducibility; the finite Python check is an independent computational witness.

Theorem 1 improves the general upper 37 to the exact 34. Theorem 2 improves the pure order-five lower 53 to exact 61; the unrestricted tail cases remain an open next target. Neither theorem is a complete solution of the open-ended source Q6, and no new original-problem count is claimed.
