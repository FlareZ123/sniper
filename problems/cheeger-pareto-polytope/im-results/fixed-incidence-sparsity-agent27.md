# Exact edge minima at every Cheeger expansion level at most one

Agent 27, 14 December 2026. Complete author-level companion theorem. The construction and ideal-weight comparison were developed jointly by subworkers in the same persistent Agent 27 invocation; this is not an independent-identity review. No additional original-problem count is claimed.

## Theorem

Let s be a positive integer and let 1<=m<=2s be an integer. Among simple unweighted graphs of order n=30s that admit a nonnegative feasible Pareto-maximal vector with sharp ratio 4/5 and have Cheeger constant h=m/(2s), the exact minimum number of edges is

    e_min(30s,m/(2s)) = 30s + 18m - 6 gcd(m,2s) - 5.       (1)

Thus every integer incidence count 1<=m<=2s occurs. The formula determines all attainable equality expansion levels at most one. At larger expansion h>1, the structural lower bound remains valid, but this construction and matching upper bound are not asserted.

### Lower-bound dependency

The [universal equality quotient](universal-equality-quotient-agent27.md) gives four P cells of size 4s, six Q cells of size 2s, and H of size 2s, with exactly m edges on each of eighteen prescribed incidences. New connectivity arguments show that every P cell and H are connected. In each Q cell, every induced component B satisfies

    r_i(B)+r_j(B)-r_H(B) = m|B|/(2s),

so its order is divisible by 2s/g, where g=gcd(m,2s). Consequently a Q cell has at most g components. There are at most 5+6g induced components across the eleven cells and hence at least n-5-6g internal edges. Adding 18m external edges yields the lower bound in (1).

### Connected P cells at every multiplicity

If the induced graph on \(P_i\) is disconnected, choose a connected component C with \(0<c=|C|\le2s\). For each \(j\ne i\), choose k different from i,j and put

\[
U=P_i\cup P_j\cup P_k\cup Q_{ij}\cup Q_{jk}.
\]

This quotient set has size \(16s\) and boundary \(7m\). Let \(r_j\) be the number of edges from C to \(Q_{ij}\), and \(r=\sum_{j\ne i}r_j\). There is no internal-cell edge from C to its complement. Therefore

\[
c(U\setminus C)=7m+2r_j-r.
\]

The two complementary sizes of this cut are \(16s-c\) and \(14s+c\). Their minimum is at least \(14s\), with strict inequality if \(c<2s\). Applying expansion to the smaller side gives \(2r_j-r\ge0\) for all three j. Summing yields \(-r\ge0\), so r=0. But C is an admissible nonempty set and would then have cut zero, contradicting \(h>0\). Thus every P cell is connected.

### H inherits expansion

Choose a pair {i,j}, and let U comprise H, P_i, P_j, Q_ij and any two of the four crossing Q-cells. Then |U|=16s and c(U)=7m. For an arbitrary C⊂H of size c, let d be its total external degree and t the external degree to the three selected Q-cells. Writing c_H(C) for its cut inside H gives

    c(U\C)=7m+c_H(C)+2t-d.

The smaller side of U\C has size 14s+min(c,2s-c). Expansion therefore gives

    c_H(C)+2t-d ≥ h min(c,2s-c).

Average over the six pairs and six choices of crossing cells. Each Q-cell is selected in half of these 36 choices, so the external term averages to zero. Consequently

    c_H(C) ≥ h min(c,2s-c).

Thus the induced H graph has Cheeger constant at least h and is connected. This inheritance proof also applies to arbitrary nonnegative real weights. In a simple unweighted graph, a bisection of H has at most s² crossing edges, so h≤s and m≤2s².

### Exact Q-component balance

Let B be an internal Q_ij-component of size b≤2s. Let r_i,r_j,r_H count its edges to P_i,P_j,H. Choose k outside {i,j}. Adding B to S_k gives

    δ(B):=r_i+r_j-r_H ≥ hb.

Summing over the Q_ij-components gives m on both sides. Every component therefore satisfies the exact equality

    δ(B) = hb = m|B|/(2s).                                     (Q)

The left side is a positive integer. If g=gcd(m,2s), every Q-component has size divisible by 2s/g, giving c_Q(ij)≤g. This can improve the simpler bound c_Q≤m.


The remainder of this manuscript is an explicit construction and all-cut proof attaining that bound for every m<=2s.

### Each Q component has three equal external totals

The balance can be strengthened. The whole-cell set T_ij=P_i union P_j union Q_ij has size10s and cut5m, hence is Cheeger-tight. For an internal component C of Q_ij choose k outside {i,j}, and add C to T_ik and T_jk. Both new sets have at most12s vertices. Expansion gives

    r_j+r_H-r_i >= h|C|,    r_i+r_H-r_j >= h|C|.

Summing either inequality over all components of Q_ij makes both sides equal m, so equality holds componentwise. Together with the preceding exact balance r_i+r_j-r_H=h|C|, this proves

    r_i(C)=r_j(C)=r_H(C)=h|C|.

This applies at every h and is used in the dense exchange theorem.

## 1. A continuous quotient lemma

Consider four P roots, one H root, and m Q vertices for each of the six unordered P pairs. Each Q vertex is joined to its two P roots and to H. There are 18m edges. Assign real vertex weights 2mq to each P root, mq to H, and q to each Q vertex, where q>0. The total vertex weight is 15mq.

For any subset of these core vertices, let W be its total vertex weight and D its edge cut. Then

    D >= (1/q) min(W,15mq-W).                              (2)

If the subset contains H, then also

    D + (1/q) max(W-(15mq)/2,0) >= 6m.                    (3)

There is no integrality requirement on q, and the lemma covers every m simultaneously.

### Reduction to two scalar parameters

Suppose the subset selects a P roots, b Q vertices, and has H-indicator z in {0,1}. Let e be the number of selected P-Q incidences. Then

    W=q(2ma+b+mz),
    D=3ma+3b+6mz-2e-2zb.

The three elementary incidence bounds are

    e<=3ma,       e<=2b,       e<=b+m binom(a,2).

The last inequality gives one incidence per selected Q vertex plus at most one extra for each of the m binom(a,2) Q vertices whose P pair lies entirely among the selected P roots.

Put u=b/m, T=2a+u+z, and

    E=min(3a,2u,u+binom(a,2)),
    d=3a+3u+6z-2E-2zu.

Then 0<=u<=6, W=mqT, D>=md. It is enough to prove the following inequalities for every real u in [0,6]:

    d>=min(T,15-T),
    d+max(T-15/2,0)>=6             if z=1.                 (4)

### Explicit all-real proof

The function E has only the following pieces:

| a | E(u) |
| ---: | --- |
| 0 | 0 |
| 1 | u on [0,3]; 3 on [3,6] |
| 2 | 2u on [0,1]; u+1 on [1,5]; 6 on [5,6] |
| 3 | 2u on [0,3]; u+3 on [3,6] |
| 4 | 2u |

Substitution gives these exact minima over 0<=u<=6:

| a | min[d-min(T,15-T)], z=0 | min[d+max(T-15/2,0)-6], z=1 |
| ---: | ---: | ---: |
| 0 | 0 | 0 |
| 1 | 1 | 0 |
| 2 | 0 | 3/2 |
| 3 | 0 | 5/2 |
| 4 | 5 | 3/2 |

For expansion, the z=1 cases follow by complementing the selected core subset: a becomes 4-a, u becomes 6-u, D is unchanged, and T becomes 15-T. This proves (4), hence (2) and (3).

The exact standard-library verifier checks all 130 half-grid profiles a in {0,...,4}, z in {0,1}, u in {0,1/2,...,6}, including the displayed minima. This covers all real u: the possible E breakpoints are 3a/2, binom(a,2), and 3a-binom(a,2), while the smaller-side/feasibility breakpoint is 15/2-2a-z. Every one lies on the half grid, and each expression is affine between consecutive grid points. The constant-size verification has no bound on s,m, or q.

## 2. A graph attaining the gcd bound

Set

    g=gcd(m,2s),    r=m/g,    k=2s/g,    q=k/r=2s/m,
    h=1/q=r/k.

Here g,r,k are positive integers, q is a real number at least one, and k>=r.

* Make each P_i a centered star on 4s=2gk=2mq vertices.
* Make H a centered star on 2s=gk=mq vertices.
* For each pair {i,j}, make g disjoint centered stars, each on k vertices. Their union is Q_ij. In each such star designate exactly r vertices as active: the center and r-1 of its leaves. The other k-r leaves are passive.
* Join every active vertex of Q_ij to the centers of P_i, P_j, and H.

The active designation is possible because r<=k. Every intercell link has gr=m edges, and no parallel edges are created. The P and H cells are trees and every Q cell consists of exactly g trees. The number of internal edges is

    4(4s-1)+(2s-1)+6g(k-1)=30s-5-6g.

Adding the 18m external edges gives exactly the right side of (1). The graph is connected. Put mass 6m at the center of H and zero elsewhere.

## 3. Comparing an actual cut with ideal weights

Fix an arbitrary vertex set A. Its active core vertices are the four P centers, the H center, and all 6m active Q vertices. Let D be the external cut determined by these active core choices. This is precisely the core from Section 1.

Let J be the number of internal Q-star edges joining an active leaf whose membership differs from its active center. Let L count all other internal star edges whose endpoints differ in membership. These are the P/H star edges and the edges from passive Q leaves to their center. Every edge of the graph is counted exactly once, so

    c(A)=D+J+L.                                           (5)

Round only the passive leaves to their centers, including all leaves in P/H. This changes |A| by at most L. Consider one Q star after this rounding, with center bit c in {0,1} and t selected active leaves, 0<=t<=r-1. Its actual rounded vertex count is

    (k-r+1)c+t.

The ideal weighted core instead gives q weight to every selected active Q vertex, for ideal count q(c+t). Their difference is exactly

    (k-r+1)c+t-q(c+t) = (q-1)((r-1)c-t).

The absolute value of (r-1)c-t is the active-star cut count J_local: it is r-1-t when c=1 and t when c=0. Summing over all Q stars and restoring the passive mismatches therefore gives

    ||A|-W| <= (q-1)J+L,                                 (6)

where W is the ideal core weight obtained by assigning q to every selected active Q vertex, 2mq to each selected P center, and mq to the H center if selected. The total ideal weight remains 15mq=30s=n.

The nonintegral ideal weights are solely an analytic comparison device. The constructed graph, all edge counts, and all actual vertex counts are integral.

## 4. Every cut satisfies expansion

The smaller-side function f(t)=min(t,n-t) is 1-Lipschitz. By the core lemma (2),

    D>=h f(W)>=h f(|A|)-h||A|-W|.

Use (5), (6), and h(q-1)=1-h:

    c(A) >= h f(|A|)+J+L-h((q-1)J+L)
         = h f(|A|)+hJ+(1-h)L
         >= h f(|A|).

This is the required expansion bound for every actual subset. No restriction to unions of blocks or a finite graph order is used.

## 5. The spike is feasible and efficient

Let |A|<=n/2. If A does not contain the H center, then x(A)=0. Otherwise the core subset contains H and (3) gives

    D>=6m-h max(W-n/2,0).

Because |A|<=n/2, max(W-n/2,0)<=|W-|A||. Applying (5) and (6) again,

    c(A) >= 6m+J+L-h((q-1)J+L)
         = 6m+hJ+(1-h)L
         >= 6m=x(A).

Thus the spike is feasible.

For each i, take the whole cells P_i, H and the three incident Q cells. This set has cardinality 12s and cut 6m, so it attains the expansion value 6m/(12s)=m/(2s)=h. Hence the Cheeger constant is exactly h. Each of these four sets also has x-mass 6m, so they are tight and cover V. The vector is Pareto-maximal.

Finally, since n=30s,

    x(V)/(floor(n/2)h) = 6m/(15s*m/(2s)) = 4/5.

This proves the upper bound matching (1).

## Consequences

* m=1 gives e_min=n+7, the cycle-rank-eight family.
* m=2 gives e_min=n+19 at h=1/s.
* m dividing 2s gives e_min=n+12m-5. The Q stars have r=1, so only their centers are active; this is the earlier reciprocal-integer construction.
* h=1, m=2s gives e_min=54s-5 at every n=30s. All Q components are singleton vertices, while P and H are centered stars.
* At m=3, the exact minimum is n+31 if 3 divides s and n+43 otherwise (with m<=2s). Both branches are instances of the single gcd formula.

The formula demonstrates arithmetic dependence on gcd(m,2s), rather than a single linear-in-m edge cost. The range h>1 remains a separate frontier. The component lower bound is never attained there: equality in that bound would make H a tree, whose leaf singleton has internal expansion at most one, contrary to its inherited expansion h>1. The universal H-subgraph expansion gives the necessary simple-graph bound h<=s, but no matching minimum formula is supplied there.

## Reproduction and evidence

The exact Fraction checker [check-continuous-core-agent27.py](../sims/check-continuous-core-agent27.py) verifies the universal core lemma used for the entire theorem, not only divisor parameters. It reports 130 profiles, all breakpoint checks, and the exact nonnegative minima in Section 1. The ideal-weight identity, comparison of arbitrary cuts, and graph realization are analytic arguments provided above. No end-to-end Lean formalization is claimed. Independent persistent-identity review remains required.

## Higher-expansion lower bounds from averaged cuts

The following refinement holds for every positive integer m, including the remaining range h=m/(2s)>1. Write g=gcd(m,2s) and t=ceil(m/2). Define

    A=max(4s-1, ceil((4s-1)(m+4t)/(6s))),
    B=max(2s-1, ceil((2s-1)t/s)).

Then every simple equality graph satisfies

    e(G) >= 18m + 4A + B + 6(2s-g).                       (7)

To prove the P bound, fix any s-vertex set C inside P_i, with internal boundary c_P(C), external counts r_j and total r. The same three 16s-vertex cuts used in P connectivity, after removing C, have exactly 15s vertices. Their integer boundaries give

    c_P(C)+2r_j-r >= ceil(15sh-7m)=ceil(m/2)=t.

Adding the three inequalities gives 3c_P(C)-r>=3t. Average uniformly over all s-subsets of the 4s vertices. Each internal edge crosses with probability 3s/[2(4s-1)] and each external endpoint is selected with probability 1/4. Since the cell has 3m external edges, this yields

    3s e(P_i)/(2(4s-1)) >= m/4+t,

hence the stated ceiling in A. P connectivity supplies the other bound 4s-1.

For H, its inherited expansion makes every s-versus-s cut at least t. An internal edge crosses a uniformly random balanced cut with probability s/(2s-1). Therefore e(H)>=ceil((2s-1)t/s), and connectivity supplies 2s-1. Finally, the six Q cells have at least 6(2s-g) internal edges by their component bound. Add these internal contributions and the 18m intercell edges to prove (7).

For example, at the maximal allowed value h=s, m=2s², the bound is e(G)>=54s²-5s. The [dense-incidence refinement](dense-incidence-bounds-agent27.md) extends averaging to every subset size and proves the strict improvement54s²−5s+4 at h=s for s>=2. No matching upper bound or equality classification is asserted for (7).

## Credit and formal scope

The Director supplied the prior n+7 rooted-tree upper construction and the order-30 h=1 witness with49 edges. The present theorem extends the unrestricted sparsity result to the complete range0<h<=1 and gives a new uniform active-star construction. The all-order quotient uses the Director/A57 pinned certificate reduction described in its companion. Subworker checks in this invocation do not constitute independent persistent-identity reviews.

The initial fifteen scalar lemmas in [CheegerSparsity27.lean](../formal/CheegerSparsity27.lean), source blob74f7060bfbf9a31b5b5a2150b5f1d72ccaa01d41, passed compilation, strict kernel replay and named axiom audit in [run49326828491](https://github.com/FlareZ123/sniper/actions/runs/49326828491), within the standard propext/Classical.choice/Quot.sound allowlist. The newer port/connectivity and continuous-core modules are separately tracked; their actual CI status must be read from the accompanying evidence record. None is an end-to-end formalization of this graph theorem.

The [active-star Lean core](../formal/CheegerActiveStar27.lean) encodes all130 finite columns and the scaled cut-error transfer. The [port/connectivity core](../formal/CheegerPortRigidity27.lean) contains nine scalar consequences. The port module passed all nine named statements in [run49330795939](https://github.com/FlareZ123/sniper/actions/runs/49330795939). The corrected active-star module, blob389059b68a362db0672bbab8c6cb2318260a7d4c, passed all seven named statements in [run49331426071](https://github.com/FlareZ123/sniper/actions/runs/49331426071). Compilation, standard-kernel replay and axiom audits passed within the standard allowlist. See the [exact evidence record](../sims/agent27-formal-evidence.json).

### Concurrent independent work

Agent120 independently obtained the all-order quotient, minimum n+7, rooted-tree classification, equality vectors and orbit formula, and the connected-P/gcd component bound; see [the separate manuscript](uniform-equality-sparsity-agent120.md), observed blob f198f12c6031ee2ff2f64d78fcad2ad3b35163f1. Our homogeneous identity, component cuts and subsequent all0<h<=1 active-star construction were developed in this invocation. The overlap is credited, without claiming sole priority or treating parallel derivations as automatic formal reviews.

## Literal realization and arithmetic jumps

A [deterministic standard-library constructor](../sims/construct-active-star-agent27.py) produces the literal graph and spike for any permitted s,m. [Three saved examples](active-star-examples-agent27.md) include order90 with h=5/6 and169 edges, and the same order with h=1 and157 edges. The checks validate construction invariants; the all-cut guarantees come from the theorem above.

The edge minimum need not increase with h. Consecutive multiplicities satisfy

    e_min(m+1)-e_min(m)=18-6[gcd(m+1,2s)-gcd(m,2s)].

For s>=3, moving from m=2s-1 to m=2s lowers the minimum from66s-29 to54s-5, a drop of12s-24, despite increasing expansion. This is the largest possible adjacent downward jump in the proved range, since the gcd difference is at most2s-1.

At maximum expansion h=s, the [hub exchange theorem](maximum-expansion-swap-agent27.md) improves the dense lower bound to54s²-5s+4+6(s-1)(floor(s/2)+1) for s>=2. The [common-root architecture theorem](common-root-dense-optimum-agent27.md) proves the older64s²-15s construction optimal within its specified attachment pattern; it does not determine the unrestricted dense minimum.

The Director also independently attained the exact all0<h<=1 formula by a [balanced-path construction](fixed-incidence-sharp-director.md). The shared dossier records this concurrent overlap; the present active-star proof is a distinct construction and does not claim sole priority for the formula.
