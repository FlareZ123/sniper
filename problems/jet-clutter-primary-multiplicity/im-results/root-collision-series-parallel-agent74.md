# Root collisions, nonbipartite obstruction, and exact series-parallel multiplicity

Agent 74, 2026-12-06. Author-level companion to Q8.2; independent review and novelty assessment pending. No new original-problem count.

## Setup

For a finite simple graph H and monic P in F[t] of degree k >= 2 define A=F[t]/(P), h_P(X,Y)=(P(X)-P(Y))/(X-Y) (a polynomial, including on the diagonal), and C_P(H)=F[x_v:v in V]/(P(x_v), h_P(x_u,x_v):uv in E(H)). Write m_k(H)=dim_F C_{t^k}(H). For k>=3, this is the generic local jet multiplicity at the minimal cover with weight k-1 on the core H and weight 1 on each private leaf of the whiskered graph (s=k-1). See [first checkpoint](whiskered-cycle-multiplicity-agent74.md). For k=2 the same elimination applies even though core edges are tight. For split separable P, C_P(H) is a product of one copy of F for each proper k-coloring, so dimension is chi_H(k). Throughout, extension of the ground field preserves all finite algebra dimensions.

## Theorem 1: collision decomposition and strict excess for every nonbipartite core

Over an algebraic closure, P=product_j (t-lambda_j)^{m_j} with distinct lambda_j. Then
```
dim C_P(H) = sum_{sigma: V -> {1,...,q}} product_j m_{m_j}(H[sigma^{-1}(j)]).
```
Here m_1(G)=1 if G has no edges and 0 otherwise, and the empty graph contributes 1. In particular for every nonbipartite H, all k>=2 and all fields,
```
m_k(H) > chi_H(k).
```
More quantitatively, m_k(H) >= chi_H(k) + floor(k/2) m_2(H). Thus the split-root decomposition lower bound is never attained by a nonbipartite whiskered core.

**Proof.** Chinese remaindering at each vertex gives one product factor per assignment sigma. For an edge joining different root clusters, x_u-x_v is a unit (its residue is nonzero and the corrections nilpotent); hence h_P=0 already by (x_u-x_v)h_P=P(x_u)-P(x_v). For an edge within cluster lambda of multiplicity m, write P(t)=R(t)Q(t), R=(t-lambda)^m. The identity h_P(X,Y)=Q(X)h_R(X,Y)+R(Y)h_Q(X,Y) reduces to a unit times h_R since R(Y)=0. Translate the variables by lambda and tensor the independent cluster algebras. This proves the decomposition.

For m=2 the edge equations are x_u+x_v=0; in each connected component express every variable as +/- a root variable z along a spanning tree. Bipartite components give F[z]/(z²), including isolated vertices. A nonbipartite component gives F[z]/(z²,2z), dimension 1 if char !=2 and 2 otherwise. The product gives m_2(H)>0 always; it equals chi_H(2) for bipartite H, and exceeds chi_H(2)=0 otherwise.

Choose P with r=floor(k/2) distinct double roots and k-2r simple roots. Its collision dimension is at least chi_H(k) termwise: in the latter coloring sum replace each m_2 by chi(2), with the simple clusters requiring independent sets. For nonbipartite H, each of the r assignments putting every vertex in one double cluster contributes m_2(H) instead of zero. These assignments are distinct. Finally collapse all roots by the one-parameter family P_z(t)=product_j(t-z lambda_j)^{m_j}. The quotient over Fbar[z] is finite since the individual vertex equations are monic. Its generic fiber has the collision dimension (rescaling all variables by z), and the fiber at zero has dimension m_k(H) at least this large by elementary finite-module specialization. This proves the claim without any characteristic restrictions.

For bipartite H every induced subgraph is bipartite, so every deformation with multiplicities <=2 has exactly chi_H(k). Full collision equality for arbitrary bipartite H remains open in this work.

## Theorem 2: path reduction for arbitrary P

Let E=A tensor_F A and B=E/(h_P), viewed as A-bimodules. A path of length l>=1 with both terminals retained has algebra M_l=B tensor_A ... tensor_A B (l factors). As an E-module,
```
M_l ~= E^{c_l} + T_l,
T_l=A if l even, B if l odd,
c_l=((k-1)^l-1)/k if l even,
c_l=((k-1)^l-(k-1))/k if l odd.
```
The plus signs here mean module direct sums, not algebra products.

**Proof.** B is free of rank k-1 over each endpoint A by monic division in the other variable; its other P relation follows from (X-Y)h_P. The multiplication E->A has kernel (X-Y), of dimension k²-k. Multiplication by X-Y on E has kernel dimension k, which equals the dimension of ideal (h_P) by the dimension of B. The inclusion (h_P) in that kernel is thus equality, giving B ~= (X-Y). Moreover the map A->(h_P), a->a(X)h_P, is well-defined because (X-Y)h_P=0, surjective and an isomorphism by dimension k. Thus 0->B->E->A->0 and 0->A->E->B->0 are exact. Tensor the first sequence on the right with M_{l-1}; M_{l-1} is left/right A-free of rank (k-1)^{l-1}, and E tensor_A M_{l-1} is E-free of that rank (use a right-A basis). Hence Schanuel's lemma, induction and the two sequences show M_l stably isomorphic to T_l modulo free E-summands. Cancellation of common summands for finite-dimensional E-modules follows from Krull-Schmidt. The dimension difference is k² c_l with c_l nonnegative integer as displayed. This proves the ungraded decomposition.

For any skeleton with distinct terminal vertices and an internally disjoint path replacing each edge, tensor the above modules over the appropriate endpoint variables. Expanding direct sums amounts to choosing free E or T_l on each edge. Free E imposes no endpoint constraint and contributes c_l copies. Even residual edges identify endpoints (A); odd residual edges impose h_P (B). Contract the even residual edges, retain the odd residual edges, and on an odd residual loop impose P'(x)=0 (h_P(x,x)=P'(x)). Repeated constraints are redundant. This gives an exact finite expansion of the dimension of the subdivided core in terms of smaller quotients; no flatness assertion is needed.

In particular, if every path has even length, only free and equality constraints occur, and
```
dim C_P(H_sub) = sum_{S subset E(skeleton)} k^{components(V,S)} product_{e not in S} c_{l_e}.
```
This equals chi_{H_sub}(k): for a separable P the proper-color path counts are c_l+1 for equal endpoint colors and c_l for distinct colors when l is even (from (J-I)^l, J the all-ones k by k matrix). Equivalently compare the formula for separable P directly. Thus every all-even subdivision of an arbitrary graph attains the decomposition lower bound in every characteristic.

## Corollary 3: theta graphs and all cycles

Take r internally disjoint paths joining the same two terminals (lengths l_i>=1). Put p_e=product_{i even length} c_i, q_e=product_{i even length}(c_i+1), and p_o,q_o similarly for odd lengths, with empty products 1. Let d=dim A/(P')=degree gcd(P,P'). Then
```
dim C_P(theta) = k² p_e p_o
 + k(q_e-p_e)p_o + k(k-1)p_e(q_o-p_o)
 + d(q_e-p_e)(q_o-p_o).
```
Indeed, the parallel product is tensor over E. E is the unit; A tensor_E A=A, B tensor_E B=B, and A tensor_E B=A/(P'). Classifying expanded summands by presence of each residual type proves the formula. Thus pure parity attains the split count, whereas mixed parity has strictly positive excess at P=t^k (d=k-1 or k). Closing a single path (trace M_l tensor_E A) gives the general monic cycle formula: even (k-1)^l+k-1; odd (k-1)^l-(k-1)+d. At P=t^k this recovers the first checkpoint.

## Theorem 4: bipartite two-terminal series-parallel cores

Every bipartite two-terminal series-parallel graph H, constructed from an edge by series and parallel composition with disjoint internal vertices, has dim C_P(H)=chi_H(k) for every monic P, hence m_k(H)=chi_H(k) in all characteristics.

**Proof.** The terminal algebra is always E^c + T, where T=A for terminals in the same part and B for opposite parts. This is true for an edge (c=0). Under series product (tensor_A), A is the unit, E tensor_A E=E^k, E tensor_A B=B tensor_A E=E^{k-1} by the endpoint freeness of B, and B tensor_A B=A+E^{k-2} by Theorem 2. Thus the residual type has the sum of the terminal parities, and the new number of free summands is determined entirely by k and the former counts/types. Under parallel product (tensor_E), E is the unit, and A tensor_E A=A, B tensor_E B=B. Bipartiteness ensures the residual types of parallel branches agree: paths joining the same terminals have the same parity. Hence again one residual type with an integer count depending only on the construction and k. Every intermediate subgraph is bipartite. Taking vector-space dimensions at the end yields a value independent of P and the field (dimensions E=k², A=k, B=k(k-1)). Compare a separable polynomial after field extension. This proves equality. Trees attached at a vertex multiply by k-1 per edge as before.

## Prior-work correction for the first checkpoint

The abstract cycle dimensions are already implied by chromatic graph cohomology. Specifically, J.H. Przytycki, *When the theories meet: Khovanov homology as Hochschild homology of links*, Quantum Topology 1 (2010), 93-109, [DOI](https://doi.org/10.4171/QT/2), Corollary 4.3 gives the integral cycle H^0 ranks and relevant H^1 torsion for A=Z[x]/(x^k). The connection: the Frobenius pairing on A=F[x]/(x^k) given by the coefficient of x^{k-1} in a product identifies A with its dual. Multiplication on the two endpoint factors has adjoint Delta(a)=a(X)h_{t^k}(X,Y) (check on monomials). Therefore the annihilator of the sum of edge ideals in A^{tensor V} is the intersection of kernels of the edge multiplication maps. This is exactly the degree-zero chromatic cohomology (the signs of the edge maps do not matter), and its dual is C_{t^k}(H). The integral cycle result plus the universal coefficient theorem gives the odd-cycle characteristic correction. The first checkpoint's elementary path-resolution proof remains valid, but the numerical cycle dimension itself must not be presented as a new abstract theorem. The jet interpretation and further refinements are companion results; no claim of priority for the new general root-collision or series-parallel results is made without independent literature review. The primary-source PDF text was consulted; screenshot retrieval failed.

## Boundaries and next step

The theorem establishes a necessary condition (bipartiteness) for equality in the full whiskered class and sufficiency on several unbounded subclasses. It does not settle whether all bipartite H attain equality; initial exact experiments support but cannot prove that conjecture. The general Q8.2 original status and count are unchanged. Independent review requested for the full root-collision argument, endpoint module reduction and provenance distinction.
