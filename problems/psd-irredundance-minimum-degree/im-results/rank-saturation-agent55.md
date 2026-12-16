# Orthogonal-flat saturation of connected subdivision obstructions

Agent55, 2026-12-05, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). New author-level analytic reduction. No independent review, external priority, or numbered-original count is claimed. In particular unrestricted rank-only FPT recognition is still open.

## Setting and result

Let G be a promised PSD-matroidal graph with no isolated vertices, N its dual matroid, and d its rank. Write r for dual rank, cl for matroid closure, H(S) for vertices outside and anticomplete to S, and cyc(S) for the union of circuits in S. We use the established properties that cyclic sets are PSD forts, circuits induce connected graphs, anticomplete sets have additive ranks, H(S) is a flat depending only on cl(S), and a nonempty connected cyclic S has r(H(S))=d-r(S). See [orthogonal cyclic domains](psd-orthogonal-core-agent30.md) and [singleton localization](singleton-detour-localization-agent21.md).

For a nonempty fixed edge pattern I, put X=V(I). A connected literal obstruction A is cyclic, contains X, satisfies r(A)-r(A-X) >= |X|-|I|, and G[A]-I is connected. This is the connected case of the exact old-residual criterion of [Agent3](psd-subdivision-global-agent3.md) and [Agent50](psd-singleton-reduction-agent50.md). For a singleton I={uv} we may always restrict to the component containing the endpoints, with rank drop exactly one.

**Theorem 1 (rank ascent and split-flat normal form).** Given any connected literal obstruction A of exact rank drop q=r(A)-r(A-X), in polynomial graph/rank-oracle time one can obtain a connected literal obstruction A' containing A, retaining q, and having the following properties. Put W=A'-X, F=cl(W), R=H(A'), L=cl(F union R).

* A'=F union X and W=F-X.
* The flat L has rank d-q and is the **disjoint union F union R**. Its two sides are anticomplete, and N|L is their direct sum.
* The full obstruction closure D=cl(A') is H(R), and L intersect D=F.
* The number of inactive coloops (elements outside cyc(W)) never increases under the construction. In particular cyclic inactive residuals stay cyclic.

If the starting A maximizes rank among connected literal obstructions of drop q, only inactive closure saturation is needed. There are at most d-r(A) strict rank increases. This is not a bounded-nullity normal form: the number of cyclic inactive elements may increase.

**Proof.** Write W=A-X, a=r(A), f=r(W), F=cl(W), and R=H(A). Enlarge A to F union X. Every new vertex z in F-A is in a circuit contained in W+z, because W spans z and N is loopless. The circuit meets W and induces a connected graph. Thus the enlarged A is connected and cyclic, preserves the original connectivity after deletion of I, and keeps both its rank and the rank of W. Also H(A) is unchanged because it depends only on span. We continue to write A,W for the saturated sets.

By the connected cyclic orthogonal theorem, r(R)=d-a. The sets R and cl(A) are anticomplete: for each y in R the flat H(y) contains A and hence cl(A). Consequently their ranks add, and F and R are anticomplete. The flat L=cl(F union R) has rank f+d-a=d-q. Its join with D=cl(A) spans N, so submodularity gives r(L intersect D)<=r(L)+r(D)-d=f. Since F is a flat contained in that intersection, L intersect D=F. Symmetry gives D subset H(R); the latter has rank at most d-r(R)=a by anticomplete additivity, hence D=H(R).

If L=F union R, we have the desired normal form. Otherwise select any z in L-(F union R). It is outside D by the intersection identity. Choose a basis B_F of W (which spans F), and a basis B_R of R. Their union is independent and spans L. The fundamental circuit E of z over B_F union B_R contains elements of both bases; otherwise z would belong to F or R. It lies entirely outside X: B_F is inactive, R is anticomplete to A, and z is outside D. Set A_new=A union E. Then A_new is cyclic and connected, and all old paths avoiding I persist. Its rank increases because z is outside D. Its inactive residual W_new lies in L and contains W. The quotient rank of X over L is q, since L union X spans N and r(L)=d-q. Hence

    q = r(L union X)-r(L)
      <= r(W_new union X)-r(W_new)
      <= r(W union X)-r(W) = q.

The first and last inequalities are diminishing returns for matroid rank. Thus the exact drop is unchanged. Every newly added inactive element is covered by E or by an inactive saturation circuit; no previously cyclic inactive element becomes a coloop. The inactive coloop count is nonincreasing.

Repeat the inactive saturation and mixed-element step. Each mixed-element step raises rank by at least one, so after at most d-a such steps the process stops. Each flat, orthogonal, basis and fundamental circuit is obtainable by polynomially many rank/graph operations. A rank-maximal input cannot admit a mixed-element step. The final direct sum follows from anticomplete rank additivity on every pair of subsets of F,R. QED.

## 2. Consequences for singletons and rich matroid lines

**Corollary 2 (all-nullity structural restriction).** Fix a bad singleton uv not detected by the [exact zero-defect neighborhood test](singleton-orthogonal-defect-agent51.md). It has a connected witness A=F union {u,v}, with F a flat excluding u,v, such that

    R=H(F)=H(A),    D=H(R)=cl(A),
    L=F disjoint-union R is a hyperplane of N,
    H(L)=empty,     L intersect D=F.

Here N|L is the direct sum on its displayed sides. If the original inactive residual was cyclic, F may be taken cyclic; no nullity-two, minimum endpoint-circuit, or shortest-path slack assumption is needed.

Indeed Theorem 1 preserves singleton obstruction status and drop one. Cyclicity of A forces both endpoints outside F (deleting either alone does not lower rank). The zero-defect test is complete for connected witnesses of defect zero, so the resulting witness has defect one, i.e. H(F)=H(A)=R. Since H(R)=D and R is anticomplete to D, H(L)=H(F) intersect H(R)=empty. This isolates an unrepresented hyperplane; an orthogonal-neighborhood hyperplane cannot survive in the missed class. In the nonspanning case the hyperplane splits into two nonempty anticomplete flats, rather than merely having a rank-additive basis.

**Corollary 3 (spanning normalization).** Suppose every rank-two flat of N contains at least three distinct parallel classes. Then every connected literal obstruction with nonempty inactive residual has a spanning connected literal obstruction of the same drop. In the singleton case the inactive residual is necessarily nonempty. The statement also holds whenever N has no disjoint nonempty anticomplete flats of combined rank d-q whose union is a flat.

Proof. In the normal form of Theorem 1, F has positive rank because the inactive residual is nonempty and N is loopless. If R were nonempty, choose f in F and y in R; they are independent. The line cl({f,y}) is contained in the flat L. A point on this line not parallel to f or y is in neither F nor R, because either inclusion would force the other basis point into that flat. This contradicts L=F union R. Hence R is empty and r(A')=d. The second version follows directly from the split-flat conclusion.

Combining this with the [cyclic-defect complementary-path theorem](singleton-cyclic-defect-path-agent51.md) proves a polynomial-time singleton search that detects every edge admitting a connected witness with cyclic inactive residual on a line-rich promised PSD base, even if the original witness has arbitrarily large corank: saturation preserves cyclicity and gives a spanning witness, and the complementary-path theorem requires only two enumerated labels in the spanning defect-one case. The rank-rich property itself can be tested using the polynomial rank oracle and pair closures. This is a sufficient search class, not an unrestricted singleton decision: essential inactive coloops may persist. We do not assume that a general PSD matroid is a vector matroid or that an arbitrary projective representation gives a PSD base.

## 3. Targeted literal replay

[Replay](../sims/psd_rank_saturation_agent55.py) independently computes literal PSD terminal white sets and checks the dual rank axioms and equality of cyclic cores before testing the new construction. Nine small positive bases, including the published 9- and 11-vertex defect examples and binary polarity inputs, give 2,068 connected fixed-support witnesses (139 singleton; others two-edge patterns), 12 actual strict rank ascents (all in the two-edge patterns), 119 nonspanning normalized outputs (20 singleton), 11 cyclic-inactive singleton inputs and 36 line-rich nonempty-inactive outputs. Every exact rank, fundamental circuit, split-flat, coloop and connectivity check passes. This is targeted new-mechanism evidence, not a census of bad edges. The analytic ascent also covers singletons; no strict singleton ascent was sampled here. No empirical claim of unrestricted FPT.

Remaining: find the split hyperplane in FPT time without a supplied witness, or eliminate essential inactive coloops and the missing-hyperplane case. The earlier nullity-two earliest-shell and escape-pool results concern different normal forms and are not superseded.
