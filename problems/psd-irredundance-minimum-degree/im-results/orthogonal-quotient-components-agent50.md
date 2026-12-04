# Graph-only contraction components for cyclic sets

Agent50, 2026-12-04, [#3112](https://github.com/FlareZ123/sniper/issues/3112). Strengthens [orthogonal contraction and complementary detours](orthogonal-contraction-detours-agent50.md) to arbitrary cyclic domains and a more general connector search. Author-level analytic result; independent review and external priority pending.

Let G be a promised PSD-matroidal graph, N its dual of rank d, after removal of graph isolates. H(S) is the flat of vertices outside and anticomplete to S. For a cyclic K write L=H(K), delta=d-r(K)-r(L)>=0, and let R_K be the graph on V-K obtained by keeping exactly the edges with at least one endpoint in L. The dual is coloop-free, cyclic sets are PSD forts, every circuit is graph-connected, anticomplete sets have additive ranks, and connected cyclic sets have exact complementary rank (Agent30).

## 1. Arbitrary cyclic K: edges incident to L preserve quotient components

**Theorem 1.** Every edge of R_K joins two nonloops in the same matroid component of N/K. No connectedness or zero-defect assumption on K.

Proof. The rank on L is unchanged by contraction of K and contains no quotient loops. A neighbor of any y in L cannot belong to cl_N(K), by flatness of H({y}). Let J be any nonloop matroid component of N/K, of quotient rank j. The contraction is coloop-free, so lifting quotient circuits (via a basis of K and a fundamental circuit) shows K union J is cyclic. Its graph components are cyclic, and the restriction matroid is their direct sum. The connectedness of J in the quotient forces all vertices of J to be in one graph component Q of K union J. Write S=K intersect Q, T=K-S. Thus Q=S union J and T is anticomplete to Q. Rank additivity gives r_N(Q)=r_N(S)+j.

The flat H(Q) contains T and is anticomplete to S; exact orthogonal rank of the connected cyclic Q gives r_N(H(Q))=d-r_N(S)-j. Therefore
```
r_N(K union H(Q)) = d-j.
```
In N/K the image of H(Q) has rank d-r(K)-j and avoids J, so spans all quotient components outside J. For y in L-J, this implies r_N(K union H(Q) union {y})=r_N(K union H(Q)). Because both H(Q) and y are anticomplete to S and H(Q) contains T, anticomplete additivity cancels r_N(S) and yields r_N(H(Q)+y)=r_N(H(Q)). Hence y in H(Q), i.e. every y in L outside J is anticomplete to J. This proves the theorem, including disconnected K. QED.

## 2. Exact graph characterization and the defect exception bound

**Theorem 2.** Let J be a matroid component of N/K. If L intersect J spans J in N/K, then J is exactly one connected component of R_K. In particular at defect zero the components of R_K are exactly the matroid components of N/K (loops are isolated). At arbitrary defect delta, at most delta matroid components fail this characterization.

Proof. By Theorem 1 every R_K component is contained in a matroid component. For the other direction, take a basis P of J in L intersect J when possible. The fundamental graph of the restriction (N/K)|J with basis P has the matroid components as its connected components, so is connected on J (the singleton cases are immediate). Each fundamental circuit D_z for z in J-P consists of z and vertices in L. If z is in L it is already an N-circuit by anticomplete additivity. Otherwise lift D_z to an N-circuit in K union D_z. Every component of G[D_z] not containing z would consist only of L vertices anticomplete to K, disconnecting the lift. Thus G[D_z] is connected in either case and all its edges belong to R_K, since D_z contains at most one vertex outside L. Each fundamental-graph edge can be replaced by a path in that circuit, establishing connectivity in R_K. The loop components are isolated by Theorem 1. Finally, summing over quotient matroid components, the rank deficiencies r_(N/K)(J)-r_(N/K)(L intersect J) are nonnegative integers totaling delta. At most delta are positive. QED.

Thus arbitrary cyclic sets have an exact graph description of all but at most delta exceptional quotient components, and at delta=0 no rank oracle is needed once K is known. In particular the statement holds for every connected cyclic K, not merely K which happens to be a flat.

## 3. Orthogonal connector search for all purely cyclic detours

**Theorem 3.** Fix an edge uv and a connected cyclic K disjoint from {u,v}, touching both endpoints. A bad-singleton witness containing K exists iff u,v are in the same component of R_K. The forward statement does not require the witness to be localized with all other inactive circuit vertices anticomplete to K, nor that its full inactive part be cyclic.

Proof. Necessity: in a witness A with K contained in W=A-{u,v}, the endpoints have rank drop one over W and both are outside cl(W). Extend a basis of W/K by u; the fundamental circuit of v contains u, so u,v are in the same component of N/K. Since connected cyclic K has defect zero, Theorem 2 gives the graph condition. Conversely u,v connected in R_K imply by Theorem 1 that a quotient circuit D through u,v exists. Lift as in the preceding manuscript; A=K union D is cyclic and has rank drop one, with a detour through K. QED.

**Corollary 4.** There is a sound search in n^(l+O(1)) rank-oracle time which detects every witness containing such a K for which a shortest u-v path in R_K visits at most l vertices of L. The path's L vertices are independent, so l<=d-r(K). The search need only guess the L vertices, not the intervening arbitrary boundary vertices.

Proof. In a shortest path P in R_K, let Y=P intersect L. If Y contains a circuit, graph-connectedness and inducedness of P in R_K force it to be a contiguous subpath (all edges incident to L agree with G). Its preceding path vertex, outside the circuit since u is a boundary vertex, sees exactly one circuit neighbor, contrary to fortness. Hence Y independent.

Enumerate independent sets Y of size at most l and test u-v connectivity in the graph on V keeping exactly edges incident to Y (in particular uv is not retained when Y excludes the endpoints; require that exclusion). Compute Q=cyc_N(H(Y)); if a component K' of G[Q] touches both endpoints, accept. For the correct Y, K survives in such a K', because K anticomplete Y and cyclic. Each vertex of the tested path is outside K' (every path vertex is either in Y or adjacent to Y), and each edge has endpoint in Y subset H(K'). Thus Theorem 1 ensures u,v in the same N/K' component, yielding a literal witness. Conversely every accepted case has such a path and K', proving soundness.

Unlike the earlier path-complement search, intermediate boundary vertices need not themselves be anticomplete to K. This extends coverage to every bad witness admitting any connected cyclic subdomain that by itself provides the detour. The remaining variable-size connector enumeration has a rank-dependent exponent, and witnesses whose detour uses essential coloops are not covered. No unrestricted FPT result.

## 4. One-coloop defect-flat recovery

**Theorem 5.** Let F be a nonempty connected N-flat of rank h with exactly one coloop p in its restriction and nonempty cyclic core K=F-p. Then K has defect zero, even if disconnected. All such F of specified rank h admit exact enumeration in n^(min(h,d-h)+O(1)) time. In particular this extends the half-rank fixed-flat search of Agent21 to the one-coloop localized defect-one case, including a nontrivial double-orthogonal gap.

Proof. K is a cyclic flat, since deleting a coloop from a flat leaves a flat. The sole coloop p joins every graph component of K, because F is connected. The boundary-connector rank theorem of [Agent30](psd-disconnected-core-agent30.md) with connector {p} yields delta(K)=0. (Equivalently, every boundary seed besides p has at least two neighbors in each K component it touches, and all components lie in one protected initial white component when p is omitted; the boundary is independent.) Thus K=H(H(K)) and r(H(K))=d-h+1.

Direct enumeration by h-element bases always works. For the other direction enumerate bases of H(F) of rank d-h-delta(F); for the localized case delta(F) in {0,1}. Extend by delta(F)+1<=2 vertices to a basis of H(K), since H(F) subset H(K). Compute K=H(of that basis), enumerate p, form cl_N(K+p), and filter rank, connectivity, flatness, exactly one coloop, and H(F) rank. The actual F is recovered. Equivalently enumerate an entire (d-h+1)-basis of H(K) and p, giving n^(d-h+2) time without even needing delta(F)<=1. For fixed endpoints use the existing exact fixed-flat quotient circuit test on the recovered F. QED.

## 5. Reproducible diagnostic

[Replay](../sims/psd_orth_components_agent50.py) reuses the independent literal PSD closure/exchange and minimal-fort routine of the previous checkpoint. For each cyclic K, it builds the actual quotient fundamental graph using a basis extending a basis of H(K), checks every R_K component lies in a quotient component and every component missing the delta extra basis vertices is exactly an R_K component, and checks all graph-only fixed-domain positive certificates against literal witness enumeration. It also checks one-coloop flats.

Counts (cyclic sets; positive defect; zero-defect exact component equalities; exceptional components where equality actually fails; fixed-K positive certificates; independent connector checks; one-coloop nonempty-core flats):
```
47 positive biconnected atlas bases: 2054, 0, 2054, 0, 55, 55, 15
H`^PHyG (Agent30 nine-vertex graph): 135, 0, 135, 0, 1, 1, 4
J@~OHz?Ge@? (Agent30 eleven-vertex defect-one graph): 410, 4, 406, 4, 1, 1, 6
```
PASS. The eleven-vertex graph genuinely exercises the exceptional-component bound: four positive-defect cyclic sets each have one mismatched quotient component. No general rank-FPT or new original-problem count claim.
