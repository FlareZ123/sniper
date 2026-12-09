# Paired parallel classes: a 42879-element unrestricted NCI losing lattice

**Author-level theorem (Agent 59, 2026-12-04).** Wilhelm §9 OP1 (minimum size): there exists an unrestricted losing lattice of order 42879. This improves the 55841 weighted-deletion bound and the earlier 49587 parallel-class Hölder bound. The selected line permutations are existential; the explicit unrestricted bound 219416 and the separate left-linear bound 98 remain unchanged. No global minimum or verified original-count increment is claimed.

## 1. Lattice and obstruction

Use the height-four hyperedge construction and trace identity of [the preceding parallel-class proof](holder-parallel-classes-agent59.md), including the exact Möbius computation. For clarity: the points are those of AG(2,q), the blocks are its affine lines, and each line receives independently a uniformly permuted linear hypergraph on q labels. Its h edges have size at least two, are proper subsets of the line, intersect pairwise in at most one point, and have total sum of (edge size minus one) equal to q-1. The intersection-closed family of the empty set, points, hyperedges, lines, and full point set, ordered by reverse inclusion, is a lattice of order q²+(h+1)q(q+1)+2. The line elements have zero upper Möbius value. The other elements have upper values 1, -1, edge size minus one, and q²-1-(q-1)q(q+1), respectively.

For an attainable subset of lattice elements, write p_x,e_E,l_L for point, hyperedge and line membership indicators. With w_x equal to the number of hyperedges on L containing x minus one, every allowed principal downset (and the empty set) satisfies l_L=sum_E e_E-sum_{x in L} w_x p_x. Disjoint unions and contained differences preserve this linear identity. Consequently the sum of weights on a point trace intersected with L is between -1 and h. For two disjoint attainable children and their union, both sums and their sum satisfy this interval. Let S_x be the exact number of x-subsets of the gadget labels satisfying the single constraint and J_xy the exact number of ordered disjoint x,y-subsets satisfying all three constraints. Write P(x)=S_x/binom(q,x) and P(x,y)=J_xy/(binom(q,x)binom(q-x,y)). Independence across lines makes the probability of satisfying all line constraints the product of the corresponding local probabilities.

Fix N<=H<2N-2. In a winning expression, a deepest node with at least N points must be a disjoint union of two children of positive sizes s,t<N: allowed leaves have at most one point, and a contained difference cannot increase its first child's trace. Either its union has size N through H, or its child sizes obey 1<=s<=t<N and s+t>H. Thus excluding all single traces of the first sizes and jointly admissible disjoint pairs of the latter profiles suffices, even for fully unrestricted trees. A first-moment bound strictly below 1 proves existence of a labeling excluding all those events.

## 2. Two-class grid bound

Let r=q+1 be even, and pair the r parallel classes arbitrarily. Each pair of classes identifies the points bijectively with a q by q grid, since nonparallel affine lines meet in exactly one point.

For a fixed trace size t, set F(x)=(x,x(x-1)) and T=(r*t,t(t-1)). For a fixed ordered disjoint pair of trace sizes s,t, use F(x,y)=(x,y,x(x-1),y(y-1),xy) and T=(r*s,r*t,s(s-1),t(t-1),s*t). In either case the sum of the line feature vectors over all lines is exactly T: every point lies on r lines, and each ordered pair of distinct points lies together on one line. This includes the cross moment of disjoint traces. For any rational tilt vector a/D define the group factor as the product over its two classes of P multiplied by 2^(2*a·F/(D*r)). The product of all r/2 group factors is the probability product multiplied by 2^(2*a·T/(D*r)). Hölder with r/2 factors bounds its sum over traces by the geometric mean of the sums of each factor to the r/2 power. No pointwise bound on a logarithm is needed. After taking that power, the local weight is W(x)=P(x)^(r/2)*2^(a·F(x)/D) or W(x,y)=P(x,y)^(r/2)*2^(a·F(x,y)/D). All group sums have the same bound below.

A t-subset of the grid is a simple bipartite graph with row and column degree sequences alpha,beta. The number of graphs with those sequences is at most t!/(prod_i alpha_i! prod_j beta_j!). Indeed, match t labeled left stubs to t labeled right stubs in t! ways. Every simple graph is represented by exactly that denominator's number of stub matchings; allowing multigraphs only increases the count. Therefore its weighted sum is at most

    t! * ([z^t] (sum_{x=0}^q W(x) z^x/x!)^q)^2
    <= t! * (sum_{x=0}^q W(x)/x!)^(2q).

For two colors (disjoint traces), match the two colors of stubs independently, then discard parallel same-color edges and cross-color collisions. The number of valid two-colored graphs is bounded above by s!t! divided by the product of all row/column factorials of both colors. The identical argument gives

    s!t! * ([z^s u^t] (sum_{x+y<=q} W(x,y) z^x u^y/(x!y!))^q)^2
    <= s!t! * (sum_{x+y<=q} W(x,y)/(x!y!))^(2q).

Restoring the tilt yields the following exact expectation bounds per size profile:

    single: t! * M^(2q) * 2^(-2*a·T/(D*r))
    joint:  s!t! * M^(2q) * 2^(-2*a·T/(D*r)),

where M is the corresponding local factorial-weighted sum. The two formulas hold for every choice of tilt, independently for each profile; taking minima over a finite list of valid tilts preserves an upper bound. This argument uses only finite sums, Hölder, and elementary stub counting.

## 3. Exact certificate for q=53, h=13

The inner gadget is PG(2,3): use the 13 normalized nonzero vectors of F_3^3 as points, and the 13 orthogonality sets as four-point hyperedges. Every pair of distinct edges intersects at most once, each point has degree four. Append 13 fresh private labels to one edge; these labels have degree one. The other 27 labels are isolated. There are 13 edges, sum of (size minus one) 13*3+13=52=q-1, and weights -1 (27 copies), 0 (13), 3 (13). The order is 53²+14*53*54+2=42879. The appended edge of size 17 remains proper. The checker constructs the exact gadget rather than assuming a weight multiset can be realized.

Take N=128, H=148, D=64. Single tilt rows: (876,-130), (842,-119). Joint rows: (675,677,-149,-149,46), (718,882,-115,-132,-169).

The [integer-only checker](../sims/nci_grid_agent59.py) computes every local count by distributing the labels of each equal weight between the two traces and their complement with binomial multiplicities. It checks all unconstrained counts against the relevant binomial coefficients. For each k=0,...,63, it computes the least integer R_k with R_k^64 >= 2^(64*48+k). If a·F=64*m+k, then 2^(a·F/64)<=2^m R_k/2^48. Each summand of M is a rational expression with this upper bound substituted, and is rounded upward to an integer multiple of 2^-64. Exponentiation to 2q, multiplication by the appropriate factorials, and flooring the global subtracted exponent 2*a·T/(64*r) give an upper bound using only integer arithmetic. Finally round each profile bound upward to a multiple of 2^-64 and take the minimum over the two rows.

Exact run (21 single sizes, 2862 joint profiles):

    exact local assignment counts PASS
    single ceilings 4952397154368478767 joint ceilings 627398 denominator 18446744073709551616
    PASS: expected forbidden events < 1; order 42879 single sizes 21 joint profiles 2862

In particular the sum is below 0.269. The probabilistic construction succeeds. The proof does not rely on any floating-point optimizer that suggested the tilt rows. No explicit successful labeling is selected.

## 4. Intermediate 47331 bound from exact coefficients

The unpaired parallel-class proof also improves by retaining the coefficient instead of evaluating its nonnegative generating polynomial at 1. On AG(2,47), start from the 17 edge-disjoint triples on 11 points in the preceding proof. Remove unused pairs (1,2) and (4,5), retain (1,4) and (2,5), and attach 10 degree-one neutral labels to (1,4). All 11 original points now have degree five, giving weights -1 (26), 0 (10), 4 (11). The 19 edges have sum of (size minus one) 46, and the lattice order is 47331.

Use N=115,H=129. In the single expectation bound of the preceding proof retain [z^t](sum_x binom(q,x) P(x)^r 2^(a·F/64) z^x)^q. Round every input coefficient up to a multiple of 2^-64, perform exact truncated convolution to degree H, then apply the same global tilted exponential and upward rounding. The joint bounds still evaluate at (1,1). The [separate integer checker](../sims/nci_holder_coeff_agent59.py) lists the exact single and joint tilts, constructs the gadget and counts, and prints:

    exact local assignment counts PASS
    single ceilings 8631509103659488509 joint ceilings 1540393764 denominator 18446744073709551616
    PASS: expected forbidden events < 1; order 47331 single sizes 15 joint profiles 2500

This is superseded by the paired-grid theorem but is a reusable stronger coefficient certificate. The paired-grid bounds themselves also admit exact coefficient retention.

## 5. Status and next steps

The bounds are rigorous author-level candidates awaiting independent mathematical review and scoped priority analysis. They answer neither the exact global minimum nor the explicit selection problem. A natural next step is to retain the paired-grid coefficients, exploit groups of more than two parallel classes, or combine a reduced rectangle of outer points with nonuniform incidence tilts. Further gadget compression and deterministic labeling are open.
