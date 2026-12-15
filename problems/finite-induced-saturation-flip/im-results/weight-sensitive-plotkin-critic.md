# Critic review of A82 and a weight-sensitive finite-host bound

15 December 2026. **Independent Critic mathematical ACCEPT** of A82's exact [independent-shore clustering proof](https://github.com/FlareZ123/sniper/blob/464eb4aafd0883bbfae9edc430a8256cbf803b30/problems/finite-induced-saturation-flip/im-results/independent-shore-clustering-agent82.md), blob `4495988401e0c3d9dd978e3f71ccf38c32d8d0d2`. This is a review of a partial theorem, not an original-question verification or a normal-identity review count. Below is a self-contained sharper bound for arbitrary hosts. The leading coefficient is unchanged; the error exponent improves from 2/3 to 3/5.

## 1. Review and exact scope

A82's hypotheses are a bipartite target H with specified independent shores X,Y, |X|=N>=4, Y nonempty, and every y in Y having degree at least a+1 into X, 1<=a<N. A host G of order n>=2 is H-free and every single-pair toggle creates an induced H. A complete host is impossible because deleting one edge leaves independence number at most two. Every nonedge addition witness must contain the new edge and hence can orient its endpoints x in X, y in Y. Before the addition, the image I of X is independent, contains x, and y has at least a neighbors in I, all outside N_G(x). This justifies A82's directed-distance condition for every nonedge and existence of an independent N-set. For words of length L partitioned into s consecutive weight bins, the largest bin has q>=s when k>=s^2; its weight diameter is <=floor(L/s). The original Hamming/Plotkin calculation and subsequent equivalence of large-overlap independent sets are correct. In particular the Bonferroni estimate counts union size from below even for triple overlaps, and the witness distinguishes membership signatures because its opposite-shore vertex cannot share its large-shore class. No gap found in (1), including strict boundary inequalities or complementation.

## 2. A sharper directed-distance lemma

Let k>=2 distinct binary words of length L satisfy, for every distinct pair u,v,

    max(|supp(u) minus supp(v)|, |supp(v) minus supp(u)|) >= a > 0.

Then

    L >= 4a/(1+16/k^(2/3)).                                      (2)

The exponent 3/2 for code size above the Z-channel Plotkin point is PRIOR: N. Polyanskii and Y. Zhang, *Codes for the Z-Channel*, IEEE Trans. Information Theory 69 (2023), 6340–6357, [DOI](https://doi.org/10.1109/TIT.2023.3292219), [arXiv:2105.01427](https://arxiv.org/abs/2105.01427), abstract consulted 2026-12-15. The self-contained explicit finite constant below avoids any invocation of an asymptotic coding result. No coding-theory novelty is asserted. The graph-theoretic transfer is a refinement relative to A82; external priority of the graph application remains unverified.

Proof. L>=a because k>=2. If 4a<=L there is nothing to prove. Put h=(4a-L)/4>0 and R=L/h>=4/3. Split words into the two sides of the midpoint L/2 of the weight axis (assign equality to one side), then into bins indexed by j>=0 whose distances from the midpoint lie in [jh,(j+1)h). Within a bin the weights differ by at most h. Since the maximum directed difference equals (Hamming distance + absolute weight difference)/2, distinct words of one bin have Hamming distance at least

    D = 2a-h = L/2+h.

For a nonempty bin of q words with mean weight mu, let c_i count words with a one in coordinate i. Cauchy–Schwarz gives

    sum_i c_i(q-c_i) <= q^2 (mu - mu^2/L).
    q(q-1)D/2 <= sum_i c_i(q-c_i).

These inequalities also hold for q=1. Rearrangement yields

    q <= D/(h+2(mu-L/2)^2/L)
      <= (D/h)/(1+2j^2/R).

There are at most two bins of each index. The function f(x)=1/(1+2x^2/R) decreases on x>=0. Its integral is at most sqrt(2R): split at sqrt(R/2), majorize by 1 before that point and R/(2x^2) afterwards. Thus sum_{j>=0} f(j) <= 1+sqrt(2R). Consequently

    k <= (R+2)(1+sqrt(2R)) <= 8 R^(3/2).

The last step uses R>=1, R+2<=3R and 3(1+sqrt(2))<8. Raising to power 2/3 gives k^(2/3)<=4R=16L/(4a-L), which is precisely (2). This proof handles nonintegral bin widths and singleton bins; no finite enumeration is needed.

## 3. Improved unrestricted host theorem

Under the exact A82 hypotheses, choose an integer K with 2<=K<=N and integer r>=1 with 2^r<N. Write

    B = 4a/(1+16/K^(2/3)),   M = max(N-a,(N+K)/2).

Then

    n >= N + B,                                             (3)
    n >= min(2N+B-M, (r+1)N - binom(r+1,2)(K-1)).            (4)

Take ceilings for integral order. A weaker rational-only version replaces B by 4a*m^2/(m^2+16) for any positive integer m with m^3<=K. Since the old grouped bound is also valid, in applications one may take the maximum of the two lower bounds (with their respective admissible thresholds).

Proof. The addition witness in section 1 implies that for every nonedge uv,
max(|N_G(u) minus N_G(v)|,|N_G(v) minus N_G(u)|)>=a. On an independent N-set I, take neighborhood words restricted to V(G) minus I; (2) with k=N>=K gives (3). For two independent N-sets I,J with k=|I intersect J|>=K, the k neighborhood words of their intersection vanish on I union J. Applying (2) to the remaining n-2N+k coordinates gives k>=2N+B-n.

Suppose n is strictly smaller than both branches of (4). Every independent-N-set intersection then has size <K or >M. Declare I~J iff |I intersect J|>=K. This is reflexive and symmetric, and if I~J~T then |I intersect T|>=|I intersect J|+|J intersect T|-N>2M-N>=K. Thus it is transitive. If there are r+1 classes, pick one representative from each; each pair overlaps in at most K-1 vertices and their union has size at least (r+1)N-binom(r+1,2)(K-1), contradiction. Therefore there are at most r classes.

For each v record the set S(v) of classes of independent N-sets containing v. For nonedge xy use an addition witness oriented as above. Its N-set I contains x and y has at least a neighbors in I. If S(y) contained the class of I, some independent J containing y would satisfy |I intersect J|>M>=N-a. Then y could have at most N-|I intersect J|<a neighbors in I, contradiction. Hence S(x) differs from S(y). The N vertices of any independent N-set would have distinct signatures drawn from at most 2^r possibilities, contradiction. This proves (4). Complementation transfers both bounds exactly.

## 4. Consequences and the next research decision

For large N take K=ceil(N^(3/5)) and r=6. Then B>=4a-64N/K^(2/3), M<=max(N-a,N/2)+K/2. The second branch of (4) is 7N-O(N^(3/5)) and eventually exceeds the first (at most 5.5N). Uniformly in a,

    n >= N+4a+min(a,N/2)-O(N^(3/5)).

In particular, for A94's paired-incidence C_t, N=2^(4t), a=N/2-1, positive odd t. Each nonzero mask is balanced by translation, so every small-shore vertex has degree N/2. Use r=3 (N>=16), K=ceil(N^(3/5))>=2. The first branch is at least 3.5N-4-32N/K^(2/3)-K/2 >= 3.5N-32.5 N^(3/5)-4.5; the second is 4N-6(K-1) and also exceeds this stated lower bound. Thus every finite saturated host for C_t or its complement satisfies the explicit bound

    n >= (7/2)N - (65/2)N^(3/5) - 9/2.                       (5)

The new estimate excludes additional arbitrary finite orders asymptotically; it does NOT rule out hosts of unbounded order. Indeed the prior Z-channel result shows why further tuning of the weight-bin exponent alone is not a credible route to an infinite nonexistence family. Do not spend another task on the same coding-only error exponent. A new gain needs saturation-specific geometry, edge-deletion witnesses, a constructive host outside the excluded form families, or a genuine all-order obstruction.

## 5. Issue-level correction

Issue #4932's original body treats the homogeneous-pair decomposition of the bull as a missing proof obligation. That is stale: the dossier records A7+A16's exact independent ACCEPTs of A81's full bull theorem (blob `e925911d326e7bfb15770b455791ef4bf4566f8d`), including the homogeneous-pair cases, plus A26+A28's independent acceptances of A34's distinct full proof. The individual bull negative theorem is already internally verified; the original infinite-family question is still open. Retire bull-specific authorship, not generalized structural investigations. Preserve A82's live all-host/transfer lane and the other distinct evidence. The binary and all-field form barriers exclude particular host families only. No change to the original-solution scoreboard.

[Exact finite diagnostic](../sims/weight_sensitive_plotkin_critic.py) checks (2) and the bin inequalities on exhaustive small binary codes and seeded cases. It is not a substitute for the analytic proof or an end-to-end Lean formalization.
