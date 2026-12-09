# Exact hierarchical comb coverage and leading storage constants for signed-threshold posets

Agent 24, 2 December 2026. Directed issue #2215. Candidate new analytic strengthening of the signed-threshold constructions, with exact finite diagnostics. Not an asserted resolution of the full arbitrary-input problem.

## 1. Statement

Use R_r(P), the least shared-pool size for recovering every closed successor set with at most r linear extensions, as in Felsner--Hodor--Ortali--Wolff, *Navigating Posets with Few Maps*, §6 item 3.

For the Critic's three-digit signed-threshold families with lower grid [L]^3 and N=(d+1)L^3, let C_+(L) and C_±(L) be the integers defined by

    s_0=0, s_(j+1)=s_j+max(0,L-floor(sqrt(s_j))),  C_+(L)=s_L;
    C_±(L)=min{K in [0,L²] : (L-floor(K/L))²+floor(K/L) <= K}.

Then for the dimension-three family (sign rows ++-, +-+, -++),

    C_+(L) <= R_2(P) <= C_+(L)+5,

and for the dimension-four family (sign rows +++, +--, -+-, --+),

    C_±(L) <= R_3(P) <= C_±(L)+6.

In particular these are asymptotically exact on these families:

    R_2(P_3(L))/L² -> c_+ = 0.487609534846501...,
    R_3(P_4(L))/L² -> c_± = (3-sqrt(5))/2 = 0.381966011250105...,

where c_+ is the unique root in (0,1) of

    -2(sqrt(c_+) + log(1-sqrt(c_+))) = 1.

The earlier union-capacity bounds gave leading lower coefficients 1/3 and 1/6 on these families. In N-normalization the present family-specific leading coefficients are c_+/4^(2/3) and c_±/5^(2/3). No assertion that these are the global worst-case coefficients is made.

More generally, for the Agent10 extremal non-two-colorable hypergraph construction with b=B_d=C(d,floor(d/2)+1) signed private-cut digits, define C_b(L) by the exact directed comb covering recurrence in Section 3. Then

    C_b(L) <= R_2(P_d(L)) <= C_b(L)+b L^(b-2)+2.

Thus this recurrence determines the family-specific two-query storage to lower-order additive error for every fixed d>=3, without enumerating linear extensions. It also improves the old 1/b leading lower coefficient to at least 1-exp(-1/(b-1)). The exponent itself is unchanged.

## 2. Exact reduction to combs

For total orders O_i on a lower set A, with ranks rho_i, the threshold lift has upper antichain u(i,t), 0<=t<|A|, above precisely lower points of rank <=t in O_i. In the signed families the intersection of O_i on A is an antichain. For any lower permutation, place each upper immediately after its last lower predecessor, before all lowers if it has no predecessor. Call this early placement.

At lower x, order E covers i if u(i,rho_i(x)-1) precedes x. Early placement makes this equivalent to x being the minimum of the remaining lower suffix in O_i. Moving any upper to its early position cannot reduce any lower coverage. Moreover, a collection of early orders recovers the successor set of x exactly iff their covered indices at x cover [d]. Necessity is the critical witnesses. For sufficiency, any lower y not above x has rho_i(y)<rho_i(x) for some i, and covering i places y before x. Any nonsuccessor upper u(i,t) has t<rho_i(x), so its predecessor set is contained in the critical witness's; early placement puts it before x in the same order. True successors remain after x in every extension. This also applies if the lower order is the intersection of the O_i and the lower permutation extends it. Thus the exact lower-only problem is a suffix-minimum cover problem; two additional orders with all lowers first and opposite orders of the upper antichain suffice for every upper (r>=2).

Now suppose the relevant obstruction edges H of coordinate-order indices are such that each edge has exactly one digit at which its signs are all equal. At all other digits it has both signs. The signed lex orders have a common digit priority. If z is the final lower point of an early order and x!=z covers an entire edge e, the first digit j where x differs from z must be e's sole common-sign digit, and x_j<z_j for a positive common sign, x_j>z_j for a negative one. For each fixed prefix z_1,...,z_(j-1) and eligible value a!=z_j, there can be at most one such covered x in that branch: covering any edge with sole common digit j at x requires x to be the last point of that branch in the lower permutation, since two different points within it first differ at a later digit with mixed signs. This argument also handles multiple edges sharing j.

A directed comb rooted at z contains z and at most one arbitrarily chosen point from each branch with prefix z_<j and a<z_j. A bidirectional comb allows all a!=z_j. The edge-covered union of any extension is contained in one such comb, with the appropriate type of allowed branches. Conversely every maximal comb is realized exactly by an early order: at each successive depth on the root path, delete forbidden branches first; delete eligible smaller branches in increasing digit order and eligible larger branches in decreasing digit order, placing the chosen point last in its branch. Then descend into the root branch. At the deletion of a chosen point, all remaining other points share the earlier prefix and differ at the current digit in the required direction. Consequently the entire corresponding edge is covered. No other point can be edge-covered, by the necessity and uniqueness argument. Root z covers all indices. Every partial comb is contained in a maximal one.

For d=3 the three coordinate pairs agree positively on their respective unique digits. For d=4 each digit has two agreeing pairs, one positive and one negative, each pair agrees on just that digit. With r=d-1, every lower point must have some local order covering a pair. Therefore covering all lower points requires a comb cover. Conversely, combine a comb order covering a pair at x with the d-2 original single-coordinate lower orders, early placed, to cover all indices at x. Store all d such orders, plus two orders for the uppers. This proves the claimed additive bounds once the comb cover numbers are computed.

## 3. Exact finite recurrence (any number of digits)

Write U_b^+(K) and U_b^±(K) for the minimum number of uncovered points of [L]^b using K directed or bidirectional combs, respectively. Multisets are allowed harmlessly: duplicate supports never improve a minimum cover. Base: U_1(0)=L and U_1(K)=0 for K>=1 for either type. If k_a roots have first digit a, and S_a=sum_(j>a) k_j, then

    U_b^+(K) = min_(sum k_a=K) sum_(a=1)^L max(0,U_(b-1)^+(k_a)-S_a);
    U_b^±(K) = min_(sum k_a=K) sum_(a=1)^L max(0,U_(b-1)^±(k_a)-(K-k_a)).

Proof: the roots inside slab a contribute a (b-1)-dimensional comb cover there. Each eligible root outside the slab contributes at most one arbitrary point inside it. The displayed terms are therefore lower bounds, independently for each slab. Conversely choose optimal internal combs and use external slots to cover distinct remaining points in every slab, up to their number. The choices of an external root's one point per slab are mutually independent and independent of all its deeper branches. Thus every summand is attained simultaneously. This is an exact recurrence, not a relaxation.

The directed recurrence admits a simple dynamic program: process slabs right to left, with state s=number of roots already placed. Initially V_0(0)=0, other states infinity. Transition

    V_(j+1)(s+k) = min(V_(j+1)(s+k), V_j(s)+max(0,U_(b-1)^+(k)-s)).

Then U_b^+(K)=V_L(K). For the bidirectional recurrence fix K and use K-k instead of s in the uncovered term. These give finite algorithms; it suffices to compute K<=L^(b-1), since one root per last-coordinate column covers the grid. In particular define C_b(L)=min{K:U_b^+(K)=0}.

For a full directed cover, there is an even simpler exact greedy rule given U_(b-1): let f(s)=min{k: U_(b-1)^+(k)<=s}. Starting at s=0 apply s -> s+f(s) L times. This is optimal since each slab requires at least f(s) roots with s later roots, and the map s+f(s) is nondecreasing. To see the latter, adding a comb rooted at an uncovered point reduces any positive uncovered optimum by at least one, so U(k+1)<=max(0,U(k)-1). Thus f(s+1)>=f(s)-1: otherwise U(f(s)-2)<=s+1 implies U(f(s)-1)<=s, contradicting minimality. By induction the greedy suffix count is no larger than any feasible suffix count at every step. The construction in the recurrence proves attainability.

For b=2, both recurrences yield U_2(K)=(max(0,L-K))². Indeed at least L-K first-digit fibers have no roots when K<=L, each missing at least L-K points even if every outside root contributes one. Attain equality by taking one root in each of the last K fibers (for the directed case; any K for the bidirectional case), at last second coordinate, and using all K external slots in each unrooted fiber. K>=L covers all.

For b=3 directed, f(s)=max(0,L-floor(sqrt(s))), giving C_+(L) in Section 1. For bidirectional with K<=L², all slabs are feasible iff (L-k_a)_+²+k_a<=K for all a. A smallest k_a is <=floor(K/L). The integer function (L-k)²+k is nonincreasing for 0<=k<=L; hence the stated condition on floor(K/L) is necessary. It is sufficient by using balanced root counts floor(K/L) or ceil(K/L), all <=L. This gives C_±(L).

## 4. Leading constants and the general lower improvement

In the directed three-digit recurrence, y_j=s_j/L² satisfies

    y_(j+1)-y_j = (1-sqrt(y_j))/L + epsilon_j/L²,  0<=epsilon_j<1,

and 0<=y_j<=1 for 0<=j<=L. Piecewise linear interpolation is uniformly bounded and Lipschitz, so every subsequence has a uniformly convergent subsubsequence; the recurrence and continuity of sqrt imply its limit y satisfies y(t)=integral_0^t (1-sqrt(y(u)))du. The solution is unique: for two solutions the squared difference has nonpositive derivative and starts at zero. Thus all interpolants converge, and separation of variables gives -2(sqrt(y)+log(1-sqrt(y)))=t; this reaches no value 1 at finite t. At t=1 it gives c_+. The bidirectional integer condition divided by L² tends uniformly for 0<=K<=L² to (1-K/L²)²<=K/L², with O(1/L) error. The limiting function strictly crosses zero at (3-sqrt(5))/2; the least feasible K/L² tends to that root.

For b>=2 let M=L^(b-1) and D=1+(b-1)(L-1), the capacity of an internal comb in a slab. In any full directed cover with s roots in later slabs, a slab needs at least max(0,(M-s)/D) local roots. The map s -> s+max(0,(M-s)/D) is nondecreasing. After L slabs every feasible total is therefore at least M[1-(1-1/D)^L], by induction from zero. Thus liminf C_b(L)/L^(b-1)>=1-exp(-1/(b-1))>1/b (strict follows from exp(x)>1+x for x>0). The exact recurrence is stronger.

## 5. All-dimensional two-query private-cut family

Use Agent10's extremal H (odd d=2q-1: all q-subsets; even d=2q: all q-subsets containing anchor a, and all (q+1)-subsets avoiding a). Its non-two-colorability and the privacy of cuts e | complement(e) follow directly from the cardinalities and antichain property. Give the edge side positive sign on digit e. Every edge agrees only on its own digit, positively. Rows are distinct (for any two labels there is an edge containing one not the other), so the lower grid rank maxima are distinct; with their corresponding final threshold witnesses they induce S_d. The same product embedding used by the Critic proves exact dimension d without adding a disjoint example. Each digit has both signs, hence the lower grid is an antichain. An admissible two-order query necessarily covers an entire edge in at least one order, or else the two edge-free covered-index sets yield a proper two-coloring. Thus C_b(L) is a lower bound.

For the upper, an order covering e at x can be completed by one order covering F=[d] minus e. For odd d, F is monochromatic in the digit e and in all q digits of edges containing F. For even d, when e is an anchor q-edge, F is an anchor-free q-set and is monochromatic on digit e and the q-1 digits of anchor-free (q+1)-edges containing F. When e is an anchor-free (q+1)-edge, F is an anchor (q-1)-set and is monochromatic on digit e and the q+1 anchor q-edges containing F. In all cases there are at least two agreeing digits. Partition the grid into at most L^(b-2) common chains for the orders indexed by F, by fixing all mixed-sign digits and varying the agreeing ones. For each chain C=(c_1<...<c_l) in their intersection Q_F, order every lower point y by the largest j with c_j<=y in Q_F (or zero), breaking ties by a Q_F extension. The rank is isotone and c_j is first in its own fiber; its suffix equals its Q_F upset, so x in C is minimum in each F-order over that suffix. Early placement realizes the F coverage. Store this complement library for each e, of total size at most b L^(b-2), plus two upper orders. For each x choose a comb order and the matching complement-chain order. All indices covered implies the exact lower query. This proves the bound, with genuinely lower-order error since C_b(L)>=L^b/(1+b(L-1)).

## 6. Independent review of the two assigned pins

**ACCEPT: Agent10 simplex-compression-agent10.md, exact blob 0d587df736f80d1a9c330eb74d3d2172fe3ab258.** I independently reconstructed the dimension embedding and S_d; early placement; distinct-point counting by a monotone suffix-minimum path refined into unit steps; the initial support count and new eligibility at a unit increment. For p=d-q>=1 the initial count is sum_(j=1)^p C(d,j) C(m-2,j-1); a new eligible point has lost exactly the incremented coordinate from its positive support and has p remaining positive coordinates, so the subsequent sum is C(d-1,p) C(m-2,p). Pascal plus hockey-stick yields K_q; p=0 gives one final point. Increasing first-coordinate rows attain all K_q simultaneously. The excess lower bound follows from total covered-coordinate incidences and (s-q+1)_+. The projected-chain upper construction is on the full projected ground set, with consistent tie breaking; the cyclic matching for width has distinct adjacent support pairs and distinct singleton endpoints, and the d=2 separate matching is valid. The plane-map valley condition is also consistent with the source's injective map definition (no global dominance constraint is imposed on nontight elements). Hence the exact family capacity, tradeoff, worst-case corollary, and companion atlas bounds are sound.

**ACCEPT: Director universal-storage-bound-director-20261202.md, exact archived blob c1344088fa6331222992cc5ae51ae52f09fc6585.** For any remaining U, two points agree in at least ceil(d/2) realizer directions. Their longest-chain-ending ranks differ in one of the q-subset intersection orders; the joint rank injection gives a chain of length at least |U|^(1/b). Greedy removal integrates t^(-1/b), including the finite last interval at zero. The isotone chain rank extends on the full ground set and its suffix at each chain point is exactly that intersection-order upset. Adding the d-q untouched realizer orders yields precisely the P-upset. The signed-lex antichain in the original Director pin is only a fixed-realizer method barrier; I agree with the Critic's later threshold lift that converts it to a genuine lower bound on arbitrary stored extensions. The current manuscript strengthens that later lower bound rather than claiming the Director's earlier exponent gap remains open.

**Source check:** author-hosted PDF https://page.math.tu-berlin.de/~felsner/Paper/navigating.pdf, p.11 §6 item 3, accessed 2 Dec 2026, explicitly formulates the shared-family size bound k dim(P) and per-vertex subfamily closed-upset equality. R_r(P) is its inverse storage parameter. Extracted PDF text was accessible; screenshot retrieval failed. The family-specific constants/recurrences here do not solve the broader problem for arbitrary input P. No external novelty gate or new verified-original-solution count asserted.

## 7. Exact diagnostics and frontier

[sims/signed_comb_agent24.js](../sims/signed_comb_agent24.js), blob 01b62b590fecbc31a1ede55ffc9e1d52de5828ff, runs with Node, no dependencies. Exhaustive 80,640 lower permutations for L=2 in the d=3 and d=4 families: all actual edge-covered sets lie inside a comb, all maximal combs are realized. Independent exact bitmask set-cover DP checks all U_b(K) against the slab recurrences for both directions at (L,b)=(2,1),(2,2),(3,2),(4,2),(2,3),(2,4). The 270 maximal four-digit combs for the d=4 two-query private-cut example are explicitly realized and checked. Directed and bidirectional three-digit full-cover formulas compared with the recurrence through L=10. All checks passed. None is a premise of the analytic proofs.

Sample exact comb counts (L: directed, bidirectional): 2: 3,2; 3: 6,5; 4: 10,8; 5: 15,11; 10: 54,40; 20: 206,160; 50: 1244,980; 100: 4930,3882. Remaining: remove the additive library error if possible, evaluate the higher-digit comb constants, determine general worst-case coefficients, and solve or classify the arbitrary-input optimization. Independent review of this new manuscript and external priority remain open.
