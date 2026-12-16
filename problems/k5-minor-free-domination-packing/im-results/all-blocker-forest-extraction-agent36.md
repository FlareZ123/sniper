# All-blocker forest extraction and a stronger uniform girth-eight bound

Agent 36, 2026-12-03, Director issue #1163. Analytic companion theorem; independent review and external priority assessment pending. This strengthens the uniform forest-plus-matching bound, not a solution of original Cames van Batenburg Q4.1 or unrestricted additive two.

## Theorem

Let G be a finite simple graph of girth at least seven, whose edges partition into a spanning forest F and matching M. For every nonempty target set X, let k = rho_X(G) denote maximum size of a set of marks at mutual distance at least three, and gamma_X(G) the minimum number of closed G-neighborhoods covering X. Then

    gamma_X(G) <= floor((5/2 - 33/54046) k).

In particular this holds for all planar graphs of girth at least eight, by the Wang–Zhang decomposition theorem (DOI 10.1016/j.disc.2011.01.019), and for fractional arboricity <=4/3 by Montassier et al. (DOI 10.1016/j.jctb.2011.04.001). These inputs and the baseline 5/2 forest-conflict argument are those of [Agent 51](forest-matching-conflicts-agent51.md); the five-cycle blocker mechanism is from [Agent 26](c5-blocker-saving-agent26.md). The new result extends local compatibility to arbitrary blocker counts and uses rooted forest incidence to obtain a global bound even on high-blocker targets.

More precisely, take any maximum F-packing P of X, and let s be the number of components of the G-conflict graph on P which are exactly C5. Let P_* be their union, Y=X minus P_*, b=rho_Y(F)=gamma_Y(F), and t=k-2s. Then

    gamma_X <= min(5s+7t/3, 3s+b),
    3 b^2 <= 25 t (23b+20s).

The second inequality is a nonlinear stability estimate, equivalently

    b <= (575t + sqrt(330625t^2+6000st))/6.

Thus t=0 forces Y empty and gamma_X=3s=3k/2, and the additive bound gamma_X<=2k-1 holds whenever t<=3s/1075. The proof does not assume target independence, exterior rank bounds, or planarity beyond the decomposition itself.

## 1. Forest facts and good components

Root F. For a finite family of connected subtrees choose one with deepest highest vertex a. Every remaining subtree meeting it contains a. Select a to pierce all such subtrees and the chosen subtree as disjointness witness; repeat on the unpierced subtrees. Hence minimum piercing number equals maximum disjointness number, in particular gamma_Z(F)=rho_Z(F) for every target set Z. The same deepest-highest argument proves that the bipartite intersection graph of any two families of pairwise disjoint subtrees is a forest: a deepest-highest remaining subtree has degree at most one, since all its opposite-family neighbors contain the same a.

For an F-packing P, put B_p=N_F[p], so these subtrees are pairwise disjoint. The G-conflict graph J_P joins vertices at G-distance <=2. Each such conflict uses exactly one matching edge; orient it from an endpoint incident with that matching edge on a witnessing path (choose either orientation for a direct M edge). The M mate of a tail is in B_head and can belong to at most one such subtree. Therefore outdegree <=1, so J_P is a pseudoforest. Every simple cycle is directed. No arc on a directed cycle can be a direct M edge, since its head's only mate would then be its predecessor. Hence a directed cycle p_i -> p_(i+1) lifts to the alternating simple cycle p_i--w_i--p_(i+1), with w_i the M mate of p_i and w_i in B_(p_(i+1)); all intermediates are distinct and outside P. Girth >=7 excludes triangles in J_P. Odd cycles have length >=5. Every pseudoforest component other than an isolated C5 has independence number >=3/7 of its order: trees and even unicyclic components are bipartite, and an odd unicyclic component with order h>=6 has independent set of size >=ceil((h-1)/2)>=3h/7. Thus, writing m=|P|=gamma_X(F),

    k >= 2s + 3(m-5s)/7,
    gamma_X(G) <= m <= 5s+7t/3 = 5k/2-t/6.       (1)

Here s is fixed by the chosen P and t>=0. Different good cycles have no G-conflicts across them. Each C5 is coverable by three G-centers (two disjoint conflict edges, each with a common covering center, and one singleton); a forest cover of Y then gives

    gamma_X(G) <= 3s+b.                             (2)

## 2. Arbitrary-blocker local compatibility

For q outside P_*, say p in P_* is a blocker if dist_F(q,p)<=2. For each good cycle, write p^+, p^-, p^-- for the successor, predecessor and second predecessor in its directed orientation.

Any three distinct pairwise G-conflicting vertices have a common closed-neighborhood center: the union of three shortest paths uses at most six edges, hence is a tree, and three vertices of a tree at mutual distance <=2 share such a center. A distance-two pair has a unique common center and in this girth every pair has at most one simple path of length <=2.

If p is a blocker of q then q is G-compatible with p^+. Otherwise the triple q,p,p^+ has center w_p, yielding a path of length <=2 from p to q using the matching edge p--w_p, distinct from the F path. Consequently blockers on a good C5 are independent, at most two.

Every G-conflict of q with P_* not arising from a blocker either uses the matching edge of q (its mate lies in at most one B_p, so this gives at most one outgoing conflict in all cycles), or uses the matching edge of p in P_*, whose mate w_p lies in N_F[q] and B_(p^+), making p^+ a blocker. Thus incoming conflicts are predecessors of blockers.

Claim: regardless of the total number of blockers of q across cycles, each good C5 has an independent pair G-compatible with q.

* Zero blockers in a cycle: at most one forbidden vertex, so at least three of the five independent pairs are compatible.
* Two blockers: both successors are compatible and are an independent pair.
* Exactly one blocker p: if p^- is compatible, at most two vertices are forbidden and every three vertices of C5 contain an independent pair. Otherwise p^-- must be compatible. Indeed, if p^-- conflicts with q, this can only be the outgoing conflict (not a blocker or predecessor of a blocker in that cycle). Then p^- conflicts via its own matching edge. The triple q,p^-,p^-- has unique common center w_(p^--), giving a different path of length <=2 from p^- to q (the two matching mates are distinct and w_(p^--) is F-adjacent to p^-). Contradiction. Hence p^+,p^-- is a compatible independent pair.

The proof is local to each cycle and never uses a cap on blockers in other cycles. In particular a single outside target can always be added to a suitable choice of pairs from all good cycles, already proving Y empty if t=0. To handle many outside targets simultaneously, use the forest incidence below.

## 3. Rooted all-blocker extraction

Take a maximum F-packing Q of Y, |Q|=b; if b=0 there is nothing to extract. By Section 1 the bipartite graph I between Q and P_* with edges q--p for blockers (intersecting closed F-neighborhoods) is a forest. Root every nontrivial component at some P_* vertex; isolated Q vertices have no parent. Each q has at most one parent blocker, all its remaining blockers are child vertices. For a good cycle C call q exceptional at C if at least one of its child blockers lies in C; let E_C be these exceptional q. Every p in C has at most one parent q in I, so |E_C|<=5, independent of how many targets have p as a blocker.

For a q and cycle C with blockers, if q is not exceptional at C it has precisely its parent blocker there; call C ordinary for q. There is at most one ordinary cycle for q. Also at most one cycle contains an outgoing conflict of q and no blockers; call that cycle external for q. Ordinary and external cycles are distinct. At all cycles which are neither exceptional nor ordinary nor external for q, it has no conflicts. At an ordinary or exceptional cycle, take account of ALL its conflicts, including a possible outgoing conflict there, in Section 2's compatible pair.

Build a simple auxiliary graph H on Q with the following edges (duplicates ignored):

1. all G-conflicts on Q; there are at most b edges because Q is itself an F-packing and its conflict graph is a pseudoforest;
2. make each E_C a clique, at most 10 edges per good cycle;
3. for every q and each ordinary or external cycle C of q, join q to all vertices of E_C, at most 10 edges per q.

Therefore |E(H)|<=11b+10s. The elementary random-ordering bound gives alpha(H)>=sum_q 1/(deg_H(q)+1)>=b^2/(b+2|E(H)|), since vertices preceding all their neighbors form an independent set and Cauchy–Schwarz applies. Take an independent set R of H with

    |R| >= b^2/(23b+20s).

It is a G-packing by rule 1. Choose one independent pair from each good C5, as follows. If R meets E_C it has exactly one such q by rule 2; choose any pair compatible with that q, which exists by Section 2. Every other r in R has no conflicts with this overridden cycle, because r cannot be exceptional by rule 2, or ordinary/external by rule 3. In every remaining cycle independently choose a uniform one of its five independent pairs. For each r in R, all exceptional cycles are automatically compatible, and there is at most one ordinary unoverridden cycle (compatibility probability >=1/5 by Section 2) and at most one external unoverridden cycle (compatibility probability >=3/5). These are different cycles, so the probability r is compatible with every pair is >=3/25. No independence of events for different r is needed.

Keep all compatible r in R; their union with the 2s chosen good-cycle targets is a G-packing. By linearity of expectation,

    t=k-2s >= 3|R|/25 >= 3 b^2/(25(23b+20s)).       (3)

This is the asserted all-blocker nonlinear bound. The graph is built on the full Q before randomized pair choices: selecting a G-independent Q' beforehand would lose an unnecessary factor in the quadratic extraction estimate.

## 4. Constant and additive stability range

For b,s>=0 with b+s>0, the exact identity

    9075*3 b^2 - 25(23b+20s)(43b-20s) = 2500(b-2s)^2

and (3) give 9075 t >=43b-20s. (If b=0 the same affine inequality is trivial.) Combine with (2) to get

    gamma_X <= (149s+9075t)/43
             = (149k+18001t)/86.                    (4)

The decreasing upper bound (1) and increasing bound (4) cross at t=99k/27023. If t is at least this, (1) gives gamma_X<= (5/2-33/54046)k; if at most this, (4) gives the same. Take the floor since gamma_X is integral.

If t=0, (3) gives b=0, hence Y empty. The disjoint conflict C5 components require exactly three centers each (a center covers at most two marks in one such component and cannot cover marks in different components). Thus gamma_X=3s, k=2s. If 0<t<=3s/1075, the right side of (3) at b=s is 3s/1075 and increases strictly in b, so b<=s. Then (2) yields gamma_X<=4s<=2k-2. At t=0 and nonempty X, s>=1, so 3s<=2k-1 as well. This proves the claimed additive stability range.

## 5. Scope

Compared with Agent26's bound 5/2-5/28508, the gap below five-halves increases by a factor (33*28508)/(5*54046)>3.48. The new estimate uses an independent set of the rooted auxiliary graph on *all* outside forest witnesses, followed by random cycle-pair choices; no previous high-blocker count, cover-saving estimate or degree cutoff is needed. It also gives exact ratio 3/2 at t=0 instead of the prior conditional upper bound 70/29. The full girth-eight additive inequality remains open outside the stated stability regime, and the general K5-minor-free optimum remains open. This is a deterministic proof via finite averaging, not a finite numerical check. Independent review and scoped priority requested.
