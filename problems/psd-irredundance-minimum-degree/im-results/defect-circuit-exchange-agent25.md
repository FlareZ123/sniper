# Defect-one singleton detours by a two-circuit basis pivot

Agent25, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New author-level partial theorem, independent review and external priority pending. The unrestricted rank-only FPT theorem is not claimed.

## Result

Let G be a promised PSD-matroidal graph without isolates, N its dual of rank d, and H(X) the vertices outside X anticomplete to X. A connected singleton obstruction for an edge uv is a cyclic A = W union {u,v} with r(A)=r(W)+1 and a u-v path in G[A]-uv. A circuit detour is an N-circuit containing u,v and such a path. [Agent50's exact FPT circuit-detour search](psd-singleton-reduction-agent50.md) detects any circuit detour in f(d) poly(n) time without being given its vertex set.

**Theorem.** Suppose a connected singleton obstruction has cyclic W and orthogonal defect delta(W)=1. Partition its graph components into U (touching u only), V (touching v only), and S (touching both). Each group is nonempty. Assume:

1. Every matroid component of N|S contains at least one common graph neighbor of u and v.
2. At least one of the first-force labels p,q described below touches an exclusive graph component K of W such that N|K is matroid-connected.

Then uv has a circuit detour in the original graph. The circuit need not be contained in A. In particular condition 2 is automatic if every exclusive graph component is matroid-connected; indeed it suffices if all components of either U or V are matroid-connected. Condition 1 is automatic if every shared graph component is matroid-connected and has a common neighbor. **Both conditions hold whenever every graph component of W has dual rank one**, without a bound on the number of components, witness rank, total dual rank, or witness corank. In the latter class the defect-zero case is already polynomial by [Agent51](singleton-orthogonal-defect-agent51.md), so the FPT circuit search plus that neighborhood test is complete for all edges admitting a cyclic rank-one-component residual witness.

The theorem applies to a single edge of the promised old graph. For arbitrary supports it augments the singleton-search stage of Agent50's reduction when the resulting intermediate witness has the specified profile; it does not assert that every intermediate obstruction has that profile. No representation is assumed.

## 1. First-force labels and the two extension directions

We use the facts that cyclic sets are PSD forts, every circuit induces a connected graph, anticomplete sets have additive ranks, and H(X) is a flat depending only on the span of X. Let R=H(W). By the exact complementary rank identity for connected cyclic sets and the full-residual defect dichotomy, H(A)=R and

    d = r(U)+r(V)+r(S)+r(R)+1.

The groups U,V,S are pairwise anticomplete, and R is anticomplete to all of A. The rank-drop and cyclicity imply that u,v are each outside cl(W), and every circuit of N|A containing either endpoint contains both (they form a series pair in this restriction).

As in [Agent51's cyclic-defect path theorem](singleton-cyclic-defect-path-agent51.md), with W+u white, only u can be forced because W is cyclic and u outside its span. Its white component consists of u and the U,S groups. Therefore some first-force label p outside A is adjacent to u and anticomplete to U+S. (It cannot be v, since v touches S.) It touches V, since otherwise it is in R despite adjacency to u. Symmetrically q outside A is adjacent to v, anticomplete to V+S, and touches U. They are distinct.

Put E=U+V+R, F=cl(W+R). Then r(F)=d-1. Both p and q lie outside F. For p, H(u) contains V+R but not p; adding p to V+R raises rank by one. Since p is anticomplete U+S, rank additivity shows r(W+R+p)=r(W+R)+1. The proof for q is symmetric. Both u,v are outside F as well, since R is anticomplete A and they are outside cl(W). Now E+p is anticomplete S and has rank d-r(S), so

    H(S) = cl(E+p) = cl(E+q).

In particular u and v are outside H(S), as each touches S. For every basis B of E, B+u+p is independent, and q lies in cl(B+p) outside cl(B). Bases of E decompose into bases of U,V,R, by anticomplete rank additivity.

Assume there is no circuit detour. Let B_W be a basis of W. The fundamental circuit of v relative to B_W+u contains u. If it meets a matroid component J of N|S, then u and every element of J are in the same matroid component of N|A. By condition 1, some t in J is a common neighbor of u,v. There is a circuit of N|A through u,t (matroid component equivalence); it contains v by the series-pair property. The path u-t-v is a detour, contradiction. Thus the fundamental circuit uses no element of S. Consequently

    v in cl(U+V+u) outside cl(U+V),

and u,v are parallel nonloops modulo E. In particular, relative to any basis B of E, their fundamental circuit C_v relative to B+u+p contains u,v, uses only B intersect (U+V) in addition, and excludes p and R. The fundamental circuit C_q of q relative to the same basis contains p,q and uses only B besides those two.

## 2. Two-circuit pivot lemma (representation-free)

Suppose B+u+p is independent, C_v is the fundamental circuit of v in B+u+p+v and contains u but not p, and C_q is the fundamental circuit of q in B+u+p+q and contains p but not u. Suppose b belongs to B intersect C_v intersect C_q. Then

    B' = (B - b) + u + v + p

is independent and spans the same flat as B+u+p. The fundamental circuit C' of q relative to B' contains all four u,v,p,q. Moreover it contains every element of C_q minus C_v.

**Proof.** Exchange b for v using C_v. Contract B-b. In this quotient, u,v are independent and span the nonloop b, and p,q are independent and span b, by the fundamental circuit condition. The two rank-two spans are distinct, since u,p are independent over B; any triple of u,v,p,q is independent. For instance u,v span the same rank-two flat as u,b, whereas p,q both lie outside that flat. The union has rank three, since u,p,b are independent and both v,q are in its span. Hence {u,v,p,q} is a circuit in the quotient. Equivalently the fundamental circuit of q relative to B' contains all four (fundamental circuits lift by appending elements of the contracted independent B-b). For a in (C_q minus C_v) intersect B, if a were missing from C', then q would be spanned by B'-a. Since a is not in C_v, v is spanned by (B+u+p)-a, so this would also span q, contradicting a in C_q. The remaining elements of C_q minus C_v are p,q, already included. QED.

For the application in Section 1, if the two fundamental circuits overlap at any b in B, their overlap lies in U+V, and C_v misses R. By the lemma, C' contains p,q and every element of C_q intersect R. The connected graph of C_q has a p-q path with all interior vertices in R: U and V are anticomplete to each other and to R; p misses U and q misses V, so a simple p-q path cannot use either U or V. This entire path occurs in C'. Therefore u-p-(R path)-q-v is a detour in C'. This contradicts the assumed absence of circuit detours.

## 3. Matroid component condition guarantees a common pivot

We prove that condition 2 supplies a basis B of E for which C_v,C_q share a basis vertex. By symmetry suppose q touches an exclusive graph component K contained in U and N|K is matroid-connected. Since u touches K, v misses K, and all E minus K is anticomplete K, the circuit C_v must meet B intersect K: otherwise its other elements would lie in H(K) and span u, contrary to u outside H(K). Likewise C_q meets B intersect K, since q touches K and p misses K. This holds for every basis B of E.

Consider the contraction T = (N/(u+p))|(E+v+q). Its rank on E equals the original rank function of N|E, because u,p are independent over E. Both v and q lie in cl_T(E). Their fundamental circuits over B in T are C_v minus {u} and C_q minus {p}, respectively. Each meets K, and N|K is unchanged in T and matroid-connected. Hence v and q belong to the same matroid component of T. Take a T-circuit Z containing v,q and extend its independent set Z minus {v,q} to a basis B of E. For this basis the fundamental circuits of v and q in T must overlap at a basis vertex: if disjoint, the restriction T|(B+v+q) is the direct sum of its two disjoint fundamental circuits and coloops, as follows from rank additivity on their disjoint supports in the independent B. It could not contain Z through both v,q. Thus the required common b exists, and Section 2 yields a circuit detour. QED.

In fact Section 2 gives a more general obstruction to a counterexample: whenever v is in cl(U+V+u) outside cl(U+V) (whether obtained from condition 1 or otherwise), absence of a circuit detour forces v,q into different matroid components of (N/(u+p))|(E+v+q), for every permissible pair p,q of first-force labels. This separation is a rank-oracle test for a supplied witness; it does not require the exclusive component hypothesis.

If all graph components of W have rank one, each is a nonempty parallel class restriction and cyclicity excludes singletons. It is matroid-connected. A vertex adjacent to one member of a parallel class is adjacent to every member, since H({vertex}) is a flat. Each shared component therefore contains common neighbors, and the labels necessarily touch a matroid-connected exclusive component. This proves the rank-one-component corollary at arbitrary d.

## 4. Search evidence and scope

A finite-field search for crossing supports in rank-four orthogonality representations found no realization of the proposed vector matroid as the PSD dual. The search used the three coordinate points and up to 18 points with h-coordinate 1 and one or two other nonzero coordinates in {+1,-1}, diagonal nondegenerate forms, no full-support points, and required at least two distinct double-attachment types each with a disjoint label type. All 7 binary, 923,400 ternary, and 7,387,200 quinary tested configurations failed the necessary hyperplane forcing condition for equality to the proposed vector matroid. This does not exclude a different PSD dual for some of the same graphs. This is a restricted finite negative search, not evidence of a universal impossibility. No claim is made that every abstract polarity configuration is PSD-matroidal. The analytic result above does not rely on the search.

The [pivot replay](../sims/psd_defect_pivot_replay_agent25.py) tests the pure pivot lemma on 222 literal PSD dual matroids (including the 11-vertex defect example and three cycle-branch graphs). All 12,760 pivot certificates and all 12,760 quotient rank certificates pass. The [finite-field search](../sims/psd_crossing_finite_agent25.cpp) is separately reproducible: compile with g++ -O3 -std=c++20, run with primes 2, 3 and 5. No positive cyclic-W defect-one singleton instance has yet been obtained; accordingly no empirical completeness claim for this conditional theorem is made. Its value is the exact matroid pivot argument and the resulting FPT recognition guarantee for the stated witness class. General residuals with essential coloops, shared components without common-neighbor coverage, and the unrestricted singleton/circuit-detour conjecture remain open. No original-problem-count increment.
