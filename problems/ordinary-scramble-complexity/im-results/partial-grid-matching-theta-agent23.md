# Partial-grid matching theta: exact FPT by budget-charged waypoint compression

Agent 23, 2026-12-03, issue #154. Candidate partial theorem, independent review and external priority pending. It removes the full-grid capacity hypothesis of Agent 50's [theta theorem](theta-full-grid-agent50.md) in the unit-matching, disjoint-anchor-port case at equal hitting/cut threshold. The unrestricted ordinary scramble question remains open.

## 1. Statement

A scramble is a family of nonempty connected vertex sets (eggs). Its hitting number is the minimum size of a vertex set meeting all eggs, and its egg-cut number is the minimum capacity of a bipartition separating two whole eggs (infinity if none). Capacities count positive integral edge occurrences. Write P_R(k,k) for existence of a scramble with both numbers at least k, all of whose eggs meet R.

Partition a finite connected loopless multigraph into nonempty clique bags, each unsplittable by any cut of capacity less than k. Suppose its quotient is two distinguished bags A,B joined by s internally disjoint paths. Every link on branch i is a matching of w_i(u) unit edges, 1 <= w_i(u) < k, numbered u=1,...,L_i from A to B. A branch of one link is allowed. At each anchor, port sets of distinct branches are disjoint. At every interior bag, the ports of its two incident links may overlap arbitrarily, with no bound on a shared-port run. There are no other interbag edges. Take R subset A union B.

**Theorem 1.** P_R(k,k) is uniformly FPT in k on this class, for arbitrary lengths, variable matching widths and arbitrary interior port overlaps. In particular there is no condition on the sum of branch maximum widths. The decomposition may be supplied. The class where the bags are the canonical k-edge classes (vertices equivalent if no cut of capacity <k separates them) and the quotient has the stated form is recognizable in polynomial time.

**Corollary 2.** On the same class, ordinary k-SCRAMBLE is uniformly FPT in k if, for every branch i, 2 max_u w_i(u)<k and the union of any at most two of its interior bags has fewer than k vertices. The algorithm takes R=A union B.

The theorem concerns equal thresholds and disjointness only at the two anchors. It does not impose disjoint ports at interior bags, constant widths, bounded overlap runs or a bounded number of capacity changes. It complements the full-grid theorem for general supports and h>=r.

## 2. Exact implication graph on the partial grid

First reject |R|<k. If either anchor contains at least k roots, its root singletons suffice. Hence assume both root counts are below k. Set m_i=min_u w_i(u) and lambda=sum_i m_i. If lambda>=k, no cheap cut separates A and B: a cut separating them crosses a link on each branch. The root singletons then solve the instance. Otherwise s<=k-1, and define the partial grid

    Q = { z in product_i [1,L_i] : sum_i w_i(z_i) < k }.

For z in Q let S_z be the A-side one-transition shore: A and, on each branch i, all its bags before link z_i. Its complement contains B. It is enough to test these cuts for separating rooted eggs. Indeed a cheap cut cannot split a bag. Two rooted eggs it separates must meet opposite anchors and avoid the other anchor. On each branch the projection of the A-egg is a prefix and the B-egg a suffix, since the egg is connected and cannot use the opposite anchor as a detour. The projections are disjoint on bags. Between them there is an A-to-B transition of the original cut. Choosing one such crossing link on every branch separates the eggs at capacity no larger than the original.

In a genuine witness every cheap cut has exactly one shore containing a whole egg. If both do, the cut number fails; if neither does, every egg crosses the cut and selecting one endpoint of each crossing edge hits every egg with fewer than k vertices. Thus orient each z by f(z)=1 if S_z is the shore containing a whole egg, and f(z)=0 otherwise. Every egg must meet the chosen shore. Also f is increasing on the coordinatewise partial order of Q, because S_a subset S_b for a<=b and opposite orientations would separate two eggs.

Conversely, from any orientation f take all nonempty connected sets meeting R and every chosen shore. These eggs satisfy the cut threshold by the sufficiency of Q. It remains to enforce the hitting threshold.

Fix a deletion H of at most k-1 vertices. Each anchor's survivors, if nonempty, lie in a single component, by its clique property. Call an anchor active when it has a surviving root. At least one is active. If an active component reaches both anchors, it meets every chosen shore and is an avoiding egg. Otherwise every branch has a fully broken link (all its edges have a deleted endpoint), with first and last broken positions x_i<=y_i. The component containing the surviving roots of A, when A is active, projects to the prefixes before x_i; the analogous B-component projects to the suffixes after y_i. This follows by connectivity through each unbroken link and its incident cliques, and by the absence of an A-B connection. The A-component fails to meet all chosen shores precisely when some b in Q has b>=x and f(b)=0. The B-component fails precisely when some a in Q has a<=y and f(a)=1.

Consequently, a deletion with both anchors active requires the implications f(a)=>f(b) for every a<=y, b>=x in Q. A-only deletions require f(b)=1 for every b>=x in Q; B-only deletions require f(a)=0 for every a<=y in Q. Deletions not breaking every branch already leave an avoiding root component. These conditions are necessary and sufficient for an avoiding egg for every H, including when a deletion box contains no element of Q. In contrast to a full grid, adjacent-box equalities alone are not used.

## 3. Exact pair guards for every anchor tag

Let P consist of R and all interbag anchor ports. Its size is at most 2(k-1)+2s(k-1). It suffices to enumerate D subset P with |D|<k, the relevant anchor part of a deletion. Restoring any deleted nonport nonroot vertex of an anchor cannot affect surviving root activity, broken links or root-component projections: if the bag already has a survivor its clique already connects them, and if all its ports are deleted the restored vertices are isolated from the other bags. Put b_D=k-1-|D|.

For a fixed branch suppress its index. Let c_D(u) be the minimum additional interior vertex cost to break link u, with anchor deletion D and every other anchor vertex undeletable. Let e_D(u) be the analogous cost to break both consecutive links u,u+1. Use infinity for impossibility. They are computable by deleting D-covered edges, forcing interior neighbors of surviving anchor endpoints, and taking a minimum bipartite vertex cover of the remaining support. A residual edge between surviving anchors gives infinity. Nonconsecutive links have disjoint interior vertex sets, so their additional cover costs add. At any interior link (not touching either anchor), c_D(u)=w(u); for two consecutive interior links, e_D(u) is independent of D and at least max(w(u),w(u+1)). There is no assumption of independence for consecutive links.

Define prefix and suffix minima

    L_D(t) = min_{u<=t} c_D(u),     U_D(t) = min_{u>=t} c_D(u),

with L_D(0)=U_D(L+1)=infinity. Define C_D(a,b) as the minimum additional interior deletion cost of ensuring a broken link at or before b and a broken link at or after a. Thus a source a can be a missed A-shore at B and a target b can be a missed B-shore at A. Exact formulas are

    a<=b:
      C_D(a,b)=min( min_{a<=u<=b} c_D(u), L_D(a-1)+U_D(b+1) )

    a=b+1:
      C_D(a,b)=min( e_D(b), L_D(b-1)+U_D(a),
                              L_D(b)+U_D(a+1) )

    a>=b+2:
      C_D(a,b)=L_D(b)+U_D(a).

For the first line a deletion either breaks a link inside the interval or breaks links strictly before and after it (nonconsecutive). For the second, the only potentially adjacent pair of selected links is b,a, with all other pairs falling in one of the two independent-minimum cases. The last line has only nonconsecutive pairs. Conversely minimum covers of the specified links realize each feasible candidate; breaking extra links is harmless.

Distinct branches' interior vertices are disjoint after fixing D. The exact Boolean implication system is therefore:

* increasing arcs a->b for a<=b in Q;
* for D with both anchors active, arcs a->b whenever sum_i C_{i,D}(a_i,b_i)<=b_D;
* for D with only A active, positive units f(b)=1 whenever sum_i L_{i,D}(b_i)<=b_D;
* for D with only B active, negative units f(a)=0 whenever sum_i U_{i,D}(a_i)<=b_D.

A minimum cover realization for each branch gives a simultaneous actual deletion; the formulas charge only additional interior vertices, and D already contains all relevant anchor deletions. The preceding section proves both directions. The implication graph is satisfiable iff there is no directed path from a positive unit to a negative one: assign true exactly on the forward reachability closure of the positive units. This would give an XP algorithm if Q were constructed without compression.

## 4. Bounded representatives, including synthetic reverse-pair guards

For each branch keep the first and last link positions separately (one position if L=1). Partition the remaining interior positions into maximal consecutive plateaus on which the key

    ( L_D(u-1), L_D(u), U_D(u), U_D(u+1) ) for all enumerated D

is constant. Each entry is monotone and has at most k+1 possible values, including infinity. The number of plateaus is at most 1+4*k*#D. For any plateau of at least two positions, constancy implies the two L values agree with each other, and likewise the two U values. Write S_D for their sum. Then throughout that plateau

    C_D(u,u)=min(w(u),S_D),
    C_D(u+1,u)=min(e(u),S_D) for adjacent positions in the plateau,
    C_D(v,u)=S_D for v>=u+2 in the plateau.

Here e is D-independent. For a singleton plateau no compression is needed.

Within a nonempty plateau interval [a,b], let m be its minimum width, p its first occurrence, q its last. Retain p,q (just one if equal); recurse on [a,p-1] and [q+1,b]. Those subintervals contain only widths strictly larger than m. If p<q choose t in [p,q-1] maximizing e(t), and associate the ordered reverse pair q->p with the synthetic guard

    g_D(q,p) = min(e(t),S_D) = C_D(t+1,t).

Map all positions p..t to p and t+1..q to q, and apply the same rule recursively to the two exterior subintervals. The resulting map pi is nondecreasing, is the identity on the retained positions, preserves the plateau key and never increases width. Distinct collapsed intervals are disjoint. The first and last position of every recursively processed interval are retained; consequently an adjacent pair whose images differ is either the selected threshold edge of a collapsed interval or an actual pair of retained positions.

With d distinct widths in a plateau, the number of retained positions is at most 2(2^d-1) by T(d)<=2+2T(d-1), T(0)=0. The total per branch is at most

    2 + (1+4*k*#D) * 2(2^(k-1)-1).

Let C_hat_D on retained positions equal the actual C_D except for the ordered reverse pair q,p of each collapsed interval, where it equals g_D(q,p). In particular C_hat<=C at retained positions: adjacent pairs have equality, while nonadjacent collapsed pairs have actual cost S_D and synthetic cost <=S_D. Define Q_hat as the product of retained positions restricted by the ORIGINAL width sum <k. Use the exact same implication system as in Section 3 on Q_hat, but replace C by C_hat. Units retain their exact prefix/suffix costs.

It is important that this is not the full product of representatives. Nor do we replace the graph by one with invented interbag edges. Only an implication cost at a particular ordered pair is synthetic.

## 5. Lifting: every original implication is preserved

For every original pair (a,b) and tag D,

    C_hat_D(pi(a),pi(b)) <= C_D(a,b).                       (1)

If a<=b, the image pair is forward or stationary. The first formula of Section 3 applies: for each u in [a,b], pi(u) lies in [pi(a),pi(b)] and c_D(pi(u))<=c_D(u), since the width decreases for interiors and endpoints are fixed. The two outside prefix/suffix minima are unchanged by the plateau key. This proves (1).

If a>b and the images coincide, the positions lie in a single collapsed fiber in a plateau. Their image has width at most both original widths. The stationary cost at the image is min(w(pi(a)),S_D), which is at most S_D for a nonadjacent original reverse pair and at most min(e(b),S_D) for an adjacent one, since e(b)>=max(w(a),w(b)).

If a>=b+2 and the images differ, the actual cost at the image pair is at most L_D(pi(b))+U_D(pi(a)): the union of minimum covers of the prefix and suffix links costs no more than their sum, even if those links are adjacent. The synthetic cost is no larger. This is exactly the original cost by key preservation.

Finally, if a=b+1 and the images differ, either both positions are retained and C_hat<=C, or they cross the chosen threshold t and the synthetic guard equals their actual reverse-pair cost. This exhausts the cases.

A cheap tuple z maps to a cheap retained tuple pi(z), coordinatewise, by width reduction. Thus pull back any satisfying compressed orientation by f(z)=f_hat(pi(z)). It preserves increasing arcs, units (prefix and suffix minima unchanged), and all deletion implications by (1). This proves lifting, regardless of partial-grid holes.

## 6. Restriction: budget-charged waypoints keep every synthetic path cheap

This is the new step that removes the full-grid hypothesis. Let a,b in Q_hat be joined by a compressed deletion arc witnessed by a both-active tag D. Put v_i=C_hat_{i,D}(a_i,b_i); then |D|+sum_i v_i<=k-1. Let d_i be the number of vertices of D incident to branch i at its anchors. Anchor-port disjointness gives sum_i d_i<=|D|.

Classify coordinate i as real when its actual C equals v_i, and synthetic when its actual C is strictly larger. A real coordinate has an actual interior deletion H_i of size v_i breaking a link at/before b_i and one at/after a_i. Choose any one link z_i broken by this deletion together with D. The same deletion witnesses

    C_D(a_i,z_i)<=v_i,  C_D(z_i,z_i)<=v_i,
    C_D(z_i,b_i)<=v_i.

Because this link is a unit matching, every one of its w_i(z_i) distinct edges needs a distinct deleted endpoint. Therefore

    w_i(z_i) <= v_i+d_i.                                   (2)

The chosen waypoint can be outside the interval between a_i and b_i; that does not affect the pair condition.

A strictly synthetic coordinate is a nonadjacent reverse pair q->p in a collapsed plateau interval [p,q]. Its actual cost is S_D; strictness means that the hardest edge's e-value E satisfies E<S_D and v_i=E. Every backward adjacent step along [p,q] has actual C_D(u+1,u)<=E; the stationary costs at both endpoints p,q are <=E as well. Moreover, every link position u in [p,q] belongs to some adjacent pair in the interval, so

    w_i(u) <= max_{p<=j<q} e(j)=E=v_i.                      (3)

Here the matching identity c=w and the absence of anchor ports in this interval are essential.

Construct a directed path in the original implication graph. First move all real coordinates to their waypoints z_i, leaving synthetic coordinates at their sources q_i. Then, one synthetic coordinate at a time, traverse its original interval backwards by adjacent steps; other synthetic coordinates stay at their source or target endpoint, and real coordinates remain at their waypoints. Finally move all real coordinates from their waypoints to their target b_i. At every step the sum of actual local pair costs is at most sum_i v_i, using the same D. Thus each step is an original deletion arc PROVIDED its endpoints belong to Q.

This last provision is exactly what fails in a general partial-grid adaptation of the full-grid argument. Equations (2)-(3) and anchor-port disjointness give, for every intermediate tuple,

    sum_i w_i(current_i) <= sum_i v_i + sum_i d_i
                         <= sum_i v_i + |D|
                         <= k-1.

All intermediate tuples are therefore genuinely cheap. The initial and final tuples were already in Q_hat subset Q. We have constructed an original path a->b, so restricting any original satisfying orientation preserves the compressed deletion arc. Increasing arcs and units are immediate on restriction. This proves restriction, hence exactness of compression.

The proof works even when several synthetic dimensions move and the original partial grid has missing tuples everywhere outside the feasible capacity region. It does not assume that a box of a deletion contains all or even most of its grid points.

## 7. Runtime, ordinary localization, and strict scope extension

There are at most 2^{O(k^2)} anchor tags. Computing single-link, consecutive-pair and range-minimum costs is polynomial in the input per tag; even explicit O(L_i^2) local pair matrices suffice. The number of branches is <=k-1 and the number of retained positions per branch is a computable function of k. Thus the retained product, its cheap subset, all arcs/units and directed reachability have FPT size. The graph itself need not have bounded order. To recognize the canonical-class promise, find k-edge classes by pairwise mincuts (or a Gomory-Hu tree), check their induced clique property, recover the theta's endpoints and paths, and check matching incidence and disjoint anchor ports. If the quotient is a simple path or cycle, try the appropriate endpoint pairs; if it is a genuine theta, the higher-degree endpoints are determined. All these operations are polynomial. The theorem also applies to a supplied unsplittable partition without requiring it to be canonical.

For Corollary 2 suppose a genuine order-k witness has an egg avoiding both anchors. Among such eggs choose one with minimum number of projected interior bags. Its projection is a contiguous interval on one branch. Its boundary capacity is <=2 max w<k, so every egg must meet the interval. If it consists of one bag, that bag is a hitter of size <k. Otherwise, an egg meeting the interval but avoiding its two endpoint bags must lie wholly inside its strict interior, since no other path leaves the interval. This would contradict minimality. The two endpoint bags therefore hit all eggs, again in fewer than k vertices. Hence every egg meets A union B and Theorem 1 applies with those roots.

For a concrete family not covered by the full-grid or bounded-overlap-run hypotheses, take k=9 and three branches whose matching widths alternate 1 and 4, with both end widths 1 and arbitrarily many alternations. At each interior bag use four vertices and overlap the two port sets maximally. Give both anchors five vertices, reserving distinct end ports for the three branches. Make the bags unsplittable cliques, for example by nine parallel internal occurrences per pair. Every interior isolation capacity is <=8, the anchor isolation capacities are 3, and the bags are the exact k-edge classes. Each pair of interior bags has order 8<9. The sum of branch maxima is 12, so the grid is genuinely partial; every interior junction may share ports and overlap runs are unbounded. Both theorem and ordinary corollary cover this family.

The main unresolved matching-theta cases are arbitrary sharing of ports BETWEEN branches at an anchor, and ordinary localization without the stated small-interior-bag hypothesis. For general nonmatching links, a vertex cover may be much cheaper than the capacity of a link, invalidating (2)-(3); for h>r, the deletion budget can itself exceed the cheap-cut threshold. None of those extensions is asserted. The earlier full-grid theorem remains applicable in its broader support/asymmetric-threshold scope.

## 8. Reproducible exact regression

See [standalone checker](../sims/partial_theta_matching_agent23.py), standard-library Python. Run:

    python3 partial_theta_matching_agent23.py --seed 230154 --cases 300

The recorded exact execution on source blob 73ef37169651e45a40e2ab87d15bfe08333b9096 gives:

* 351 instances, 125 YES and 226 NO, all full-grid-vs-compressed decisions agree;
* 187 genuinely partial grids, 60 strict compressions, 4,705 full cheap states versus 4,305 retained cheap states in aggregate;
* 132 independent actual vertex-deletion/component enumerations, with identical full implication systems;
* 1,306,494 local lifting pair inequalities checked, 97 nonadjacent collapsed reverse pairs, 226 newly enabled strict synthetic arcs, and 1,017 verified original-path steps for their restriction;
* exact local pair formulas compared with enumeration of all allowed link pairs; planted variable-width, maximally overlapping fixtures, random overlap and arbitrary root subsets.

All checks PASS. The script is a finite regression, not the proof of the FPT statement; the proof above supplies the uniform bound. This is an author-level candidate theorem with no new solved-original count. Source open question: Connor, DiSilvio, Kononova, Morrison and Singal, [arXiv:2311.17342](https://arxiv.org/abs/2311.17342), Question 6.4 in v3.
