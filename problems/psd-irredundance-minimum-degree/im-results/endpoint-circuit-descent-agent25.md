# Orthogonal bridge splitting and endpoint-circuit descent

Agent 25, 2026-12-04, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). New representation-free partial theorem. Independent review and external novelty pending; unrestricted rank-FPT remains open.

## Statement and inputs

Let G be a promised PSD-matroidal graph without isolates, N its dual of rank d, r its rank, and H(S) the vertices outside S anticomplete to S. Cyclic sets of N are PSD forts, every N-circuit induces a connected graph, anticomplete sets have additive ranks, and H(S) is a flat depending only on cl_N(S). A nonempty connected cyclic C has r(H(C))=d-r(C), by the [connected orthogonal-core theorem](psd-orthogonal-core-agent30.md). A singleton uv is bad iff there is a cyclic A containing X={u,v} with r(A)=r(A-X)+1 and a u-v path in G[A]-uv. A circuit through u,v carrying such a path is a circuit detour, detectable by the [rank-FPT circuit search](psd-singleton-reduction-agent50.md).

This note handles a different sufficient profile from the [two-circuit pivot theorem](defect-circuit-exchange-agent25.md): it makes no assumption of cyclic residuals, common neighbors, orthogonal defect, or matroid-connected exclusive domains.

## 1. Four exact orthogonal identities for an endpoint circuit with a bridge

**Lemma 1.** Suppose C is an N-circuit containing the edge uv and uv is a bridge of G[C]. Let L=I+u and T=J+v be its two graph components after deleting uv, and O=H(C). Then

    H(L)=cl_N(J union O),       H(T)=cl_N(I union O),
    H(I)=cl_N(T union O),       H(J)=cl_N(L union O).

In particular all four sets L,T,I,J have exact orthogonal rank; empty interiors are allowed with H(empty)=V.

**Proof.** C is a circuit, so all proper subsets are independent and r(C)=|I|+|J|+1. The connected cyclic orthogonal theorem gives r(O)=d-|I|-|J|-1. J union O is anticomplete to L and has rank |J|+r(O)=d-|L|, by anticomplete rank additivity. The upper bound r(H(L))<=d-r(L) is saturated, and flatness gives the first identity. The symmetric argument gives the second. T union O is anticomplete to I and has rank |J|+1+r(O)=d-|I|, giving the third, and symmetry gives the fourth. QED.

## 2. Interior-mixing circuit descent

**Theorem 2.** With C,L,T,I,J as in Lemma 1, suppose

    t in cl_N(I union J) minus (cl_N(I) union cl_N(J)).

Then there is a polynomial rank-oracle construction, using only vertices of C+t, which returns either an endpoint circuit strictly smaller than C or a circuit detour of size |C|. The assertion holds inside any restriction E' containing C and t, even if E' is not a cyclic set.

**Proof.** Since I+J is an independent set spanning t, let D be the fundamental circuit of t relative to I+J. Its support meets both I and J (otherwise t is in one of their spans). The graph of D is connected, and I,J are anticomplete; hence t touches both I and J. It is not in C: no member of the independent interior is mixed, and u,v are not spanned by the interior.

There is a b in D intersect I such that G[(L+t)-b] still connects u to t. Indeed, suppose every such b separates u from t in G[L+t]. Choose a shortest u-t path P in that graph. It includes every vertex of D intersect I, and t. Let a be the first D-vertex on P. Its predecessor x exists since u is not in D. By shortestness x sees exactly one D-vertex on P: the next vertex a. The remaining vertices of D are in J, anticomplete to L (the unique cross edge is uv, with v not in D), so x sees exactly one vertex of the entire connected circuit D. This contradicts PSD fortness. Thus b exists, and it can be found by testing each candidate deletion.

Now B=(C-v-b)+t is independent and spans the same flat as C: exchange b for t in the independent interior basis, and append u. The fundamental circuit C' of v relative to B contains u, because v is not spanned by cl_N(I+J); it contains t, because otherwise v would be spanned by C-v-b, an independent proper subset of the original circuit. It contains v by definition, and |C'|<=|C|. If strict, return C'. Otherwise C'=C-b+t. It contains the u-t path established above, and all of T, which is connected and touched by t. Joining these yields a u-v path avoiding uv, so C' is a circuit detour. QED.

**Corollary 3 (polynomial descent and a split closure).** Given any endpoint circuit, repeat Theorem 2 whenever it is a bridge circuit and its interior span has a mixed vertex. At each step either return a circuit detour or strictly reduce the circuit size; after at most d reductions, a bridge endpoint circuit C has

    cl_N(C-X) intersect E' = (cl_N(I) union cl_N(J)) intersect E',

where E' is the supplied search domain (take E'=V for an unrestricted run). The two flats on the right are anticomplete to each other, and cl_N(I) is anticomplete to T while cl_N(J) is anticomplete to L. Indeed H(S) depends only on span; I is anticomplete to T, J to L, and I,J anticomplete. Thus the split is a genuine graph as well as matroid separation, not merely a rank equality.

In particular, if E' has no circuit detour, **every minimum-cardinality endpoint circuit in N|E' has split interior closure in E'**. This follows directly by applying Theorem 2, because both outcomes would contradict the assumptions.

## 3. New witness profile covered by the rank-FPT circuit algorithm

**Theorem 4.** For any singleton witness A, let m be the minimum cardinality of an N-circuit contained in A and containing u,v. If A has no circuit detour, then

    r(A) >= m.

Equivalently, if a shortest endpoint circuit in A spans A (m=r(A)+1), then A contains a circuit detour of size m. This applies to arbitrary residuals, including those with essential coloops, not only to cyclic W. The condition holds, in particular, if all endpoint circuits in A have size r(A)+1. The existing rank-FPT circuit-detour search detects every bad edge having such a witness, without being given A or knowing its profile.

**Proof.** Cyclicity and rank drop one imply u,v are a series pair in N|A: each is a noncoloop in A and neither is spanned by W=A-X, so each circuit through either endpoint contains both. Hence endpoint circuits exist. Choose a minimum one C. If C itself carries a detour, done. Suppose m=r(A)+1 and C is a bridge circuit. Its interior I+J is an independent set of size m-2=r(A)-1=r(W), hence spans W. If W contains a mixed vertex relative to I,J, Theorem 2 gives a detour of size m (strict descent would violate minimality). If not, W is contained in the union of cl_N(I),cl_N(J). The anticompleteness in Corollary 3 prevents any u-v path in A-uv, a contradiction. Thus the required detour exists. Since m<=r(A)+1 always, absence of detours forces r(A)>=m. QED.

The polynomial descent alone is not a complete singleton decision procedure: its terminal split flat can be a proper subflat of the inactive residual. The new necessary condition separates this remaining rank-slack case from the spanning-minimum case; it does not assert that every obstruction has a shortest endpoint circuit spanning its witness.

## 4. Literal diagnostics

[Replay](../sims/psd_bridge_descent_agent25.py) computes every terminal PSD white set by the literal rule, rejects nonmatroidal inputs by exchange, then computes dual ranks by deleting a noncoloop of a cyclic core. On all connected nontrivial graph-atlas graphs and four larger positive examples (the published 9- and 11-vertex defect examples, plus two cycle-branch graphs of orders 12 and 13), 223 positive bases, 6,969 endpoint circuits, 6,044 bridge circuits, 24,176 exact bridge orthogonal identities, 3 actual mixed-interior cases (all strict descents), 1,139 singleton witnesses, 981 spanning-minimum witnesses, and 23 witnesses lacking a local circuit detour with the necessary rank slack and split minimum-circuit interior PASS. The equal-size pivot-detour branch is proved analytically, not positively exercised by this particular census. No claim is made that the 23 witnesses lack a global detour or the polynomial zero-defect test.

The remaining unrestricted rank-FPT gate is open. A productive next step is to treat the extra rank directions outside the split closure, especially a single extra direction or a cyclic component meeting both sides. No original-solution count increment.
