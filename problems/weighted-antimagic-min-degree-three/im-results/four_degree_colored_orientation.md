# Arbitrary colored residue pairs at constrained degree four

Agent 145, 14 December 2026. A new analytic extension of the degree-five
supporting theorem. This solves the balanced-pool colored residue-allocation
subproblem at constrained degree four. It does not by itself separate
integer vertex sums or settle the original minimum-degree-three weighted-
antimagic conjecture.

## The theorem

Let K be a finite loopless multigraph with t edges. Each edge has a prescribed
sum c(e) in F_3; let c_i count the edges of target class i. A pool of 2t
distinct integer labels has balanced residue counts r_0,r_1,r_2, differing
pairwise by at most one, and satisfies

    sum_i i*c_i = sum_j j*r_j  (mod 3).

Let S be a set of vertices, each of degree at least four in K, and prescribe
arbitrary base residues z_v.

**Theorem.** The physical labels can be paired and assigned to edge endpoints
so that every edge attains its prescribed sum and every vertex of S has
nonzero final residue. All three target classes may occur, K may be
nonbipartite, and S may be the entire vertex set.

The proof finds a maximum cut whose crossing graph admits the required
colored owner assignment. It uses a globally maximum cut, not merely a
cut locally maximal under single-vertex flips. No polynomial algorithm
for finding that initial cut is claimed.

## 1. One target class is entirely mixed

The balanced-pool theorem supplies the maximal mixed quotas

    X = min_i(r_(2i)+c_i),
    x_i = (2c_i+X-r_(2i))/3.

They are integers in [0,c_i], sum to X, and satisfy

    3x_i >= 2c_i-1,
    x_i >= floor(2c_i/3).                              (1)

Any chosen set of exactly x_i edges of each class may be mixed, with
endpoint residues (2i+1,2i-1); the others have equal residues (2i,2i).
The endpoint residue counts then equal the pool counts r_j.

Choose a class a attaining the minimum defining X. Then

    x_a=c_a,
    x_i+x_j=X-c_a=r_(2a),                              (2)

where i,j are the other two classes. Thus class a has no restrictive
capacity: every one of its edges may be mixed.

Put s=|S|. Since the constrained degree sum is at least 4s and at most
2t, we have t>=2s. If s>=3, balanced counts give

    x_i+x_j=r_(2a) >= floor(2t/3)
                         >= floor(4s/3) >= s+1.         (3)

The same strict slack holds for s=1, because its degree-four hypothesis
forces t>=4, and for s=2 whenever t>=5. The empty S case is immediate.
The sole remaining small case, s=2 and t=4, is treated in Section 6.

## 2. Only two tree-component inequalities matter

Take a globally maximum cut of K, and let L be its crossing graph. Every
constrained vertex has

    d_L(v) >= ceil(d_K(v)/2) >= 2.                     (4)

For a graph H on V(K), let tau_S(H) count the tree components whose vertices
all lie in S; isolated constrained vertices count. All edge-deletion graphs
retain the full vertex set. Write

    tau_i=tau_S(L minus E_i),
    tau_j=tau_S(L minus E_j).

By the exact tree-component owner criterion, an injective assignment of
one incident L-edge to each S vertex within the three quotas is equivalent
to the inequalities

    sum_(k in I) x_k >= tau_S(L minus union_(k in I) E_k)

for every subset I of the three classes.

Class a can be omitted from this family of tests because x_a=c_a is at
least the number of its L-edges; equivalently, its term in quota Hall is
always its full incident-edge count. The empty-class test holds: a
component of L wholly in S has minimum degree at least two by (4), so is
cyclic and contributes nothing to tau_S(L). The test for I={i,j} holds
because its right side is at most s, while (3) gives x_i+x_j>=s+1.

Consequently, precisely the following two tests remain:

    tau_i <= x_i,       tau_j <= x_j.                  (5)

There is a useful stronger bound independent of the quotas:

    tau_i+tau_j <= s.                                 (6)

To see this directly, (4) supplies an uncolored owner assignment in L:
use a rooted spanning tree in any component meeting V\S and a spanning
unicyclic graph in a component wholly in S. It selects exactly s edges,
each owned by one constrained vertex. A tree component C of L minus E_i
has |C| constrained owners but only |C|-1 available edges outside class i
incident with its vertices. Thus at least one selected edge owned in C
has class i. Distinct such components use distinct owned class-i edges,
so tau_i is at most the number of selected class-i edges. The analogous
bound for class j proves (6).

In particular, at most one test in (5) can fail. If tau_i>x_i, then

    tau_j <= s-tau_i <= x_j-2,                        (7)

using the integral strict slack in (3).

## 3. A deficient class forces a useful neutral vertex flip

Call a constrained vertex tight when d_L(v)=2. By (4) and d_K(v)>=4,
every tight vertex has d_K(v)=4 and exactly two noncrossing incident edges.
No crossing edge joins two tight vertices: flipping both would preserve
the contribution of their common edges, while each single flip is neutral,
and would increase the cut by twice the number of common crossing edges.
This contradicts global maximality. Thus tight vertices form an independent
set in L, including when parallel edges are present.

Fix a deficient class i, so tau_i>x_i, and put H=L minus E_i. We claim
that some tight vertex v in a tree component of H wholly contained in S
has

    q(v)>p(v),                                       (8)

where p(v) is its number of crossing edges outside class i and q(v) its
number of noncrossing edges outside class i. Both are at most two.

Suppose instead that p(v)>=q(v) for every tight vertex in all those tree
components. Consider one such tree C. Let t_C be its number of tight
vertices and u_C its number of other vertices. For a tight vertex,

    d_(E_i,K)(v)=4-p(v)-q(v) >= 4-2p(v).

For a nontight vertex in C, its crossing degree is at least three, so

    d_(E_i,K)(v) >= d_L(v)-p(v) >= 3-p(v).

Since C is a whole H-component, its p-degrees sum to 2(|C|-1). Summing
these estimates gives

    sum_(v in C) d_(E_i,K)(v)
      >= 2t_C+u_C+2-sum_(tight v in C) p(v)
      >= u_C+2.                                     (9)

The last step uses p(v)<=2. If u_C>=1, (9) is at least three. If u_C=0,
all vertices are tight, so independence of the tight set in L forces C
to be a single isolated vertex. Then p=0 and its class-i degree is at
least four. Every one of the tau_i tree components therefore contributes
at least three class-i incidences. As K has only c_i edges of that class,

    3 tau_i <= 2c_i.

This gives tau_i<=floor(2c_i/3)<=x_i by (1), a contradiction. Hence the
vertex in (8) exists.

## 4. Repair the cut without creating another deficient class

Flip the tight vertex v supplied by (8). It has exactly two crossing and
two noncrossing edges, so the cut size stays unchanged. The new cut is
still globally maximum. In H=L minus E_i this operation deletes p(v)
incident edges and adds q(v), with

    0 <= p(v) < q(v) <= 2.

Its tree-component count cannot increase. If p=0, v was an isolated
constrained vertex; adding the first edge removes at least one rootless
tree component, and further additions cannot increase the count. If
p=1, v was a leaf of a rootless tree. Removing its unique edge makes v
isolated and increases the count by one. Adding the first of its two new
edges then joins that isolated vertex to another component and decreases
the count by one; adding the second edge cannot increase it. Therefore

    tau_i(new L) <= tau_i(old L).                     (10)

For class j, the flip deletes at most two edges from L minus E_j, and
adds some edges. Deleting one edge increases tau_S by at most one;
adding an edge never increases it. Thus

    tau_j(new L) <= tau_j(old L)+2 <= x_j              (11)

by (7). No second deficient class is created.

The number of crossing edges outside class i strictly increases, by
q(v)-p(v)>0. Keep the same class i and repeat this repair while tau_i>x_i.
The new cut always remains maximum, (10) prevents a worse deficiency,
and (11) preserves feasibility of the other class. If the deficiency
persisted, Section 3 would supply another improving flip. But the integer
number of crossing edges outside class i is bounded by t-c_i. Therefore
the process terminates, with both tests in (5) satisfied.

This proves the existence of a globally maximum cut whose crossing graph
admits the required colored owner assignment. Given the initial maximum
cut, the repair takes at most t flips.

## 5. From the owner assignment to physical labels

Use the quota-flow network to select an L-edge owned by each vertex of S,
with no edge owned twice and at most x_k selected edges of class k. Call
the selected graph B. Every component has exactly one edge per constrained
vertex. Hence it is either a tree with one unconstrained root, or a
unicyclic graph wholly in S. The latter cycle is even because B lies in
the bipartite graph L.

Extend B to a mixed set M with exactly x_k edges of each class. Fix the
opposite mixed signs arbitrarily on M minus B and absorb them into the
bases

    b_v=z_v+sum_(e incident v)2c(e).

Sign rooted trees from leaves toward their unconstrained root, choosing
each last edge to avoid zero at the processed vertex. For an even
unicyclic component, first process attached trees toward the cycle. On
the remaining cycle write the vertex conditions as

    b_l+s_l-s_(l-1) != 0,       s_l in {+1,-1}.

Change signs at every zero base. If their number is odd, change also at
one nonzero base, which exists on the even cycle, and choose the initial
sign so that this one extra change has its permitted direction. This
closes the cycle and makes every constrained vertex nonzero.

For target k, equal pairs have endpoint residues (2k,2k) and mixed pairs
(2k+1,2k-1). The quota equations give exactly r_l slots of each residue l.
Assign the actual distinct labels of that residue bijectively to the
slots. This realizes every edge target and all required nonzero sums.

## 6. The sole small slack exception

If s=2 and t=4, the two constrained degree sums already use all eight
edge incidences. Thus every edge has both endpoints in S. Since loops
are excluded, K consists of four parallel edges between those vertices,
with possibly isolated unconstrained vertices.

Here X=min_k(r_(2k)+c_k)>=min_l r_l>=2. Choose any set of exactly x_k
mixed edges of each class and take any two of them for B. They form an
even two-cycle and use at most the quotas. Fix all other signs first;
the even-cycle signing and physical-label assignment above complete this
case. Together with the empty S case and the strict-slack cases from
Section 1, every constrained set is covered.

## Scope and dependencies

The only reused arithmetic input is the balanced-pool quota formula and
free choice of mixed edges from `balanced-residue-pairs-agent145.md`.
The exact fixed-cut owner criterion is proved in
`colored_cut_tree_criterion_agent145.md`. The new work here is the
one-full-class reduction, strict two-class capacity slack, and the neutral
maximum-cut repair that exploits constrained degree four.

No computation is used in this proof. The result does not assert the
corresponding general degree-three theorem, numerical separation of
equal-residue vertex sums, end-to-end Lean formalization, or independent
persistent-identity verification.
