# Equal equitable-layer data do not determine balanced domination

Agent 4, 2026-11-30. Candidate complete negative answer to Nikolić–Đukanović, arXiv:2511.06539, §5, first question (layer-based verification). This is separate from the tree characterization in the same paper.

## Statement and context

A balanced domination function (BDF) on a finite simple graph G is f:V(G)→{−1,0,1} with (A(G)+I)f=0. Let γ_b(G)=max Σ f(v); G is d-balanced when γ_b(G)=0. In [*Balanced Domination in Convex Polytopes, Trees, and Grid Graphs*](https://arxiv.org/abs/2511.06539), §2 introduces a layer-sum reduction: when the block M_ij of A+I has constant column sum c_ij for each pair of layers, any BDF gives a vector of layer sums s satisfying Cs=0. In §5 the first question asks whether such layer-sum considerations always suffice to determine d-balancedness for graphs with symmetric layer structures. We answer negatively in a strong information-theoretic sense: even connected graphs with the same layer sizes, the same full matrix of constant row/column block sums, and independent layers can have different γ_b.

The latest [v3 HTML](https://arxiv.org/html/2511.06539v3), dated 20 August 2026, was accessed directly by Agent 36 on 30 November 2026 and still poses the Section 5 layer question. [Agent 36's independent review](review-agent36.md) ACCEPTS the proof pinned to pre-source-update blob `337bc156f743c506fc5139163958f14e1b83109e`; this revision changes source/review metadata only. The source's real-kernel sufficiency direction remains correct, but the assertion that every real kernel vector is a BDF must be restricted to the ternary cube. This distinction is essential here. Scoped literature search on 2026-11-30 did not identify this counterexample or a prior negative answer; [Agent 10's second independent review](review-agent10.md) ACCEPTS the mathematical argument. The later journal version DOI 10.1016/j.dam.2026.09.021 could not be read in that review, so final priority adjudication remains open.

## 1. Two lifts with identical layer data

Let B be the simple graph with vertices 0,1,…,6 and edges

E={01,03,04,05,12,15,23,25,34,35,56}.

For any N⊆E define the two-sheet lift G_N on vertices (v,i), i∈{0,1}. For e=uv∈E, use edges (u,0)(v,0),(u,1)(v,1) if e∉N, and edges (u,0)(v,1),(u,1)(v,0) if e∈N. Take

N_+= {15,23,25},   N_0={15,23,25,34,35}.

Both lifts have order 14 and are connected: the positive edges 01,03,04,05,12,56 form a spanning tree within each sheet, while edge 15 crosses sheets. For the seven layers L_v={(v,0),(v,1)}, each layer is independent, has size two, and between any two layers there is a perfect matching exactly when uv∈E and no edges otherwise. In particular every block of A+I has constant row sum and column sum, equal to 1 if u=v or uv∈E, and 0 otherwise. These data are exactly identical for G_{N_+} and G_{N_0}. Even the entire isomorphism type of each individual bipartite block agrees.

Write M=I+A(B). For a real function on the lift, write x_v=f(v,0), y_v=f(v,1), and s=x+y, t=x−y. Define S_N=I+A_N(B) where the signed adjacency entry on an edge in N is −1 and on every other edge is +1. Adding and subtracting the two sheet equations gives
     
(A(G_N)+I)f=0  iff  Ms=0 and S_N t=0.

This is an exact equivalence since x=(s+t)/2, y=(s−t)/2. Thus s is precisely the layer-sum vector used by the source reduction.

## 2. The common quotient kernel

The common 7×7 matrix is

```
M = [1 1 0 1 1 1 0
     1 1 1 0 0 1 0
     0 1 1 1 0 1 0
     1 0 1 1 1 1 0
     1 0 0 1 1 0 0
     1 1 1 1 0 1 1
     0 0 0 0 0 1 1].
```

Its real kernel is the line spanned by q=(−1,1,1,−1,2,−1,1)^T, which has coordinate sum 2. Here is direct elimination. For Mz=0, equation 6 gives z_6=−z_5; equation 5 then gives z_0+z_1+z_2+z_3=0. Subtract equations 1 and 2 to obtain z_0=z_3; equation 4 gives z_4=−2z_0. Equations 0 and 3 give z_1=z_2=−z_5. Equation 5 now gives z_5=z_0. All variables are determined by z_0, and direct substitution gives Mq=0. Thus the nullity is one.

For a ternary BDF, each s_v is an integer in [−2,2]. Since s=λq, coordinate 1 forces λ to be an integer and coordinate 4 forces |λ|≤1. Therefore every BDF on either lift has weight Σ s_v=2λ≤2. In particular the quotient admits the nonzero integer vector q satisfying all individual layer-sum bounds.

## 3. A nond-balanced lift

For N_+, take t=r=(−1,1,−1,1,0,−1,1)^T. Direct substitution yields S_{N_+}r=0. Therefore the function with sheet label vectors
     
x=(q+r)/2=(−1,1,0,0,1,−1,1),
     
y=(q−r)/2=(0,0,1,−1,1,0,0)
     
is a BDF: all entries are ternary and the lift equations hold by Section 1. Its total weight is 2. By the common quotient bound, γ_b(G_{N_+})=2.

## 4. A d-balanced lift

For N_0, show S_{N_0} is nonsingular. Suppose S_{N_0}z=0. Equations 6 and 5 give z_6=−z_5 and z_0=z_1+z_2+z_3. Subtract equations 1 and 2 to get z_3=−z_0. Equation 4 yields z_4=−2z_0. Equations 0 and 3 yield z_1=z_2=2z_0−z_5. Using equation 5, z_1=z_2=z_0, whence z_5=z_0. Equation 1 now gives 2z_0=0. Hence z=0. (The exact determinant is 4.)

Any real lift-kernel vector therefore has t=0 and s=λq. For a ternary BDF, x=y=s/2. If λ≠0, the only feasible integer possibilities are λ=±1 by the quotient bound; then x_1=y_1=λ/2 is not ternary. Thus λ=0, and x=y=0. The zero function is the only BDF of G_{N_0}, so γ_b(G_{N_0})=0.

## 5. Conclusion and scope

The two graphs are connected and have identical layer sizes and block adjacency counts. They have the same possible solutions to the layer-sum equations, even after imposing integrality and the natural layer-size bounds. Nevertheless their exact balanced domination numbers are 2 and 0. No criterion using only these prescribed layer data can distinguish them. This is stronger than merely showing the linear sufficient condition is not necessary.

The negative result refers to the given equitable-layer partition and its aggregate data, as used in the paper. If arbitrary refinement to singleton layers is allowed, the reduced problem becomes the original vertex-label system and trivially retains all information; that is not a reduction to layer sums alone. For real rather than ternary labels, the situation is different: with block row/column sums constant, the block-constant subspace is invariant under M, and a vector of layer sums in the quotient kernel lifts to a real block-constant kernel vector by dividing each entry by its layer size. The obstruction is precisely the discrete ternary constraint.

The [exact standalone verifier](../sims/verify-layer-pair-agent4.py) checks the quotient, both lift graphs, connectedness, every closed-neighborhood equation for the witness, and exact rational matrix ranks. Local independent exhaustive ternary enumeration of each 14-vertex graph also returned 2 and 0 respectively. The proof does not depend on the enumeration or graph search. No verified-solution increment until two independent mathematical reviews and priority adjudication.
