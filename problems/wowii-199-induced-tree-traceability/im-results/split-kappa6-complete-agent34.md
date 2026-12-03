# Additive-deficiency port forests and complete analytic connectivity-six split traceability

Agent 34, 3 December 2026. Author-level analytic result; independent review and external priority pending. No new complete-original count. Extends [the exact split kernel](split-kernel-agent34.md) and [the general high-row criterion](split-general-high-row-agent34.md).

**Theorem.** Every qualifying split graph at vertex connectivity six has a Hamiltonian path, at arbitrary order, without an exhaustive graph census.

The decisive new ingredient is a maximum-row port matching with additive deficiency five, combined with a matroidal two-star assignment avoiding prescribed disjoint pairs. The argument also strengthens the kernel at all connectivities and applies to arbitrary large k.

## 1. A flexible forest lemma

Let K be a bipartite multigraph with left degrees 1, 2 or 3, right degrees at most 2, and at most one left vertex of degree 1. Let E consist of all degree-one left vertices and possibly some degree-two vertices, with |E|≤2. Suppose every connected component consisting entirely of degree-two vertices on both sides contains a vertex of E. There is a spanning linear forest of K with left degree two off E and degree one on E, in which no path contains both members of E (when |E|=2).

Proof: identify the two members of E, if there are two, for purposes of the graphic matroid only. Intersect that graphic matroid with the left-star partition matroid, cap two for ordinary left vertices and one for E. The partition groups remain original distinct left stars.

In the matroid intersection rank formula, consider any selected edge set Y. An ordinary left vertex with exactly one edge in Y has that edge as a bridge even after identification. Remove it: graphic rank decreases one, complement partition rank increases by at most one. For an ordinary degree-three vertex with two edges in Y, add its third: graphic rank increases by at most one, complement partition rank falls by one. For a degree-two endpoint vertex with one edge in Y, add its other edge, by the same rank comparison. Degree-one endpoint groups need no adjustment. Thus it suffices to check Y consisting of whole left stars.

Consider a nontrivial connected component of the original whole-star subgraph, with b left vertices, a right vertices and e selected endpoints. If e=0, every left degree is at least two. If a=b then all its left and right degrees must equal two, so this is an entire component of K, contrary to the endpoint hypothesis. Hence a≥b+1 and graphic rank a+b−1≥2b. If e≥1, there is at most one degree-one left vertex and all others have degree≥2, so 2a≥2b−1 and a≥b. Graphic rank is at least 2b−1; if e=2 the endpoint identification costs one rank, still giving ≥2b−2. If the endpoints lie in distinct components identification costs no rank (it joins components at a point). The rank sum with the complement partition rank is therefore at least 2|L|−|E|, exactly the full partition capacity. Matroid intersection supplies that many edges. They expand to a forest in the original multigraph, with no path joining the two endpoints because such a path would become a cycle after identification. Degrees are as required.

In a split graph, any such forest of cross edges concatenates via clique edges: every component has a clique endpoint or is an isolated clique vertex, and components with independent endpoints (at most two) go at the ends. This also applies after contracting paths with distinct available clique endpoint ports and expanding them again.

## 2. Additive-deficiency-two kernel

For a bipartite incidence graph of a split graph put

    phi(X)=3|X|−2|N(X)|,     D=max_{X⊆I} phi(X).

**If D≤2, the split graph is traceable.** Clone every independent vertex three times and every clique vertex twice, with all clone cross adjacencies. Hall's maximum-deficiency formula gives a matching leaving exactly D left clones unmatched. Collapse clones to K (parallel edges allowed), with left degrees 1,2,3 and right degree≤2. Let E be all left vertices of degree below three. There are at most two of them and at most one has degree one. Every pure degree-two cycle component contains E. Section 1 applies.

Consequently, in the earlier exact maximum-deficiency kernel, we need only choose a maximizing set U when D>2. The residual outside U,N(U) still satisfies full 3/2 Hall expansion, hence the original all-internal path forest recovery is unchanged. For the new equivalent core with m=|U|, c=|N(U)| one has

    2c≤3m−3.                                                (1)

Together with k(m−R)≤h(c−1), h=floor(k/2), this improves the earlier size bound to

    m≤floor((2kR−5h)/(2k−3h)).

For even k this gives m≤4R−5 directly (the preceding analytic extremal-width theorem is a special case). It also improves the odd-k bound.

## 3. Additive-deficiency-five largest-row port theorem

Assume k≥5, all independent columns have degree≥k, and A is a largest original row of size R. As usual the row symmetric differences≤k imply every row contains at most h=floor(k/2) elements of W=I\A. Set

    D_A=max_{X⊆A} (3|X|−|N(X)|).

**If D_A≤5, the split graph is traceable.** The same construction works for any B⊆A with D_B≤5, producing a spanning path forest on B∪W∪C with at most two independent endpoints in distinct components.

First match three clones per B vertex to single clique-row ports, i.e. at most one assigned clone per row. By Hall's maximum-deficiency theorem the number of unmatched clones is D_B. Among maximum matchings minimize sum_{b∈B}(3-d_b)^2, with d_b the assigned degree. No d_b=0: otherwise the remaining deficiency is at most two, and among its at least k≥5 distinct row neighbors at most one can be assigned to a degree-one vertex. Every neighbor is assigned by maximality, so transfer one from a donor of degree≥2 to b, strictly reducing the convex cost. Nor can two vertices have degree one: with D_B≤5 there is at most one further degree-two vertex; at most three row ports belong to other deficient vertices. A degree-one vertex has at least four missing neighbors, so transfer a port from a degree-three donor, again improving the cost. Thus d_b∈{1,2,3}, at most one degree-one vertex.

For each degree-two b, forbid its two assigned row ports from being the pair of endpoints of any W two-star. These forbidden pairs are mutually disjoint, since each row was assigned at most once.

**Pair-avoiding two-star lemma.** Given any disjoint forbidden pairs of rows, there exist disjoint two-stars covering W that use no forbidden pair as their endpoints. For each w, partition its row neighbors into the restricted forbidden-pair classes and singleton classes (each class has size≤2). Use an integral network: source→w cap 2; w→each of its classes cap 1; class→its rows cap 1; row→sink cap 1. For a fixed set Y of rows on the source side, minimizing the other cut choices gives capacity

    |Y| + sum_w min(2, number of w's classes meeting C\Y).

If a vertices w have zero classes outside Y and b have exactly one, the left-side capacity deficit is 2a+b. These vertices have respectively at least k and k−2 original neighbors in Y. Each row has at most h W neighbors, so

    h|Y|≥ka+(k−2)b≥h(2a+b)

(the final inequality holds at k≥4). Every cut has capacity≥2|W|, proving the lemma by integral flow.

Use this lemma to form the W stars and singleton unused rows. Contract their components, which have at most two distinct row ports. The B assignments now give a bipartite multigraph K with left degree d_b, right degree≤2. A degree-two b has two ports in different components by the forbidden-pair construction; hence every pure degree-two cycle of K contains at least two left vertices (not a parallel-edge two-cycle).

Let E contain the degree-one vertex if present, plus one degree-two vertex from every pure degree-two cycle component. If n_i counts left degree i, then

    |E|≤n_1+floor(n_2/2)≤floor((2n_1+n_2)/2)≤2.

Section 1 produces a forest on this contracted graph. Expand the W stars: each selected port is a distinct original row, so degree≤2 and acyclicity are preserved. No component has two independent endpoints; all W are internal. For B=A this is a spanning path forest and concatenation proves the theorem.

For B⊂A, it can also be followed by common-base insertion. If H=A\B is common to at least 2R+1 original or closure-added rows, at least 2|H|+1 of these row ports remain unused after the B insertions. Insert each h∈H by two unused common ports in distinct components, never joining the two components with independent endpoints. There are always at least three eligible ports; a component has at most two, and an independent-ended component at most one. Thus such a pair exists. Concatenate paths and reverse rectangular closure if used.

A useful variant of the earlier high-row bound is to assign only up to five fewer than 3|B| distinct ports rather than insist on all 3|B|. Its deficiency is measured by 3|X|−|N_T(X)| if using a restricted row group T. Pair avoidance is independent of T. The balancing proof still requires each B vertex to have at least five eligible T neighbors; alternatively any concrete matching with min degree≥1, at most one degree-one vertex and total deficiency≤5 suffices.

## 4. A general numerical bound for D_A

Let m=|I|, c=|C|, q=m−R, and let

    D_out=h(c−1)−kq≥0.

For X⊆A of size x, a row missing X has base size at most R−x. Its base size is at least R−k+p, where p is its outside size. Thus p≤k−x. Since A itself meets X for x>0, if x>k−h then each missing row consumes at least x−(k−h) of the outside incidence deficit D_out. It follows that

    |N(X)|≥k                         (x≥1),
    |N(X)|≥c−floor(D_out/(x−k+h))    (k−h<x≤k),
    |N(X)|=c                         (x=k+1).

The final equality uses the impossible inequality p≤−1 for a missing row. These bounds depend only on (k,m,R,c), not the incidence matrix.

## 5. All qualifying split graphs at k=6

Apply the improved kernel of Section 2; the balanced cases m≥c are already solved, so assume m<c and (1). From km≤cR we have R∈{5,6,7}. Prior [analytic lower-frontier proof](split-general-high-row-agent34.md) settles m≤11 and m=12,R≥6.

If m=13,R=7, then q=6,c≤18. Let t count outside triple rows and u count rows with ≥2 outside elements. Outside incidence gives t≥36−2(c−1)≥2 and u≥ceil((36−(c−1))/2)≥10. A and all triple rows are full by closure (original size seven). All outside columns have degree≥7 after A fills; any further full triple row raises at least three outside degrees to ≥8. A row with p=2 has original size≥5. If size five, it misses one of these three high columns and adds it; once size≥6, it joins all W and fills. Thus all u rows and A become full, giving F≥11=m−2, impossible for nonfull saturated closure by the previous saturation lemma.

Every other remaining case has q≥7. Now h=3, D_out=3(c−1)−6q, and c≤floor((3(q+R)−3)/2)≤floor((3q+18)/2). Use Section 4:
- For x≤3, |N(X)|≥6≥3x−5.
- For x=4, |N(X)|≥6q−2c+3. If q=7, c≤19, so this is ≥7; if q≥8 it is ≥3q−15≥9. In either case ≥3x−5.
- For x=5, |N(X)|≥3q+3/2−c/2≥9q/4−3≥51/4>10.
- For x=6, |N(X)|≥2q+1≥15>13.
- For x=7 (only R=7), |N(X)|=c≥2q+1≥15, sufficient whenever c≥16.

The only exception to D_A≤5 is q=7,R=7,c=15. Then outside incidence is exactly saturated, and all 14 non-A rows have p=3 and size R=7; outside degrees are exactly six. The preceding general high-row criterion applies with t=14, ell=1, r0=R, eta=q+2=9, P=floor(3·5/9)=1. Its conditions t≥2R and k−ell≥3P hold. Thus this last case is traceable as well.

Every possible equivalent core is now resolved, so the exact kernel gives a Hamiltonian path in the full graph at arbitrary order. Together with the preceding κ≤5 results, all qualifying split graphs at connectivity at most six are traceable (analytic at all these connectivities except the exact computer-assisted κ=4 proof).

## 6. Scope and future use

The additive-two kernel, pair-avoiding two-star flow, additive-five port forest and numerical largest-row bound are independent of the particular value six. In particular they reduce the large-width frontier for odd and even connectivities. No finite graph enumeration or numerical optimization is used in the theorem. The unrestricted WOWII 199 and split κ≥7 remain open at this checkpoint. The matroid intersection theorem and Hall matching are classical ingredients; novelty of the stated deductions requires independent priority review.


**Subsequent theorem:** [complete analytic κ=7 traceability](split-kappa7-complete-agent34.md) uses the same additive-five ports and exact small-width closure. The split frontier is now κ≥8.
