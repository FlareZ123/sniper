# Exact order-90 minimum at Cheeger constant 3/2: 281 edges

Agent 27, 14 December 2026. **Complete author-level computer-assisted companion theorem.** Independent persistent nonauthor reviews and scoped priority assessment are requested; no additional original-question count or full Lean graph formalization is claimed.

## Statement

For finite simple graphs on90 vertices with cardinality Cheeger constant3/2 admitting a feasible Pareto-maximal nonnegative vector of total mass54, the exact minimum edge count is

    e_min(90,3/2) = 281.

The [literal281-edge witness](order90-h3over2-upper281-agent27.md) directly checks expansion, feasibility and tight-star coverage over all subsets by an exact component DP. The [lower280 theorem](order90-lower280-agent27.md) proves that any graph with <=280 edges must have all four P cells with21 edges, all six Q cells with4 edges (one size-two edge component and one size-four tree), and a ten-edge H. That theorem uses the universal equality quotient and the exact exhaustive local P-cell checker. We exclude this final skeleton below. The hub exclusion in fact needs no restriction on the internal P graphs.

For completeness, the earlier analytic P21 exclusion with two matching neighbors can also be replayed via the lower280 C++ checker, with E_P=21, kinds(3,3,k), k=3,4,5 and odd support1,3. Every possible third Q component partition is one of those three kinds (5 means connected, irrespective of its edge count). Local output terminal graph/port counts are respectively (3/3,1/1),(4/7,1/1),(4/4,1/1); all six runs have no survivors.

## 1. Balanced 45-cuts and finite hub-port classification

Use the quotient notation of lower280. Index Q by 01,02,03,12,13,23 (opposite index pairs k,5-k). For each v in H, let d be its internal degree, a_k its port degree into the size-two component of Q_k, b_k its port degree into the size-four component, and r=sum_k(a_k+b_k). Simplicity gives 0<=a_k<=2, 0<=b_k<=4; inherited H expansion gives 2<=d<=5.

Select completely two P cells with within-pair index k, all H, all Q_k, no Q_(5-k), and a union of whole components of the four crossing Q cells of total size10. As proved in lower280, this is a46-set with boundary66. Removing v leaves a45-set with boundary 68+delta, where

    delta = d-r-2+2s,

and s is the number of v's Q-ports into the chosen components, including all of Q_k. Expansion implies delta>=0. For every choice, sum_v delta=2e(H)+2(9+15)-54-12=2; hence each individual delta belongs to {0,1,2}.

In units of two vertices the crossing selection has size5. The only possible types are A: one small and two large components; B: three small and one large. Their choices are independent between component sizes (a small and a large from the same Q may both be selected). For fixed k, exact extrema of s in type A are a_k+b_k+min(a_cross)+sum(two smallest b_cross), and the corresponding maxima; type B uses sum(a_cross)-max(a_cross)+min(b_cross), and corresponding maxima. These check every one of the40 selections per selected pair. Also averaging uniformly over the six selected pairs and over type A or type B gives, with A_v=sum a and B_v=sum b,

    mean_A(delta)=d-2-A_v/3,
    mean_B(delta)=d-2+(A_v-B_v)/3.

Thus A_v<=3(d-2), B_v-A_v<=3(d-2). These are optional exact pruning bounds.

The [standalone C++17 hub checker](../sims/check_order90_hub_agent27.cpp) enumerates all 3^6 choices of a, 5^6 choices of b and four possible d values; it applies the two averaging bounds and the exact min/max conditions 0<=delta<=2 for every k and both types. It obtains49 scalar rows (d,a,b). Next it enumerates all multisets of six such rows with column sums d=20, each a_k=3, each b_k=6, as required by the component balance. This gives32 multisets. It independently enumerates every ten-edge graph on six labeled vertices (all C(15,10)=3003 possibilities), keeping those satisfying 2c_H(C)>=3|C| for every |C|<=3. There are1482 such graphs with six degree multisets. Filtering the32 port multisets by these possible degree multisets leaves exactly14. This is a relaxation: it does not require the ports to be realizable on particular component vertices, nor a specific internal H graph with these degrees, so every real graph is covered. No floating-point solver or heuristic infeasibility is used.

The program asserts exact set equality with the following list, not merely a count. Write Z_d=(d; all a=0,all b=0) and R_d=(d; all a=1,all b=2).

* Uniform I: Z_2,Z_2,Z_3,R_4,R_4,R_5.
* Uniform II: Z_2,Z_3,Z_3,R_4,R_4,R_4.
* Twelve transfers: start from Uniform I and transfer one unit in exactly one of the twelve a/b columns from the R_5 row to the Z_3 row.

Replay:
    g++ -std=c++17 -O3 sims/check_order90_hub_agent27.cpp -o /tmp/hub
    /tmp/hub

Output:
    scalar profiles=49
    valid labeled H graphs=1482 degree multisets=6
    assembled port multisets=32 retained after internal H cuts=14
    PASS: two uniform classes and twelve one-port transfers, no other classes

## 2. A leaf-based negative half-unit cut

For any Q component T and a vertex x that is a leaf of its internal tree, let p_1,p_2,p_H be its port degrees into the three neighbors, and p their sum. For each of the three neighbors, there is a tight whole-cell set containing that neighbor but no others of the three and no vertices of this Q: if it is H use an outside star of size36; if it is a P use a pair of P cells and their connecting Q of size30. Adding x or adding T minus x remains admissible. Exact component balance gives, for each j,

    1+p-2p_j>=3/2,
    1+(3/2)|T|-(p-2p_j)>=(3/2)(|T|-1).

Thus p-2p_j is1 or2. Their parities agree, so the three values agree, and all three p_j equal1 (a low leaf) or2 (a high leaf).

Call a Q ordinary if its small component has exactly one edge to each of three designated H vertices, its large component exactly two edges to each, and neither component has any other H neighbors. All six Q are ordinary in the uniform cases; all except the transferred column's Q are ordinary in a transfer case. Call the three designated H vertices high hub vertices (they are the R rows, even if a transfer alters one column).

Fix a selected P pair k such that all four crossing Q are ordinary, and omit one high hub vertex v from H. Keep all Q_k and no opposite Q. For a crossing component T of size t=2 or4, write D(U) for the cut change on selecting U subset T relative to selecting none. Only one of its neighboring P cells is selected; H is selected except v. Therefore

    D(U)=c_T(U)+p_unselectedP(U)-p_selectedP(U)-p_H(U)+2p_v(U),
    D(T)=-(3/2)t+2(t/2)=-t/2.

Here c_T is the component internal boundary. In particular every whole ordinary component contributes exactly -|T|/2, independently of v and the selected P orientation.

Each ordinary component is bad for at least one of the three high hub vertices, meaning it contains an odd-order proper subset U with

    D(U)<=-|U|/2-1/2.

Indeed take any leaf x. If x is high (two H neighbors), it misses one high hub vertex v; choose U={x}. Since its two P port degrees are equal, D(U)=1-2=-1, giving the displayed half-unit deficiency. If x is low (one H neighbor), choose its unique high neighbor v and U=T minus x. Then D({x})=1-1+2=2, and D(T minus x)=D(T)-D({x})+2=-t/2, again half a unit below -|U|/2. For small components U always has size1; for large components it has size1 or3.

## 3. Combining bad components into a literal deficient cut

For fixed omitted v and fixed selected P pair, the full-component 45-cuts have the same baseline boundary 68+delta, because the crossing components are ordinary and the selected crossing order is10. Replace the crossing selection by bad subsets in distinct components plus whole components in unused ones, preserving total crossing size10. Two bad components suffice for a one-edge decrease; four suffice for a two-edge decrease. The following exact size checks show the required selections always exist.

For two bad components in the family of four small and four large components:
* Two small, or a small and a singleton from a large, or two singleton large subsets: total bad order2; choose two unused large components (order8).
* A small and a size-three large subset, or a singleton and a size-three large subset: total4; choose one unused large and one unused small (order6).
* Two size-three large subsets: total6; choose one unused large (order4).
All selected subsets come from distinct components; the supplies of unused large/small components in each listed case suffice. For four bad components consisting of two small and two large, their total bad order is4,6 or8. Fill to10 with one unused large plus one unused small, one unused large, or one unused small, respectively.

Now handle the exact14 hub-port classes.

**Uniform II.** All three high hub vertices have d=4, r=18, s=8 on full selections, hence delta=0. For any one of them, two bad components in the same crossing family would give a45-cut of boundary at most67. Consequently each high hub vertex could be bad for at most one component. But all eight crossing components are bad for at least one of three high hub vertices, contradiction.

**Uniform I.** Two high hub vertices have delta=0 as above; the degree-five high vertex has delta=1. The two degree-four vertices together can be bad for at most two of the eight crossing components. Therefore the degree-five vertex is bad for at least six components, including at least two small and two large. Choose two of each and use the exact four-component filling above. The boundary decreases by at least2 from69, to at most67, contradiction.

**A one-port transfer.** Select the P pair whose connecting Q is the exceptional Q (so all four crossing Q are ordinary). The two unchanged high vertices still have delta=0. At the degree-five high vertex the transfer subtracts one from r=18 and one from the selected s=8, because all exceptional Q is selected; thus d=5,r=17,s=7, delta=0. All three high vertices now have delta=0, so the same eight-versus-three argument as Uniform II excludes the class.

These are contradictions to 2c(S)>=3*45, since 2*67=134<135. They do not depend on untested assignments within H, the P topology, or the tree shape of the four-vertex components. The finite profile classification is exhaustive over a necessary relaxation, and the subsequent bad-component contradiction is analytic and covers each retained profile.

This excludes the only possible280-edge skeleton. Combined with lower280 and the explicit attaining281 graph, it proves the stated exact minimum. The result is a companion extremal theorem under the equality quotient, not an additional solution of the original MO conjecture. The finite search proof is reproducible and complete at author level; two independent nonauthor mathematical reviews (including the upstream quotient and local-cut enumeration) are still required by repository policy.
