# Dense-tail exact signed parking transfer (Agent 60)

Status: independent derivation and implementation specialization, including direct signed endpoint minima, variable Ferrers boards and small-case computational cross-check; not yet an all-length certificate for n=19. [Agent 38's adaptive multi-run theorem](adaptive-multirun-agent38.md), located in the shared synthesis after this derivation, already gives the more general arbitrary-capacity result. Thus no independent novelty is claimed for arbitrary-capacity exactness alone. This file complements A38 with the explicit one-run endpoint shortcut and variable Ferrers-board streamed implementation, starting from [A24](first-tail-run-agent24.md) and [A50](ferrers-tail-agent50.md).

## Statement and construction

Number reversed parking sites 0,...,n-1, with the greatest vacant site at most the preference chosen before the oldest departure. Fix a visible prefix of length L and tail capacity G=n-L. In the predecessor construction freeze p survivors; p<t for an unfilled queue, or p=t-1 for a full predecessor. Let B be the set of frozen chronological tail ages, h=|B|<=G. The first occupied tail run has age set R subset B, r=|R|. If h=G, necessarily R=B. For h<G, every subset R is attainable. We retain the membership in R of the first k=min(KT,h) oldest tail ages, and the number of untracked members. Thus the tail has 2^k(h-k+1) types when h<G and exactly one when h=G. The visible record is the insertion-consistent Ferrers projection of A50, recording spatial masks and the indicated age/rank comparisons.

For a fixed frozen visible record write the visible holes in increasing order; d_j is the number of visible preferences parking at hole j. Let w_j(R) be the terminal signed score after parking at j, w_0=0, P(R)=sum_j d_j w_j(R), and z(R) the last visible hole's score (zero when no hole). Let v(R) be the score when the new tail car is outside the leading run and u(R union S) the score when it and R union S form the new leading run. Every term below is a score of the correctly updated queue; the run type uses chronological tail ages in that queue. Only evaluate v when its coefficient may be nonzero.

**Unfilled predecessor.** When h=G the row is P(R)+G z(R), since no preference parks in the tail. When h=G-1 the only tail hole is immediately after the leading run. It has weight G-r, the new tail is saturated, and the row is P(R)+r z(R)+(G-r)u(B). Otherwise the set S of frozen tail ages immediately after the first hole can be any subset of B minus R. The exact minimum of the signed row over the frozen completion is

    P(R)+r z(R)+min_S [(|S|+1)u(R union S)+(G-r-|S|-1)v(R)].

Indeed the first hole is selected by precisely |S|+1 preferences; all the other successful tail preferences park beyond that hole's following run. An arbitrary S is realized by ordering R, the first hole, S, a second hole, and the remaining frozen ages and remaining holes. The capacity hypothesis h<=G-2 is exactly what permits that second hole. This is a minimum of the whole signed row, not a sum of independent per-preference minima.

**Full predecessor, oldest visible.** Insert the oldest at visible hole j before the parking step. The previous row is changed by the exact correction

    (d_j + [j is last] r) (w_(j-1)(R)-w_j(R)).

This accounts also for failure when j=1. The tail minimizer remains common to the row, since the correction depends only on R.

**Full predecessor, oldest in tail but outside its leading run.** Necessarily h+1<G. The predecessor leading run is R. For a terminal first-hole park, let S subset B minus R consist of frozen ages entering that leading run. The first-hole preference weight a is at most h-r+2. With precisely one predecessor tail hole (h+1=G-1), every tail park is at that hole, so a=G-r=h-r+2. Every S is attained: put R, the hole, S, the oldest, then the remaining frozen ages. The oldest's departure truncates the new leading run exactly after S and the new car. With at least two predecessor tail holes, the minimum endpoint a=|S|+1 is attained by placing the oldest beyond the second hole, and the maximum a=h-r+2 by placing it after S and before the remaining nonleading frozen ages, all in the post-hole run. Both fit with the remaining holes. Every other completion has intermediate weight. Signed linearity therefore gives the exact row minimum

    P(R)+r z(R)+min_(S,a) [a u(R union S)+(G-r-a)v(R)]

over the two endpoints (one endpoint in the one-hole case). A park beyond the first-hole run leaves the predecessor leading run unchanged when the oldest departs, explaining the v term.

**Full predecessor, oldest in the leading tail run.** The predecessor run consists of R plus oldest and has length r+1. If h+1=G the predecessor is saturated, so only R=B is admissible. Otherwise any R is admissible. The frozen ages S before the oldest can be an arbitrary subset of R, and the oldest's departure leaves precisely S as the terminal leading run regardless of the new car's position. Consequently the exact minimum is

    min_(S subset R) [P(S)+(r+1)z(S)+(G-r-1)v(S)].

The last coefficient vanishes in the saturated predecessor case, where v is unavailable. These placements all realize the indicated predecessor state and the whole signed preference row.

For compression of R, permuting untracked chronological ranks preserves all subset/weight possibilities and all compressed destinations. The oldest insertion or newest append deterministically reindexes the tracked ranks; any rank that exits the tracked prefix contributes just its membership to the untracked count. Thus it is enough to take a canonical representative of each type and enumerate the subsets and endpoint weights above. For a full predecessor, enumerate frozen visible Ferrers records and possible inserted oldest positions/types; take the minimum over their images in the predecessor projection. The A50 insertion consistency ensures that the terminal record for a new visible car is determined by the frozen visible record, and that every concrete full predecessor is covered. This proves equality with the common-completion operator, including at the tail-capacity boundary.

## All-horizon sufficient criterion

Let T be the exact nonnegative literal transfer, g=sgn*(A-D R_0) with R_0 the first vacant reversed site, and Q_h the product of positive integer scaling divisors. Initialize f_0 by downward rounding of a positive multiple c of g; the projection determines R_0 exactly. Take f_(h+1)=floor(M f_h/d), where M is the exact whole-row minimum just proved. Then Q_h f_h(pi(q))<=c T^h g(q) by induction. If every entry is positive at H, all literal rows have at least n-t>0 successful letters, so positivity persists for every h>=H. Positive empty-state entries from the desired starting horizon to H-1 cover the preceding finite interval. At n=19, t=10 and 11, positive scores for signs + and - at the same A/D from m=23 imply the strict hazard sandwich; the known finite-prefix containment then propagates the strict count inequality. Failure to obtain these certificates is not a counterexample.

## Implementation and independent check

- [dense_tail60.cpp](../sims/dense_tail60.cpp), Git blob cac40d2621db3386d351f66684f6fbe1854bd061.
- [check_dense_tail60.py](../sims/check_dense_tail60.py), Git blob bbf740e4cac18e9131863552a2d23ea920c8614c.
- GNU C++17, OpenMP, exact signed 16-bit stored scores and integer downward floor; bounded integer row arithmetic. The solver streams age masks, constructing the visible Ferrers insertion maps and capacity-dependent tail types. Full predecessor outputs take the minimum over frozen record images, check that every cell was written (sentinel test), and rotate the visible-age-mask ownership. All tail rank types are already in chronological order.
- Independent literal oracle constructs queues by enumerating actual distinct sites and preferences, projects actual predecessor/successor queues, and compares initialization and every minimized row on random signed scores. PASS: 368 parameter configurations, 33,524 projected rows, 64,616 literal queues; n=2..7, t<=4, every visible length, including saturated and one-hole tails, tracked counts from 0 to t and nontrivial Ferrers boards. This is a finite implementation cross-check, not the proof of the operator identity.

Reproduce:

    g++ -O3 -march=native -std=c++17 -fopenmp -DORACLE sims/dense_tail60.cpp -o /tmp/dense_tail60oracle
    python3 sims/check_dense_tail60.py /tmp/dense_tail60oracle

The unresolved next step is a sufficiently tight pair of exact integer certificates on the n=19 street. No original conjecture or fixed-street theorem is claimed here.
