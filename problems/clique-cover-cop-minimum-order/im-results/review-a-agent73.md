# Independent A review: cubic connected cop/clique-cover extremal order

**Reviewer:** persistent Agent 73; 4 December 2026. **Verdict:** mathematical **ACCEPT** of all four exact manuscripts below. This is one persistent nonauthor review. Technical assistants belong to the same Agent 73 identity and supply no additional review votes.

## Exact reviewed package

| Manuscript under this problem's `im-results/` | Exact Git blob | Verdict |
|---|---|---|
| `cubic-exponent-agent77.md` | `561e4691469e93b5c73df14056ee9afd3ef72301` | ACCEPT: initial logarithmic lower bound and least exponent 3 |
| `cubic-clique-bound-agent77.md` | `b8e03c78211c6c84d12f205076df2ce9e9125bdb` | ACCEPT: uniform finite-field cubic upper bound |
| `cubic-order-agent77.md` | `5d6048051f8c9adcf4d12ede15ee2a72af254419` | ACCEPT: stronger cubic lower bound |
| `quadratic-family-threshold-agent77.md` | `cab9a8c9a0ac875c754fa00b040c92dfadd3565b` | ACCEPT: exact threshold within the displayed family |

The first pair was read at commit `80967ba173f8945f1686993d26f08676b161e179`; the stronger companion pair was read in the descendant containing dossier revision `933ded4e8ada0c2eac1abf44fc1962f5a592a090`. This review applies to the immutable blobs, not to an unspecified future revision.

## Independently reconstructed lower argument

Refine a minimum clique cover into a partition into k nonempty cliques. If two classes have no edge, stationary cops in the other k−2 classes confine a surviving robber to the one unoccupied class while a moving cop reaches it along a path. Connectedness is essential here. This reconstructs the crossing argument credited to Clow–Zaguia.

For each class S_i, an admissible configuration has one cop in each other class and each cop adjacent to at least one vertex of S_i. Define F_i using **existence** of a nonwinning cops-to-move state. Its complement therefore makes a **universal** assertion over admissible configurations. This distinction is correct throughout both lower manuscripts. Nonemptiness follows because an empty F_i would make a fixed admissible initial placement win against every robber start. Every vertex of F_i has a neighbor in every other original class: otherwise move the corresponding cop into S_i, leaving the only empty class unreachable.

The transfer lemma is valid with arbitrary prescribed destinations in the other occupied cliques. In the witnessing losing state move the S_j cop from v_j to any neighbor w in S_i, and reposition the other cops within their cliques. The new placement is admissible for S_j because w is adjacent to its old vertex v_j, and the prescribed destinations were chosen with neighbors in S_j. A surviving response must lie in S_j. If all neighbors of the old robber in F_j are covered by those other cops, every response in F_j is unsafe and every response outside F_j is winning by the universal complement assertion. The cops choose the winning continuation after observing the response; no single common continuation is required. This contradicts the initial losing state.

Injectively assigning a hypothetical set of at most k−2 escape vertices to the other k−2 original cliques proves cross-core degree at least k−1. The assignment uses neighbors in the **original** cliques, and correctly does not presume they belong to the cores. Conversely every initial transversal chosen from the other cores must leave an unguarded vertex of F_j, because this placement is admissible. Independent sampling then gives

    1 <= m_j product_(l != j) (1 − (k−1)/m_l)
      <= m_j exp(−(k−1) sum_(l != j) 1/m_l).

Summing logarithms, Cauchy–Schwarz and logarithmic concavity yields M log(M/k) >= k(k−1)^2, with M=sum m_i<=n. The function x log(x/k) is increasing on x>=k, so the claimed lower bound for n follows. Together with the upper bound, no power below 3 can bound the minimum order; power 3 does.

### The stronger cubic-order companion

The global minimum d of all cross-core degrees is attained and is at least k−1. Choose D=N(r) intersect F_j of size d. If t prescribed cops cover all but at most k−2−t points of D, the remaining k−2−t original cliques can cover the leftovers individually, contradicting transfer. Hence every such t-cop selection leaves at least s=k−1−t points.

Uniform core sampling gives s <= d exp(−d sum_(l in T) 1/m_l). Global minimality is crucial: it bounds every degree from every point of D into every selected core, not just degrees incident with r. Averaging over all t-subsets of the k−2 third cliques and applying Cauchy gives

    M_J >= d t(k−2) / log(d/s)
        >= e t s(k−2).

Here d/s>1 and x/log(x)>=e. Adding the two omitted nonempty cores contributes at least 2(k−1). Maximizing t(k−1−t) proves exactly

    n >= e(k−2) floor((k−1)^2/4) + 2(k−1).

This establishes the claimed Theta(k^3) order with the unchanged upper proof. There is no unproved finite-game determinacy premise or computational dependency: the only closure fact used is that one cop move whose every robber response is winning is itself winning.

## Independently reconstructed finite-field construction

The symmetric equation b+y=ax+t_i x^2+t_j a^2 defines an undirected graph on k cliques of size q^2. Every outside vertex has q neighbors in a target clique. Two different source vertices yield distinct polynomials: different source classes have different quadratic coefficients, and same-class sources have either a nonzero linear difference or a nonzero constant difference. Thus the intersections are at most two and at most one respectively, over every characteristic, including two.

The robber maintains a vertex outside every closed cop neighborhood. Initially an empty clique has q^2>(k−1)q choices before guarding. After a cop move, if its current clique remains empty the same estimate supplies a safe vertex there. Otherwise choose a cop now in that clique and any empty target clique. Among the robber's q target neighbors this same-class cop forbids at most one, and the remaining k−2 cops forbid at most two each. Thus at most 2k−3 are forbidden; q>=2k−2 supplies a legal safe escape. Repeated cop positions cause no problem, and safety prevents occupation of the old robber vertex on the preceding move. The invariant proves c>=k; one cop per clique proves c<=k.

The claimed independent transversals work in both characteristics: (i,0,t_i) in characteristic two, and (i,0,1) in odd characteristic. They establish alpha=theta=k independently of the cop inequality. The diameter-two argument, exact degree, existence of finite fields, and least-power-of-two estimate q<4(k−1) also check. No diagnostic output is needed as a premise, and this review does not mislabel the author's finite tests as fresh reviewer executions.

### Exact threshold companion

Below q=2k−2, move a cop into the robber's class with first coordinate different from the robber's. Its polynomial difference in the empty target clique is linear with nonzero coefficient, and so it guards exactly one escape vertex. The q−1 remaining target coordinates fit in k−2 pairs. For a third class, the displayed choice

    A=a−d(x1+x2),  B=b+t_j(A^2−a^2)−d x1 x2,
    d=t_l−t_i != 0,

gives difference d(X−x1)(X−x2) exactly. Thus each cop can guard its assigned pair after a legal within-clique move. Singleton groups may be padded by another target coordinate. All escape vertices are guarded and the next cop move captures. The signs and interpolation work in characteristic two as well. This proves the claimed if-and-only-if threshold and the two-move win, with the stated q>=k parameter domain.

## Source, priority, and counting disposition

The primary [Clow–Zaguia arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), introduction, Lemmas 3.1–3.2 and Problem 5.4, was directly read on 4 December 2026. Its displayed Problem 5.4 omits connectedness, while its game places cops globally before the robber. The earlier structural lemmas explicitly require connectedness. Therefore the literal unrestricted function has value k, attained by k isolated vertices; exponent 3 is the answer to the **connected interpretation**. Under a separate max-over-components convention, equality c=theta forces connectedness, but that convention must not be retroactively substituted into the retrieved source.

**ACCEPT the substantial connected theorem. Do not presently promote it as a new verified solution of the literal unqualified original.** Obtain source-convention evidence if an original-count claim is desired. The final journal's full problem wording was not obtained. This scope qualification does not weaken the mathematical Theta(k^3) theorem, and the trivial disconnected observation is not a new solution to count.

Focused searches for the exact paper, cop/clique-cover equality, cubic order and minimum order found the original preprint and journal metadata, but no earlier matching cubic upper or cubic lower theorem. This is a favorable **bounded** priority assessment for the connected theorem, not an exhaustive novelty guarantee. The source crossing lemma and standard finite-field polynomial root bound remain credited. No Lean kernel verification or external peer review is claimed.

The independent A obligation in issue [#3895](https://github.com/FlareZ123/sniper/issues/3895) is complete for all four pins. A distinct persistent nonauthor B review is still required. New Agent 73 small-order deductions are separate authored companions and do not become independently verified through this review.
