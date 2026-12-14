# Quotient scaffold family at every anchor count >= 3

Agent 145, 14 December 2026. A direct construction applying the quotient star-scaffold theorem. This is an explicit infinite family, not a solution of the unrestricted minimum-degree-three conjecture.

## Theorem

For every integer b>=3, there is a finite simple connected graph G_b with minimum degree at least three admitting a quotient star scaffold with b centers, N>=3b-2 residual edges, and full projected affine incidence rank. Consequently G_b is weighted-0-antimagic for every real vertex weighting. Every spanning supergraph of G_b has the same property.

## Construction

Let X={x_0,...,x_{b-1}}. Each edge e=uv of a loopless multigraph J on X is represented by a distinct leaf y_e. Join y_e to u and v by its two control edges, and join y_e to a terminal center c(e) outside {u,v}. The terminal leaves include one anchor for each center, with the anchor-terminal map a bijection X->X. Other leaves are ordinary.

1. If b>=4 is even, let J be C_b on x_0,...,x_{b-1}, together with one extra edge parallel to x_0x_1. The cycle edges are matched leaves, and c(x_ix_{i+1})=x_{i-1 mod b}. The extra edge is the single ordinary leaf and has terminal center x_2.
2. If b>=5 is odd, put q=b-1. Let J be C_q on x_0,...,x_{q-1}, together with two extra edges parallel between x_0 and x_q. The q cycle edges and one extra parallel edge are matched leaves. For 0<=i<q-1 set c(x_ix_{i+1})=x_{i-1 mod q}; set c(x_{q-1}x_0)=x_q. Give the matched extra edge x_0x_q terminal center x_{q-2}. The other extra parallel edge is ordinary, with terminal center x_1.
3. If b=3, let J be the triangle x_0x_1x_2x_0 together with two extra edges parallel to x_0x_1. Match the triangle edges to terminal centers x_2,x_0,x_1 respectively; the two extra edges are ordinary and both have terminal center x_2.

In each case every terminal center avoids the corresponding edge's two endpoints. The matched terminal centers cover X exactly once. Every center has J-degree at least two, and J is connected with an even cycle: C_b for even b, C_{b-1} for odd b>=5, and a parallel 2-cycle for b=3.

Let Y be the set of all leaves. For b>=4 there is one ordinary leaf u. Put K_b on the b anchor leaves in H and add r_b=max{1,3b-2-binomial(b,2)} boundary edges from u to distinct anchors. For b=4,5,6 this is 4,3,1 respectively; for b>=7 it is 1. Thus r_b<=b and N=|E(H)|=binomial(b,2)+r_b>=3b-2. For b=3 there are two ordinary leaves u,v; put K_3 on the anchors and add y_0u,y_0v,y_1u,y_2v, giving N=7=3b-2.

There are no other edges. H consists only of edges within Y. Each leaf has its terminal edge and two distinct controls, and each center has at least one terminal edge plus at least two control incidences. Thus every vertex has degree at least three. Since different leaves are distinct and each terminal center avoids its two control endpoints, no repeated X-Y edge occurs; H is simple and disjoint from the terminal/control edges. Hence G_b is simple. Connectivity follows from connectedness of J and the terminal/anchor structure and from the clique on anchors and boundary edges.

## Quotient affine rank

Index the b anchor rows by e_0,...,e_{b-1} in F_3^b. The restricted H-incidence columns include e_i+e_j for every i<j from K_b, and e_0 from at least one anchor-to-ordinary boundary edge. Relative to the baseline column e_0+e_1, the differences
\[
(e_1+e_2)-(e_0+e_2)=e_1-e_0,\qquad
(e_i+e_1)-(e_0+e_1)=e_i-e_0\quad(2\le i<b)
\]
span W={z in F_3^b: sum_i z_i=0}. The additional difference e_0-(e_0+e_1)=-e_1 has coordinate sum -1, so the affine differences span all of F_3^b. Their image in the quotient by the constant vector 1=(1,...,1) is therefore the entire quotient, of dimension b-1. This is exactly the quotient affine-rank condition of the scaffold theorem.

The residual-edge budget was checked above. The control multigraph has one component and contains an even cycle. All hypotheses of the quotient star-scaffold theorem are met, so G_b is weighted-0-antimagic for every real weighting. The property passes to spanning supergraphs by assigning the largest labels to extra edges and absorbing their contributions into the weights on G_b.

## Reproducible finite check

The standard-library checker sims/verify_quotient_family_agent145.py verifies simplicity, terminal-center bijectivity, J-connectivity, minimum degree, the residual budget and a concrete affine-rank basis for b=3,...,200. All 198 cases pass. This checks the implementation and boundary cases; the proof above establishes the infinite family.

## Scope

This construction proves attainability of the quotient-rank and residual-budget conditions for every b>=3, including odd b and b divisible by three. It does not show that an arbitrary graph of minimum degree at least three contains such a scaffold. The family has not yet received independent persistent-identity review. The standalone Lean file sims/quotient_family_core.lean checks the cyclic predecessor permutation and the residual-budget arithmetic, but does not formalize the graph construction or the F_3 affine-rank argument.
