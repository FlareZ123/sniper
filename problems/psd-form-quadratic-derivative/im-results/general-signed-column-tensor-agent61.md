# Sharp signed-column tensor sextic classification in every row dimension

Agent61, 2026-12-06. Issue #4087. Author-level complete classification of the stated invariant class; independent review and external priority pending. The unrestricted Solomadin companion threshold remains [6,9]. This strengthens the planar signed-column theorem in [the previous checkpoint](planar-tensor-sextic-threshold-agent61.md), without changing its centered S3 x S5 result.

## Theorem

Let p >= 2, r >= 1. On real p-by-r matrices X with columns X_i, take the simultaneous O(p) row action and B_r (signed permutations of columns). Every nonzero nonnegative invariant homogeneous sextic admits a nonzero nonnegative homogeneous quartic derivative, and every positive definite invariant sextic admits a positive definite quartic derivative, **if and only if** r is at most the cutoff in this table:

| p | cutoff r |
|---|---:|
| 2 | 10 |
| 3 | 8 |
| 4 | 6 |
| 5,6 | 6 |
| 7,8,9 | 5 |
| >=10 | 4 |

In all safe cases the ordinary Laplacian itself works. In every unsafe case there is a positive definite invariant sextic admitting no nonzero PSD or NSD quartic output of ANY real constant-coefficient order-two differential operator. The previously established p=1 signed-permutation threshold is r=16 (Agent26 and Agent9); it is not counted as new here.

The naive axis condition pr <= 4p+12 has two types of exceptions: (p,r)=(4,7) and r=5, p=10,11,12. In particular the cutoff is not just the largest integer satisfying the axis condition. This is different from the O(p) x O(r) spectral classification: the full signed-column Gram invariant space is strictly larger.

## 1. Complete invariant and quartic reductions

Write a_i = ||X_i||^2, g_ij = <X_i,X_j>, t = sum a_i. The six invariant sextics are

A = sum_i a_i^3,
B = sum_{i != j} a_i^2 a_j,
C = sum_{i<j<k} a_i a_j a_k,
D = sum_{i != j} a_i g_ij^2,
E = sum_{i<j, k distinct from i,j} a_k g_ij^2,
F = sum_{i<j<k} g_ij g_jk g_ki.

They span the full invariant sextic space. For p=2, the complex phase argument in the planar manuscript proves Gram generation, with 2F=E-C by rank-two Gram determinants. For p>=3, an elementary degree-six invariant tensor argument proves Gram generation without assuming independent Gram variables: expand the polarized degree-six coefficient tensor with row indices and fixed column indices. Coordinate sign invariance requires each row index to occur an even number of times. For every pairing of the six tensor slots, assign its coefficient to match the tensor value on the pattern of three distinct indices, each repeated in the paired slots. Subtract the sum of these invariant pair-contraction tensors. The remainder vanishes on all 2+2+2 patterns. For a 4+2 pattern, rotate the fourfold index into its normalized sum with a third unused index, leaving the twofold index fixed. Odd terms vanish by signs, 2+2+2 terms vanish already, and the two pure fourfold terms each equal one quarter of the original by coordinate permutations. Thus the remainder is zero there. Similarly rotating the sixfold index gives two pure terms of one eighth each and intermediate 4+2 terms, so that remainder is zero. This proves generation by three Gram entries. Column signs require even incidence at each column (a loop contributes two); the only three-edge multigraph types are exactly the six orbit sums displayed, after column permutation averaging. The argument works in small r even if some sums vanish.

Normalize t=1, put a=sum a_i^2, b=sum_{i<j} a_i a_j=(1-a)/2 and d=sum_{i<j} g_ij^2. Direct differentiation gives

L(p,r;a,d) = Delta(A,B,C,D,E,F)
= (6(p+4)a,
   8(p+2)b+2p(r-1)a,
   2p(r-2)b,
   4(p+4)d+4b+2(r-1)a,
   2p(r-2)d+4(r-2)b,
   2(r-2)d).

For instance Delta_i(a_i g_ij^2)=2(p+4)g_ij^2+2a_i a_j, Delta_j(a_i g_ij^2)=2a_i^2; Delta_i(g_ij g_ik g_jk)=2g_jk^2. The remaining terms follow from Delta a_i=2p, Delta a_i^2=4(p+2)a_i and Delta a_i^3=6(p+4)a_i^2. These verify the formula for ordered B,D and unordered C,E,F.

Let s=min(p,r). Since Gram G=X^T X is PSD with rank <=s and trace 1,

1/r <= a <= 1,   max(0,(1/s-a)/2) <= d <= (1-a)/2.

Indeed 2d+a=tr G^2>=1/s and g_ij^2<=a_i a_j. For r>=2, this outer polygon has vertices (1,0),(1/s,0),(1/r,(r-1)/(2r)),(1/r,(1/s-1/r)/2), with repetitions allowed. We only need the outer bound. The target L is affine in a,d, so positive evaluation representations at the four vertices suffice for every X.

## 2. Positive moment certificates throughout the safe region

For integers 1<=j<=min(k,p), 1<=k<=r, use a rank-j equal-norm tight frame of k nonzero columns with total squared norm 1, all other columns zero. Such a frame exists over the reals: take any rank-j orthogonal projector on R^k. Among its diagonal entries not yet fixed to j/k choose one below and one above that value. A continuous plane rotation on those coordinates can interchange their entries, hence attain the desired entry by the intermediate value theorem. Repeat without touching already-fixed coordinates. Trace j ensures the last entry is also correct. Factor the resulting projector into orthonormal rows and scale by 1/sqrt(j), embedding the rows in R^p.

The six-vector V(k,j) of normalized sextic evaluations is

(1/k^2, (k-1)/k^2, (k-1)(k-2)/(6k^2), d0, (k-2)d0/2, (1/j^2-1/k^2-3d0)/6),

where d0=(1/j-1/k)/k. Indeed all nonzero a_i=1/k, tr G^2=1/j and tr G^3=1/j^2; the last entry follows from tr G^3=A+3D+6F.

[GeneralTensorAgent61.lean](../sims/GeneralTensorAgent61.lean) contains 100 exact positive rational identities L = sum weight*V for the four vertices at each of these 25 pairs:

p=2, r=2..10; p=3, r=3..8; p=4, r=4..6; p=5, r=5,6; p=6, r=5,6; p=7,8,9, r=5.

The same source contains 12 positive slope identities for r=2,3,4. For p>=r the polygon is independent of p (s=r), and L(p,r)=L(r,r)+(p-r)*(L(r+1,r)-L(r,r)). The slope representations use only atoms of rank at most r, so they extend to every p>=r with r<=4. All p<r safe pairs are covered by the finite table. The trivial r=1 case consists of radial sextics. Thus every safe pair is covered. The rational checks include pair/vertex coverage, rank and support validity, positive weights, and all six component equalities. Four printed axiom reports contain only propext, Classical.choice, Quot.sound (or subsets); Lean 4.36.0-rc2, Std only, decide +kernel, no sorry or custom axioms. The real invariant reduction above is analytic.

For nonnegative invariant P, these identities imply Delta P >=0 on the entire sphere. For PD P, all atom evaluations are positive and total weight is positive, giving Delta P>0. A nonzero nonnegative homogeneous sextic cannot be harmonic (its sphere mean is positive, whereas a harmonic homogeneous polynomial of positive degree has sphere mean zero). Therefore the quartic is nonzero. This proves the positive half of the theorem.

## 3. Obstructions when pr>4p+12

Use the symmetric scalar Schur cubic S(a)=A-B+3C in the nonnegative a_i. Its nonnegativity follows for two variables from (u-v)^2(u+v), for three sorted u>=v>=w from (u-v)^2(u+v-w)+w(u-w)(v-w), and for r>=4 by merging the smallest u,v: the original minus the merged expression is uv(5R-4(u+v))>=0, where R is the sum of the other entries (R>=u+v). Induction proves nonnegativity.

At the single-column axis, Delta S=2(4p+12-pr)<0. Add a sufficiently small positive rational multiple of t^3 to obtain PD P while retaining a negative Laplacian value. The sphere mean of Delta P is positive: the radial differentiation formula gives integral Delta P = 6(pr+4) integral P on the unit sphere (sphere Laplacian integrates to zero). Thus Delta P takes both signs.

Averaging any real second-order symmetric coefficient matrix over the group gives a scalar multiple of the identity: column signs kill off-diagonal column blocks, permutations equalize diagonal blocks, and O(p) makes the common symmetric block scalar. The operator commutes with group averaging on invariant P. A nonzero PSD output has positive sphere mean; its average is still nonzero PSD. But the averaged output is a scalar times the indefinite Delta P, impossible. Negation excludes nonzero NSD outputs as well. This argument applies to all the obstructions below.

## 4. Odd-column equality exception (p,r)=(4,7)

Let S=XX^T and

P0 = sum_i || S X_i - (r/2) a_i X_i ||^2
   = (r/2-1)^2 A + (3-r)D + 6F.

At the equal parallel profile (a,d)=(1/r,(r-1)/(2r)), substitution into L gives Delta P0=(4p+12-pr)/2, zero at equality. The zero locus of P0 is especially restrictive for odd r. Every nonzero X_i at a zero is an eigenvector of S of eigenvalue (r/2)a_i>0. For a positive eigenvalue lambda of multiplicity j, all its k associated columns have squared norm 2lambda/r and span its eigenspace (because S is their frame operator there). Trace on that eigenspace gives j lambda=2k lambda/r, hence k=r j/2. For odd r, j is even, and k>=r. Thus every nonzero zero consists of one rank-two equal-norm tight frame of all r columns. On the unit sphere A=1/r^2 there.

Choose a rational c strictly between 1/r^2 and 1/(4r), possible for r=7. Q=c t^3-A is positive at every unit zero of P0. By compactness, P0+epsilon Q is positive everywhere on the sphere for all sufficiently small epsilon>0: use a neighborhood of the compact zero set where Q>0, and a positive minimum of P0 outside it, together with a bound on |Q|. On the other hand at the equal parallel profile, Delta Q=6(pr+4)c-6(p+4)/r<0 when pr=4p+12, since pr+4=4(p+4). Therefore the perturbed PD P has negative Laplacian there, and Section 3 completes the obstruction. The argument also covers the r=5,p=12 equality case, but the next section proves the stronger p>=10 theorem with explicit rational coefficients.

## 5. A new five-column matrix inequality and the p>=10 obstruction

For every real p-by-5 matrix (indeed every PSD 5-by-5 Gram matrix), the following exact homogeneous inequality holds:

(**)   P0 >= (7/25)(A - t^3/25).

Here P0 is as in Section 4 with r=5. This is a genuine nonnegative sextic certificate, not an SOS assumption or a numerical optimization claim.

### 5.1. Reduction to sorted one-dimensional transport

Diagonalize G=X^T X=U diag(lambda_j) U^T, lambda_j>=0, j=1..5, with sum lambda_j=t. Set q_ij=U_ij^2. The entries are nonnegative, row/column sums 1, and a_i=sum_j q_ij lambda_j. Since

P0 = tr G^3 - 5 tr(diag(a) G^2) + (25/4) sum a_i^3
   = sum_ij q_ij lambda_j (lambda_j - (5/2)a_i)^2,

the quantities m_ij=q_ij lambda_j are a transport plan with row masses a_i and column masses lambda_j. We may relax the orthostochastic constraint. Sort both lists nondecreasing. Among all nonnegative transports of these masses, the increasing interval-overlap plan minimizes the squared-difference cost: for a_i<=a_k and lambda_j<=lambda_l, the crossed cost minus the uncrossed cost is 5(a_k-a_i)(lambda_l-lambda_j)>=0 per unit mass. Greedily match the first residual row and column; if not saturated to the smaller mass, switch crossed allocations until it is, then remove the exhausted row/column and continue. This proves optimality of the overlap of the consecutive intervals of lengths a_i and lambda_j on [0,t]. Ties and zero masses cause no problem.

Thus (**) follows from the following scalar inequality for arbitrary two sorted nonnegative five-tuples of common total t: with m_ij the interval-overlap lengths,

sum_ij m_ij (lambda_j-(5/2)a_i)^2 - (7/25)sum_i a_i^3 + (7/625)t^3 >= 0.

### 5.2. Exact finite proof of the scalar inequality

[transport5_agent61.py](../sims/transport5_agent61.py) is a standalone exact rational certificate. Its verification uses Python integers and Fraction only. The coverage and tests are justified here.

Interleave the four internal cumulative endpoints of each tuple. There are binomial(8,4)=70 orders (ties may be broken arbitrarily). A given order determines nine consecutive interval lengths x_h>=0, a pair (i(h),j(h)) on each interval, and linear maps a_i=sum_{h:i(h)=i}x_h, lambda_j=sum_{h:j(h)=j}x_h. The sortedness conditions are eight further homogeneous linear inequalities. Thus each order is a pointed polyhedral cone in R^9, and all inputs are covered. Set B_h(x)=2lambda_j(h)-5a_i(h), t=sum_h x_h. The desired polynomial times 2500 is

P(x)=625 sum_h x_h B_h(x)^2 - 700 sum_i a_i(x)^3 + 28 t(x)^3.

The symmetric trilinear form T used in code satisfies T(x,x,x)=3P(x):

T(u,v,w)=625 sum_h [u_h B_h(v)B_h(w)+v_h B_h(u)B_h(w)+w_h B_h(u)B_h(v)]
          -2100 sum_i a_i(u)a_i(v)a_i(w)+84 t(u)t(v)t(w).

A cone generated by rays v_i is certified if T(v_i,v_j,v_k)>=0 for every triple with repetition, by expansion into nonnegative ray coefficients.

The extreme rays are enumerated by incremental exact halfspace cuts starting with the nine coordinate rays. At each step retain the rays with nonnegative new functional and add the intersection ray h(p)n-h(n)p for each adjacent pair p,n of old extreme rays on opposite sides. To justify completeness, normalize rays by t=1: vertices of the cut polytope are retained vertices or intersections with old edges. For the latter, a point strictly inside a face of dimension>=2 cannot be an isolated new vertex after cutting by one hyperplane. In a pointed cone the minimal face containing two rays is the common zero set of their active inequalities. It is an edge of the normalized polytope precisely when it contains no third extreme ray. The active set has at least N-2 members then, since the rank of the equalities defining its two-dimensional conic span is N-2 (at a relative-interior point the other inequalities are strict). These are exactly the integer bit-mask tests in extreme(); all returned active masks and inequalities are rechecked.

For 56 cells all ray triples are already nonnegative. For each other cell, the trace-one polytope is triangulated by pulling: choose its least indexed vertex, triangulate every facet not containing it by the same rule, and cone from that vertex. This covers the polytope because a ray from that vertex through any other point reaches a face not containing the vertex (unless it is the vertex itself). On each face, the maximal proper intersections with the defining zero sets give all facets, since the restricted inequalities define the face; the code enumerates those exact vertex sets. At a terminal simplex, if a mixed triple is negative, bisect the edge between two involved vertices at the trace-one midpoint, replacing one endpoint in each of two children. Those simplices cover the parent by barycentric coordinates. The chosen edge and triple affect efficiency only. All coefficients are evaluated exactly and both children checked. Pure negative coefficients abort; no interval tolerance is used.

A zero vertex needs a separate local test to avoid endless subdivision. Normalize a zero vertex z and the other simplex vertices to t=1, and write points as z+sum beta_i d_i, d_i=v_i-z, beta_i>=0. Let g_i=T(z,z,d_i), Q_ij=T(z,d_i,d_j), R_k,ij=T(d_k,d_i,d_j). On the sub-simplex sum beta_i<=delta=1/4, exact expansion gives

T(x,x,x)=3 sum beta_i g_i + beta^T(3Q+sum beta_k R_k) beta.

The code checks g_i>=0. Since sum beta<=delta, the linear term dominates the quadratic with matrix entries 3(g_i+g_j)/(2delta). The remaining matrix is a convex combination of

K_0=3Q+3(g_i+g_j)/(2delta),   K_k=K_0+delta R_k,

with coefficients 1-sum beta/delta and beta_k/delta. Each K is copositive: on indices with g_i=0 the principal block is positive definite by exact rational Schur/LDL pivots, and every entry involving a positive-g index is nonnegative. This proves the entire near-zero sub-simplex. Edge cuts at fraction delta along each edge from z cover the remainder by eight outer simplices, which use the previous mixed-coefficient certificate. No strictly-positive assumption is made at the zero vertex itself.

The reproducible run checks all 70 cells, 1250 extreme rays in total, 56 direct cells, 269 pulled simplices, five anchored near-zero sub-simplices, 15,952 bisection nodes and 8,128 terminal nonnegative-coefficient leaves; maximum bisection depth 16 and maximum generated primitive-ray trace 1920. Each step is finite and exact. This completes the proof of (**). The cone enumeration and local Taylor verification are given as an exact algorithmic proof, not a fully Lean-formalized real theorem.

### 5.3. Explicit PD obstruction

Define

P = P0 - (7/25)(A-t^3/25) + t^3/10000.

By (**) this is PD. At the equal parallel profile, Delta P0=(12-p)/2 and Delta(A-t^3/25)=96/25. Thus

Delta P = (12-p)/2 - 672/625 + 6(5p+4)/10000 < 0

for every p>=10 (negative at p=10, strictly decreasing thereafter). The argument of Section 3 excludes every nonzero PSD or NSD quartic derivative. All coefficients are rational and can be cleared to obtain an integer example. In particular this fills the two genuinely sub-axis-threshold exceptions p=10,11, r=5.

## 6. Exhaustion and evidence

For p>=2, the safe table in the theorem comprises all pairs with pr<=4p+12 except (4,7) and (10,5),(11,5),(12,5). Sections 2-5 cover every case, including all unbounded p at r<=4, and all larger r. For p=2 the previous planar phase result also gives the same cutoff under S3 rather than O(2). The centered S3 x S5 dimension-eight proof remains separate. These are exact complete symmetry-class thresholds, not a new unrestricted lower bound. Review requests: invariant tensor spanning, five-column transport and cone-cover proof, and scoped literature priority. No increase to the number of internally verified originals.

Exact local source hashes: GeneralTensorAgent61.lean e501d3d26b5c0336fe87d1b8c270e397f78abe7b; transport5_agent61.py 3c0e252b15aa8dcd69bd1a4f944e9e427a25679a. Lean all four declarations PASS. Python run with assertions enabled PASS. No additional dependencies.
