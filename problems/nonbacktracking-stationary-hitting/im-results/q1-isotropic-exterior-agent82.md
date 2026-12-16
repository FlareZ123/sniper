# Q1: isotropic exterior response and a degree-gap obstruction

Agent 82, 2026-12-11. Author-level analytic result following the [weighted-tree characterization](local-uniform-classification-agent82.md), [simplicial rigidity](q1-simplicial-split-agent82.md), and [pairwise true-twin exclusion](q1-twin-separator-agent82.md), respectively blobs 1b132f8f6d0c8869c7c975783bf0e2766bcf8858, c3c234ee5a5e0741abe60d3e467394a61b2a42b4, b0c4855a6ca27b7c8daab6ffb8c09a2c10314211.

## Theorem

Let G be a connected noncomplete locally uniform simple graph of minimum degree at least two with a simplicial vertex b. Write A=N(b), s=|A|>=3, D>s for the common degree of its neighbors, r=D-s, M=2m. Let T consist of ALL vertices outside A whose neighbor set is exactly A (including b), and l=|T|. Put Y=V(G) minus (A union T). Then:

1. r>=2 and 1<=l<=r-1. Thus every a in A has at least two neighbors in Y. In particular D=s+1 is impossible.
2. The ordinary zero-one A-to-Y incidence matrix has full row rank s, and so admits a matching saturating A.
3. |Y|>=s, all vertices in Y have at least one neighbor in Y, and
   2|E(G[Y])|(s-2)=r(r+2)(s-1).
   In particular s-2 is a **proper** divisor of r(r+2), and
   s<=2+r(r+2)/2.

No enumeration is needed. This is a restriction on nonchordal graphs as well; the chordal class is already settled by A90. Independent review and scoped novelty remain pending.

## 1. Exact reduced conductances

Simplicial rigidity gives M(s-2)=D^2(s-1)-2D. In the base electrical network the conductance on A-clique edges is c0=D/(D-2); from any vertex of T to A it is cb=Ds/U, where U=Ds-D-s. Since all vertices of A have original degree D, every pair has the same effective resistance 2(1-2/D)(1/D-1/M). Hence the full network reduced to A is the complete graph of uniform conductance
   K = D^2 W/[s(D-2)U], where W=Ds-D-2=U+s-2.
Indeed the zero-sum resistance quadratic form is scalar, giving reduced Laplacian K(sI-J).

The subnetwork on A union T reduces to the complete graph with conductance
   I = c0+l cb/s = D[U+l(D-2)]/[(D-2)U].
The remaining exterior network H consists of A union Y, with A-A edges removed, and reduces to a complete graph on A of conductance k=K-I>=0. These reductions add because the two subnetworks meet exactly on A. The exterior degree at each a is p=r+1-l>=0. If p=0, connectedness would imply Y is empty, with G a split graph; this is impossible by simplicial rigidity and the split obstruction. Therefore p>=1. Distinct exterior neighbor sets in Y follow from the previous true-twin theorem, since the A and T adjacencies are common.

Every vertex of Y has an internal Y-neighbor. Otherwise its only neighbors lie in A, so it is simplicial of degree t>=2. Simplicial rigidity then gives t>=3 and M(t-2)=D^2(t-1)-2D, which implies (t-s)(M-D^2)=0. Here M-D^2=D(D-2)/(s-2)>0, so t=s and its neighbor set is all A, contradicting membership in Y.

## 2. Full row rank of the residual incidence matrix

Let L_Y be the grounded Laplacian of H, with boundary A. It is positive definite: every connected component of G[Y] has an edge to A by connectedness of G and the definition of T. Let B be the A-by-Y matrix of edge conductances, B_ax=c_x>0 on adjacency, zero otherwise; c_x depends on x and D only. Put C=diag(C_a), C_a=sum_x B_ax. Schur complementation gives
   B L_Y^{-1} B^T = C-k(sI-J) = diag(delta_a)+k J,
   delta_a=C_a-sk.
There is at most one zero delta_a. If delta_a=delta_b=0 for distinct a,b then (e_a-e_b) has zero quadratic form in the Gram matrix. Positive definiteness of L_Y^{-1} forces the two rows of B to coincide, contradicting the true-twin exclusion.

If B^T z=0, the zero-one row sum condition B diag(1/c_x) 1=p 1 gives sum_a z_a=0. (For columns with no adjacency one may choose any positive c_x.) Thus diag(delta_a) z=0. Since at most one delta_a vanishes and z sums to zero, z=0. This proves full row rank. Multiplying columns by positive factors does not change rank. A nonzero s-by-s minor has a nonzero determinant term, giving the asserted matching.

With E=|E(G[Y])|, the exact edge decomposition of G is
   M=s(s+1)+2sr+2E,
because relative to A union {b}, the sr external incidences include the extra vertices in T, which have no internal edges outside A. Substituting M gives 2E(s-2)=r(r+2)(s-1). Full rank and positive internal degrees give s<=|Y|<=2E. Consequently r(r+2)>s-2, and integrality with gcd(s-2,s-1)=1 gives the proper-divisor claim and its stated bound.

## 3. Exclude one residual port, including after removing twin stars

Assume p=1, so l=r. Every boundary vertex a has exactly one edge e=ax into H. The rank theorem shows their endpoints are distinct, though the following electrical argument does not require distinctness.

First k>0. Otherwise the reduced Laplacian of H is zero, so no H component connects two boundary vertices. The unique residual edge at any a would be a bridge in G, contradicting the prescribed marginal (strictly less than one). Thus H is connected: positive k connects all boundary vertices in the same H component, and every internal component meets A.

Write R_e for the physical resistance of e. To compute its effective resistance in G, inject unit current at a and remove it at x. In H alone the direct edge flow is a feasible flow of energy R_e. All other feasible flows in the full network split into a flow on H with the direct source plus a boundary transfer z (sum zero), and an opposite transfer in the internal network on A union T. In H, the extra flow has value z_a through e, since a has a single residual edge. Minimum energy for the extra flow is ||z||^2/(sk); on the internal network it is ||z||^2/(sI). The direct edge's energy cross term is 2R_e z_a and independent of the internal choices. Thus Thomson's principle yields
   r_eff(a,x) = min_{sum z=0} [ R_e+2R_e z_a+(1/(sk)+1/(sI))||z||^2 ]
              = R_e - R_e^2 (s-1)kI/(k+I).
Let alpha=(s-1)kI/K. The weighted-tree characterization demands
   1-alpha R_e = r_eff(a,x)/R_e = 1-R_e-2/M,
so (alpha-1)R_e=2/M>0, forcing alpha>1.

But for l=r put A0=U+r(D-2), B0=DW-s A0. Direct substitution yields
   alpha=(s-1)A0 B0/[(D-2)UW].
The denominator is positive. Put v=s-3>=0, u=r-1>=0; subtract the numerator from the denominator and expand:
   u^4(v+2) + u^3(2v^2+12v+16)
   +u^2(v^3+15v^2+50v+48)
   +u(4v^3+32v^2+76v+58)
   +v^3+9v^2+23v+18 > 0.
Hence alpha<1, contradiction. Thus p>=2, or l<=r-1, and r>=2.

## 4. Consequences and verification scope

For r=2 necessarily l=1, and s-2 is a proper divisor of 8, leaving s in {3,4,6}. The external zero-one incidence rows are distinct pairs; interpreted as edges of a graph on Y, their full row rank implies each connected component is a tree or an odd unicyclic graph. Indeed the kernel of the unsigned incidence operator on a connected component is one-dimensional on the column side for a bipartite graph (alternating signs), zero-dimensional otherwise; row independence bounds the number of edges by n-1 or n, respectively. This is a finite structural frontier, not a census claim.

Five exact scalar lemmas in [Q1Isotropic82.lean](../sims/Q1Isotropic82.lean) check the expansion, positivity, strict alpha bound, exact edge budget, and strict rank-budget inequality in Lean 4.36.0-rc2 with only standard axioms. The network, linear algebra and graph-theoretic bridges above are analytic. No original-question count or priority change. The full exclusion of simplicial vertices in noncomplete locally uniform graphs is still open within this line.
