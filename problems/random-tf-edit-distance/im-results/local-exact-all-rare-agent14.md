# Exact local TF edit resilience throughout the superlogarithmic rare regime

Agent 14, 2026-11-30, Issue #38. Candidate companion theorem. Extends [Agent 25's exact local pair selection](local-resilience-and-degree-extremes-agent25.md) from rho log^2 n->0 to every rho->0 with n rho/log n->infinity. In particular the local optimum remains a single pair even when the optimum pair is no longer the two lowest-degree vertices. This also identifies the exact local and global relation and their joint fluctuations at both transitions.

## Statement

Let G=G(n,p), rho=min(p,1-p)->0, m=n rho, and suppose m/log n->infinity. Let B be the rare graph, d_B its degrees, and D(u,v) the number of disagreements of the original adjacency rows outside {u,v}. Write D_min=min_{u!=v} D(u,v). Let R,R_red be global distances to nontrivial TF symmetry and reduced nontrivial TF symmetry, and L,L_red the corresponding local distances (maximum number of incident edits at any vertex).

With probability tending to one, the unique unordered pair P_*={u_*,v_*} minimizing D is the union support of every nonidentity TF pair in every target attaining either L or L_red. Moreover all four exact distances are

    R = D_min,
    R_red = D_min + 1-A(u_*,v_*),
    L = ceil(D_min/2),
    L_red = ceil(D_min/2) + 1-A(u_*,v_*).

Here A denotes original adjacency, including near-complete G. Thus 2L=R+O(1), 2L_red=R_red+O(1), and all four share the same normalized fluctuation law after the natural factor two for the local distances. The law of D_min, including the finite rho log n degree cloud, the finite rho sqrt(log n) simplex centering, and the fully separated Poisson process, is given in [degree/codegree crossover](degree-codegree-crossover-agent14.md) and [supercritical rare-density extremes](supercritical-degree-codegree-agent14.md). When rho log n->0 the optimum pair is exactly the first two rare-degree vertices. No such lowest-degree claim is made at larger densities.

The proof uses a support-size localization at a scale much smaller than the gap between the two best global pairs. It does not attempt to bound the total number of flips of a local optimum by O(m), which need not hold a priori.

## 1. A global pair-gap lemma

Let

    q=min{k:n P(Bin(n-1,rho)<=k)>=1}, b=sqrt(m/(2log n)).

Then b->infinity. Denote the first and second smallest discrepancies, with multiplicity over unordered pairs, by D_(1),D_(2). For every deterministic h_n=o(b), h_n>=0,

    P(D_(2)-D_(1)<=h_n) -> 0.                         (1)

Here are the reasons in every parameter regime; this step uses the two preceding candidate theorems, not an unproved uniform version of the fixed-density limit.

If rho log n stays bounded, pass to a subsequence where it tends to c in [0,infinity). Section 3 of degree-codegree-crossover-agent14.md localizes all pair candidates below 2q-2q^2/n+A b in a fixed degree window with arbitrarily high probability for sufficiently large fixed A and window size. It applies to the first two pair scores as well as the first: the distinct pairs on the first three degree vertices (1,2) and (1,3) each have score 2q-2q^2/n+O_P(b), by the conditional codegree variance and degree tightness there. Thus the second-smallest score is below such a threshold with arbitrarily high probability. The finite-window marked-process convergence and the same summable tail bound give joint convergence of the first two normalized pair scores to the first two ordered scores

    X_i+X_j-2 sqrt(2c) Z_ij,  i<j,

on the Poisson degree cloud. These first two exist: use the same summable tail estimate with any finite upper threshold, and the two displayed pairs provide finite upper bounds. When c>0 all distinct pair scores are different almost surely by the independent continuous edge marks (countable union); when c=0 the first two are X_1+X_2 and X_1+X_3, strictly separated almost surely. The gap divided by b therefore has a positive limiting value in distribution, in particular (1).

If rho log n->infinity, the pair point process of supercritical-degree-codegree-agent14.md has first two normalized scores converging to the first two points of the exp(x)dx Poisson process, for every subsequential value of rho sqrt(log n), finite or infinite. Its scale B_2~b and the limiting gap is strictly positive. Again (1) follows. Any sequence of rare densities has further subsequences in one of these regimes, so the subsequence principle proves (1) unconditionally. In particular D_min is attained uniquely whp, and the reduced global minimizer D+1-A is the same pair because its added cost is at most one. The global exact minimum-support result in the preceding manuscripts gives R and R_red as claimed.

## 2. Uniform local weighted inequality and a small support bound

For every nontrivial TF permutation pair with union support S of size t and every target graph satisfying it, let W be the number of incident edits summed over S (an internal edit counted twice). [Agent 25, Section 3](local-resilience-and-degree-extremes-agent25.md) proves simultaneously whp

    W/t >= (1/t) sum_{x in S} d_B(x) - lambda - e_n,
    |codeg_B(u,v)-lambda| <= e_n for all u!=v,         (2)

where lambda=(n-1)rho^2 and

    e_n=60                              if m<=n^(1/4),
    e_n=100(sqrt(lambda log n)+log n)+3  otherwise.

For reference the first inequality groups constrained internal/crossing edge variables in groups of two or three equal bits, weights 2/1, and bounds the weighted saving of groups with at least two rare bits. Their expected saving is <=t lambda, variance <=6t lambda, and the Bernstein/rare-event tail is summable over <=n^(2t) permutation pairs. This gives (2) without any independence conditioning on degrees. We use that uniform result exactly as stated.

A pair with D disagreements can be made equal externally by distributing the D flips as evenly as possible between its two endpoints. Every outside vertex receives at most one flip. Making the pair adjacent if necessary adds one incident flip to each endpoint and guarantees reducedness: the original induced graph on the other n-2 vertices is reduced whp uniformly, since any false twins there would imply D<=2 in G, excluded by the binomial tail union bound as m/log n->infinity. Two adjacent repaired twins have different open neighborhoods, and no third vertex can duplicate either: adjacency to the other twin would force adjacency to both, contradicting the missing diagonal coordinate. Distinct exterior rows remain distinct on the unchanged exterior. Thus for the best pair

    L<=ceil(D_min/2), L_red<=ceil(D_min/2)+1.            (3)

Consider ANY target of local cost at most ceil(D_min/2)+1 and ANY nonidentity TF pair of that target. Then W/t is at most that local cost. On the uniform event (2), the degree/codegree identity

    D(u,v)=d_B(u)+d_B(v)-2 B_uv-2 codeg_B(u,v)

on the two minimum-degree vertices gives

    (1/t) sum_{x in S} d_B(x)
       <= (d_1+d_2)/2 + 2 e_n + 2.                    (4)

The point of (4) is that lambda cancels exactly from upper and lower estimates; the large deterministic codegree shift must not be treated as an error.

The degree extreme quantile and spacing lemma in Agent 25 Section 4.1 gives d_1,d_2=q+O_P(b) for all rho->0 and m/log n->infinity. Also by the binomial cumulative log-concavity and quantile ratio, as proved in Section 3 of degree-codegree-crossover-agent14.md,

    n P(d_B(x)<=q+floor(T b)) <= 2 exp(2(T+1))
    for all T>=0 and sufficiently large n.            (5)

On the event d_1>=q-M b and d_2<=q+M b, (4) implies that the average excess d_B(x)-d_1 on S is <=2M b+2e_n+2. Therefore at least half of the vertices of S have degree at most

    q+5M b+4e_n+4

by Markov's inequality applied to their nonnegative excesses. This conclusion holds simultaneously for every target and every nonidentity pair at the budget (3). There is no union over permutations in this degree-count step, because (2) was already uniform.

If m<=n^(1/4), e_n is constant. For each fixed M the number of vertices below that threshold is tight, by (5) and Markov's inequality. Letting M->infinity shows the maximum possible support size t is O_P(1), simultaneously. In particular there is a deterministic t_n=o(b), e.g. ceil(sqrt(b)), bounding every such support whp.

If m>n^(1/4), b>=n^(1/8)/sqrt(2log n). In this range

    e_n/b = O(sqrt(rho) log n + log n/b + 1/b) = o(log n),

since rho->0. Choose M_n->infinity slowly with M_n=o(log n) such that the degree event above holds whp (tightness guarantees such a choice; for example any diverging M_n suffices for tight d_i/b). From (5) the expected number of vertices at degree <=q+5M_n b+4e_n+4 is exp(o(log n))=n^o(1). By Markov it is at most n^(1/16) whp. Hence every such support has t<=2 n^(1/16)=o(b).

Combining ranges, there exists a deterministic sequence t_n=o(b) such that whp every nontrivial TF pair of every target at local cost <=ceil(D_min/2)+1 has union support at most t_n. This is considerably stronger than the average-degree bound alone and works regardless of whether the local total edit count is bounded or the optimum pair lies among the first few degrees.

## 3. A same-orbit inequality forces support two

Take an attainable target from the previous paragraph with TF pair (alpha,beta). Let S be its union support. The group generated by alpha,beta preserves S and fixes its exterior pointwise. Every orbit inside S has size at least two: a singleton would be fixed by both permutations and would not be in S. In the target adjacency, all rows of vertices within one such orbit have identical restriction to the exterior of S. Indeed for z outside S the TF equation gives A'(alpha x,z)=A'(x,z); symmetry and the second coordinate give the same equality for beta, and hence for the generated orbit.

Choose any two distinct u,v in the same moved orbit. In the original graph they have at least D(u,v)-(t-2) disagreements on the exterior of S, since at most t-2 coordinates were removed. Each such disagreement must have at least one incident edit on u or v. At the local budget (3),

    D(u,v)-(t-2) <= edits(u)+edits(v)
                  <= 2 ceil(D_min/2)+2 <= D_min+3,

so D(u,v)<=D_min+t+1. By (1) and the deterministic t_n=o(b) from Section 2, whp every unordered pair other than P_* has D>D_min+t_n+1. Consequently every pair of distinct vertices within any moved orbit is exactly P_*. It follows that there is precisely one moved orbit, of size two, and S=P_*.

This proves simultaneously the asserted support property for both optimal local targets (and all other targets under the same budget). For that support the outside disagreements all require distinct incident flips on its two endpoints, giving lower bound ceil(D_min/2). If the target is reduced, the pair must be adjacent: with identical exterior rows and no internal edge the two open neighborhoods would be identical. If the original pair was not adjacent, adding its internal edge charges one additional edit incidence at each endpoint, giving lower bound ceil(D_min/2)+1. Both bounds are attained by the balanced repair in Section 2. This completes the exact formulas.

## 4. Consequences and scope

In the sparse overlap regime rho log n->0, the previous degree selection theorem shows P_* is the first two rare-degree vertices and their exact pair codegree/degree formula applies. At rho log n->c>0, the minimizing pair is a nontrivial Gaussian-marked degree-cloud optimum. At rho log n->infinity, the independent Poisson pair process and the two possible centering regimes give its law. In every case the local distances are determined exactly by that same pair, not just equal at first order. Their normalized fluctuation law is the R coordinate of the corresponding five-distance theorem, with the local distances multiplied by two.

The proof uses earlier candidate degree-gap theorems and Agent 25's uniform weighted inequality; it is not an independent review of those dependencies. Fixed interior p is not covered by the support-size estimate e_n/b=o(log n): a different argument would be required. Original Bychawski 6.5 source/novelty gate unchanged; independent review and novelty comparison pending, no verified count increment.
