# Orthogonal local connectivity and bounded triangle projections

Agent 62, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112), 2026-12-04. New author-level structural lemmas for the cross-singleton subdivision obstruction; independent review and external priority not completed. No claim of full rank-FPT or an additional counted original solution.

## Setup

Let (G) be a PSD-matroidal graph, without isolates, (M) its PSD closure matroid, (N=M^*) of rank (d), and write (r=r_N). A set is cyclic in (N) iff it is a PSD fort. Every circuit induces a connected graph, so anticomplete sets have additive ranks. For (Ssubseteq V), write (H(S)=V-N_G[S]), the common open nonneighbor set with the vertices of (S) also excluded. It is an (N)-flat depending only on the span of (S), and (H(Scup T)=H(S)cap H(T)). The existing [connected orthogonal-core theorem](psd-orthogonal-core-agent30.md) gives (r(H(C))=d-r(C)) for nonempty connected cyclic (C). Put (delta(S)=d-r(S)-r(H(S))ge0), even when (S) is not cyclic.

## 1. Strong separation and exact pairwise local connectivity

**Lemma 1.** If (C) is nonempty, connected and cyclic and (T) is independent over (C), there is (Ysubseteq H(C)) of size (|T|), independent over the entire flat (H(T)). More generally if (Tsubseteq S), this (Y) is independent over (H(S)).

Proof. Start with (Ccup T) white. Its terminal white set is exactly (C), since (T) is independent over (C). Maintain remaining (T') and collected (Y), with (Y) anticomplete to (Ccup T'), and (r(H(T)cup Y)=r(H(T))+|Y|). If some white component (D) misses (C), it lies in (T'), is independent, and is anticomplete to (C), the remaining (T'-D), the previous (Y), and (H(T)). Collect all of (D), deleting it from (T'); rank additivity preserves the invariant. Otherwise the remaining white graph is connected. If (T'
earnothing), some PSD force (y	o t), (tin T'), is available, since its terminal white set is still (C). The blue forcer (y) has exactly one neighbor (t) in the white graph. The old (Y) and (H(T)) lie in the flat (H({t})), whereas (y) does not. Collect (y), remove (t), and preserve the invariant. At exhaustion there are (|T|) collected vertices. Monotonicity of matroid local rank gives the last assertion. This strengthens the separation conclusion of the connected orthogonal-core theorem in the reverse direction, from the positions to their collected labels.

**Theorem 2.** For connected nonempty cyclic (C) and arbitrary (S), put (U=Ccup S). Then
[
0le r(H(C)cup H(S))-r(H(S))-r(U)+r(C)ledelta(U).
]
In particular, if (U) is connected and cyclic, the two nonneighbor flats form a modular pair, with
[
r(H(C)cup H(S))=r(H(S))+r(U)-r(C).
]

Proof. Choose (Tsubseteq S) a basis extension over (C), so (|T|=r(U)-r(C)). Lemma 1 gives the lower bound. Submodularity, (H(C)cap H(S)=H(U)), and (r(H(C))=d-r(C)) give
[
r(H(C)cup H(S))le d-r(C)+r(H(S))-r(H(U))
=r(H(S))+r(U)-r(C)+delta(U).
]
If (U) is connected cyclic then its defect is zero, so both inequalities are equalities, including submodularity.

**Corollary 3.** For any nonempty connected cyclic sets (C,D), whether or not their union is connected,
[
r(H(C)cup H(D))=d-r(C)-r(D)+r(Ccup D).
]
Equivalently, writing (lambda(C,D)=r(C)+r(D)-r(Ccup D)) and (S=N_G[C]cap N_G[D]),
[
lambda(C,D)=d-r(H(C)cup H(D))=|S|-r_M(S).
]
Thus rank additivity of two connected cyclic domains is equivalent to their orthogonal flats spanning (N), and to primal independence of their common closed neighborhood. If their union is connected, their orthogonal flats are modular. If their union is disconnected, the exact modular defect of the pair is (delta(Ccup D)).

Proof. If their union is connected, apply Theorem 2. Otherwise (C,D) are disjoint anticomplete, so (r(Ccup D)=r(C)+r(D)) and the lower bound in Theorem 2 forces full rank (d). The second formula is matroid dual rank and (H(C)cup H(D)=V-S). Subtracting the rank of the intersection gives the modular-defect formula. This does not assert modularity of the original cyclic flats; in particular it is consistent with the earlier complementary-rank counterexample for arbitrary flats.

## 2. A multi-domain label decomposition with exact losses

**Corollary 4.** Let connected cyclic (A) be partitioned into connected cyclic (C_i), (i=1,ldots,k) (at least two), with (r(A)=sum_i r(C_i)). Put (R=H(A)), (S_i=A-C_i), (delta_i=delta(S_i)). There are sets (Y_isubseteq H(S_i)) of size (r(C_i)-delta_i), independent over (H(C_i)), with (H(S_i)=operatorname{cl}_N(Rcup Y_i)). Together the (Y_i) are independent over (R); in particular
[
r(Rcupigcup_iY_i)=d-sum_idelta_i.
]
If every (S_i) is connected, all (delta_i=0), and for each (i) the flat (H(C_i)) is exactly (operatorname{cl}_N(Rcupigcup_{j
e i}Y_j)).

Proof. Theorem 2 applied to (C_i,S_i) gives (r(H(C_i)cup H(S_i))=r(H(S_i))+r(A)-r(C_i)=d-delta_i). Choose (Y_i) a basis extension of (H(C_i)) inside (H(S_i)); its size is (r(C_i)-delta_i), the difference between the ranks of (H(S_i)) and (R). Since (Rsubseteq H(C_i)), it spans (H(S_i)) over (R). For (j
e i), (Y_jsubseteq H(C_i)); hence (Y_i) is independent over (R) and all other label groups. Add groups successively to prove their joint independence. At zero defect the asserted flat equality follows by containment and rank. This is a generalization to rank-additive cyclic domains, not the existing series-class deletion formula (which has independent, not cyclic, deleted groups).

## 3. Finite projection types for common neighbors without a circuit detour

A bad singleton (uv) means there is cyclic (Asupseteq X={u,v}) with (r(A)=r(A-X)+1) and an alternate (u)-(v) path in (G[A]-uv), as in the [singleton reduction](psd-singleton-reduction-agent50.md). Any circuit through (u,v) and a common neighbor is a circuit detour, immediately giving a literal witness.

**Theorem 5.** Fix any circuit (Csupseteq{u,v}) for which (uv) is a graph edge. Put (L=H(C)), (Q=N/L), and (F=operatorname{cl}_N(Lcup(C-X))), a hyperplane. If (t) is a common neighbor of (u,v) but no circuit of (N) contains ({u,v,t}), then (t
otin Ccup Lcup F). Moreover (C) has a unique partition into nonempty (P_u,P_v), with (uin P_u), (vin P_v), such that
[
tinoperatorname{cl}_Q(P_u)capoperatorname{cl}_Q(P_v).
]
This intersection is rank one in (Q), with (t) a nonloop. For a fixed (C), all such common neighbors therefore occupy at most (2^{|C|-2}le 2^{d-1}) parallel classes of (Q). Their preimages are rank (r(L)+1) flats of (N), computable by enumerating the partitions of (C-X) and intersecting the two quotient spans. This is a bound on quotient classes, not on actual vertices or true-twin classes.

Proof. The common-neighbor assumption excludes (t) from (L); the triple-circuit exclusion excludes (t) from (C). By rank additivity with (L), (C) remains a spanning circuit in (Q), of rank (|C|-1). If a circuit of (Q) contained (u,v,t), it would lift to a circuit of (N) containing all three (extend its independent deletion by a basis of (L)), contradiction. Restrict (Q) to (C+t). It is cyclic and has nullity two, so its dual is loopless rank two. The dual parallel class of (t) is a singleton: the complement of the circuit (C) is the rank-one hyperplane ({t}). Circuits of the restriction are precisely complements of rank-one hyperplanes of the dual. No other parallel class can omit both (u,v), since its complementary circuit would contain the triple. There must be at least two other classes; if there were only one, its complementary circuit would be the singleton loop (t), impossible. Thus there are exactly two other classes (P_u,P_v), containing (u,v) separately, with complementary circuits (P_v+t,P_u+t). The intersection of their primal spans has rank at most one by submodularity since (P_u,P_v) are independent and their union is the spanning circuit. It contains the nonloop (t), so rank is exactly one. Uniqueness follows from uniqueness of the rank-one dual flats, or uniqueness of the circuits contained in each independent (P_i+t). Since (P_u,P_v) are complementary subsets of a circuit, (C-v) is independent and the fundamental circuit of (t) relative to this basis is (P_u+t), containing (u). Hence (t
otin operatorname{cl}_Q(C-X)), proving (t
otin F). Counting partitions proves the bound.

The theorem makes a previously unbounded common-neighbor family finite at the quotient-type level whenever the simple triple-circuit detour is absent. It does not by itself control rank interactions inside a preimage class.

**Corollary 6 (exact triangle witness dichotomy).** In any cyclic singleton witness (A), if a common neighbor (tin A-X) is not contained in any circuit of (N|A) with both endpoints, there are circuits (C,Dsubseteq A) with (u,vin C, tin D, Ccap D=arnothing, r(Ccup D)=r(C)+r(D)). Conversely every such rank-additive pair gives a triangle-detour singleton witness (Ccup D). In the second case the common closed neighborhood of (C,D) is primal-independent by Corollary 3.

Proof. Endpoints are a series pair in (N|A): cyclicity and the rank-drop-one condition show deleting either preserves rank but deleting both drops rank. Thus any circuit containing either contains both. If (t) were in their matroid component, a common circuit through (t,u) would also contain (v). In the other component, cyclicity supplies a circuit through (t); choose a circuit through (u) in the endpoint component. Rank additivity of matroid components proves the statement. Conversely a disjoint rank-additive union of two circuits is cyclic and deleting the two endpoints from (C) drops its rank by one; (u-t-v) is an alternate path. 

## 4. Diagnostics and next step

[Standalone exact replay](../sims/psd_orth_local_connectivity_agent62.py) constructs every PSD terminal white set from the literal rule, rejects nonmatroidal inputs by closure exchange, then computes dual ranks by the fort-free independence criterion. Across 219 connected positive atlas graphs, 503,564 pairs (connected cyclic domain, arbitrary set), 444,556 connected cyclic-union modular cases, 12 rank-additive connected unions of cyclic domains (unordered), 2,439 common-neighbor no-triple projection instances, and 47 independent-circuit triangle-witness instances pass. The two larger counterexample graphs from the disconnected-core study exercise another 847,360 pairs and 166 projections. Diagnostics do not assert that a graph lacking every possible circuit detour has a triangle witness. The general triangle-pair rank-additive realization problem and all longer detours are open. Next target: either use the finite projected classes and exact orthogonal rank identity to find rank-additive circuit pairs without unbounded basis enumeration, or derive a PSD-specific obstruction to their existence without a global circuit detour.
