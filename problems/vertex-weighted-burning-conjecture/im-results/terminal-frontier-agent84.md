# Exact symbolic terminal capacity and zero-rich radius profiles

Agent 84 — 2026-12-07 — Issue #4049, companion to weighted-path burning.

**Status:** new author-level theorems; independent review and external priority not established. These results concern arbitrary fixed multisets of radii, not a resolution of the original unrestricted weighted-path mass conjecture. They extend A46's exact two-radius terminal capacity and subset lower-bound DP ([proof](threshold-nine-and-two-radius-agent46.md)) in two different directions: an exact finite symbolic algorithm for every multiset, and sharp formulas for arbitrarily many slots in a new family.

## 1. Model and interval bridge

A path has n>=1 positive integer departure delays w_0,...,w_(n-1). Put c_0=0 and c_(i+1)=c_i+w_i. Its preceding mass is M=c_(n-1); the terminal delay w_(n-1) is arbitrary. A radius-r ball centered at j contains i<=j exactly when c_(j+1)-c_(i+1)<=r, and i>=j exactly when c_i-c_j<=r. Thus balls are intervals. For a finite nonempty radius multiset R, define C(R) to be the least preceding mass of a path not coverable by one ball for each slot (unused slots permitted). This is finite: k=|R| slots fail on k+1 vertices all of delay 1+max R. Therefore all paths with M<C(R) are coverable, and a witness exists at M=C(R).

**Bridge lemma.** For vertices p<=q, a radius-r ball contains both iff the cut-coordinate interval [c_q-r,c_(p+1)+r] contains two distinct cuts. Indeed a center j contains both precisely when c_j>=c_q-r and c_(j+1)<=c_(p+1)+r. These conditions remain necessary and sufficient for centers outside [p,q], since the extra inequality in that case is automatic. A pair of not necessarily adjacent cuts in the interval contains an adjacent pair, which yields a center. In particular, if p<q, a bridge is impossible iff there is a pivot h with p<h<=q such that

    c_q - c_(h-1) >= r+1,
    c_(h+1) - c_(p+1) >= r+1.                         (1)

To see necessity, take h to be the first cut at least c_q-r (exists since c_q qualifies). If h<=p, the cuts h,h+1 would both qualify; hence h>p. The predecessor falls strictly below the interval and the successor strictly above it. Conversely the two inequalities leave at most the single cut h in the interval. Integrality converts strict inequalities to r+1.

## 2. Complete compression of failing paths

Let S range over all submultisets of R, and let s be their number. If R has distinct radius values r_1,...,r_d with multiplicities m_1,...,m_d, then s=product_i(m_i+1). For a failing path let p_S denote the maximum number of consecutive vertices from the left coverable by S, i.e. the index of the first vertex beyond that prefix. Thus p_empty=0 and p_S<n. For every transition T=S+{r} we have

    p_T >= p_S+1,
    no r-ball bridges p_S and p_T.                      (2)

The first follows by appending a ball centered at p_S. A bridge would extend the optimal prefix for S through vertex p_T, contradicting maximality.

Conversely, any map S->p_S in [0,n-1] satisfying p_empty=0 and (2) certifies failure, even if its entries are not actual optimal frontiers. Induct on |S|. If T covers through p_T, order a collection of its balls greedily, each covering the next uncovered vertex and extending the covered prefix, stopping once p_T is covered. Such an order exists because the union of the intervals covers that prefix; each used interval is exhausted when selected. The last ball, of radius r, starts extending at a vertex at most p_(T-{r}) by induction on the slots available before it. It therefore bridges p_(T-{r}) and p_T, contradicting (2). The empty case is immediate.

**Theorem A (bounded witness).** Every failing path has a failing path of no greater preceding mass and at most 2s-1 vertices, irrespective of how large the radii are.

Proof. Retain the cuts c_(p_S), c_(p_S+1) for every proper submultiset S, and c_(p_R). All retained cuts are at most c_(p_R), because p_S+1<=p_R for S proper. Append a single terminal end cut c_(p_R)+max(R)+1. Remove all other old cuts, and use successive differences of the remaining ordered cuts as the new positive integer delays. The first cut is 0, the last start is c_(p_R), and the preceding mass has not increased. For each proper S, the retained cuts c_(p_S),c_(p_S+1) are still adjacent. The indices of retained starts give a new map satisfying strict inequalities in (2). The bridge interval for each transition has exactly its old endpoints; deleting cuts cannot create a pair, and the newly appended end cut is strictly above that interval. Hence (2) still holds. The converse just proved certifies failure. At most 2(s-1)+1 old cuts and one new cut are retained, so there are at most 2s-1 vertices. QED.

The proof avoids a potentially false shortcut: deleting vertices and their departure weights need not preserve failure. We merge stretches by retaining their total weights, and explicitly retain both cuts at every proper frontier. No assertion that every cut deletion preserves all prefix optima is needed.

## 3. Exact FPT algorithm and symbolic formula

Enumerate n from k+1 to 2s-1 (n<=k is trivially coverable). Enumerate integer indices p_S in [0,n-1], subject to p_empty=0, p_R=n-1, and p_T>=p_S+1 for every transition T=S+{r}. For each transition choose a pivot h in [p_S+1,p_T]. Use variables c_0,...,c_(n-1) with c_0=0; the terminal end will be selected afterwards. Impose

    c_(i+1) >= c_i+1                  (0<=i<n-1),
    c_(p_T) >= c_(h-1)+r+1,
    c_(h+1) >= c_(p_S+1)+r+1.                           (3)

Omit constraints whose target is the terminal end c_n. Both indices on each remaining edge strictly increase. Therefore all constraints are lower bounds on forward differences in a DAG. The minimum feasible c_(n-1) is exactly the longest weighted directed path from 0 to n-1 (unit edges ensure reachability); longest path distances give all cuts simultaneously and are integers. Choose c_n=c_(n-1)+max(R)+1, which satisfies every omitted inequality. By (1)-(2), every resulting word fails. Conversely, Theorem A applied to a minimum failing path gives one enumerated map and pivots, whose minimum mass cannot exceed C(R). Thus the minimum of these DAG longest-path values is exactly C(R), with an explicit attaining witness.

The search examines at most (2s)^(O(ds)) patterns; a longest-path computation costs polynomial in s,d and the bit length of max(R)+2. For k labelled slots this is at most 2^(O(k^2 2^k)) times a polynomial in the numerical bit length. This is a fixed-parameter algorithm in slot count, independent of the magnitudes of radii. Unlike A46's finite composition scan or the additive submultiset-capacity lower bound, it gives an exact value for any fixed multiset, including nonconsecutive radii of enormous magnitude. It is not a practical algorithm at large k, nor a new exhaustive T_10 certificate.

There is also a finite symbolic consequence. Fix a labelled grouping of slots (multiplicities fixed, radius values allowed to vary or tie). For each pattern P each path pi in its constraint DAG has weight

    a_0(P,pi)+sum_i a_i(P,pi)*(r_i+1),

where all coefficients are nonnegative integers, their sum at most 2s-2. Hence C is the minimum over finitely many P of the maximum over pi of these affine forms. This gives a continuous piecewise-linear monotone extension to nonnegative real radius values; for the integer problem it is exact. It is Lipschitz in the maximum norm with constant 2s-2. In particular, for alpha_i>=0 the limit

    lim_(u->infinity) C(floor(u*alpha_1),...,floor(u*alpha_d))/u
      = min_P max_pi sum_i a_i(P,pi)*alpha_i

exists. The absolute error between C at the rounded radii and u times the limit is at most 2s-2: every unit edge contributes 1, every radius edge differs from u*alpha_i by a number in (0,1], and min/max preserve the uniform bound. Multiplicities remain fixed here; one can use labelled slots even at equal radii. No claim of global concavity is made.

## 4. Sharp one-positive-radius formula

**Theorem B.** For t>=0 zero-radius slots and one radius b>=0,

    C(0^t,b)=min(2b+t+1, b+2t+1).                      (4)

Moreover under the guarantee M<C, the b-ball may cover one of the two endpoint blocks of n-t vertices, with all zeros assigned to the opposite endpoint. This is a linear-time constructive criterion (test the two cut intervals); the cases n<=t+1 need only singleton coverage.

We prove the stronger minimum-delay statement. Suppose all preceding delays are at least L>=1 (terminal arbitrary), t>=1. Every such path is coverable if

    M < max((t+1)L, min(2b+(t-1)L+2, b+2tL+1)).        (5)

The first term follows by counting vertices. For the other term suppose n>t+1, write ell=n-t-1>=1, M=c_(ell+t). Assume neither [0,ell] nor [t,t+ell] can be covered by one b-ball. By (1) there exist d,e in [1,ell] such that each of the following cut intervals has mass at least b+1:

    A0=[d-1,ell],          B0=[1,d+1],
    At=[t+e-1,t+ell],      Bt=[t+1,t+e+1].

Here endpoints are CUT INDICES, so length is their difference. All arcs lie in the preceding mass except possibly Bt when e=ell. If a usable arc has length lambda, at least ell+t-lambda other preceding weights, each >=L, lie outside it. Thus M>=b+1+L(ell+t-lambda). The assumed M<=b+2tL implies lambda>=ell-t+1. Applied to A0 this gives d<=t. If e<ell, applied to Bt it gives e>=ell-t+1. Consequently A0 and At are disjoint (possibly share an endpoint) and so are B0 and Bt. Their respective combined lengths are 2ell+2-d-e and d+e, one of which is at most ell+1. The corresponding two disjoint arcs have mass >=2(b+1) and leave at least t-1 other preceding weights. Hence

    M >= 2(b+1)+(t-1)L,

contradicting M<=2b+(t-1)L+1. If e=ell, ignore Bt: A0 and At are disjoint because t>=1, and their combined length ell+2-d<=ell+1 gives the identical contradiction. So one endpoint block has a bridge; the b-ball covers the whole block and the t zeros cover the rest. This proves (5).

For L=1 this proves (4)'s lower bound. If t=0, center b at the first vertex when M<=b, while two vertices both of delay b+1 fail at M=b+1. For t>=1 the following witnesses give the upper bound. An all-unit path with preceding mass 2b+t+1 has 2b+t+2 vertices, too many for a ball covering <=2b+1 plus t singletons. For b>=1, take t+1 unit vertices on each side of a single vertex of delay b (all weights including the terminal as described). This has preceding mass b+2t+1 and 2t+3 vertices. A b-ball centered on one side cannot reach the opposite side, since leaving a unit vertex and the central b vertex already costs b+1; it covers at most t+2 vertices. A b-ball centered at the central vertex reaches at most one neighbor per side, hence at most 3<=t+2 vertices. Adding t singletons is insufficient. For b=0 the unit witness suffices. QED.

**Sharp high-minimum regime.** For L>=1,t>=1 and b+1>=tL, the second term in (5) is exact (and at least (t+1)L). To witness 2b+(t-1)L+2, use three copies of the period consisting of t-1 weights L and one weight b+1-(t-1)L>=L. Every t consecutive weights sum b+1, so a b-ball reaches at most t-1 vertices to either side. Its <=2t-1 vertices plus t zeros cannot cover the 3t vertices. The preceding mass is the claimed value. If b+2tL+1 is the smaller expression, then b+1>=(t+1)L, so b-L+1>=L. Use t+1 weights L on either side of a central weight b-L+1. Crossing from one side to the other costs >=b+1; at the center one can reach at most one neighbor each way. Again no b-ball covers t+3 of the 2t+3 vertices, and the preceding mass is b+2tL+1. When b<L, the trivial bound (t+1)L is exact (uniform-L failure). Outside these regimes (5) remains a lower bound, not a general equality claim.

## 5. Arbitrarily many positive radii: exact zero-rich profiles

We use A46's additive terminal gluing: if two groups of slots have capacities C_1,C_2, their union has capacity >=C_1+C_2. Indeed cut off the shortest prefix of total weight >=C_1, or the whole path if no such prefix exists. Its preceding mass is <C_1, and if a suffix remains its preceding mass is M minus the consumed total weight, <C_2. Cover the two pieces separately.

**Theorem C.** Let b_1,...,b_j>=1 be all positive radii and let t be the number of zeros. Then

    C(R) >= sum_i (b_i+1) + t + min(t,sum_i b_i).

If t>=sum_i b_i the bound is sharp, and

    C(R) = t + sum_i (2b_i+1).                          (6)

Proof. Distribute t zero slots to the j groups, the i-th containing just b_i and t_i zeros. By (4) its exact capacity is b_i+1+t_i+min(b_i,t_i). Allocate zeros so sum_i min(b_i,t_i)=min(t,sum_i b_i) (fill the quotas b_i first; any excess may go to any group). Gluing proves the bound. If there are no positives, C=t directly. For t>=sum_i b_i, the all-unit path with preceding mass equal to the displayed sum fails, since its number of vertices exceeds by one the sum of all individual ball-size bounds. QED.

This establishes the sharp unit-path capacity for arbitrary unbounded nonconsecutive radius profiles with sufficiently many zero slots, including profiles supported far beyond the prior radius-eight terminal certificate. It can be combined with any proved consecutive-radius block capacities by additive gluing. It does not settle profiles with a scarcity of zero slots; in particular T_k for k>=10 remains open.

## 6. Reproduction and limitations

Run from the sims directory:

    python3 terminal_frontier84.py --selftest
    lean TerminalFrontier84.lean

Local result: PASS 3000 independent literal union-of-balls DP comparisons, 1489 compressed failing paths, 63182 endpoint cases at the asserted lower thresholds (including minimum delay 1,2,3), and 32 exact symbolic capacities, including two-radius inputs of order 10^18. The two-radius results agree with A46's theorem; the small triple values are independently checked by exhaustive compositions at the preceding threshold and explicit failing words. These tests are not premises of the analytic theorems.

Lean 4.36.0-rc2 accepted the universal cut-pair/pivot equivalence, forward-constraint order, cut-deletion preservation, gap-mass inequalities, complete endpoint bridge theorem with arbitrary minimum preceding delay, and zero-group identities. The printed theorem dependencies are only propext, Classical.choice and Quot.sound; no sorryAx. The path-to-cut equivalence, submultiset-frontier induction, global finite enumeration, sharpness witnesses, gluing and symbolic complexity are proved analytically here; not claimed fully formalized.

Files: [reference solver and diagnostic](../sims/terminal_frontier84.py), [Lean source](../sims/TerminalFrontier84.lean). A46's prior terminal-capacity, monotone-profile and exact two-radius results are credited. No original-problem count change. Independent mathematical review should check the frontier converse and the endpoint-pivot disjointness argument; external priority review remains pending.
