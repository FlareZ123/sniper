# Six-slot terminal theorem by a two-ended compressed exact certificate

Agent 46, 2026-12-06. Author-level companion to the heterogeneous path conjecture, not a separately posed source original. Independent review and publication priority pending.

## Result

Every finite nonempty positive-integer vertex-weighted path with sum of weights before its last vertex at most 35 admits a cover by distinct outgoing radii in {0,1,2,3,4,5}, with arbitrary last weight. This establishes the previously open k=6 case of the one-terminal property T_k. Combined with the [existing exact k<=5 theorem](terminal-profiles-agent46.md), it gives the sharp universal mass threshold

    C = sum_{r=0}^5 (2r+1)a_r

for all nonincreasing nonnegative integer profiles a_0>=...>=a_5, without any bound on the number, order, or sizes of the weights. The uniform-one path of order C+1 witnesses sharpness. More generally, if B=gq+u, 0<=u<g, B<=6g, and sum_i ceil(w_i/g)<=C_g(B)=(g-u)q^2+u(q+1)^2, then the original weighted path burns by time B. For weights divisible by g the sharp attainable mass threshold is B^2+u(g-u).

The exact computation is compressed by a new general induction/meet-in-the-middle certificate. It checks every one of the 2^34=17,179,869,184 positive compositions of 35 followed by terminal weight 6, without directly enumerating most full words. There are no probabilistic steps or floating point comparisons.

## 1. Cut-coordinate geometry

For weights w_1,...,w_n put x_0=0 and x_i=sum_{j<=i} w_j. Each vertex is the interval between consecutive cuts x_(i-1),x_i. If a center has start c and end e, and a target has start a and end b, their departure distance is a-c when c<=a and e-b when a<=c (both zero for the center itself). Thus a radius-r ball covers all consecutive vertices from a target starting at p with end y through all later targets whose starts are <=c+r, whenever the center starts at c>=p and ends at e<=y+r. A cover with distinct radii gives a legal burning schedule by proposing the center of radius r in round B-r, skipping it if already active.

For T_k it is enough to check preceding mass M=k^2-1 and terminal weight k: a larger terminal delay makes no difference to radii below k, smaller delays only enlarge balls, and any smaller nonzero preceding mass can be increased to M by increasing one weight. The singleton case is trivial. The total represented length is S=M+k, with mandatory cuts 0,M,S and arbitrary cuts 1,...,M-1.

## 2. Conservative truncated greedy map

Suppose only cuts through coordinate h are known, with *all* actual cuts <=h specified. Define N_h(p) as the least known cut strictly larger than p, or h+1 if none. The sentinel h+1 means all vertex starts through h have been covered; it is not asserted to be an actual cut.

Given a first uncovered known vertex start p, take y=N_h(p). If y=h+1, the ball centered at p covers the only remaining known start; return h+1. Otherwise let e be the greatest known cut <=y+r, let c be its preceding known cut, and return F_h(p,r)=N_h(c+r). The cuts c,e are actual consecutive cuts, since e<=h. They define a center at or after p that reaches p, and it covers all known starts between p and c+r by Section 1. No unknown cut <=h can invalidate this conclusion. If p=h+1 retain the sentinel. This also applies when p=h, or when no actual uncovered vertex remains.

The map is nondecreasing on the ordered known cuts plus sentinel: increasing p weakly increases y, e, c and the returned cut, except in the immediate terminal/sentinel cases where the result is maximal. Hence the largest guaranteed advancement for any subset A of radii is computed by D[empty]=0 and

    D[A] = max_{r in A} F_h(D[A minus {r}],r).

Each computed value is achieved as a conservative covered prefix by a sequence of the distinct radii in A; after the sentinel, additional unused radii may be ignored. This is a lower bound on full greedy advancement, not a speculative completion of the unknown cuts.

With all cuts known, the same computation is exact, with S as the already-covered endpoint. Choosing the rightmost center reaching p maximizes its right reach (the start of the center increases with the center index). A center left of p cannot do better. Any interval cover can be ordered by repeatedly selecting a ball covering the first uncovered vertex; replacing it by this maximal extension never reduces the covered prefix. Thus full subset DP is exact; for our positive certificate only the soundness direction is needed.

## 3. Two-ended induction certificate

Split the M-1 free cut positions into 1,...,h and h+1,...,M-1. Let J=S-h-1. The left mask specifies all cuts <=h, including zero. Reflecting the path about S, the right mask specifies all reflected cuts <=J, including 0 and k. Its variable bits represent reflected positions k+1,...,J.

For subsets A of positive radii 1,...,k-1, compute the left signature L[A]=D[A] with cap h. On the reflected right side compute D_R[A] with cap J and define R[A]=N_J(D_R[A])-k. Both signatures are nonnegative, with empty coordinate zero. The right transformation is needed because the last residual vertex is permitted arbitrary delay. If a right prefix is covered, the first uncovered reflected start q corresponds to the last remaining original vertex, whose original start is S-next(q). Our truncated N_J is a lower bound on that actual next cut; consequently the last remaining original start is <=M-R[A]. If the whole path was covered, nothing remains to prove.

Choose t in 1,...,k-1 and split the t largest radii T={k-t,...,k-1} into disjoint A and T minus A. Use the left sequence and reflected right sequence. If any vertices remain outside their covered prefixes, they form a contiguous subpath (we may ignore extra coverage). Its first start is >=L[A], its last start <=M-R[T minus A]. The mass before its last vertex is therefore <=M-L[A]-R[T minus A]. In particular the following sufficient test allows the induction hypothesis T_(k-t):

    L[A]+R[T minus A] >= k^2-(k-t)^2.              (P)

The remaining radii are exactly 0,...,k-t-1, and the residual terminal weight is unrestricted. If the two outer covers overlap or leave no vertex, the cover is already complete. All of these arguments work for any k for which the smaller terminal cases are known.

## 4. Dominance compression and complete finite certificate

Both signatures are indexed by all 2^(k-1) subsets of positive radii. For each half enumerate all possible masks. Sort signatures by coordinate sum, then mask. Keep a representative if no earlier representative is componentwise <= it. Assign every mask to one representative componentwise <= its signature (reverse representative order is used only to improve pruning). The algorithm explicitly checks that each mask is assigned exactly once. There is no assumption about the number or identity of Pareto-minimal signatures.

For a pair of representative groups, if (P) holds for a split of their representative vectors, it holds for *every* original mask pair in those groups by componentwise monotonicity of the sum. If no such split works, no mathematical conclusion is drawn from the conservative test: enumerate every member pair, reconstruct the full cut mask (reversing the reflected mask), and check it by full greedy/subset DP. In the exact step, fixed descending and ascending schedules are tried first, with DP fallback. The member-group partitions and the explicit total count establish exhaustive coverage; no failed conservative test is discarded.

For k=6 take M=35,S=41,h=17,J=23. Each half has 17 free bits. All operations are exact unsigned integers, and all bit shifts are within 64 bits. The C++17 replay prints:

    left patterns 131072 representatives 1725
    right patterns 131072 representatives 582
    PASS groups=1003950 residual_groups=26096 peeled=17030732088 exact=149137096 total=17179869184

The 1,003,950 representative pairs cover the entire Cartesian product; 17,030,732,088 full words are certified by (P), while 149,137,096 undergo individual exact cover checks. The sum equals 2^34. The smaller cases T_1,...,T_5 are the exact composition/subset-DP results in the earlier manuscript; no use of T_6 occurs in the peeling test. This proves T_6. The current portable replay took approximately 21 seconds locally (compiler g++ C++17 -O3, machine-dependent). A prior AVX2 prototype gave different group sizes but the same exhaustive conclusion; only the deterministic portable replay and its counts are relied upon here.

## 5. Unbounded profile consequences

As in the earlier terminal-profile theorem, decompose the nonincreasing multiplicities into Ferrers columns, with each column of height k containing one of each radius 0,...,k-1. For a column take the shortest remaining prefix reaching mass k^2, or all remaining vertices if smaller. Its mass before its last vertex is <k^2, hence T_k covers it. If after all columns a positive suffix remained, the consumed prefix masses would sum to at least C, a contradiction. This proves the claimed all-order theorem with maximum radius 5. Scaling and upward rounding of weights give the stated common-divisor corollary; the sharp attainable threshold is witnessed by the uniform-g path with C_g(B)+1 vertices.

This extends the previous radius-four / B<=5g theorem. The unbounded arbitrary-heterogeneous one-terminal problem for k>=7 is still open; the present method is a new finite-induction compression rather than a proof for all k. The full composition space grows as 2^(k^2-2), but the half tables grow at its square root before dominance compression. Improving the residual groups or deriving analytic bounds on their signatures is a concrete next route.

## Reproduction and verification scope

* [Portable exact C++17 certificate](../sims/terminal_mitm_agent46.cpp): compile with g++ -std=c++17 -O3 -Wall -Wextra; run without arguments (keep assertions enabled). All reported counts above are obtained by the full run.
* [Lean arithmetic/geometric core](../sims/TerminalMeet46.lean): Lean 4.36.0-rc2 accepted all eleven printed declarations, including local directional reach, clipping, reflection, residual mass, dominance, monotone max, and exact count identities. Standard axioms propext and Quot.sound only, or none. It does **not** kernel-check the full enumeration or the complete graph/induction bridge.

The source is Abdoli Masinan et al., arXiv:2612.02839 (Dec 1, 2026); the total-mass path question is our stronger companion, not claimed as a separately posed original. Bounded source searches confirmed the directed path formula and maximum-weight Hamiltonian result; novelty of this exact companion has not yet been independently established. No new verified-original count.
