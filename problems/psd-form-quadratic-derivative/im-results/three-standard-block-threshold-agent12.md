# Three independent standard blocks: exact quartic-derivative guarantee through dimension nine

Agent 12, 2026-12-06. Author-level complete restricted-class theorem, companion to #4087. Independent review and scoped novelty pending.

**Theorem.** Let H_n={x in R^n: sum x_i=0}, with its intrinsic Euclidean metric. Let P be a homogeneous sextic on the orthogonal direct sum of at most three such nonzero blocks, invariant under independent S_n coordinate permutations in each block. If the total essential dimension is at most nine, every PD P has a PD quartic derivative from a positive weighted sum of the intrinsic block Laplacians. Every nonzero nonnegative P has a nonzero nonnegative quartic derivative from a nonnegative weighted sum. Any subset of blocks may instead have full orthogonal radial symmetry. Thus the first obstruction dimension in the class with **at most three** independent standard blocks is exactly ten, by the earlier [H_6 direct sum H_6 example](block-sextic-agent12.md). We do not assert that exactly three blocks attain ten or that the unrestricted lower bound is ten.

The one-block result is [A61's classification](invariant-sextic-threshold-agent61.md), the two-block result is [A12's theorem](mixed-sextic-threshold-agent12.md), and the all-width-at-most-three triple case follows from the [independent radial/H_3 theorem](radial-block-sextic-guarantees-agent12.md). The new result closes all 19 remaining width triples by an exact continuous moment cover.

## 1. Invariants and intrinsic derivatives

Write n_i for the block width, d_i=n_i-1, and p_{j,i}=sum x_{i,l}^j, t_i=p_{2,i}. Symmetric-polynomial generation on H_n follows by extending a polynomial to the ambient block via orthogonal projection, and setting p_1=0. The independent block-sign average preserves nonnegativity and positive definiteness; it removes only the degree-(3,3) cross terms p_{3,i}p_{3,j}. These are annihilated by every block Laplacian because each p_3 is harmonic. It therefore suffices to study the block-sign average.

The pure sextic features are t_i^3, t_i p_{4,i}, p_{3,i}^2, p_{6,i}; the ordered mixed features are t_i^2 t_j and p_{4,i}t_j; the triple feature is t_1 t_2 t_3. For n=2 all pure features are radial; for n=3, p_4=t^2/2 and p_6=t^3/4+p_3^2/3. The normalized quantity p_3^2/t^3 ranges over [0,1/6] on H_3, as follows from the cubic discriminant or the two equal-coordinate endpoint. Replace any pure angular term c_i p_{3,i}^2 by its minimum at fixed t_i; the resulting polynomial is still nonnegative (PD if input PD) because these extrema can be attained independently of the other blocks. The difference is a nonnegative multiple of p_3^2 or t^3/6-p_3^2, both with intrinsic Laplacian 3t^2. Consequently the n=3 blocks may be treated as radial. For n=4,5 Newton's identity
    p_6=3 t p_4/4 - t^3/8 + p_3^2/3
eliminates p_6. The feature list in the checker includes t_i^3 for all i, t_i p_4 and p_3^2 for n_i>=4, p_6 for n_i>=6, t_i^2t_j for all i!=j, p_{4,i}t_j if n_i>=4, and the distinct triple.

On H_n, with d=n-1, intrinsic differentiation gives
    Delta p_j = j(j-1)d p_{j-2}/n,
    grad p_j . grad p_k = jk(p_{j+k-2}-p_{j-1}p_{k-1}/n).
These follow by projecting ambient gradients and Hessians orthogonally to the sum-zero hyperplane. In particular
    Delta t^3 = 6(d+4)t^2,
    Delta(t p_4) = (2d+16)p_4 + (12d/n)t^2,
    Delta(p_3^2) = 18(p_4-t^2/n),
    Delta p_6 = (30d/n)p_4.
All mixed-feature derivative formulas follow from independent blocks and Delta t=2d, Delta t^2=4(d+2)t.

The normalized angular moment p_4/t^2 in H_n lies in the exact interval
    L_n=n/[floor(n/2)ceil(n/2)]-3/n,
    U_n=(n^2-3n+3)/[n(n-1)].
Here is a short extremum proof for n>=4. Normalize t=1. At an extremum under sum x=0, t=1, every coordinate solves the same cubic 4x^3-2lambda x-mu=0. The constraint gradients are independent. If there are three distinct coordinate values a<b<c, they are the three roots, and the diagonal second derivatives of the constrained Lagrangian are 4(b-a)(c-a), -4(b-a)(c-b), 4(c-a)(c-b) on the three respective groups. At a local minimum the middle group must be a singleton, since varying two equal coordinates oppositely gives negative second variation; at a local maximum both outer groups must be singletons. Set u=b-a, v=c-b, w=u+v. Take a tangent direction with total changes (-v,w,-u) in the three groups, equally distributed within each group. Its Hessian quadratic value divided by 4 is
    uw v^2/r_a - uv w^2/r_b + vw u^2/r_c.
At a minimum r_b=1 and at least one of r_a,r_c>1, making this negative because the value with all denominators one is zero. At a maximum r_a=r_c=1 and r_b>1, making it positive. Both contradict the extremum. Thus only two coordinate values occur. With multiplicities j,n-j, solving the two normalization constraints gives p_4=n/[j(n-j)]-3/n. The extrema occur at balanced multiplicities and at j=1, respectively. The n=2,3 radial identities were already given.

## 2. Determinant-normalized separating fourth moments

Suppose a PD input had no PD positive weighted block Laplacian. Separation from the open PD quartic cone gives a nonzero quartic functional Q nonnegative on nonnegative quartics and with Q(Delta_i P)<=0 for every block i. Nonnegative weights would suffice to find a PD output, since any zero coefficient can then be made positive by a small perturbation. Duality identifies Q with a finite positive combination of evaluations at nonzero vectors (unit evaluations form a compact base with fixed evaluation of ||x||^4). If Q(t_i^2)=0, every evaluation vector vanishes in that block. Restrict to the other blocks; active block derivatives commute with restriction, and the one/two-block result contradicts the separation. Thus assume all three are active.

Represent Q by sum c_k evaluations at v_k, c_k>0. Choose positive block scale factors s_i with product s_i^{d_i}=1 minimizing
    sum_k c_k ||S v_k||^4,   S=diag(s_i I_{d_i}).
The objective bounds a positive constant times max_i s_i^4 since all blocks are active, so its sublevel sets on the constraint are compact. Stationarity in log s_i, after dividing by the objective and using sum t_i=1, gives
    E t_i=w_i=d_i/M,   M=sum d_i.
Here the probability distribution is evaluation at S v_k/||S v_k|| with weight proportional to c_k||S v_k||^4. Replacing P by P(S^{-1}x) preserves PD and invariance; the signs of the separating values are preserved by the chain rule, since each transformed Q(Delta_i P) differs from its original value by a positive factor. Thus we may assume this normalized probability distribution.

Let R_ij=E(t_i t_j). Its row sums are w_i and R-ww^T is PSD. Let z=(R_12,R_13,R_23) and x_i=R_ii=w_i-sum_{j!=i}R_ij. The three angular ratios r_i=E(p_{4,i})/x_i for n_i>=4 belong to [L_i,U_i], because x_i>=w_i^2>0; for radial n_i<=3 use a dummy r_i=0. The joint moment domain is contained in the rational polytope times box given by
    z_ij>=0,
    sum_{i<j}(u_i-u_j)^2 z_ij <= sum_i w_i u_i^2-(sum_i w_i u_i)^2
    for u=(0,a,b), gcd(a,b)=1, |a|,|b|<=P0.
The inequalities are exactly the necessary covariance PSD inequalities in those directions, using row sums. No assertion that this outer polytope consists only of realizable moments is needed. The directions isolating each index imply z_ij<=min(w_i,w_j), and in fact strict upper bounds smaller than this box bound. The point z_ij=w_i w_j/2 is strictly interior, since the right side is sum_{i<j} w_i w_j(u_i-u_j)^2.

## 3. Exact target and finite cubatures

For a fixed positive weight vector alpha, apply Q(sum alpha_i Delta_i) to the feature list. With indices i!=j and all distinct i,j,k, the target values are
    t_i^3:        6(d_i+4) alpha_i x_i
    t_i p4_i:     [(2d_i+16)r_i+12d_i/n_i] alpha_i x_i
    p3_i^2:       18(r_i-1/n_i) alpha_i x_i
    p6_i:         (30d_i/n_i) r_i alpha_i x_i
    t_i^2 t_j:    4(d_i+2) R_ij alpha_i + 2d_j x_i alpha_j
    p4_i t_j:     (12d_i/n_i) R_ij alpha_i + 2d_j r_i x_i alpha_j
    t_i t_j t_k:  2(alpha_i d_i R_jk+alpha_j d_j R_ik+alpha_k d_k R_ij).
Thus for fixed alpha the target is affine in z at fixed r, and multi-affine in the box variables at fixed z.

Use genuine unit-vector feature atoms as follows. Energy tuples have nonnegative rational entries summing to one, with denominator at most D. For each n>=4, the normalized block profiles are obtained from all nonzero sorted sum-zero integer vectors with entries in [-2,2] and all two-value multiplicity vectors. Normalize their squared norm to one; their p4, p6, p3^2 values are rational. Independently combine the block profiles and scale block i by sqrt(t_i). For n<=3 the reduced feature list is radial, so any unit vector is valid. These are actual evaluations, not a relaxation of the sixth moments. One extra shape profile (-4,-4,1,1,1,5) in H_6 and five extra rational energy tuples are used for (6,4,2) (listed in the checker).

For each width triple the program first computes all extreme vertices of the covariance outer polytope by rational clipping of the initial box. When clipping by a hyperplane, retain the vertices on its permitted side and intersect the crossing edges; two vertices share an edge exactly when their common active normals have rank at least two in this full-dimensional 3-polytope. The strictly interior point above guarantees the dimension remains three. For every facet, take a fan triangulation from one vertex along the edges not containing that vertex; cone the facet triangles to the fixed interior point. This gives a finite tetrahedral cover of the whole polytope. The redundant initial upper box faces cannot be missing facets because the isolation inequalities are strictly stronger. All these operations use Fraction arithmetic.

The sufficient certificate for a cell is a single rational positive alpha of sum one, with a positive conic combination of genuine feature atoms for every vertex of that cell and every corner of its angular box. Multiaffine interpolation first in the angular box and then in the covariance cell gives an exact positive conic combination at every point of the cell. At least one atom has positive weight (the target of t_i^3 is positive throughout the physical moment domain). Thus a PD input evaluates strictly positively under the target, contradicting separation. The operator is allowed to vary across cells, but is shared by all corners of its chosen cell. Checking each corner with an unrelated operator would not establish this conclusion.

For some width triples one common alpha suffices on the entire polytope. Otherwise recursively bisect the longest covariance edge in normalized coordinates, replacing a tetrahedron by two tetrahedra with the midpoint. For the two hardest width triples also bisect angular intervals. The deterministic split rule and rational geometry are in the checker. A leaf is accepted only if every required corner identity is reconstructed by exact Fraction Gaussian elimination, every retained weight is strictly positive, and every component equality is checked directly. Numerical SciPy HiGHS merely discovers weights/supports; neither a numerical feasibility flag nor an approximate residual is a certificate. An independent replay routine reads the generated support data, rechecks all identities, and recursively checks complete coverage of every initial tetrahedron and angular box, with no uncovered or unused leaves.

## 4. Complete computational evidence

The exact [generator and replay checker](../sims/standard_three_certificate_agent12.py) is standalone, tested with Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0. Git blob a89a557e62b3da4cd27734a43788135f0631d54e matches the tested local source. Run from a writable directory:
    python standard_three_certificate_agent12.py
It generates the support certificates, then replays them. Use --verify-only on the generated JSONs to repeat the exact checks without invoking LP; a single width triple can be specified as three arguments. The source is frozen; generated bulky JSON supports are reproducible rather than stored in this commit. All 19 sorted triples n>=m>=l>=2, n+m+l<=12 with n>=4 are enumerated by the code. Four cases use P0=4,D=8, the others P0=8,D=12. Full independent exact replay of the actual generated support data passed:

| widths | covering cells | rational identities |
|---|---:|---:|
| 4,2,2 | 1 | 58 |
| 4,3,2 | 1 | 186 |
| 4,3,3 | 1 | 186 |
| 4,4,2 | 1 | 116 |
| 4,4,3 | 1 | 372 |
| 4,4,4 | 1 | 232 |
| 5,2,2 | 1 | 186 |
| 5,3,2 | 1 | 186 |
| 5,3,3 | 1 | 58 |
| 5,4,2 | 184 | 2944 |
| 5,4,3 | 182 | 2912 |
| 5,5,2 | 1 | 372 |
| 6,2,2 | 1 | 186 |
| 6,3,2 | 187 | 1496 |
| 6,3,3 | 218 | 1744 |
| 6,4,2 | 218 | 3488 |
| 7,2,2 | 184 | 1472 |
| 7,3,2 | 182 | 1456 |
| 8,2,2 | 192 | 1536 |
| Total | 1558 | 19186 |

Maximum positive support 22. These counts include repeated corner occurrences across cells, not 19186 distinct parameters. The analytic reduction and exact replay are a finite computational proof for the complete class, not a complete Lean formalization. Earlier numerical infeasibility near (6,4,2) was resolved by sharper covariance cuts, angular subboxes, and the additional genuine angular/energy atoms; no smaller obstruction was found.

## 5. Nonnegative endpoint and scope

For a nonzero nonnegative P, discard inessential blocks first. The inessential directions form an invariant subspace; since each independent nontrivial standard representation is irreducible and occurs on its own group factor, this is a direct sum of entire blocks. Apply the PD theorem to P+epsilon(||x||^2)^3, choose the block weights of sum one and take a convergent subsequence as epsilon tends to zero. The limiting nonnegative weighted derivative is nonnegative. If it were identically zero, for every fixed choice of inactive variables P would be a nonnegative harmonic polynomial in the active blocks after positive scaling, hence constant there by the mean-value property (or its highest nonzero homogeneous part). This contradicts essentiality in every retained block. Thus it is nonzero. Radial blocks are special cases of standard-block invariance after an orthogonal identification, and the H_3 angular residuals are handled as in Section 1.

Combined with the dimension-ten two-block obstruction and the prior one/two-block proofs, this proves the sharp restricted threshold ten for at most three independent standard blocks, without interchange symmetry. Four or more independent blocks, non-product symmetry, and the unrestricted threshold in [6,10] remain open. No new original-problem count. Independent review should focus on the determinant normalization, geometry cover, exact target identities and PSD limiting endpoint.
