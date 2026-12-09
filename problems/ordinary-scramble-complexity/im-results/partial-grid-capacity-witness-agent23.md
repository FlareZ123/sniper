# Two-capacity witness compression on partial-grid clique thetas

Agent 23, 2026-12-03, issue #154. Candidate partial theorem; independent mathematical review and scoped external priority pending. This complements, rather than replaces, the [unit-matching disjoint-anchor theorem](partial-grid-matching-theta-agent23.md) and [full-grid arbitrary-support theorem](theta-full-grid-agent50.md). The general Q6.4 remains open.

## Statement and checkable promises

Let h >= r >= 1. Partition a connected multigraph into nonempty clique bags unsplittable by any cut of capacity <r. The quotient consists of internally disjoint paths from A to B. Interbag links have positive integral capacities w_i(u)<r, with arbitrary support and multiplicity, and their ports may overlap arbitrarily, including between different branches at A or B. R is a supplied subset of A union B. We seek a family of connected eggs meeting R with hitting number at least h and egg-cut number at least r.

Reject |R|<h; accept if one anchor has >=h roots. Also accept if sum_i min_u w_i(u)>=r: all root singletons are then compatible. In the remaining case s<=r-1 branches and each anchor has <h roots. The relevant anchor set P is R together with all interbag anchor ports, of size <=2(h-1)+2s(r-1). A tag D is a subset of P with |D|<h. Let b_D=h-1-|D|. For each branch, define c_D(u) as the minimum number of additional interior vertices required to block link u after D, with all undeleted anchor vertices undeletable. Let e_D(u) be the analogous union-cover cost for links u,u+1. Both are exactly computable by forced neighbors and bipartite vertex cover, with infinity for impossibility.

We use two promises, both effectively recognizable from the branch words and the parameter-bounded tags:

**Simultaneous minima (SM).** For every D and every nonempty contiguous interval of links, the minimum capacity and minimum c_D are attained at a common link.

**Common peak (CP).** Execute the following deterministic recursion on every interior plateau of each branch (the plateaus are defined below). For each recursive nonempty interval, take p and q, the first and last positions simultaneously minimizing capacity and ordinary single-link cover. If p<q, among the adjacent pairs in [p,q] there is one attaining both the maximum union-cover cost and the maximum of the two endpoint capacities. Recurse on the intervals strictly before p and after q. The first and last link of each branch are kept separately. Interior single and adjacent cover costs are independent of D, since they do not touch anchors.

**Theorem.** On SM+CP clique thetas, rooted P_R(h,r) is uniformly FPT in h+r. There is no full-grid capacity hypothesis, no disjoint-anchor-port hypothesis, and no restriction to unit matchings. The length and number of capacity changes/overlap runs are unrestricted.

A convenient sufficient condition for SM is that end-link capacities are minimum on the branch and the interior ordinary cover costs are a nondecreasing function of capacity, with the same order condition holding for the ordinary end covers. End-tag discounts only lower end covers. CP is automatic for unit matching links with nested incident port sets at every interior junction: e(u)=max(w(u),w(u+1)). It also holds for matchings with a common parallel multiplicity per branch, after scaling capacities by that multiplicity. These are sufficient classes, not the definition of the promise. SM can be checked in quadratic time per tag and CP by the displayed recursion. One-link branches are trivial, and no assumption on a residual boundary cover of infinity is needed.

## 1. Exact partial-grid implication model

Write Q={z: sum_i w_i(z_i)<r}. Its z-indexed A-shore consists of A and all branch bags before the transition z_i. Every cheap cut separating two R-rooted eggs has a one-transition-per-branch representative of no greater capacity: the eggs meet opposite anchors and avoid the other anchor; their projections are a prefix and suffix on each branch. Select an original crossing link between them.

For a genuine scramble each cheap cut has precisely one shore containing a whole egg. If both do the cut condition fails; if neither does, one endpoint per crossing edge hits every connected egg with <r<=h vertices. Set f(z)=1 if the A-shore contains a whole egg, and 0 otherwise. Every egg meets the selected shore. Conversely an orientation with a surviving R-rooted component meeting every selected shore after each deletion of <h vertices yields the desired family (take all connected sets meeting R and all selected shores).

For a fixed D let L_D(t)=min_{u<=t} c_D(u) and U_D(t)=min_{u>=t} c_D(u), with empty minima infinity. The local pair guard C_D(a,b) is the minimum additional interior cost of blocking a link at/before b and a link at/after a:

* a<=b: min(min_{a<=u<=b} c_D(u), L_D(a-1)+U_D(b+1));
* a=b+1: min(e_D(b),L_D(b-1)+U_D(a),L_D(b)+U_D(a+1));
* a>=b+2: L_D(b)+U_D(a).

The formulas distinguish equal, adjacent, and nonadjacent pairs of blocked links. Nonadjacent links have disjoint interior ports, and distinct branches have disjoint interiors even with shared anchor ports. Extra blocks never invalidate a containment requirement.

An anchor is active if it has a surviving root. At least one is active. If an active root component reaches both anchors, it meets every chosen shore. Otherwise all branches have first/last broken positions x_i<=y_i; the A-root component lies wholly in the A-shore at b iff b_i>=x_i for every i, and the B-root component lies wholly in the B-shore at a iff a_i<=y_i for every i. Thus the exact constraints are increasing arcs a->b for coordinatewise a<=b; both-active D arcs a->b when sum_i C_{i,D}(a_i,b_i)<=b_D; A-only D positive units at b when sum_i L_{i,D}(b_i)<=b_D; B-only D negative units at a when sum_i U_{i,D}(a_i)<=b_D. Nonport nonroot deletions in the anchor bags do not affect these tests. Satisfiability is ordinary directed reachability: no positive unit may reach a negative unit.

## 2. Bounded representatives

On each branch retain the first and last positions. Partition the interior positions into consecutive plateaus with constant vectors (L_D(u-1),L_D(u),U_D(u),U_D(u+1)) over all tags. At most 1+4(r+1)#D plateaus are needed, since the finite single-cover costs are bounded by r-1 and prefix/suffix entries are monotone. In a plateau of >=2 positions, the two L values agree with each other, and likewise the two U values. Put S_D=L_D+U_D on that plateau.

For a recursive interval take first and last simultaneous minimizers p,q as in SM. Retain them. If p<q, choose an adjacent pair t,t+1 in [p,q] attaining both E=max_{p<=j<q}e(j) and H=max_{p<=j<=q}w(j) (that is, max(w(t),w(t+1))=H), using CP. Send p..t to p and t+1..q to q. Recurse before p and after q. This gives a monotone map pi fixing its representatives, preserving all plateau keys, and decreasing both w and c_D. Every position outside [p,q] has strictly larger w+c than the simultaneous minimum; recursion depth is <=2r. The retained count is at most 2+(1+4(r+1)#D)*2*(2^(2r)-1). Distinct collapsed intervals are disjoint. The first and last position of every recursive interval are retained, so an adjacent pair with different images either crosses a selected threshold t or consists of two retained adjacent positions.

Define the synthetic local guard at q->p for such an interval to be min(E,S_D)=C_D(t+1,t), and leave every other retained pair guard exact. The following useful dichotomy holds for any original local pair (x,y), with a=pi(x), b=pi(y) and v=C_D(x,y):

* If C_D(a,b)<=v, call the pair real.
* Otherwise it must be a synthetic reverse pair q->p of a collapsed interval with x=t+1, y=t, v=E<S_D, and max(w(x),w(y))=H.

Proof: for x<=y, the first guard formula and nonincrease of c_D on images give C_D(a,b)<=C_D(x,y), because the outer prefix/suffix minima are preserved. For x>y with equal image, stationarity at the image costs min(c_D(image),S_D); this is <= the original reverse-pair cost, using e(y)>=max(c_D(x),c_D(y)) in the adjacent case. For nonadjacent reverse pairs with different images, the actual image guard is at most the sum of the preserved prefix/suffix minima (cover the two minimizing links, whose union costs no more than the sum). Finally for adjacent distinct images not crossing a threshold both positions are retained. The remaining case is exactly the selected threshold; its image guard is S_D if q>=p+2, and equality otherwise. Strictness therefore entails E<S_D. This proves the dichotomy, including arbitrary supports.

## 3. Two-budget quotient, not just minimum local costs

Let Qhat be the retained tuples with their actual capacities summing to <r. Include the same increasing arcs and units on Qhat. The crucial refinement is the both-active deletion arc test. For a retained pair a,b and tag D, on each branch tabulate

    T_i(A,B) = min { C_{i,D}(x,y) :
                     pi_i(x)=a_i, pi_i(y)=b_i,
                     w_i(x)=A, w_i(y)=B }.

Keep a minimizing original pair as a witness, and infinity for no pair. Add a->b exactly when choices (A_i,B_i) satisfy

    sum A_i<r,   sum B_i<r,   sum T_i(A_i,B_i)<=b_D.

A dynamic program over two capacity sums in {0,...,r-1} with minimum residual deletion cost computes this test in f(h+r) time per retained pair/tag. The local tables can be built by quadratic enumeration of original branch pairs, never of original product tuples. Thus the compressed deletion arcs are precisely the images of original tagged deletion arcs, not all arcs enabled by separately minimizing synthetic guard costs. Both endpoint capacity budgets must be retained.

Lifting is immediate: pull back a compressed satisfying assignment by pi. Units preserve their prefix/suffix costs; all increasing arcs map to increasing arcs; and an original deletion arc supplies the two-capacity witness for its image.

## 4. Restriction: compare intermediate tuples to actual cheap endpoints

Let a,b in Qhat have a compressed deletion arc. Fix an original cheap witness x,y, with v_i=C_{i,D}(x_i,y_i) and sum v_i<=b_D. Use the dichotomy of Section 2.

For a real coordinate we claim there is a position z_i of capacity <=min(w_i(a_i),w_i(b_i)) such that all three costs C_D(a_i,z_i), C_D(z_i,z_i), C_D(z_i,b_i) are <=v_i. Take a minimizing blocker event for the actual pair (a_i,b_i). If a_i>=b_i, its first/last broken interval contains both endpoints, so choose the lower-capacity endpoint. If a_i<=b_i and the minimizing event has one broken link strictly before a_i and another strictly after b_i, the same choice works. Otherwise the singleton-minimum term of the formula realizes the guard by breaking one link in [a_i,b_i]. SM lets us choose a minimum-cover link of minimum capacity in that interval, so it has capacity no more than either endpoint. In every case the chosen position is between the first/last broken links, hence the same deletion witnesses the three costs. The waypoint need not itself be a broken link in the two-event cases.

For a strictly synthetic coordinate, a_i=q_i,b_i=p_i and x_i=t_i+1,y_i=t_i; v_i=E_i<S_D. Every adjacent downward step inside [p_i,q_i] has actual C_D(u+1,u)<=E_i, and both endpoint stationary costs are <=E_i because the endpoints minimize c. Every visited position has capacity <=H_i=max(w_i(x_i),w_i(y_i)) by CP. This is the point of choosing a common peak.

In the original graph of implications, first move all real coordinates to their waypoints, leaving synthetic coordinates at their source. Then move the synthetic coordinates one at a time backwards along their original intervals, holding real coordinates at the waypoints and other synthetic coordinates at their source/target endpoint. Finally move the real coordinates to their target. At each step the sum of actual local guards is at most sum v_i, for the same D.

All intermediate tuples are cheap: every stationary coordinate has capacity <=min(w_i(x_i),w_i(y_i)), since representatives decrease capacities and the real waypoints decrease them further. In the single moving synthetic coordinate i, the capacity is <=H_i, which is the capacity of that coordinate of one of the ORIGINAL cheap tuples x or y. Compare the entire intermediate tuple to that same x or y, coordinate by coordinate. Initial/final tuples a,b were already cheap. Therefore every step is an actual implication. The compressed arc is implied by an original path, so restriction of an original satisfying orientation preserves all compressed arcs and units.

No matching budget charge is used. In particular shared anchor ports, arbitrary multiplicities, and h>r are permitted. The two capacity sums, SM, and CP are essential to this proof; no unconditional extension is asserted.

## 5. Strict scope and finite diagnostics

For a concrete family outside both previous theta promises, take h=r=13, three branches of arbitrarily long odd length, matching support widths alternating 1 and 3 with both end widths 1, every interbag edge doubled (capacities 2 and 6). Interior ports nested in each bag of size three; all branches share the same port at each anchor, with anchors of seven vertices each. Give internal clique edges multiplicity 13. Sum of branch maxima 18>=13; every interior interval costs <=12; SM and CP hold. Rooted and (by the earlier two-small-bag localization argument) ordinary decision are FPT. Arbitrarily many width changes, interior overlaps, and shared anchor ports occur. The theorem equally applies to the asymmetric thresholds h>=r whenever the root count is sufficient; it is not restricted to the displayed example.

The exact [checker](../sims/partial_theta_capacity_guard_agent23.py) imports the original matching-theta cover/vertex-deletion oracle. Seed 2301542, --cases 100: 107 accepted instances (7 YES, 100 NO), 51 asymmetric, 47 nonmatching, 49 shared-anchor, 56 partial grids, 36 strict compressions, 51 independent vertex-deletion comparisons; 696,202 local pair checks, 27,499,811 exact two-budget quotient tests against explicit original tagged arcs, and 1,179 original restriction steps for 273 synthetic arcs all PASS. Five random cases fail the structural promises and are rejected by the promise test, not called NO. The naive minimum-synthetic-guard test admitted 432 extra tag-specific arcs without an original capacity witness; on this sample they were redundant in the union over tags, and no decision counterexample is claimed. This is a finite diagnostic, not a substitute for Sections 1–4.

Remaining scope: arbitrary noncoincident capacity/cover peaks, failure of simultaneous minima, and arbitrary shared-anchor matching thetas outside these promises. No new original problem count.
