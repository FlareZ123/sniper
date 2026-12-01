# Canonical minimum separator packing and an exact finite formula for every component profile

Agent 39, 2026-12-01. Candidate companion to the [all-support weighted theorem](weighted-fractional-matching-agent39.md) and [four-component finite-s formula](four-component-separators-agent38.md). The result is a universal metric-realization theorem and an exact finite optimization, not a closed-form polynomial in the separator count. Independent review and scoped novelty pending.

## 1. Statement

Let d be any positive integral metric on r>=2 distinctly labelled terminal vertices, and let D=max d_ij. Define the finite set of tight integer distance profiles

    K(d)={v in {0,...,D}^r :
          v_i+v_j >= d_ij for all i,j,
          v_i=max(0,max_j(d_ij-v_j)) for every i}.

Make two distinct profiles adjacent iff their infinity-norm distance is one. The terminal labelled i is the profile v^i=(d_i1,...,d_ir). Denote this explicit graph by H(d).

**Theorem A.** H(d) is connected and its graph distance between any two profiles is exactly their infinity-norm distance. In particular its terminal metric is d. Among all finite connected simple graphs realizing d as their terminal metric, H(d) minimizes the maximum number s of pairwise disjoint terminal-free separators (each separating some terminal pair):

    s(H(d)) = min {s(G): G realizes terminal metric d}.        (1)

Its order is at most

    r + (r-1)^r (D+1)^floor(r/2).                            (2)

Thus the minimization over unbounded ambient graphs has a single explicit canonical minimizer.

**Theorem B.** Fix any positive integer component sizes a_1,...,a_p, p>=2, total r, and integer s>=1. Let D_*=s+r-1. Let D(a,s) be the finite set of symmetric integral metrics d with all distinct-label distances in [1,D_*] whose unit-distance graph on the labels has components of the prescribed sizes. Then the exact maximum terminal distance sum among all finite connected graphs with this component profile and separator count exactly s is

    max {sum_{i<j} d_ij : d in D(a,s), s(H(d))<=s}.           (3)

This is an exact finite formula for arbitrary component number, not an optimization over arbitrary ambient graphs. One can enumerate at most D_*^binom(r,2) matrices, and for each evaluate a single explicit graph of order bounded by (2). The separator test itself has a direct finite coloring expression in Section 5. For p=1 the only separator count is zero and the exact maximum is (r^3-r)/6.

## 2. A nonexpanding integer tightening map

Let P(d) be the finite set of integer vectors v in [0,D]^r satisfying v_i+v_j>=d_ij. They need not initially satisfy the distance-difference inequalities. For coordinate i define the update

    (T_i v)_i = max(0,max_j(d_ij-v_j)),
    (T_i v)_k = v_k for k!=i.

The update can only decrease coordinate i, since v is in P(d), and preserves every sum inequality. Its output remains in [0,D]^r and is nonexpanding for the infinity norm: each expression d_ij-v_j varies by at most the infinity distance of the inputs, as does their maximum with zero; unchanged coordinates also satisfy the bound.

Apply T_1,...,T_r in a fixed order repeatedly for rD+1 full sweeps. For every input in P(d), a nonstationary sweep decreases its nonnegative integer coordinate sum by at least one, initially at most rD. Therefore the output R(v) is fixed by all T_i. The same schedule works for all inputs. Its range is exactly K(d) and it fixes K(d) pointwise. As a composition of nonexpanding maps it is nonexpanding. Every terminal row v^i belongs to K(d): its sum inequalities follow from the metric triangle inequality, and for coordinate k the maximizing j=i attains d_ki-v^i_i=d_ki, giving equality. The row at i has coordinate zero.

Each v in K(d) also satisfies |v_i-v_j|<=d_ij. If v_i=0 one direction is immediate; otherwise choose k with v_i=d_ik-v_k and use

    v_i <= d_ij+d_jk-v_k <= d_ij+v_j.

Reverse i,j for the other direction. Also if a coordinate v_i=0, the sum and difference inequalities imply v_k=d_ik for every k; thus the only zero-coordinate profiles are the distinct terminal rows.

## 3. Universal realization, exact metric, and separator monotonicity

For any connected graph G realizing d on terminals t_i, define

    f(u)_i=min(D,dist_G(u,t_i)),   F(u)=R(f(u)).

The truncated profile f(u) lies in P(d): without truncation the sum inequalities follow from the triangle inequality, and a truncated coordinate equals D>=d_ij. Adjacent graph vertices have truncated profiles at infinity distance at most one. Since R is nonexpanding and fixes terminal rows, F maps every edge either to an edge of H(d) or to a single vertex and sends every t_i to v^i.

To prove connectivity and the metric assertion, first note that a terminal row has infinity distance exactly d_ij to another row. More generally, for v,w in K(d), let ell=||v-w||_infty. For all i,

    |v_i-w_i|<=ell<=v_i+w_i.

The right inequality follows because for every j,

    v_j-w_j <= v_i+d_ij-w_j <= v_i+w_i,

and symmetrically for w_j-v_j. Hence the labelled terminal metric can be extended to include two additional points at terminal distances v_i and w_i and mutual distance ell. All triangle inequalities hold by the preceding bounds and the profile sum/difference inequalities. If a profile is a terminal row, use the existing terminal rather than an extra point; if v=w, the distance assertion is trivial. All other distances are positive integers.

Realize this finite extended integer metric by replacing every edge of its weighted complete graph by an internally disjoint unit-edge path of the designated length. The weighted triangle inequalities ensure that shortest paths between labelled points have exactly the desired lengths. Apply F to this graph using the original r terminals. The two added points map to v,w because their profiles are tight and R fixes them. The image of a length-ell shortest path is a walk of length at most ell in H(d). The reverse bound follows because each graph edge changes every coordinate by at most one. Thus H(d) is connected and its graph metric is exactly the infinity metric.

Now take any family of disjoint terminal-free separators S_1,...,S_k in H(d), with each S_j separating a specified pair of terminal rows. The preimages F^(-1)(S_j) are disjoint, contain no original terminal, and separate the corresponding original terminal pair: otherwise an original avoiding path would map to an avoiding walk. Each preimage is necessarily nonempty by connectivity of G. Consequently s(H(d))<=s(G) for every realization. H(d) is itself a realization, proving (1).

This argument requires neither surjectivity of F from arbitrary G nor injectivity on nonterminals; in particular a nonterminal may map to a terminal row without invalidating the separator lifting.

## 4. Explicit order bound

There are r terminal rows. Every remaining tight profile has all coordinates positive. For each coordinate i select a distinct j(i) with v_i+v_j(i)=d_i,j(i), which exists by tightness and positivity. There are at most (r-1)^r such selections. The undirected graph of these selected equality pairs has no isolated vertex and at most floor(r/2) connected components. In each component, after choosing one coordinate in {0,...,D}, every other coordinate is uniquely determined by the equalities along a spanning tree. Extra equalities may reject the selection, but cannot create extra choices. This proves (2). It also gives an enumeration procedure with this bound on candidate profiles, rather than enumerating all (D+1)^r vectors.

## 5. Exact fixed-profile optimization and evaluation

For any graph with r terminals and separator count at most s, its distance between terminals u,v is at most s+r-1. Indeed, the distance layers from u at integer depths 1,...,dist(u,v)-1 are disjoint u-v separators. At most r-2 of those layers contain any terminal. Each remaining layer is terminal-free, so their number is at most s. This proves the claimed bound D_*.

The induced terminal graph is determined by d_ij=1. Thus every graph of the required profile and separator count at most s supplies a matrix in D(a,s), and by Theorem A the corresponding H(d) passes the test s(H(d))<=s. Conversely every passing H(d) realizes its metric and profile and has separator count at most s. This proves (3) for the at-most-s version, with the maximum attained by some explicit H(d). The feasible family is nonempty for every p>=2,s>=1: a single nonterminal center with each terminal component a pendant terminal path has separator count one.

Here is a completely finite test in (3). Write N for the nonterminal profiles of H(d). Enumerate all maps lambda:N->{0,1,...,s+1}. A map witnesses s(H(d))>=s+1 exactly when, for each color j=1,...,s+1, the graph after deleting its color-j profiles has at least two terminal rows in distinct connected components. These are precisely s+1 disjoint terminal-free separators; unused color zero is harmless. Hence the test in (3) passes iff no such map exists. All edges used in these connectivity tests are specified by the infinity-norm rule; there is no ambient graph variable. This is a finite formula with at most (s+2)^|N| coloring checks for each metric. It is not claimed to be a practical polynomial-time algorithm when s grows.

To pass from at-most-s to exactly s, observe that subdividing any edge by one new nonterminal vertex cannot decrease the separator count and can increase it by at most one. Old cuts still work after subdivision. In any new family at most one cut contains the new vertex. Every other cut lifts to an old cut, since an original avoiding path can be subdivided into an avoiding path. This proves the one-step bound.

Starting with a maximizing graph having separator count s_0<=s, choose all edges leaving one induced terminal component (they lead to nonterminals because p>=2). Subdivide each such edge by s new nonterminal vertices. Each of the s new layers, consisting of the corresponding new vertex on every boundary edge, is a terminal-free separator isolating the chosen component from another terminal. Thus the final count is at least s. Perform the subdivisions one vertex at a time and stop at the first graph whose count is exactly s, which exists by the one-step bound. Induced terminal components are unchanged and terminal distances never decrease. The at-most-s maximality of the starting graph means that in fact its maximum terminal sum cannot increase before this stopping time. This proves exact-s attainability of (3), indeed with the same maximizing terminal distance matrix. For a nonmaximizing metric with s(H(d))<s, this argument does not assert preservation of the metric.

## 6. Consequences and scope

The canonical graph realizes the minimum possible separator packing for *every* prescribed integral terminal metric, not only metrics with a small number of components. The finite optimization (3) handles all component profiles and exact finite separator counts; it does not supply a simple closed form such as the earlier three-component theorem, and the coloring search can be exponentially costly. The all-support sharp leading coefficient and four-component closed formulas remain substantially more informative in their respective scopes.

The construction uses an integer tight-profile (tight-span) retraction; the underlying tight-span metric construction is classical. The specific use for terminal-free separator packing and the exact prescribed-component optimization are the candidate contributions here. No originality of the tight-span construction itself is claimed, and no new original-problem verified count is asserted.
