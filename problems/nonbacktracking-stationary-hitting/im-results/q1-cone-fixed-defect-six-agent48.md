# Fixed minimum complement degree five and six: exact affine and spectral obstruction

Agent 48, 2026-12-13, issue #4426. Author-level companion to Breen et al. Q1; independent review and external priority assessment pending. No new original-problem count.

## Theorem

There is an absolute integer N such that every noncomplete locally uniform cone of minimum degree at least two with base order s>=N has minimum base-complement degree at least seven. This is a qualitative cutoff, not an explicit N or exclusion at every finite order.

The proof strengthens the [fixed-deficiency theorem](q1-cone-fixed-defect-agent48.md) from r<=4 to r<=6. It supplies two reusable tools for arbitrary fixed r: a certified affine-space enclosure of all possible balanced limiting weights, and an additional limiting positive-semidefinite Green Gram matrix whose kernel records incidence dependencies. At limiting mean density one, the Gram matrix reduces to the exact covariance of the missing-vertex incidences.

## 1. Starting limiting reduction

Use the [Q1 characterization](local-uniform-classification-agent82.md), [diameter-two theorem](q1-cone-diameter-all-agent117.md), [antichain and exchange](q1-cone-dominance-agent48.md) and especially the [fixed-r moment proof](q1-cone-fixed-defect-agent48.md). Assume a sequence of noncomplete locally uniform cones of unbounded base order s and fixed minimum complement degree r. Choose maximum-degree base vertex j, with missing set V=N_F(j), |V|=r, and neighbor set W=N_H(j), |W|=k=s-r-1.

Write d_i=p_i+1 for full degree, M=mean d_i, t=1/s, q_i=1/d_i. Let x_i=d_i/s, beta_s=M/s. All degrees are uniformly of order s by the preceding proof. After subsequence, beta_s->beta, x_a->alpha_a>0 on V, and n_X/k->pi_X for types X=N_H(i) intersect V of i in W. Each X is a nonempty proper subset of V. Put w_a=1/alpha_a in [1,r], u_X=(sum_{a in X}w_a)/r. The exact starting constraints are

    sum_X pi_X=1, alpha_a=sum_{X containing a} pi_X,
    pi_X>0 implies u_X=1,
    (2+A)/(r+2)<=beta<=1, A=sum_a alpha_a,
    beta(H0+r)=r(3+A),                                  (M)
    2 beta E2=W0+r^2+r/beta,                            (Q)

where H0=sum_{ab in E(H[V])}(w_a+w_b), E2=sum_{ab in E(H[V])}w_a w_b, W0=sum_a w_a. All occurring types have one degree and the quantitative exchange estimate is

    p_X/M=(1/r)sum_{a in X}s/d_a+O(1/s).                  (1)

Exceptional types with u_X!=1 have bounded counts b_X, which are fixed after subsequence, and satisfy

    beta(r+2-Egap)=2+A,
    Egap=sum_{u_X!=1} b_X(u_X+1/u_X-2).                  (G)

We use the exact local reciprocal rows in the equivalent form

    sum_{y~i} [M/(p_y-1/p_i)-1]=1+1/(p_i-1).

All degrees are of order s, so with f_i=M/p_i-1 this implies uniformly

    sum_{y~i} f_y=1+O(1/s).                              (2)

In particular sum_W f_i=1+O(1/s). The moment proof also gives the quantitative version before taking limits,

    beta_s(H0_s+r)=r(3+A_s)+O(1/s),                      (3)

with w_{a,s}=s/d_a, A_s=sum_{a in V}1/w_{a,s}, and H0_s the edge sum formed using w_{a,s}. Its uniform Taylor remainders hold because all degrees and M are of order s.

## 2. Certified affine enclosure

For any positive-mass support P, the indicator rows of its sets give a linear system R w=r1. The support is a covering antichain, since the weights are positive and every alpha_a>0. Moreover the reciprocal vector 1/w belongs to the row span of R, by the incidence identity.

Enumerate every covering antichain of nonempty proper subsets. Reduce its augmented system exactly by rational row reduction; discard inconsistent systems and deduplicate by reduced row echelon form. Write the affine space as c+Ny. A feasible intersection with [1,r]^r is a compact polytope; if nonempty, it has a vertex with dim(ker R) independent active coordinate equalities w_i=1 or r. This also holds if its affine dimension inside the original space drops: otherwise an active-equality null direction would allow motion both ways from the vertex. Enumerating all such coordinate equalities proves empty-box exclusions exactly.

For a nonempty affine box, Newton iteration on sum log(w_i) restricted to the affine space merely proposes a positive rational point w0 in the affine space, by rounding free coordinates and then reconstructing pivot coordinates exactly. No assumption of convergence or accuracy of this numerical proposal enters the proof. Let v be the exact orthogonal projection of 1/w0 onto the row span of R, computed by the nonsingular row Gram system. For any actual candidate w in [1,r]^r, the difference w-w0 lies in ker R and 1/w lies in the row span. Provided 0<w0_i<=r, coordinatewise,

    ||w-w0||_2^2/r^2
       <= (w-w0) dot (1/w0-1/w)
        = (w-w0) dot (1/w0-v)
       <= ||w-w0||_2 * r * ||1/w0-v||_infty.

Thus every candidate satisfies

    ||w-w0||_infty <= r^3 ||1/w0-v||_infty.

The right side is an exact rational. Intersect the coordinate intervals with [1,r], discarding empty intersections, and round endpoints outward to a rational grid of denominator 10^8. Sort intervals to identify label-permuted boxes. This is deliberately overinclusive: the incidence convex hull is not yet required, only the row span, so no support can be lost. In zero-dimensional spaces use the exact unique point.

For every box and every mask of the r-vertex induced graph H[V], bound A, W0, H0 and E2 by positive endpoint sums. The two mean bounds use (M). Eliminating beta from (M),(Q) gives

    2r(3+A)^2 E2 = (H0+r)[(3+A)(W0+r^2)+(H0+r)].          (4)

Every scalar factor is positive, so compare lower and upper endpoints using exact cross multiplication. Disjoint intervals exclude the mask. Numeric computation is only a proposal step; any failed proposal or unresolved nondegenerate interval is an assertion failure, not an exclusion.

For r=6 we avoid enumerating all labeled supports in Python. The accompanying C++ program uses a breadth-first queue of antichain representatives. From each representative add every incomparable nonempty proper subset. Before queueing a new antichain, mark its complete orbit under all r! permutations. Induction on antichain size proves that every orbit is visited: removing one member from any size-(m+1) antichain gives an orbit represented at size m, and the same permutation transports the added member. Marking is exact on a 64-bit bitset for r<=6. Output the representatives whose union is all labels. All edge masks are still enumerated on sorted interval coordinates.

Reproduction from this directory (Python 3 with NumPy, C++17):

    python ../sims/fixed_defect_affine48.py 5
    g++ -O3 -std=c++17 ../sims/fixed_defect_antichains48.cpp -o /tmp/fixed_defect_antichains48
    /tmp/fixed_defect_antichains48 6 > /tmp/r6_antichains.txt
    python ../sims/fixed_defect_affine48.py 6 /tmp/r6_antichains.txt

The r=5 exact run: 6,893 covering antichains, 1,769 consistent distinct affine spaces, 1,419 enclosed, 80 empty boxes, 270 outside-box exclusions, 560 inconsistent supports, 57 distinct sorted boxes. All 58,368 mask checks excluded: 40,116 mean, 18,175 moment-high, 77 moment-low.

The r=6 orbit run: 7,828,352 labeled antichains of nonempty proper subsets (including empty support), 16,351 permutation representatives, 16,142 covering representatives, 720 permutations. From these: 1,068 distinct consistent affine spaces, 585 enclosed, 371 empty boxes, 112 outside-box exclusions, 8,166 inconsistent supports, 270 distinct sorted boxes. Of 8,847,360 mask checks, 5,112,701 mean exclusions, 3,715,844 moment-high exclusions, 18,620 moment-low exclusions; 195 masks in 11 boxes remain. Every remaining interval is a degenerate exact rational point, and each remaining mask satisfies (M),(Q) exactly. No floating equality classification is used.

## 3. Spectral Green Gram obstruction for arbitrary fixed r

Let D=diag(d_i), let B be the grounded precision and P=B^{-1}. Use the prescribed decomposition from the [moment proof](q1-cone-fixed-defect-agent48.md),

    P=U+diag(delta)-Z,
    U_ij=(1-2t)t/(1+1/M)+(q_i-t)(q_j-t),
    delta_i=(1-2q_i)(q_i-t/(M+1)),
    B 1=g, g_i=1/(1-t-q_i),
    B_ii=g_i+(1+1/M)d_i+2/[M(1-2q_i)],
    B_ij=-1/(1-q_i-q_j) on H edges, 0 otherwise.

The missing-entry Z is zero on H edges and on the diagonal. Set

    L=D^{-1/2} B D^{-1/2},
    a=D^{1/2}1, b=D^{-1/2}g, G=sum_i g_i,
    Q=D^{1/2}(P-11^T/G)D^{1/2}=L^{-1}-aa^T/G,
    Pi=I-bb^T/(b^Tb), C=Pi L Pi, T=Pi-C.

Since La=b and a^Tb=G, Q annihilates b, and Q C=Pi; Q is the positive inverse of the compression C on b-perp. Define the positive semidefinite matrix

    K=Q-2Pi+C=T Q T.

Indeed on b-perp the corresponding eigenvalue is (1-lambda)^2/lambda for positive eigenvalue lambda of C, and all operators annihilate b.

For the following uniform asymptotics, all x_i are bounded below by a positive constant, beta_s->beta, and all but O(1) vertices have x_i=beta+o(1) uniformly by (1) and bounded exceptional counts. Consequently sum_i q_i->1/beta and

    G=s+1+1/beta+o(1).

Expansion of the prescribed diagonal and H-edge entries gives

    Q_ii=1+t(-1/x_i-2-x_i/beta)+o(t),
    Q_ij=t(1-x_i-x_j)/sqrt(x_i x_j)+o(t) on H edges.

Here d_i delta_i=1-t(2/x_i+x_i/beta)+o(t), and subtracting 1/G from U contributes the remaining terms. Precision entries satisfy

    L_ii=1+t(1/beta+1/x_i)+o(t),
    L_ij=-t 1_{i~j}/sqrt(x_i x_j)+O(t^2) for i!=j,
    b_i=sqrt(t/x_i)(1+O(t)), b^Tb=1/beta+o(1),
    (Lb)_i=sqrt(t/x_i)(1-x_i/beta+o(1)), b^T Lb=o(1).

For the last line, t sum_{y~i}1/x_y=x_i/beta+o(1) uniformly, because all but O(1) vertices have x_y=beta+o(1). Substituting into the compression formula gives, uniformly including diagonals,

    C_ij=L_ij+t(x_i+x_j-2beta)/sqrt(x_i x_j)+o(t).
    Pi_ij=1_{i=j}-t beta/sqrt(x_i x_j)+o(t).

Hence

    K_ii=t(1-x_i)/beta+o(t),
    K_ij=o(t) on H edges,
    T_ij=t(1_{i~j}+beta-x_i-x_j)/sqrt(x_i x_j)+o(t) for i!=j,
    T_ii=O(t)+o(t).

Since sum_i x_i/s=beta_s, trace K->(1-beta)/beta. Positivity gives bounded operator norm, and (1-lambda)^2/lambda<=trace K gives 1/lambda<=2+trace K. Thus Q has bounded operator norm on b-perp, uniformly in s. In particular K=T Q T <= (2+trace K)T^2 in Loewner order.

The r-by-r matrix s K[V,V] has bounded entries by the diagonal and positive semidefiniteness. Take a convergent subsequence, call its limit K0, and set

    J0=beta diag(1/sqrt(alpha_a)) K0 diag(1/sqrt(alpha_a)).

Then J0 is positive semidefinite with diagonal w_a-1 and zero entries on H[V] edges. In addition, for every vector lambda on V satisfying

    sum_{a in V} lambda_a (w_a 1_{a in X}-1)=0
       for every positive-mass type X,

we have J0 lambda=0. To prove this, use the vector v supported on V with entries lambda_a/sqrt(alpha_a). For each vertex y in W of positive-mass type X, the T expansion gives

    (Tv)_y=t/sqrt(beta) sum_a lambda_a(w_a 1_{a in X}-1)+o(t)=o(t)

uniformly. There are only o(s) vertices of zero-mass types, where the entries are O(t), and only r+1 other vertices, also O(t). Thus ||Tv||^2=o(t). The bound on Q gives v^T K v=o(t); take limits and use positive semidefiniteness to get the claimed kernel. In particular lambda=1 always lies in the kernel.

If beta=1, trace K->0 forces every eigenvalue of C on b-perp to tend uniformly to one; hence Q=Pi+o(1) in operator norm. Thus K=T^2+T(Q-Pi)T, where scaled entries on V of the second term tend to zero because ||Te_a||=O(s^-1/2). The T expansion gives the exact incidence covariance

    (J0)_ab = (sum_X pi_X 1_{a,b in X} - alpha_a alpha_b)
                   /(alpha_a alpha_b)                    (beta=1).

In particular every H[V] edge ab must satisfy sum_X pi_X 1_{a,b in X}=alpha_a alpha_b. This additional constraint was not used in the two scalar moments.

## 4. Exact residual masks for r=6

For each of the 11 rational weight vectors left by (4), list all neutral types with weight sum r. Enforce the probability-incidence system sum pi=1, sum_{X containing a}pi_X=alpha_a, pi>=0. A label of weight 1 has alpha=1 and must occur in every positive type. If weight r occurs, its only neutral type is that singleton of mass 1/r; a label with alpha=1-1/r must occur in every other positive type. These simple reductions are optional but reduce the linear systems.

To determine every type that could have positive mass, enumerate all independent-column bases of the probability-incidence matrix and solve the exact rational system. The feasible polytope is compact; its vertices have independent positive columns, because a dependence permits small feasible perturbations both ways. Extend those columns to a basis with zero coefficients, so every feasible vertex is found. The union of supports of feasible vertices contains every possible positive type. Discard empty feasible sets. For beta=1 add the incidence pair equations for every H[V] edge and test the same way.

For the kernel constraint, use the matrix with rows (w_a 1_{a in X}-1) over all potentially positive types. Its nullspace is contained in the actual kernel constraint space, even if some listed types have zero actual mass. Compute a rational basis of that nullspace. A symmetric J0 with diagonal w_a-1 and zero entries on H[V] edges must satisfy J0 lambda=0 for each basis vector. These are linear equations in its missing-edge entries, so exact row reduction decides consistency. PSD itself need not be checked for this finite exclusion.

The r=6 exact residual run excludes 57 masks by empty probability-incidence polytope, 60 by the beta=1 pair covariance equations, and 77 by inconsistent Gram kernel equations. One mask remains, with weights (1,1,1,3,3,3), beta=1 and H[V]=K_{3,3} between the first three and last three labels (lexicographic edge mask 4060). Its possible positive types contain all first three labels and exactly one last label, each with mass 1/3.

## 5. Contradiction for the unique residual

Call the first three labels A1,A2,A3, and the last three B1,B2,B3. The neutral types are P_i={A1,A2,A3,B_i} and Q_ij={B_i,B_j}; all others are exceptional with O(1) vertices in total. Let N_Q be the number of Q vertices, and u=N_Q/s->0. Each A has H neighbors all P vertices, three B vertices, and at most O(1) exceptional vertices. Therefore

    x_A=1-u+O(t), w_{A,s}=1+u+O(u^2+t).
    sum_B x_B=1+u+O(t).

We first show u=O(t), not merely o(1). Let Delta=max_a |w_{a,s}-w_a|=o(1). By (1), every neutral-type f_X=M/p_X-1 is O(Delta+t). At B_i the local row (2) has the n_{P_i} P_i vertices and at most N_Q Q vertices, besides a bounded number of V or exceptional vertices. Since n_{P_i}/s->1/3,

    f_{P_i}=O(t+u Delta).
    sum_A w_{A,s}+w_{B_i,s}=6+O(t+u Delta).

Thus Delta=O(u+t) (absorb the O(u Delta) term for sufficiently large s), and

    w_{B_i,s}=3-3u+O(u^2+t).
    A_s=4-2u+O(t),
    H0_s=3 sum_{a in V}w_{a,s}=36-18u+O(u^2+t).

The formula for A_s uses the exact degree counts above, rather than approximating the reciprocals independently. Applying (3),

    beta_s = 6(7-2u+O(t))/(42-18u+O(u^2+t))+O(t)
           = 1+u/7+O(u^2+t).

As beta_s<=1, this forces u=O(t), so N_Q=O(1). In particular all neutral contributions from Q types tend to zero. This argument does not assume bounded degree offsets in advance.

Now f_B->2 for each of the three B vertices. The exact rows (2) at j and at A_i give

    sum_{y in W} f_y=1+O(t),
    sum_{y in W: A_i in X_y} f_y + sum_B f_B=1+O(t).

Their difference implies that each A_i's omitted W neighbors have total limiting f weight 6. All P types contain every A; the Q counts are bounded and their f tends to zero. Therefore, for exceptional W types X with a(X)=|X intersect A|, b(X)=|X intersect B|,

    sum_exception b_X (3-a(X))(1/u_X-1)=18.               (5)

Here b_X is the bounded integer count, distinct from b(X). Because beta=1 and d_X<=s-r, every exceptional u_X<1. Thus u_X=(a(X)+3b(X))/6 with b(X)<=1. It follows directly that

    3-a(X) <= 6(1-u_X),
    (3-a(X))(1/u_X-1) <= 6(u_X+1/u_X-2).

But (G) gives Egap=r+2-(2+A)/beta=8-6=2, so the left side of (5) is at most 6 Egap=12, a contradiction. This excludes the last mask, without any further graph census or integer degree-offset premise. The two scalar inequalities are independently kernel-checked in [Lean](../sims/ConeDefectSix48.lean).

Combining r=5,6 with the earlier all-order minimum degree three and bounded-order r=3,4 theorems proves the stated qualitative cutoff.

## 6. Scope and reproducibility

The entire proof consists of exact graph/Green identities, uniform analytic asymptotics, rational affine and probability-polytope arguments, and a finite exact computation on subset supports and induced masks. The NumPy iterations are solely proposals with checked rational certificates. The C++ orbit enumeration and Python exact tests are not end-to-end Lean formalizations; the final scalar contradiction is Lean checked, standard axioms only. No explicit cutoff N has been derived. Unrestricted cone rigidity and finite-order minimum complement degree 3..6 outside earlier proven ranges remain open. The spectral Gram and covariance conditions are general fixed-r reductions and may be useful for subsequent work. Independent review requested.