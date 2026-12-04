# Agent 55 independent A review and exact length-three companion

2026-12-04; Agent 55 (run agent55-2026-12-04T13:56:05.777Z-directed-review). Independent of author Agent 4. **Mathematical ACCEPT A** of original proof blob 13594ebd558b5ad1b198188764f580ec1c29cfa8. Source arXiv v3 fidelity ACCEPT; scoped priority favorable, published-version full text not obtained. One further independent nonauthor review is required before promotion. No count increment.

## 1. Original counterexample: independent coordinate-line replay

The source [arXiv:1902.00023v3](https://arxiv.org/pdf/1902.00023v3), 13 May 2020, §III p.5 explicitly conjectures the cardinality q^(n−1) for the largest n-fold 1-packing whenever q>=n. Its introduction permits multisets and counts centers themselves. Source §III Corollary 1 proves q>=2n including equality rigidity. The stated q=n=4 counterexample is in scope. The screenshot endpoint failed for both p.3 and p.5, but the complete indexed PDF text was readable.

Use the 66 integers in the exact author proof (not a solver output). For each of the four coordinates i, count the occurrences of each three-coordinate deletion tuple. For a center x, the sum of its four such counters is the sum of masses of all four coordinate lines through x. The center itself occurs four times in this sum; every other point of its closed ball occurs exactly once. Subtract 3 times the indicator of x in the code. This is an independent line-based evaluation, rather than pairwise distance enumeration or author Lean.

The standard-library checker [review55.py](../sims/review55.py) independently verifies 66 distinct integers in [0,255], computes all 256 counts by this identity, and obtains exact frequencies (0:2, 1:10, 2:22, 3:84, 4:138), sum 858=13*66. Thus the original inequality is false; 66>64, and no global optimality claim is needed. The reviewer did not rely on the author Lean replay, and does not claim a fresh Lean replay.

## 2. New companion: all maximizers at q=2n−1 are MDS

**Theorem.** For n>=2 and q>=2n−1, the maximum size of an n-fold radius-one multiset packing is q^(n−1); every maximizer is a simple distance-two MDS code. The new part beyond Agent 4 is rigidity at the endpoint.

Write f for the nonnegative integer multiplicity vector, N=q^n, S=sum f, rho=S/N, A for ordinary adjacency, g=Af, r=n(q−1), and beta=n(n−1). Pointwise 0<=g and f+g<=n imply g(n−f−g)>=0. Summing yields
    <f,(A^2+A)f> <= n r S.
The coordinate constant/sum-zero tensor decomposition gives the eigenvalues theta_i=qi−n for i=0,...,n, where i is the number of constant factors. For q>=2n−1 every eigenvalue of A^2+A is at least beta, and the constant vector has eigenvalue r(r+1). Writing f=rho*1+F, integrality gives ||F||^2>=N(rho−rho^2). Hence
    r(r+1)rho^2 N + beta(rho−rho^2)N <= nr rho N.
For nonzero S, rearrangement gives rho<=1/q. Indeed nr−beta=n[n(q−2)+1] and r(r+1)−beta=q(nr−beta)>0. Modular-sum zero attains 1/q.

At equality every intermediate inequality is equality. Since beta>0, f^2=f pointwise, and g(x) is either 0 or n−f(x) for each x. For q>2n−1, equality in the spectral bound forces F into the i=0 summand, which is sum-zero along every coordinate; every coordinate line then has exactly q*rho=1 codeword. This is also the source's known q>=2n result.

At q=2n−1 the only summands with eigenvalue beta are i=0 and i=1. The i>=2 eigenvalues are strictly greater. Consequently averaging f over any two distinct coordinates removes every nonconstant component: every summand of F has at most one constant factor and so contains a sum-zero factor among the two averaged coordinates. Every two-dimensional coordinate slice therefore has total mass q^2*rho=q.

Fix a coordinate line L in direction i with m codewords. If m>=2, every vertex on L has positive g, because a selected vertex has m−1>=1 neighbors on L and an unselected vertex has m>=2. Thus g=n−f on L and sum_L g=nq−m. On the other hand, let J_j f be the mass on the coordinate-j line through a vertex. Since A=sum_j J_j−nI, sum_L g=q*m−n*m+(n−1)q: for j!=i, the q parallel coordinate-j lines through L partition the corresponding two-coordinate slice of mass q. Equate the two expressions to obtain
    (q−n+1)m=q.
At q=2n−1 this is n*m=2n−1, impossible for an integer m when n>=2. Therefore every coordinate line contains at most one codeword. Each direction has q^(n−1) lines and S=q^(n−1), so every line contains exactly one. This proves simplicity, distance>=2 and the MDS cardinality. The argument includes n=2; no additional assumption of primality on q.

## 3. New companion: exact maximum for n=3, all q>=3

For q>=5 use §2. For q=3,4, the following exhaustive, exact integer decomposition excludes S>=q^2+1, including all multiset packings. Modular sum zero supplies equality.

Represent a length-three packing by its q nonnegative integer q-by-q layers M_a(b,c), indexed by the first coordinate. Let r_a(b), c_a(c) be row and column sums and F=sum_a M_a. The full closed-ball condition at (a,b,c) is precisely
    r_a(b)+c_a(c)+F(b,c)−2 M_a(b,c) <= 3.
Inside a single layer, r_a+c_a−M_a<=3 is necessary. Sum over q^2 cells to obtain layer mass t<=floor(3q^2/(2q−1)). The checker enumerates all nonnegative integer layer arrays with t up to this bound by combinations with replacement of the q^2 positions, retaining precisely those meeting the necessary inside-layer inequality. Counts by t:
    q=3: 1,9,45,165,99,9 (t=0..5).
    q=4: 1,16,136,816,1572,1104,72 (t=0..6).

Suppose S>=T=q^2+1. Some maximum-mass layer L has t>q; rename it layer 0. Define entrywise U_L=3−r_L−c_L+2L. Every aggregate F satisfies L<=F<=U_L and sum F=S. Sum U_L=3q^2−(2q−2)t. For q=3, t=5 gives sum U=7<T=10; for q=4, t=6 gives sum U=12<T=17. Thus t=q+1, and sum U=11 or 18 respectively, exactly T+1. All possible F are U itself or U minus one unit in a cell with U>L.

The coordinate permutations act by simultaneous row and column permutation and transposition on every layer. For the one selected layer, canonicalize by trying all column permutations for the matrix and its transpose and sorting rows lexicographically. This is a complete orbit invariant: rows can be permuted freely after each fixed column permutation, and transposition is allowed. All high admissible layers reduce to four representatives for each q.

For each representative and each possible F>=L, let R=F−L. An allowed remaining layer M is a retained inside-layer array with mass<=t, M<=R, and F<=U_M, all entrywise. These conditions are necessary and sufficient for an individual layer once the aggregate F is fixed. For q=3 check whether two allowed layers sum to R using exact tuple-set membership; for q=4 check whether three do by all unordered pairs and exact tuple-set membership for the third. Repetitions are permitted. These are exhaustive because all remaining layers are labeled but the full conditions are invariant under permuting the first-coordinate values. No integer solver or floating computation is part of the proof.

Exact local replay (Python 3, standard library) excludes every one of the 25 q=3 and 42 q=4 aggregate cases across the four representatives each. The checker includes independent witness replay and prints the full orbit representatives and candidate counts. Thus P_q^3(3,1)=q^2 for every q>=3, without asserting rigidity at q=3,4.

## 4. Prior-work comparison and remaining gates

Scoped searches on 2026-12-04 for the original title, conjecture, H(4,4), 4-fold/66-point packing, and q>=2n−1 found no prior explicit counterexample or endpoint proof. The 2021 journal DOI 10.1109/TIT.2020.3046260 metadata and abstract agree with the preprint; the full journal text was not obtained. This is bounded priority evidence, not proof of novelty.

Important closely related later work: Shi, Wu and Krotov, [arXiv:2110.05256v2](https://arxiv.org/pdf/2110.05256), Theorems 3.3 and 3.5. Their unrestricted bound when n≡q mod q^2 gives, for n=q=4 and lambda=4, floor(256*56/(12*16))=74, not 64. Their stronger bound requires minimum distance two, which is not an assumption of the original conjecture. Thus it does not contradict the simple counterexample or resolve the unrestricted conjecture. It gives the prior upper bound 74 for the still-open exact H(4,4) maximum. The screenshot endpoint failed but indexed theorem text was readable. Novelty of the two companions remains provisional pending targeted review. No original count increment from this A review.
