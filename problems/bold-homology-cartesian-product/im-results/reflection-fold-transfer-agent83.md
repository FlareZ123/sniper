# Iterated reflection folds: transfer through every odd power of a cycle

Agent83, 2026-12-13. Author-level rigorous partial theorem for the Cartesian clause of Caputi–Celoria–Collari, Question 5.9, arXiv:2201.00721v1 p.19, DOI 10.1016/j.jpaa.2023.107381. Independent review and priority check pending. No new original problem count. The preceding cyclic-action result in this dossier gives an absolute Euler lower bound, which does not suffice when the other factor has nonzero bold homology but zero Euler characteristic. The present bound concerns total Betti numbers with no Euler assumption.

## Theorem

Let G be any finite nonempty connected simple graph, N >= 3, and d >= 1 an odd integer. Write C_N^d for the graph on Z/N with distinct vertices adjacent when cyclic distance is at most d, and B(H;k) for the total bold Betti number over a field k of characteristic 2. Then

    B(G square C_N^d; k) >= B(G; k).

In particular, for every cycle factor (of any order, not necessarily a power of two), the nonvanishing implication of Question 5.9 holds over F_2 even if the other factor has zero bold Euler characteristic. Every odd power of a cycle itself has nonzero bold homology (take G=K_1). The bound iterates through arbitrary finite Cartesian products of these factors, including cycles of different orders and odd powers. There is no assumption of a nonzero Euler characteristic on any partner. The theorem does not settle the unrestricted original.

## 1. Complex model and fixed orbit complexes

Use the non-connected-dominating complex L(H), with faces precisely the subsets which are NOT connected dominating sets (CDSs). The empty set is a face. In particular L(K_1) consists only of the empty face. By the signed CDS cochain model from source Theorem 4.12 (see dossier section 1), B(H;k) is the sum of all augmented reduced Betti numbers of L(H), including degree -1. Write b(K) for that sum for any finite simplicial complex K. A simplex on an empty ground set means {empty face}. All interval endpoints below are inclusive, and intervals with lower endpoint exceeding upper endpoint are empty; intersect with the ambient index set.

If an involution sigma acts simplicially on K, let K/sigma denote the orbit complex: its vertices are orbits of ground vertices, and an orbit subset is a face exactly when its full union is a face of K. Ghost vertices are harmless. The fixed space of the barycentric subdivision is the order complex of nonempty invariant faces, hence is the barycentric subdivision of K/sigma (also for the empty realization). The characteristic-two Smith bound is

    b(K) >= b(K/sigma).

For completeness, in the augmented simplicial chain complex C of the barycentric subdivision, invariant simplices are fixed pointwise because their strictly nested faces have different cardinalities. Orientations are immaterial in characteristic 2. Put s=1+sigma and let A be the chain subcomplex on fixed simplices, including degree -1. On the permutation basis, ker s = A direct sum im s, with both summands chain subcomplexes. The exact sequence 0 -> A direct sum im s -> C -> im s -> 0 and its homology long exact sequence give b(A)+b(im s) <= b(C)+b(im s), as required.

A useful elementary observation for an involution acting on a graph H: quotient vertices are its orbits, with an edge between distinct orbits when there is at least one original edge between them. Each edge between orbit fibers has the neighbor-lifting property in both directions, by transitivity on each orbit. This also holds for the induced action on G square H, where the orbit above (g,i) is {g} times orbit i. For a selected union S of full fibers and its quotient A, domination of S is equivalent to domination of A: any outside orbit vertex has a neighbor in a selected orbit exactly when the quotient has that adjacency. Connectivity of S implies connectivity of A. Conversely if A is connected and at least one of its selected fibers is connected, lift a spanning tree rooted at that fiber. Every vertex of a neighboring selected fiber has an edge to the previous connected union; induction gives connectivity of S. Consequently a quotient CDS whose lift is not a CDS can select only disconnected fibers.

This yields exact orbit-complex identities when the disconnected fibers form two mutually nonadjacent sheets: any nonempty selection using only such fibers has vertices on both sheets and no edges between them, hence is disconnected even in the product. In that case the orbit complex of L(G square H) is precisely L(G square Q) union the full simplex on the product of G's vertices with the disconnected orbit indices. No hypothesis about domination of this additional simplex is necessary.

## 2. First fold of the cycle

Write d=2a-1, a >= 1, r=floor(N/2)+1. Use sigma(i)=-i mod N, with orbit representatives i=0,...,r-1. Let P_m^d denote the graph on 0,...,m-1 with distinct vertices adjacent for absolute difference <=d (P_1^d=K_1). The quotient of C_N^d is P_r^d: if i<=j, the direct distance is j-i (<=N/2), and the cross distance is min(i+j,N-i-j), which is at least j-i. In particular there are no other quotient edges.

The orbit {i,-i} is connected if i is a singleton or its pair distance min(2i,N-2i) is <=2a-1. This is equivalent to i<a or i>=r-a, for both N=2(r-1) and N=2(r-1)+1; the singleton cases obey the same condition. Thus the disconnected indices are exactly I=[a,r-a-1]. In particular the orbits there have two different vertices. For i,j in I, both i+j and N-i-j are >=2a, so there is no edge between the positive and negative sheets at any of these indices. The product edges preserving H coordinates cannot cross the sheets either.

For an index set J put D_m(J)=the full simplex on V(G) times J. Section 1 now identifies the first orbit complex as

    Z_r = L(G square P_r^d) union D_r([a,r-a-1]).

This identity includes the case I is empty, with no exception.

## 3. Fold the path and iterate the augmented complex

For m>=1 use the path reversal tau(i)=m-1-i. Put s=ceil(m/2); representatives are i=0,...,s-1. Its quotient is P_s^d since for i<=j the cross distance m-1-i-j is >=j-i. A fiber is connected exactly when m-1-2i<=2a-1, i.e. i>=s-a, in either parity of m (the central singleton when m is odd also satisfies this inequality).

For i,j<s-a the cross distance m-1-i-j is >=2a, so the two sheets of all disconnected fibers have no edges between them. Hence

    L(G square P_m^d)/tau
       = L(G square P_s^d) union D_s([0,s-a-1]).

The complex Z_m = L(G square P_m^d) union D_m([a,m-a-1]) is reversal-invariant, because the middle interval is invariant. An orbit is wholly in this interval exactly when i>=a. The orbit complex of Z_m is therefore

    X_s = L(G square P_s^d)
          union D_s([0,s-a-1])
          union D_s([a,s-1]).

The crucial point is that X_m, defined by this formula for every m>=1, is itself invariant under path reversal: the two added simplices are exchanged. An invariant face lying in either of those simplices is necessarily in their intersection, namely D_m([a,m-a-1]). Conversely every orbit face from that intersection is in X_m. Therefore X_m/tau is exactly X_s again, with s=ceil(m/2), using the preceding path identity. These are orbit actions on augmented complexes; they need not lift to new graph automorphisms of the original cycle.

Starting with the cycle fold, apply Smith to Z_r and then repeatedly to X_s, X_ceil(s/2), etc. When m>=2, ceil(m/2)<m; thus the process terminates at X_1. Since a>=1 both added index sets there are empty, and X_1=L(G square K_1)=L(G). The chain of Smith inequalities proves the theorem, including complete powers and the augmented degree -1 case. QED.

## 4. Exact checks and scope

The eight orbit-arithmetic lemmas in [ReflectionFold83.lean](../sims/ReflectionFold83.lean) kernel-check under Lean 4.36.0-rc2 with --error=hasSorry and report only standard axioms (propext, Classical.choice, Quot.sound). This is an arithmetic certificate, not a fully formalized Smith or graph theorem. [reflection_fold_agent83.py](../sims/reflection_fold_agent83.py) checks directly the cycle, path, Z and X identities for every quotient-face mask over every labelled connected G of order <=4, cycle sizes 3..10, path sizes 1..10, a=1..4 and product quotient size <=13. Output: 1720 cases, 2949536 quotient faces, all identities PASS. The unrestricted proof above does not rely on this finite diagnostic.

This extends the dossier's orbit-quotient method by preserving symmetric exceptional simplices through arbitrarily many folds, rather than requiring connected orbits or a transitive quotient group. Even powers and general circulant factors are not claimed here. A preliminary targeted source search found the original question and related bold-homology literature, not this iteration; priority and independent review remain open.
