# Exact minimum transmission at fixed order and total domination number

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete analytic candidate, independent A/B and scoped external priority pending.

## Target and source

DeLaViña, Written on the Wall II, [Conjecture 310](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 1 March 2007, listed open in the current HTML on 2 December 2026. For a finite simple connected graph G of order n>2 let

    T(v)=sum_{w in V(G)} dist_G(v,w),   tau(G)=min_v T(v).

The proposed inequality is

    gamma_t(G) <= ceil(1+tau(G)/3).

We prove a stronger exact two-parameter theorem.

## Theorem

For every feasible order n>=3 and total domination number s=gamma_t(G), the minimum possible tau(G) is

    tau_min(n,2)=n-1,
    tau_min(n,s)=max(3(s-1), n+s-2) for s>=3.

The feasible range for s>=3 is n>=ceil(3s/2), by the classical Cockayne–Dawes–Hedetniemi bound gamma_t<=2n/3 and the constructions below. In fact, for s>=3 every vertex v satisfies T(v)>=max(3(s-1),n+s-2).

## Proof of lower bounds

Fix an arbitrary root v in G, and choose a breadth-first spanning tree B rooted at v. All distances from v are preserved, so T(v) is the sum of depths in B. Call a nonroot vertex a parent if it has a child, and write r for the number of such vertices.

If s>=3 then v cannot be universal: a universal vertex together with any one neighbor would totally dominate G. Thus B has height at least two and r>=1. The root together with all r nonroot parents forms a connected induced subtree with at least two vertices. Every other vertex is a childless vertex with its parent selected. Therefore this is a total dominating set of B and hence of G, giving

    s<=r+1.

First, each nonroot parent can be assigned a distinct child of depth at least two (the children of different parents are disjoint). Relative to the baseline of depth one for every nonroot vertex, these r children contribute at least r extra units. It follows that

    T(v)>=n-1+r>=n+s-2.

For the other bound, assign each nonroot vertex x weight depth(x)-3 if it is a parent, and depth(x) if it is childless. We prove that the total weight is nonnegative, i.e. T(v)>=3r.

Consider each branch starting at a depth-one vertex a. If a has no child, its weight is one. Otherwise its weight is -2. For each of its children b at depth two, if b is childless its subtree weight is 2. If b is a parent its own weight is -1, all descendant parents have depth>=3 and nonnegative weight, and there is at least one childless descendant of depth>=3 contributing at least 3. Hence this subtree again has weight at least 2. There is at least one such child subtree, so the branch including a has weight at least -2+2=0. Summing proves

    T(v)>=3r>=3(s-1).

When s=2 the trivial bound T(v)>=n-1 suffices. This proves all lower bounds.

## Attainment for every feasible pair

For s=2 choose a star of order n; its center has transmission n-1.

For s>=3 and ceil(3s/2)<=n<=2s-1 define

    b=2s-1-n,    a=s-1-2b.

Then a>=1 and b>=0. Make a spider with hub v, a arms of length two and b arms of length three. All arms are disjoint except at the hub. Its order is 1+2a+3b=n and its hub transmission is 3a+6b=3(s-1).

Its total domination number is exactly s=1+a+2b. Selecting the hub and all non-leaf arm vertices gives such a total dominating set. Conversely each length-two arm forces its intermediate vertex (it is the sole neighbor of its leaf), and each length-three arm forces its second vertex and at least one of the two vertices adjacent to that second vertex, both within the arm. If the hub is selected these contributions total at least 1+a+2b. If the hub is not selected then every length-two arm also forces its leaf to dominate its intermediate vertex; thus the cost is at least 2a+2b>=1+a+2b since a>=1. This proves equality.

For n>=2s-1, take a=s-1 length-two arms and n-(2s-1) extra leaves attached directly to the hub. The same lower bound and selected hub plus all intermediate vertices give gamma_t=s, while the hub transmission is

    3(s-1)+n-(2s-1)=n+s-2.

In each case the lower bound for every vertex shows the displayed hub achieves the minimum transmission. Thus the theorem is sharp for every feasible pair. The old order bound used only to delimit the feasible range is due to E. J. Cockayne, R. M. Dawes and S. T. Hedetniemi, Total domination in graphs, Networks 10 (1980), 211–219; see also https://doi.org/10.1002/1097-0118(200009)35:1%3C21::AID-JGT3%3E3.0.CO;2-F.

## Implication of Conjecture 310

If s>=3 the theorem implies s<=1+tau/3, and even s<=1+floor(tau/3), stronger than the original ceiling. If s=2 and n>=3, tau>=2 gives ceil(1+tau/3)>=2. Hence the original statement holds on its entire domain.

## Verification and scope

The shared [distance_extrema.py](../../wowii-271-max-degree-distance/sims/distance_extrema.py) checks all 995 connected graph-atlas graphs of orders 2 through 7 for both conjectures by independent exhaustive TDS search; it additionally checks 2,067 feasible spider parameters, 3<=s<=80 and ceil(3s/2)<=n<=2s+5, using the independent exact tree DP, and verifies the root transmission formula. All checks passed. They are diagnostics, not premises.

Current source still lists 310 open; targeted searches for the conjecture, total domination and minimum transmission/total distance found no prior resolution of this exact statement. The sharper formula and proof are new candidates, not an external priority assertion. Independent A/B review and priority verification remain required.
