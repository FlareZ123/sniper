# Boundary-rank formula and low-crossing defect-one cyclic-flat recovery

Agent25, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic partial results; independent review and external priority pending. The unrestricted rank-only FPT question is not asserted solved.

## Setting and exact dependencies

G is a promised PSD-matroidal graph after removal of isolated vertices, with primal M and loopless dual N of rank d. Write r for dual rank and H(S) for the vertices outside S anticomplete to S. Cyclic sets in N are precisely PSD forts; circuits induce connected graphs, anticomplete disjoint sets have additive ranks, and H(S) is an N-flat depending only on cl_N(S). A nonempty connected cyclic set has exact orthogonal rank. These facts are used as in [Agent30's connected-core theorem](psd-orthogonal-core-agent30.md) (blob baf41214032edf3f8aed55fa41713182b6e9f247).

Let L be a cyclic N-flat of rank h, with graph components L_1,...,L_c. Each component and every component subunion is a cyclic flat by circuit connectivity, rank additivity, and flatness of L. Put R=H(L), B=V minus (L union R), F=cl_N(L union R), delta(L)=d-h-r(R), and Q=N/(L union R) restricted to B. Then Q has rank delta(L). The connector-matroid interpretation is from [Agent26](three-component-defect-recovery-agent26.md), blob 8b43216ed9bdbf21f7d92dfcc7423200829f75a2; the results below do not require a separate proof of its connector bound. Define delta(S)=d-r(S)-r(H(S)). For b in B write T(b)={i : b touches L_i}.

## Theorem 1. Exact subunion defect via the boundary matroid

For every J subset of {1,...,c}, let S be the union of L_i over i in J and T=L minus S. Then

    delta(S) = delta(L) - r_Q({b in B : T(b) intersect J is empty}).

In particular, defects are monotone under inclusion of component subunions. A subunion has zero defect exactly when some basis of Q has attachment supports disjoint from J. At defect one the unique primal boundary circuit C_B = B minus F is the set of Q-nonloops, and

    delta(S)=0 iff some b in C_B misses every component indexed by J.

Thus all inclusion-maximal zero-defect subunions at defect one are exactly the complements of inclusion-minimal distinct attachment supports of members of C_B. They can be listed from L with polynomially many rank/adjacency tests, without enumerating 2^c subunions.

**Proof.** H(S) contains T and R. Consequently
    r_N(F union H(S)) = r_N(S union H(S)) = r(S)+r(H(S)) = d-delta(S).
The first equality uses closure invariance and T union R subset H(S); the second is anticomplete rank additivity. Furthermore H(S) contains no member of S, and every element in H(S) outside L union R is precisely a boundary vertex whose attachment support misses J. Subtracting r(F)=d-delta(L) proves the identity by the contraction rank formula. The rank-one statements follow from the definition of a basis and the duality Q=(M|B)*. QED.

**Corollary 1 (weighted-support enumeration).** Fix integers h and a. Every cyclic flat L of rank h for which there exists a basis of Q whose union of attachment supports touches components of total N-rank at most a can be enumerated in
    f(d) n^{min(h,d-h+a)+O(1)}
rank-oracle time, without a representation. At defect one a single boundary nonloop with attachment rank at most a suffices.

Indeed let T be the union of all components touched by that basis, and S=L minus T. By Theorem 1, delta(S)=0, so S=H(H(S)); the latter follows from symmetry, flatness, and r(H(H(S)))<=d-r(H(S))=r(S). As in [Agent30's shared-complement construction](psd-shared-complement-agent30.md), extend a basis of T to a basis P of H(S). Guess P of size d-r(S)<=d-h+a and a subset that is a basis of T; recover S=H(P) and T by closure. Filter for cyclic flatness, rank h and the stated basis-support condition (enumerate subsets of the at most d graph components of the candidate L and test the boundary rank of their complement). Direct h-basis enumeration supplies the other exponent. This replaces the earlier unweighted split bound when a small attachment-rank boundary basis exists.

## Theorem 2. Arbitrarily many components: bounded-crossing recovery at defect one

Suppose delta(L)=1 and let D=H(H(L)). If D=L, recovery from D is immediate. Otherwise r(D)=h+1. For a vertex x in D minus L define its crossing count

    t(x)= number of distinct supports A=T(w), w in D minus L,
          with A intersect T(x) nonempty and A minus T(x) nonempty.

The definition includes strict supersets of T(x), but not subsets or disjoint supports. For an integer t>=0, given D, all such cyclic flats L of rank h, defect one, and with some x having t(x)<=t, are recoverable in

    f(d,t) n^{t+2+O(1)}

rank-oracle time. There is no bound on c other than the automatic c<=h<=d. In particular for t=0 recovery is polynomial with an FPT factor in d; this includes laminar families of outside attachment supports (choose a maximal support), disjoint-or-equal supports, and any family having one support with no crossing in the displayed sense.

### Label and disjointness lemmas

For q in D minus L, q is anticomplete to R and outside F: if q belonged to F, anticomplete rank additivity between R and L+q would contradict r(L+q)=h+1. Thus q is in C_B. Its support is nonempty (otherwise q in R, disjoint from D). Its support is proper: if q touched every component of L, white L+q would be connected with cyclic core L, since q is independent over L. A first PSD force removing q would have a label anticomplete to L and adjacent q, impossible since q in H(R).

More generally for each nonempty outside support A=T(q), white L_A+q, where L_A is the union of those components, is connected with cyclic core L_A. Therefore a blue first-force label p exists adjacent to q and anticomplete to L_A. It is neither in L nor R. In fact p is outside F: R union (L minus L_A) is contained in H({q}), a flat excluding p, so adding p increases its rank by one. The resulting set is anticomplete to L_A, hence adding p to L union R increases rank by one. Thus p belongs to C_B and its support is disjoint from A.

If q in D minus L and p in C_B have disjoint supports, they must be adjacent. Otherwise let L_A be the union of components touched by q. The sets L_A+q and (L minus L_A)+R+p are disjoint and anticomplete. Their ranks are r(L_A)+1 and r(L minus L_A)+r(R)+1 respectively, using q,p outside F. Their rank sum is h+r(R)+2=d+1, impossible. This also applies when p is another vertex of D minus L.

### Recovery construction

Choose x witnessing t(x)<=t, let S=T(x), and choose its first-force label p as above. For each distinct crossing support A choose one q_A with support A and one first-force label p_A anticomplete to L_A, adjacent to q_A. The disjointness lemma implies p_A is adjacent to EVERY outside vertex having support A. Guess the at most t+2 vertices x,p and all p_A; repeated labels may be retained or removed.

For each true component L_i form a particular intersection D intersect H(Z_i) where Z_i is a subset of these guessed labels:

* if i is outside S, include x; if i is in S, include p;
* include p_A for every crossing support A containing i.

All labels in Z_i miss the entire L_i, so that component survives intact. No other component of L touches L_i. Any outside vertex w touching L_i falls into one of three types. A support disjoint from S, when i is outside S, forces adjacency of w to x. A support contained in S, when i is in S, forces adjacency to p. Every remaining support touching i crosses S and its label p_A excludes w. In each case w is absent from the intersection. Therefore L_i is a whole graph component of D intersect H(Z_i).

Enumerate all subsets of the guessed labels, all graph components of those intersections, and all unions of the resulting candidate components. Each intersection has at most d nonempty graph components, since loops were removed and their ranks add. Thus at most d 2^{t+2} candidates need to be combined, a parameter-only factor. The correct L is among the unions. Test rank, cyclicity, flatness, defect, double orthogonal, and the crossing-count condition (or D=L); this rejects all spurious candidates. The bound follows from n^{t+2} label guesses and the polynomial rank oracle. QED.

**Corollary 2.** For fixed t, these rank-h defect-one flats (with D=L allowed) admit exact enumeration in

    f(d,t) n^{min(h,d-h-1+t+2)+O(1)}

rank-oracle time: enumerate bases of H(L) of size d-h-1 and take their orthogonals D, then apply Theorem 2. As usual the h-basis enumeration provides the alternative. For constant t the exponent is min(h,d-h-1)+O(1) with an absolute constant depending on t, extending the earlier two- and three-component recovery to arbitrary component counts under the new attachment condition. If t is allowed to grow with d the exponent depends on t, so this is not unrestricted FPT.

For fixed subdivision patterns one may use these recovered flats as genuine cyclic-core domains in [Agent14's fixed-core replacement theorem](psd-inactive-core-kernel-agent14.md) with the universal pools of Agent30. If the original genuine core spans such a flat, removing the selected endpoints preserves the old cyclic core and its rank, and the independent complementary positions stay independent over it. Final outputs must still pass the literal obstruction criterion. The enumeration is complete for the specified profile, not a proof that every forbidden support has such a profile.

## Exact diagnostics and remaining gap

[Standard-library replay](../sims/psd_defect_recovery_agent25.py): literal PSD closure and exchange are checked before dual ranks are used. Tests on the known 11-vertex defect-one PSD graph (Agent30) and one/two attached triangles at specified vertices yield 18 matroidal graphs, 408 cyclic flats, 1,370 subunion defect identities, 69 strict defect-one flats (46 two-component, 20 three-component, 3 four-component), and 206 recovery certificates (193 with t(x)=0, 13 with t(x)=1). All PASS. A separate deterministic abstract attachment-graph stress test exercises 2,992 recovery certificates with up to 8 crossing types; these synthetic graphs are NOT claimed PSD-matroidal. The diagnostics are not proof premises. No all-rank FPT claim, no proof that every defect-one flat has bounded crossing count, no additional original-solution count. Next: seek a PSD-specific bound or replacement for the crossing count, or bypass cyclic-flat enumeration via an endpoint-circuit witness.
