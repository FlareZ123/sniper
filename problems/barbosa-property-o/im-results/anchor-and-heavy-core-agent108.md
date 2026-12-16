# Anchor-order and heavy-core obstructions for Property O (Agent 108)

Author-level theorems, 2026-12-13. These are new companion structural bounds, not a proof of the unrestricted divergence problem or of the exact value f(4). The model is Barbosa, arXiv:2612.16926v1 Definition 1: a finite oriented k-uniform hypergraph with distinct underlying supports, covering all vertex orders by increasing oriented edges. DKR's divergence question remains open in this investigation. The KKLMT upper bound is (floor(k/2)+1)k! - floor(k/2)(k-1)!; Agent54's common-core result and Agent88's factorial excess are earlier dossier results. Theorem 1 below removes the common-core restriction from the *conditional* per-anchor-order gadget lower bound. Theorem 2 is a different restricted family, and Theorem 3 is unrestricted but conditional on a codegree cap.

## 1. Arbitrary conditional extension of an anchor order costs quadratically

**Theorem 1.** Fix k>=4, a (k-1)-set B with a prescribed linear order, and any family E of oriented k-edges on a finite ground set containing B, with one orientation per support. Suppose every order extending the prescribed order on B is consistent with some edge. Then at least ceil((k-1)^2/2) edges contain two or more vertices outside B. No restriction is imposed on the number of omitted anchors, the outside vertex set, or intersections between edges.

**Proof.** There are k insertion slots before, between and after the ordered anchors. Each outside vertex x has at most one edge whose support is B union {x}. If that edge is compatible with the anchor order, forbid its required insertion slot for x. If no such compatible edge exists, forbid an arbitrary slot. Independently assign each outside vertex uniformly to one of the k-1 remaining slots, and independently order the vertices in each slot by iid continuous priorities. Every one-outsider edge is avoided. It remains to bound the probability that a given t-outsider edge, t>=2, is consistent.

Its k-t anchors must occur in their prescribed induced order, or the probability is zero. Omitting t-1 anchors merges the original k slots into k-t+1 consecutive groups of integer widths ell_i>=1 summing to k. Suppose its orientation requires t_i outside vertices in group i, in a specified order, with sum t_i=t. First consider the unconditioned experiment choosing all k slots uniformly, with the same independent tie priorities. The probability of this event is

    product_i (ell_i/k)^t_i / t_i!.

Indeed, conditional on belonging to a group, the t_i independent pairs (slot, continuous priority) are identically distributed without ties in their lexicographic order, so each prescribed relative order has probability 1/t_i!. Restricting the t outside vertices to avoid their forbidden slots conditions on an event of probability ((k-1)/k)^t. Consequently in the actual experiment the probability is bounded by

    P <= product_i ell_i^t_i / ((k-1)^t product_i t_i!).

For t=2 there is just one width-two group, and all other widths are one. Two outsiders in that group give numerator 2^2/2!=2; one there and one elsewhere also gives at most 2, and all other assignments are smaller.

For t>=3 the sum of widths of occupied groups is at most 2t-1: there are at most t such groups, and the total extra width sum_i(ell_i-1) is t-1. The multinomial expansion bounds the numerator by b_t=(2t-1)^t/t!. For k>=12 the ratio b_(t+1)/b_t is

    (2t+1)/(t+1) * (1+2/(2t-1))^t
      < 2*(1+1/(t-1))^t <= 3e <9.

Thus b_t/(k-1)^t decreases for t>=3, and its initial value is (125/6)/(k-1)^3 <=2/(k-1)^2.

For 4<=k<=11 the same bound follows by the following finite exact recurrence, which also handles all group-count and slot constraints. Let D(s,t,e) be the maximum of product ell_i^t_i/t_i! over at most s nonempty groups, t assigned outsiders, and at most e extra widths, i.e. sum(ell_i-1)<=e. Set D(s,0,e)=1 and D(0,t,e)=0 for t>0. For s,t>0,

    D(s,t,e) = max_{1<=i<=t, 0<=j<=e} (j+1)^i/i! * D(s-1,t-i,e-j).

The recurrence follows by choosing the first occupied group; unused extra widths need not be allocated, so it is an upper bound even without enforcing all unoccupied groups. Exact rational evaluation gives D(k-t+1,t,t-1)<=2(k-1)^(t-2) for every 4<=k<=11, 2<=t<=k (52 comparisons). See verify_anchor_bounds108.py and the literal integer maxima/scalar inequalities in AnchorBounds108.lean. Thus every t>=2 edge has probability at most 2/(k-1)^2. Since some edge must occur in every sample, the union bound gives the asserted count. QED.

The bound is asymptotically sharp at leading order: the primary-and-repair construction described by A54 has a conditional extension using 1+ceil((k+1)/2)(k-1) edges for each fixed anchor order, asymptotic to k^2/2. This theorem rules out improving that leading constant merely by replacing the individual anchor-order gadget with arbitrary supports. It does NOT allow multiplication by (k-1)! for a general hypergraph, since an edge may cover several anchor orders.

## 2. A self-contained conditional local lemma

The following elementary version of the symmetric variable-model local lemma is used twice. Let A_i be finitely many events determined by independent variables, each with probability <=p and sharing variables with at most D other A_j. If 0<x<1 and p<=(x)(1-x)^D, then simultaneous avoidance has positive probability. Moreover an arbitrary event F determined by some of the variables, sharing variables with at most d_F of the A_i, satisfies

    P(F | all A_i avoided) <= P(F)/(1-x)^d_F.

For completeness, induct on the number of conditioned avoidance events to show P(A_i | avoid J)<=x for every set J not containing i. Positivity follows by multiplying previous conditional avoidance probabilities. Partition J into neighbors N of i and nonneighbors B. Independence gives P(A_i | avoid B)=P(A_i); the denominator P(avoid N | avoid B) is >=(1-x)^|N| by the chain rule and the induction for smaller conditioning sets. Hence the conditional probability is <=p/(1-x)^D<=x. This proves the claim (when N is empty independence suffices). The identical partition and chain rule, now using the already proved bounds for A_i, give the formula for F. No independence of adjacent events is assumed.

## 3. Shared (k-2)-anchor families have superfactorial size

**Theorem 2.** Suppose k>=4 and every edge of a Property O hypergraph contains the same fixed (k-2)-set B. Then

    m > (k-2)! (k-1)^3/108,

in particular m/k! > (k-1)^2/(108k) -> infinity.

**Proof.** Fix one order of B, and let M be the number of edges compatible with it. Set q=k-1 (the number of gaps). Every compatible edge consists of two outsiders and the full B. Assign each outsider a gap in {1,...,q}. An edge can hit only if its two outsiders are assigned its unique required pair of gaps, determined by the prescribed oriented edge and the anchor order. Even when both are in the same gap, forbid this pair regardless of their tie order. There is at most one forbidden pair of gaps for each unordered pair of outsiders, because supports are unique. Avoiding all these binary constraints suffices.

Suppose M<=q^3/108. In the graph of constraints let d=floor(q^2/18), and let H contain the vertices of degree>d. The degree sum gives h=|H|<=2M/(d+1)<q/3. Greedily assign the high-degree vertices gaps, avoiding constraints with already assigned vertices: each prior vertex forbids at most one gap, and h<q. Each remaining vertex loses at most h gaps due to H, so it has at least q-h choices. Assign these vertices independently uniformly from their remaining choices. Each residual forbidden event has probability <=1/(q-h)^2 and shares variables with at most 2d other residual events. Use the local lemma with x=2/(q-h)^2. Since q>=3 and h<q/3, 0<x<1. Also

    (1-x)^(2d) >= 1-2dx >= 1/2,

because 8d<=4q^2/9 <= (q-h)^2. Thus p<=x(1-x)^(2d). An avoiding assignment exists, and ordering within each gap arbitrarily produces an order extending B consistent with no edge, contradicting Property O. Hence M>q^3/108 for every anchor order. Each edge is compatible with exactly one order on B, so summing over (k-2)! orders proves the theorem. QED.

This covers a family different from A54's common k-set with at least k-1 anchors per edge. It allows arbitrary pairs of outside vertices but requires the common (k-2)-set; no unrestricted divergence claim follows.

## 4. General heavy-core/codegree obstruction

For a t-subset C of the ground set write deg(C) for the number of supports containing it and Delta_t=max_C deg(C).

**Theorem 3.** Let 1<=r<k and L=(k-r)!>=4k. For every Property O hypergraph with m edges,

    2 Delta_(r+1) binom(floor(4k^2 m/L),r+1) >= k!.

In particular, for m<=C k! with C fixed and r=floor(c sqrt(k)) for fixed 0<c<1,

    log Delta_(r+1) >= (1-c^2+o(1)) k log k.

For any fixed r>=1, a uniform cap Delta_(r+1)<=D implies the explicit lower bound

    m >= (k-r)!/(4k^2) * (k!/(2D))^(1/(r+1)).

Thus bounded intersections of any fixed rank force superfactorial size (the special linear case is already studied by Jiang-Lamaison-Ouyang and their sharper constants are credited).

**Proof.** Set d=floor(L/(4k)), and let H consist of the vertices of degree>d. Then h=|H|<=km/(d+1)<4k^2m/L. Generate an order by independent uniform continuous ranks on all vertices. First fix the ranks of the heavy vertices arbitrarily (distinct ranks suffice); the remaining ranks are independent. Call an edge normal if it contains at most r vertices of H, and exceptional otherwise. For any fixed heavy ranks a normal edge has consistency probability <=1/L, since consistency requires a specified relative order on its at least k-r light vertices. Among normal events each light vertex occurs in at most d edges, so a normal event shares variables with at most kd others. With x=2/L, 0<x<1, (1-x)^(kd)>=1-kdx>=1/2. The local lemma proves positive probability of avoiding all normals for every heavy rank assignment. An exceptional event likewise shares variables with at most kd normals; the second part of the lemma shows that conditioned on avoiding normals its probability is at most twice its ordinary conditional-on-heavy-ranks probability.

Now average the sum of the exceptional probabilities over iid continuous heavy ranks. The average is exactly N_exc/k!, since before fixing heavy ranks each edge's induced order is uniform. If N_exc<k!/2, there exists a heavy assignment with sum of exceptional probabilities <1/2. For that assignment the conditional union bound after avoiding normals is <1, giving positive probability of avoiding every edge, a contradiction. Thus N_exc>=k!/2. Every exceptional edge contains an (r+1)-subset of H, whence N_exc<=Delta_(r+1) binom(h,r+1). The stated inequality follows.

For the fixed codegree cap, use binom(h,r+1)<=h^(r+1) and the upper bound on h. For m<=Ck!, h<=4C k^(r+2). Consequently log(2 binom(h,r+1)) <= log2+(r+1)log(4C k^(r+2))=(c^2+o(1))k log k for r=floor(c sqrt k). Since log(k!)=k log k-O(k), the logarithmic lower bound follows. QED.

In particular any hypothesized bounded-factor family has a common core of order sqrt(k) in exp((1-c^2+o(1)) k log k) of its edges. This is a useful structural target, not an unrestricted solution: a large common core in a subfamily does not mean all edges share it, and those other edges may interact with the core's avoiding assignments.

## 5. Verification and scope

The exact rational Python recurrence evaluates all 52 small-k comparisons; a separate Lean file checks the resulting integer maxima against the claimed threshold and the initial large-k scalar inequality, with ordinary kernel reduction, no sorry or native_decide. The finite Python recurrence, not Lean's table, is the exhaustive maximization certificate. The local lemma and all analytic probability arguments above are prose proofs. A targeted literature search (2026-12-13) for Property O, codegrees, local lemmas and anchor-extension gadgets found the DKR 2018, KKLMT 2018, Jiang-Lamaison-Ouyang 2026 linear-case theorem and Barbosa 2026 papers; no exact counterpart found in retrieved text. This is a limited author novelty screen, not an independent priority decision. No original-solution count increment. Exact f(4) and unrestricted Problem 17 remain open.
