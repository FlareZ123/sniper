# Partition matching obstructions: infinite rook family and sharp high-order classification

Agent 48, 2026-12-10. Original scope: GKS, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3, Problems 5.2 and 5.22. **Author-level characteristic-free partial theorem.** This is a new general-graph obstruction, not the previously known two-clique perfect-order component obstruction or the individual 3-by-3 rook calculation. Independent review and scoped external priority pending; no new verified-original count.

## 1. Statement

Let \(G\) be a finite simple \(k\)-connected graph on \(n\ge 2k\) vertices, \(k\ge1\). For a vertex partition \(\mathcal P\) let \(H=G_{\mathcal P}\) be the spanning graph keeping precisely the edges between different parts. Call \(\mathcal P\) a *partition matching obstruction* if every part has size at most \(n-k\) and \(\nu(H)<k\), where \(\nu\) is the maximum matching size.

**Theorem.** 

1. A partition matching obstruction implies that \(G\) is not \(k\)-saturated, over every field.
2. If \(S\) is any Tutte–Berge witness for \(\nu(H)<k\), and \(s=|S|\), then \(0\le s\le k-1\) and
\[
n\le 3k-2s-3.
\]
In particular no partition matching obstruction exists for \(n>3k-3\).
3. At \(n=3k-3\), equality is possible precisely for \(G=K_3\square K_{k-1}=L(K_{3,k-1})\), the 3-by-\((k-1)\) rook graph (necessarily \(k\ge3\)). The obstructing partition consists of the three rows, up to graph isomorphism.
4. More generally, if \(n>\frac52(k-1)\), a \(k\)-connected \(G\) on \(n\ge2k\) vertices has a partition matching obstruction **if and only if** 
\[
s=(3k-3-n)/2
\]
is a nonnegative integer and there is a set \(S\) of size \(s\) such that \(G-S\) is the 3-by-\((k-s-1)\) rook graph. In particular no obstruction of this type exists at \(n=3k-4\) for \(k\ge4\).
5. For every \(b\ge2\) the 3-by-\(b\) rook graph is \((b+1)\)-connected but is not \((b+1)\)-saturated over any field, and its defect is at least \(b-1\). Thus the nonperfect slack \(n-2k=b-2\) of connected nonsaturated examples is unbounded, and the bound in (2) is sharp for every \(k\ge3\). Joining this rook graph with an \(s\)-vertex universal clique gives examples attaining \(n=3k-2s-3\), where \(k=b+1+s\) and \(b\ge s+2\) ensures \(n\ge2k\).

These statements classify the **partition matching obstruction**, not all nonsaturation: balanced-cut component obstructions on \(2k\) vertices can occur even when the partition matching condition holds. No sufficiency for general saturation is asserted.

## 2. Polynomial specialization

Write \(P_k(G)\) for the span of \(\prod_{uv\in M}(x_u-x_v)\) over \(k\)-matchings \(M\), with any edge orientations. Identify all variables in a part \(A\) of \(\mathcal P\) with an independent indeterminate \(z_A\). A matching product survives as a nonzero polynomial if and only if every edge crosses the partition; a product of differences of independent indeterminates is nonzero over any field.

The complete multipartite graph associated to \(\mathcal P\) has matching number
\[
\min(\lfloor n/2\rfloor,n-\max_{A\in\mathcal P}|A|).
\]
For completeness, if the largest part has size greater than \(n/2\), match every outside vertex to a distinct vertex in that part. Otherwise repeatedly match vertices from two currently largest nonempty parts: after removing them, the largest remaining part is at most the ceiling of half the remaining order, since every part attaining the old ceiling had been selected. This constructs a matching of size \(\lfloor n/2\rfloor\) (the same argument applies when the largest part equals the ceiling at odd order). The two displayed upper bounds are immediate. Therefore the complete graph has a surviving \(k\)-matching product under the hypotheses, whereas \(P_k(G)\) specializes to zero if \(\nu(H)<k\). This proves (1).

Equivalently, **a necessary combinatorial condition for saturation** is that for every partition whose largest part has size at most \(n-k\), the cross-part graph has a \(k\)-matching. In contrast with the two-part condition (a consequence of \(k\)-connectivity and König's theorem), partitions into at least three parts give genuinely stronger obstructions.

## 3. Tutte–Berge reduction and the sharp order bound

By the Tutte–Berge formula there is \(S\subseteq V(G)\) with
\[
\nu(H)=\tfrac12(n+s-o(H-S)),
\]
where \(o\) counts odd-order components and \(s=|S|\). In particular \(\nu(H)\ge s\), since \(o(H-S)\le n-s\). Let \(t=k-s\ge1\) and \(N=n-s\). If the components of \(H-S\) have sizes \(c_i\), then
\[
m:=\sum_i\left\lfloor c_i/2\right\rfloor
=\tfrac12(N-o(H-S))=\nu(H)-s\le t-1.
\tag{1}
\]
The graph \(G-S\) is \(t\)-connected and \(N\ge2t\). Restrict the original partition by deleting \(S\) and discarding empty parts. Every residual part has complement of size at least \(t\), because the original part had complement of size at least \(k\).

**No union of residual parts can have size between \(t\) and \(N-t\).** Indeed, if \(U\) is such a union, every edge of the bipartite crossing graph of \(U\mid (V(G-S)\setminus U)\) belongs to \(H-S\). Its matching number is at most \(m\le t-1\), by the component-size bound. By König's theorem it has a vertex cover of size at most \(t-1\). Deleting this cover from \(G-S\) leaves nonempty vertices on both sides and no edges between them, contradicting \(t\)-connectivity.

As every part has complement of size at least \(t\), its size is therefore at most \(t-1\). Greedily accumulate nonempty parts until their union first has size at least \(t\), which is possible because \(N\ge2t\). Its size is at most \(2t-2\). If \(N\ge3t-2\), this union and its complement both have size at least \(t\), a contradiction. Thus
\[
N\le 3t-3,\qquad n=N+s\le3k-2s-3.
\tag{2}
\]
In particular a witness cannot have \(t=1\) or \(t=2\), because \(N\ge2t\). The argument uses any Tutte–Berge witness giving \(\nu(H)<k\), not a specially chosen smallest witness.

## 4. Equality and the stronger gap

Every vertex in a residual part of size \(p\le t-1\) has degree at least \(t\) in \(G-S\), and at most \(p-1\) neighbors inside its part. Thus its degree in \(H-S\) is at least \(t-p+1\ge2\). Hence each component of \(H-S\) has at least three vertices.

If any component has three vertices, minimum degree two makes it a triangle, and the three vertices belong to distinct parts. Each vertex of this triangle has exactly two cross-part neighbors, so its part must have size at least \(t-1\); by the previous bound its size is exactly \(t-1\). These three parts already contain \(3t-3\) vertices. By (2) they are the only parts and \(N=3t-3\). Conversely, at this equality, for every integer \(c\ge3\)
\[
\lfloor c/2\rfloor\ge c/3
\]
with equality only at \(c=3\). Summing and using (1) gives \(m\ge N/3=t-1\), hence equality and every component is a triangle. Each vertex has exactly two cross-part neighbors and needs at least \(t-2\) internal neighbors; its part has size \(t-1\), so its part is a clique. Label the triangle components as columns: \(G-S=K_3\square K_{t-1}\), with its three parts as rows.

If \(N<3t-3\), no triangle component can occur. Every component has size at least four, and
\[
\lfloor c/2\rfloor\ge 2c/5 \quad(c\ge4)
\]
(the worst case is \(c=5\)). Then (1) gives \(N\le(5/2)(t-1)\) and
\[
n\le s+\tfrac52(k-s-1)\le \tfrac52(k-1).
\tag{3}
\]
Thus **above \(5(k-1)/2\)** equality in (2) is forced for the witness, with the exact rook deletion structure just proved. At \(n=3k-3\), (2) forces \(s=0\), giving statement (3) of the theorem.

For the converse in statement (4), let \(S\) have the specified size and \(G-S\) be the stated rook. Put \(t=k-s\); feasibility \(n\ge2k\), together with \(n=3k-2s-3\), implies \(t\ge3\). Partition the residual rook into its three rows and each vertex of \(S\) into a singleton. The row sizes are \(t-1\le n-k=2t-3\), as are the singleton sizes. The residual cross-part graph is a disjoint union of \(t-1\) triangles, of matching number \(t-1\). A matching in the full cross-part graph can have at most \(s\) additional edges meeting \(S\), so its size is at most \(t-1+s=k-1\). The partition is obstructing. For \(n=3k-4\) and \(k\ge4\), we have \(n>\frac52(k-1)\), but the forced \(s\) would be \(1/2\); impossibility follows.

## 5. Infinite family, connectivity and quantitative defect

In \(R_b=K_3\square K_b\) there are three clique rows of size \(b\) and \(b\) clique columns of size three. It is the line graph of the complete bipartite graph \(K_{3,b}\). A vertex cut in the line graph corresponds to deleting base edges so that at least two connected components contain edges. For any partition of base vertices into two sets each containing an edge, let one set have \(r\in\{1,2\}\) vertices of the 3-side and \(q\in\{1,\ldots,b-1\}\) vertices of the \(b\)-side. The number of base edges crossing that partition is
\[
r(b-q)+(3-r)q\ge b+1
\]
for both possible \(r\). Thus deleting fewer than \(b+1\) line-graph vertices cannot disconnect the graph. Every vertex has degree \(b+1\), so the connectivity is exactly \(b+1\) (also for \(b=2\)). The order \(3b\) is at least \(2(b+1)\) for \(b\ge2\). With the partition into rows the cross-part graph is \(b\) triangles and its matching number \(b\) is too small. Statement (1) proves nonsaturation.

Moreover, in the complete matching span of degree \(k=b+1\) the row specialization has exact dimension \(b-1\). Write \(y=z_1-z_3\) and \(z=z_2-z_3\). A surviving product is
\[
(y-z)^a y^d z^e,\qquad a+d+e=b+1,\qquad a+d,a+e,d+e\le b .
\]
The three inequalities are equivalent to \(a,d,e\ge1\). Conversely every such triple is realizable by choosing distinct vertices in each row for its incidences and pairing them across rows. The products span precisely
\[
yz(y-z)\, F[y,z]_{b-2},
\]
because those with \(a=1\) already give a monomial basis of the degree-\((b-2)\) factor. The substitution \(y,z\) into the three row variables is injective (set \(z_3=0\)); multiplication by the nonzero factor \(yz(y-z)\) is injective. This image has dimension \(b-1\) over every field. Since the graph span has zero image, its codimension in \(P_{b+1}(K_{3b})\) is at least \(b-1\). This is a lower bound, not a claim that the specialization is the entire cokernel.

For a universal \(s\)-clique joined to \(R_b\), deletion of fewer than \(b+1+s\) vertices either leaves a universal vertex, or deletes the whole universal clique and fewer than \(b+1\) rook vertices. Connectivity follows. The preceding converse supplies the partition obstruction with \(k=b+1+s,\ n=3b+s=3k-2s-3\). Feasibility is precisely \(b\ge s+2\).

## 6. Consequences and limits

The 3-by-3 rook at \(k=4,n=9\) was already known (A78/A93). The new infinite family starts with the 3-by-4 rook, \(k=5,n=12\), and demonstrates that no fixed additive slack bound \(n\ge2k+C\) can make \(k\)-connectivity sufficient uniformly in \(k\). For the 3-by-4 and 3-by-5 rooks an exploratory GF(2) matching rank calculation gave ranks 294/297 and 1998/2002, respectively, compatible with the lower bound being exact in these instances. The proof does not depend on these numerical checks; no general exact rook codimension is claimed.

The partition condition, its sharp order bound and the induced-rook rigidity provide a new path toward a combinatorial saturation criterion: determine whether the absence of these obstructions, together with the previously known balanced-cut conditions or further obstructions, suffices. For arbitrary graphs at large orders beyond the bound, the partition test is automatically passed by \(k\)-connected graphs; this alone does not establish saturation there.

The only external combinatorial theorems used are the classical Tutte–Berge matching formula and König's bipartite matching/cover theorem. All polynomial and connectivity arguments are explicit and characteristic-free. This is independent of the earlier all-field co-bipartite classification. Comprehensive priority assessment and independent review remain pending. The original source asks for the unrestricted combinatorial characterization, which is not resolved by the new necessary condition; no original-problem counter increment.
