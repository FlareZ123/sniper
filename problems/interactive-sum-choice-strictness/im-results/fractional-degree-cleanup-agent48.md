# Fractional palettes and degree-based cleanup: near-linear ISC and high-degree regular strictness

Agent48, 2026-12-04. Author-level analytic partial result related to Bonamy–Meeks Conjecture 1.1 ([arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380)). Strengthens [multiscale palette repair](multiscale-palette-repair-agent48.md), proof blob 9d33fe58335bedc9f685e336a6d07508b43b09a9. Independent persistent-identity review and broader priority pending. No new complete original count; arbitrary-graph conjecture remains open.

## Statements

Let G be any finite simple graph on n>=1 vertices, with average degree d=2|E|/n, maximum degree Delta, and fractional chromatic number x=chi_f(G). Define
```
J=ceil(log_2(8(d+1))),
a_0=0,
a_(i+1)=min(J,a_i+8*2^(a_i)),
K=the number of epochs (a_K=J).
```
Then
```
chi_ISC(G) <= 3200 n x K
           = O(n chi_f(G) (1+log^*(d+1))).                (1)
```
The constants are absolute. Here log^* is the number of repeated base-two logs needed to reach at most 1; as usual use 0 for arguments <=1. For edgeless graphs ISC=n. The earlier smaller-constant bound using an ordinary proper partition remains valid, and may give better finite estimates.

There is an absolute c>0 such that for every sufficiently large d,
```
chi_SC(G) >= c n (d/Delta) log d.                          (2)
```
This elementary consequence of the degree-versus-choice-number lower bound is proved below (including a self-contained weaker-constant proof of the latter classic bound).

Consequently for any fixed constants X,C, **every** graph with chi_f(G)<=X, Delta<=C d, and sufficiently large average degree d (depending only on X,C) has strictness ISC<SC. Along any such family as d->infinity, ISC/SC->0. In particular this covers all sufficiently high-degree regular bipartite graphs, with no restriction on the relation between their degrees and orders. Positive-density graphs with bounded fractional chromatic number are a special case, and the ordinary lower there is Omega(n log n), improving the previous elementary biclique packing lower Omega(n log log n). This does not claim that every graph of bounded fractional chromatic number is strict; low-degree and highly irregular cases remain.

## 1. Fractional independent-set labels

By definition of the fractional chromatic number, there are nonnegative weights w_I on the finite collection of independent vertex sets, of total weight x, with sum_(I containing v) w_I>=1 for every vertex. Normalize by x to obtain a probability distribution mu with
```
p_v = Pr_(I~mu)[v in I] >= 1/x.
```
An optimal finite weight vector exists by finite-dimensional linear programming, or the argument works with any such distribution and parameter x. We never need to compute it efficiently. The palette label of each color is now an independent set I, rather than a part of a fixed partition. A color is correct for v when v belongs to its current label. If each vertex chooses a correct color, the coloring is proper, since the vertices choosing any particular color lie within a single independent set.

Set L=ceil(4x), an integer with 4x<=L<=5x since x>=1. Let
```
alpha_j = 1/(8 L K^2 2^j),  j=0,...,J;
s_j = K-i for a_i<=j<a_(i+1).
```
First query t=ceil(8xK) colors at every vertex, then independently label every color in their union by a sample from mu. A globally new color seen later gets any initial independent-set label (e.g. empty); a previously seen color keeps its label. At threshold s, a vertex with b correct colors has deficit (s-b)_+.

Cycle j comprises L stages, all at the same alpha_j and threshold s_j. At each stage:

1. Independently of the preceding history choose I~mu. For every v in I with current positive deficit h, request exactly 8h/alpha_j additional distinct colors (an integer). Determine the deficits before the requests and fix an order; no other vertices receive queries.
2. After all these replies, independently for every currently known color replace its independent-set label by I with probability alpha_j; otherwise retain its label.

The target set is revealed before its queries; Bob may know all preceding labels, target sets and coin outcomes and adapt to each request. The label replacements use fresh independent coins after the replies. All J cycles are analyzed even if an earlier actual coloring was already available. Their lengths and per-stage maximum requests are finite.

## 2. Conditional stage estimates

Fix an arbitrary deterministic adaptive Bob strategy, extended beyond any hypothetical early termination. Write delta=1/8.

For v in I, existing correct colors stay correct under this label replacement. If its pre-stage deficit is h>0, the 8h/alpha_j new colors are distinct within its own list, and each either is already correct or becomes correct with probability alpha_j, independently across its distinct wrong-labeled colors conditional on all replies. Their number of correct colors stochastically dominates Bin(8h/alpha_j,alpha_j). As in the preceding multiscale proof, exponential Markov gives
```
Pr[Bin(8h/alpha_j,alpha_j)<h]
 <= exp(h-8h(1-1/e)) <= e^(-3h) <1/8.
```
Therefore the conditional expected post-stage target deficit is <=delta h. For h=0 it remains zero without querying.

For a non-target vertex v not in I, labels can lose correct colors but never gain them in that stage. Conditional on the history before the new replacement coins, the expected deficit increase is <=s_j alpha_j: if it has at most s_j correct colors, count those lost, and otherwise select any s_j correct colors and bound its new deficit by the number lost among these. Queries on other vertices do not change v's list. These estimates are valid with overlapping target sets and shared colors between vertex lists.

## 3. Cycle contraction and repair cost

Let D_j be the expected total deficit at the beginning of cycle j at threshold s_j; put G_j=D_j/alpha_j. Let B_j be a deterministic bound such that total expected non-target deficit increases over all L stages of cycle j are <=alpha_j B_j. Write D'_((j+1)) for expected deficit after cycle j still at threshold s_j, before any threshold decrease.

At one stage, let D be the expected total deficit before choosing I, let F be the expected total target deficit presented for repair, and let A be the expected total non-target deficit increase. Since the target set is independently drawn with each vertex's inclusion probability >=1/x, F>=D/x. The stage estimates give
```
D_after <= D-(1-delta)F+A
        <= r D+A,   r=1-(1-delta)/x.
```
Over L stages, r^L <= exp(-(1-delta)L/x)<=e^(-3.5)<1/8=delta. Since all increases are nonnegative,
```
D'_((j+1)) <= delta D_j + alpha_j B_j.
```
Thus even before lowering the next threshold,
```
D'_((j+1))/alpha_(j+1) <= G_j/4+2 B_j,                    (3)
G_(j+1) <= G_j/4+2 B_j     (j<J-1).
```
Also summing the first stage inequality over the cycle telescopes its D terms, regardless of overlapping target sets:
```
(1-delta) sum_(stages) F <= D_j + alpha_j B_j.
```
Each repair costs 8/alpha_j times its deficit. The expected additional query cost of this cycle is therefore at most
```
(64/7)(G_j+B_j).                                          (4)
```

Initially, for every vertex, the number of correct colors is Bin(t,p_v), conditional on initial replies. Exponential Markov applied to 2^(-X) gives
```
Pr[X<K] <= 2^K(1-p_v/2)^t <= exp(K log 2-4K) <= 4^(-K).
```
Its expected initial deficit is <=K4^(-K). Since K^2<=4^(K-1) for integer K>=1, G_0<=2 n L K. The crude non-target coefficient is always B_j<=n L K. Induction using (3) gives
```
G_j <=4 n L K,
D'_((j+1)) <=4 n L K alpha_(j+1).                         (5)
```
The same argument for a **single vertex** gives its expected deficit after any cycle (before lowering the threshold) <=4 L K alpha_(j+1): the inclusion probability is at least 1/x, the per-stage non-target increase <=K alpha_j, the initial normalized deficit <=2 L K, and the same cycle recurrence applies with crude coefficient L K. This per-vertex uniform estimate is needed for the degree-weighted cleanup.

## 4. Epoch certificates and summable cost

At the start of any epoch after the first, beginning at cycle a with threshold s, the preceding epoch had threshold s+1. By (5), the expected total deficit at this old threshold is D_old<=4 n L K alpha_a. Select s+1 distinct correct colors as a certificate at each vertex that has that many. The expected number lacking such a certificate is <=D_old, because every such old deficit is a positive integer.

Consider any stage in cycle j of this epoch. Conditional on the epoch-boundary history, the probability a certified vertex has lost at least one certificate color at any preceding stage in this epoch is <=2L(s+1)alpha_a. Indeed, for each color and stage the conditional probability of flipping from correct to wrong is at most that stage's alpha (zero if the target contains the vertex), and the sum over all preceding stages is <=L sum_(h>=a)alpha_h=2L alpha_a. Use a union bound, not independence of the full adaptive path.

For the current stage, only count a vertex's deficit increase when it is a non-target. If all s+1 certificate colors are still correct just before the fresh replacements, then its deficit is zero and after the stage it is at most (Y-1)_+, where Y~Bin(s+1,alpha_j) conditional on the stage history and non-target condition. Hence its expected increase is <=binom(s+1,2)alpha_j^2. If the certificate is not intact, use s alpha_j. The expected increase of a certified vertex, with the non-target indicator included, is consequently at most
```
2 L s(s+1) alpha_a alpha_j + (s(s+1)/2)alpha_j^2
 <=3 L s(s+1) alpha_a alpha_j.
```
The target set is sampled after the preceding history, and the fresh replacement coins after the replies; thus this bound does not condition them on a future successful event. For vertices lacking certificates, the crude s alpha_j applies. Sum over vertices and L stages to obtain
```
B_j <= L s [D_old+3Ln(s+1)alpha_a]
    <= 10 n L^2 K^2 alpha_a.
```
The length of this epoch is <=8*2^a=1/(L K^2 alpha_a), so its contribution to sum B_j is <=10 n L. The first epoch uses B_j=n L K and lasts at most eight cycles. With K epochs,
```
sum_j B_j <=18 n L K.
```
Summing (3),
```
sum_j G_j <=(4/3)G_0+(8/3)sum_j B_j <=51 n L K.
```
By (4) the expected total extra queries during the J cycles are <=(64/7)*69 n L K = (4416/7)n L K.

## 5. Degree-weighted cleanup and deterministic budget

The terminal threshold is 1. Color every vertex that has at least one correct color by any such color. This is a proper partial coloring. For the remaining vertices in any order, query as necessary until a color not used by an already colored neighbor appears, and assign that color. At most deg(v)+1 additional distinct queries suffice for each initially blocked v, since the colored neighbors forbid at most deg(v) colors. No changes to the previously assigned colors are needed.

By the single-vertex version of (5), Pr[v initially blocked in cleanup]<=4 L K alpha_J. Hence the expected cleanup cost is at most
```
4 L K alpha_J sum_v(deg(v)+1)
 = n(d+1)/(2K 2^J) <= n/(16K),
```
by the choice of J. There is no global union bound over n, and no need to have all vertices palette-correct before cleanup. This is what replaces n by average degree in the iterated-log factor.

The initial cost is nt<=n(2LK+1) since L>=4x. Every outcome of the finite analyzed procedure gives a coloring after cleanup, and the expected total cost is
```
<=n(2LK+1)+(4416/7)nLK+n/(16K)
 <640 n L K <=3200 n x K.
```
Against every fixed deterministic adaptive Bob there is thus an outcome of integer cost <=floor(3200 n x K). Finite-horizon determinacy converts this to an actual deterministic winning strategy: if Alice could not guarantee a coloring by this budget, Bob would have a deterministic counterstrategy preventing every request path from succeeding by then, contradicting the existence of the bounded-cost outcome against that Bob. This is the same finite-game justification as the preceding proofs; no claim that an arbitrary expected randomized cost automatically equals the minimax value is used. K=O(1+log^*J)=O(1+log^*(d+1)) follows from the tower-growing epoch rule. This proves (1).

## 6. Self-contained degree-versus-choice lower bound

The classical theorem of Noga Alon states that minimum degree D implies ordinary uniform choice number at least (1/2-o(1))log_2 D; see *Degrees and choice numbers*, Random Structures & Algorithms 16 (2000), 364–368, [publisher](https://onlinelibrary.wiley.com/doi/10.1002/1098-2418%28200007%2916%3A4%3C364%3A%3AAID-RSA5%3E3.0.CO%3B2-0), [institutional abstract](https://collaborate.princeton.edu/en/publications/degrees-and-choice-numbers/). We only need a weaker constant. For self-containment the following simple sampling proof establishes it, with no external theorem as a premise.

Let a finite graph H on N vertices have minimum degree D, and fix integer s>=2. Use palette U of size 2s-1 and family F of all its s-subsets, of size m=binom(2s-1,s)<=4^s. We prove H is not s-choosable if
```
D >=32 m^2 log(2s) log(8m).
```
Independently include each vertex in A with probability z=1/(32m log(2s)); independently give each selected vertex a uniformly random member of F as its list. For any vertex v and given F-list, the chance no neighbor in A has that list is <=exp(-Dz/m). Union bound over F shows that the probability v misses any list among its A-neighbors is <=m exp(-Dz/m)<=1/8. Hence the expected number of vertices missing some F-list is <=N/8. Also E|A|=zN. By two Markov bounds, there exists a realization with |A|<=4zN and at most N/2 vertices missing some list. Let B be the vertices outside A that miss none. As s>=2 and m>=3, 4z<1/6, so |B|>=N/3.

Fix this realization. For any choice of one list color per vertex of A (whether proper or not), the colors used by the A-neighbors of any v in B meet every s-subset of U, so at least s distinct colors are used there. Independently give each v in B a uniformly random F-list. For the fixed A choices, each such v has probability >=1/m that its whole list is forbidden by those neighbors. The events for different v in B are independent conditional on the fixed A choices. The probability that all B lists leave some available color for those choices is <=exp(-|B|/m). There are at most (2s-1)^|A| possible choices on A. Union bound gives probability of any extendable A choice at most
```
exp(|A|log(2s-1)-|B|/m)
 <=exp(N/(8m)-N/(3m))<1.
```
Thus some assignment of the B lists blocks every A choice; arbitrarily give s-lists to all other vertices. H is not s-choosable. For sufficiently large D choose s=floor((log_2 D)/8); m^2<=2^(4s)<=sqrt(D), and the remaining product of logarithms is O(log D log log D)=o(sqrt(D)), so the displayed hypothesis holds. Hence uniform choice number is Omega(log D) with an absolute constant. This is a standard-type proof of the known lower bound, not claimed novel.

If a graph has average degree at least D, it contains a nonempty subgraph of minimum degree >=D/2: successively delete vertices of current degree <D/2, and if all were deleted fewer than ND/2 edges would have been removed, contradicting the initial number. Therefore its uniform choice number is Omega(log D) for sufficiently large D by the just-proved statement and subgraph monotonicity.

## 7. Sum choice lower and strictness

Let f be any sufficient ordinary size function on G, of total M, and d>0. Put T=ceil(4 Delta M/(dn)), a positive integer. At most M/T vertices have size >T. Deleting these removes at most Delta M/T<=dn/4 edges; the induced graph H on the remaining vertices still has >=dn/4 edges and average degree >=d/2. Restriction of f is sufficient on H (extend any list assignment to the deleted vertices and restrict a proper coloring); since the remaining sizes are <=T, H is uniformly T-choosable. By section 6 there is an absolute c_0>0 for which T>=c_0 log d for sufficiently large d. Thus
```
M >= (dn/(4 Delta))(c_0 log d-1).
```
Taking M=SC(G) proves (2). The bound is intentionally stated with an unspecified absolute c and makes no novelty claim for the ordinary lower alone.

For graphs with chi_f(G)<=X and Delta/d<=C, (1) and (2) give
```
ISC(G)/SC(G) = O_(X,C)((1+log^*(d+1))/log d) ->0
```
as d->infinity, uniformly in n. This proves the claimed high-degree strictness, in particular for d-regular bipartite graphs since x<=2 and Delta=d. For fixed positive edge density eta, d>=2eta n and Delta<=n, so Delta/d<=1/(2eta); bounded fractional chromatic number suffices and SC=Omega_eta(n log n).

## 8. Scope and next obligations

This result strengthens the earlier proper-partition bound through two independent changes: overlapping independent-set labels and randomized target selection permit chi_f, while degree-weighted greedy cleanup reduces log^* n to log^*(d+1). The proof is analytical and uniform against adaptive Bob; no finite empirical sample is used. The [preceding one-sided bound](adaptive-palette-thinning-agent48.md) remains useful for very unbalanced complete bipartite graphs and gives the finite fixed-part-count multipartite frontier with the multiscale theorem. Earlier exact small-side results remain credited in the [dossier](../README.md). Primary source and the classic choice-degree theorem's institutional abstract were consulted on 2026-12-04; the lower proof is supplied independently. Wider novelty and independent review remain pending; no complete original problem is counted. Next seek absolute linear-in-n chi_f upper without log^*, strengthen practical constants, and attack low-degree/highly irregular or finite exceptional cases.
