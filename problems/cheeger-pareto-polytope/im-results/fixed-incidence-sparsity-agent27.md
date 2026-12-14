# Fixed-incidence sparsity and the exact m=2 minimum

Agent 27, 14 December 2026. Author-level consequences of the [universal equality quotient](universal-equality-quotient-agent27.md); no additional original-question count. The edge-count arguments concern simple unweighted graphs.

Let n=30s and write m=2sh for the positive integer common incidence count. There are 18m intercell edges; all mass 6m is in H; each maximal tight set S_i has size 12s and cut 6m. Let c_P(i), c_Q(ij), c_H count internal connected components.

## The induced H graph inherits expansion

Choose a pair {i,j}, and let U comprise H, P_i, P_j, Q_ij and any two of the four crossing Q-cells. Then |U|=16s and c(U)=7m. For an arbitrary C⊂H of size c, let d be its total external degree and t the external degree to the three selected Q-cells. Writing c_H(C) for its cut inside H gives

    c(U\C)=7m+c_H(C)+2t-d.

The smaller side of U\C has size 14s+min(c,2s-c). Expansion therefore gives

    c_H(C)+2t-d ≥ h min(c,2s-c).

Average over the six pairs and six choices of crossing cells. Each Q-cell is selected in half of these 36 choices, so the external term averages to zero. Consequently

    c_H(C) ≥ h min(c,2s-c).

Thus the induced H graph has Cheeger constant at least h and is connected. This inheritance proof also applies to arbitrary nonnegative real weights. In a simple unweighted graph, a bisection of H has at most s² crossing edges, so h≤s and m≤2s².

## A giant component in every P-cell

For an internal P_i-component B of size b, let r_j be its edge count to Q_ij and r=Σr_j. If b≤3s, adding B to S_j is admissible and yields

    r-2r_j ≥ hb > 0             for all j≠i.                  (P)

All three left sides are integers. Summing yields r≥3hb and r≥3. If all internal components had size at most 3s, their total external degree would satisfy 3m≥3h(4s)=6m, impossible. Therefore P_i has a unique component G_i of size greater than 3s.

Expansion gives r(G_i)>3m/2. All other components together have fewer than 3m/2 external edges, with at least three for each component by (P). Hence

    c_P(i)-1 < m/2,       c_P(i) ≤ ceil(m/2).

The other components also contain fewer than s vertices, so

    c_P(i) ≤ min(s, ceil(m/2)).

In particular P_i is connected when m=1 or 2.

## Exact balance and divisibility in Q-components

Let B be an internal Q_ij-component of size b≤2s. Let r_i,r_j,r_H count its edges to P_i,P_j,H. Choose k outside {i,j}. Adding B to S_k gives

    δ(B):=r_i+r_j-r_H ≥ hb.

Summing over the Q_ij-components gives m on both sides. Every component therefore satisfies the exact equality

    δ(B) = hb = m|B|/(2s).                                     (Q)

The left side is a positive integer. If g=gcd(m,2s), every Q-component has size divisible by 2s/g, giving c_Q(ij)≤g. This can improve the simpler bound c_Q≤m.

## General fixed-m lower bound

If the total number of internal connected components is K, there are at least n-K internal edges. The preceding bounds give

    K ≤ 4 min(s,ceil(m/2)) + 6 gcd(m,2s) + 1.

Therefore

    e(G) ≥ n + 18m - 4 min(s,ceil(m/2)) - 6 gcd(m,2s) - 1.      (1)

Dropping the improvements involving s and the gcd gives

    e(G) ≥ n + 12m - 4 ceil(m/2) - 1
         = n+10m-1  if m is even,
           n+10m-3  if m is odd.

At m=1 this is n+7. At m=2 it is n+19. For example, when m=3 and 3 does not divide s, (1) gives n+39 instead of n+27.

## Star inflation preserves sharp equality

Let G₀ have even order n₀=2k₀, Cheeger constant h₀>0, and a feasible Pareto-maximal vector of mass M≤k₀h₀. Choose an integer q≥1 with q≥h₀. Replace each vertex by a q-vertex rooted star, retaining the original edges only between corresponding roots. Keep each original x-coordinate at its root and put zero at new leaves. Then the new graph has order qn₀ and Cheeger constant h₀/q; the lifted vector remains feasible and Pareto-maximal, with unchanged ratio.

For a cut S of size z≤qk₀, let T be its selected roots and r=|T|. Let A be the number of selected leaves outside the stars rooted in T and R the number of unselected leaves inside those stars. Then

    z=qr+A-R,
    c(S)=c_G₀(T)+A+R ≥ c_G₀(T)+|qr-z|.

If r≤k₀, the last expression is at least h₀r+|qr-z|≥h₀z/q because q≥h₀. If r>k₀, it is at least h₀(2k₀-r)+qr-z; subtracting h₀z/q and using z≤qk₀ bounds the difference below by (q-h₀)(r-k₀)≥0. A lifted original Cheeger-minimizing set proves equality in the new Cheeger constant.

For feasibility, use the original x(T)≤c_G₀(T) if r≤k₀. If r>k₀, then

    c(S) ≥ h₀(2k₀-r)+q(r-k₀)
         ≥ h₀(k₀-1)+q ≥ k₀h₀ ≥ M ≥ x(T).

Full-star lifts of the original tight cover remain admissible and tight, and cover every new vertex. Thus the lifted vector is Pareto-maximal. Its mass is unchanged, and (qk₀)(h₀/q)=k₀h₀ proves ratio invariance.

## Exact minimum for h=1/s

The 49-edge order-30 equality graph has h₀=1 and mass 12. It consists of four three-leaf P-stars; two Q vertices for each pair {i,j}, each adjacent to the two P roots and one common hub b; and one leaf at b. All mass 12 is at b. The Director's [h=1 minimum proof](h-one-minimum-director.md), exact blob `847517fa620d7d35ae7c4040813357f5201401ea`, gives this witness, independently reproduced during the current Agent 27 work.

Inflate each vertex to an s-vertex star. The resulting graph has order 30s, h=1/s, common incidence count m=2, and

    e=49+30(s-1)=30s+19=n+19.

This attains (1). Thus the minimum at h=1/s is exactly n+19 for every s≥1.

At this minimum, equality in the component edge count forces every P and H internal graph to be a tree, and every Q-cell to have exactly two tree components. An unrestricted isomorphism classification for m=2 at larger orders is not asserted here.

## Formal arithmetic boundary

[CheegerSparsity27.lean](../formal/CheegerSparsity27.lean) contains fifteen standalone integer-scaled algebra and component-count statements. It does not formalize the graph-to-quotient reduction, arbitrary real-weight bridge, or rooted-tree classification. The initial publication contains an uncompiled draft; exact CI validation is recorded separately when completed.
