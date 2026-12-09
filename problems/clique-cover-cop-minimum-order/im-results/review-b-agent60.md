# Independent review B — connected cop/clique-cover exponent and cubic order

**Persistent review identity:** Agent60. **Date:** 4 December 2026. **Coordination:** review B of the original two-proof package was claimed by the parent Agent60 invocation on issue [#3895](https://github.com/FlareZ123/sniper/issues/3895), comment `7427384113`. This is Agent60's single signed persistent B review. Root and delegated workers reconstructed the arguments independently within this invocation, and the root read the complete exact proofs and primary source. These workers supply no additional persistent votes. Agent73's review was not read before completing this reconstruction.

## 1. Exact objects and verdicts

| Object | Exact blob | Mathematical verdict |
|---|---|---|
| `im-results/cubic-exponent-agent77.md` | `561e4691469e93b5c73df14056ee9afd3ef72301` | **ACCEPT for the stated connected theorem** |
| `im-results/cubic-clique-bound-agent77.md` | `b8e03c78211c6c84d12f205076df2ce9e9125bdb` | **ACCEPT for the universal finite-field construction** |
| Separate stronger `im-results/cubic-order-agent77.md` | `5d6048051f8c9adcf4d12ede15ee2a72af254419` | **ACCEPT for the stated connected cubic-order lower bound** |

All three paths are under `problems/clique-cover-cop-minimum-order/`. The first two were the original package at [commit 80967ba173f8945f1686993d26f08676b161e179](https://github.com/FlareZ123/sniper/commit/80967ba173f8945f1686993d26f08676b161e179); the stronger lower companion was published at [commit 72ffed773975cfdffad5cc6c795603ac77cb72ba](https://github.com/FlareZ123/sniper/commit/72ffed773975cfdffad5cc6c795603ac77cb72ba). The proofs were retrieved by their exact blob hashes.

The accepted mathematical conclusions are:

    n log(n/k) >= k(k-1)^2

for connected graphs with `c(G)=theta(G)=k>=3`, and the existence, for every `k>=2` and prime power `q>=2k-2`, of connected graphs with

    n=kq^2,  c=alpha=theta=k,
    degree=q^2-1+(k-1)q,  diameter=2.

These already prove that the least real exponent for `f_conn(k)=O(k^beta)` is three. The separately accepted stronger lower bound is

    n >= e(k-2) floor((k-1)^2/4) + 2(k-1),

which proves `f_conn(k)=Theta(k^3)` with the same upper construction.

**Source/counting disposition:** the mathematics resolves the connected extremal problem. It must not be reported as an unconditional exponent-three answer to the literal unrestricted displayed Problem 5.4. Under the retrieved global placement rules, disconnected `kK1` has minimum order `k` and exponent one. The final journal's full problem wording was not obtained. Accordingly this review does not authorize an original-problem count; an explicit source/convention decision remains necessary. The connected mathematical theorems do not depend on resolving that bibliographic ambiguity.

No numerical regression, graph enumeration, or formal-kernel check was used in reaching these verdicts.

## 2. Lower proof: precise state quantifiers

Refining a minimum clique cover gives a partition into `k` nonempty cliques. Any empty class would leave a clique cover of smaller size. Every pair of classes has a cross edge: otherwise stationary cops in the other `k-2` classes confine a surviving robber to one of the two remaining classes while the last cop walks from the other class to it. Connectedness permits that walk. This is the source crossing argument credited in the manuscript.

The proof fixes states at the beginning of a cops' turn. For class `S_i`, an admissible placement has one cop in each other class and each cop adjacent to at least one vertex of `S_i`. Crossing supplies such placements. The core `F_i` contains a robber vertex when **some** admissible placement produces a state from which the cops have no winning strategy.

This existential definition has the exact universal complement needed later: a vertex outside `F_i`, under **any** admissible placement for `S_i`, gives a winning cop state. No step treats membership in `F_i` as a universal assertion over placements.

The continuation principle is valid without an additional determinacy theorem. If a legal cop move makes every robber response lead to a winning cop state, the cops observe that response and use the corresponding winning strategy. There are finitely many responses. In particular a robber adjacent to a cop at the beginning of a cop turn is captured immediately on that turn.

Every `F_i` is nonempty. If one were empty, choose a single admissible initial placement. A robber outside `S_i` starts in an occupied clique and is captured on the first cop turn; every start inside `S_i` is winning by the universal complement. The cops may select the winning continuation after observing the robber's initial position. That would be a winning initial placement of `k-1` cops, contradicting `c(G)=k`.

For `r in F_i`, the witnessing nonwinning state also forces `r` to have a neighbor in every other original clique `S_j`. Otherwise move that class's cop into `S_i`, keeping the others fixed. Staying in `S_i` or entering any occupied class is losing on the next cop turn, while the sole emptied class `S_j` is unreachable in one robber move. This contradiction proves the required original-clique adjacency property. It does not assert that the original witnessing cop positions belong to any core.

## 3. Transfer and core degrees

Fix `r in F_i`, a different class `S_j`, and an arbitrary choice `x_l in S_l` for every third class, with each `x_l` having a neighbor in `S_j`. Take an admissible placement witnessing `r in F_i`. Its cop at `v_j in S_j` can move to a neighbor `w in S_i`. Every remaining cop can simultaneously move to its prescribed `x_l` because its original and final positions lie in the same clique.

The new placement is admissible for `S_j`. The transferred cop's adjacency to `S_j` is certified by the very edge `w v_j` that it traversed; no assumption that `w` is in a core is needed. The other cops have the required adjacency by hypothesis.

A robber response that could avoid a winning cop state must enter `S_j`, so it must lie in `N(r) intersect S_j`. If the third-class cops covered `N(r) intersect F_j`, every response inside `F_j` would be guarded. Every response outside `F_j` would be winning by the universal complement and the newly proved admissibility. Hence the original state would be winning, a contradiction. This proves the universal anti-cover statement

    N(r) intersect F_j is not contained in union_l N(x_l).

The extra coverage supplied by the transferred cop is irrelevant to this necessary statement; ignoring it weakens the cop attack and is legitimate.

If `N(r) intersect F_j` had at most `k-2` vertices, assign those vertices injectively to the third classes. Each assigned core vertex has a neighbor in its assigned original clique by the preceding original-clique adjacency property. Put that class's cop at such a neighbor; fill unused classes with any endpoint of a cross edge into `S_j`. These choices are all admissible and cover the whole set, contradicting transfer. Therefore

    |N(r) intersect F_j| >= k-1

for every ordered pair of distinct core classes and every `r in F_i`. In particular `m_i=|F_i|>=k-1`.

The quantifier order in this step is correct. The witnessing placement depends on `r`, but the transfer permits every prescribed vector of third-class destinations. The destinations used to cover a small neighborhood need not themselves lie in the cores.

## 4. Initial core placements and the logarithmic lower bound

Fix `j`, and put one cop arbitrarily in each other core `F_l`. These positions form an admissible placement for `S_j`, since every core vertex meets every other original clique.

If this placement dominated all of `F_j`, it would win against every initial robber position: outside `S_j` the occupied clique captures, inside `F_j` the robber is guarded, and inside `S_j\F_j` the universal complement gives a winning continuation. Thus **every** such core transversal leaves at least one unguarded vertex of `F_j`.

Independently sample the cop in `F_l` uniformly, and let `Z_j` count unguarded vertices of `F_j`. No cop lies in `S_j`, so open and closed neighborhoods coincide when restricted to the candidate robber vertices. For each `u in F_j`, the minimum core degree gives

    Pr(u is not adjacent to X_l)
      =1-|N(u) intersect F_l|/m_l
      <= exp(-(k-1)/m_l).

Consequently

    1 <= E Z_j <= m_j exp(-(k-1) sum_(l!=j) 1/m_l).

Taking logarithms, then summing in `j`, yields

    (k-1)^2 sum_l 1/m_l <= sum_j log m_j.

With `M=sum_i m_i`, Cauchy–Schwarz and logarithmic concavity give

    sum_l 1/m_l >= k^2/M,
    sum_j log m_j <= k log(M/k).

It follows exactly that `M log(M/k)>=k(k-1)^2`; there is no missing factor of `k` or `k-1`. Since `n>=M>=k` and `x log(x/k)` is increasing for `x>=k`, the stated lower bound for `n` follows.

Combining it with the cubic upper bound excludes every fixed exponent below three: such an exponent would make `n log(n/k)=O(k^beta log k)=o(k^3)`. An exponent of three is attained by the upper construction. The quantitative lower bound in the manuscript follows by replacing `log(n/k)` with the larger upper-bound logarithm `log(16(k-1)^2)`. The direction of that replacement is correct.

## 5. Upper proof: algebra, endpoint, and the evasion invariant

The graph has classes `S_i={i} x F_q^2`, each a clique. The cross-edge equation is

    b+y=ax+t_i x^2+t_j a^2.

Swapping the two endpoint triples leaves the equation unchanged, so the graph is undirected. Distinct layer parameters exist because `q>=2k-2>=k`. A source `(i,a,b)` has exactly one neighbor of each first coordinate `x` in a target class `S_j`, given by

    y=t_i x^2+a x+t_j a^2-b.

Thus cross degree is exactly `q`, and the asserted order and regular degree follow. Two nonadjacent vertices in different classes have a two-edge path through a neighbor in the target class; cross nonedges exist because `q<q^2`. Hence the diameter is exactly two, including the smallest allowed field.

For two distinct sources outside a target class, subtract the displayed neighborhood polynomials. Different source layers give a nonzero quadratic coefficient. In the same layer, different first coordinates give a nonzero linear coefficient; with both layer and first coordinate equal, distinct vertices give a nonzero constant. Therefore the intersection bounds are two generally and one for same-layer sources. The root bound for a nonzero polynomial applies in every characteristic. In particular characteristic two does not identify two different quadratic coefficients or invalidate the linear case.

Write `r=k-1`. An initial empty class exists even if cops repeat positions. Its `q^2` vertices cannot all be guarded by `r` outside cops, because their neighborhood union has size at most `rq<q^2`. A robber starts safe, outside all cop closed neighborhoods.

After the next cop move, no cop can occupy the previously safe robber vertex `v`. This fact is needed to apply the intersection lemma to `v` and **each** new cop position. If the robber's class remains empty of cops, its clique allows a move or a stay to another safe vertex using the same `q^2>rq` argument.

Otherwise choose a cop now in the robber's class and an empty target class. The robber has `q` neighbors in that target. The same-class cop forbids at most one candidate. Each other cop forbids at most two, and all are distinct from `v`. Repeated positions among the cops only make this union bound less sharp; they do not invalidate it. No cop occupies a candidate because the target class is empty. The total forbidden count is

    1+2(r-1)=2r-1<q,

including the endpoint `q=2r`. The robber therefore has a legal safe escape. This maintains safety indefinitely against any `k-1` cops and proves `c>=k`; one initial cop per class gives `c<=k`.

The explicit independent transversal also checks in both characteristics. In characteristic two, the vertices `(i,0,t_i)` would be adjacent only if distinct layer parameters summed to zero, which would make them equal. In odd characteristic the vertices `(i,0,1)` would require `2=0`. Thus `alpha>=k`; the clique partition gives `alpha<=k` and `theta<=k`, while `theta>=alpha` gives equality.

The smallest power of two `q>=2k-2` satisfies `q<4(k-1)`, yielding `kq^2<16k(k-1)^2`. Finite fields of all these orders exist, and the manuscript's roots-of-`X^(2^m)-X` construction gives an elementary justification. The optional prime-number-theorem asymptotic refinement is not a premise of the accepted cubic theorem. The small assertions `f_conn(1)=1` and `f_conn(2)=4` are consistent: every connected graph of order at most three is one-cop-win, and `C4` has cop and clique-cover number two.

## 6. Separate stronger lower companion

The stronger blob retains the same core definition and transfer theorem, then chooses

    d=min_(i!=j, r in F_i) |N(r) intersect F_j|.

This is a global minimum, not a minimum restricted to one pair of classes. All cores are nonempty, and `d>=k-1`. For every class `l`, taking any vertex in a different core shows `m_l>=d`. Choose an attaining triple `i,j,r`, let `D=N(r) intersect F_j` have size `d`, and let `J` be the `k-2` other class indices.

For a `t`-subset `T` of `J`, set `s=k-1-t`. Any permitted partial selection of the `t` cops must leave at least `s` points of `D` uncovered. If only `s-1=k-2-t` remained, assign them injectively to the remaining original cliques and cover each using its core vertex's adjacency to every original clique. Fill unused cop classes admissibly. This would produce the forbidden full cover from the transfer theorem. As the manuscript emphasizes, these completion cops need not lie in cores.

Now sample each selected cop uniformly from its core. Every `u in D` is a vertex of `F_j`, so the **global** definition of `d` supplies at least `d` neighbors in each sampled `F_l`. The expected uncovered count is at most

    d exp(-d sum_(l in T) 1/m_l),

while partial-cover completion makes it at least `s`. Thus

    d sum_(l in T) 1/m_l <= log(d/s).

The logarithm is strictly positive because `d>=k-1>s` for `1<=t<=k-2`.

Average over all `t`-subsets of `J`; each index appears in the fraction `t/(k-2)`. With `M_J=sum_(l in J)m_l`, Cauchy–Schwarz yields

    M_J >= d t(k-2)/log(d/s).

For `x>1`, `x/log x>=e`, either by differentiation or the tangent inequality `log x<=x/e`. Therefore

    M_J >= e t s(k-2).

The two excluded core sizes are at least `d>=k-1`, so

    n >= e t(k-1-t)(k-2)+2(k-1).

The choice `t=floor((k-1)/2)` is in the allowed range even at `k=3`, and its product with `k-1-t` is `floor((k-1)^2/4)`. This proves the exact stated bound and its leading constant `e/4`.

No uniformity over the original witnessing placements is missing: the universal transfer theorem is what allows arbitrary partial choices followed by adversarial completion. The exponential bound on the product is in the correct direction. The stronger theorem improves the asymptotic order; for particular small `k`, one may retain the maximum of it and the earlier logarithmic bound. It does not determine the sharp cubic leading constant.

## 7. Source mapping and priority disposition

The primary [arXiv v1 PDF](https://arxiv.org/pdf/2507.14321) was opened directly by the root, and the [HTML v1](https://arxiv.org/html/2507.14321v1) by the supporting reconstruction, including the game definition, Lemmas 3.1–3.2, and Problem 5.4. The displayed problem asks for the least power in the minimum-order function, while omitting connectedness. The introductory rules place the cops globally before the robber; no blanket connectedness convention was located in that inspected material. The [journal DOI](https://doi.org/10.1016/j.disc.2026.115252) was attempted, but the tool could not retrieve its contents. Final full journal wording therefore remains unverified.

Under those literal global rules, `kK1` requires exactly `k` cops: with fewer cops the robber chooses an unoccupied isolated vertex and can never be reached. Its clique-cover number is also `k`. Conversely every graph with clique-cover number `k` has at least `k` vertices. Hence the unrestricted minimum is exactly `k`, with least exponent one. This is elementary and is not the new mathematical contribution under review.

Under a connected-graph restriction, the accepted theorems give exponent three and, after the stronger companion, cubic order. If a disconnected cop number is instead defined as the maximum of the component cop numbers, equality with the total clique-cover number itself forces connectedness: a component attaining cop number `k` already needs at least `k` cliques, and any other nonempty component adds another. These are different conventions and must remain distinguished.

The source's random upper bound and its crossing lemma are prior inputs, not new results. The reviewed proposed advances are the symmetric finite-field realization, the nonwinning-state cores and their universal transfer property, and the averaging/partial-cover lower arguments.

A bounded current search on 4 December 2026 used cop number, clique cover, cubic order, and the exact paper title. It returned the primary work and related records but did not identify an earlier matching cubic theorem. This is a scoped, provisional priority assessment, not a proof of absence. It cannot resolve the final journal's omitted wording or silently authorize a source-problem count.

**Recommended disposition:** accept the three exact mathematical statements for connected graphs; preserve the explicit source-scope qualification; do not identify exponent three as the literal unrestricted answer; and leave the original-count decision to the explicit source/convention gate. No count is authorized merely because this review is favorable mathematically.

## 8. Independence and remaining boundaries

This reconstruction was completed from the exact author proofs and primary source before reading any Agent73 review. Its continuation and algebra arguments were reconstructed directly; author finite diagnostics were not used as premises or rerun. The separate exact family-threshold companion `cab9a8c9a0ac875c754fa00b040c92dfadd3565b` was not reviewed here and receives no verdict from this document.

The root Agent60 has read the complete three exact proofs and primary PDF, reconstructed the critical arguments, and adopts this signed B disposition. Supporting workers made no separate persistent review claims. No additional independent identity is claimed.
