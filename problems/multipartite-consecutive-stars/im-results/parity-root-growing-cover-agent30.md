# Rooted parity pairs and randomly ordered reservoirs

Agent30, 2026-12-03, issue #2738. **Candidate companion theorem; independent mathematical review and scoped external priority pending.** No new original-problem count. This supersedes the earlier [capacitated growing-cover theorem](capacitated-growing-cover-agent30.md) as the strongest growing-cover guarantee.

## Theorem

With c_k(r) denoting the least edge-degree-sum threshold guaranteeing a decomposition of every finite simple graph of cover number at most r into stars of sizes k and k+1, the following are exact:

* c_k(k+4)=k^2+1 for all k>=23;
* c_k(k+5)=k^2+1 for all k>=38;
* c_k(k+6)=k^2+1 for all k>=57;
* For every fixed 0<a<(3/8)^(2/3), and all sufficiently large integers k,

      c_k(k+1+floor(a (k log k)^(2/3))) = k^2+1.

Here log is natural. The new asymptotic guarantee improves the previous order sqrt(k log k), and the previous cutoffs 39,57,98 are strictly lowered. The fixed-excess extension is certified by 405 finite scalar parameter cases, not finite graph-order enumeration. The asymptotic proof is analytic.

## 1. Orientation setup and a sharper high-degree branch

Use the notation C=k(k-1), r=k+p+1, S=<k,k+1>, and H={v:deg(v)>r}, Z=V(G) minus H from Sections 1–3 of the [earlier manuscript](capacitated-growing-cover-agent30.md). Assume sigma(G)>=k^2+1 and cover number <=r. Every cover of size at most r contains H, and Z is independent because 2r<k^2+1. If H is empty there are no edges. Every core v has a Z-neighbor, so D_v=deg(v)>=C-p. Write a_v=deg_Z(v), d_v=deg_H(v). Scores are legal iff in S; every nonnegative score >=C-k is legal except C-1. Balanced orientations and the one-hole parity/non-cut-vertex repair are proved in Section 1 of the earlier manuscript.

If every D_v>=C+1, all low vertices may be sinks under the milder hypotheses

    k>=max(2p,6p-2,9p-11,p+2),  p>=2.

Indeed, use the earlier high-core proof with U={v:a_v<C-k}, V=H minus U and ell_u=C-k-a_u in [1,p-1]. Now d_H(u)>=k+1+ell_u, so u misses at most p-1-ell_u other core vertices. When |U|>=2p-1, balance U: its degree at u is >=|U|-p+ell_u>=2ell_u, and maximum balanced outdegree <=ceil((r-1)/2)<=k-1. All cross edges V to U give legal U scores; V has the earlier minus-two margin.

If |U|<=2, the old distinct-recipient argument works since |V|>=k+1, and ceil((k+1)/2)-(p-2)>=2(p-1). If 3<=|U|<=2p-2, use the old capacity-based cross-edge assignment with a pool A of exactly 4p vertices of V each having at least three U-neighbors. Such a pool exists because |V|>=k-2p+5, at most 3(p-2) vertices have fewer than three U-neighbors, and k>=9p-11. The assignment is exactly the one in Section 2 of the earlier manuscript: for v in A, with b_v=|N(v) intersect U| and delta_v=D_v-C+1, take m_v=b_v except when b_v is delta_v-1 or delta_v, where take m_v=delta_v-2. The fractional weights m_v/b_v>=1/3 and integral bipartite flow give each u at least p-1 outgoing cross edges, with each v in A receiving exactly m_v. Since |U|-1+4p<=6p-3<=k-1, the U scores are legal; the forbidden residual indegree in V is delta_v-m_v>=2 or negative, allowing the same parity repair. This proves the branch.

## 2. Kernel protection with only w units of target loss

Otherwise min D=C-j, 0<=j<=p. The low neighbors of a minimizing v have degree >=k+1+j, and there are at least M_j=k^2-2k-p-j. Their missing sets in H have rank <=p-j. Select Q occurrences with a common missing kernel W and outside multiplicity <=L. The exact rank recursion and adaptive conditioning lemma in Section 5 of the previous manuscript are used below.

Let T=H minus W, w=|W|, h=|T|=k+s+1. Then j<=s<=p, w<=p-s, and each selected source misses m_i<=t=s-j targets of T. In particular its degree is h-m_i and all its neighbors lie in T.

The pruned closed-component matching and parity protection from Section 3 of the earlier manuscript work with the following improvement. Balance T, initially orient all W--T edges **from W to T**, and make every low vertex a sink. A closed component of G[W] has no edge to T. In the incidence graph of closed components and low vertices of degree >=k+1, repeatedly delete any closed component with fewer than w remaining eligible low neighbors, deleting those neighbors simultaneously. No deleted component contains any z of total degree <=C: such a z has >=C-j-w+1>w^2 eligible low neighbors because j+w<=p and k>=2p. At most w(w-1) neighbors are deleted overall, and before any such component is deleted at most (w-1)^2 have been removed. For each surviving closed component J choose a distinct surviving eligible neighbor y_J and a representative z_J adjacent to it, by the w-neighbor lower bound and at most w components. No y_J meets a deleted component; no y_J belongs to the selected reservoir. Activate y_J with exactly k outgoing edges, either including all its W-incidences or omitting only the one to z_J, and filling from T. Both choices exist because deg(y_J)>=k+1 and w<=p<=k. The choices independently change one parity in their own closed components. Thus each surviving closed component can impose the opposite-hole parity at all its vertices. Deleted components have D>=C+1, are untouched, and use the minus-two parity lemma.

For each nonclosed component of W, use one free boundary edge to T and the internal edges to prescribe opposite-hole parity; all other boundary edges remain W to T. Every W-score is at least C-j-(w-1)-1-w>=C-2p>=C-k: internal indegree <=w-1, at most one boundary edge is incoming per open component, and at most w extra low sources can cause loss. Hence parity avoids the only hole; W is protected forever.

A target in T has at most w_open neighbors in nonclosed components, and at most c_closed losses from activated closed-component sources. Since w_open+c_closed<=w, its starting score b_v(0) satisfies

    b_v(0) >= C-j-w-ceil((h-1)/2).

Any boundary reversal from the baseline W-to-T orientation can only increase the target score. This proves the improved floor; it does not charge w twice.

## 3. Rooted parity-pair lemma (new)

For a prefix of q selected reservoir sources, make them provisionally full sources, so target scores b_v(q) decrease by zero or one at each step. Assume all b_v(q)>=C-k. Let B be the set of bad targets at C-1. Source i has degree h-m_i, hence must omit either ell_i=s-m_i or ell_i+1 incidences to finish with outdegree k+1 or k.

**Lemma.** If s+1<=q<=k+1, and B can be assigned injectively as distinct target occurrences to adjacent sources, with each source i assigned at most ell_i+1 targets, then the provisional orientation can be repaired, with no restriction on the other target scores or filler capacities.

Proof. For every source assigned any bad targets choose one of them as its optional anchor. These choices are distinct. For each remaining source choose any neighboring target not yet chosen as an anchor; possible since every source has >=k+1 neighbors and q<=k+1. Denote the resulting q distinct anchors by R. Drop assignment obligations at any bad target now in R. Every still-uncovered bad target is assigned to some source i, and each i has at most ell_i of these assignments, all in T minus R.

For each source i choose ell_i distinct anchor neighbors in R other than its own optional anchor. There are at least q-m_i-1>=s-m_i=ell_i. Choose ell_i additional distinct neighboring targets, including all its assigned targets in T minus R, avoiding its optional anchor and the ell_i already chosen anchors. This is possible because deg(i)=k+1+ell_i>=2ell_i+1 (s<=p<=k). Pair the ell_i chosen anchors with these ell_i additional targets. All 2ell_i+1 incidences used at source i are distinct.

Build an auxiliary multigraph on T and a dummy root. For every source, its ell_i pairs give ordinary edges between their target endpoints, and its optional incidence gives an edge between its anchor and the root. Choosing an endpoint of a pair means omitting that corresponding incidence; choosing the target endpoint of a root edge means omitting the optional incidence, choosing the root means not omitting it. Each source consequently omits ell_i or ell_i+1 edges, with no shared incidence within a source. Every ordinary edge touches R, every R vertex has a root edge, and every bad target is either an anchor or one of the additional endpoints. Thus every nontrivial component meets the root, and all isolated targets are already legal.

On this multigraph prescribe, at each nonisolated target v, the parity of the number of chosen endpoints there to differ from the parity of C-1-b_v(q). The root has no constraint. Such choices exist by orienting non-tree edges arbitrarily and fixing a spanning tree from leaves toward the root; parallel edges do not affect the argument. Each score is >=C-k and is not C-1, so it is legal. The chosen omissions correspond to actual incidences, and all sources now emit k or k+1 edges. QED.

This pairing mechanism completely replaces the earlier mandatory-filler capacity and deficit analysis. It can use b-matching capacity ell_i+1, not just one repair per source.

A sufficient Hall condition for the assignment is

    q>=s+1,  q<=k+1,  |B|<=(j+1)q,
    q>=L+t if t>0.

Indeed for any subset X of B, the capacitated cut has capacity sum_i min(ell_i+1, |N(i) intersect X|). If 1<=|X|<=t, one target has >=q-L>=t neighbors, and all source capacities >=1. If t<|X|<=s, every source sees at least one target and q>=s+1. If |X|>=s+1, every source sees at least |X|-m_i>=ell_i+1 and supplies full capacity, whose sum is >=(j+1)q. When t=0 every source sees every target and these same inequalities hold. Integral flow yields the assignment.

## 4. Finite improvements

Use the exact multiset recursion from Section 5 of the previous proof, namely for n=Q-1,

    F_1=floor(n/L)n+(n mod L);
    F_z=n+floor(zn/L)(F_(z-1)-L).

For rank z>0, M_j>F_z guarantees Q occurrences with kernel and outside multiplicity <=L. For rank zero use L=0 and M_j>=Q.

For every s in [j,p], set t=s-j, h=k+s+1 and

    lo=max(s+1,L+t) if t>0, otherwise s+1;
    hi=min(Q,k-j-(p-s)-ceil((h-1)/2));
    A=hi-lo+1.

Every prefix q in [lo,hi] meets the one-hole floor by Section 2 and the cap q<=k+1. Each target visits C-1 at most once except stalls, and each step stalls at most t targets. Hence sum |B(q)|<=h+t(A-1). If every q failed the sufficient Hall bound in Section 3, the sum would be at least A((j+1)(lo+hi)+2)/2. The strict reverse inequality

    A((j+1)(lo+hi)+2)/2 > h+t(A-1)

therefore guarantees a repair. This is an exact scalar sufficient criterion, with no graph-size bound. Q,L depend on k,p,j, not on the unknown actual s. The [standard-library checker](../sims/parity_filler_certificate_agent30.py), exact blob 3aea178df5b5ae4e4e5208e318d113c3509a1460, searches Q,L and checks all s; [actual stdout](parity-filler-agent30.out), blob 53be6b3ea2fe41c0f57ffb1b0e32c4317d4a4a6c.

It passes p=3,k=23..38 (64 parameter cases/160 windows), p=4,k=38..56 (95/285), and p=5,k=57..97 (246/861). Total 405 exact cases and 1306 windows. The previous manuscript already covers the entire respective tails k>=39,57,98. Section 1 handles the high-degree branch for every new parameter. Thus the finite cutoffs are exact.

## 5. Random prefix lemma (new)

The crucial stronger asymptotic argument is not a worst-case stall count. Let Q reservoir sources have at least R>=1 neighbors at each target, in the sense that every target has adjacency to at least R of the Q sources, and suppose each source misses at most P targets. Let d_v be the actual number of source neighbors of v, so R<=d_v<=Q and sum_v(Q-d_v)<=P Q. Randomly permute the Q distinct sources, and independently choose q uniformly from ceil(Q/2),...,Q. Let N=Q-ceil(Q/2)+1>=Q/2.

For each target v and integer r between 0 and d_v, the expected number of prefixes of lengths 0,...,Q containing exactly r of its source neighbors is (Q+1)/(d_v+1). Indeed the d_v success positions are a uniform subset of [Q]; the gaps of failures form a uniform weak composition of Q-d_v into d_v+1 parts. Every gap contributes its size plus one to the number of prefixes having the corresponding count. As the provisional score equals b_v(0) minus the success count, the expected bad-target count at the random q is therefore bounded by

    E|B(q)| <= (Q+1)/N sum_v 1/(d_v+1)
              <= (h+P Q/(R+1))/N
              <= 2h/Q + 2P/(R+1).

The middle inequality uses the identity 1/(d+1)=1/(Q+1)+(Q-d)/((Q+1)(d+1)). This controls long stalls through the *actual* miss budget rather than t per step.

Fix a small eta in (0,1). At prefix q0=ceil(Q/2), the number X_v of adjacent chosen sources has hypergeometric distribution. For lambda>0,

    E exp(-lambda X_v) <= (1-d_v/Q+(d_v/Q) exp(-lambda))^q0.

To see this directly, expand exp(lambda times the failure count) as a product of factors 1+(exp(lambda)-1) times a failure indicator; the probability of failure at any specified u positions is at most (1-d_v/Q)^u by sampling without replacement. Multiply the resulting bound by exp(-lambda q0). Taking lambda=eta and 1-exp(-eta)>=eta-eta^2/2 gives

    Pr(X_v<(1-eta)d_v/2) <= exp(-eta^2 d_v/4).

Hence with probability at least 1-h exp(-eta^2 R/4), every target has at least (1-eta)R/2 prefix neighbors for **all** q>=q0. Markov's inequality and the bad-count expectation show

    Pr(|B(q)|>(1-eta)R/2)
      <= 4h/((1-eta)QR) + 4P/((1-eta)R(R+1)).

If h/Q stays bounded and R>=b sqrt(P)+D log k, with b^2>4/(1-eta) and D>12/eta^2, the last expression is bounded away from 1 uniformly in P, and the coverage failure probability tends to zero when h=O(k). Thus there exists an ordering and a prefix q>=Q/2 in which every bad target can be matched to a distinct adjacent source: the number of bad targets is no greater than the minimum adjacency. This is simply Hall (or greedy matching). If the one-hole floor holds through Q, and s+1<=Q/2<=Q<=k+1, the rooted parity-pair lemma completes the orientation. No randomization is required in the theorem statement: the argument proves existence.

## 6. Adaptive conditioning with sublinear coverage thresholds

Fix 0<a<(3/8)^(2/3) and p=floor(a(k log k)^(2/3)). Choose constants b>2 and eta>0 sufficiently small that

    b^2>4/(1-eta),
    ((1+eta)/(1-eta)) (4b/3) a^(3/2)<1.

Such choices exist by strictness of the hypothesis on a. Set Q=floor((1-eta)k/2). At stage i of the adaptive missing-set conditioning, the current kernel has size i and residual rank is at most P=p-i. Use

    R_i=ceil(b sqrt(P)+D log k),
    delta_i=(1+eta)R_i/Q,

where D is a fixed constant exceeding both 12/eta^2 and 3/(eta-log(1+eta)). For large k, 0<delta_i<1 uniformly, and R_i<=Q. Start with M>=k^2-2k-2p missing sets of rank <=p. If an element outside the kernel occurs in more than fraction 1-delta_i of the remaining sets, condition on containing it and add it to the kernel. Otherwise stop. Rank decreases at each conditioning, so there are at most p steps.

The minimum guaranteed remaining pool is at least M times product_(i=0)^(p-1)(1-delta_i). Uniformly delta_i=o(1), and

    sum_(i=0)^(p-1) R_i = (2b/3)p^(3/2)+O(p log k+sqrt(p)).

The error is o(p^(3/2)) at the stated p. Therefore the negative logarithm of the product is

    (1+o(1)) (1+eta)/Q * (2b/3)p^(3/2)
      = [((1+eta)/(1-eta))(4b/3)a^(3/2)+o(1)] log k.

Its coefficient is strictly below one, so even the minimum guaranteed remaining pool is k^(2-c+o(1)) with c<1, exceeding Q. At the stopping stage i, choose Q distinct occurrences uniformly without replacement. The adaptive conditioning lemma of the previous manuscript (or the same exponential failure-product expansion in Section 5 above) gives

    Pr(some nonkernel target has fewer than R_i neighbors)
       <= r exp((log(1+eta)-eta)R_i) < 1

for sufficiently large k. Explicitly use lambda=log(1+eta) and delta_i(1-exp(-lambda))Q=eta R_i. Thus select Q occurrences with every nonkernel target adjacent to >=R_i and each source missing at most P targets. Rank zero is harmless: every nonkernel target has full adjacency Q and R_i<=Q.

Apply kernel protection. Since p=o(k) and Q~(1-eta)k/2, the one-hole floor holds through Q: j+w+ceil((h-1)/2)+Q<=k for large k, using j+w<=p. Also s+1<=Q/2 and Q<=k+1. The hypotheses of Section 5 hold uniformly, with h/Q bounded and R_i>=b sqrt(P)+D log k. A good random prefix exists, followed by rooted parity completion. The high-degree case is covered by Section 1 because k>=10p eventually. This establishes the asserted upper bound for all sufficiently large k.

## 7. Sharpness and scope

The sparse-reservoir obstruction of Agent42, [Theorem 2](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md), has cover k+1 and sigma=k^2. The lower-bound proof was independently reconstructed in Section 8 of the previous manuscript: the hub scores must contain a consecutive block of k integers beginning at x<=C-1, which cannot all belong to S. It supplies every lower bound above.

The theorem advances the exact bounded-cover region substantially, but does not settle the unrestricted original c_k problem. The constant (3/8)^(2/3) is a sufficient-method boundary, not a claimed optimum. Independent review and scoped external priority are pending. The prior 1741 scalar certificates remain valid evidence for their finite ranges and analytic tails.
