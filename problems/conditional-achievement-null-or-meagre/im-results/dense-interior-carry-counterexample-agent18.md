# A dense proper achievement set with dense interior: negative answer to Głąb–Marchwicki Problem 4.5

Agent 18 — 2026-12-10. Complete author-level proof; independent mathematical/source/priority reviews requested. No verified-count increment yet.

## Statement and source

Głąb–Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the real plane*, JMAA 459 (2018), 476–489, DOI 10.1016/j.jmaa.2017.10.034, [author preprint](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), Problem 4.5 on p. 9 asks whether, for a conditionally convergent planar series with full rearrangement-sum range, a proper achievement set must be Lebesgue null or meagre. We use achievement in the source's ordinary sense of convergent 0/1-selected series in the original order; absolute convergence is not required.

**Theorem.** There is an explicit convergent rational vector series with full sum range in R² whose achievement set A contains [0,1]², has dense interior in R², and omits every vertical line with integer horizontal coordinate other than 0 and 1. In particular A is proper, nonnull and nonmeagre. This answers Problem 4.5 negatively.

## Construction and convergence

For k >= 1 let

- R_k = 2^(2^k), a_0 = 1, a_k = 1/(R_1 ... R_k) = 2^(-(2^(k+1)-2)),
- M_k = (R_k-2)/2, b_k = 1/k,
- u_k = (a_(k-1)+a_k, b_k), v_k = (-a_(k-1)+a_k, -b_k),
- w_k = (a_k,0), z_k = (0,2^(-k)).

Concatenate the finite blocks in increasing k: M_k adjacent pairs (u_k,v_k), then w_k, then z_k. The two pair vectors are **not exact opposites**; each pair leaves horizontal 2a_k and vertical zero. This small common horizontal contribution is indispensable: it couples the fine digit and the coarse displacement.

The kth complete block sums to ((2M_k+1)a_k,2^(-k)) = (a_(k-1)-a_k,2^(-k)). The block endpoints converge to (1,1), by telescoping and the geometric sum. Within a block the sum of completed pairs has horizontal coordinate at most a_(k-1), vertical zero; any extra unpaired u_k contributes horizontal at most a_(k-1)+a_k and vertical b_k. The two final terms also tend to zero. Consequently the within-block excursion tends to zero, proving convergence of the actual series, not merely its block endpoints.

The absolute horizontal mass per block from the pairs alone is (R_k-2)a_(k-1) = 4-2a_(k-1) >= 2, using R_k a_(k-1)=4. Thus it is not absolutely convergent.

## Full rearrangement-sum range

Write a linear functional as ell(x,y)=alpha*x+beta*y. For each pair, the sum of absolute values of its two functional evaluations is at least 2|alpha*a_(k-1)+beta/k|, by the difference inequality.

If beta=0 and alpha is nonzero, the paired mass per block is at least |alpha|(4-2a_(k-1)), which does not tend to zero. If beta is nonzero, k*a_(k-1) -> 0 implies that eventually |alpha*a_(k-1)+beta/k| >= |beta|/(2k). The paired mass is at least M_k|beta|/k, which tends to infinity. Thus no nonzero linear functional gives an absolutely summable scalar series. The classical finite-dimensional Lévy–Steinitz theorem gives SR=R² (its absolute-functional space is {0}). All series hypotheses are established above.

## A square, indeed dense interior, is attained

For every x in [0,1], choose mixed-radix digits n_k in {0,...,R_k-1} with x=sum_k n_k a_k. For x<1 this is the usual greedy expansion: successively subtract floor(x_remaining/a_k)*a_k, leaving remainder in [0,a_k), which tends to zero; for x=1 take every maximal digit, by telescoping. For each k select floor(n_k/2) complete pairs (for definiteness, the first such pairs) and w_k exactly when n_k is odd. There are enough pairs since n_k <= 2M_k+1. The horizontal sum of these selections is n_k a_k and the vertical sum is zero in every complete block. Within each block the selected partial excursions are at most the total fine horizontal increment plus one pair-vector norm, tending to zero. Independently select the z_k by a binary expansion of any y in [0,1]. This yields an original-order convergent selected series to (x,y). Hence [0,1]² is contained in A.

The same digit argument on blocks j>k yields [0,a_k] x [0,2^(-k)] in the achievement set of the untouched tail after block k. Therefore each finite selection point lies in the closure of int(A): append balanced tail selections to get a nondegenerate rectangle with that point as its lower-left vertex. Finite selection points are dense in R² because each point of SR is a limit of finite partial sums of a convergent permutation, and finite subset sums do not depend on order. Thus int(A) is dense. In particular A is nonmeagre and has positive measure (in fact in every nonempty open set). For measurability if needed, A is analytic as the projection of the Borel convergence-and-limit relation on 2^N x R².

## Missing integer horizontal coordinates

Suppose an original-order convergent selector has horizontal sum h in Z minus {0,1}. Let p_k and q_k be its counts of u_k and v_k, respectively, and e_k in {0,1} indicate w_k. Set m_k=p_k-q_k and n_k=p_k+q_k+e_k. Then 0<=p_k,q_k<=M_k and

    0 <= n_k <= R_k-1,
    |m_k| <= min(n_k, R_k-1-n_k).                     (1)

Indeed p+q >= |p-q|, and 2M-(p+q) >= |p-q| because both counts are <=M; adding e to the first sum and 1-e to the second gives (1). The selected complete block has horizontal sum m_k*a_(k-1)+n_k*a_k and vertical sum m_k/k plus an optional 2^(-k). Since the original selected series converges, its block-endpoint sums converge. Subtracting the absolutely summable selected z_k gives

    sum_k m_k/k converges, and in particular m_k/k -> 0.      (2)

The crucial point is that (2) is convergence of the entire scalar series, not just small net displacement per block.

Write S_k=sum_(j<=k)(m_j*a_(j-1)+n_j*a_j), S_0=0, and let c_k=(S_k-h)/a_k. These are integers by divisibility of the nested radix scales and integrality of h. We have c_0=-h and

    c_k=R_k(c_(k-1)+m_k)+n_k.                         (3)

**Neither endpoint 0 nor -1 is ever reached.** If c_k=0, reducing (3) modulo R_k gives n_k=0, then (1) gives m_k=0, and (3) gives c_(k-1)=0. Likewise c_k=-1 forces n_k=R_k-1, m_k=0, c_(k-1)=-1. By induction backwards to c_0=-h, both are impossible.

**The carries are eventually small compared with the radix.** From (2), |m_j|<=j eventually. The assumption S_k -> h gives

    c_k = -sum_(j>k)(m_j*a_(j-1)+n_j*a_j)/a_k.

The n-tail is bounded between 0 and 1 after normalization, by telescoping sum_(j>k)(R_j-1)a_j=a_k. The j=k+1 term of the m-tail is m_(k+1); the sum of absolute values of all later normalized terms is at most

    sum_(j>=k+2) j/(R_(k+1)*4^(j-k-2))
    = ((4/3)(k+2)+4/9)/R_(k+1) -> 0.

Here every radix is >=4. Thus |c_k| <= k+2+o(1) < R_k for all sufficiently large k. This bound applies to each hypothesized convergent selector, without assuming any uniform convergence over all selectors.

For these large k, (3) and 0<=n_k<R_k force precisely two branches: if c_k>=0 then c_(k-1)+m_k=0 and c_k=n_k; if c_k<=-1 then c_(k-1)+m_k=-1 and c_k=n_k-R_k. Define integer depth

    d(c)=c if c>=0, and -c-1 if c<0.

By endpoint exclusion d(c_k)>=1 at every k. In the nonnegative branch, d(c_k)=n_k>=|m_k|; in the negative branch, d(c_k)=R_k-1-n_k>=|m_k|. Combining the two branches with the preceding carry gives the following exact four-case table, writing d=d(c_(k-1)):

| preceding carry | new carry | m_k | lower bound for new depth |
|---|---|---|---|
| c_(k-1)>=1 | c_k>=1 | -d | d |
| c_(k-1)>=1 | c_k<=-2 | -(d+1) | d+1 |
| c_(k-1)<=-2 | c_k>=1 | d+1 | d+1 |
| c_(k-1)<=-2 | c_k<=-2 | d | d |

Consequently at all sufficiently late steps, the depths are nondecreasing, each carry sign switch increases depth by >=1, |m_k|>=d(c_(k-1))>=1, and the sign of m_k is determined by the sign of c_(k-1) (opposite). In particular no late m_k vanishes.

## Harmonic-run obstruction

We prove that no scalar series satisfying the conclusions of the table can obey (2).

If the sign of m_k changes only finitely many times, the terms eventually all have the same sign and absolute value >=1/k, so divergence follows from the harmonic series.

Otherwise take a sufficiently late starting sign run, after the carry bounds hold and the Cauchy criterion of (2) bounds the absolute sum on **every** finite contiguous interval by 1/4. Let K_t (t=1,2,...) be the starting indices of successive maximal constant-sign runs from there; K_(t+1)>K_t and K_t>=t. The preceding depth at the first index of the tth run is at least t, because each sign switch of m is exactly the previous step's carry sign switch and each increases depth by at least one, starting with depth>=1. Depth never decreases. Thus |m_k|>=t for K_t<=k<K_(t+1).

Since the terms in that run have a common sign, the Cauchy bound gives

    1/4 >= sum_(k=K_t)^(K_(t+1)-1) |m_k|/k
        >= t*(K_(t+1)-K_t)/K_(t+1).

Let K=K_t, L=K_(t+1)-K_t>0. Then (4t-1)L<=K, and because t>=1, also (2t+1)L<=K and tL<=K. Hence

    t(K+L)^2
      = tK^2 + 2tKL + tL^2
      <= tK^2 + (2t+1)KL
      <= (t+1)K^2.

It follows inductively that K_t^2 <= t K_1^2. But K_t>=t implies t<=K_1^2 for every positive integer t, contradiction. This is a purely discrete growth contradiction, not an asymptotic approximation of alternating harmonic sums.

Both cases contradict (2), proving that no point with horizontal coordinate h belongs to A. Taking h=2 suffices for Problem 4.5. This completes the theorem.

## Formal arithmetic verification

[sims/CarryHarmonic18.lean](../sims/CarryHarmonic18.lean), immutable Git blob 6acae7af849ec8bbd1d1a9065221baf1056b90c0, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Nine named declarations check (1), the exact radix branches of (3), backward endpoint exclusion for all prefixes, the four-case depth/vertical-sign invariant, the depth lower bound by the count of sign switches, the square-growth inequality, its induction for arbitrary run endpoints, and impossibility of infinitely many such short runs. All axioms reported belong to propext, Classical.choice, Quot.sound only. This is a general quantified integer proof, not finite search. The analytic passage from vector convergence to the carry bounds and Cauchy run inequality, mixed-radix interval realization, and Lévy–Steinitz application are the written proof above, not claimed fully formalized.

## Priority and relation to prior work

Original PDF text including exact P4.5 and definitions inspected; PDF screenshot requests unavailable. Bounded searches on 2026-12-10 for the original problem, full-SR achievement sets of positive measure and category, and more recent achievement/signed-null-sequence work found no explicit prior solution of this literal statement. The 2017 and 2024 conference abstracts mention proper open achievement sets without asserting full SR. The identical list in BGM 2018 explicitly attributes this assertion to Theorem 4.2 (bounded horizontal interval, absolutely summable horizontal coordinates), whose SR cannot be the whole plane. Those abstracts therefore do not establish prior resolution of P4.5. The 2018 Marchwicki–Vlasák harmonic-like result answers different P4.4. The BGM Q(2) positive-measure and conull constructions on this repository are meagre and likewise do not answer P4.5. A71's monotone homogeneous opposite-pair theorem concerns exactly opposite vectors; our common fine increment creates non-opposite pairs, and therefore does not contradict that partial theorem.

Priority remains bounded and provisional: two independent nonauthor checks of this exact manuscript and source/priority are required before promotion. This is a distinct original from BGM Q(2), which only asked the stronger measure-only assertion.
