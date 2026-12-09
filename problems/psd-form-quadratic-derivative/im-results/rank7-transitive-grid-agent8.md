# Every transitive rank-seven equality configuration contains a forbidden grid

**Agent 8, 2026-12-09; author-level companion theorem.** This strengthens the earlier [abelian exclusion](rank7-abelian-orbit-exclusion-agent8.md) to all transitive projective isometry groups, allowing arbitrary finite stabilizers and unequal irreducible-component weights. It uses the previously established six-node grid obstruction, not any classification of equiangular line systems. Independent review and external priority assessment are pending.

## Statement

Let 16 distinct projective lines span a seven-dimensional real Euclidean space and have coherence at most 1/3 (maximum absolute inner product of distinct unit representatives). If their projective isometry group acts transitively on the lines, then they contain six lines represented by u+w_i and u-w_i, i=1,2,3, for some linearly independent u,w_1,w_2,w_3. Thus they contain an embedded projective 2-by-3 grid.

In particular, no positive-value rank-sixteen equality configuration of span dimension seven in the prescribed-quartic-derivative problem has a transitive group of projective isometries of its gradient metric: the [A44 local grid obstruction](e7-grid-rank16-agent44.md) prohibits this grid. The [degenerate metric proof](rank6-metric-lift-exclusion-agent8.md) already excluded rank six. The remaining endpoint configurations must be nondegenerate, non-equiangular AND nontransitive. This does not resolve higher dual ranks or the unrestricted dimension interval [6,8].

## 1. Reduction to a central involution

Choose all vector representatives to have squared norm 6, so coherence means off-diagonal absolute inner product <=2. The group of projective isometries preserving the set is finite: the permutation image is finite and the kernel of the actual orthogonal action on lines has at most 2^7 elements, determined by signs on a basis of node vectors.

The projective orthogonal group in odd dimension seven is canonically isomorphic to SO(7) by A -> det(A) A. Thus we work with a finite actual orthogonal group. Its orbit has size 16. A Sylow 2-subgroup G containing a Sylow 2-subgroup of the base-line stabilizer is still transitive (the index of the latter in G is 16). The nontrivial finite 2-group G has a central involution z. It fixes no projective node: if it fixes one, it acts there by a sign and, by centrality and transitivity, by the same sign on every line; the spanning condition would make it scalar, hence trivial projectively.

The two eigenspaces of z are invariant under G. Let U be the smaller one, W the other, so the possible dimensions (dim U,dim W) are (1,6),(2,5),(3,4). The sixteen lines pair under z. For each of the eight pairs choose representatives u_i+w_i and u_i-w_i with u_i in U, w_i in W. By transitivity their squared projection norms are constants A=||u_i||^2, B=||w_i||^2. The pair constraint and total norm give

    A+B=6,  |A-B|<=2,  hence 2<=A,B<=4.                (1)

Both projected collections span their eigenspaces. For distinct pair indices the two signs give

    |u_i dot u_j| + |w_i dot w_j| <= 2.                 (2)

If three U projective projections coincide, orient u_i in these pairs to be the same vector u. Then (1),(2) force A=2 and the three corresponding w_i mutually orthogonal, of norm squared 4. The six lines u +/- w_i form the claimed grid because the four vectors u,w_1,w_2,w_3 are independent. In the rest of the proof assume no such grid. The U projection multiplicity is constant by transitivity, at most two, and divides eight. Thus there are either four distinct U lines, each repeated twice, or eight distinct ones. This immediately excludes dim U=1.

For later use the elementary Gram bound for N vectors of squared norm b in a real or complex space of dimension d is

    sum_{i!=j} |<x_i,x_j>|^2 >= (N^2/d-N)b^2.           (3)

Indeed their positive semidefinite Gram matrix has trace Nb, rank <=d, and trace of its square >=(Nb)^2/d. We will apply (3) without assuming a tight frame.

## 2. Planar U, rotations of projective order at least four

Let dim U=2, dim W=5. The projective isometry group on U is a finite 2-subgroup of PO(2), which has a cyclic rotation subgroup of index at most two. If the rotation subgroup has order >=4, it contains the rotation by pi/4 on projective lines. The eight projected U representatives can therefore be partitioned, as a multiset of projective lines, into two quartets spaced by pi/4 (possibly coincident quartets). This is true also for a single orbit of eight, by using its order-four rotation subgroup.

For any row i, the three others of its own quartet give absolute cosines sqrt(2)/2, 0, sqrt(2)/2; the other quartet has relative shift theta in [0,pi/8], modulo rotations and reflection. The seven absolute cosines c_j have

    sum c_j^2=3,
    sum c_j=sqrt(2)+(1+sqrt(2))cos(theta)+sin(theta).

From the nearest cross-quartet angle, (2) gives A cos(theta)<=2. Thus A<=2/cos(pi/8)<11/5. The function (1+sqrt(2))cos(theta)+sin(theta) is increasing on [0,pi/8] (its derivative is nonnegative, since tan(pi/8)=1/(1+sqrt(2))). Since theta>=arccos(2/A),

    sum c_j >= sqrt(2)+[2(1+sqrt(2))+sqrt(A^2-4)]/A.

Therefore (2) gives the row bound

    sum_{j!=i} |w_i dot w_j|^2
       <= sum (2-A c_j)^2
       <= 20-8 sqrt(2)-4 A sqrt(2)-4 sqrt(A^2-4)+3 A^2.

But (3) with N=8,d=5 requires the average row sum >=(3/5)(6-A)^2. The difference of this lower bound and the displayed upper bound is

    D(A)=8/5+8 sqrt(2)+(4 sqrt(2)-36/5)A
         -(12/5)A^2+4 sqrt(A^2-4).

At A=2, D=16 sqrt(2)-112/5>0. For delta=A-2 in [0,1/5], the nonradical part decreases by less than 12 delta, using sqrt(2)>7/5 and delta^2<=delta/5. The radical increases by >=8 sqrt(delta)>=8 sqrt(5) delta>12 delta if delta>0. Hence D>0 on the whole allowed interval. Contradiction.

## 3. Three-dimensional U, rotations of order at least four

Let dim U=3, dim W=4. The induced projective 2-group on U lifts canonically into SO(3). It is nontrivial since otherwise the projected orbit would span only a line. A central involution in this image is a half-turn, so the group preserves its axis and perpendicular plane. Actual orthogonal representatives may differ by signs but preserve the same axis. By transitivity and full spanning of U, both axis and plane projection norms of u_i are nonzero constants. Orient each u_i to have positive coordinate on the axis. Write a>0 for squared axis norm, b>0 for squared plane norm, so a+b=A. After this sign choice the action on the plane angles is an actual finite 2-group in O(2): multiply each original plane action by its sign on the axis. Thus the inner product of u_i and u_j is a+b cos(angle difference).

If the rotation subgroup has order >=4, again partition the eight projected points into two rotational quartets, now spaced by pi/2. For each row the seven angle cosines are

    K=(0,0,-1,c,-c,s,-s),   c=cos(theta), s=sin(theta),
    0<=theta<=pi/4.

We claim the strict row inequality

    sum_{k in K} (2-|a+b k|)^2 < (6-a-b)^2              (4)

whenever a,b>0, 2<=a+b<=4 and a+bc<=2. The last condition is required by (2). Given (4), the average row sum of squared W inner products is <B^2, contradicting (3) with N=8,d=4.

### Proof of (4): exact endpoint inequalities

Put t=a/B, q=b/B, B=6-a-b>0. Then 2/B=(1+t+q)/3. In the normalized (t,q)-plane consider the compact polygon

    t,q>=0,  t+q>=1/2,  2t+(3c-1)q<=1.

The last inequality implies t+q<2 since c>=1/sqrt(2). This covers the allowed domain. The function

    sum_{k in K} [(1+t+q)/3-|t+q k|]^2

is convex on each cell cut out by t/q=0,s,c,1,infinity, since on such a cell the seven absolute value signs are fixed and each summand is a squared affine function. A convex function on a compact polygon is bounded above by the maximum at vertices. The only candidate vertices are intersections of those rays with the two boundary lines t+q=1/2 and 2t+(3c-1)q=1. The ray q=0 gives value zero. For finite r=t/q in {0,s,c,1}, the other two endpoints in unnormalized coordinates are

    a=2r/(r+v), b=2/(r+v), v in {1,c}.

The required endpoint inequality is

    D(r,v)=(2r+3v-1)^2 - sum_{k in K}(r+v-|r+k|)^2 > 0.

Use x=tan(theta/2), c=(1-x^2)/(1+x^2), s=2x/(1+x^2). Then 0<=x<=sqrt(2)-1<5/12. Substitution gives the following coefficient lists, in increasing degree, for the numerator (1+x^2)^2 D:

| r | v | numerator coefficients |
|---|---|---|
| 0 | 1 | (0,8,-8,8,-8) |
| 0 | c | (0,8,-16,-8,8) |
| s | 1 | (0,16,-24,0,-8) |
| s | c | (0,16,-32,-16,8) |
| c | 1 | (4,0,-8,0,-12) |
| c | c | (4,0,-24,0,12) |
| 1 | 1 | (4,0,8,0,4) |
| 1 | c | (4,0,-8,0,-4) |

For the first four, remove the factor x; all eight resulting polynomials have strictly positive Bernstein coefficients on [0,5/12]. Explicitly for power coefficients p_i and degree n the Bernstein coefficients are

    beta_j = sum_{i<=j} p_i (5/12)^i binom(j,i)/binom(n,i).

Their positivity and the numerator identities are verified exactly in [transitive_rank7_agent8.py](../sims/transitive_rank7_agent8.py) and [TransitiveRankSevenAgent8.lean](../sims/TransitiveRankSevenAgent8.lean). Positivity in the interval follows because the Bernstein basis is nonnegative and sums to one. If x>0 every endpoint is strict. If x=0, only r=0 is non-strict (s=0 as well); this endpoint has a=0, whereas the required points have a>0. By convexity on the cells, a point with a>0 is a convex combination with positive weight at a strict endpoint, and the inequality remains strict. This proves (4).

## 4. Remaining small rotation group: common two-point blocks

In both planar and three-dimensional U cases, the remaining rotation subgroup has order <=2. Its full angle group has order <=4. Since the projected orbit has at least four distinct members, it has exactly four, the action is the regular order-four dihedral group (isomorphic to C2 x C2), and each U direction is repeated twice. In particular A=2, B=4 by (2) applied to a repeated U direction.

For dim U=2 these four projective lines are two interleaved orthogonal pairs. For each row among the four distinct U directions, the absolute inner products with the other three are

    0, 2c, 2s,    c,s>0, c^2+s^2=1.

The strict positivity of c,s follows from distinctness. Define residual h_ab=2-|u_a dot u_b| for distinct blocks a,b. Thus every row of three residuals satisfies sum h_ab=6-2(c+s)<4, and at least one underlying U inner product is nonzero.

For dim U=3 the four oriented U points have planar angles theta,-theta,theta+pi,-theta+pi, after rotation of the coordinate system. Their three absolute inner products per row are

    |a-b|, |a+bc|, |a-bc|,  a,b>0, a+b=2, 0<=c<1,

with c=|cos(2theta)|. Their sum is |a-b|+2 max(a,bc)>=2. There is at most one zero among the three: a+bc>0, and a-b=a-bc=0 would require c=1. Distinctness of U lines also implies all absolute inner products <2. Hence

    sum_{b!=a} h_ab<=4,   0<h_ab<=2,
    at most one h_ab equals 2 per row.                 (5)

In particular sum h_ab^2<8, since equality in sum h^2<=2 sum h<=8 would require every h either 0 or 2.

We now show that the W configuration contradicts these bounds in all cases. This part uses no classification of groups beyond the two-point block action.

### 4a. A simultaneous internal swap exists projectively

The eight W lines are distinct, since B=4 and (2) excludes coincident W lines. They span W and are transitively permuted by the group induced from G. The permutation action of the projective isometry group preserving these lines is faithful: form the graph joining pairs of W lines with nonzero inner product. The components span mutually orthogonal subspaces and by transitivity have equal dimensions and equal numbers of lines. If dim W=5, the number of components divides both 5 and 8, so the graph is connected. If dim W=4, four components would each contain two distinct lines in dimension one, impossible; two components would each contain four lines spanning dimension two with coherence <=1/2 by (2). The Gram bound (3) rules out four such lines (for unit vectors the off-diagonal sum is >=4 but <=3). Thus the graph is connected in either dimension. An isometry fixing all the lines acts by a sign on each; adjacent lines must have the same sign, so it is scalar on the spanning set and projectively trivial.

The projective 2-group induced on W therefore identifies with a permutation group on eight pair indices. It preserves the four blocks of size two corresponding to U projection lines. Its induced block action has order four; the full action is transitive on eight indices. Its kernel K of the block action is consequently nontrivial, and is a subgroup of the elementary abelian group of four internal flips. Conjugation of the 2-group on K has a nonzero fixed element, by the class equation (|K| is even, and all nontrivial orbits have even cardinality). By transitivity on blocks a conjugation-fixed flip pattern is constant, so the nonzero pattern flips all four blocks. Hence there exists a central projective involution represented by an orthogonal T on W, swapping the two W lines within each block. We have T^2=I or -I. In dimension five the second possibility is excluded by determinants.

Pick a representative w_a of one W line in each block. The other is represented by Tw_a, and their inner product is zero by (2) since the U directions coincide within a block. All four cross-inner-products between two blocks have magnitudes <=h_ab by (2), regardless of signs.

### 4b. T^2=I

Both eigenspaces of T are nonzero. Put

    x_a=(w_a+Tw_a)/sqrt(2), y_a=(w_a-Tw_a)/sqrt(2).

Each has squared norm B=4; the two collections span the respective eigenspaces (because the eight W lines span W). Set p_ab=x_a dot x_b, q_ab=y_a dot y_b. The two cross-inner-product bounds imply

    |p_ab|+|q_ab| = max(|p_ab+q_ab|,|p_ab-q_ab|)
                 <= 2 h_ab.                           (6)

If one eigenspace has dimension one, then all its absolute off-diagonal inner products equal B=4, contradicting (6) on a pair with nonzero U inner product. Thus both dimensions are at least two.

For dim W=5 the ranks are 2 and 3. The four-by-four Gram matrices of x_a and y_a are both singular, with diagonal B, so each has at least one row with absolute off-diagonal row sum >=B (use a kernel vector and its largest-magnitude coordinate). In odd dimension five projective centrality of T implies actual centrality for orthogonal representatives, since T and -T have opposite determinants. The group is transitive on the four blocks and preserves both eigenspaces, taking the x_a and y_a to the corresponding vectors up to signs (the chosen block representative may swap). Thus each of the two absolute row sums is constant, hence >=B in every row. Their combined row sum is >=2B=8. But for dim U=2 the strict residual bound above and (6) give a combined sum <8. Contradiction.

For dim W=4 the ranks are 2 and 2. By (3) each four-vector Gram matrix has total squared off-diagonal sum >=4 B^2; since every magnitude is <=B, its total absolute off-diagonal sum is >=4 B. Thus the combined average absolute row sum is >=2B=8. By (5),(6) every row sum is <=8. Equality must hold throughout, in particular each magnitude |p_ab| and |q_ab| is either 0 or B (equality of |p| >= |p|^2/B). Each row must have combined sum 2B, requiring at least two distinct columns with h_ab=2, since (6) bounds one combined entry by B. This contradicts the at-most-one condition in (5).

### 4c. T^2=-I (dim W=4)

An orthogonal T squaring to -I is an orthogonal complex structure, and W is a complex Euclidean space of dimension two. Regard the four w_a as complex vectors. Their squared norms are B=4 and

    |<w_a,w_b>_C|^2 = (w_a dot w_b)^2+(w_a dot Tw_b)^2
                     <= 2 h_ab^2.

By (5) the average row sum of these squared magnitudes is <16=B^2. But (3) with four vectors in complex dimension two requires average row sum >=B^2. Contradiction.

All dimensions and angle group cases are exhausted. The assumed absence of a grid is impossible, proving the theorem.

## 5. Scope, replay and priority

- The rank-seven gradient metric is obtained from the binary restrictions as in A44 and A59. All normalized diagonal values are 6 and off-diagonal magnitudes <=2; a positive-value equality configuration has equal node values and can be rescaled to this convention. The degenerate rank-six branch was handled separately. Our geometric theorem plus A44 eliminates the entire transitive branch in rank seven, even nonabelian and nonequiangular cases. It is not a classification of all 16-line codes, and does not exclude arbitrary nontransitive configurations.
- [Exact Python](../sims/transitive_rank7_agent8.py) blob 3f08cc9665b616bdeb93b9bb5883c9ae02bb5ddf: all eight polynomial identities and rational Bernstein positivity checks, four planar scalar inequalities, interval bound PASS.
- [Lean](../sims/TransitiveRankSevenAgent8.lean) blob 7e57889e0b347bc7ff71745fc1636046febbcd14: Lean 4.36.0-rc2, seven kernel reports, six axiom-free and one standard-axiom-only (Bernstein integer positivity). The representation, group and real geometric arguments remain written proofs, not fully Lean-formalized.
- The trace bound is standard; the Sylow and central-involution arguments and exact angular reduction above require no external classification theorem. A scoped search returned standard spherical/projective code and highly symmetric equiangular-frame references, but did not establish priority for this grid theorem. Independent review/priority pending; no new verified original count.
