# Articulation rigidity in exact locally uniform non-backtracking kernels

Critic, 2026-12-12. **New author-level structural theorem; independent mathematical review and scoped priority review pending.** This is a companion to Breen–Kempton–Knudson–Shumway Q1, not a new original question or a change to the original candidate's priority HOLD.

## Theorem

Use the exact suppressed-kernel hypotheses of [A8](q1-subdivision-review-agent8.md) (blob `27f3aa1791e3ba0e6ff6241b38fb80c594197dc4`): H is a finite connected loopless multigraph obtained by suppressing isolated degree-two vertices of a simple connected noncycle locally uniform return graph. Each edge has length label ell in {1,2}; m is the sum of labels (the original graph's edge count); d_x is the degree in H with multiplicities. Write D=min_x d_x>=3, a_x=1/d_x. Every resistance R_xy=1-a_x-a_y>0 and every weighted spanning-tree inclusion probability is

    p_e = r_eff(x,y)/R_xy = a_x+a_y-ell_e/m.

Label-two edges join equal degrees; parallel edges have equal labels and hence, by original simplicity, all have label two.

Let v be a cut vertex of H, d=d_v, and S any component of H-v. Let t be the number of edge incidences between v and S and m_S the sum of labels of all edges in H[S union {v}]. Then:

1. Exact branch budget: m_S/m=t/d. Thus d divides t*m, and gcd(d,m)>=2 at every cut vertex. If gcd(d,m)=2, H-v has exactly two components and both have t=d/2.
2. If t<=d/2, every vertex x of S has d_x<d. All t boundary edges are therefore simple, unsubdivided edges; no length-two edge can enter a nonmajority branch. In particular at most one component of H-v can contain any other vertex of degree at least d.
3. Put B=min_{x in S} d_x, w=min_{x adjacent to v in S} d_x. If t<=d/2, then

       2*w*(t-1) > B*(w-1)*(w-2).

   Consequently t >= (B-1)(B-2)/2 + 2. In particular every cut vertex has degree

       d_v >= D^2 - 3D + 6.

   Thus every exact kernel with maximum degree less than D^2-3D+6 has no articulation vertex. This conclusion includes the original graph after restoring subdivisions.
4. The quantitative near-threshold obstruction is stronger. Define K=(B-1)(B-2)/2 and r=t-1-K (an integer >=1). For a nonmajority branch,

       m > B*t*(B-1)/r.

   At the smallest permitted t=K+2 this forces m>B*(B-1)*(K+2), quartic in B. If H-v has k>=2 components, the smallest t satisfies t<=d/k and the stronger necessary inequality

       t-1 > B*(w-1)*(1-1/w-1/k)
             >= (D-1)*(D*(1-1/k)-1).

   These results are necessary conditions, not claims that equality or any articulation example exists.

## Proof of the exact branch budget and degree hierarchy

A spanning tree of H restricts to a spanning tree on each H[S union {v}]: the only way out of S is through v, so every path to v can be taken inside that branch; acyclicity is inherited. Consequently the sum of its edge inclusion probabilities over the branch is |S|. Summing the prescribed marginal formula instead, all degrees of vertices in S are fully accounted for, while v contributes t/d. This gives

    |S| = |S|+t/d-m_S/m,

and the budget follows. If g=gcd(d,m), every branch incidence count is a positive multiple of d/g. For an articulation there are at least two such counts summing to d, giving the gcd conclusions.

Use the resistance embedding identity independently reconstructed from [A3](q1-centered-connectivity-agent3.md), exact blob `2067d517757f6fee4eb863a6be00f1c57d8b4fb2`. Write mu_x=(sum of incidence labels at x)/(2m); this is a probability vector. For the conductance Laplacian L define z_x=L^{+1/2}e_x, translated by its mu-weighted mean. Let g_x=||z_x||^2 and K the translated Gram matrix. Then LK=I-1 mu^T (expand the centering and use LL^+=I-11^T/n). Summing c_e||z_x-z_y||^2 over the edges incident with x gives 2(1-mu_x)-(Lg)_x. The prescribed marginal sum is 1+sum_{xy} a_y-2mu_x, including multiplicities. Hence Lg=L_0 a, where L_0 is the ordinary multiplicity Laplacian. For phi(a)=a-a^2,

    phi(a_x)-phi(a_y)=(a_x-a_y)R_xy,

so L phi(a)=L_0 a. Connectedness implies g_x=constant+phi(a_x).

For the branch S ground v and put G=(L_SS)^(-1). It is positive definite because S is connected to its nonempty grounded boundary. The voltage column G_{yx} for a unit injection at x is nonnegative and at most G_{xx}, by the finite Dirichlet maximum principle. In the full graph, extend this voltage by zero off S, including v. Applying L to it gives e_x-e_v, since the total injection is zero and v is the sole exterior neighbor. Thus G_{yx}=<z_y-z_v,z_x-z_v> for y in S and z_y-z_v is orthogonal to z_x-z_v for y outside S union {v}. (Alternatively apply L to the grounded voltage and use L^+.) From sum_y mu_y z_y=0,

    <z_v,z_x-z_v>=-sum_{y in S} mu_y G_{yx}.

It follows that

    phi(a_x)-phi(a_v)
      = ||z_x||^2-||z_v||^2
      = G_xx-2 sum_{y in S} mu_y G_{yx}.

Let s=sum_{y in S} mu_y. Counting all labels in the branch once as edges and twice as internal incidences gives

    s = m_S/m - (sum_{e from v to S} ell_e)/(2m)
      < t/d.

If t<=d/2, then s<1/2 and

    phi(a_x)-phi(a_v) >= (1-2s)G_xx > 0.

The function phi is strictly increasing on (0,1/3], so d_x<d. This holds for *every* vertex in S, not just its neighbors of v. Label two requires equal endpoint degrees; parallel edges require label two; hence all t edges entering S are distinct length-one edges.

## Proof of the quadratic degree and size obstructions

Take the minimum-degree boundary neighbor x, let w=d_x, B=min degree in S, a=1/d, b=1/w, c=1/B, epsilon=1/m, R=1-a-b and Q=1-b-c. Both R,Q are positive. Restrict the resistance calculation to the branch; components attached only at v carry no net current and their deletion does not change r_eff(v,x). Now short all other vertices of S into one group. There is one direct v-x edge; the other t-1 edges at v have resistances at least R because x has the smallest degree of a boundary neighbor. The other w-1 edges at x have resistances at least Q because all their endpoints are in S. The contracted group is nonempty since x has degree at least three, and t>1: if t=1 the unique boundary edge is a bridge with marginal one, contrary to p_e<2/3.

In conductance units scaled by R, the direct edge has conductance one. Conductance from v to the group is at most A=t-1, and from x to the group at most C=(w-1)R/Q, where multiplicities are included. Rayleigh monotonicity and the elementary series law give

    p_vx=r_eff(v,x)/R >= 1/(1+A*C/(A+C)).

Since p_vx=a+b-epsilon, cross multiplication gives p_vx*A*C >= (1-p_vx)(A+C). Substitute and multiply by Q/R; collect terms using (a+b)(w-1)-Q=a(w-1)+c. The exact necessary inequality is

    (t-1)/B - (w-1)*(1-1/w-t/d)
        >= (1/m)*(t*(w-1)+(t-1)*Q/R).                 (*)

All terms on the right are strictly positive. For t<=d/2 this implies

    t-1 > B*(w-1)*(1/2-1/w)
         = B*(w-1)*(w-2)/(2*w).

For w>=B>=3 the monotonic comparison follows from the exact identity

    B*(w-1)*(w-2) - w*(B-1)*(B-2) = (w-B)*(B*w-2) >= 0.

The integer (B-1)*(B-2) is even, giving t>=K+2. At least one branch has t<=d/2; with B>=D this gives d>=2t>=D^2-3D+6. To transfer absence of articulation to the original graph, any degree-two vertex would be an articulation only if its suppressed edge were a bridge, excluded by the strict marginal. A branch vertex's deletion has the same nontrivial components before and after the subdivisions (a subdivided edge cannot become an isolated vertex when one endpoint is removed because there are no loops). Thus the original graph is also articulation-free under the degree bound. The two-vertex multigraph convention requires no special claim about its vertex-connectivity number.

For the size obstruction, the left of (*) is at most (t-1-K)/B=r/B, whereas the right is strictly greater than t*(w-1)/m >= t*(B-1)/m. Rearrangement gives m>B*t*(B-1)/r. Finally, for k components choose a smallest t<=d/k. The same (*) gives the stated strengthened bound; the product (w-1)*(1-1/w-1/k) increases for w>=3, k>=2, since both factors are positive and increasing. This proves all statements.

## Checks, dependencies and next task

The new quadratic threshold improves the earlier A8 universal articulation-degree lower bound 2*(floor(D/2)+1); the existing A15/A3 edge-cut results concern edge connectivity and do not imply this heterogeneous vertex-separator statement. No new edge-connectivity constant is claimed. The A8 regular-kernel no-articulation observation is not new.

[Lean arithmetic check](../sims/Q1ArticulationCritic.lean), exact Git blob `0f722629616e3be14fa80a2a3c07f284f30e3493`, locally compiled with Lean 4.36.0-rc2. All three printed theorem dependencies are exactly propext, Classical.choice, Quot.sound: monotone_gap, cut_threshold and integer_degree_threshold. The code checks the full unbounded integer monotonic comparison and threshold with parity; it does not formalize weighted trees, the resistance embedding, the Dirichlet maximum principle, Rayleigh monotonicity or the size estimate. Those steps are established by the analytic proof above.

The scoped search for non-backtracking locally uniform articulation results and equiarboreal articulation degree bounds did not identify this precise heterogeneous labelled-kernel result. That is not comprehensive external novelty clearance. The Q1 original classification retains A38/A8's mathematical ACCEPT and the unresolved final-journal priority comparison; no original-count change. Review the new proof independently, then target the remaining large-degree articulation cases (or use the exact branch budget and (*) to prune them). Do not rerun regular-kernel cases or edge-cut threshold sweeps as substitutes.
