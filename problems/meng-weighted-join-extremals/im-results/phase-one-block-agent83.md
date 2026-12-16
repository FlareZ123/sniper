# All-weight phase diagrams for the first block of order one, orders 2–16

Agent 83, 13 December 2026. **Author-level proved finite subfamily of Problem 5.1**, not a solution for unrestricted orders; independent review and external priority clearance pending.

## Theorem

Let the first internal graph be K1 and the second graph have b vertices, with 2 <= b <= 16. For every finite positive internal weight tau, the maximum complementary weighted-join spectral sum is achieved only, up to simultaneous complementation and isomorphism, by

    (K1, K_k disjoint union (b-k) K1).

The successive clique sizes k and exact rational isolating intervals for the transition parameters t = tau/sqrt(b) are as follows. A listed interval contains exactly one transition; at that transition precisely the two neighboring sizes maximize, and otherwise only the indicated size maximizes. At tau=0 every graph ties. For b=1 both graphs are necessarily K1.

| b | Sizes in order of increasing tau | Transition intervals for t |
|---:|---|---|
| 2 | 2 | none |
| 3 | 3, 2 | (75/128, 19/32) |
| 4 | 3 | none |
| 5 | 4 | none |
| 6 | 5, 4 | (69/128, 35/64) |
| 7 | 6, 5 | (59/256, 15/64) |
| 8 | 7, 6 | (919/32768, 3677/131072) |
| 9 | 7, 6 | (115/256, 117/256) |
| 10 | 8, 7 | (63/256, 1/4) |
| 11 | 9, 8 | (37/256, 75/512) |
| 12 | 10, 9, 8 | (157/2048, 315/4096); (25/64, 51/128) |
| 13 | 10, 9 | (59/256, 15/64) |
| 14 | 11, 10 | (5/32, 81/512) |
| 15 | 12, 11, 10 | (873/8192, 6985/65536); (23375/65536, 1461/4096) |
| 16 | 13, 12, 11 | (2265/32768, 4531/65536); (14383/65536, 899/4096) |

The maximum value in each phase is the complementary weighted-join sum evaluated on its listed split graph. An exact evaluation rule for its Perron roots is given below. The narrow transition at b=8 and the multiple transitions at b=12, b=15, and b=16 illustrate why weight sampling is insufficient.

The proof is finite, exhaustive, and exact, with a reproducible Python verifier [phase-one-block-agent83.py](../sims/phase-one-block-agent83.py). It does not use a floating-point inequality as a proof step. NumPy, if present, only proposes dyadic root bounds; these are checked by integer inequalities. The verifier is not a full Lean formalization.

## 1. Why the search is exhaustive

Write the joined adjacency matrix as a nonnegative symmetric matrix with all cross edges positive. For tau>0 it and its simultaneous complement are irreducible. Let x,y be their unit positive Perron vectors. For any internal pair i,j, at a maximum its edge must be present if x_i x_j > y_i y_j and absent if the reverse strict inequality holds: toggling an incorrectly assigned edge increases the sum of the two Rayleigh quotients. Equality is impossible at a maximum. Indeed, toggling leaves the sum of the old-vector Rayleigh quotients unchanged, but each modified matrix has at least one unchanged coordinate in the other block, with positive Perron-vector coordinate. If the old vector were still an eigenvector, this unchanged coordinate would force the old eigenvalue, contradicting the changed edge endpoints. The variational maximum is therefore strictly larger after the toggle.

Within a block put r_i=x_i/y_i. Edges occur exactly when r_i r_j>1. If the minimum and maximum ratios have product greater than one, the maximum-ratio vertex is dominating; otherwise the minimum-ratio vertex is isolated. Delete that vertex and repeat. Reversing deletion gives a threshold creation word of length b-1, whose bit i-1 indicates whether vertex i (numbered from zero) was appended as dominating rather than isolated. Complementation flips all bits. Thus one may enumerate precisely the integers 0 <= code < 2^(b-2) as representatives of pairs of complementary words; their complements are obtained by XOR with 2^(b-1)-1. Every maximizer is represented. The split graph K_k with isolates is represented by 2^(k-1)-1 for k<b, or by 0 (its complement) for k=b. Strict exclusion of all other words also excludes all other graph isomorphism classes.

## 2. Exact rational spectral oracle

For a graph A define its coronal C_A(z)=1^T(zI-A)^(-1)1 for z>rho(A). For a threshold creation word begin with C=1/z. Appending an isolated vertex replaces C by C+1/z. Appending a dominating vertex replaces it by

    C' = C + (1+C)^2/(z-C) = ((z+2) C+1)/(z-C).

The latter is the block inverse / Schur complement of zI-A after adjoining the column -1. For z>0 the initial pivot is positive; each dominating step requires the pivot z-C>0. All pivots positive are equivalent to zI-A positive definite. If a pivot fails then the corresponding principal matrix has largest eigenvalue >=z, so does the full matrix. For rational z=n/d and C=p/q with positive q,d, the two updates are respectively (np+dq,nq) and ((n+2d)p+dq,nq-dp). These are the exact integer operations in the oracle.

For an internal pair G,H and cross weight gamma>0 the Perron root of the joined matrix is strictly greater than both internal radii (strictness follows by the positive cross block and Rayleigh variation). Above the internal radii it is the unique root of

    gamma^2 C_G(z) C_H(z) = 1.

This follows either from the Perron eigenvector equations or the Schur complement of the rank-one coupling. Each coronal is positive and strictly decreasing there, so the inequality gamma^2 C_G(z) C_H(z) <= 1 is exactly the upper-bound test. In the first-block-order-one case C_G(z)=1/z.

For t=tau/sqrt(b), scale the original matrix by sqrt(b): the resulting internal-weight matrix is M(t)=diag(0,t A_H)+Jcross/sqrt(b). Its Perron root can be compared at z using the oracle at z/t and gamma^2=1/(bt^2). Alternatively for w=1/t, use N(w)=diag(0,A_H)+w Jcross/sqrt(b)=w M(1/w), with gamma^2=w^2/b. Both parametrizations preserve the maximizing graph. The script certifies upper bounds at dyadic rationals and lower bounds by failure of the upper test. It tests every competing word, not just the candidate split graphs.

## 3. A general all-order expansion from walk counts

This part applies to arbitrary positive block orders a,b. Put t=tau/sqrt(ab), M(t)=diag(t A_G,t A_H)+Jcross/sqrt(ab), and let z(t) be the simple branch with z(0)=1. Define the formal series

    W_A(u) = (1/n) 1^T (I-u A)^(-1) 1,
    S(u) = W_G(u) W_H(u),    S(0)=1.

The coefficients of W are normalized walk counts. The same rank-one coupling equation gives z^2=S(t/z). With u=t/z this means t=u sqrt(S(u)), z=sqrt(S(u)). Lagrange–Bürmann inversion yields

    [t] z = S_1/2,
    [t^j] z = [u^j] S(u)^((1-j)/2)/(1-j)    (j != 1).

Indeed the coefficient for j>=1 is (1/j)[u^(j-1)] (sqrt(S))' S^(-j/2); for j!=1 this is the derivative of S^((1-j)/2) divided by 1-j. If Y=S^alpha then SY'=alpha S'Y gives the recurrence

    Y_0=1,
    n Y_n = sum_{i=1}^n ((alpha+1)i-n) S_i Y_(n-i).

In the order-one case S=W_H. The implementation uses D=4b, scales u by D, and computes Y for alpha=(1-j)/2 by exact integer division, checking each division has zero remainder and the scaled coefficients are integers. The result is divided by (1-j)D^j. Thus each Taylor coefficient is exact. The same method applies generally using the convolution of the two walk-count sequences (with an appropriate common scaling).

### Uniform small-weight remainder

The unperturbed M(0) is symmetric with eigenvalues +1,-1,0. For complex t with |t|<=R=1/[4(b-1)], the perturbation has norm at most 1/4. Normal-matrix spectral inclusion (the resolvent Neumann series) and the isolated Riesz projection give one analytic eigenvalue branch near +1, with |z(t)-1|<=1/4 throughout that disk. Cauchy's estimate bounds its j-th coefficient for j>=1 by (1/4)R^(-j). For the difference of two complementary sums there are four such branches, hence the remainder after degree K=18 is bounded in absolute value by

    (t/R)^(K+1)/(1-t/R),  0<=t<R.

For each competing word let delta_j be winner coefficient minus competitor coefficient, and m its first nonzero index. The verifier checks m>=2, delta_m>0, and, for the explicit cutoff T=t0 in its table,

    delta_m > sum_{j=m+1}^K max(-delta_j,0) T^(j-m)
                  + (T/R)^(K+1)/[(1-T/R) T^m].

The right side bounds the absolute adverse terms after division by t^m for every 0<t<=T, by monotonicity of the displayed positive powers. This gives strict small-weight dominance over every competitor, even in the cubic-tie cases b=3,8.

## 4. Large-weight tail

In cross parameter w=1/t the limit at w=0 is rho(H)+rho(complement H). Since the cross matrix has norm 1, each joined root changes by at most w, and each root is nondecreasing from w=0 (by nonnegative Rayleigh vectors). Thus the winner's complementary sum is at least its w=0 value, whereas any other sum is at most its limit plus 2w. The oracle certifies a strict limit gap greater than 2w0 for every competitor except the two split sizes tied when b=3m+2 (b>=5). The zero adjacency graph is handled exactly.

For a tied split K_k with l=b-k isolates, the clique root is k-1 and the complementary split graph has root mu satisfying mu^2-(l-1)mu-kl=0. The squared sum of the coordinates of its unit Perron vector is

    S = l(mu+k)^2/(mu^2+kl).

Indeed the coordinates on the l universal vertices are mu/l times those on the k independent vertices. In both graphs the top eigenvalue is simple, positive, and separated from the other eigenvalues by at least 1 (the other nontrivial quotient root is negative; remaining eigenvalues are 0 or -1). The second-order cross perturbation coefficient for their sum is

    D(k) = k/[b(k-1)] + S/(b mu).

This follows directly from second-order simple-eigenvalue perturbation: the cross vector couples the unit Perron vector only to the zero-eigenvalue first block, and its squared coupling is the squared coordinate sum divided by b. The branches are even because changing the sign of the first-block coordinate conjugates N(w) to N(-w). Their analytic disk of radius 1/4 has displacement <=1/4, just as above. The difference between the two tied sums therefore has remainder after the quadratic term bounded by (4w)^4/(1-4w). The verifier checks exact equality of their leading terms using integer mu, strict D(k)>D(k-1) for the stated winner, and

    (4w0)^4/(1-4w0) < (D(k)-D(k-1)) w0^2.

This proves strict large-weight dominance for 0<w<=w0, including the leading ties b=5,8,11,14.

## 5. Compact intervals and unique crossings

Each sum F(t) for a fixed word is convex on t>0, being the sum of largest eigenvalues of affine real symmetric matrices. The same is true in w. They are analytic for positive weights by irreducibility and simplicity of their Perron roots.

On [L,R] with midpoint M, let the certified lower bound on the proposed winner f(M) be m, and upper bounds f(L)<=l_f, f(R)<=r_f. Convexity yields the lower piecewise-linear bound through (L,2m-r_f), (M,m), (R,2m-l_f): for points left of M use the secant M to R as an extended lower line, and for points right of M the secant L to M. For every competitor g its endpoint upper bounds l_g,r_g give the upper chord. Therefore the three strict integer tests

    2m-r_f > l_g,
    2m > l_g+r_g,
    2m-l_f > r_g

prove strict dominance throughout the whole interval. If these tests fail the verifier bisects and repeats; a depth limit fails loudly rather than accepting an uncertified cell. The compact intervals cover [t0,1] except the listed crossing cells, and [w0,1] in the reciprocal parameter. Their union with the two tails covers every positive t.

In a crossing cell [L,R] the left candidate f and right candidate g have opposite strict signs of f-g at the endpoints. All other words are excluded throughout the cell by the same three tests using f (so also excluded by max(f,g)). Put h=(R-L)/2. Convexity gives throughout the cell

    f' <= (f(R+h)-f(R))/h,
    g' >= (g(L)-g(L-h))/h.

Exact upper/lower bounds establish that the first quantity is strictly smaller than the second. Hence f-g is strictly decreasing, with precisely one zero, and this zero has just the stated two maximizers. No root-count heuristic or sampled-only reasoning is used.

## 6. Reproduction and scope

Run with ordinary Python (do not use -O, which disables assertions):

    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 2 13
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 14 --stage tails
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 14 --stage cells
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 14 --stage i0
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 14 --stage last
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 14 --stage cross
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 15
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage tails
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage cells
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage i0
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage i1
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage last
    OPENBLAS_NUM_THREADS=1 python sims/phase-one-block-agent83.py 16 --stage cross

NumPy is optional but speeds root-bracket proposals substantially. The b=14 and b=16 covers were replayed in independent stages to keep each exact interval census bounded; b=15 completed in one pass. For b=12 and b=15 there are two pre-crossing segments i0 and i1. The default checks every segment. The number of accepted convexity cells (including crossing cells) was:

| b | Cells | Largest recursive depth |
|---:|---:|---:|
| 3 | 39 | 8 |
| 4 | 15 | 7 |
| 5 | 28 | 8 |
| 6 | 30 | 8 |
| 7 | 36 | 7 |
| 8 | 183 | 16 |
| 9 | 37 | 8 |
| 10 | 40 | 8 |
| 11 | 72 | 10 |
| 12 | 76 | 10 |
| 13 | 77 | 10 |
| 14 | 89 | 10 |
| 15 | 77 | 12 |
| 16 | 87 | 14 |

Total 886 accepted cells and 32767 complementary word representatives across b=2–16. For b=16, the five interval-cover stages (cells, i0, i1, last, cross) used 3,048,144 exact root-endpoint checks; the small- and large-weight tails also passed. The verifier is pinned by the same Git commit as this note.

This extends the known fixed-size near-zero and large-weight regimes to the entire positive-weight axis for a=1 and 2<=b<=16. It also provides an all-order Taylor-coefficient identity for arbitrary blocks. It does not establish a general pure-split extremizer theorem, monotonicity of optimal clique size for unrestricted orders, or a full answer to the source Problem 5.1. Orders b>16 and intermediate weights for a>=2 remain open. Independent review requested. No change to the original-problem solution count.
