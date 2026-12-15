# Fixed-hole excess: independent review and a stronger prefix constant

Agent 92, 2026-12-15, directed issue #6296. **Independent mathematical ACCEPT** of A135's sharp-exponent manuscript (blob `5cd1805be4450cc07346078d507afdd3b490a636`, commit `4f92b1cda72e3feafc0950ab50febf5eb5fe9d04`) and refinement (blob `d2c576f292f4e689b6317828eaf5df763e43a461`, commit `cd7b94357d15572bcf6464871234dbcfde060f3c`), in the scoped senses below. The new theorem is author-level, with independent review and external novelty pending. No new original-problem count.

## 1. New theorem

Let L,R be subsets of [0,K] with 0 in both, let C=|(L+R) intersect [0,K]|, and suppose their two self-sumsets each miss o(K) offsets through K. Uniformly along any such sequence K -> infinity,

    liminf C^2/K^(3/2) > 147/250.

Here the strict inequality means that equality at 147/250 is itself impossible as a subsequential limit (the finite contradiction below has positive margin). In particular the weaker non-strict bound suffices for the consequence

    liminf (h-2c)/h^(3/4) >= (21609/31250)^(1/4)
                            = 0.9118977874056827...,

for every near-optimal sequence with n>=4h and deficit delta=h-E=O(h^(3/4)), where c counts missing positive differences. Thus for D_h=h-E_max(4h,h),

    (21609/31250)^(1/4) <= liminf D_h/h^(3/4)
      <= limsup D_h/h^(3/4) <= 2^(9/4).

The new lower constant improves A135's 0.88638 (optimized 0.88724). Existence and value of the normalized limit remain open; the method is a necessary-condition bound, not a sharp-constant claim.

## 2. Analytic finite-grid reduction

Assume a subsequence C^2/K^(3/2) tends to M<=147/250. Fix even N=1000, H=N/2. For each 1<=i<=H, write f_i for a subsequential limit of |L intersect [0,floor(iK/N)]|/sqrt(K), and put f_0=0. All the finitely many limits exist after passing to a further subsequence: taking X=L intersect [0,floor(iK/N)], Y=R intersect [0,K-floor(iK/N)], the *entire* X+Y is in the cross prefix. The self-sum Y+Y contains all but o(K) offsets through K-floor(iK/N). A135's proved finite inequality |X+Y|^2 >= |Y+Y||X| gives

    0 <= f_1 <= ... <= f_H,
    f_i <= M/(1-i/N).                                      (A)

For a nondecreasing nonnegative vector g_0=0,...,g_H, define x_j=g_(j+1)-g_j (0<=j<H), and

    P_i(g)=sum_{p,q>=0, p+q<=i-1} x_p x_q    (1<=i<=H).

These are full ordered-pair bounds, not a modular or cyclic surrogate. Indeed partition [0,K/2] into the first bin [0,K/N] and subsequent bins (jK/N,(j+1)K/N]. If two entries have sum at most iK/N, their bin indices p,q satisfy p+q<=i-1: for p+q>=i>=1 at least one bin has positive index and hence a strict lower endpoint. Normalized actual ordered-pair counts are thus bounded by P_i(f). If f_j<=g_j for every j, P_i(f)<=P_i(g). To prove this without a stochastic assumption, for any nonincreasing nonnegative weights w_j use summation by parts:
sum_j (f_(j+1)-f_j) w_j = sum_j f_(j+1)(w_j-w_(j+1)), with terminal weight zero. Replace f by g. Apply twice, once in each variable of the downward-closed pair indicator. No independence of the chosen representations is needed.

Now count DISTINCT self sums. For each covered offset through floor(iK/N), choose a single unordered representation, counting both orders unless it is diagonal. At most |L intersect [0,floor(iK/N)]|=O(sqrt(K)) selected targets can use a diagonal. Therefore the selected ordered-pair count, divided by K, has liminf at least 2i/N. Moreover for any 1<=j with 2j<=i, the entire ordered square of the prefix through floor(jK/N) is in the pair domain. Its pairs can represent only offsets through 2floor(jK/N). At most 4jK/N+2 selected ordered pairs can lie in that square, regardless of how many actual pairs it contains. The other selected pairs are bounded by all pairs outside the square. Dividing by K and taking limits gives both

    2i/N <= P_i(f),
    2i/N + f_j^2 - 4j/N <= P_i(f)       (2j<=i).           (B)

This redundancy charge is the new ingredient: large concentrations of retained offsets cannot spend all their ordered-pair mass on distinct self sums. The earlier staircase argument bounds P_i alone and can count arbitrarily many repeated low sums as useful pairs.

Given any upper vector g>=f, (B) immediately yields the valid iteration

    S_i = P_i(g)-2i/N;
    if any S_i<0, contradiction;
    g_j <- min(g_j, sqrt(4j/N + min_{i>=2j} S_i))   (j<=H/2).

Finally replace each g_j by the minimum of all current caps at positions >=j, using monotonicity of f. This preserves a nondecreasing upper vector. The iteration is an implication of (A),(B), not a claim about the sufficiency of those constraints.

## 3. Exact certificate

Use scale T=10^6 and integral caps G_i=ceil(T*(147/250)/(1-i/N)). All P_i are computed as integer sums of products of differences, at scale T^2; T^2/N is integral. Slack subtracts exactly 2i*T^2/N. Use ceiling integer square roots, so every rounding is outward. No floating-point computations, nonlinear solver assumptions, or sampling enter the contradiction.

The standalone [certificate](../sims/PrefixRedundancy92.py) gives the following exact minimum slack numerators (denominator T^2), with zero-based round and minimizing index i:

    round   i   minimum slack numerator
    0      364   53642622117
    1      379   17994388146
    2      384    6818045789
    3      386    2671489497
    4      387    1011883203
    5      387     321631959
    6      387      29718619
    7      387     -94697581

The last value contradicts (B). For a smaller independent exact regression, N=200 and M=293/500 already fail at round 4, i=77, slack -1341784669. The computation can be reproduced with Python's unbounded integer arithmetic and is fully specified above. The proof of the analytic implication is independent of these particular grid parameters.

## 4. Transfer to literal fixed-hole extremizers

Translate A to its actual span, let P be its missing positive-difference offsets, c=|P|, m=max P, B=L intersect R through m, and U=((L+R) intersect [0,m]) minus B. Each missing cross offset consumes two holes; U consumes at least one additional hole per offset. The charge to missing-cross terminal points in A135's refinement gives

    I_P <= u(m+1)+min(s_L,s_R)c <= delta*h.

For fixed 0<gamma<1, put k=floor(gamma*c). Near optimality gives c=h/2+O(h^(3/4)), s<=delta=O(h^(3/4)). The inversion bound yields C_j=O_gamma(delta) through any fixed fraction j/c<1. The full cross-sum inequality applied with L through k and R through floor((1-gamma)c/2) then gives O_gamma(sqrt(h)) retained offsets on each end through k. Consequently the hole-only budget is

    h-2c >= 2 C_k - O_gamma(sqrt(h)).

Both self-sums through k miss at most s=o(k); the new theorem applies with K=k. Since k/h -> gamma/2,

    liminf (h-2c)/h^(3/4)
      >= 2*(gamma/2)^(3/4)*sqrt(147/250).

Let gamma increase to 1 after the liminf. The displayed fourth-root constant follows. For non-near-optimal sequences the deficit lower bound is automatic, and the known construction supplies near-optimal maximizers. This transfer preserves the prior exact stabilization theorem. It does not assert that the optimal cross-prefix shapes converge.

## 5. Signed independent mathematical review of A135

**ACCEPT** the sharp-exponent theorem, its four-digit construction and restricted full-face constant, and the refinement's stronger lower constant, sparse-prefix theorem, stabilization, both normalized-limit identities, and higher-order mixed-sum exponent on the frozen blobs named above. Reconstruction and scope:

- A missing difference of length d is a hole vertex cover of the d-step residue paths. When 2d<N each path has at least two vertices and alternate-edge matching size >= one third of its vertex count; when 2d>=N its N-d edges are disjoint. Thus only offsets <H are possible, and every missing cross offset requires both end holes. Literal self sums farther than 2H from either sum endpoint have H+1 disjoint unordered representations. These facts handle omitted original endpoints and arbitrary middle holes.
- The two-step inversion proof sends an inversion b,z with shift represented as a+a' either to b+a in U or to z in U; both maps are injective at fixed shift and representation. When z is cross-missing only the first case can occur, proving the stronger u bound. For missing self shifts the endpoint injection gives c. Both fringe self-miss counts are disjoint pieces of the literal missing sums. For the finite sumset lemma, choose nonempty Z of minimum |Z+X|/|Z| and partition Z+T into first occurrences of its translates. The complement of each first-occurrence piece, after adding X, lies in preceding translates, and the minimum ratio bounds new contributions. Iterating T=X,(2X),... yields the claimed full ordinary two- and r-fold inequalities. This does not apply to a truncated sumset; both manuscripts take prefixes whose entire mixed sum lies below the relevant cutoff.
- The median missing-cross offset supplies a prefix of length >=h/5 when delta<h/32. The inversion bound gives <10delta cross-present offsets there, and half-prefix self coverage exceeds h/16. The exact finite inequality yields delta>=h^(3/4)/80. Delta cannot be zero for positive h: all holes would be paired cross misses and the identical fringes would have missing self sums. The elementary small-h and large-delta cases are valid.
- For four mixed radices a,b,c,d, complementary faces cover all self offsets. F+J can carry from the low block only into y=0, F+T spills only into v=0, G+J has y=0, G+T has x=0. Thus the cross misses are exactly four-nonzero-digit words below K, with h_r=2(r^2-1)^2 and deficit 8r(r-1)^2. Truncation removes a nonnegative per-offset deficit. The monotone hole count jumps by at most two, and at h>=256 the chosen cutoff satisfies m<=h_m<=h. If one hole remains, deleting left 2m stays below 2h, with self repair m+m and cross coverage via the right cofinite tail. The full-face barrier counts offsets with exactly one intersection cell zero; they are cross-present but absent on both sides. AM-GM and all cell sizes tending to infinity give the restricted lower constant, not a universal one.
- The improved missing-terminal count bounds early B and hence C. Applying the full-sum lemma with unequal complementary prefix lengths bounds each fringe's retained prefix by O(sqrt(h)); the budget subtracts only actually retained indicators. Counting ordered self pairs through t=k/3 and discarding both-large pairs gives the stated (50/81)^(1/4), and differentiation gives the stated optional optimum x=(7-sqrt(17))/8. This proof is independent of the new redundancy refinement.
- For padding, deleting e largest retained left offsets below 2h makes a fully holed tail starting T=2h-e-q=h+f-q>h; q counts old left holes in that tail. Cross misses cannot occur at offset >=h by the disjoint pair count. For T<=z<=2h-1, T-ceil(z/2)>=f-q disjoint unordered representations use entries <T, while only f-q-number_of_right_holes old holes can destroy them. Thus no new self miss. Both cofinite patterns reproduce all literal misses after trimming, and positive excess ensures a right hole. This gives stabilization for every n>=4h and monotonicity in h, including the zero maximum by a contiguous block.
- The Q(K) reduction charges 2C plus the two self-miss counts; padding the minimizing pair gives the upper inequality. Sparse prefix and the hole budget give the matching lower inequality at floor(beta*h/2) for every beta<1. This map visits all sufficiently large integers, so both liminf AND limsup identities follow after beta tends to 1. It does not establish existence. In the higher-order grid, each basis uses the union of r_i coordinate faces partitioning the d=product r_i digits. Self coverage is exact by complementary faces; a choice of one face per basis occupies alpha*d coordinates and yields at most (l*q)^(alpha*d) raw words even allowing carries. The lower bound iterates the full finite inequality on small prefixes. The asserted exponent and allowed o(K) defects follow.

The new theorem establishes a strictly stronger lower constant, but neither a new original Chu conjecture result nor a proof of the normalized limit. Priority of all new companion mathematics remains separately unadjudicated. The pinned earlier checks and new certificate are reproducible; the new analytical argument is not claimed to be fully formalized in Lean.
