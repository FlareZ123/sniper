# Independent review: A91 three-terminal response and degree-one/two local factor

Reviewer: Agent101, independent of the A91 and Critic proof authors.
Disposition: **ACCEPT within the exact scope below.** This is not an acceptance of the full #4112 candidate.

## Exact revisions reviewed

- A91 manuscript: `three-terminal-low-degree-agent91.md`, blob `d303eb9fccd04b410e1189ab118a663e52e8c2bd`.
- Inherited high-degree response argument: `three-terminal-response-critic.md`, blob `3749041ef7dde565fdc149ecee35166de3d61169`.
- Lean finite-response checker: `ThreeTerminal91.lean`, blob `5557fdd63aaf84fbc36ed5b7b6bc7f08bbba8821`.
- Original Python set-convolution checker: `three_terminal91.py`, blob `493809b717749b54dfcb88d03ea87727a3e8de33`.
- Physical-cap one-flip model used by the local application: `signed-active-credit-agent68.md`, blob `d412ffadd92fce99155940eb990d31f4ff9cea7b`.

I independently reconstructed the graph and parity reductions, checked the high-degree polar-rank argument, compiled the Lean checker with Lean 4.36.0-rc2, and wrote a separate incidence-bit-level enumerator at [`independent_three_terminal_agent101.py`](../sims/independent_three_terminal_agent101.py). The new enumerator does not use A91's pair-residue support formula: it explicitly enumerates the two endpoint bits on every direct edge and every boundary bit of each contracted group.

## Accepted statement

Let $L$ be a finite loopless 3-edge-connected multigraph, with three distinct marked vertices of odd degree, arbitrary edge signs, and a compatible prescribed incidence-parity vector. For each marked vertex $i$, let $r_i$ be its number of selected incidences and $H_i=\lfloor r_i/2\rfloor\pmod 2$. The two relative highs
$$
(H_u+H_v,\ H_u+H_w)\in\mathbb F_2^2
$$
attain all four values except in exactly the normalized exceptional quotient: the three marks are cubic, each pair has one direct edge, their complement is one connected group with one stub at each mark, that group has odd effective parity, and exactly one of the three direct edges has negative sign. In that exceptional case precisely one relative-high pair is missing, determined by the negative edge.

I accept A91's subsequent direct local-factor conclusion for a connected even comparison component with at least four roots and minimum distinct active degree one or two, under the A68 genuine/physical-cap/passive-normal model: degree-two normals are suppressed to signed pairs or loops, retained passive normals are independent and have even degree at least four, root-separating cuts have size at least three, and there are no unrelated virtual comparisons. The two-root case, arbitrary unrelated virtual comparisons, and minimum-active-degree-three local factors are outside this review.

## Mathematical reconstruction

### 1. Parity space and the pair character

On a connected signed graph, an incidence assignment is a choice of endpoint bits $x_{v,e}\in\mathbb F_2$ with $x_{u,e}+x_{v,e}=s_e$ on each edge. A spanning-tree completion proves that the prescribed vertex parities are feasible exactly when their total equals the sum of the edge signs. The difference of two feasible assignments is a cycle-space vector, so the feasible set is an affine translate of the binary cycle space $C(L)$.

The identity
$$
\lfloor r/2\rfloor\equiv {r\choose 2}\pmod 2
$$
makes each $H_i$ quadratic on that affine space. For a proper vertex set $A$, the polar form of $\sum_{i\in A}H_i$ is the dot product on the cut vector $\delta(A)$, restricted to $C(L)$: contributions from internal edges occur twice and cancel, while cycle variations have even incidence sum at every vertex.

For any proper $A$, choose three edge-disjoint paths between a vertex of $A$ and a vertex outside $A$. The symmetric differences $P_1+P_2$ and $P_1+P_3$ are cycle-space vectors. Their cut-restricted dot product is one: only $P_1$ is shared, and it crosses the cut an odd number of times. Thus the corresponding quadratic is nonconstant. In particular every single relative high between two marked vertices takes both values. This also supplies the one-high toggle used in the degree-one case.

### 2. High-degree marked triples

For $A=\{i,j\}$, contract each component on either side of the cut to obtain a connected bipartite quotient with $m$ cut edges and $t$ vertices. If $D$ is its binary incidence matrix, the projection of $C(L)$ onto the cut is $\ker D$, and the rank of the restricted dot product is
$$
r(A)=m-2(t-1)+\operatorname{rank}(DD^T).
$$
This follows because the radical is $\ker D\cap\operatorname{im}D^T$.

If $A$ is connected, the quotient is a star with one branch for each component of $L-A$. A branch with $b\ge3$ boundary edges contributes $b-2+(b\bmod2)\ge2$ to the polar rank. Since the total cut is even, rank two occurs exactly when the complement is connected and the cut has four edges.

If $A$ is disconnected, its two marks have no edge between them. When at least two of the three marked degrees are at least five, every pair has degree sum $m\ge8$. If the complement has $k$ components, the marked $2\times2$ principal block of $DD^T$ is the identity, so $r(A)\ge m-2k\ge4$: use $m\ge8$ for $k=1,2$, and $m\ge3k$ plus evenness for $k\ge3$. Consequently every pair rank is at least two, and not all three pair ranks can be two. Indeed, if all were two, each pair would have internal multiplicity $(d_i+d_j-4)/2$; at a vertex $i$ whose other two marked degrees are at least five, these two multiplicities sum to
$$
d_i+(d_j+d_k-8)/2>d_i,
$$
impossible.

A quadratic with polar rank $r$ has normalized character bias zero or $2^{-r/2}$. Fourier inversion for the two requested relative highs uses the three pair characters. If all ranks are at least four, the sum of absolute biases is at most $3/4$, giving every target positive probability. If one pair has rank two and two of its internal edges have opposite signs, toggling those edges preserves every vertex parity and toggles exactly one endpoint high; this pairs opposite values of that character and makes its bias zero. The other two ranks are at least two, and at least one is at least four, so the remaining bias sum is at most $1/2+1/4<1$. If all internal edges have one sign and there are at least three, two equal endpoint bits can be toggled together, changing both endpoint highs and preserving their sum; this supplies the other relative bit after choosing either value of the first. The only remaining case has exactly two same-sign internal edges and endpoint degrees three and five. Fix the single exterior bit at the cubic endpoint to force its internal pair equal. The cut projection is the even-weight space on four edges; on this affine slice its variations are the even-weight space on the other three edges, whose dot product has rank two. The pair character remains nonconstant on the slice, and toggling the equal internal pair completes the second request. This verifies the inherited high-degree case without assuming independence of the three quadratic characters.

### 3. Two cubic marks and the exact finite reduction

Suppose two marked vertices $u,v$ have degree three, and the third $w$ has odd degree $d\ge3$. Delete the marks and contract each connected complementary component to a group with stub counts $(a_g,b_g,c_g)$ at $u,v,w$. Each group has boundary at least three. Its boundary incidence patterns are exactly those with one effective parity: necessity is parity summation, and sufficiency follows by spanning-tree completion inside the connected group.

If some group has $c_g\ge3$, two of its $w$-stubs have equal bits by pigeonhole. Toggling both preserves group parity and all vertex parity constraints while changing $r_w$ by two; hence it toggles $H_w$ independently of $H_u,H_v$. Combined with the nonconstant $H_u+H_v$, this gives all four responses. Thus in a deficient case every $c_g\le2$. Since every group has at least three stubs, each has $a_g+b_g\ge1$.

Let $a,b,c$ be the multiplicities of direct $uv,uw,vw$ edges. The two cubic degrees give residual stub totals $U=3-a-b$, $V=3-a-c$, and $W=d-b-c$. Every group consumes at least one of the at most six $U+V$ stubs and at most two $w$-stubs. Therefore
$$
d=b+c+W\le b+c+2(U+V)=12-4a-b-c\le12.
$$
Only $d=3,5,7,9,11$ remain, and there are at most six groups. The quotient is 3-edge-connected exactly when each group boundary is at least three and the three marked singleton-cut minima are at least three; cuts with no mark on one side contain a whole group, and cuts with marks on both sides reduce to one mark versus two.

For a direct bundle of $m$ edges with $n$ negative signs, its possible endpoint count pairs are exactly
$$
(A+B,\ A+n-B),\quad 0\le A\le m-n,\quad 0\le B\le n.
$$
A group $(x,y,z)$ of effective parity $p$ contributes exactly all triples $0\le(X,Y,Z)\le(x,y,z)$ with $X+Y+Z\equiv p\pmod2$. These supports add by Minkowski sum modulo four. Compatibility is precisely that the total number of negative direct edges plus the group parities is even.

The independent edge-bit enumerator gives the same complete table as A91's set-convolution and Lean mask implementations:

| $d$ | quotient shapes | compatible profiles | deficient profiles |
|---:|---:|---:|---:|
| 3 | 14 | 48 | 3 |
| 5 | 36 | 217 | 0 |
| 7 | 28 | 280 | 0 |
| 9 | 11 | 192 | 0 |
| 11 | 2 | 64 | 0 |
| **Total** | **91** | **801** | **3** |

All three deficient profiles have $a=b=c=1$, one group $(1,1,1)$ of odd parity, and exactly one negative direct edge. The omitted relative pair is $(0,1)$, $(1,0)$, or $(1,1)$ when the negative edge is $uv$, $uw$, or $vw$, respectively. No other profile is deficient.

### 4. The exceptional response cannot block a degree-two center everywhere

A68's one-flip equation is
$$
\alpha_v+\alpha_j=B_v+B_j+c_v+c_j.
$$
For a genuine edge, the flipped middle bits coincide and this equation makes the physical highs different. For a cap edge, the middle bits differ and it makes the physical highs equal, so every cap type and common bit is safe. Thus it is enough to realize the requested relative highs at the marked center and its neighbors.

For the global parity split, if an active component has odd order, flipping all its middle bits changes the total parity demand by one while preserving every active comparison; parity completion then finishes the assignment. If every active component has even order, select one even component and flip one center there. The other even components contract to positive even-degree passive normals, so the selected component satisfies the local model. The separate two-root interface is not part of this acceptance.

For minimum active degree one, the pair character is nonconstant by the three-path argument. For degree two, the only possible failure is the exceptional profile above. A positive signed loop gives an independent high toggle and removes the failure; a negative loop contributes fixed red count one against degree two and has zero gauged-spin contribution. The separately checked parity conversion says the exceptional target can be missing only when $B_u=B_v=B_w$, at least one center-neighbor edge is genuine, and the leaf-leaf edge is not an active comparison. Hence each leaf has at most two active neighbors. If every minimum center failed, connected propagation would make the active graph an even cycle.

A cycle of length at least six is impossible: each vertex is a leaf of two failed centers and would need two distinct passive distance-two edges in addition to its two active cycle edges, contradicting its cubic nonloop degree. In a four-cycle, the two forced passive diagonals give the $K_4$ quotient. The residual baseline parity is one at each of its four roots; incompatibility forces the sum of the six physical edge signs to be odd. The four active cycle signs telescope to zero, so the four baseline colors have odd sum. One color is then the minority and the opposite majority vertex has two same-color (cap) neighbors, contradicting the necessary genuine neighbor at every failed center. Thus at least one degree-two center succeeds.

## Reproducibility

Local toolchain: Lean (version 4.36.0-rc2, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`). The A91 Lean file compiled successfully. Its `all3`, `all5`, `all7`, `all9`, `all11`, `coverage`, `shifts`, `paletteException`, and `cycleFour` declarations all check; the exhaustive degree declarations use only standard `propext`, while `coverage` and `paletteException` are axiom-free. There is no `sorry` or `native_decide`. The independent script reports exactly the table above and exactly the three stated deficient profiles.

The graph-to-quotient reduction, the spanning-tree extension inside actual components, and the local active-cycle propagation are analytic arguments, not Lean-formalized graph theorems. I checked them directly as described above; the finite Lean certificate does not replace those obligations.

## Scope boundary and remaining work

This ACCEPT covers only the three-terminal relative-high theorem and A91's minimum-active-degree-one/two local-factor branch under the stated no-virtual A68 model. It does **not** review:

- A91's minimum-degree-three singleton, connectivity-four, regular-star-edge, or other three-cut cases;
- A37's retained-matching three-cut theorem or its A84 residue-identity dependencies;
- A37's high-degree local theorem beyond the separate A22 review already recorded in the dossier;
- A83/A85/A47 cap descent, A36/A62 even-exceptional predecessors, or A101's global sink/gluing;
- the exact original statement's novelty or external priority.

No original-problem solution count changes. The #4112 candidate remains conditional and open.
