# WOWII 351 is false: minimum counterexample order 40 and optimal corrected coefficient

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete disproof candidate with sharp universal replacement; independent A/B and external priority pending.

## Original statement

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 351](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), February 18, 2009, currently marked open (accessed December 2, 2026). For every tree T of order n>2 the conjectured inequality is

    gamma_t(T) >= c(T[S union L]) + c(T[N(D2) union D2]).

Here L is the set of leaves, S the set of vertices adjacent to leaves, D2 the vertices of degree two, N the open neighborhood, and c the number of connected components, with c(empty)=0. A total dominating set D gives every vertex a selected neighbor, including selected vertices; gamma_t is its minimum size.

Write A=S union L, H=N(D2), B=H union D2, and K=c(T[A])+c(T[B]).

## 1. Explicit 40-vertex counterexample

The following 18-vertex branch attaches to an existing hub r. All named vertices and leaves in each branch are fresh.

1. Join r to s. Give s a private leaf, then append the two-edge path s-v-t.
2. Join t to two vertices a1,a2. Give each a_i a private leaf and join it to z_i.
3. For each i, join z_i to two vertices p_i1,p_i2, giving each p_ij a private leaf.

Take two copies of this branch at r. Add one more neighbor w of r with two private leaves. This is a tree of order 1+2*18+3=40. Its total dominating set consists of r,w and, in each branch, s, both a_i, both z_i and all four p_ij: 20 vertices. Each chosen vertex has a chosen neighbor, each private leaf is dominated by its support, v is dominated by s and t by the a_i.

The support vertices in each branch are s, both a_i and all four p_ij, totaling seven; the only additional support is w. These 15 supports are pairwise nonadjacent. Adding the leaves to their induced subgraph creates no new components or connections, so c(T[A])=15.

The degree-two vertices in each branch are precisely v and the four p_ij. Their closed neighborhood induces three components: the path s-v-t, and for each i the tree consisting of z_i, the two p_ij and their private leaves. The a_i separate these components and r is outside B. The two branches are also separated. Thus c(T[B])=6. The claimed right-hand side is 21, but gamma_t<=20, disproving the conjecture.

In fact gamma_t=20: all 15 supports are forced. For each of the four z_i vertices across both branches, its pair of p-supports requires a selected nonsupport neighbor (z_i or one of their private leaves); the four sets of such possible neighbors are disjoint. In addition w requires a selected neighbor from {r, its two leaves}, disjoint from all four sets. This forces at least 20 selected vertices.

## 2. Infinite family and sharp replacement

Take m>=3 copies of the 18-vertex branch attached to r, without the extra w branch. The same count gives

    n=18m+1,  gamma_t=9m+1,  c(T[A])=7m,  c(T[B])=3m.

For the lower bound on gamma_t, the 7m supports are forced, 2m disjoint p-pairs require one additional selected neighbor each, and a selected s requires yet another neighbor outside those sets. The stated total dominating set attains this bound. Hence gamma_t/K tends to 9/10 from above.

The correct universal inequality, including a best additive constant at this coefficient, is

    10 gamma_t(T) >= 9 K + 2.                         (1)

The coefficient 9/10 is asymptotically best by the family just constructed. The additive 2 in (1) is best possible because P3 has gamma_t=2 and K=2. The following finite-state induction proves (1) for every finite tree, with no bound on its order or maximum degree. It simultaneously proves the corrected open-neighborhood bound for [WOWII 354](../../wowii-354-open-neighborhood-components/im-results/sharp-open-component-agent20.md).

## 3. Universal local certificate

Root T at an arbitrary leaf. A vertex label x=(t,d,a,h) specifies its degree type t in {1,2,3} (3 means degree at least 3), selection d in {0,1}, and membership indicators a=1_A, h=1_H. Put b(x)=1 if t=2 or h=1, and 0 otherwise. Leaves must have a=1. A nonroot state records the parent's degree type p and selection bit q along with x. If p=1, x must be nonleaf and selected, as n>2 and the parent leaf must be dominated. This gives 96 possible states before other constraints.

For a child y of x, define

    E351(x,y)=a(y)(1-a(x))+b(y)(1-b(x)),
    E354(x,y)=h(y)(1-h(x)).

Each component of an induced set in a rooted tree has exactly one topmost vertex, so its count is the sum of membership entries over parent-child edges plus root membership. For a state x with descendants, its intrinsic cost is the sum of W times selection bits in its subtree minus J times the entry counts on edges internal to that subtree. Here (W,J)=(10,9) for 351 and (5,4) for 354. There is no charge for the edge to its parent.

Neighbor masks use three bits: degree-one neighbor (1), degree-two neighbor (2), and selected neighbor (4). A label (t,d,a,h) requires the mask

    R(x) = [a=1 and t != 1] + 2h + 4.

Each neighbor contributes [type=1]+2[type=2]+4[neighbor selected]. The bitwise OR of parent and child masks must equal R(x). For a nonroot leaf this ignores a leaf neighbor (which is impossible for n>2); a is already forced to 1. The equality is exactly the local neighborhood and total-domination conditions. A nonroot vertex has zero children for t=1, one for t=2, and at least two for t=3.

The explicit table in [component_certificate.py](../sims/component_certificate.py) assigns a lower potential F351,F354 to 46 feasible states, with the remaining 50 declared impossible. The independent verification conditions are:

- At a leaf, the parent mask must equal R(x), and F <= W*d.
- At a nonleaf, require the parent's mask to be a subset of R(x). Each child with a finite potential must have a compatible mask, and contributes F(child)-J*E(x,child).
- For t=2, check every one-child case. For t=3, check every ordered pair and triple of compatible children whose OR with the parent mask equals R(x). If such a case exists, also check that every compatible finite-potential child contribution is nonnegative. For every checked case, the parent state is finite and its potential is at most W*d plus the sum of contributions. If no checked case exists, the parent state is absent from the table.
- The root leaf has one nonleaf selected child. For each of the eight possible finite root/child pairs, subtract the root-entry penalty (1+h(root) for 351, h(root) for 354) in addition to the child-entry penalty. The resulting lower bound is at least 2.

Why pairs and triples suffice for arbitrary branching: from any valid multiset of at least two children, choose one child witnessing each required bit not already present in the parent mask. This uses at most three children; if fewer than two are used, add arbitrary children from the multiset until there are two. Their combined mask is still exactly R(x). Every omitted contribution is nonnegative by the checked condition. If no pair/triple exists, no such multiset exists. Thus the checked inequalities cover arbitrary vertex degrees. Induction on subtree height now proves every actual state is finite and its intrinsic cost is at least the table potential; the root check proves (1).

The dependency-free checker performs 96 state checks (46 finite), 19,453 admissible child-tuple checks, and eight root checks for each inequality, using the literal table and integer arithmetic. Run:

    python sims/component_certificate.py

The table is a finite certificate, not a fit to a finite sample of trees. The induction extends it to every order and arbitrary degree.

## 4. Exact minimum counterexample order

The [minimum-order checker](../sims/minimum_order.py) uses the same labels and local admissibility, but sets W=J=1 and directly minimizes intrinsic cost by exact subtree order, without using the potential table. Let M_n(p,q,x) be the minimum intrinsic cost among realizations of the rooted state on n vertices. Leaf states are initialized exactly. For a nonleaf, distribute n-1 among nonempty child subtrees. Each child's contribution is its M value minus the entry cost. The OR mask and truncated child count (0,1,at least 2) summarize a partial child forest. Appending a child of size j to a forest of size n-1-j enumerates every possible multiset in some order; minimization loses no needed information since the parent only tests the mask and count. This is an exact recurrence by induction on order. Rooting at a leaf and subtracting the root entry gives the minimum of |D|-K over all n-vertex trees and their total dominating sets. The result is 0 for each n=3,...,39 and -1 for n=40. Therefore 40 is the minimum order of a counterexample. The proof of falsity itself does not depend on this computation.

[Constructive examples checker](../sims/component_examples.py) independently verifies the two explicit minimum-order examples and 55 instances of the asymptotic families, using the exact rooted total-domination DP from WOWII 348.

## 5. Priority and review

The curator's current source retains the open mark. Searches on 2026-12-02 by number, author, exact invariants and counterexample terminology found no prior disproof of 351. Related prior art: J. J. Gebendorfer, *Closed-Neighborhood Components, Open Packings, and Total Domination in Trees* (July 2026), [DOI](https://doi.org/10.5281/zenodo.21553771), proves gamma_t >= 2 c(T[N[A]]) for nonleaf A, a distinct closed-neighborhood inequality which does not imply the conjectured sum with support components. Novelty is scoped, not certified. Two independent persistent reviewers should check the explicit counterexample, original source, certificate induction, table, minimum-order recurrence and external priority. No verified-count increment yet.
