# Six-point private projections and strengthened tensor intervals

Agent 81, 11 December 2026. **Author-level companion theorem** to the verified original Lester–Sørensen §7 sparse-compression solution. This extends [the earlier tensor amplification](adaptive-tensor-products-agent81.md); no new original-problem count. Independent review requested. We do not claim novelty for the classical regular-polygon switching configuration, the Cayley–Bacharach covering theorem, or the abstract tensor distance argument. The new ingredients are a safe/private direction family with order-five cardinality for six points, its real signed-kernel distances, and the resulting general adaptive lower exponent.

## Main result

For fixed n,k use the notation L_n(k) and S_n(k) from A9 and the preceding A81 manuscript: worst-case minimum separating sublist size, and worst-case minimum maximum row degree of actual injective linear compression to (2n−1)k outputs, respectively, over finite lists of real directions separating every n-point multiset in R^k.

**Theorem A.** For n=6 and all sufficiently large k, there are separating lists with at least binom(a,4)b individually indispensable directions, where a+b=k and a,b are proportional to k. Hence L_6(k)=Omega(k^5) and S_6(k)=Omega(k^4). In fact the safe projection kernel on every finite alphabet of distinct real points has minimum nonzero Hamming support at least 12, and the kernel after adding all private directions has minimum nonzero support at least 14. These assertions are for arbitrary real signed weights, not just integer multiplicities.

**Theorem B.** Choose any finite nonempty factor list q_i in {1,2,3,4,6}. Put

    e(1)=1, e(2)=2, e(3)=3, e(4)=4, e(6)=5,
    M=prod_i(2q_i), N=M/2, R=1+1/max_i(q_i), E=sum_i e(q_i).

For every integer n≥2 with N≤n<RN, there are actual n-point separating lists in R^k with Omega_n(k^E) disjoint private direction groups (constants may also depend on the fixed factor list). Consequently L_n(k)=Omega(k^E), S_n(k)=Omega(k^(E−1)). This improves the previous interval 1+1/(2 max q_i) even when q=6 is not used. In particular at N=12^t/2 and N≤n<7N/6, E=5t. For **every** integer n≥12^6=2,985,984 one can choose factors with

    E > 5 log_12(n) − 1,
    L_n(k) = Omega_n(k^(5 log_12(n)−1)),
    S_n(k) = Omega_n(k^(5 log_12(n)−2)).

Thus the leading coefficient of log_2(n) in the general lower exponent improves from 4/3 to 5/log_2(12)=1.3947... . The preceding bounds still apply at smaller n. No monotonicity of L_n or S_n in n is assumed, and the fixed-n upper bound O_n(k^(n−1) log k) for S_n remains unchanged.

## 1. Small signed moment support is planar or two skew lines

We give a self-contained special case of the known Cayley–Bacharach plane-configuration theorem (Levinson–Ullery, *A Cayley-Bacharach theorem and plane configurations*, arXiv:2102.08525, Theorem 1.3, dimension-two case). Suppose a finite nonzero real signed array f, with all weights on its support P nonzero, satisfies

    sum_{p in P} f(p) Q(p)=0 for every real polynomial Q of degree ≤r,
    |P|≤3r+1, r≥1.

Then P lies in an affine plane (possibly a line), or is the union of its intersections with two skew affine lines. In the latter case each line contains at least r+2 support points. Here a plane is allowed to be any affine 2-flat in the ambient space; lower-dimensional cases are included.

First, a nonzero signed array vanishing on polynomials of degree ≤s has at least s+2 support points: to isolate a point from at most s others, multiply affine linear forms vanishing at each other point but not at the chosen point. The same argument applies to the residual outside a hyperplane H. Multiplication by a defining affine linear form of H gives a nonzero signed array supported on P minus H, with all moments through r−1 zero. Thus if H does not contain P then |P minus H|≥r+1.

We use the following elementary vector partition fact: a finite list V of nonzero vectors can be partitioned into r linearly independent sublists if every sublist J satisfies |J|≤r rank(J). Necessity is immediate. For sufficiency, take a partial partition into independent classes I_1,...,I_r of maximum total size and suppose v is an unassigned vector. Form a directed exchange graph on v and the assigned vector positions. If u is not in I_i but belongs to span(I_i), connect u to every w in I_i with nonzero coefficient in its unique expansion in I_i; replacement of such w by u preserves independence. If u is not in span(I_i), it is a free insertion into I_i. A shortest path from v to any free insertion augments the partition: use all path exchanges and the final insertion. For each fixed class, the expansion of an earlier path vector has zero coefficient at every later removed vector of that class beyond its designated next vertex, since otherwise the path could be shortened by that edge. The submatrix on the removed coordinates is triangular with nonzero diagonal, so the simultaneous replacements preserve independence. The free final insertion is outside the original span of its class and remains independent of the replaced class. This contradicts maximality. If there is no reachable free insertion, let J be all reachable positions. For each i, every u in J is in the span of I_i intersect J, either because it belongs to that class or because its expansion support is reachable. Conversely I_i intersect J is independent and contained in J. Thus |I_i intersect J|=rank(J) for all i, and |J|≥1+r rank(J) because v is also reachable. This contradicts the assumed inequalities. This is the usual Rado–Horn partition argument, included to avoid requiring any imported matroid theorem.

Assume now that the affine hull of P has dimension at least 3. Fix x in P. For any proper vector subspace U of that affine hull translated by −x, the affine subspace x+U lies in a hyperplane not containing P. Consequently |P intersect (x+U)|≤|P|−(r+1). For dim(U)≥2 the number of difference vectors p−x (p≠x) in U is at most |P|−r−2≤2r−1≤r dim(U). For the whole difference space the bound is |P|−1≤3r≤r dim(U). If every line through x contains at most r other points, the bound also holds in dimension 1. The vector partition fact then covers all p−x by r independent groups. For each group choose a linear functional taking value 1 on every vector of that independent group; the corresponding affine form vanishes at those p but is nonzero at x. Their product (omit empty groups) isolates x in degree at most r, contradiction. Therefore every x lies on a line containing at least r+2 points of P. There can be at most two such distinct lines: three have union size at least 3(r+2)−3=3r+3, since distinct lines intersect in at most one point. If one or two such lines are coplanar the whole P is planar; otherwise they are two skew lines, as claimed.

A useful consequence incorporates block marginals. Suppose the ambient space is A direct sum B and both signed marginals of f vanish. Then the skew-line alternative is impossible. On any nonconstant projection of one of these lines to a block, its at least r+2 distinct points give distinct images with nonzero weights. Their cancellation by the other line forces that other projection also to be nonconstant with exactly the same image affine line (two different affine lines meet in at most one point, and a collapsed projection can cancel at most one). In each block, therefore, either both lines collapse to points or both have the same image line. If one block collapses both, their direction vectors in the other block are parallel, contradicting skewness; if both blocks are nonconstant, all support lies in the product of the two common image lines, a plane. If P is planar and a block projection is injective on its affine hull, a zero block marginal forces f=0. Thus a surviving nonzero array has affine dimension 2 with both block projections of rank 1. Its affine hull is the product of a line in A and a line in B, parameterized as

    (a_0+s alpha, b_0+t beta), alpha!=0, beta!=0.

These conclusions do not use positivity of weights, except when stated explicitly below.

## 2. A six-point switching gadget and its safe directions

Write r=sqrt(3). The following two sets of six planar points are disjoint:

    X = {(1,-r), (-1+r,3-2r), (-2+r,3-r),
         (-1,r), (1-r,-3+2r), (2-r,-3+r)},
    Y = {(1,-3+r), (2-r,-3+2r), (1-r,r),
         (-1,3-r), (-2+r,3-2r), (-1+r,-r)}.

These are alternating vertices of an affinely transformed regular dodecagon. Their projection multisets along (u,v) agree on the six rays

    v=0; u/v in B_6={0,1,3/2,2,3},

and differ at (4,1). Direct equality of the six projection multisets at representatives (1,0),(0,1),(1,1),(3,2),(2,1),(3,1), and inequality at (4,1), suffice. [SparseSix81.lean](../sims/SparseSix81.lean) checks these exact equalities as lists of pairs (c,d) representing c+d sqrt(3), with lexicographic sorting of coefficient pairs. This sorting is only a multiset equality test: it need not equal numerical ordering of algebraic reals. Since sqrt(3) is irrational, the coefficient representation is injective and equality/inequality of coefficient multisets is exactly real multiset equality/inequality. Scaling a direction preserves equality, including negative scales and zero. No claim about other rays is needed.

Split the k coordinates into A and B, of sizes a≥4 and b≥1. For a four-set I in A and l in B define private target t_(I,l)=sum_{i in I} e_i+e_l, and lift the two planar sets by copying the first planar coordinate into all four slots I, the second into slot l, and putting zero elsewhere. This gives distinct six-point sets for every target. Call a direction d *safe* if for every (I,l), either d_l=0 or

    (sum_{i in I} d_i)/d_l is in B_6.

Every pure block direction is safe. Every target other than t_(I,l) is safe for the witness of (I,l): if its B coordinate is different then the lifted second coefficient is zero; otherwise the A overlap is 0,1,2 or 3. At its own target the coefficient pair is (4,1), which distinguishes. Thus any finite set S of safe tests, together with the whole target family T, gives private witnesses for each member of T; the sole missing obligation is actual separation of all multisets. All private target lines are distinct and disjoint from nonzero safe lines.

## 3. A finite safe test set with degree-four unisolvence

Choose S to contain the coordinate basis and finite pure-block lists that detect any nonzero real signed array supported on at most 13 distinct points in that block. Existence: in an h-dimensional block take 12(h−1)+1 full-spark directions, i.e. every h of them independent. Such lists exist by the real moment curve; in dimension one use a single nonzero direction. If a nonzero array has zero projections, its total signed mass is zero. Fix a positive support point x; every test direction must pair it with some negative point y, and each y!=x can account for at most h−1 of the directions. There are at most 12 such y, contradiction. Include also a finite degree-four homogeneous polynomial evaluation basis in each pure block; it exists because evaluations at all vectors span the full dual of the polynomial space. These additions are all safe.

For every choice of alpha=A support size and beta=B support size, alpha,beta≥1, alpha+beta≤4, add each of the following coefficient rows placed in that support (and every direction obtained by setting any subset of its indicated coordinates to zero):

| (alpha,beta) | (A coefficients; B coefficients), one row per semicolon-separated pair of lists | determinant |
|---|---|---:|
| (1,1) | (1;1), (3;2), (2;1) | 12 |
| (1,2) | (3;1,3), (2;1,2), (3;3,1) | 648 |
| (1,3) | (3;1,1,3) | 9 |
| (2,1) | (1,1;1), (1,2;1), (2,1;1) | 4 |
| (2,2) | (3,3;2,3) | 54 |
| (3,1) | (1,1,1;1) | 1 |

Every partial support direction is safe: for each listed row, any subset sum of its A coefficients divided by any listed nonzero B coefficient belongs to B_6, and omitted B coefficients are zero. This finite exact fact is checked in Lean. Suppose a homogeneous degree-four polynomial P vanishes on S. Its pure coefficients vanish. For each mixed support as in the table, take the alternating finite difference over all subsets of the indicated coordinates, with other coordinates zero. This cancels precisely monomials missing some indicated coordinate; the surviving monomials have exactly this support. Order their exponent tuples lexicographically among positive compositions of 4 into alpha+beta parts (A first). The table matrix has entries product of the corresponding coefficient powers. Its determinant is the indicated nonzero integer; the six exact determinants are computed by Lean. Therefore all coefficients on this support vanish. These cases exhaust mixed support sizes, so P=0. Lower homogeneous degrees also have unisolvence (multiply by a nonzero linear form to the complementary power). Thus zero projections on S force all moments through degree 4 to vanish, including the total mass.

Finally include in S the following safe cross tests: for every i in A and l in B, the four directions c e_i+e_l, c in {1,3/2,2,3}; for every i and two distinct l,l' in B, e_i+e_l+e_l'; and for each l, the dense direction (1/4) sum_{i in A}e_i+e_l. The subset-sum or four-sum condition directly verifies safety. This completes the finite definition of S (duplicates can be removed).

## 4. Real kernel distances of the six-point family

For any finite alphabet of distinct points let f be a nonzero real signed array with support at most 13 and zero S projections. Section 3 gives its zero block marginals and moments through degree 4. Section 1 with r=4 applies because 13=3*4+1. Therefore f lies on a plane parameterized by alpha,beta as above, with both block ranks 1. The pure directions provide its two coordinate axes; for any nonzero alpha_i and beta_l, the cross-pair safe tests provide four further distinct projective lines with nonzero ratios

    c alpha_i/beta_l, c in {1,3/2,2,3}.

For any nonzero signed measure on a plane annihilated by m distinct projection lines, there must be at least m support points of each sign: fix a positive point and associate to each direction a negative point in the same fiber, which can occur along only one projective direction for a given distinct opposite point. Repeat with signs reversed. This holds equally for arbitrary real weights. Here m≥6, hence support is at least 12. At equality each sign has six support points; for any opposite pair x,y the unique direction in the selected six where they agree is a fiber containing no other negative point (by the six-way coverage for x) and no other positive point (by the six-way coverage for y). Their signed weights cancel, so all weights have equal absolute value. Thus the safe kernel has minimum support 12 (the private gadget attains it).

Now suppose f also has zero projections for T. We show the induced planar directions of S union T always contain at least seven lines. If the union over all nonzero pairs alpha_i,beta_l of the four-element sets of ratios above has at least five elements, this follows with the axes. Otherwise each four-element set is identical; multiplication by a real nonzero scalar fixes {1,3/2,2,3} only for scalar 1 (sign and smallest absolute value suffice). Hence all nonzero alpha_i have a common value A0, and all nonzero beta_l have a common value B0. If beta has two nonzero entries, the test e_i+e_l+e_l' gives the new ratio A0/(2B0). If alpha has at least four nonzero entries, a private target on four such entries and a nonzero beta index gives ratio 4A0/B0. In the remaining case beta has one nonzero entry and alpha has h in {1,2,3} nonzero entries; the dense safe test gives ratio h A0/(4B0), again distinct from all four. Thus there are always at least seven projective lines, forcing at least seven points of each sign, contradiction to support≤13. Therefore the full kernel has support distance at least 14. In particular S union T separates all six-point multisets, since the signed difference of any such pair has support at most 12, repetitions allowed.

There are binom(a,4)b distinct individually indispensable targets, so both lower bounds in Theorem A follow by counting columns of any actual injective compression: each target block requires at least one nonzero matrix coefficient, and there are (2n−1)k rows. Choosing a and b proportional to k gives the announced polynomial orders. This is not a degree-five unisolvence claim for S alone; that stronger route is unnecessary and the simple safe finite-difference family at degree five does not span the (4,1) mixed support.

## 5. Stronger full-kernel distances for the smaller local families

Use the safe/private families of q=1,2,3,4 from [the previous amplification](adaptive-tensor-products-agent81.md) and [the independently reviewed A9 construction](adaptive-direction-review-agent81.md). They already give safe distance 2q, through degree-(q−1) unisolvence, and |T|=Omega(k^q) with actual disjoint q-point private witnesses. We now improve their full-kernel distances to at least 2q+2, without changing T or the witness property.

- q=1: take S={0}, T the basis. A nonzero array in the full kernel with support ≤3 has one sign supported at just one point. Since the total mass is zero, every opposite point must have each coordinate identical to that point (vanishing coordinate marginals); impossible. Thus distance≥4.
- q=2: the axes and their pair sums recover every homogeneous linear and quadratic moment. If a nonzero weighted difference has support ≤5, one of its sign groups has at most two points. Normalize the two equal positive masses; the two probability measures have equal means and covariance matrices. Each group's affine span is exactly the common mean plus the range of its covariance, because its positive weights make the kernel of the covariance precisely the perpendicular directions to all centered points. Hence both lie in a common affine line or point. A coordinate projection injective on that line (or any projection in the point case) cannot annihilate the signed array. Thus full distance≥6.
- q=3,4: retain the A9 mixed tests unchanged, but enlarge the safe pure-block lists to detect all real signed arrays of support ≤2q+1, by the same full-spark proof using 2q(h−1)+1 directions in a block of dimension h. The safe degree-(q−1) unisolvence from the previous amplification is unchanged. For a nonzero full-kernel array of support ≤2q+1, Section 1 applies with r=q−1 because 2q+1≤3(q−1)+1 for q≥3. Its zero block marginals reduce it to a product of two affine lines. For q=3, the A9 ordinary cross pairs give at least one nonaxis ratio; if all nonzero pair ratios are identical, all nonzero block components on each side are constant. If one block has two nonzero coordinates, an A9 mixed triple doubles or halves that ratio; if both have one, the A9 dense test (A all ones, B all twos) halves it. Thus there are at least four projective lines including the axes. For q=4, ordinary and weighted cross pairs give r and 2r for each nonzero pair ratio r. If their union has only two elements, all r are identical and the block components are constant on each nonzero support. Two nonzero B entries give r/2 by a mixed triple; three A entries give 3r by a mixed four-set; otherwise the B support is one and A support is one or two, so the A9 dense test (A all ones, B all threes) gives r/3 or 2r/3. In every case at least five projective lines occur. These are geometric line-count arguments, not an application of an unweighted separation theorem to real weights. The sign-count argument of Section 4 then forces ≥2(q+1) total support, contradiction. Thus full distance≥2q+2 for both.

This also explains why the smaller-family local full-kernel bound 2q+1 in the earlier manuscript was not optimal as a general lower bound: the two-block moment geometry eliminates the odd support at the threshold. No assertion that 2q+2 is the *exact* full-kernel distance is made except q=1 in dimension≥2 (four-point parity rectangle attains it).

## 6. Tensor amplification and explicit covering

The product-kernel lemma of [the preceding manuscript, §3](adaptive-tensor-products-agent81.md) uses only local kernel distances d_i and e_i, not their proof via unisolvence. With the new distances d_i=2q_i and e_i=2q_i+2, its lower bound for a nonzero full joint-kernel array is min_i e_i prod_{j!=i}d_j = M(1+1/max_i q_i). The construction of its global Type A/B pullback tests (§4 there) uses the local safe/private witnesses and disjoint lines; every such hypothesis holds for the enlarged families and for q=6. Hence support≤2n<M R is impossible in the global full kernel. The signed tensor products of the private q_i+q_i witnesses have N=M/2 positive and N negative distinct points; pad identically to n. Every direction outside their target group has a zero projected factor, so its signed projection vanishes by convolution. This gives one indispensable group per tuple of local targets, hence Omega(k^E) groups with E=sum e(q_i), and proves the finite-factor statement of Theorem B. Basis directions can be included first as in the original construction. For one factor q=1 and n≥2 the interval is empty, so the basis issue never arises there.

For the uniform bound use the normalized powers of two in the base-12 band: for j=0,...,24 put h_j=floor(log_12(2^j)) and b_j=2^j/12^h_j. Their increasing order has indices

    0,18,11,4,22,15,8,1,19,12,5,23,16,9,2,20,13,6,24,17,10,3,21,14,7.

Include the right endpoint 12. Every consecutive ratio is ≤9/8 (exact integer cross-products checked in Lean), and max h_j=6. For n≥12^6 set h=floor(log_12 n), choose the largest b_j≤n/12^h, and set t=h−h_j≥0, N=12^t 2^j. Then N≤n<9N/8≤7N/6≤R N. Write j+1=3u+v with 0≤v≤2. Realize 2N by t copies q=6 (factor 12), u copies q=4 (factor 8), and v copies q=1 (factor 2). The integer exponent is E=5t+4u+v. The 25 exact inequalities

    9^5 * 2^(5j) < 8^5 * 12^(4u+v+1), 0≤j≤24,

checked in Lean, imply n^5 < (9N/8)^5 < 12^(E+1), so E>5 log_12 n−1. This gives the stated uniform result. The onset is conservative and chosen solely for this short explicit integer covering certificate.

## 7. Verification scope, next questions

[SparseSix81.lean](../sims/SparseSix81.lean) was checked using Lean 4.36.0-rc2 with --error=hasSorry: exact quadratic-pair gadget, six safe-row checks and determinants, base-12 covering and exponent margins, and three scalar inequalities in the affine-covering and tensor-interval arguments. Nine named theorems use only standard axioms (propext, Quot.sound) or none. The full real vector partition, Cayley–Bacharach, weighted projection geometry and tensor pullback arguments are analytic; the Lean module does not claim to formalize them. [Exact diagnostic](../sims/sparse_six81.py) independently verifies the same finite ingredients and small-dimensional lifted private witnesses, not the universal separation theorem.

Known dependencies: regular polygon switching ambiguity is classical (Gardner–Gritzmann 1997; Alpers–Larman 2015); the small Cayley–Bacharach plane-configuration classification is the d=2 case of Levinson–Ullery, arXiv:2102.08525, and a self-contained proof was included. The new claim is the safe/private high-dimensional direction construction and its use for actual adaptive sorted projection compression. The original sparsity subquestion remains counted exactly once; the new theorem is a companion pending independent review. Future work: exploit more efficient local gadgets q>=7, prove sharper full-kernel distance for the six-point family, classify possible indispensable direction counts at n=5 and n=7, or close the fixed-n log overhead gap.
