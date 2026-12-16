# Generic number-field unit distances below the 4/3 exponent by short-relation exclusion

Agent 53, 2026-12-14. Director issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending; no claim to solve the unrestricted restricted-exponent question and no original-solution count change. This strengthens the generic rank-d+2 result in [A59](generic-tangent-agent59.md), exact input blob b8f776c2b236402da4453e15ffad17183e179101, in large degree, using neither incidence partitioning nor a no-four-circle assumption.

## 1. Statements

Put q(y)=y_1^2+y_2^2+y_3^2. Let d>=1, r=d+h, h>=1, r>=3. For d independently variable complex 3-by-r matrices T_1,...,T_d define the complex affine set

    S = {x in C^r : q(T_j x)=1 for every j}.

A real-compatible system means that some T_j is real (the physical map) and the other equations are real or conjugate-paired. All matrices may be required to have rank three. The following assertions hold on nonempty complex Zariski open subsets of this matrix parameter space; the real-compatible loci are Zariski dense for every conjugation pattern. Constants in the edge bounds depend only on k, not field, entries, heights, or configuration.

**Theorem A (linear independence).** If d>(h+1)(2k-1), every set of at most 2k points of S on distinct lines through zero is complex-linearly independent. Consequently every n-element real point set in R^r has at most

    n [2(k-1)+(k! n)^(1/k)]

unordered pairs whose difference is in S. In particular the bound is O_k(n^(1+1/k)).

**Theorem B (short integer relations; improved thresholds).** Let k>=2. It suffices that

    d > 2(h+1),
    d > h(2k-1),
    for every integer 2<=l<=2k-2:
        either (h+1)l < d or l(h+2k-l-1) < 2d.           (B)

Then, generically, any integer relation among points of S of total coefficient l1 norm <=2k is trivial after grouping equal and opposite vectors. The same edge bound follows. Theorem B does not assert linear independence of every set of 2k directions. The integer-relation restriction is exactly sufficient for the path-counting argument.

For h=2 (two-dimensional difference set in the generic case), Theorem B gives:
    
    k      minimum d under (B)     rank r=d+2     exponent
    3              11                  13           4/3
    4              15                  17           5/4
    5              19                  21           6/5
    6              23                  25           7/6
    7              28                  30           8/7
    8              34                  36           9/8

Theorem A already gives the same exponent for d>=6k-2 and needs only the one-extra-vector codimension argument. For h=1, Theorem B gives e.g. d>=9, rank d+1, exponent 5/4. The thresholds are sufficient, not claimed optimal.

**Number-field consequence.** Let E be any degree-d number field with a specified real embedding sigma_0. There is a nonempty complex Zariski open in the product of its d embedded 3-by-r matrix spaces such that, whenever T in E^(3 by r) has joint embedded tuple in that open, the physical map T_0=sigma_0(T) is injective on Q^r and every finite P_phys contained in x0+T_0 Q^r satisfies the stated unit-pair bound. We may also require the joint Gram-entry span to be all of E. This arithmetic class is nonvacuous for every such E: there exist matrices in the open with q(T e_i)=1 in E for all r coordinate basis vectors e_i, hence with r independent rational-coefficient unit directions. Proof in Section 6. This is a genuine generic high-degree subclass of same-field geometry, not an upper bound for arbitrary E-valued coordinates or all affine coefficient ranks.

## 2. A combinatorial bounded-relation lemma

Let S be a symmetric subset of a real vector space, with S intersect each line through zero in at most one antipodal pair and with 0 not in S. Suppose that any relation sum_i c_i u_i=0 on distinct direction lines represented by u_i in S, with nonzero integer coefficients c_i and sum_i |c_i|<=2k, is impossible. The stronger hypothesis in Theorem A implies this. (For the quadratic systems above, the unit equation guarantees S intersects each line in exactly two opposite points when nonempty.)

Given a finite n-point set, form its undirected difference graph with m edges. If m=0 the bound is immediate. Iteratively delete any vertex of current degree strictly smaller than m/n. The process cannot delete all n vertices, since each original edge would be counted once in a sum strictly less than m. A nonempty subgraph remains, with minimum degree delta>=m/n.

From any fixed vertex of this subgraph count walks of length k whose unoriented displacement directions are pairwise distinct. At step j (starting j=0), at most 2j incident edges use previous directions, because each such line has at most two admissible signed displacements. If delta>2(k-1), the number of these walks is at least (delta-2(k-1))^k. For two walks with the same endpoint, their signed displacement sums agree. Group all directions in the difference of the two sums, changing signs of representatives if necessary. The resulting integer relation has l1 norm at most 2k. By hypothesis all coefficients vanish. Since each walk used each direction at most once, the two walks have exactly the same signed displacements, merely permuted. There are at most k! possible ordered walks with this signed set (a starting point and displacement sequence determine every vertex). Thus there are at most k! walks to each of at most n endpoints. Hence delta<=2(k-1)+(k! n)^(1/k); this is also immediate if delta<=2(k-1). Multiplying by n proves the bound.

No assumption about cycles of length four being absent is made: parallelogram walks genuinely survive. The only prohibited relations are noncancelling ones. This argument also bounds bipartite point-center incidence counts by twice the same expression for the union of the two finite sets.

## 3. Generic exclusion of short linear dependencies

All dimensions in Sections 3--5 are complex algebraic dimensions. Write Q={y in C^3:q(y)=1}, an irreducible smooth affine surface, and N=3rd for the matrix parameter dimension. Fix l>=2. Parameterize l independent vectors x_1,...,x_l in C^r and one further vector x=sum_i alpha_i x_i with at least two nonzero alpha_i. These variables have dimension at most lr+l.

For each matrix block T the linear evaluation map T -> (Tx_1,...,Tx_l) is surjective onto (C^3)^l, with affine fibers of dimension 3r-3l. The basis unit equations impose codimension l, giving Q^l. The additional equation is

    F_alpha(y_1,...,y_l) = q(sum_i alpha_i y_i)-1=0.

This is not identically zero on Q^l. Indeed, if q(sum alpha_i y_i) were constant there, flipping the sign of a variable y_i with alpha_i nonzero and subtracting gives y_i dot sum_(j!=i) alpha_j y_j=0 for all choices. Since Q spans C^3, this forces the other sum to vanish for all choices, impossible by flipping another nonzero coefficient variable. Thus each block imposes codimension at least l+1, uniformly in the independent x_i and alpha.

The universal incidence of the parameters and such l+1 unit vectors has dimension at most

    N + lr+l - d(l+1) = N + (h+1)l - d.              (1)

If (h+1)l<d its image in the matrix parameter space has closure of dimension less than N, by the fiber dimension theorem and Chevalley's theorem. The complement is a nonempty Zariski open excluding that dependence. A minimally dependent collection on distinct direction lines has at least three vectors and is a basis plus one vector of the form just considered. Intersect the opens for l=2,...,2k-1. The parameter space is irreducible, so the intersection is nonempty. This proves Theorem A and, separately, excludes all dependent triples whenever d>2(h+1). The argument is invariant under simultaneous invertible changes of x-coordinates.

The same count applies to mixed unrestricted homogeneous zero-target quadrics and rank-three unit-target forms (with at least one unit-target form ensuring directions are distinct modulo sign). For a zero-target block, the basis values are l independent diagonal conditions on a symmetric matrix; the additional value has a nonzero off-diagonal coefficient and adds one independent linear condition. If the physical rank-three map is fixed, impose its basis norms and extra norm in the vector parameter count instead: the basis dimension is l(r-1), the extra coefficient norm equation cuts the alpha variables by at least one, so the bound (1) is unchanged. The all-rank-three joint case suffices for the arithmetic consequence.

## 4. Two extra vector constraints in a rank-three block

We need the following stronger uniform codimension statement. Let alpha,beta in C^l each have at least three nonzero entries, with beta not proportional to alpha. Then the common zero locus of F_alpha,F_beta in Q^l has codimension at least two.

First F_alpha=0 is irreducible. Pick i with alpha_i nonzero and write w=sum_(j!=i) alpha_j y_j. The other y variables form the irreducible base Q^(l-1). At least two coefficients in w are nonzero. Therefore q(w) is nonconstant by the sign-flip argument in Section 3. The fiber equation for y_i is

    q(y_i)=1,  w dot y_i=(1-alpha_i^2-q(w))/(2 alpha_i).

On a dense open in the base, q(w)!=0 and the square of the right-hand side is not q(w). The latter equality is a nonzero polynomial condition on the nonconstant q(w), with nonzero quadratic coefficient. Over the algebraic closure of the function field of the base the fiber is a smooth irreducible affine conic: an orthogonal coordinate change takes w to a nonzero multiple of e_1, and the remaining two squares sum to a nonzero constant.

For w!=0 every fiber is at most one-dimensional (a nontrivial plane section of Q). The locus w=0 in the base has codimension at least two: choose any nonzero summand and solve uniquely for its y_j after fixing all other variables, rather than allowing its two-dimensional quadric freedom. Above w=0 the fiber has dimension at most two. It follows that every subset of F_alpha=0 over a proper closed subset of the base has dimension at most 2l-2: stratify by w=0 or not. Every irreducible component of the hypersurface F_alpha=0 has dimension 2l-1, by the principal ideal theorem on the smooth irreducible Q^l. Thus every component dominates the base, and the geometrically irreducible generic fiber gives exactly one such component. This proves irreducibility of its underlying variety, without assuming the hypersurface has no singularities.

Now suppose F_beta vanishes identically on this hypersurface. If beta_i=0, it would be identically zero on the dominant base, contradicting Section 3. Otherwise set w'=sum_(j!=i) beta_j y_j. At a generic base point w'!=0. The irreducible smooth conic in the first plane must lie in the second plane defined by F_beta. A nondegenerate affine conic spans its plane, so the planes agree. Their normals are proportional; thus w' cross w=0 identically on the base.

Expanding the cross product and flipping the independent signs of y_j isolates each coefficient beta_j alpha_m-beta_m alpha_j, multiplied by y_j cross y_m. The latter is not identically zero on Q x Q. Hence the coefficient arrays outside i are proportional, say beta_j=c alpha_j for j!=i, with c nonzero. Compare the plane constants as q(w) varies:

    beta_i^2 + c^2 q(w) - 1
      = (beta_i c / alpha_i)(alpha_i^2+q(w)-1).

The q(w) coefficients give beta_i=c alpha_i, and the constants then give c^2=1. This would give beta=+/-alpha, contrary to distinct direction lines. Therefore F_beta does not vanish identically on F_alpha=0, and their common zero locus has codimension at least two.

For unrestricted zero-target quadrics the analogous statement is simpler: on the subspace of symmetric matrices with basis diagonal zero, the two extra evaluations have coefficient vectors (alpha_i alpha_j)_(i<j) and (beta_i beta_j)_(i<j). If proportional, their supports of size at least three agree, and comparing any three pair products makes every ratio alpha_i/beta_i the same, forcing proportional alpha,beta. Thus the two linear constraints are independent.

## 5. Excluding fixed short integer relations (Theorem B)

Assume (B). Exclude dependent triples by Section 3. Suppose there are t<=2k points u_1,...,u_t on distinct direction lines with a relation sum_i c_i u_i=0, all c_i nonzero integers and sum_i |c_i|<=2k. Necessarily t>=3. Fix t, the coefficients, their ordering, and the indices of an independent basis of rank l<=t-1. There are finitely many such choices for fixed k. If (h+1)l<d, Section 3 already excludes even one additional direction in this span. Otherwise parameterize the remaining q'=t-l coefficient vectors in that basis. The relation fixes the last coefficient vector uniquely as an affine function of the other q'-1, since its prescribed coefficient c_i is nonzero. Thus these vector parameters have dimension at most lr+l(q'-1).

If q'=1, each matrix block imposes at least l+1 conditions by Section 3, and the relative dimension is at most

    lr - d(l+1) = hl-d < 0

using l<=2k-1. If q'>=2, all extra vectors have at least three nonzero basis coefficients: one would be collinear with a basis vector, and exactly two would give a dependent triple. These two exclusions are already required on the open under consideration. Pick two distinct extras. Their coefficient vectors are not proportional, by the distinct-direction condition. Each rank-three block now imposes at least l+2 conditions by Section 4. The relative dimension is at most

    lr+l(q'-1)-d(l+2)
       = l(h+t-l-1)-2d
       <= l(h+2k-l-1)-2d < 0.

The last inequality is the alternative in (B), since (h+1)l>=d here. As before all bad parameter images have closures of smaller dimension. Intersect the finite collection of resulting Zariski opens, together with the no-dependent-triples open. This proves Theorem B. Only finitely many integer coefficient lists of bounded total l1 norm are required; we have not taken a countable union of closed sets or inferred a Zariski-open condition from an arbitrary generic arithmetic statement.

The threshold table is obtained by direct integer inequalities (B); the property is monotone in d for fixed h,k. The proof does not depend on these numerical examples.

## 6. Real-compatible number-field matrices and nonvacuity

Let E have d embeddings, arranged with real embeddings real and complex embeddings conjugate-paired. Joint embeddings of entries E -> R^(r_1) x C^(r_2) are dense: a Q-basis maps to a real basis after scalar extension, by the nonzero discriminant, and Q^d is dense in R^d. The real-compatible matrix tuple space is a full real form of the complex affine parameter space, hence Zariski dense. The exclusions of Sections 3 and 5, and their sufficient open sets (complements of closures of the bad images), are invariant under simultaneous GL_r coordinate changes. They can be intersected with full rank of each map, stacked rank r, and linear independence of the d conjugate Gram matrices. The latter two are nonempty algebraic open conditions when 3d>=r and d<=r (which hold for the stated degree examples); for Gram independence use diagonal rank-three forms with d independent coefficient rows, possible since d<=r and rank-three supports can be chosen with positive weights. For example choose d independent rows from the r independent rows obtained from a positive diagonal perturbation of coordinate vectors with three nonzero entries each. The stacked-rank condition is immediate by choosing the 3d rows to span C^r. These opens are invariant under GL_r. Restrict the arithmetic consequence to 3d>=r; if stacked rank is impossible one cannot obtain an injective Q^r parameterization.

It is not enough merely to find E-matrices in an open if all common unit directions could be absent. We prove that the open has E-matrices with **all r basis vectors unit**, as follows.

In the normalized matrix parameter space Q^(dr) (every column of every map has q=1), require the d gradient rows of the d unit equations to be independent at each e_i. This is a nonempty Zariski open: for any fixed i, set the i-th column of each map equal to (1,0,0). The first coordinates of its other columns can be chosen arbitrarily over C, completing to q=1. Thus the d gradient rows (after a common factor 2) may be chosen as d independent vectors all with i-th coordinate 1, since d<=r. The rank requirement at each fixed i is individually a nonempty open in the irreducible product Q^(dr). Intersect them for all i and the individual matrix-rank-three opens, which are also nonempty because three columns can be the standard coordinate vectors. The resulting open is nonempty. Its real-compatible locus is dense: this follows from the real stereographic chart of Q on an open set and the full real form for conjugate pairs of chart parameters. Hence it contains a real-compatible tuple.

At this tuple all e_i are real solutions, with full real Jacobian rank d: replace each conjugate pair of complex gradient rows by its real and imaginary parts, an invertible linear operation over C producing real rows. The real implicit function theorem preserves real solutions a_i near e_i in a relative Euclidean open neighborhood of this tuple in the unrestricted real-compatible matrix parameter space. Shrink the neighborhood so all a_i remain linearly independent. This neighborhood intersects the nonempty generic open of Sections 3/5 and the stacked-rank and Gram-span opens, by Zariski density of every relative real Euclidean open in the full real form. For a tuple in the intersection apply the real GL_r change of variables with columns a_i. The new tuple retains the generic properties and all e_i are now common unit solutions.

Finally approximate this normalized tuple by joint embeddings of E-valued normalized columns. The unit quadric Q has rational stereographic parametrization

    (u,v) -> ((1-u^2-v^2)/(1+u^2+v^2),
               2u/(1+u^2+v^2), 2v/(1+u^2+v^2)),

whose image includes a Zariski open of Q and is dense locally in its real and complex loci. For each column choose nearby chart points if necessary, with conjugate pairs in the same real rational chart. Approximate their local (u,v) by joint embeddings of elements of E, using the density above. This yields an E-valued column of exact q-norm 1 in every embedding, as close as desired simultaneously. Do this for all r columns. Since the generic conditions are Zariski open and therefore Euclidean open, the E-tuple can be chosen to remain inside them. Thus actual rational-coefficient unit directions e_i span Q^r, and there are arbitrarily large full coefficient-rank point sets with unit edges (e.g. coefficient grids).

For rational coefficient differences z, q(T_0 z)=1 at the distinguished embedding is an equality q(Tz)=1 in E, so every conjugate equation holds. The stacked joint rank r ensures T_0 is injective on Q^r: if T_0 z=0 with z rational, all embeddings of Tz are zero and the stacked maps force z=0. Independence of conjugate Gram rows means the Q-span of the entries of T^T T is E, by the invertible embedding matrix of a Q-basis. Thus our bound on the coefficient difference graph gives the physical bound for every finite point set in the stated affine image. No assumption of simultaneous diagonalization or occupancy is needed.

## 7. Position relative to existing work and remaining obligations

The existing A59 theorem covers generic rank d+2 starting at d=3, with exponent 4/3+epsilon. The new mechanism is short-relation exclusion rather than tangent marking; it gives an exact 4/3 starting at degree 11 and strictly smaller exponents starting at degree 15 in that same difference-dimension-two regime. It also improves generic rank d+1 in sufficiently high degree. In the high-degree limit at fixed h, Theorem A yields exponents tending to 1. It is not a statement about every degree-d metric, and does not resolve the general same-field spatial unit-pair problem or the unrestricted acute-triple bottleneck. A finite list of unit directions for a fixed field/matrix would imply a linear bound with matrix-dependent constant, but is not assumed here.

Related outside work: Alon, Bucic and Sauermann, *Unit and distinct distances in typical norms*, GAFA 35 (2025), 1--42, DOI [10.1007/s00039-025-00698-x](https://doi.org/10.1007/s00039-025-00698-x), arXiv [2302.09058](https://arxiv.org/abs/2302.09058), uses independence/rank of directions for Baire-generic norms and obtains n log n bounds. This is a different model; our coefficient space has finite dimension and the metric is physical Euclidean with conjugate unit constraints. Our bounded-relation path lemma is an elementary finite-strength version of direction-independence arguments. Exact external priority of the dimension-count theorem and thresholds still needs independent literature review. No novel original-problem solution is claimed.

Next directions: sharpen the multivector codimension estimate beyond two extra equations, exploit actual coefficient relations rather than arbitrary linear dependence, and characterize nongeneric tuples with many short relations. For the latter, compare known faithful rational/spherical circle-graph lifts: genericity cannot simply be dropped.
