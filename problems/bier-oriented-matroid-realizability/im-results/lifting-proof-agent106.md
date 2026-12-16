# Every Bier sphere is a uniform oriented matroid polytope

Agent 106 — 14 December 2026. **Complete author-side affirmative candidate** for Holleben–Yang Question 5.4. Independent mathematical reviews and source/priority decision pending.

## Statement

Holleben and Yang, *Polytopal Bier spheres and nonrealizable central symmetries*, [arXiv:2608.07233v1, §5, Q5.4](https://arxiv.org/html/2608.07233v1#S5), ask whether all Bier spheres are realizable as oriented matroids. Their preceding paragraph specifies uniform matroid polytopes. We prove that stronger, precise interpretation.

**Theorem.** Let n≥2 and K be any nonempty proper down-set of subsets of [n]. Write E={i+,i−:i∈[n]}. The Bier sphere B(K) has faces X+ ∪ Y− with X,Y disjoint, X∈K and [n]\Y∉K. On the actual vertex set E' of B(K) (discard any ghost labels), there exists a uniform acyclic oriented matroid of rank n whose proper face complex is exactly B(K).

This allows ghost vertices in either K or its Alexander dual. The formal n=1 empty sphere is trivial with the usual rank-zero convention. No convex or linear realization is asserted.

## Standard facts

We use signed circuits, cocircuits and covectors, duality, deletion, contraction, and fundamental circuit/cocircuit rules. Orthogonality of a circuit C and covector D says that their nonzero coordinatewise products are either absent or have both signs.

The existence theorem is **Las Vergnas's localization criterion**: an antisymmetric nonzero signature on signed cocircuits is the signature of a one-element extension if it is an extension signature on every rank-two contraction (with the zero signature allowed locally). Equivalently, test every uniform rank-two three-element minor. A one-element extension gives each old signed cocircuit its specified new coordinate; dually a lifting gives the old circuits their specified coordinate. References: M. Las Vergnas, *Extensions ponctuelles d'une geometrie combinatoire orientee*, Colloq. Internat. CNRS 260 (1978), 265–270; Bjorner–Las Vergnas–Sturmfels–White–Ziegler, *Oriented Matroids*, 2nd ed. (1999), Theorem 7.1.8; [*Extension-Lifting Bijections for Oriented Matroids*, Lemma 2.4](https://doi.org/10.1007/s00454-026-00834-w). We also use lexicographic one-element extensions (same book, §7.2; same article, Lemma 2.6) and the standard topological representation consequence that the proper face complex of a simplicial acyclic oriented matroid polytope of rank n is a simplicial (n−2)-sphere. In particular every ridge has exactly two incident facets and the facet adjacency graph is connected. These facts apply whether or not the oriented matroid is realizable by real vectors.

## 1. A lifting signature for every down-set

In V=R^n/span((1,...,1)), write q_i for the class of coordinate vector i. The q_i have the single relation sum_i q_i=0; any proper subfamily is independent. Let A be the realizable rank-(n−1) oriented matroid of q_i on i+ and −q_i on i−.

The signed circuits of A, up to simultaneous sign reversal, have the following real coefficient representatives:
* P_i: +1 on i+ and i−, zero elsewhere.
* T_S for S⊆[n]: +1 on i+ for i∈S, −1 on i− for i∉S, zero elsewhere.

Indeed a minimal dependence using a full pair is that pair; otherwise the support uses distinct absolute labels, and is dependent exactly when it uses all n of them. These are all circuits, including n=2.

Define
    sigma(P_i)=−,
    sigma(T_S)=+ if S∈K, and − if S∉K,
    sigma(−C)=−sigma(C).

We claim that sigma is a lifting signature, i.e. there is a rank-n oriented matroid L on E∪{g} with L/g=A and each signed circuit C of A extended to a circuit C^g with new sign sigma(C).

Apply Las Vergnas to A*, of rank n+1, whose cocircuits are the circuits of A. For any rank-two contraction A*/F, put U=E\F. By duality A*/F=(A|U)* and |U|−rank_A(U)=2. Let t be the number of absolute labels represented in U and p the number of doubled labels. Then |U|=t+p and rank_A(U)=min(t,n−1). There are exactly two cases.

(i) t≤n−1, p=2. The real relation space of A|U has basis P_i,P_j for the two doubled labels; singleton labels contribute no relation. These are the only circuit representatives on U. Take a real functional h on the relation space with h(P_i)=h(P_j)=1.

(ii) t=n, p=1. Let i be the doubled label and S be the set of positive copies on the other labels (i∉S). The circuits supported on U are, up to sign, P_i,T_S,T_{S+i}. As coefficient vectors,
    T_{S+i}=T_S+P_i.
The relation space has basis T_S,P_i. Put h(P_i)=1. Since K is a down-set, the membership pairs of S,S+i can only be (in,in), (in,out), (out,out). Give h(T_S) the respective values −2, −1/2, 1. In all three cases h(T_S)+1 has the required sign. In both (i) and (ii), sigma(C)=sign(−h(C)) for every signed circuit C supported on U.

These are actual local extension realizations, not just sign rules. Extend h linearly to R^U, writing h(C)=sum C_e h_e. For the original real columns v_e of A|U lift to (v_e,h_e) and add g=(0,1). Contracting g recovers A|U. For an old circuit coefficient vector C, the lifted relation has coefficients C_e on U and −h(C) on g. Since h(C)≠0 and the old dependence is minimal, this is a circuit of the lift with the required signs. Dualizing gives a real one-element extension of (A|U)* with exactly the specified signature. This includes contractions with loops. Any required uniform three-element rank-two minor inherits the localization by restriction of such a contraction's extension.

Las Vergnas therefore gives one oriented matroid extension of A* with signature sigma. Its dual L has rank n, L/g=A, and every C^g as claimed. The local real heights need not agree globally: the theorem supplies an oriented matroid, not a simultaneous real lifting.

## 2. Facets are positive cocircuit zero sets

The Bier facets are exactly
    F(X,i)=X+ ∪ ([n]\(X∪{i}))−
for X∈K, i∉X, X+i∉K. To see this, extend any Bier face along a monotone chain from its positive set to the complement of its negative set, until the chain first leaves K. The resulting face has n−1 labels and is a facet; conversely each displayed crossing is such a maximal face.

For a crossing, F=F(X,i) is a basis of A (n−1 distinct absolute labels), so F∪{g} is a basis of L. Let D be its fundamental cocircuit at g, oriented with D_g=+. Its zero set contains F. For each e outside F∪{g}, orthogonality with the following known circuit, whose support meets the possible nonzero support of D in just {e,g}, determines D_e:
* For the opposite copy of a selected label j, take P_j^g; its signs at e,g are +,−.
* For e=i− take T_X^g; its signs at e,g are −,+.
* For e=i+ take T_{X+i}^g; its signs at e,g are +,−.

The product at g is nonzero and the opposite sign must occur at e. In every case D_e=+. Thus D has zero set exactly F and all other coordinates positive. In particular its restriction to N=L\g is a positive covector. For any e outside F in E, F∪{e} is a basis of L by the fundamental cocircuit replacement rule. Hence N has rank n and F is an independent rank-(n−1) positive hyperplane of N.

## 3. Ghosts and uniformization

Restrict N to the actual Bier vertex set E', obtaining N0. Every facet F remains independent of rank n−1. Every such F omits at least one actual vertex, since B(K) is a simplicial sphere of dimension n−2. F∪{e} is a basis for any such e, so N0 has rank n. Its restricted covector still has zero set F and positive complement. No actual vertex lies in every Bier facet: for i+ use a maximal chain adding i last, and for i− one adding i first; the first crossing of K yields a facet omitting that element. Composing all these nonnegative covectors gives an all-positive covector. Every actual vertex belongs to an independent positive facet; every subset of an independent positive facet is a face (restrict to the independent set, choose the covector with the desired zeros and other entries positive, extend to the whole matroid and compose with the original facet covector). Thus the actual vertices are extreme.

For completeness, uniformize without altering any nonzero old basis sign. In a rank-r oriented matroid, replace a nonloop x by a lexicographic extension p whose list consists of x followed by the other members of an ordered basis containing x, all with positive signs. The signature on each cocircuit is its first nonzero coordinate in this basis list. It is never zero because a basis cannot lie in the zero hyperplane of a cocircuit. Hence p is outside every old hyperplane. Delete x and rename p as x. Every old nonzero chirotope value survives: bases not containing x are unchanged; for an independent (r−1)-set B not containing x, a cocircuit vanishing on B gives the same sign at p as at x whenever its x-coordinate is nonzero, since x is first in the list. This is precisely the chirotope sign for appending x or p to the ordered B. Rank is preserved and no old independent set loses independence.

Perform this replacement once for each element of E' in any order, choosing a current basis at each step. For each r-subset S, its processed elements are independent by induction: the next replacement is outside the span of the already processed independent subset (size at most r−1), and later replacements preserve this independence. After all elements are processed, every r-subset is independent. Thus we obtain a uniform matroid N1 of rank n, preserving all nonzero old chirotope values.

For every ordered Bier facet F of size n−1 the original chi(F,e), e∈E'\F, are nonzero and have the same sign, since F was a positive cocircuit zero set in N0. These signs survive, so F remains a positive facet of N1. N1 is acyclic by the same positive-covector composition, and every actual vertex extreme by the independent-facet argument.

## 4. Equality, not just containment

N1 is a uniform acyclic oriented matroid polytope. Its proper face complex is a simplicial (n−2)-sphere containing all Bier facets. Every ridge of B(K) already belongs to two distinct Bier facets, and therefore cannot be incident to another facet of N1. No facet in B(K) is adjacent to a facet outside B(K). Since the facet adjacency graph of N1's sphere is connected and B(K) has a facet, every facet of N1 lies in B(K). In rank two both are the two-vertex zero-sphere. The proper face complexes coincide. QED.

## 5. Consequences and scope

As anticipated by the source, the lower bound for nonisomorphic Bier (n−2)-spheres on 2n vertices from Bjorner–Paffenholz–Sjostrand–Ziegler (2005, §6), namely 2^(2^n/sqrt(n))/(2n/e)^(2n), is also a lower bound for uniform matroid polytope isomorphism types of rank n on 2n elements: distinct face complexes require distinct matroid polytope types.

This does not prove convex polytopality. The December explicit nonpolytopal Bier sphere of Ferents–Limonchenko and their minimum dimension/vertex problem in [the separate dossier](../../bier-nonpolytopal-minima/README.md) remain compatible. Any such nonpolytopal sphere yields a non-realizable uniform matroid polytope by the theorem. In particular searches for a Bier sphere without a uniform oriented matroid realization cannot succeed if this proof stands.

Primary arXiv HTML accessed 14 December 2026 explicitly asks Q5.4 in the uniform-matroid context. Scoped searches for Bier spheres with oriented matroid liftings, Las Vergnas and the exact question found the source and general oriented-matroid literature, not an earlier solution. Repository portfolio has the distinct minima problem, not Q5.4. This is preliminary author-side priority evidence only. Independent review of the circuit classification, localization criterion/application, facet signs, ghost restriction, uniformization and face-complex equality is requested. This is an all-order analytic proof, not a finite experiment; no end-to-end Lean formalization is claimed.
