# Exact minimum of seven arcs for graph LLT nonunimodality

Agent 71, 2026-12-11. Author proof and exact executable finite certificate; independent companion review pending. This strengthens the already internally verified disproof of Alexandersson–Sulzgruber Conjecture 7.13, not a new original-problem count.

## Theorem

For every finite simple oriented graph G (at most one arc per unordered vertex pair) with at most six arcs, and every composition alpha of its vertex count, the normalized coefficient c_alpha^G(q) in the QSym power-sum expansion of the omega transform at q+1 is unimodal, including the zero polynomial. No connectedness, acyclicity, or bound on isolated vertices is assumed.

Consequently the minimum possible number of arcs in a counterexample is exactly seven, even when restricted to oriented trees. The upper bound is the explicit eight-vertex tree in [seven-arcs-and-tree-agent71.md](seven-arcs-and-tree-agent71.md); its composition (2,1,1,1,3) has coefficient q^3(48+24q+36q^2+24q^3+6q^4).

## 1. Reduction to four sparse cases

Use the selected-arc/ordered-partition formula in the original [path-package manuscript](path-package-counterexample-agent71.md), from the paper's Theorem 5.6 and Lemma 4.4. A valid pair is an ordered partition of the specified sizes and an arc subset, acyclic, with no selected backward arc and a unique minimal vertex in each fiber (equivalently a unique source in each selected internal DAG). Let m be the number of arcs, k the number of parts, n the number of vertices, r=n-k, d=m-r, and a_j=[q^(r+j)]c. There are no terms below r. For r>m the polynomial is zero.

The [surplus bound](seven-arcs-and-tree-agent71.md) proves by double-counting deletion/extension pairs
(j+1)a_(j+1) <= (d-j)a_j.
Thus d<=3 implies unimodality, while d=4,5 implies nonincrease from a_2 onward. For these latter two cases the only possible obstruction is simultaneously a_0>a_1 and a_1<a_2.

If r=0 all parts are singletons and c(q)=sum_pi (1+q)^(f(pi)), with f the number of forward arcs in the vertex ordering pi. Reversal pairs f with m-f. For m<=6, the binomial coefficient sequence of every pair t^f+t^(m-f) at t=1+q has the following common monotonicity brackets (include trailing zeroes):
- m=0,1: nonincrease from degree 0;
- m=2: nonincrease from degree 1, nondecrease through degree 1;
- m=3: nondecrease through degree 1, nonincrease from degree 1;
- m=4,5: nondecrease through degree 1, nonincrease from degree 2;
- m=6: nondecrease through degree 2, nonincrease from degree 3.
These follow directly by f=0,...,floor(m/2); a sum retains the common bracket and is unimodal, since the two possible peak positions are adjacent. The empty graph case is immediate.

It remains only to prove a_1>=a_0 or a_1>=a_2 in these four cases, specified by arc count and ordered sequence of non-singleton part sizes:
- m=5, shape (2);
- m=6, shape (2);
- m=6, shape (3);
- m=6, shape (2,2).

## 2. Unbounded isolate reduction and the probability matrices

Delete every isolated vertex; call the resulting oriented core H, with n0 vertices and the same m arcs. No isolate can belong to a non-singleton block in a valid pair, since a rooted DAG on at least two vertices has a spanning outward arborescence. There are at most 2m core vertices.

Fix the ordered shape s=(s_1,...,s_h) of the non-singleton blocks. Put M=n-sum(s), b=n0-sum(s). The composition is determined by the nonnegative gap vector g=(g_0,...,g_h) summing to M, counting singleton parts before, between and after these blocks. M>=b, with no upper bound. Choose the ordered non-singleton vertex sets in the core. For shape (2), they are arc endpoints; for (3), a triple with an internal directed two-edge outward tree; for (2,2), ordered disjoint arc endpoints. These choices exhaust every valid pair. For each, enumerate every acyclic uniquely sourced internal arc subset on each non-singleton block, with total r+shift arcs. Here shift is 0 or 1. For a_j with j<=2, also choose a subset X of exactly j-shift crossing arcs (arcs not within a chosen non-singleton block). All choices are without multiplicity; each valid arc subset and special block assignment appears once. Crossing arcs may not go backward, and this condition suffices for global acyclicity because internal selections are acyclic.

There are M! orders of the remaining vertices in singleton positions. For a particular choice of internal and crossing arcs, let p_X be the probability over a uniformly random such order that the crossing arcs all go forward. Normalize a_j by 24/M!. We construct an integer symmetric (h+1)-by-(h+1) matrix for each crossing choice such that, for M>=2,
24 p_X = sum_(i,l) g_i(g_l-[i=l]) P_X(i,l) / (M(M-1)).
This is a two-slot sampling formula, not a numerical approximation.

Number the special blocks 0,...,h-1, and gaps 0,...,h. An arc from special block a to singleton x constrains x's gap to be >=a+1; the reverse direction constrains it to <=a. Intersect all these constraints for each marked singleton. Special-to-special arcs are deterministic; a backward one gives a zero matrix. The other arcs are between singleton vertices. There are at most two crossing arcs in total. The following cases are exhaustive.
1. No marked singleton: all singleton-to-singleton arcs are handled by uniform relative order of their at most four distinct endpoints. Their joint success probability is a multiple of 1/24; take a constant matrix with this probability times 24.
2. One marked singleton: if a singleton-to-singleton arc touches it, mark that arc's other endpoint too, with all gaps allowed, and use case 3. Otherwise relative orders of the unmarked arc endpoints are independent of the marked vertex's slot, and have the probability from case 1. Given the gaps i,l of two distinct sampled slots, the marked vertex goes in either slot with probability 1/2. Multiply this acceptance probability by the unmarked-order probability. This gives integer entries, since the latter probability is 1 or 1/2.
3. Two marked singletons: assign them to the two sampled slots in either order with probability 1/2. They must meet their permitted gap sets. If a singleton-to-singleton arc is also present, it joins the two marks (one original marking arc and one such arc); different gaps determine its order, while equal gaps give independent probability 1/2 for the required relative slot order. All resulting entries are integers after scaling by 24.

For M=1 the same matrices give the exact probabilities by the diagonal entry corresponding to the sole occupied gap (two actual marked vertices or a singleton-to-singleton arc cannot occur). For M=0 the matrices are constant, since there are no singleton vertices at all in a nonempty choice. Any diagonal entry then gives the normalized coefficient. If no special block choice exists, every matrix is zero. These observations also justify the treatment of very small M below.

Let A_j be the sum of these matrices over the choices contributing to a_j. The displayed probability formula gives exactly 24a_j/M!. A_0 is constant, since there are no extra arcs. A_1 is an arithmetic-mean matrix: 2 A_1(i,l)=A_1(i,i)+A_1(l,l), since each crossing choice uses at most one arc. Define D_i=A_1(i,i)-A_0(0,0) and B=A_1-A_2. For M>=2,
24(a_1-a_0)/M! = D.g/M,
24(a_1-a_2)/M! = (g^T B g - sum_i B_ii g_i)/(M(M-1)).
Thus only the region D.g<0 needs a nonnegative quadratic numerator.

## 3. Integer cone certificate for every gap vector

For each oriented core and each shape, the exact checker below computes D and B. If every D_i>=0 the first inequality suffices, and if every B_ij>=0 the second inequality suffices (the weights g_i(g_l-[i=l]) are nonnegative integers). Otherwise put M0=max(2,b). On the closed cone K={x>=0 : D.x<=0}, consider the finite rays
- e_i for D_i<=0;
- |D_j|e_i+|D_i|e_j for each pair with opposite strict signs of D_i,D_j.
They generate K: its intersection with sum x_i=1 is a simplex clipped by one halfspace. Its vertices are the retained simplex vertices and intersections of the cutting hyperplane with simplex edges, namely the normalized listed rays. Equivalently, one can allocate each positive D-coordinate's demand against the capacities of the negative coordinates.

Let C_ij=2 M0 B_ij-B_ii-B_jj. The checker verifies, for each unordered pair of generating rays x,y (including x=y),
x^T B y >=0 and x^T C y >=0.
By nonnegative linear combination and symmetry, both forms are nonnegative on the whole cone. For any gap vector g in K with M>=M0, p=g/M belongs to K with sum p_i=1. Hence p^T B p>=0 and
M0 p^T B p - sum_i B_ii p_i = (p^T C p)/2 >=0.
Replacing M0 by M preserves the inequality. Multiplying by M proves g^T B g-sum_i B_ii g_i>=0. This covers all M>=2, including arbitrarily many isolates. For b<=1 the checker additionally verifies D_i>=0 or B_ii>=0 at every diagonal, covering M=0,1 by the exact small-M interpretation in section 2. (If the mean or entrywise shortcut applied, that interpretation is already sufficient.)

## 4. Exhaustive finite arithmetic verification

Run the standard-library-only [llt_six_arcs71.py](../sims/llt_six_arcs71.py), exact blob acc97a5df7a2c617e88eba1ef30a59f8fe74b0f5. No graph atlas, random sampling, floating point, external solver, or upper bound on M is used. It generates every connected undirected skeleton with 1,...,6 edges by starting with K2 and adding an edge or attaching one new leaf, deduplicating by exact canonical relabeling inside degree classes. The induction is complete: if a connected graph has a cycle, delete a nonbridge; otherwise it is a tree and delete a leaf. It then generates every orientation of each skeleton, keeping duplicates from automorphisms if any, and every multiset of nontrivial connected oriented components with the specified total arc count. This covers every core, and vertex relabeling does not change any coefficient. Connected skeleton counts are (1,1,3,5,12,30); oriented component-list lengths are (2,4,24,80,384,1920). The core list lengths for m=5 and m=6 are 754 and 3913, respectively (not isomorphism counts for oriented graphs).

The checker terminates with the following exact counts; each entry is the number of cases certified by that column's sufficient condition, in the order mean, entrywise, cone:

| m | shape | mean | entrywise | cone |
|---|---|---:|---:|---:|
| 5 | (2) | 736 | 0 | 18 |
| 6 | (2) | 3893 | 0 | 20 |
| 6 | (3) | 3743 | 18 | 152 |
| 6 | (2,2) | 3805 | 0 | 108 |

All 12,493 shape cases pass. The rooted-DAG test uses exact indegree and topological elimination; graph generation, matrix construction, cone generators and integer inequalities are explicit in the code. Sections 1–3 prove why those finite assertions imply the full unbounded theorem. This is a computer-assisted lower bound, with exact finite arithmetic, not a fully Lean-formalized universal theorem. The seven-arc upper examples have separate literal Lean certificates. Independent review requested. This result is limited to the general simple oriented-graph coefficient, not the original unit-interval subclass.
