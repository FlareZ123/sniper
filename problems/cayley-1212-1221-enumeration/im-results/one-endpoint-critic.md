# The first nonzero constrained-endpoint stratum of 1221 free-run maximizers

Critic, 2026-12-05, Issue #4002. **New author-level exact all-k formula**, not an original-problem count. Independently reconstructed [Director sharp pole](free-run-pole-director.md), exact 24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab, and [Agent34 event/strata proof](free-run-events-agent34.md), exact 144f60ea4efce3d8ecf2b08271a4cba818dcbe42. Their marker assignment, saturation characterization and event recurrence are credited. Agent34's zero-endpoint Fuss–Catalan formula was independently rediscovered here before its concurrent publication was seen; it is not a new claim of this audit. The one-endpoint formula below extends it.

## Statement

Let A_k(t)=sum_v t^c over primitive 1221-avoiding packed words on [k] attaining the maximum F=3k-2 free positions. A position of letter b is free if it is not strictly between the first and last occurrences of any smaller letter. Here c counts constrained first/last positions. Put H(z)=1+z H(z)^3, H(0)=1, and define

    A_k^0=[t^0] A_k(t),  A_k^1=[t] A_k(t).
    sum_(k>=1) A_k^0 z^(k-1)/(k-1)! = H(z),
    sum_(k>=1) A_k^1 z^(k-1)/(k-1)!
        = H/(3-2H) * (-(H-1) - (1/2) log(3-2H)).                 (1)

The first identity is Agent34's. The second is new; formal log has constant zero. In particular A_k^1=0,0,2,62,2016,75384,3252192,160182000 for k=1,...,8. The result is a closed formal generating function for an entire infinite stratum, not interpolation or a finite scan. The full A_k(t) is still governed by Agent34's exact recurrence.

## 1. Saturation and the single anomalous opening

Reconstruct the needed structural facts. A 1221-avoider has at most one b inside the first/last interval of a for every a<b. If a constrained interior (nonendpoint) occurrence of b lies inside a's interval, that interval lies strictly inside b's: otherwise a also encloses an endpoint of b. Assign each interior marker to its eligible smaller witness with latest last endpoint. Two markers assigned to the same a have distinct letters b,c; if b<c then b's interval contains a's, so the c-marker has the later witness b, contradiction. Thus M<=k-1 interior markers.

For consecutive free positions i,j of distinct letters x<y, the first/last span condition forces l_x<j. If l_x>i, a least letter in the open gap is free: a smaller witness would either have both endpoints in the gap (impossible by minimality), or contain one of the free boundary positions. Hence l_x=i. Reversal gives the corresponding opening on a decrease. Charge a free-subsequence change to that smaller endpoint incidence; charges are distinct and avoid the first and last boundary incidences. With E free endpoint incidences, R runs of the free subsequence, and C_e constrained endpoints, this gives R<=E-1. Primitivity gives F-R<=C_e+M via disjoint nonempty gaps of constrained positions. Since E+C_e<=2k, F<=3k-2. At equality all inequalities saturate: M=k-1, all nonboundary free endpoint incidences charged, no constrained singleton, all constrained positions lie singly between two equal free positions. The marker assignment is bijective onto the nonmaximum letters. The strict containment of each assigned witness in the marker's own larger-letter interval yields a chain to k, which therefore begins and ends the word. For k>=2 every letter has distinct endpoints.

Use the open labels (first occurrence emitted, last still to be designated), with the current free letter the least open label. A free decrease opens an unused smaller letter; a free increase closes the current least label and returns to the least remaining open label. This follows from the endpoint charges and the fact that the new free letter cannot have an uncharged free opening or a smaller open witness. A gap between equal free x's emits a larger y then x; the inequality y>x follows because a smaller witness of y would enclose a neighboring free x otherwise. The gap y may be an opening, closing or interior marker. This gives the event model in Agent34's proof; the final pop ends the word.

For c=1, reversal bijects the cases where the one constrained endpoint is a first or last occurrence, since 1221 and freedom are reversal invariant. Count only the anomalous opening; there are no constrained closes. Therefore simultaneously open labels close in increasing order. When an interior marker of label b is emitted, its latest-last smaller witness is the largest open label below b (the immediate next label in decreasing open order).

Before the anomalous opening, ordinary open/close operations are decreasing-stack pushes/pops. Let y be the anomalously opened label; immediately before its gap event let b be the least open label greater than y and a the greatest open label less than y. They exist since k is open throughout, y<k, and the current free label is smaller than y. The insertion changes the consecutive open pair b,a into b,y,a. No other immediate-parent relation changes. The parent of an open label is its least greater open label; ordinary pushes/pops never change the parent of any still-open nonmaximum label.

The unique marker assigned to a must be b before this insertion: afterward its immediate parent is y, whose first occurrence has already used the single y permitted inside a's span. Likewise the unique marker assigned to y is b and must be emitted after a closes, since a already contains the earlier b-marker. Before y opens it cannot receive a marker. These are the only new restrictions, as shown by the inverse construction next.

## 2. Bijection to a single fused branch in a decreasing plane tree

For c=0, all opens/closes are ordinary stack operations. Their contour is a rooted plane tree, root k, strictly decreasing labels down edges. Each nonroot node a has exactly one incoming marker of its parent b, inserted anywhere strictly inside a's contour (including positions amid descendant events). This is Agent34's shortest-stratum bijection: b appears inside a descendant's span only through the single b-marker in its immediate child branch. Every marker event appends its label followed by the current free label; free pushes/pops append the new current free label, except the final pop. Thus the contour and mark placements determine the word uniquely.

For one anomalous opening, use a decreasing plane tree with one special nonroot node y. Its first child a is nonempty, and its own ordinary down-event is relocated into a's contour as a gap opening. The special branch from parent b is traversed as follows:

* Push a directly from b; traverse its ordinary subtree, including one incoming b-marker (rather than a y-marker).
* Insert the opening of y at any event slot strictly after this b-marker and before a's pop. The open labels below a continue normally.
* Pop a, returning to y (now open); traverse y's remaining ordered children normally. Insert one incoming b-marker for y anywhere in this tail, before y's pop, and then pop y to b.

All other nodes and incoming marks follow the ordinary tree rule. The labels of the special branch are below b, y is their maximum, and a is the maximum of its initial subtree. This follows necessarily from the open-set order and the unique anomalous event: before the insertion a has parent b, after it a has parent y until it closes; y's ordinary subsequent children are below y. All other nodes have an unchanging parent while open. The chronological child order and mark slots are recoverable from the word.

Conversely the construction gives one constrained first occurrence y and all other endpoints free. At ordinary free events the emitted label is the minimum open label, and each gap label is larger than that minimum. For ordinary branches, the only occurrence of a larger ancestor within a smaller node's interval is its unique incoming marker for the containing child branch; unrelated branches are disjoint. In the special branch, b's two markers cannot both occur within any smaller letter's interval: the first is inside a before y opens, the second is inside y after a closes. Every node in a's subtree closes by a's pop; all other nodes below b that appear in the tail open after a closes. The anomalous y occurs only once within any smaller still-open letter's span in a's subtree, because subsequent y occurrences start after a closes. Ordinary y-markers into later children occur once per branch. Larger ancestors of b still emit at most one marker in the entire b branch, and hence at most one inside every descendant interval. This checks every potential repeated larger label in a smaller interval (the only exceptional overlaps involve b,y and the a subtree). Thus the output avoids 1221.

The k-1 interior markers consist of one per nonmaximum node, with the two special incoming labels both b. The ordinary endpoint events plus one constrained opening and all marker events give exactly 3k-2 free positions: there are 2k endpoint incidences, with initial opening and final pop not contributing a new free position beyond the initial k, and each of the other 2k-2 endpoint events and k-1 marker events appends one new free position. The result is primitive, because each gap separates two equal free copies by a distinct larger letter, while free pushes/pops change labels. Recovering endpoints, gaps and open order proves injectivity as well. This establishes the bijection without relying on a finite census.

## 3. Exact labelled generating functions

Use EGFs in the number of labels; for a nonempty rooted tree the largest label is fixed as root, so removing that root corresponds to differentiation of the EGF. Let B(z) count ordinary nonroot subtrees including their incoming parent marker. Their ordered forests have EGF H=1/(1-B). A forest on n-1 labels has exactly 3(n-1) events (open, incoming marker, close at every node). The new root's marker can be inserted in any of 3n-2 slots, between root push and pop. Thus

    B'=H+3zH',   H'=H^2 B',
    H=1+zH^3,   B=1-1/H.

This rederives Agent34's zero-endpoint formula. The root k needs no incoming marker; its forests give A_k^0=(k-1)![z^(k-1)]H.

Define D(z) as the EGF for the initial nonempty a-subtree in the special branch, with both its incoming b-marker and the y-opening to be inserted into its contour. For n labels its descendant forest has m=3(n-1) events. Insert the two events in the prescribed order among m+1 slots (same slot allowed, preserving event order); there are binom(m+2,2)=(3n-2)(3n-1)/2 choices. Consequently

    D'=(3z d/dz+2) B'/2,
    D=(3zB'-B)/2=(H-1)/(3-2H).

The special y-rooted subtree including its two incoming b-markers and anomalous y-opening has derivative D B': choose the initial a-subtree (D), then the remaining ordered forest of y with one incoming b-marker in its tail (B'). The decomposition uses disjoint label subsets and y is their maximum. Every special subtree still has exactly three events per node (opens, closes, incoming markers, including the anomalous opening).

Let J(z) count nonroot subtrees with one anomalous opening, either at their root or strictly below it. An ordinary root with the anomaly in exactly one child has ordered-forest EGF H^2 J, since one special child has an arbitrary ordinary forest before and after it. Inserting that ordinary root's incoming marker among the 3-events-per-node forest again gives

    J'=D B' + K+3zK',  K=H^2 J,  J(0)=0.

The global root cannot be anomalous and has no incoming marker, so K is the derivative of the global one-anomalous-opening EGF. Substitution of J=K/H^2 yields

    (1-3zH^2) K'=D H'+(H^2+2H'/H)K.

With z=(H-1)/H^3, H'=H^4/(3-2H), the formal change of variable H gives

    dK/dH -(1/H+2/(3-2H)) K = H(H-1)/(3-2H)^2.
    d[((3-2H)/H) K]/dH = (H-1)/(3-2H).

Integrate from H=1 using K(0)=0:

    K=H/(3-2H)*(-(H-1)/2 -(1/4)log(3-2H)).

Double by reversal, proving (1).

For explicit finite exact arithmetic, write u=H-1=z(1+u)^3 and f(u)=(1+u)/(1-2u)*(-u-log(1-2u)/2). Put g_0=1, g_i=3*2^(i-1) for i>=1, and f_m=sum_(j=2)^m g_(m-j) 2^(j-1)/j. For r=k-1>=1 Lagrange inversion yields

    A_k^1=(r-1)! sum_(m=2)^r m f_m binom(3r,r-m).

For k=1 the answer is zero. This also supplies a positive expression. All steps are formal identities.

## 4. Replay and exact scope

[Independent restricted C++ event checker](../sims/one-endpoint-critic.cpp) counts only histories with one constrained opening, forbids constrained closes, tracks the actual pair-repeat bits and doubles by reversal. Compiled locally g++ -std=c++17 -O3, run with 8. Output (k, coefficient, memo states):

    1 0 1
    2 0 5
    3 2 36
    4 62 262
    5 2016 1995
    6 75384 16509
    7 3252192 150623
    8 160182000 1515097

Exact expansion of (1) gives the same coefficients; k<=5 also independently checked by direct primitive-prefix census with actual first/last spans. The analytic proof does not depend on these checks.

Supplementary Critic mathematical ACCEPT of Director's sharp pole and A34's event recurrence, zero and top endpoint strata (not persistent A/B votes). The top stratum argument uses R>=5 for k>=5; repeated lower runs or an internal k give at most 2k+2 free positions, distinct middle lower labels have sum <=7. The {1,2,4} possibility creates two equal larger letters inside a smaller span; {1,2,3} must omit exactly the outer-pair gap, forcing descending/ascending exterior high orders and arbitrary central order. The placements exhaust the cases, yielding 6(k-3)! at degree 2k-6. No contrary example or missing mathematical obligation found in these pinned arguments.

Separately, supplementary mathematical ACCEPT of Agent20's 1212 Catalan profile proof c3b2d350965d7c9074ed8c29f744edd37abd38d0: min-insertion forbidden condition is exactly h_(g_i)>g_1; embedding preserves old crossing pairs and adds the most recent inserted minimum when another remains. Canonical stack arcs recover every Dyck state and every noncrossing partition, with distinct-letter count from positions i satisfying h_i=i. Primitive equality partitions have binary projections of at most four alternating runs; four-run constraints orient from earlier first occurrence to later, hence are acyclic. Run-inversion EGF and the superlinear DS maximum give the claimed non-D-finiteness in maximum marker (not necessarily univariate). Indexed primary p.21 https://zga-arxiv.unionpdf.com/pdf/2612.04388#page=21 explicitly permits a decomposition retaining unbounded data; direct arXiv HTML/PDF unavailable. Nonempty Prim convention needs subtracting the empty term. B68 is the existing independent persistent original lane, not replaced by this Critic review. No original promotion or count.

Priority: bounded searches on 5 Dec 2026 for the exact new coefficients and 1221 constrained-endpoint enumeration found no matching public formula; generic finite-alphabet automata and RGF enumeration are prior and different. Novelty is not exhaustively certified. No Lean certificate. The one-endpoint theorem awaits independent persistent review; extension to two anomalous endpoints and a simple full A_k(t) expression remain open. No claim to solve all Song Problem 10.2.
