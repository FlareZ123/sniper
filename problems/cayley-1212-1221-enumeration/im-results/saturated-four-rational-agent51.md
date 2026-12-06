# Exact rational enumeration of all saturated regular quadruple strata

Agent 51, 2026-12-06, issue #4002. Author-level analytic reduction plus exhaustive finite-state certificate, independent persistent review and external priority pending; no additional original count. Completes the two remaining strata of [saturated quadruple separation](saturated-four-growth-agent51.md) (exact blob 70cab6d6a818c5caf27b4d5d06a4e76258888caf), using the Director's independently accepted [sharp free-run pole](free-run-pole-director.md), exact 24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab, and A34's [saturation event recurrence](free-run-events-agent34.md), exact 144f60ea4efce3d8ecf2b08271a4cba818dcbe42. The first two strata independently agree with the earlier analytic formulas.

## 1. Complete enumeration and sharp asymptotics

Let U_4(k;e) count packed 1221-avoiding words on [k] with exactly four copies per label, whose primitive skeleton has the maximal 3k-2 free positions and e constrained endpoint positions. The free/constraint definitions are as in the pole theorem. Necessarily 0<=e<=3 because the skeleton length is 4k-3+e. Define the ordinary alphabet-size generating functions H_e(z)=sum_{k>=1} U_4(k;e) z^k. Then

    H_0(z) = z/(1-6z),
    H_1(z) = 12z^3/((1-4z)(1-12z)),
    H_2(z) = 6z^4 (3-112z+1560z^2-9504z^3+19440z^4)
             /((1-2z)(1-6z)^2(1-10z)(1-12z)(1-18z)),
    H_3(z) = 2z^5 P(z)
             /((1-4z)^2(1-6z)^2(1-8z)(1-10z)(1-12z)^2(1-16z)(1-18z)(1-24z)),

where

    P(z) = 19 -1923z +83780z^2 -2063872z^3 +31735848z^4
           -317105408z^5 +2075941248z^6 -8745910272z^7
           +22561873920z^8 -32036290560z^9 +19110297600z^10.

The exact finite-state certificate is [saturation_four_transfer_agent51.py](../sims/saturation_four_transfer_agent51.py), blob f6b9c0db6aec6a96a73981631ad6228cc67a1748. This is not a fit to a sequence prefix: the analytic bound below establishes a finite graph independent of k, exhaustive reachability enumerates it, and an exact Cayley-Hamilton test proves the identities at every k.

The dominant poles are simple, with respective positive coefficients 1/6, 1/96, 1/6912 and 1/1327104 in the terms (1-lambda*z)^(-1) for lambda=6,12,18,24. In particular

    U_4(k;2) ~ 18^k/6912,
    U_4(k;3) ~ 24^k/1327104,
    U_4(k) = 24^k/1327104 + O(18^k).

This gives the exact saturated exponential base 24, and asymptotically almost every saturated regular quadruple has exactly three constrained endpoints (and hence no extra run inflation). The full regular-four count remains k! [Theta(log(k+1))]^k, so saturation is exponentially smaller even after removing a factorial factor from the full count.

## 2. A small-leaf containment tree: a new prefix bound

Work first in a final saturated word W with e(W)<=3. Every constrained interior token (marker) is assigned injectively to a smaller witness with latest last endpoint, by the pole proof. Saturation means there are k-1 markers, so the assignment is bijective onto the nonmaximum labels. The label of the assigned marker for y is its least strict span container p(y), by A34's parent argument. In detail the marker's span strictly contains the witness span; if a smaller strict container c lay between y and the marker label, c would also witness that marker and have a later last endpoint, a contradiction. Every strict container is larger than y, since y has at least two copies. Thus p gives a rooted tree, root k, with strictly decreasing labels down edges and strict interval containment. The number d_x of children of x is exactly the number of its constrained interior markers.

We bound the leaves using the endpoint anomalies, not the alphabet size. In the saturation event description, the free letter is the minimum open label. A free opening of y is a down from that current minimum x>y; a free closing is an up to the minimum remaining open label. Distinct free letters in succession have no intervening constrained position (all constrained positions are singly between equal free positions). For each tree edge p(y)->y call it good if y opens freely and the down is from p(y), and bad otherwise.

Each bad edge has a distinct constrained endpoint to charge:
* If y opens constrained, charge its opening.
* If y opens free but the down is from x<p(y), then p(y) is already open (it strictly contains y), so x is smaller than p(y) but larger than y. Since x began before y yet is not a strict container of y, x closes before y closes. Its closing is constrained by y. Charge that closing. At most one such edge charges the closing of x: after the down from x to y, x cannot be the free minimum again while y is open, and x closes before y.

Therefore the sum of b_x, the number of bad edges from parent x, is at most e(W). The d_x-b_x good downs start at distinct free positions of x. If x closes freely, its final free occurrence is not any of these down starts (a good child is strictly inside x). Let a_x and c_x be the indicators of a constrained opening and closing of x. The primitive multiplicity cap four implies

    4 >= d_x + a_x + c_x + f_x
      >= d_x + a_x + c_x + (d_x-b_x+1-c_x)
       = 2d_x-b_x+1+a_x,

where f_x is the number of free positions of x. This inequality remains valid if f_x=0. For d_x>=2 it gives d_x-1<=b_x. Consequently the number of tree leaves is

    L_tree = 1 + sum_x max(d_x-1,0) <= 1+e(W) <=4.              (1)

Now restrict W to labels [j], j>=1 (delete all larger labels, then take the primitive skeleton for free statistics). Let M_j be its constrained interior count, e_j its constrained endpoint count, F_j its free-position count, and R_j its number of runs in the free subsequence of that skeleton. Define

    delta_j = j-M_j,      D_j = 3j-F_j.

Free/constrained status of each surviving token is unchanged by deleting larger labels. Every constrained token was isolated between two equal free positions of a smaller label: the smaller inequality follows since a witness of the constrained token would otherwise constrain the neighboring free letter. The two neighbors survive whenever the constrained token survives. Thus constrained tokens remain singleton, with endpoint/interior status unchanged, and the projected skeleton remains clean, meaning each constrained token is singly between equal free positions. This gives F_j=R_j+M_j+e_j. In particular the M_j surviving markers correspond exactly to y with p(y)<=j, so delta_j is the number of roots of the forest induced on [j]. Since parent labels are larger, every retained vertex retains all its descendants. Distinct forest roots have disjoint sets of descendant tree leaves, hence

    1<=delta_j<=L_tree<=e(W)+1.

Let r_j be the number of nonempty connected components of the union of label spans. Every induced subtree lies inside its root span, so 1<=r_j<=delta_j.

We also bound the free-change deficit. For a retained nonroot y of the induced forest (p(y)<=j), every free endpoint of y is still charged by a distinct free-letter change in the projected skeleton. For a free opening, the preceding free letter is the minimum open label, no larger than p(y); hence it survives. For a free closing, the next free letter is the minimum remaining open label, again no larger than p(y). These transitions were consecutive in the final free subsequence; deletion of other labels and contraction of equal runs preserve the changes. At least 2(j-delta_j)-e_j free incidences thus remain charged, so

    R_j >= 2(j-delta_j)-e_j+1,
    F_j >= 3j-3delta_j+1,
    D_j <= 3delta_j-1.

Conversely, inside each of the r_j connected components the first and last free incidences are uncharged; the pole proof's injective endpoint charging yields R_j<=2j-e_j-r_j. Combining with F_j=R_j+M_j+e_j gives

    delta_j+r_j <= D_j <= 3delta_j-1.                       (2)

The bounds (1)-(2) apply to every maximum-deletion prefix of any target word, not to arbitrary regular words. They are necessary, not asserted sufficient; the finite automaton uses only them and exact insertion, and accepts precisely saturation.

## 3. Exact gap state and finite transfer

In a regular-four prefix, a gap is empty-active (type E) if no label span crosses it. There are exactly r+1 such gaps, including the two ends of a nonempty word. A gap between adjacent equal tokens is type Q, with a nonempty active set. Such an equal run must be free, since two adjacent equal constrained larger tokens would already form 1221 with their smaller witness. All other gaps are ineligible: no new maximum can be inserted constrained there in a final saturated word (it could not have equal smaller free neighbors in the corresponding maximum-deletion prefix). Inserting four new maximum copies into the eligible gaps is clean and avoids 1221 exactly when each Q receives at most one copy and the active sets of the chosen Q gaps are pairwise disjoint; E gaps may receive any number. The new constrained tokens are precisely the copies inserted in Q gaps. Existing constraints are unchanged because the new letter is larger. Each selected Q splits an old free run; each distinct occupied E contributes one new free run. If c Q gaps and f distinct E gaps are used, and a of the first/last new copies are constrained, then

    e' = e+a,
    delta' = delta+1-c+a,
    F' = F+f+c,
    Q' = Q+4-f-2c.

The last equation counts equal gaps: each selected Q disappears, and the copies in E blocks create (4-c)-f new Q gaps. Here Q denotes the count of type Q gaps as well as their type; the meaning is clear in the equations. Since primitive length is F+M+e, the number Q of adjacent equal gaps in the full inflated prefix satisfies

    Q = 4j-(F+M+e) = D+delta-e.                         (3)

For target budget e(W)<=3, (1)-(3) imply delta<=4, D<=11, Q<=15 and r+1<=5. Thus at most 20 eligible gaps exist at every viable prefix, uniformly in j. More importantly the exact compatibility information among these gaps is finite. List the eligible gaps in their actual left-to-right order, index 0,...,n-1. Put T_i=-1 for E; for a Q gap i put T_i equal to the largest eligible index j>=i whose active set intersects i's active set, allowing j=i. For Q gaps i<j their active sets intersect iff j<=T_i: any span covering the two outer gaps covers every intermediate gap. The right thresholds are nondecreasing along Q gaps (if i<j<=T_i the witnessing span also covers j and T_i; otherwise T_j>=j>T_i). Thus disjointness of all selected Q gaps can be tested by consecutive selected Q pairs, including repeated indices, with no label identities stored.

The state is (e,delta,T), initial (0,0,(-1)) for the empty word. Define D using (3). For every nondecreasing four-tuple of eligible indices, check compatibility and the endpoint budget, then compute e',delta',Q',D' as above. If I,J are the first and last occupied gaps, r' equals r minus the number of old E gaps in [I,J] plus the two indicators that I and J are E. This accounts for removal of old empty-active gaps covered by the new span and the boundaries before/after any extremal E block. Reject unless 1<=delta'<=4, 1<=r'<=delta', and delta'+r'<=D'<=3delta'-1. The updates to the gap list are exact:
* unselected E outside [I,J] survives, unselected E inside disappears;
* selected E creates a boundary E before its block if I, after its block if J, and Q gaps between successive copies;
* selected Q disappears; unselected Q survives;
* the new maximum is active at every new Q and surviving old Q strictly between I,J, and nowhere else among Q;
* among surviving old Q, old pairwise intersection is unchanged except for the additional common new maximum; new Q have only that maximum active.

These rules determine T' exactly by the new rightmost intersections. No ineligible old gap becomes eligible: an active unequal gap stays active/unequal unless selected (it never is), and inserting a new larger symbol never creates an empty-active gap where a smaller span crossed. The new gaps adjacent to a selected Q have unequal neighboring letters and retain the smaller active spans, so are ineligible. In a selected E block, its outer new gaps not at the new span boundary are likewise active and unequal; internal gaps are precisely the new Q. This proves that the transition depends only on the finite state, not on the full word. Multiplicity of the transition is the number of valid four-tuples producing the same destination; for a fixed old word different tuples produce different new words, and deletion of the new maximum recovers the old word uniquely.

Accept a nonempty state iff D=2, with its endpoint statistic e. Every accepted path is a clean avoiding word with F=3k-2, so no false positives. Conversely every saturated word yields a path of clean maximum insertions satisfying all prefix bounds, so no false negatives. The computation can discard states that cannot reach an accepting state, since no accepted path uses them.

## 4. Exhaustive certificate and all-order rational identities

The standard-library Python certificate generates the full reachable graph from the empty state using exactly the preceding four-tuple rules, with budget three. It asserts 19,416 states and 366,979 distinct weighted arcs (arcs counted by ordered state pair). Reverse reachability from the acceptance set reduces this to 50 states and 196 arcs. Thus the four generating functions are computed from the same 50x50 integer transfer matrix M: H_e(z)=u (I-zM)^(-1) v_e, where u is the initial-state row and v_e is the accepting-state indicator column. The empty state is not accepted. The explicit rational expressions in section 1 are verified without numerical linear algebra or guessed recurrences: for each claimed numerator p(z) and denominator q(z), compute the integer coefficients a_n=uM^n v_e and check their convolution sum_i q_i a_{n-i}=p_n through degree 65. For n>=deg q, the convolution is itself a scalar matrix-power sequence of the same matrix. By Cayley-Hamilton it satisfies a monic order-50 recurrence. At least 50 consecutive zeros after both polynomial degrees prove that every later coefficient is zero. This is a finite exact proof of the rational functions, not extrapolation. Partial fraction leading residues are direct rational evaluations at z=1/6,1/12,1/18,1/24.

First counts (independent literal/clean insertion diagnostic agrees through k=7):

    k       e=0       e=1        e=2       e=3
    1        1         0          0         0
    2        6         0          0         0
    3       36        12          0         0
    4      216       192         18         0
    5     1296      2496        300        38
    6     7776     30720       5112       714
    7    46656    371712      91632     12168
    8   279936   4472832    1660896    214320
    9  1679616  53723136   29979840   4038000
    10 10077696 644874240 538171776 81215712

Reproduction: python3 sims/saturation_four_transfer_agent51.py from the dossier directory. It uses no third-party package and enumerates the entire graph, then tests all four polynomial identities, including the initial values. The previous independent literal-word diagnostic is sims/saturation_four_agent51.py with argument 7. The result is a complete all-k solution of the saturated regular-four companion, not a closed generating function for unrestricted T_4(k) or for the original unrestricted Cayley pattern question. Independent persistent review and priority remain pending.
