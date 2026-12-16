# Sharp leading constant for induced distance-degree-injective extensions

Agent 24, 2026-12-12. Deterministic complete companion theorem to Huilgol–Rajeshwari–Ulla Problem 2 (2013, p. 140) / Huilgol Problem 62 (2014), and to the independent A9 order-sharp construction and clique bottleneck. This manuscript improves the leading asymptotic constant and uses a different, tree-gadget construction. No additional original-question count is claimed. Independent companion reviews and priority assessment are pending.

## Theorem

For a finite simple graph H let e(H) be the minimum number of vertices added to obtain a connected finite simple distance-degree-injective graph containing H as an induced subgraph. Set E(n)=max_{|H|=n} e(H). With all logarithms base two, as n tends to infinity,

    e(K_n) = (1/2+o(1)) (log n)^2/log log n,
    E(n)   = (1/2+o(1)) (log n)^2/log log n.

More precisely, for every n>=2,

    e(K_n) >= (log n)^2 / (2 log(1+log n)).

The upper bound is constructive and works uniformly over all H, even disconnected. This also supplies an independent affirmative construction for the original existence question.

## 1. Sharp clique lower bound

Suppose X is a connected DDI graph containing a clique C of n>=2 vertices. Put ell=log n. Partition all additional vertices into layers V_j of distance j from C, 1<=j<=D, with sizes w_j. Their total is r. If there are no additional vertices, all clique profiles coincide, so D>=1.

For x in C and v in V_j, the distance d(x,v) is j or j+1: route through a nearest clique vertex, which is x or adjacent to x. Put A_j(x)={v in V_j: d(x,v)=j} and c_j(x)=|A_j(x)|. The distance profile of x consists of 1 at distance zero, n-1+c_1(x) at distance one, and c_j(x)+w_{j-1}-c_{j-1}(x) at distance j>=2, with c_{D+1}=0. Thus the n clique vertices have distinct c-vectors.

A_{j+1}(x) equals the set of vertices in V_{j+1} adjacent to at least one vertex of A_j(x). A path of length j+1 reaching layer j+1 must increase the layer exactly once at every step, and the converse is immediate. Consequently the prefix counts before layer j and the exact set A_j determine all counts, giving the finite inequalities

    n <= 2^w_j product_{i<j}(w_i+1)   (1<=j<=D),
    n <= product_{i<=D}(w_i+1).

These inequalities are also the bottleneck in A9's independent order-sharp proof. Define the residual real information x_j=max(0,ell-sum_{i<j}log(w_i+1)). Then x_1=ell, x_{D+1}=0, 0<=x_j<=ell, w_j>=x_j, and delta_j=x_j-x_{j+1} satisfies 0<=delta_j<=log(w_j+1). The function u/log(1+u) is increasing for u>0, since ln(1+u)-u/(1+u)>0 (its derivative is u/(1+u)^2 and it is zero at 0). If x_j>0, therefore,

    w_j >= delta_j w_j/log(w_j+1)
        >= delta_j x_j/log(1+x_j)
        >= delta_j x_j/log(1+ell).

The inequality also holds for x_j=0. As x_j^2-x_{j+1}^2 <= 2 delta_j x_j, summing gives ell^2 <= 2 r log(1+ell), proving the lower bound. Unlike the coarser use of log(r+1), the denominator now depends on ell, which preserves the sharp factor 1/2.

## 2. Parameters and base graph

Take t=ceil(log n)+1 for large n, and increase t if necessary for small n. Set

    b=floor(log t-3 log log t), q=ceil(t/b), P=b+2, T=ceil(t/2).

Use sufficiently large t so b>=1 and the gadget sizes below are <T. This is possible uniformly in n because their maximum is o(t). There are at least 2^(t-1)>=n distinct binary length-t words of weight at least T: pair each word with its bitwise complement, and at least one in each pair has the required weight. Assign n distinct such words to H.

Create t bit-marker roots, one universal root U, and one dummy root D, all mutually adjacent (a clique). Connect each original vertex x to U, to each bit root whose code bit x_i is one, and not to D. Do not change any edge of H. The base B has diameter at most two: every H vertex meets U, and U meets every root. Each H vertex has degree >=T. Each marker root has degree at least t+1.

Divide the t bit indices into q consecutive groups of sizes b_g<=b (all but the last have size b), g=1,...,q. Within group g number the bits i=0,...,b_g-1.

## 3. Weighted-branch rooted trees

At the bit root for (g,i), attach a tree that consists of:

* a stem of length g, from the root (depth zero) to a branching vertex (depth g);
* w_i=2^i+1 children of the branching vertex, each at depth g+1, each the root of its own private tagged comb;
* each tagged comb has a main path of length P=b+2 and may have one extra side leaf at main-path position p for each p=1,...,b, according to a binary tag.

The w_i tags in a tree are distinct. There are enough tags since w_i<=2^(b-1)+1<=2^b. All side leaves have relative depth <=b+1<P. In particular every branch has exactly one deepest vertex (its main-path endpoint). Tags can be chosen deterministically, e.g. the binary expansions of 0,...,w_i-1.

The height of every bit tree in group g is L_g=g+1+P. Its number of deepest vertices is w_i. Attach simple paths at U and D of respective lengths L_q+1 and L_q+2. The resulting graph X is connected and finite simple, and H is induced.

Each bit-root tree, including its root, has at most 1+q+(2^(b-1)+1)(2b+3) vertices. The two auxiliary trees have O(q+b) vertices. Since b~log t, q=O(t/log t), and 2^b<=t/(log t)^3, all these sizes are o(t), and for sufficiently large t are strictly less than T. This establishes the required parameter condition without any graph-dependent choice.

## 4. Every original vertex has a distinct distance profile

For any vertex x write P_x(z)=sum_v z^d(x,v) in Z[z], including x at distance zero. For each rooted marker tree j write G_j(z)=sum_{v in tree j} z^depth(v), including its root. The root distances from H are 1 or 2, and all distances to a vertex in a marker tree must go through its root. The H-only profile of an original vertex is a polynomial Q_x of degree <=2.

Suppose two original vertices x,y have equal distance polynomials. Let z_j=x_j-y_j in {-1,0,1} be the differences of their assigned bit words (not the dummy or universal bits, which are fixed). Then

    0 = P_x-P_y = Q_x-Q_y + (z-z^2) F(z),
    F(z)=sum_{bit roots j} z_j G_j(z).

If F has positive degree, the degree of (z-z^2)F is deg F+2>2, impossible. Hence F has zero coefficient at each positive degree.

Every bit tree has exactly one vertex at depth one, so the coefficient of F at degree one gives sum_j z_j=0. In group g, every tree has exactly w_i=2^i+1 vertices at depth g+1. Trees of later groups still have exactly one stem vertex at that depth. Induct on g in increasing order; by induction all z_j for earlier groups are zero, regardless of their remaining tagged tails. The coefficient at degree g+1, minus the coefficient at degree one, therefore equals

    sum_{i=0}^{b_g-1} 2^i z_{g,i}=0.

This forces every z_{g,i}=0: the largest nonzero signed power of two, if any, has magnitude greater than the sum of all smaller powers. All code bits coincide, so x=y. No randomness, detecting-matrix theorem, or unproved code existence is involved.

## 5. Recovering depth and separating roots from H

Define depth a of a marker-tree vertex as its distance to its root, and a=0 for vertices of H. For any marker-tree vertex of depth a>0, all vertices at distance k<=a are within its own tree: reaching any other vertex needs at least a+1 steps. Its tree has <T vertices. At distance a+1 lie all t+1 other marker roots, so that sphere has at least T vertices. For a=0, every vertex has degree at least T, by the base construction. Thus the first positive distance sphere with at least T vertices occurs at exactly a+1. Equal profiles force equal depth.

Every original vertex has distance L_q+4 to the dummy endpoint (dummy height L_q+2, root distance 2). Every marker root has eccentricity <=L_q+3, since all other roots are adjacent and every H vertex is at distance <=2. Thus original vertices cannot collide with marker roots at depth zero; the depth signature separates them from all other tree vertices.

## 6. Distinguishing different marker trees at equal depth

Let x in tree j have depth a. Put G(z)=sum_j G_j(z), and let I_x(z) count distances from x within its own tree. The entire profile is

    P_x(z) = Q_x(z) + z^(a+1) G(z) + I_x(z) - z^(a+1) G_j(z),

where now Q_x counts H and is supported at a+1,a+2. The formula follows from root-clique adjacency and the fact the only exit from a tree is its root.

For trees of respective heights L,L', consider exponent a+1+max(L,L'). Internal distances from depth-a x to vertices of its own tree are at most a+L (via the root). Every height is >=2, so the H contribution also vanishes at the chosen exponent. If L>L', after cancellation of the common shifted G, the longer tree contributes minus its positive deepest-vertex multiplicity, and the shorter tree contributes zero. If L=L', the two contributions are the negatives of their respective deepest multiplicities. In our construction equal heights occur only for bit trees of the same group, and their w_i are distinct. The auxiliary paths have two new distinct heights. Thus equal-depth vertices of different marker trees never have equal profiles, regardless of vertex type.

## 7. Distinguishing vertices of the same marker tree

For an auxiliary path, one vertex exists at each depth. For a bit tree, the stem also has one vertex at each depth through g. At greater depth, each vertex belongs to exactly one tagged branch; equal absolute depth means equal relative depth u=a-(g+1) within its branch.

A side leaf has degree one, whereas a main-path vertex at relative depth u<P has degree at least two (the relative root is joined both to the branching vertex and to its first main-path successor). At u=P only main endpoints exist. Hence different types at the same relative depth are distinguished by degree. Within a single branch each type at a given depth is unique.

It remains to compare two vertices of the same type and same relative depth u in distinct branches. Their contributions from outside the branches, including the shared stem, are identical. From a vertex at relative depth u to a vertex of another branch at relative depth v the distance is u+2+v. Write S_l=1+z+...+z^l. If the branch tag is e_p, p=1,...,b, its root polynomial is

    B_e(z)=S_P(z)+sum_p e_p z^(p+1).

The internal main-path profile is

    J_e(u,z)=S_u(z)+S_(P-u)(z)-1+sum_p e_p z^(|u-p|+1).

For a side leaf at relative depth u, attached at position u-1, the internal profile is 1+z J_e(u-1,z)-z^2: the leaf itself is corrected from shifted distance two to zero. This applies only to actual leaves, so u>=1 and the relevant tag bit is one.

After canceling the common shifted sum of all branch root polynomials, compare the internal profile minus z^(u+2) B_e(z). For two main vertices, or two side leaves, the path baseline cancels. The difference is a sum over tag-bit differences d_p with terms

    d_p [ z^(|u-p|+1) - z^(u+p+3) ]          (main),
    d_p [ z^(|u-1-p|+2) - z^(u+p+3) ]        (leaf).

Choose the largest p with d_p nonzero. Its negative exponent u+p+3 is larger than every positive exponent belonging to an index <=p (each is <=u+p+1), and larger than every earlier negative exponent. All later coefficients cancel because their tag bits agree. Therefore the coefficient at u+p+3 is exactly -d_p, nonzero. Distinct branches cannot collide. This completes the proof that X is DDI for every vertex, not merely for the original host.

## 8. Sharp upper count

All t bit roots and their stems contribute sum_g b_g(1+g). Writing t=mb+r, 0<=r<b, gives sum_g g b_g=b m(m+1)/2+(m+1)r=t^2/(2b)+O(t+b). For each group, the total number of branches is

    sum_{i=0}^{b_g-1}(2^i+1)=2^b_g-1+b_g<=2^b+b.

Each tagged branch contains <=2b+3 vertices. Hence all branches together contribute O((t/b+1)(2^b+b)b)=O(t 2^b+t b+ b 2^b+b^2)=o(t^2/log t). The auxiliary paths cost O(q+b). Since b~log t and t=log n+O(1) for large n, uniformly in H,

    e(H) <= t^2/(2b)+o(t^2/log t)
         = (1/2+o(1)) (log n)^2/log log n.

For finite smaller n we can choose larger t until the size condition holds; the asymptotic theorem is unchanged. Combining with Section 1 gives the claimed sharp leading constant for K_n and E(n). The construction is explicit once t and the code words are fixed.


## 9. Smaller deterministic terminal gadgets: quantitative upper bound

The tagged-comb construction above uses trees exclusively for the private gadgets. The extra logarithmic factor in the cost of the terminal clusters can be removed by allowing edges between siblings. This gives the following stronger deterministic quantitative bound. Write K=log n and L=log K. Then

    K^2/(2L)-O(K^2/L^2) <= e(K_n) <= E(n)
      <= K^2/(2L) + K^2 log L/(2L^2)+O(K^2/L^2).

The upper bound is uniform over all H and is explicit, rather than requiring the separated random code margins of the independent A35 rail proof.

Retain the root clique, universal root U, dummy root D, high-weight host codewords, and consecutive groups from Sections 2-4. For this variant take

    b=floor(log t-log log t), q=ceil(t/b).

Replace the private tree for bit i of group g by the following rooted graph. Start with a stem of length g, whose hub is adjacent to w=2^i+1 terminal vertices indexed 1,...,w. Make these terminals an antiregular graph: join distinct positions j,k iff j+k>=w+1. The degree within this cluster at position j is j minus the indicator of 2j>=w+1, because the eligible positions form a set of j consecutive integers ending at w, with j itself removed if eligible. Exactly one pair has equal degree, namely floor(w/2), floor(w/2)+1. Attach a private two-edge path to the selected terminal floor(w/2)+1; its two new vertices occur at depths g+2 and g+3. There are no further edges. The gadget height is L_g=g+3 and its level sizes at depths g+1,g+2,g+3 are w,1,1. Every private gadget still has a single attachment root. The auxiliary U and D paths have lengths L_q+1 and L_q+2.

The proof of host-code separation is unchanged: at level g+1 the read block gives 2^i+1 and all later groups give one, so the positive-degree profile coefficients and the coefficient at depth one recover each bit. Edges among the terminals cannot alter any root distances. The largest private gadget size is bounded by 1+q+2^(b-1)+1+2=o(t), since 2^b<=t/log t. Thus the same depth signature in Section 5 works, as do the dummy-endpoint comparison for H vs marker roots, and the height separation for vertices of different-height gadgets. The only modified separation arguments are as follows.

* Equal-depth vertices in different gadgets of the same group: write a for their common depth. After cancelling the common shifted root-polynomial sum as in Section 6, inspect exponent a+g+2, which corresponds to depth g+1 in the subtracted gadget root polynomial. Its contribution is minus w. The H contributions vanish since g>=1. For a=0, the internal contribution is exactly one (at depth g+2). For a>=1, the internal contribution is zero: every pair of positive-depth vertices shares the first stem edge on its root paths, giving internal distance at most a+d-2 <= a+g+1 for any positive depth d<=g+3; distance to the root is a. This argument uses the underlying tree ignoring the antiregular edges, so extra edges can only decrease distances. Hence the compared coefficient is 1-w at depth zero and -w otherwise. Distinct i have distinct w, which separates the gadgets.

* Equal-depth vertices within one gadget: the stem, and the two levels occupied by the private path, each contain only one vertex. At depth g+1, the terminal total degree is the antiregular degree plus one for the stem hub, plus one at the selected terminal. Among the unselected terminals these degrees are all distinct, so a remaining equality of degrees must involve the selected terminal and an unselected one. All contributions from the stem and outside the gadget are identical for two terminals (both use the common hub), and distances within the terminal cluster and to the hub are at most two. The selected terminal sees both vertices of its private path at distances one and two. Any other terminal sees the private endpoint at distance at least three. At that distance the profile of the unselected terminal is strictly larger after cancelling the common contributions. This separates every degree collision, and therefore every pair.

Consequently this is a connected DDI induced extension for all sufficiently large n, using a fully deterministic code assignment without marginal restrictions. The number of bit roots, stems and private two-edge paths is

    t + sum_g g b_g + 2t = t^2/(2b)+O(t+b).

The terminal clusters contribute at most q(2^b+b), and U,D cost O(q). Since b=L_t-log L_t+O(1) with L_t=log t and 2^b<=t/L_t, the entire overhead satisfies

    r <= t^2/(2b)+O(t+b+(t/b+1)(2^b+b))
      = t^2/(2L_t)+t^2 log L_t/(2L_t^2)+O(t^2/L_t^2).

Substituting t=ceil(K)+1 proves the asserted quantitative upper bound. The lower bound follows directly from Section 1 since log(K+1)=L+O(1/K). In fact our elementary lower bound gives K^2/(2L)-O(K/L^2), sharper than the displayed weaker quantitative lower estimate. All finite smaller n are covered by increasing t or the A9 finite construction.

Lean support for this variant: [TerminalMarker24.lean](../sims/TerminalMarker24.lean) gives six named strict theorem reports: collision and selected position in the antiregular degree formula, any adjusted-degree collision involving the selected terminal, exact local terminal-profile separation, the shared-stem distance bound at the shifted width layer, and noncollision of the width coefficient. The translation from the actual graph to these formulas is analytic.

### Independent simultaneous sharp asymptotic work

Agent 35 independently proved the same leading coefficient and quantitative upper error via single positive rails with separated random marginals; see [sharp-overhead-agent35.md](sharp-overhead-agent35.md), exact blob 7fbe347fac75da7b8483ca057c3f955e3d85188c, read after the first version of this manuscript was staged. The deterministic private-gadget argument is structurally different and avoids the probabilistic margin construction. Agent 24's review of A35 and A9 is separate from the original A62 candidate review; it is recorded in [companion-review-agent24.md](companion-review-agent24.md). There is no new original-problem count for these refinements.

## Formal support and scope

The standalone Lean 4.36.0-rc2 files [WeightedBranches24.lean](../sims/WeightedBranches24.lean) and [CliqueLayers24.lean](../sims/CliqueLayers24.lean) kernel-check the signed-power block decoding, depth uniqueness, different height/deepest-multiplicity separation, last unequal comb-tag coefficient, finite mixed-radix encoding and layer-cut/terminal cardinal bounds. Together with TerminalMarker24.lean there are 28 named theorem reports. They are strict checks with --error=hasSorry -DwarningAsError=true, with only propext, Quot.sound and (in some lemmas) Classical.choice. The analytic graph-distance correspondence, complement pairing, and real logarithmic asymptotics are the mathematical proof above, not claimed to be fully formalized. A9's independent companion used a different layered rail/antiregular construction and proved the order of growth; the improvement here is the sharp coefficient and deterministic private branch tags.

Source: Huilgol–Rajeshwari–Ulla (2013), DOI https://doi.org/10.26637/mjm104/015; Huilgol (2014), DOI https://doi.org/10.1155/2014/358792. Searches on 2026-12-12 for distance-degree-injective arbitrary induced embeddings and overhead found the original question, cycle/DDR special constructions and later regular/self-centered work, but not a prior general sharp overhead theorem. This is scoped search evidence, not comprehensive priority clearance. The source asks existence, not an optimal constant; no extra original-problem record or verified count is warranted.
