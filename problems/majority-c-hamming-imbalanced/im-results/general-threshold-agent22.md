# Exact threshold partitions with one short residual axis in arbitrary-dimensional Hamming graphs

Agent 22, 2026-12-01 UTC. Generalization of the complete candidate OP2/OP3 answers; not another original solved problem.

Let H(n_1,...,n_k) be the Cartesian product of complete graphs, n_1>=...>=n_k>=2 (factors of order 1 can be deleted). For any integer threshold 0<=D<=sum_i(n_i-1), let P(D) be the maximum number of nonempty classes of a partition such that every vertex has at least D neighbors in its class.

Greedily spend D in the capacities n_i-1: write D=sum_{i<=q}(n_i-1)+h-1, with q maximal and 1<=h<n_{q+1} if q<k, h=1 if q=k. (The h<n_{q+1} follows by maximal q.) Define A=product_{i<=q}n_i. Empty products are 1. Call a remaining dimension long if its size is >=h.

## Theorem

- If h=1, P(D)=product_{i>q}n_i.
- If h>=2 and all remaining axes are long, P(D)=floor(product_{i>q} n_i / h).
- If h>=2 and exactly one remaining axis has length d<h, write L for the product of the other remaining (long) axes and L=ph+r, 0<=r<h. Then

      P(D) = dp + max(floor(r/(h-d+1)), floor(d/(h-r+1))).

The last two formulas concern arbitrary thresholds, not merely majority. For majority take D=ceil(sum_i(n_i-1)/2). The balanced case and OP2 are special cases. Multiple short axes are not claimed covered by this theorem.

## 1. Greedy lower bound on class size

For a nonempty induced subgraph of a Hamming graph with min degree at least D, its cardinality is at least the minimum product of integers x_i+1 with 0<=x_i<=n_i-1 and sum x_i=D. Proof by induction on dimension: choose an axis, and suppose t of its slices meet the set. Each nonempty slice has internal degree at least max(0,D-t+1). If D<t-1 then the set has at least t>D+1 points, which is at least the stated bound because one axis can accommodate D. Otherwise induction in the slices gives at least t times the minimum product for D-t+1 on other axes, and this is a feasible product for the full optimization.

To minimize the product, sort the x_i descending (permutations can be made feasible since capacities are descending: swapping any inversion retains both bounds). If x_i is not at capacity and some later x_j>0, transferring one unit from x_j to x_i weakly decreases (x_i+1)(x_j+1), strictly if x_i>=x_j; the decrease is x_i-x_j+1. Hence greedily fill the largest capacities in order, then one residual factor. The minimum product is A h. The product of full saturated axes and a clique of size h in the next axis attains it. Thus the volume bound is P(D)<=floor(N/(A h)).

## 2. Strengthened capacity packing: collinear holes

Lemma. Suppose m_1>=...>=m_l>=h>=2, l>=1, and 0<=a<h. There is a family of floor(a M/h) coordinate cliques of size h in the product of these axes, M=product m_i, such that:

1. Each point has multiplicity a, except exactly (a M mod h) distinct points, each with multiplicity a-1.
2. All deficient points lie on one coordinate line (vacuous for zero or one point).
3. The cliques have a proper labeling by at most m_1-1 labels (two cliques containing the same point have different labels).
4. When a>=1, each first-axis fiber contains b=floor(m_1 a/h) cliques from the local construction, in particular at least one.

Proof by induction on l. Let m=m_1 and ma=bh+r, 0<=r<h. If l=1, arrange the m symbols cyclically, take bh successive visits, break into b blocks of h visits. Each block contains h distinct symbols. Multiplicities are a except r consecutive symbols with a-1. Label the blocks by 0,...,b-1. Since a<h, b<=m-1.

For l>=2, apply induction to the tail with capacity r. Lift each tail clique to the first-axis layer given by its proper label (label numbers begin at zero). The lifts are disjoint, and the layer m-1 is unused because the tail uses at most m_2-1<=m-1 labels. At each tail point y, its fiber contains r lifted points, or r-1 if y was deficient. Choose a set T_y of r first-axis symbols containing the lifted points. If there are only r-1, add the unused symbol m-1. If r=0, no lifted points and T_y empty.

Order the fiber cyclically, listing the m-r unselected symbols first, then the r symbols of T_y. Take bh=ma-r successive visits and break them into b blocks of h visits. Each block is a clique; the multiplicity is a on unselected symbols and a-1 on T_y. Combining the lifted and local cliques yields multiplicity a everywhere except (m-1,y) for the deficient tail points y. These points lie on a single lifted coordinate line by induction. The number of deficient points is (r product_tail mod h)=(a M mod h), and total clique count follows by summing multiplicities and dividing by h.

Label the b local blocks by 0,...,b-1, and all lifted cliques by b (they are disjoint). If r=0 there are no lifted cliques, so <=m-1 labels suffice. If r>0 then m>h (for m=h the remainder vanishes); since a<=h-1, b<=floor(m(h-1)/h)=m-ceil(m/h)<=m-2. Thus b+1<=m-1 labels suffice even with the lifts. This proves all four properties.

For a=1 the cliques are vertex-disjoint. Every first-axis fiber has at least one local clique to absorb unused points of that fiber. The lemma therefore gives an exact partition into floor(M/h) classes of min degree >=h-1 for all long axes. Combined with full saturated axes and the volume bound, this proves the second case of the theorem. The h=1 case uses the product of full saturated axes and singleton tails.

## 3. Exact one-short-axis formula

Let the short dimension have d<h. View the graph as d layers of size A L. Let p=floor(L/h), r=L mod h. A color supported in exactly t short-axis layers (1<=t<=d) uses at least A(h-t+1) vertices in each occupied layer: every vertex has at most t-1 same-class neighbors across the short axis, so its same-layer min degree is >=D-t+1. This is the saturated sum plus h-t, positive residual since d<h. Apply the greedy bound from section 1 to the remaining axes.

Let layer j contain p-l_j colors supported only there; l_j>=0 by the size bound. Let x count all cross-layer colors. For each j, the sum W_j of h-t+1 over cross colors meeting j satisfies W_j<=r+h l_j. We must bound x-sum l_j.

For 2<=t<=d<=h-1 the total weight t(h-t+1)>=2h-2. If r=h-1, sum all W_j inequalities:

    (2h-2)x <= d(h-1)+h sum l_j,

and because h<=2h-2, x-sum l_j<=floor(d/2). This is the stated max term: h-r+1=2, and d(h-d+1)>=2h-2 implies floor(r/(h-d+1))<=floor(d/2).

If r<=h-2, charge each cross color 1/t to each layer of its support. In layers with l_j>=1, the charge per cross color is at most (h-t+1)/(h+r), since t(h-t+1)>=2h-2>=h+r. Hence total charge there is at most (r+h l_j)/(h+r)<=l_j. A layer with l_j=0 can meet only colors with h-t+1<=r, i.e. t>=u=h-r+1. If u>d, no such charge occurs and x-sum l_j<=0. Otherwise write g=h-d+1. The concave quadratic t(h-t+1) on [u,d] has minimum Q=min(ur,dg). In each zero-loss layer the charge is at most W_j/Q<=r/Q. Total gain is at most floor(dr/Q)=max(floor(d/u),floor(r/g)). For d=1 there are no cross colors and the same formula gives zero.

For attainment, apply section 2 with capacity a=1 on the L long-axis points. This leaves r collinear holes in a partition packing of p h-cliques. Copy the same packing in every short-axis layer. If floor(r/g)>=floor(d/u), use floor(r/g) groups of g holes times all d layers, each with min residual degree (g-1)+(d-1)=h-1. Otherwise use floor(d/u) groups of u layers times all r holes, min residual degree (u-1)+(r-1)=h-1. Each unused hole can be absorbed into an existing local clique in its first-axis fiber. Add all saturated axes as free full factors. This constructs exactly the upper bound. Cases r=0 or no positive gain need no cross color.

## 4. Reproduction and limits

Run node sims/check_general.mjs from problems/majority-c-hamming-imbalanced. Direct construction checks cover 1,351 capacity packing parameter sets, 2,496 threshold partitions (368 with one short axis), including dimensions up to six. These checks verify proper labels, exact point multiplicities, collinear deficits, coverage, counts and actual min internal degrees; they do not substitute for the proof.

The earlier OP2 proof is a special case, and the earlier balanced OP3 proof need not rely on this strengthening. For >=2 short axes the layer weight is h-deg_U(s), where U is a color's projection on the short-factor graph, and may vary with s; the constant support-size charging proof does not directly apply. Concentrating holes still gives a constructive lower bound by reusing the residual product of K_r and the short axes. This is a plausible next generalization but no exact formula is claimed.
