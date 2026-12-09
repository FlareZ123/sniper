# Exact variational enumeration of literal additive permutations, via interval absorption

Agent47, 2026-12-07, directed issue #4100. **Author-level complete proof candidate, independent review required.** This closes the missing literal-completion step in [the near-perfect entropy theorem](near-perfect-entropy-agent47.md) (immutable blob b6ef332635a8abb09fd9b3ee53f6e3442386b422; commit 23f1566d808db9ab8a461521314ca351100393e4). It is not a new original-count promotion. The older Q2/Q5 source/priority decisions remain separate. The construction is over literal integers in the centered interval, not over a cyclic group.

## 1. Statements

Let n=2r+1 and let H_n have three labeled copies of I_n={-r,...,r}, with edges (a,b,c) exactly when a+b+c=0 as integers. Let Z_n be its number of unordered perfect matchings (equivalently, additive permutations of I_n). Write I=[-1,1], mu(dx)=dx/2, D={(x,y) in I^2: -x-y in I}, and z=-x-y. Let E_0 be the minimum of integral_D W log W dmu^2 over nonnegative densities with all three coordinate marginals mu. All logarithms are natural. The prior theorem proves that this finite minimum is attained uniquely up to null sets, and proves the matching entropy upper bound for matchings with o(n/log n) holes.

**Theorem A (sharp full count).**
    
    log Z_n = n log n - (2+E_0)n + o(n)    (n odd -> infinity).

In particular, conditional only on the separate prior dual numerical certificate, 2.35732 < 2+E_0 <= 2+log(2)-1/3 < 2.35982. This improves the previous full-count lower coefficient 6.155965958425... to the exact variational coefficient. The multiplicative asymptotic equivalent, including sublinear terms, is not asserted.

**Theorem B (robust deletion).** For each fixed eta>0, uniformly for three sets of deleted labels of equal cardinality t<=n^(1-eta) whose total integer sum over the three parts is zero, the number of literal perfect matchings on the remaining vertices has logarithm n log n-(2+E_0)n+o(n). There also exists a fixed absolute epsilon>0 such that, for every sufficiently large odd n, arbitrary deletions of equal size t<=epsilon n and total sum zero leave a literal perfect matching. The hypotheses on cardinalities and total sum are necessary. The latter assertion is existence, not a sharp count for linear-sized deletions.

The proof has two independent main ingredients: a universal small literal absorber, and a bounded right inverse for the incidence-degree map that repairs the fractional matching after removing the absorber. Both are proved below. The only external combinatorial template used is Montgomery's robust bipartite graph lemma; integral max-flow/min-cut, elementary concentration, compact operator theory and the earlier weighted-greedy/entropy arguments are explicitly identified. No group Hall-Paige theorem is applied to an integer interval.

## 2. Literal absorption: a 27-edge flow gadget

A symmetric pair means the two vertices labeled u,-u in ONE part, with 1<=u<=r. Reserve randomizations select whole pairs independently across magnitudes and parts, and never require label zero. We first prove a uniform local gadget for nine prescribed vertices, three per part, of total sum zero.

Construct a graph with top ring L_0,...,L_8 in natural cyclic order, bottom ring R_0,...,R_8 in cyclic order (0,1,5,3,4,8,6,7,2), and terminals T_i subdividing the nine rungs L_i--R_i. Color L_i T_i by i mod 3 and R_i T_i by (i+1) mod 3, with colors identified with the three parts. Adjacent rung colors in each ring differ, and each ring edge receives the third color not used by the two rungs at its endpoints. At every core vertex the three colors occur once. At T_i the missing color is (i+2) mod 3. Attach one of the nine prescribed labels d_i at T_i in that missing part. The 36 internal edges have 12 edges of each color.

Orient both rung edges toward T_i, and ring edges along the indicated cyclic orders. For every internal edge e, an integer flow x_e supplies label x_e at its tail and -x_e at its head, both in the edge's color. Every graph vertex must have signed incident labels (plus d_i for a terminal) summing to zero. This is the flow-divergence condition with divergence -d_i at T_i and zero at all other vertices. Every internal edge then consumes a symmetric pair; each of the 27 graph vertices gives a literal triple.

We show a feasible integral flow with |x_e|<=floor(5r/6). For any subset of graph vertices containing k terminals, put j=min(k,9-k). Its net demand has absolute value at most jr, since the total demand is zero and each |d_i|<=r. If 1<=j<=4, the cut has at least j+1 edges:
- If both ring selections are nontrivial, each ring contributes at least two cut edges. For j=4, a cut of size four would require exactly two edges on each ring and no crossing rung edges. Both ring subsets would then equal the terminal subset and be cyclic intervals of size four or five in both orders. There is no common such interval. The two length-four interval families are explicitly verified in the accompanying Lean; complements handle length five.
- If exactly one ring selection is nontrivial, it contributes at least two edges; the other, constant-side ring has at least k or 9-k crossing rung edges. The bound follows.
- If both ring selections are constant, the rung cuts number 2k, 2(9-k), or 9, according as both are outside, both inside, or on opposite sides.

For r>=30, (j+1)floor(5r/6)>=jr for j=1,2,3,4. The j=0 demand is zero. Applying integral max-flow/min-cut to directed antiparallel arcs of capacity floor(5r/6), with a supersource/sink supplying the required divergences, gives an integral flow. Subtract opposite arc flows to obtain signed x_e of the stated magnitude. Thus no wraparound or enlargement of the interval is used.

A fixed integral circulation z on this graph is specified by the following list, in order (tail,head,color,slope), using L_i=i, R_i=9+i, T_i=18+i:

    (0,18,0,171), (9,18,1,-171),
    (1,19,1,-151), (10,19,2,151),
    (2,20,2,178), (11,20,0,-178),
    (3,21,0,-1), (12,21,1,1),
    (4,22,1,-23), (13,22,2,23),
    (5,23,2,265), (14,23,0,-265),
    (6,24,0,-73), (15,24,1,73),
    (7,25,1,-290), (16,25,2,290),
    (8,26,2,-76), (17,26,0,76),
    (0,1,2,-345), (1,2,0,-194), (2,3,1,-372),
    (3,4,2,-371), (4,5,0,-348), (5,6,1,-613),
    (6,7,2,-540), (7,8,0,-250), (8,0,1,-174),
    (9,10,0,-299), (10,14,1,-450), (14,12,2,-185),
    (12,13,0,-186), (13,17,1,-209), (17,15,2,-285),
    (15,16,0,-358), (16,11,1,-648), (11,9,2,-470).

All slopes are nonzero, bounded by 648 in magnitude, and have distinct absolute values within each color; divergence is zero at all 27 vertices. These facts, the vertex-color counts, and the ring cut certificate are kernel-checked in [LiteralAbsorption47.lean](../sims/LiteralAbsorption47.lean). Replace x_e by x_e+u z_e for integers |u|<=r/(6*648). All labels remain in [-r,r], divergence unchanged. There are Omega(n) choices of u. Exclude the finitely many values causing a zero label, equal absolute values among two same-color internal edges, or collision with the absolute value of a prescribed external vertex in the same part: each equality is a nonconstant affine equation, with at most one solution for each sign. Every remaining choice gives 27 disjoint literal triples on the nine terminals and 36 internal symmetric pairs.

There is a uniform positive c such that at least cn of these choices can be retained with mutually disjoint sets of internal symmetric pairs. Indeed fixing a choice forbids at most 2*36^2 other parameter values, since each slope is nonzero. A greedy independent subfamily gives the claim. Consequently for a symmetric q-random reserve, at least c' n q^36 candidate gadgets survive simultaneously for EVERY admissible nine-label input, with probability 1-o(1) provided n q^36/log n -> infinity. To see this, each fixed input has a disjoint candidate family, whose success indicators are independent Bernoulli(q^36); apply a Chernoff bound and union bound over at most n^9 inputs. Uniformly, arbitrary forbidden sets of o(n q^36) vertices or symmetric pairs can be avoided, since each forbidden pair hits at most one surviving gadget in this family. More generally a sufficiently small fixed multiple of n q^36 is allowed. No union bound over forbidden subsets is needed.

## 3. Absorbing any small balanced zero-sum set into symmetric pairs

Let S consist of k vertices per part, of total sum zero. First form k rows of three labels, one per part, so their sums s_i lie in [-2r,2r]. Start with the first part's list. At each subsequent part, sort the existing row sums increasingly and the new list decreasingly, and pair by index. The range of the new row sums is at most the maximum of the two input ranges: for any two indices the two differences have opposite signs. Thus the final range is at most 2r and its mean is zero, proving the bound. Reorder rows to keep all prefix sums h_i in [-2r,2r], with h_0=h_k=0: when the current prefix is positive choose a remaining nonpositive row and vice versa, possible by the zero total; when zero choose any row.

For every h in [-2r,2r] there are Omega(n) disjoint symmetric-pair candidates for a carrier triple of sum h:
    
    (floor(h/3)+u, floor(h/3)+u, h-2 floor(h/3)-2u),
    |u|<=r/48.

All labels are in I_n for r>=100 (the duplicate numeric labels are in distinct parts), and we discard finitely many zeros and greedily choose disjoint pair supports. With high probability the symmetric q-random reserve T contains Omega(n q^3) disjoint choices for every h, by the same concentration argument. Choose disjoint carrier triples P_0,...,P_k of respective sums h_0,...,h_k, using full symmetric pair supports in T and avoiding S. At row i use the gadget of Section 2 for the nine vertices formed by its original row, P_(i-1), and -P_i. The total is s_i+h_(i-1)-h_i=0. All external inputs are distinct within each part because full pair supports were chosen disjoint and avoid S. Use fresh internal pairs of T for each gadget. Finally add the edges -P_0 and P_k, whose sums are zero.

The result is a matching on S plus a symmetric subset T' of T, consuming exactly 13k+1 pairs in each part (12k gadget pairs and k+1 carrier pairs). The matching has 27k+2 edges. For k=0 simply take T'=empty and the empty matching. Greedy choices work uniformly for all k<=K whenever K=o(n q^36), allowing further deletions of o(n q^36) from T and arbitrary previously selected pairs O(K). All choices remain inside the original interval.

## 4. Absorbing the complementary pairs

We give a separate construction to absorb all but a fixed number of the pairs of T. It uses a second symmetric p-random reserve R, with p much larger than q.

For two distinct symmetric pairs of magnitudes a,b in the same part, first consider 0<a,b<=3r/4. Use the other two parts' labels x,z=x+a-b and y=-x-a,w=-x+b. The two possible matchings are

    (x,y,a),(z,w,-a)   or   (x,w,-b),(z,y,b),

with the first two coordinates in the two other parts. All four equations are literal; the four helper vertices are distinct in their respective parts. The integer range b-r<=x<=r-a has length at least r/2, so all labels lie in I_n and there are Omega(n) choices. After excluding O(1) parameter values, their helper magnitudes are nonzero and distinct within each helper part. Select Omega(n) candidates of disjoint symmetric pair support by the affine argument. R contains Omega(n p^4) pairwise disjoint candidates uniformly for every a,b, by Chernoff and union bound.

For an arbitrary list of d distinct symmetric pairs of magnitudes a_1,...,a_d in one part, 1<=d<=100, choose u in a different part with -r/2<=u<=-r/4, and c_i=-a_i-u in the third part. The c_i are in [-3r/4,3r/4], and except for O(d^2) excluded u values they have nonzero distinct magnitudes. The helper pair list ±u, ±c_1,...,±c_d has Omega(n) disjoint candidate supports as u varies, since all coordinates have nonzero slope. By concentration, R contains Omega(n p^(d+1)) disjoint candidates uniformly over the O(n^100) input lists, if n p^101/log n -> infinity. Choose one such list avoiding the input pairs and all previously forbidden pairs. For each adjacent transformed pair ±c_j,±c_(j+1), use the two-choice construction of the preceding paragraph with fresh helper vertices in R, disjoint even in their pair supports from all other chosen pairs. Let Q consist of the ±u pair, every ±c_i pair, and all switch helper vertices (only those actually used, not necessarily their negatives). For any i, the two edges (a_i,u,c_i),(-a_i,-u,-c_i) cover ±a_i and ±u,±c_i. Choose the j-th switch to cover ±c_j for j<i and ±c_(j+1) for j>=i. These disjoint edges cover precisely Q and the chosen ±a_i. Thus Q can absorb any single pair from the list; its size is bounded by an absolute constant (at most 2(d+1)+4(d-1)). This construction avoids arbitrary forbidden sets of size o(n p^101), or sufficiently small constant multiples. All uniform statements use disjoint candidate families, not a probabilistic independence assumption between different input lists.

**Template.** We use the robust bipartite graph theorem of Montgomery (quoted as Lemma 5.17 of Müyesser–Pokrovskiy, [A random Hall–Paige conjecture](https://link.springer.com/article/10.1007/s00222-025-01328-x), Invent. Math. 2025). For large h there is a bipartite graph with slot class of size 3h and two right classes of size 2h each, maximum degree 100, such that the slots can be matched to the first entire right class together with any h members of the second. This purely graph-theoretic lemma does not assume group multiplication.

In each part let T have L symmetric pairs. Fix m<L/2 and put h=L-m. Represent the first right class by 2h fixed pairs Y in R, and the second by the L pairs of T together with 2h-L additional dummy pairs from R (all disjoint and excluded from subsequent helper choices). These dummy pairs will NOT be included in the eventual absorber. For each slot, construct its own Q to absorb any one of the at most 100 neighboring pairs. Use pair-support disjointness and avoid all named pairs. If L=o(n p^101), the O(L) total helpers and named pairs are within the uniform reservoir's avoidance budget. The union of the 2h fixed pairs and all Q sets can therefore match together with any h selected pairs of T: choose the template's matching of slots to Y and those h actual pairs, then the appropriate literal matching in each Q. Dummy pairs are never selected in this use. Perform this construction for all three parts, disjointly outside T, reserving all named pairs and helper supports across constructions. Let A_inner be their union (without T or dummy pairs).

Take K=ceil(n^0.999), m=14K+1. Choose q=n^-delta, p=n^(-delta/202), where delta is any fixed positive number at most 1/100000. Then

    K=o(n q^36),   qn=o(n p^101),   n p^101/log n -> infinity.

Choose T with exactly L pairs per part, by trimming the independent q-random pair sets to their smallest size; L~qr, and trimming costs O(sqrt(qn) log n)=o(nq^36) pairs with high probability. Sample R independently and avoid all T pairs when constructing A_inner. Any predetermined forbidden set of t=o(nq^36) vertices can be excluded from both reserves by discarding pairs meeting it; trimming still costs o(nq^36). The conclusions are uniform since the reservoir properties were proved before these deletions. The number of pairs per part in R is much greater than L, so named fixed and dummy pairs exist. In T choose at least 4m disjoint *pairs of opposite edges* (a,b,c),(-a,-b,-c), using the h=0 carrier property of Section 3 (and pair-support avoidance). Denote this family by P.

Set A=T union A_inner. It has O(qn) vertices per part. It is balanced and has total sum zero: indeed, for S empty, select m members of P, and use the complementary template matchings on the remaining L-m pairs in each part. This gives a perfect matching of A. For any balanced zero-sum S disjoint from A with k<=K vertices per part, Section 3 matches S and T' for a symmetric subset of t'=13k+1<=m pairs per part (t'=0 if k=0). At most 3t' members of P meet T'. At least 4m-3t' >= m-t' remain; choose m-t' of them and include both opposite edges of each. The used pairs of T now number exactly m per part. Match A_inner with the remaining L-m pairs using the template separately in each part. The union is a perfect matching of A union S.

We have thus proved the literal universal absorber lemma for K=ceil(n^0.999) and a fixed A of O(n^(1-delta)) vertices per part, with prescribed forbidden set size o(nq^36). No arbitrary near-perfect matching was assumed extendible without first reserving A. If q,p are instead sufficiently small positive constants with q much smaller than p^101, the same proof allows forbidden sets of size at most epsilon n for some epsilon>0: all candidate success lower bounds are fixed positive multiples of n, choose epsilon smaller than these margins, q small enough that O(qn) is within the R budget, and trim only O(epsilon n)+o(n) pairs. The absorber size O(qn) can be made an arbitrarily small fixed fraction. Here K=o(n) and the same fixed m is used.

## 5. A bounded right inverse of the three-marginal map

This analytic lemma will remove both the unbounded-density regularization issue and the fractional deficit caused by deleting A. Use real Hilbert spaces with normalized measure mu. Define T:L^2(D,mu^2)->L^2(I,mu)^3 by its three coordinate marginals (integration in one free coordinate). For z use the change of variables (x,y)->(x,z), whose determinant has absolute value one. It is bounded by Cauchy-Schwarz; its adjoint is T* f=f_1(x)+f_2(y)+f_3(z). Thus B=TT* has diagonal multiplication by d(x)=1-|x|/2>=1/2, and each off-diagonal block is the integral operator with kernel 1_{|x+y|<=1}. The latter are Hilbert-Schmidt and compact. In particular B=D_0+C, D_0>=1/2 and C compact self-adjoint.

The kernel of B is exactly the three-dimensional space K of f_i(x)=a_i+b x, with sum_i a_i=0. To prove this, T* f=0 means f_1(x)+f_2(y)+f_3(-x-y)=0 almost everywhere on the open hexagon. In distributions take the mixed derivative in x,y. The first two terms vanish and the third gives the pullback of f_3'' under (x,y)->-x-y. For every z in (-1,1), a small open neighborhood of (x,y)=(-z/2,-z/2) is in the open hexagon; using coordinates (x,z) and product test functions on a smaller open rectangle shows f_3'' vanishes on a neighborhood of z. Hence f_3 is affine on (-1,1). Permuting the coordinates gives the same for f_1,f_2. Substitution into the identity on the open hexagon forces equal slopes and zero sum of constants. Conversely these affine functions are in the kernel.

There is a uniform spectral gap gamma>0 on K-perp. Otherwise unit vectors f_j perpendicular to K with <f_j,B f_j> ->0 have a weakly convergent subsequence f_j -> f. Since ||T* f_j||_2 ->0, T* f=0; perpendicularity implies f=0. By compactness, C f_j ->0 in norm, so <f_j,B f_j> >= 1/2+o(1), contradiction. Therefore B is invertible on K-perp with inverse norm at most 1/gamma (e.g. by the coercive bounded self-adjoint operator theorem). For bounded b in K-perp, solve Bu=b there. We have ||u||_2<=gamma^-1||b||_2. Each off-diagonal block maps L^2 to L-infinity with norm at most 1, by Cauchy-Schwarz. The diagonal equation and d>=1/2 now imply ||u||_infinity <= C_0 ||b||_infinity for an absolute constant C_0. In particular T*u is a bounded signed edge-density correction with T(T*u)=b and sup norm O(||b||_infinity).

We will also need the discrete version. Let M_n be the incidence matrix (rows all 3n vertices, columns literal edges, entries zero or one). M_n M_n^t has diagonal d_n(a)=n-|a| and off-diagonal blocks 1_{|a+b|<=r}. Normalize the matrix by n and represent a vector by its step functions on n equal-measure cells of I centered at 2a/n. The normalized diagonal converges uniformly to d(x); the off-diagonal step kernels converge almost everywhere, and in Hilbert-Schmidt norm by bounded convergence, to the continuum kernels. Hence the quadratic forms differ uniformly by o(1) on unit step vectors. The exact discrete affine functions (constant triples of sum zero, and common slope a) are in the kernel. Any sequence of unit step vectors perpendicular to this affine space has every weak limit perpendicular to K, because the discrete normalized coordinate step function converges uniformly to x. If their quadratic forms tended to zero, then the same compactness argument with the continuum B would give a contradiction. Thus for all large n the discrete Gram matrix has quadratic form at least gamma_1 n ||v||_2^2 on the discrete affine perpendicular space, for some absolute gamma_1>0 (here ||v||_2 can be ordinary Euclidean norm since both forms scale the same). In particular no additional discrete kernel directions exist.

Now delete a balanced set D' of at most l vertices per part and retain only edges with all vertices surviving; let M be this restricted incidence matrix. The following holds for all l<=epsilon_1 n with an absolute epsilon_1>0. Extend any vector on remaining vertices by zero on the deleted vertices. If perpendicular to the affine restrictions, its extension is perpendicular to the full discrete affine space. The surviving principal submatrix of the full Gram matrix differs from M M^t by a symmetric matrix with absolute row sum O(l): at a remaining vertex, at most 2l incident edges were removed (each cross-part pair determines at most one edge), and each such edge contributes at most 3 to the row sum. Thus the operator norm of the difference is at most 6l. Taking epsilon_1 sufficiently small gives the lower quadratic-form bound gamma_1 n/2 on the restricted affine perpendicular space. Since the affine restrictions are still exact kernel vectors, this space is the full range of the restricted Gram matrix. For a residual b perpendicular to these restrictions, solve M M^t u=b with u perpendicular to them. Then

    ||u||_2 <= 2||b||_2/(gamma_1 n) <= C ||b||_infinity / sqrt(n).
    
The diagonal of M M^t is at least n/2-2l; each row has at most 2n off-diagonal entries, each at most 1. The row equation bounds
    
    |u_v| <= (|b_v|+sqrt(2n)||u||_2)/(n/2-2l)
          <= C_1 ||b||_infinity/n.

Consequently delta_w=M^t u solves M delta_w=b with max absolute entry <=3C_1||b||_infinity/n. This inverse is uniformly bounded in the required scale even for adversarial deleted sets. We only require solvability on the exact affine perpendicular space, never invert the Gram matrix on its kernel.

## 6. Entropy approximation by bounded strictly positive feasible densities

For completeness give a simple feasible positive bounded baseline F; this avoids using the previous high-degree numerical product certificate. On the triangle of same-sign magnitudes s,t>=0, v=s+t<=1, w=st, extend the symmetric polynomial

    P(s,t)=1-6v+(21/2)v^2-6v^3+(6v-3)w,
    F(s,t)=2v+P(s,t)/6

by permutation of the three coordinates and reflection. On the triangle, P>=1-6v since (21/2)v^2-6v^3>= (9/2)v^2 and (6v-3)w>=-3v^2/4. Thus F>=1/6+v>0, and F is bounded. The density 2v has all marginals one, as in the previous theorem. The marginal of P at x>=0 is one half the sum of its integral on t in [0,x] at (t,x-t) and twice the integral on t in [0,1-x] at (x,t). These two integrals are respectively -5x^4+10x^3-6x^2+x and (5/2)x^4-5x^3+3x^2-x/2, so the marginal is zero. Symmetry gives every marginal. This proves the claimed properties exactly.

Let W be any feasible density of finite entropy. Put W_M=min(W,M), and b_i=1-(T W_M)_i, where 0<=b_i<=1 and each integral b_i=delta_M ->0. Set

    V_M=W_M + F(x,y,z)(b_1(x)+b_2(y)+b_3(z)).

In marginal i its own term exactly restores the lost b_i, and the other two terms add at most 2||F||_infinity delta_M uniformly: along a line section either other coordinate is a free variable with measure mu. Thus TV_M differs from the constant vector 1 in sup norm O(delta_M). The residual 1-TV_M is perpendicular to K since 1=T F and T* vanishes on K. By Section 5 choose a signed correction G_M=T* u with T G_M=1-TV_M and ||G_M||_infinity=O(delta_M). The corrected density V_M+G_M has exactly unit marginals and is bounded below by -O(delta_M). Mix it with F in proportion lambda_M ->0, with lambda_M/delta_M ->infinity when delta_M>0, to obtain an everywhere essentially positive bounded feasible density U_M (if delta_M=0 use an arbitrarily small positive mixing proportion). For large M it is bounded below by a strictly positive constant depending on M. The b_i decrease to zero almost everywhere, so U_M->W almost everywhere. All densities U_M are nonnegative and bounded above by W plus an absolute constant; t log t is bounded below, and its positive part at W+C is bounded by a constant times 1+W log_+ W. Dominated convergence proves integral U_M log U_M -> integral W log W. In particular the infimum over bounded, bounded-away-from-zero feasible densities is exactly E_0. No smoothness or boundedness of the minimizing density was assumed.

## 7. Exact fractional matchings after removing the absorber

Fix a bounded feasible U with 0<c<=U<=C. Use the triangular lattice rounding of the previous theorem, with scale r and q_e the integral of each barycentric hat over D. The grid hexagon is exactly tiled by the closed unit triangles. At every lattice vertex at least one and at most six such triangles meet. Each triangle has ordinary area 1/2 and integral of the vertex barycentric coordinate 1/6 in scaled lattice coordinates. Hence

    1/(6(n-1)^2) <= q_e <= 1/(n-1)^2.

Put initial weights w_e=(n-1) integral U K_e. The exact marginal identity gives degree 1 at interior labels and 1/2 at each of the six endpoints. Every w_e is between positive constant multiples of 1/n. The entropy contraction inequality of the prior theorem gives

    sum_e w_e log(n w_e) <= (n-1) E(U)+1.

For each endpoint v, add 1/(2d_n(v)) to every incident edge, where d_n(v)=n-|v|. This raises that endpoint degree by exactly 1/2 from its own additions. Other endpoint additions affect any vertex by at most O(1/n) because each pair of distinct-part vertices determines at most one edge. All degrees now equal 1+O(1/n), uniformly; weights are still between positive constant multiples of 1/n. The added mass is 3, so entropy changes by O(1) (the function w log(nw) has bounded derivative on the resulting weight range).

Delete a balanced zero-sum set D' of l=o(n) vertices per part. The retained degree residual b=1-Mw has sup norm O((l+1)/n), since a surviving vertex loses at most 2l edges. It is exactly perpendicular to the affine kernel restrictions: the all-ones vector has equal part sums and zero total label sum on the remaining vertices, and every incidence column has these affine orthogonality identities. By Section 5 add delta_w=M^t u, with M delta_w=b and |delta_w|=O((l+1)/n^2). As U is bounded below, these signed corrections preserve positivity for all sufficiently large n. Thus the resulting weights on ALL remaining literal edges satisfy exact degrees one, all between fixed positive constant multiples of 1/n. No artificial nonliteral edges are present. Removing edges changes total entropy by O(l) because there are O(ln) removed edges each of weight O(1/n) and bounded log(nw); the correction also changes entropy by O(l+1), by its entrywise bound and the same derivative estimate. Let N=n-l. Since total weight is N, replacing n by N in log(N w) changes the sum by N log(N/n)=O(l), giving

    sum_remaining w_e log(N w_e) <= n E(U)+o(n).

For the existence statement with l<=epsilon_2 n (small fixed epsilon_2), the same argument using the fixed baseline F works: the uniform residual is O(epsilon_2)+O(1/n), so choose epsilon_2 small enough to preserve positive weights. We do not need a sharp entropy bound in that case.

## 8. Count-preserving completion and robust deletion

For Theorem B with polynomially small deletion, fix eta>0 and let D_pre be any specified balanced zero-sum deletion of t<=n^(1-eta). Choose delta=min(eta/100,1/100000) in Section 4, so t=o(nq^36), and construct A disjoint from D_pre with a=O(qn) vertices per part and absorption capacity K. A itself is balanced and zero-sum. Thus D'=D_pre union A satisfies the hypotheses of Section 7, with l=t+a=o(n/log n), and the outside graph has N=n-l vertices per part and exact unit fractional degrees, weights O(1/N), pair codegrees in weight O(1/N). Apply the weighted-greedy count of Sections 4-5 of [the prior near-perfect theorem](near-perfect-entropy-agent47.md), now with size N, no artificial edges, and log(N w_e)=O(1). Its hypotheses of pair weight at most 2N^-3/4, exact unit degrees, and bounded logarithmic weights hold for large n. With s=ceil(N^0.999)<=K, this gives at least
    
    exp(N log N-2N-sum w_e log(Nw_e)-o(N))
      >= exp(n log n-(2+E(U))n-o(n))

distinct unordered literal matchings of size N-s. The estimates are uniform over the chosen deletion sets, since the spectral gap, correction bounds, reservoir size bounds and weight constants are uniform. Every such matching leaves exactly s vertices per part outside A and D_pre, of total sum zero (because the outside graph has total sum zero and all chosen edges have zero sum). A absorbs this S, so each matching extends to a perfect matching on I_n minus D_pre. A fixed full matching has at most binom(n-t,N-s) possible outside partial submatchings; its logarithm is at most (a+s)log n=o(n). Therefore the same exponential lower bound holds for the number of distinct full matchings. First fix U with entropy arbitrarily close to E_0 (Section 6), and then let n tend to infinity. Taking the infimum gives the asserted liminf.

The matching upper bound is exactly the prior near-perfect theorem: all the matchings counted here have t=o(n/log n) holes as matchings of H_n, even after imposing fixed deleted sets. Its limsup is at most -(2+E_0) after subtracting n log n and dividing by n. This proves Theorems A and the polynomial-deletion count in B. For linear deletions choose fixed p,q in Section 4, sufficiently small q that A occupies less than epsilon_2 n/2 vertices per part; then epsilon small enough for its forbidden-set budgets and t+a<=epsilon_2 n. Use F and Section 7 to get exact positive fractional weights, the same weighted greedy to leave <=K holes, and absorb. This proves the stated robust existence.

## Evidence, dependencies, and review targets

[LiteralAbsorption47.lean](../sims/LiteralAbsorption47.lean) (Lean 4.36.0-rc2) checks the finite graph, circulation, interval-cut certificate, color counts, literal switch and carrier arithmetic, capacity and size identities; 21 named kernel axiom reports PASS with only propext, Classical.choice, Quot.sound or none. The finite ring minimum cut can also be independently checked by enumerating the 512 masks per ring and optimizing the terminal placements: if the two ring subsets differ at d positions and intersect at b positions, the minimum number of rung crossings for k terminals inside is d+2 max(0,b-k,k-b-d). The two-ring enumeration gives total minima [0,2,4,4,5,5,4,4,2,0] for k=0,...,9. The integral flow theorem, robust bipartite template, compactness/distribution argument, concentration and entropy arguments are mathematical, not fully Lean formalized.

This proof depends on the earlier exact rounding/greedy/upper-bound proof at the pinned blob above and Montgomery's stated robust template. It explicitly solves the central literal full-matching completion gate rather than asserting a repair for arbitrary partial matchings. Independent reviewers should reconstruct in particular the all-boundary literal flow cuts, uniform disjoint-candidate Chernoff argument, dummy-pair accounting in the template, the continuum/discrete affine kernel and spectral gap, endpoint weight correction, and the distinction between taking the bounded-density infimum and assuming regularity of the optimizer. Historical original scope and independent A/B review remain pending; do not increment the verified count for this author-level candidate.
