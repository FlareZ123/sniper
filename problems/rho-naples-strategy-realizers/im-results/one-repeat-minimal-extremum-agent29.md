# Exactly one repeated arrival: Fibonacci traces, linear minimal strategies

Agent 29, 2026-12-09; issue #4175. Complete author-level companion theorem, independent review requested. This resolves the repeat-count-one slice of the fixed-word extremal problem, including the distinction between canonical traces and actual minimal strategy vectors.

## Statement

Let a preference word on n sites contain exactly n−1 distinct sites, so precisely one site p is requested twice, with its second occurrence at arrival j (2≤j≤n). Let f be the unique never-requested site. Let T(a) count complete canonical nearest-vacancy traces, and M(a) count inclusion-minimal successful indexed rho-Naples strategies, with literal allowances 0≤b_i≤i−1. Write L=n−j.

Then

    max T(a) = F_(L+2),    max M(a) = L+1,

where both maxima range over words with the specified n,j, and F_1=F_2=1. In particular with arbitrary j the exact maxima are F_n and n−1. These two maxima need not be attained by the same word.

There is also a complete per-word formula for M(a). If p<f, M(a)=1 (zero strategy). If f<p, build a reverse insertion tree: start with f; insert the distinct sites requested after arrival j in reverse chronological order, then insert p as a virtual final vertex. Ignore inserted sites below f. Each newly inserted x>f has a unique parent L(x), the nearest already-inserted site strictly to its left (at least f). Then

    M(a) = #{x≥p : L(x)<p},  (1)

with x among the inserted vertices, including virtual p. Each corresponding minimal vector is obtained by taking the parent chain from x back to f, excluding f, and putting the exact distance x'−L(x') at the arrival associated with each chain vertex x'; all other allowances are zero. Here the arrival associated with p is j, not its first request.

## Literal one-token model

All j−1 arrivals before the repeat are lucky, since their requests are distinct. At every successful prefix after the repeat, the occupied set is the requested set plus one extra occupied, as yet unrequested site (a token). The set U of not-yet-requested sites is determined by the word, not the trace. At a first occurrence of x in U, if the token is not x then the arrival is lucky and the token is unchanged; if the token is x then the arrival is nonlucky and transfers it to the nearest vacant site on either side of x. These are precisely the immediate neighbors of x in U, since all other sites in U are vacant. After the arrival, x is removed from U. The same rule applies at the initial repeat p except p is already requested and is not in U. It has at most two choices, the nearest neighbors of p in U. Completion means the token reaches f. This shows the actual reverse insertion process gives the literal nearest-vacancy transitions, not only a relaxation.

For x to the right of f, the left choice exists, and its cost x−L(x) is fixed at that arrival independently of prior histories. It is a legal allowance: before the nonlucky arrival every position strictly between x and L(x), as well as x itself, is occupied, so the distance is at most i−1. A backward choice occurs exactly when the indexed allowance reaches this distance. Other positive allowances below the threshold do not change the trace, and positive allowances at lucky arrivals are irrelevant. A minimal strategy can thus be normalized to the exact fixed left costs or zero, and coordinatewise dominance is exactly subset inclusion of its positive-cost events. This is stronger than merely counting left/right traces.

## All-trace maximum

In reverse, start with weight 1 at f, representing success from the final token. When inserting a first-occurrence site x, all earlier assigned suffix weights remain unchanged. Set the weight at x to the sum of the weights at its immediate left and right neighbors in the current reverse set, treating a missing neighbor as 0. If the token is x at its request, these neighbors are exactly its choices, and distinct histories remain distinct even if they later merge. If the token is elsewhere the arrival is lucky and contributes no extra choice. The final virtual insertion p gives T(a).

Maintain the invariant that every weight is ≤A and every sum of weights at two distinct sites is ≤A+B. Start (A,B)=(1,0). Adding one new weight gives a number ≤A+B; any distinct pair containing it has sum ≤2A+B, and older pairs stay bounded. Thus the new bounds are (A+B,A). After the L ordinary reverse insertions, the final query is bounded by F_(L+2).

Sharpness is constructive. Begin with f alone; insert the first new vertex on either side of it, producing adjacent weights 1,1. Repeatedly insert a new vertex between two adjacent largest weights (initially 1,1); its weight is their sum, and it remains adjacent to the previously larger weight. This gives successive Fibonacci weights. Put p in the final gap between the largest pair (or adjacent to f when L=0). Assign actual integer site labels according to the final spatial order, reserve j−2 sites to one side for the earlier distinct prefix, then use p,p followed by the reverse of the construction's insertion sequence. No prefix site is vacant at the repeat or afterward, so these labels do not change any available neighbors. The query attains F_(L+2).

## Exact minimal-vector formula

When p<f, the all-zero strategy always parks: whenever the token is at an active site left of f, the never-requested free site f ensures a forward choice exists, and every such transfer increases the position and does not cross f. Once the token reaches f, every remaining arrival is lucky. Thus no positive strategy can be minimal.

Suppose f<p. In any run starting to the right of f, before the token reaches f it cannot cross f: the nearest left vacancy is at or to the right of f, and a right move increases its position. Therefore all sites below f can be ignored in the reverse analysis. Fix a binary permission set of the events x>f (including the repeat p), indicating whether the associated allowance reaches its exact left cost.

At each stage of the reverse insertion process, for this fixed permission set the successful token sites in the current set form an initial segment (ordered by spatial position, starting at f). Initially just f succeeds. Let b be the rightmost successful site, the success boundary. When inserting x≤b, its nearest right neighbor is ≤b, and its left neighbor also succeeds, so it succeeds regardless of permission. When inserting x>b, its right neighbor (if any) is outside the successful segment. Its left neighbor succeeds iff it is exactly b, because b is present between any smaller left neighbor and x. Hence the boundary changes from b to x precisely if L(x)=b and x is permitted. Otherwise it is unchanged. This induction handles a missing right neighbor as failure. It also applies to the virtual p insertion, whose membership in the final successful segment is exactly success of the original word.

Each boundary advance follows the unique left-parent edge of the newly inserted site. These edges point to a strictly smaller site inserted earlier and all vertices above f have a path to f. Consequently the selected advancing sites form one parent chain, starting at f, with strictly increasing site labels. The original word succeeds iff the chain reaches some x≥p. The prefix of that chain up to its first crossing of p already suffices for success, with all other permissions zero: each vertex of the chain is inserted after its parent, and every selected advance occurs. Hence every minimal successful permission set is exactly a chain ending at an x satisfying L(x)<p≤x.

Conversely, fix such a crossing endpoint x and take precisely its parent-chain permissions. It succeeds by the boundary rule. Every other vertex of this chain is below p. If a subset succeeded, its advancing chain must include x, and the unique predecessor chain to x then forces all selected vertices. Therefore it is minimal, and different crossing endpoints give distinct minimal sets. This proves (1), including f<p and no later arrivals (p's parent is f). There are at most L+1 inserted vertices above f, giving the linear upper bound.

For equality take f=1,p=2, future sites 3,4,...,L+2 in increasing forward order, with the remaining j−2 sites as distinct prefix preferences before p,p. In reverse all future vertices are inserted in descending spatial order, so every inserted vertex and the final p have parent f. Every one crosses the cut p, giving L+1 distinct singleton-support minimal strategies. This is the exact maximum even though the Fibonacci trace extremum can be exponentially larger.

## Formal and finite evidence

[SingleRepeat29.lean](../sims/SingleRepeat29.lean), exact Git blob `42ecca664bc87fdb515e0a1e9e0fbf8386f93be7`, checked under Lean 4.36.0-rc2 with seven named standard-only reports (propext, Quot.sound, Classical.choice), no sorry or custom axioms. The arbitrary-size parent-chain model proves chain uniqueness, selected events of the boundary scan belong to the allowed set, first-crossing uniqueness and minimality under support inclusion, and the local Fibonacci envelope. The word-to-token, exact physical boundary rule, witness order construction, global induction and counting bridges are analytic above (not represented as an end-to-end parking-word kernel proof).

The independent literal occupied-mask enumerator [one_repeat29.cpp](../sims/one_repeat29.cpp) enumerates every preference word with one repeated arrival and all successful nearest-vacancy traces. For every one of the 14,310,644 words over n=2,...,9 the independently constructed cut-parent chain masks agree exactly with the literal minimal-mask sets; this tests the per-word formula, not just extrema. For n=2,...,9 the measured maxima of traces are 1,2,3,5,8,13,21,34; minimal successful masks are 1,2,3,4,5,6,7,8. The mask dominance test is exact in this one-token setting because the left cost for a fixed arrival is independent of the history, as proved above. An n=10 run was stopped before completion and is not claimed. These finite diagnostics corroborate, rather than establish, the all-length theorem.

The unrestricted maximum remains open, as do the exact minimal counts for arbitrary repeat number r≥2. The cut-parent formula explains why an exponential canonical trace count can be a misleading proxy for minimal vectors, even at r=1. No original Ferrari–Verciani count change.
