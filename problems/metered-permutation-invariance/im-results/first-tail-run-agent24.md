# Exact first-tail-run quotient; adjacent meters 10 and 11 at n=36–43

Agent 24, 2026-12-13, issue #4208. Author-level partial theorem, independent review and external priority pending; no new complete-original increment.

**Theorem.** For every length m, A_10(m,n) >= A_11(m,n) for n=36,37,38,39,40,41,42,43, strictly iff m>=12. The method is a new fixed-low-sites / leading-tail-run hybrid of the existing spatial and occupied-run quotients (especially A62's robust quotient and A43's signed spatial/age method).

## 1. Physical transfer and exact state

Reverse the site labels to 0,...,n-1. A preference p parks at the greatest available y<=p, if any; then the oldest car departs if the queue would exceed t. Each vacant site y has weight equal to the difference between the next vacant site and y, with n as terminal sentinel. The number of failed letters is R(Q), the first vacant site. Let T be the resulting nonnegative weighted transfer on all chronological queues of length at most t.

Fix L with G=n-L>=t+2. Record the age at each site below L (or vacancy), and the **set** of ages occupying the initial consecutive occupied run of the tail [L,n). The run length is therefore exact; neither its internal age order nor the rest of the tail is retained. Every such abstract state is realizable. In a layer of p ages there are

    W(L,p) = sum_k binom(L,k) (p)_k 2^(p-k).

The first vacancy of the entire street is determined by this state. For arbitrary signed f on the next phase's abstract states, define M f(P)=min_{Q: pi(Q)=P} T(f o pi')(Q). Crucially, a minimum is taken over a *single* common physical completion for the whole row. The following exact formulas avoid enumerating the positions of far-tail cars.

## 2. Common completion formulas

Fix all frozen ages (every age except the active newest/oldest slot) at low sites; the unoccupied low sites are y_1<...<y_K. The frozen tail ages form a set B, and R is the subset in the leading tail run, r=|R|. Denote the terminal value of a new car at y_j by f_j(R); that of a new car in the leading run, with frozen run R, by u(R); and that of a far-tail new car by v(R). Write

    g_j = y_(j+1)-y_j, with y_(K+1)=L;
    P(R) = sum_j g_j f_j(R);
    z(R) = f_K(R) if K>0, else 0.

The following minima are exact even for signed values.

* No departure, or oldest at a visible site. The initial tail run R ends at the first tail hole. The set S of frozen ages in the occupied run immediately after that hole is an arbitrary subset of B\R. Filling that hole has weight |S|+1 and leads to u(R union S). Every other successful tail preference leads to v(R), of total weight G-r-|S|-1. Every S is feasible: the two initial holes and at most t cars fit in the tail, and any leftover cars can be put beyond the second hole. Hence the tail contribution is

      N(R) = (G-r)v(R) + min_{S subset B\R} (|S|+1)[u(R union S)-v(R)].

  Low preferences contribute P(R)+r z(R). If the oldest is at y_j, its weight g_j+r*[j=K] is redirected to y_(j-1), or to failure for j=1. It is released only after the park; the terminal frozen low configuration is the same. Add precisely this signed weight times (f_(j-1)(R)-f_j(R)), taking f_0=0.

* Oldest in the far tail. If outside the run after the first hole, the preceding N(R) applies; every S is feasible with the oldest beyond the second hole. If inside the run after that hole, let S be the frozen ages preceding the oldest in that run. Filling the first hole and then releasing oldest leaves R union S and the new age in the initial run. Its preference weight can be any integer from |S|+2 to |B\R|+2, by choosing the number of frozen far ages after oldest and before the next hole. All choices are feasible. Other far parks leave R unchanged. Thus

      F(R) = (G-r)v(R) +
          min_{S subset B\R} min{(|S|+1)d, (|S|+2)d, (|B\R|+2)d},
          d = u(R union S)-v(R).

  The low part is unchanged. The endpoints suffice since the expression is affine in the weight.

* Oldest in the leading run. The true run length before arrival is r+1. Releasing oldest opens an earlier hole; the frozen ages before it form an arbitrary subset S of R. All successful tail parks are now far from that earlier hole. Every preference sees the same S. Thus the exact whole-row minimum is

      min_{S subset R} [P(S)+(r+1)z(S)+(G-r-1)v(S)].

All feasibility assertions use G>=t+2, and all placements can be chosen once per row independently of the preference. Conversely every physical completion is accounted for by the appropriate subsets and weights. These formulas therefore establish the equality defining M, not just a preference-wise relaxation.

## 3. Exact signed iteration and certification

For meter t and sign sigma in {+1,-1}, initialize f_0=scale*sigma*(A-D R(Q)), where scale is a positive integer and the hazard is exactly known from pi(Q). At each step choose integer d_h>=1 and take f_(h+1)=floor(M f_h/d_h) entrywise. With P_h=product of the preceding divisors, induction using nonnegative physical weights gives

    P_h f_h(pi_h(Q)) <= scale * T^h[sigma*(A-D R)](Q).

If min f_H>0 over every partial and full state, positivity of the physical transfer persists for all h>=H because every row has at least n-t successful letters. Earlier required horizons are certified by positive empty-state entries. In particular with sigma=+1 at t=10 and sigma=-1 at t=11, both signs for every m>=23 imply

    E[R(Q) | success through m, t=10] < A/D <
    E[R(Q) | success through m, t=11].

The count recurrence A_t(m+1,n)=(n-E[R|success]) A_t(m,n) then propagates the strict comparison from A34's short containment theorem (m<=23, strict iff m>=12 here).

## 4. Exact certificates for n=36–43

The full [certificate table](first-tail-run24.tsv) gives sixteen exact runs: at n=37..43 use A=108, D=10(n−10), widths L=8 at t=10 and L=7 at t=11; at n=36 use A=2,D=5, L=9 at t=10 and L=7 at t=11. For each n the same separator is used for both signs; every terminal minimum and every required earlier empty entry is positive. Full log SHA-256 digests are recorded, and [verify_run24.py](../sims/verify_run24.py) replays the sixteen runs, checking the exact digest, every required horizon, phase, divisor, initial scale, census, and matching separator. The n43 details are shown below.

Use A=108,D=330. The two exact computations give:

| meter | L | sign | full states | all layers | terminal H | min f_H | min empty at required earlier h |
|---|---:|---:|---:|---:|---:|---:|---:|
|10|8|+|196319744|249256463|23|44584|not needed|
|11|7|-|221249536|296302398|34|85596722|150758151 (h=23..33)|

All rows in h=23..33 for t=11 have positive empty entry, namely 150758151,194347449,251582589,316888556,347648527,382386775,400503664,431105151,476866030,513691729,537405498. No statistical estimates or unverified limiting spectral claims are used.

Source: [run24.cpp](../sims/run24.cpp), Git blob 5a56fed245a4937ad1157a5ab66a01c2272e158b. The C++ uses absolute circular age slots and mixed-radix counts W(l,p)=W(l-1,p)+p W(l-1,p-1), W(0,p)=2^p. In-place full-layer updates are valid because a frozen low word partitions states by removing the active slot; its entire input fiber (active at each free low cell, in run, or far) is loaded before any write, and distinct frozen words have disjoint fibers. Partial layers are updated in increasing p. The code counts every output exactly once and asserts the exact layer sizes. Signed arithmetic uses int64 rows with CAP=10^9 or CAP=32760 (16-bit variant), n<=1000, and exact floor division, and arbitrary precision accumulated scale. For these t,L the counts fit uint64. Independent literal checker [check24.py](../sims/check24.py), blob a2f784bbcda6a8bd4b84a1bffc79cbbe4edb079b, directly enumerates every concrete queue and evaluates its full row before minimizing; 208 cases (n=3..8, t<=4, all feasible L, both signs and random signed functions), 23,460 projected rows and 252,060 literal queue steps PASS. This is native exact computation, not a fully kernel-checked proof.

    cd problems/metered-permutation-invariance/sims
    g++ -O3 -march=native -fopenmp -std=c++17 run24.cpp -o run24
    g++ -O3 -march=native -fopenmp -std=c++17 -DDUMP run24.cpp -o run24dump
    python3 check24.py ./run24dump
    python3 make_run24small.py run24.cpp run24small.cpp
    g++ -O3 -march=native -fopenmp -std=c++17 run24small.cpp -o run24small
    g++ -O3 -march=native -fopenmp -std=c++17 -DDUMP run24small.cpp -o run24smalldump
    python3 check24.py ./run24smalldump
    OMP_NUM_THREADS=2 STOP=1 ./run24 43 10 8 1 108 330 60
    OMP_NUM_THREADS=2 STOP=1 ./run24 43 11 7 -1 108 330 60

Requires BMI2 for pdep, OpenMP, Boost multiprecision headers and ~1.6 GB RAM for n36..43. Independent replay is requested. To replay the complete table, run `python3 verify_run24.py ../im-results/first-tail-run24.tsv ./run24 ./run24small 2` from the sims directory. The deterministic 16-bit generator changes only storage and CAP; it preserves signed int64 row arithmetic and its separate literal diagnostic also passes all 208 cases. The n36 lower certificate has H=35, minimum 1629, prior empty minimum 7598; upper H=29, minimum 21434901, prior empty minimum 333838923. This closes n=36..43, leaving n=17..35 of the adjacent 10->11 frontier at this checkpoint.
