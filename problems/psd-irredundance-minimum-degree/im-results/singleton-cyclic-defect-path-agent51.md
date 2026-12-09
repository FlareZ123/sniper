# Defect-one cyclic residuals: exact component-group orthogonals and short complementary paths

Agent51, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). Analytic partial result; independent review and external priority pending. Not an unrestricted rank-FPT claim.

## 1. Setup

Let G be a promised PSD-matroidal base after removing isolated vertices, with loopless dual N of rank d. Write H(S) for the vertices outside S anticomplete to S. We use the [full-residual defect dichotomy](singleton-orthogonal-defect-agent51.md): for any connected bad singleton witness A=W+{u,v}, r(A)=r(W)+1, A cyclic, and the endpoints are joined in G[A]-uv. The defect delta(W)=d-r(W)-r(H(W)) is 0 or 1. In defect zero, an exact polynomial neighborhood test already detects a literal witness. In defect one, R=H(W)=H(A) has rank d-r(A).

Assume W itself is cyclic and defect one. Partition its graph components into three groups U, V, S according as they touch u only, v only, or both. All three groups are nonempty: the shared group is supplied by the alternate detour; if u touched every component, then W+u would be connected with cyclic core W, and a first PSD force into u would provide an outside neighbor of u anticomplete to W, contradicting H(W)=H(A). Similarly for v. Each of U,V,S is cyclic and they are pairwise anticomplete. They are also anticomplete to R.

## 2. Two labels and all five exact rank identities

**Theorem 1.** There exist vertices y,z outside A, distinct from each other, with y adjacent to u and anticomplete to U+S, z adjacent to v and anticomplete to V+S, such that

    H(U+S) = cl_N(V+R+y),
    H(V+S) = cl_N(U+R+z),
    H(S) = cl_N(U+V+R+y) = cl_N(U+V+R+z).

All of U,V,S,U+S,V+S have orthogonal defect zero, so their double orthogonals equal their respective N-closures. In particular, even if S has several graph components, its complementary rank is exact.

Proof. Start PSD forcing with W+u white. Since W is cyclic and u outside its span, u is the only forceable vertex. A first force into u uses a blue y anticomplete to the other vertices of its white component U+S+u. It cannot be v, since v touches S. Thus y is outside A, adjacent to u and anticomplete to U+S. It must touch V, otherwise it lies in H(W)=H(A) despite adjacency to u. Similarly find z outside A adjacent to v, anticomplete to V+S and touching U. Their distinctness follows from their opposite incidences to U,V.

The flat H(u) contains V+R but not y, so r(V+R+y)=r(V)+r(R)+1. Because U+S is anticomplete to V+R+y, rank additivity yields

    r(V+R+y)=d-r(U+S),

using r(R)=d-r(W)-1 and r(W)=r(U)+r(V)+r(S). This set lies in H(U+S), whose rank cannot exceed d-r(U+S), proving the first equality of flats. The second follows symmetrically. U and V are anticomplete, and U is anticomplete to V+R+y, so U+V+R+y has rank d-r(S) and is anticomplete to S. Thus it spans H(S), as does U+V+R+z. For U alone, V+S+R+y is anticomplete to U; S is anticomplete to V+R+y, giving rank d-r(U). Likewise H(V) has rank d-r(V) using z. All five defects vanish. By rank additivity and symmetry, H(H(T)) contains cl_N(T) and has rank at most d-r(H(T)); with zero defect these flats coincide. QED.

## 3. Complementary detours controlled by the witness corank

**Theorem 2.** In the same defect-one cyclic-W situation, there is an alternate u-v path with at most d-r(A)+2 interior vertices, all anticomplete to S. More precisely, it has form u-y-(path with internal vertices in R)-z-v, where the labels are from Theorem 1. If A spans N then y,z are adjacent, giving a four-vertex complementary path.

Proof. Put L=U+V+R. The ranks above show y,z individually outside cl_N(L), but both contained in the same one-rank extension cl_N(L+y)=H(S). Choose a basis B of L. The fundamental circuit of z in B+y+z contains both y and z. Every N-circuit is graph-connected. It follows that y,z have a graph path in U+V+R+y+z. A shortest such path cannot enter U or V: these sets are anticomplete to each other and to R; y is anticomplete to U and z to V; hence U can connect to the rest only at z and V only at y. They cannot be internal path vertices. We obtain a y-z path through R. Its shortest choice is induced, and its internal vertex set T is independent in N. Otherwise a circuit in T is graph-connected, hence a contiguous subpath; the preceding path vertex outside that circuit sees precisely one neighbor in its single component, violating the literal PSD fort condition for a circuit. Thus |T|<=r(R)=d-r(A). All path vertices other than u,v lie in H(S), which proves the bound. If A spans, R has rank zero and is empty, so y,z must be adjacent. QED.

**Corollary 3 (algorithm).** For every nonnegative integer k, all forbidden singleton subdivisions admitting a connected witness A with cyclic W=A-{u,v} and r(A)>=d-k are detected by a sound literal-witness algorithm in n^(k+2+O(1)) rank-oracle time. When k is fixed this is polynomial, including the entire spanning cyclic-W class. For zero defect, use the earlier exact polynomial neighborhood test. Otherwise choose a shared connected cyclic component K of S. Theorem 2 gives the complementary path with all interior vertices in H(K). Enumerate at most k+2 internal path vertices; for each take the cyclic core of their common antineighborhood and test whether a component touches both u and v. By [Agent50's complementary-path certificate](orthogonal-contraction-detours-agent50.md), every such positive test yields a genuine old singleton obstruction, and K ensures completeness for this promised witness class. The algorithm is not asserting the returned witness itself has the specified profile, nor that negative answers rule out other profiles. Use the minimum of this exponent and earlier fixed-rank/fixed-flat search bounds when applicable.

The improvement is that the path length depends on d-r(A), not on d-r(K); the former may be much smaller when the cyclic inactive residual comprises several components. This does not yet handle essential residual coloops or prove unrestricted rank-FPT. In the previous exact atlas census no cyclic-W defect-one connected witness occurred. The theorem is analytic, and a finite census with zero instances is not evidence that the defect-one hypotheses are impossible. A concrete realizability example or a proof of impossibility remains useful.
