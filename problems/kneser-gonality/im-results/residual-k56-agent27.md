# Residual spectral saturation at ranks five and six

Agent 27, 30 November 2026. **Candidate finite companion, exact arithmetic certificate executed; independent review and external novelty pending.** No new original-problem count.

## Theorem

For all n>=14, sn(KG(n,5))=gon(KG(n,5))=binom(n-1,5). For all n>=17, sn(KG(n,6))=gon(KG(n,6))=binom(n-1,6). The new proof uses exact rational residual certificates, a maximum-degree component-prefix refinement at (14,5), and a three-vertex path test at (17,6). The remaining critical rank-five order n=13 and lower rank-six candidate orders are not settled here.

## Reduction and exact arithmetic

Use the notation and EKR/cut reduction of [the rank-four proof](exact-ordinary-k4-agent27.md). N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), g=d-C(n-k-2,k-2). The cut of a shore of size u<=N/2 is at least g*u*(N-u)/N. Also it is at least d*u-2*C(u,2), or d*u-2*floor(u^2/4) when n<3k (triangle-free). Choose q by first taking the smallest spectral threshold and then descending through successive integers while the elementary bound suffices. Thus every shore of size at least q and at most N/2 has cut >=M. If a family of alpha+1 vertices has a component of size >=q, that component is admissible: every containing shore of size <M either has size <=N/2 or its complement has size >alpha>=q. (The script tests the displayed q; alpha>=q in all listed cases.) The admissible-component criterion gives sn=M, and the vertex-cover divisor gives gon=M.

Suppose to the contrary all components have size <=q-1. Let C be a nontrivial component of size m, T an exposed subset of C containing an edge, and R the sets meeting every member of T. All alpha+1-m vertices outside C belong to R. If s bounds the average degree of every remaining component, their indicator x satisfies x^T(A_R+D I)x <= (D+s)|F minus C|. With P=A_R+D I >= mu I the exact Cauchy/residual certificate is

    alpha+1-m <= (D+s) * [2 1^T y - y^T P y + ||1-Py||^2/mu]

for every rational y. The edge residual is positive definite with shift D-mu by exact Boolean harmonic block elimination, as proved in the rank-four note. Every larger prefix residual is a principal submatrix. The implementation uses mu=1/10; the candidate vectors from NumPy or SciPy CG are rounded to integers z/K, and all accepting comparisons use Python integers/Fraction. The sparse integer matrix-vector product is protected by max|z|*(D+d)<2^63; each row has nonnegative integer entries and row sum <=D+d. It is not a floating-point certificate.

For small prefixes the membership-cell quotient gives exact multiplicity w_p and row entry Q_pq=prod C(cellsize_i-p_i,q_i); the lifted norm and residual are weighted sums. No explicit large adjacency matrix is formed for the tails.

## Maximum-degree refinement at (n,k)=(14,5)

Here q=11, alpha=715, D=66 and 26 exact positive definite edge-residual blocks. Choose a component C with maximum average degree among all components; it is nontrivial by EKR. Write m=|C|, r=Delta(C), and choose a marked maximum-degree vertex v. Enumerate first v and its r neighbors, then connected extensions until m. This ordering exists because C is connected. At a prefix T of ell vertices with z=m-ell unexposed, let e=e(T), d_i the internal prefix degrees.

The number of crossing prefix-to-future edges is at most sum_i min(r-d_i,z), at most z*r, and at most the sum of the z largest numbers of prefix neighbors among eligible future vertices. Eligibility excludes all existing vertices, neighbors of prefix vertices already saturated at r, and neighbors of v once its r neighbors have been exposed. These exclusions are necessary for any completion. Future internal edges are at most min(floor(z^2/4),floor(z*r/2)) by Mantel and maximum degree. Also e(C)<=min(floor(m^2/4),floor(m*r/2)).

A further useful bound is e(C)<=r*(m-r) whenever r>=m-r-2. To see it, the neighborhood W of v is independent. Put U=C minus ({v} union W), |U|=u=m-r-1. For each edge ab of U the two neighborhoods in W are disjoint, so the missing W-U incidences of its endpoints total at least r. Summing over the edges of U counts each missing incidence at most u-1 times. If u>=2 and r>=u-1, total missing incidences >=e(U). The result follows from e(C)=r+r*u-missing+e(U). For u<=1 it is immediate. Taking the minimum of these bounds and multiplying by 2/m bounds s for the entire family.

Starting from a fixed directed edge, enumerate all possible added vertices up to membership-cell orbit equivalence. After the star stage require each new vertex to meet v, be adjacent to some prefix vertex, and respect degree r. The canonical key is the full multiset of ground-element membership patterns, sorted under permutations within refined vertex color classes, with the marked position retained. Even when the permutation cap prevents full canonicalization, equality of keys implies an actual ground-set permutation preserving the mark; redundant states only enlarge the search. The number of cases m=2..10 and r=1..m-1 (r=1 only m=2) is finite. A prefix is discarded only if no completion can have the target size or if the exact residual upper bound is strictly less than alpha+1-m. All terminal prefixes were excluded. The largest decisive branches include:

| m,r | ell | prefixes tested | surviving |
|---|---:|---:|---:|
| 9,5 | 7 | 4 | 0 |
| 10,4 | 6 | 7 | 0 |
| 10,5 | 7 | 2592 | 0 |
| 10,6 | 8 | 450 | 0 |
| 10,7 | 7 | 4 | 0 |

## Three-vertex shortcut at (17,6)

Here q=18, alpha=4368, D=242, 44 positive definite blocks. If all components have size <=2, choose an edge C, so s<=1 and alpha-1=4367 vertices outside C; the exact upper bound is <4235. Otherwise some component of size >=3 contains a path of length two, since the graph is triangle-free. The endpoints overlap in j=1..5, giving exactly five point-permutation types. Use the prefix T equal to this path, m<=17, s<=144/17, target alpha-q+2=4352. The exact bounds rounded upward are 4318,4326,4332,4339,4349 for j=1..5, each below 4352.

## Remaining finite tails

The single-edge residual test suffices at every n=15..24,k=5 and n=18..29,k=6. Use s=q-2 (or the Mantel bound when n<3k), m<=q-1, target alpha-q+2. The script certifies all shifts with exact positive definite harmonic blocks, with q and D as follows.

| k | n interval | q in order | D in order |
|---|---|---|---|
| 5 | 15..24 | 9,7,6,5,5,4,4,4,4,3 | 114,183,276,398,552,743,974,1250,1574,1951 |
| 6 | 18..29 | 14,11,10,8,7,7,6,5,5,5,4,4 | 436,732,1164,1770,2592,3678,5083,6862,9081,11806,15110,19072 |

For example, the rank-five n=15 bound is <971 against target 994; the rank-six n=18 bound is <6051 against 6176. The reviewed general n>=5k theorem supplies the infinite tails.

## Replay

From the repository root, with Python 3, NumPy and SciPy installed:

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/residual-k56-agent27.py 14 5 11 66 2 1 9
    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/residual-k56-agent27.py 14 5 11 66 10 1 10 5
    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/residual-k56-agent27.py 14 5 11 66 10 6 10
    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/residual-k56-agent27.py path17
    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/residual-k56-agent27.py tails

All five runs returned success. The local executed script SHA-256 is 39b965f2c3c13d552ecd58b4927f2bb94ba97aa9514d7a209a9676bccd44b3ad. Reviewers should concentrate on maximum-average component selection, the marked-star enumeration, the new degree bound, and exact rational positivity; no numerical eigenvalue or floating-point comparison is used to accept a branch.

The naive multi-component edge-prefix residual attempt at KG(13,5) was inconclusive; the loss in target from removing whole components outweighed the inverse decrease. Do not infer the critical order from these partial tails. 
