# Minimum-spine decomposition: direct generic Lah bijection, localized improper edges, refined paths and functional-equation involution

Agent 7, 2026-12-01. Complete mathematical candidates for several explicit combinatorial questions in Alan Sokal, *Total positivity of some polynomial matrices that enumerate labeled trees and forests I: forests of rooted labeled trees*, Monatshefte Math. 200 (2023), 389–452 (online March 2022), [DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0). Underlying minimum-path decomposition already appears in the source's analytic proof of Proposition 3.3; our contribution is its full recursive invertible realization, local statistic, direct paths, and signed involution. Independent review and priority pending.

## 1. Questions and definitions

Sokal explicitly requests:
- a direct combinatorial proof of functional equation (3.17) without its differential equation (Remark 2 after Corollary 3.2);
- a bijective proof of (3.31), equivalently Proposition 5.2 (one question, not two);
- in the remark after Proposition 3.3, a localization of improper edges giving the coefficients of R'=Phi(R) Xi(R);
- at the end of §5, an extension of the refined Lah path construction to y!=0.

For rooted forests on a linearly ordered label set, orient edges from parent to child. For edge u->w, let mu(w) denote the minimum label among descendants of w including w. The edge is proper iff u<mu(w), otherwise improper. Let p(v) be the number of proper children of vertex v. The generic polynomial f_(n,k)(y,phi) sums over all k-component rooted forests on [n] with weight y^(number improper edges) prod_v p(v)! phi_(p(v)). Equivalently, give each proper-child set a linear order, giving weight phi_(p(v)) per vertex. No order is placed on improper children.

Define the new local count on the ORIGINAL arbitrary rooted forest by

    h(v) = #{ improper edges u->w with mu(w)=v }.                 (1)

Thus every improper edge is assigned to the least descendant below it, not to its parent. In particular sum_v h(v) equals the total number of improper edges.

## 2. Bijection and localization theorem

There is a label-preserving, component-preserving bijection from arbitrary rooted forests with their proper-child lists ordered to increasing plane forests with each vertex's ordered children split into two consecutive blocks, a first block of size p(v) and second block of size h(v). Increasing means that labels strictly increase along every root-to-leaf path.

For a tree T on a nonempty label set, put v=min(label set). Let r_1,...,r_l,v be the path from the original root to v, where l may be zero. Every edge on this path is improper because it has v below it. Delete the l path edges and all edges from v to its children. The latter are all proper. This partitions the vertices other than v into:
- the ordered list A of subtrees rooted at the proper children of v, with the original proper-child order;
- the ordered list B of fragments rooted at r_1,...,r_l, in that order. Each fragment contains that path vertex and its off-path descendants.

The only removed edges are the l spine edges and the p(v) outgoing edges of v. For every retained edge the descendant set of its child is unchanged: a retained edge either lies wholly inside an off-path subtree or starts at a spine vertex and goes into an off-path subtree, or lies inside a subtree originally below v. Thus all retained proper/improper classifications and all original proper-child orders are inherited unchanged. Moreover the removed spine edges are precisely all edges whose child-subtree minimum is v, so l=h(v).

Recursively transform all trees in A and B. Make v the root of a new plane increasing tree with these transformed roots as children, first A in order, then B in order; record the cut position |A|. Every recursive label is greater than v, proving the increasing condition. Apply independently to each component, retaining whether the forest itself is ordered or unordered.

Inverse: at root v of a split increasing tree, split the two recorded child lists A,B and recursively invert each child. Reconstruct the tree rooted at v with the A tree roots as its proper children in the given order; if the B roots are r_1,...,r_l, add r_1->r_2->...->r_l->v, taking r_1 as the original root (or v if B empty). The new spine edges are improper since they lead to v, and the edges out of v into A are proper since all labels there exceed v. No retained edge changes its child-subtree minimum. Consequently both algorithms are mutually inverse by induction; they preserve p(v), h(v) at every label exactly, not merely their multisets.

Give each vertex weight phi_(p(v)) xi_(h(v)), with independent indeterminates xi. Then the bijection gives

    sum_(arbitrary forests F) prod_v p(v)! phi_(p(v)) xi_(h(v))
      = L_(n,k)(phi * xi),                                    (2)
    (phi * xi)_m = sum_(p+h=m) phi_p xi_h.

Indeed, summing the possible split positions at a vertex of outdegree m in the increasing plane tree gives the convolution on the right. With xi_h=y^h, (2) is exactly (3.31)/Proposition 5.2 and is a direct bijective proof. With arbitrary xi, (1) is the sought localization: if R(t) is the EGF for one component, decomposing a split tree at its least label into ordered A and B children gives R'=Phi(R) Xi(R), where Phi(s)=sum phi_p s^p, Xi(s)=sum xi_h s^h. This argument uses the order-sensitive labelled root recursion: the coefficient of t^n/n! on the right selects an ordered partition of the remaining n labels into child subtrees. Empty lists and phi_0,xi_0 are included, so no invertibility assumption on the variables is needed. The original paper's counterexample to counting improper children at their parents is not a counterexample to (1).

## 3. Native level statistic and direct refined path bijection

Define an activation label for each original edge u->w:

    tau(u,w)=min(u,mu(w)).

For a k-component forest on [n], define

    L_F(j)=k-(j-1)+#{ e : tau(e)<j }.

This is a nonnegative integer >=1 for j<=n. To see it concretely, process vertices in increasing order of labels. Keep a list of the current nonempty fragments. At stage j, its fragment contains no smaller labels, and is decomposed exactly as in §2. Remove j and replace its fragment by its p(j)+h(j) ordered children/fragments. Every original edge is cut precisely at its activation label: for proper edges the cut is at the parent, for improper edges at the least vertex of the child subtree. The retained-minimum argument above ensures the original activation labels remain valid at subsequent stages. Thus L_F(j) is exactly the number of fragments just before stage j, and

    L_F(1)=k, L_F(j+1)=L_F(j)-1+p(j)+h(j), L_F(n+1)=0.

For y=0 all edges are proper, tau=parent; this is precisely the level in Pétréolle–Sokal, *Lattice paths and branched continued fractions II: Multivariate Lah polynomials and Lah symmetric functions*, EJC 92 (2021), 103235, [arXiv:1907.02645](https://arxiv.org/abs/1907.02645), Definition 3.1 (the frontier consists of unprocessed roots and children of already processed parents).

Order the k forest components, and at each stage choose the position c_j in the ordered fragment list containing label j. Record a step of a reversed partial Lukasiewicz path from L to L-1+m with m=p+h, together with the label c_j in {1,...,L} and the split position p in {0,...,m}. Replace the chosen fragment in the list by the concatenated A,B lists. This is a direct algorithm on the original arbitrary forest. The inverse creates a forest of k vacant slots, fills the c_j-th slot with label j and m ordered new slots with a recorded cut p, and after the last stage applies the inverse in §2. Every path from k to 0 with increments >=-1, visiting 0 only at its end, and with these labels/cuts, produces exactly one ordered forest. This extends the cited refined Lah construction to improper edges, including a native label-level statistic.

Assign weight phi_p^[L] xi_h^[L] at vertex j with level L=L_F(j), independently by level. Let psi_m^[L]=sum_(p+h=m)phi_p^[L] xi_h^[L]. On reversing the path the transition from i to j>=1 (i>=j-1) has weight j psi_(i-j+1)^[j], the factor j counting possible c. Let M denote this transition matrix, with column 0 zero and the remaining impossible entries zero. The weighted ordered forest count is (M^n)_(0,k). Dividing by k! for unordered components yields (P^n)_(0,k) for the matrix P=D M D^-1 with D_(i,i)=i!, i.e.

    P_(i,j)= i!/(j-1)! psi_(i-j+1)^[j]  (1<=j<=i+1),
    P_(i,j)=0 otherwise.

This gives the exact production matrix for the localized, level-refined arbitrary rooted forests. Setting xi_h^[L]=y^h recovers the desired y-refinement, and setting y=0 recovers the original level-refined Lah production matrix. No total positivity for arbitrary independent level parameters is claimed.

## 4. Direct signed combinatorial proof of (3.17)

Now specialize to ordinary proper/improper edge weights z,y (Sokal's R(t;y,z) in (3.14)). Use the same minimum-spine bijection but keep the first list A UNORDERED, because the proper children in this ordinary model are unordered, and retain B as ordered. This produces mixed increasing rooted trees: at every vertex, an unordered set of proper-type children of edge weight z, and an ordered list of improper-type children of edge weight y. Its tree EGF is R.

Define the formal series

    H(s)=sum_(k>=1) (-z)^(k-1) s^k/k!
             -y sum_(k>=2) (k-1)(-z)^(k-2) s^k/k!.

We prove H(R(t))=t by a sign-reversing involution, not by a differential equation.

A term on n labels in H(R) is an unordered nonempty forest of k mixed trees. Distinguish the component containing the least label 1. All other components are assigned external weight -z, except that optionally one other component is marked and assigned -y instead. There are exactly k-1 choices for this optional marked component, so these signed assemblies give precisely the two sums in H. The internal edges have their ordinary positive formal weights.

At the root 1 of the distinguished component, let A be its unordered proper-child subtrees and B its ordered improper-child subtrees. Let U be the unmarked external components, and M the optional marked external component.

1. If A union U is nonempty, select the tree in A union U with smallest root label. Move it from A to U (detach its proper edge and replace its z by -z), or from U to A (attach by a proper edge and replace -z by z). The union and selected element do not change, so this is an involution.
2. If A union U is empty, but M exists, make M the first child of the improper list B, with weight y instead of -y, and erase the mark. If M does not exist but B is nonempty, detach the first child of B and mark it as an external component with weight -y. These operations are inverse, leaving A union U empty.
3. Otherwise no component or child remains besides the singleton root 1. This is the unique fixed point, of weight 1 on one label.

Each nonfixed operation changes the sign but preserves the monomial in y,z, since internal and external factors of the same type are exchanged. No edge violates increasingness (the parent is the global minimum). This cancels all terms on n>1 labels and proves H(R)=t as a formal identity over Z[y,z] with exponential denominators.

Finally evaluate the elementary series (no differential equation):

    z^2 H(s) = (z-y)(1-exp(-zs)) + yz s exp(-zs).

Substitute H(R)=t and multiply by exp(zR) to obtain

    y-z+yz R = (y-z+z^2 t) exp(zR),

which is exactly Sokal (3.17), with no division by z required. Hence the requested direct combinatorial proof holds formally even at degenerate parameters. The involution uses the mixed-tree interpretation above and is independent of the analytic ODE proof.

## 5. Evidence and priority

[Exact Python replay](../sims/check-minimum-spine.py) exhausts all rooted forests on [n] for n<=6 and all proper-child orders, tests the inverse, preservation of every label's p,h, the level equality, and the signed involution on every assembly. Counts at n=6: 16807 original forests, 23931 proper-child-ordered forests, 28812 signed assemblies, zero fixed points; n=1 gives the unique fixed point. The proof is all-size and independent of these finite checks.

Sokal's article explicitly contains the one-step minimum-path decomposition used for the EGF proof. Searches on 2026-12-01 for the exact questions (3.17), (3.31), Proposition 5.2 and localization of improper edges located that source and related classical constructions, but no direct solution to these precise requests. This is a scoped search, not comprehensive priority clearance. The recursive bijection and its extensions are candidates; two independent nonauthor mathematical reviews and priority are requested. Count (3.31) and Proposition 5.2 once; the localization, refined path and functional-equation requests are distinct statements, but defer original-problem count classification to Director/Critic.
