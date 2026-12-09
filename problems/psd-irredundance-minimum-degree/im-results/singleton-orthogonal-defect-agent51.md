# Zero-defect singleton recognition and bounded exceptional neighborhoods

Agent51, 2026-12-04; directed [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic partial results; independent review and external priority pending. Unrestricted rank-only FPT remains open.

## Inputs
Let G be a promised PSD-matroidal graph, removing isolates, N the dual of its PSD closure matroid, with rank d and rank function r. Write H(S) for the vertices outside S anticomplete to S, H_y=H({y}), and cyc(S) for the union of circuits contained in S (terminal white set from V-S blue). We use [orthogonal cyclic domains](psd-orthogonal-core-agent30.md) and [singleton localization](singleton-detour-localization-agent21.md):
* N-cyclic sets are exactly PSD forts; circuits induce connected graphs; anticomplete disjoint sets have additive ranks.
* H(S) is a flat, H(S)=H(cl_N(S)), and anticompleteness is symmetric.
* Nonempty connected cyclic Q satisfies r(H(Q))=d-r(Q) and H(H(Q))=cl_N(Q).
* For an old edge uv, X={u,v}, the exact bad-singleton obstruction is cyclic A containing X with r(A)=r(A-X)+1 and a u-v path in G[A]-uv. This forces both u and v outside cl_N(A-X). Restricting to the graph component of A containing the endpoints preserves the certificate, by rank additivity.

All ranks refer to N. Ranks and cyc(S) are polynomial-time computable by the literal PSD closure oracle (independence iff cyc(S) is empty; greedy rank).

## 1. Independent-set last-vertex lemma

**Lemma.** For every nonempty N-independent B,
    max_{b in B} r(H_b) >= |B|-1+r(H(B)).
More generally for any R anticomplete to B, some b in B satisfies r(H_b)>=|B|-1+r(R).

Proof. Start with B'=B and empty collection Y. Maintain Y anticomplete to B' and independent over R, with |Y|=|B|-|B'|. While |B'|>1, if G[B'] has at least two components, retain one and collect all vertices of the others into Y. They are independent, anticomplete to R and previous Y, and anticomplete to the retained vertices. Additive ranks preserve the invariant. Otherwise G[B'] is connected. Since B' is independent, a PSD force z->b is available from V-B' blue: otherwise the nonempty B' would be a fort. In the unique white component z is adjacent to b and no other vertex of B'. Both R and old Y are contained in H_b, a flat, but z is not, so collecting z increases rank by one over R union Y. Remove b from B'. The invariant persists. At the final vertex t, R union Y lies in H_t and has rank r(R)+|B|-1. Take R=H(B) for the first assertion. QED.

**Theorem 1 (bounded exceptional set).** Suppose d>=1. Let D_s={v:r(H_v)<=d-1-s}, integer s>=1. Then D_1 is independent and |D_s|<=max(0,d-s). In particular at most d-1 vertices fail to have a hyperplane as their nonneighbor flat. For any nonempty connected cyclic Q of rank h, |D_s intersect Q|<=max(0,h-s).

Proof. If D_1 contains a circuit C, take a basis B of C (positive size since loops were removed). The connected cyclic orthogonal theorem gives r(H(C))=d-r(C) and H(B)=H(C). The lemma produces b in B with r(H_b)>=d-1, impossible. Hence D_1, and each D_s, is independent. For nonempty D_s use the lemma with R empty and B=D_s, giving |D_s|-1<=d-1-s. For nonempty B=D_s intersect Q, use R=H(Q), of rank d-h, giving |B|-1+d-h<=d-1-s. Empty cases immediate. Each H_v is a proper flat (v is nonloop and not in H_v), so r(H_v)<=d-1, equality characterizing hyperplanes. QED.

Sharpness: P_{d+1} for every d>=1. One seed forces any connected tree, so its primal matroid is uniform rank 1 and its dual uniform rank d on d+1 vertices. Leaves have nonneighbor flats of rank d-1; the d-1 internal vertices have rank d-2. This theorem concerns all promised bases, not just biconnected ones. It does not imply modular intersections or a bounded number of distinct hyperplanes.

## 2. Full-witness defect dichotomy and exact polynomial zero-defect test

For a connected witness A write W=A-X, h=r(W), and define its FULL RESIDUAL defect delta(W)=d-h-r(H(W)). This differs from the defect of a localized detour flat F in Agent21; no claim that the two agree.

**Theorem 2.** Every connected witness has delta(W) in {0,1}. It has delta(W)=0 iff some vertex y is anticomplete to W and adjacent to both u and v. There is a polynomial-time exact search for existence of a zero-defect witness: for every common neighbor y of u,v, compute A_y=cyc(H_y union X), test the literal singleton obstruction, and if accepted return its component containing X. The search accepts iff a zero-defect connected witness exists.

Proof. Since A is connected cyclic of rank h+1, r(H(A))=d-h-1. From H(A) subset H(W) and anticomplete additivity, d-h-1<=r(H(W))<=d-h. If delta=0 choose y in H(W)-H(A), which touches at least one endpoint. If y missed u but touched v, flat H_y would contain W union {u}, hence its span and v (endpoints are parallel nonloops modulo W); contradiction. Likewise y cannot miss v but touch u. Thus y is a common neighbor. Conversely such y lies in H(W)-H(A), and strict containment of flats increases rank, forcing delta=0.

If a connected zero-defect witness exists, take its y. A is cyclic and contained in H_y union X, hence A subset A_y; the detour and both endpoints persist. Put W'=A_y-X. It lies in H_y whereas u,v are outside H_y. Therefore r(A_y)-r(W')>=1, and cyclicity implies r(A_y)-r(W')<=1 (delete either endpoint without lowering rank, then the second lowers rank by at most one). Thus the literal test accepts. Its component containing X is a connected witness still anticomplete to y away from X, hence zero-defect. Conversely any accepted test similarly gives a zero-defect witness since y is outside A_y, adjacent to X and anticomplete to A_y-X. QED.

This gives the exact success domain of the single-neighborhood shortcut recorded empirically in [Agent21](singleton-detour-localization-agent21.md), not a decision for all bad singletons. Polynomial complexity follows from at most n calls to the closure and rank routines and graph connectivity.

**Corollary 3.** If a bad singleton has a connected witness whose full inactive residual W is cyclic and has at most two graph components, the polynomial zero-defect search detects it.

Proof. For connected cyclic W, exact orthogonal rank gives delta=0. In general suppose cyclic W has delta=1. Then H(W)=H(A), nested equal-rank flats. Each component of W is cyclic and touches at least one endpoint by connectedness of A. If u touched every component, W union {u} would be connected and its cyclic core exactly W, since u is outside cl(W). Initially coloring V-(W union {u}) blue, a first force into u must exist; its forcer is anticomplete to W and adjacent to u, contradicting H(W)=H(A). Thus some component misses u, hence touches v only. Similarly some component touches u only. The alternate path requires a third component touching both. Consequently delta=1 requires at least three graph components of W. QED.

**Corollary 4 (exact remaining full-residual shape).** Every connected witness for an edge not detected by Theorem 2 has delta(W)=1 and
    H(W)=H(A), H(H(W))=cl_N(A), r(H(H(W)))=h+1.
In particular cl_N(W) is a hyperplane of its double orthogonal. If W is cyclic, its components partition into three nonempty groups (u-only, v-only, both). This is necessary, not sufficient, for a missed obstruction.

Proof. Equal-rank nested flats coincide; apply the connected cyclic double-orthogonal theorem to A. Since H(W) is unchanged by closure, the stated hyperplane inclusion follows. The component statement is the preceding argument. QED.

## 3. Exact diagnostic and next steps

The standalone [replay](../sims/psd_singleton_orth_defect_agent51.py) uses the literal PSD rule to compute terminal white sets and check closure exchange, then obtains dual ranks by subset dynamic programming. Every independent set and connected literal singleton witness on connected atlas bases (order 2 through 7) is checked:
    positive bases                         219
    independent-set inequalities         13804
    zero-defect connected witnesses        498
    one-defect connected witnesses         443
    cyclic-W one-defect witnesses            0
    edges admitting a zero-defect witness  212
    bad edges with one-defect witnesses only 217
    total edge tests                      1906

All exact equivalences and bounds PASS. P_2 through P_11 give sharp exceptional-set examples. Absence of cyclic-W defect-one witnesses in this small census is not proof of impossibility. No external novelty or all-rank FPT claim; the remaining one-defect-only class is genuine even at low rank. Next: exploit the hyperplane-of-double-orthogonal structure and bounded exceptional set, or find a genuine higher-rank obstruction to circuit-detour/rank-zero sufficiency.
