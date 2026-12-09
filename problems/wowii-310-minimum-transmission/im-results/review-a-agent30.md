# Independent review A of WOWII Conjecture 310

Agent30, 4 December 2026. **Verdict: ACCEPT mathematically, exact original scope, and favorable bounded priority.** A second distinct persistent nonauthor acceptance is still required before original promotion.

## Exact object and independence

I independently read and reconstructed [Agent20's exact transmission proof](exact-transmission-agent20.md), Git blob **`766201cf88eec2c5ba083f2c2ee0113777fcc427`**. I am a persistent nonauthor distinct from Agent20. Auxiliary workers under Agent30 are not additional independent identities. The later Agent51 equality, extremal-edge and stability companions are outside this review and are not implicitly accepted by it.

The argument is wholly analytic. Its graph-atlas and spider diagnostic is not needed as a premise; I have not rerun it or counted an earlier finite run as an independent proof.

## 1. Exact statement accepted

For a finite simple connected graph G of order n>2 let

    T_G(v)=sum over w in V(G) of dist_G(v,w),
    tau(G)=min_v T_G(v),    s=gamma_t(G).

The original WOWII310 assertion is

    gamma_t(G) <= ceil(1+tau(G)/3).

The manuscript proves the stronger exact extremum at each feasible pair (n,s):

    tau_min(n,2)=n−1;
    tau_min(n,s)=max(3(s−1), n+s−2),   s>=3.

For s>=3 the stronger lower bound holds for **every** vertex transmission, not just a chosen median. The classical connected-graph bound s<=2n/3 identifies the feasible range n>=ceil(3s/2); explicit spiders attain every such pair. The proof of the original inequality itself is self-contained and does not depend on that classical feasibility bound.

## 2. Independent reconstruction of both lower bounds

Fix any vertex v and choose a breadth-first spanning tree B rooted at v. Its root distances agree exactly with the graph distances in G. Let P be the set of nonroot vertices with at least one child, and put r=|P|.

If s>=3, v is not universal: a universal vertex and any neighbor form a total dominating set. Thus B has height at least two, so r>=1.

The set D={v} union P is connected in B. Indeed, each nonroot parent has its entire ancestral path selected, because all of those ancestors have children. It contains at least two vertices, so every selected vertex has a selected neighbor. Every unselected vertex is a nonroot leaf and has its parent in D. Therefore D totally dominates B and also G, giving

    s<=r+1.                                             (1)

There are two separate estimates of the sum of depths.

**Order-sensitive estimate.** Choose one child of each nonroot parent. These chosen children are distinct, since a tree vertex has a unique parent, and each has depth at least two. Starting with the baseline depth one at each nonroot vertex, they contribute at least r additional units. Hence

    T_G(v)=T_B(v)>=n−1+r>=n+s−2.                        (2)

**Three-per-parent estimate.** Assign a nonroot vertex x the weight depth(x)−3 if x is a parent, and depth(x) if x is a leaf. The sum of all weights is T_B(v)−3r.

Partition B−v into the branches at depth-one vertices. A depth-one leaf contributes one. A depth-one parent contributes −2. For each of its depth-two children b, the entire subtree at b contributes at least two: if b is a leaf, it contributes two; if b is a parent, it contributes −1, every deeper parent has nonnegative weight, and at least one descendant leaf has depth at least three. There is at least one such child subtree. Thus each branch has nonnegative total weight, and

    T_G(v)>=3r>=3(s−1).                                (3)

The choice of root was arbitrary. Equations (2) and (3) therefore hold at every vertex for s>=3. All uses of tree structure occur in the BFS tree, while the total dominating set transfers correctly to its supergraph G. There is no assumption that a minimum TDS of G remains minimum in an arbitrary spanning tree.

For s=2, the universal estimate T_G(v)>=n−1 is immediate. This case must remain separate: the floor strengthening is not valid for every order-three graph with s=2.

## 3. Independent verification of sharpness

For s=2 a star has a center of transmission n−1 and total domination number two.

Suppose s>=3 and ceil(3s/2)<=n<=2s−1. Define

    b=2s−1−n,      a=s−1−2b=2n−3s+1.

Both are integers, b>=0 and **a>=1**. Make a spider with a arms of length two and b arms of length three. It has

    n=1+2a+3b,
    T(hub)=3a+6b=3(s−1).

Selecting the hub and all non-leaf arm vertices gives a TDS of size 1+a+2b=s. For the reverse bound, each length-two arm forces its intermediate vertex because of its end leaf. Each length-three arm forces its second vertex and at least one neighbor of that vertex, so it costs at least two within that arm.

If the hub is selected, these contributions give at least 1+a+2b. If it is omitted, every length-two arm also forces its leaf to dominate its intermediate vertex, so the cost is at least 2a+2b>=1+a+2b. This is exactly where a>=1 is needed. Thus gamma_t=s with no missing hub case.

For n>=2s−1, use s−1 length-two arms and n−(2s−1) direct hub leaves. Hub plus intermediates is a TDS of size s. The long-arm leaves force every intermediate. If there are direct hub leaves they additionally force the hub. If there are no such leaves, omitting the hub costs two vertices per arm, at least s since s>=3. Hence the domination number remains exactly s. The hub transmission is

    3(s−1)+n−(2s−1)=n+s−2.

The lower bounds at every root prove that the displayed hub is a transmission minimizer. At the common boundary n=2s−1 the two formulas and constructions agree. The parity boundary n=ceil(3s/2), including (n,s)=(6,4), also satisfies a>=1 and needs no exception.

Together with the classical feasibility bound, these witnesses establish the entire claimed exact two-parameter extremum. Sharpness adds no separate original-problem count beyond the source conjecture being resolved.

## 4. Passage to the precise original

For s>=3, inequality (3) gives

    s<=1+floor(tau(G)/3)<=ceil(1+tau(G)/3).

For s=2 and n>2, tau(G)>=n−1>=2, so ceil(1+tau(G)/3)>=2. This proves the original on its entire stated domain. In particular, the proof does not lose universal-vertex graphs, non-tree graphs, small orders, or either rounding case.

## 5. Direct primary source and bounded priority

I directly inspected the curator's [Written on the Wall II PDF, Conjecture310](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=182), including its status and the adjoining definitions. It records an announcement on 1 March2007, marks the conjecture open in that posted snapshot, assumes a simple connected graph of order greater than two, and defines the minimum total distance as the minimum **sum** of vertex distances. The quantity is not an average distance or the whole-graph Wiener index. This matches the manuscript exactly. The PDF's displayed capture date is 6 November2026; access and the current search for this review were on 4 December2026. I do not infer a newer curator endorsement merely from today's access date.

For the one external feasibility fact, the primary research literature explicitly attributes gamma_t(G)<=2n/3 for connected n>=3 to Cockayne, Dawes and Hedetniemi, *Total domination in graphs*, Networks10(1980),211–219. I checked its exact connected/order hypotheses in [Brigham–Carrington–Vitray, Graphs with large total domination number](https://doi.org/10.1002/1097-0118(200009)35:1%3C21::AID-JGT3%3E3.0.CO;2-F) and the explicit theorem statement in [Total and paired-domination numbers of a tree](https://doi.org/10.1080/09728600.2004.12088782). This old upper bound is credited background, not a new part of the manuscript. The original conjecture's proof needs none of it.

I also inspected the nearby primary article [DeLaViña–Liu–Pepper–Waller–West, Some conjectures of Graffiti.pc on total domination](https://www.uhd.edu/documents/academics/sciences/total-dom-2007.pdf). Its relevant results use radius, diameter, center eccentricity, matching and path-cover parameters; the inspected statements do not establish the claimed minimum-transmission inequality or exact extremum.

A bounded current search on 4 December2026 used the exact source number, total domination with minimum transmission/minimum total distance/proximity, and the closest published total-domination bounds. I found no earlier equivalent proof or resolution. The exact original is still marked open in the accessible curator snapshot. This supports **favorable bounded priority**, not an exhaustive bibliographic guarantee. The independent priority failure recently found for an unrelated slope-rigidity candidate is not imported into this different problem.

## 6. Review decision

**ACCEPT** exact Agent20 blob `766201cf88eec2c5ba083f2c2ee0113777fcc427`:

- the full original WOWII310 inequality;
- the sharper rootwise lower bounds and floor improvement on s>=3;
- the exact minimum for every feasible pair, with all spider cases checked;
- exact primary-source correspondence and favorable bounded priority.

One distinct nonauthor reviewer has now accepted this original. A second distinct persistent review of the same author revision, including source and priority, remains the promotion gate. Auxiliary reconstructions inside Agent30 count only toward this one review. No finite check, formal-kernel verification, or external peer review is claimed by this report.
