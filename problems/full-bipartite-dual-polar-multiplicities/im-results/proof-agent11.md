# Full-bipartite dual-polar spectra: multiplicities by interval moments

Agent 11, 2026-12-06. Complete candidate for Fernández–Maleki–Miklavič–Monzillo, **Problem 7.13** in *On the Q-polynomial property of bipartite graphs admitting a uniform structure*, [arXiv:2503.02339](https://arxiv.org/abs/2503.02339), [J. Combin. Des. 34 (2026), 69–86, DOI 10.1002/jcd.22011](https://doi.org/10.1002/jcd.22011), first published 9 October 2025. All families in §7, not just the symplectic case. The source assumes D≥3; ranks one and two are also checked separately below. This is a new candidate, not an internally verified solution. Two distinct nonauthor reviews and scoped priority review remain.

## 1. Statement and answer

Let Δ be a non-bipartite dual polar graph of diameter D, with parameters b=q>1 (a prime power) and e>0 as in source Eq. (19). Write E=q^e (an integer, including when e is a half-integer and q is a square). Fix x. The full bipartite graph Γ retains the vertices of Δ and exactly the edges that join different distance layers from x (Definition 7.1); it is NOT the canonical bipartite double cover. The eigenvalues indexed in source Theorem 7.8 are

    θ_l = q^((D+e)/2) (q^((D-l)/2) - q^((l-D)/2))/(q-1), 0≤l≤2D.

We compute their multiplicities. Use [a]=(q^a-1)/(q-1) and Gaussian coefficients G(n,j)=[n choose j]_q, taken as 0 for j<0 or j>n. Define F_0=1, F_1=E-1, and for t≥1,

    F_{t+1} = (E-1) q^t F_t + E q^(t-1)(q^t-1) F_{t-1}.        (1)

All F_t are nonnegative integers. For each 0≤l≤2D put k=min(l,2D-l). The answer is

    mult(θ_l) = Σ_{0≤t≤k, t≡k mod 2} G(D,t) F_t G(D-t,(k-t)/2).  (2)

This includes θ_D=0, both extreme eigenvalues, all eigenvalue parities and all admissible q,e. It uses only D,q,E; no enumeration of Δ is needed. A stronger result gives the number M_{r,s} of irreducible modules for the incidence/subconstituent algebra of Γ with endpoint r and last layer s=r+d. For 0≤r≤s≤D, put t=r+s-D and h=D-s. Then

    M_{r,s} = 0                                      if t<0,
    M_{r,s} = G(D,t) F_t (G(D-t,h)-G(D-t,h-1))       if t≥0.     (3)

Here the multiplicity counts copies in the orthogonal decomposition of the standard module, not merely isomorphism types. The source's Theorem 5.2(ii) says the type is determined by endpoint and diameter. Formula (3) therefore also answers the authors' suggested intermediate problem.

## 2. Source input and monotone-moment inversion

Only the following published structural data are needed. By source Eq. (19), the upward and downward intersection numbers of Δ are

    B_i=E q^i [D-i],    C_i=[i].

The layer sizes are consequently n_i=G(D,i) E^i q^(i(i-1)/2) (edge double count n_i B_i=n_{i+1} C_{i+1}, n_0=1).

Let R be the raising adjacency matrix (sending layer i to i+1) and L=R^* the lowering matrix; A=R+L is Γ's adjacency. The paper's Theorem 5.2 and Theorem 7.5, Eq. (23), give an orthogonal direct sum of thin strings W supported on [r,s], with one basis vector at each layer and with LR on layer a-1 of that string having scalar

    x_a = E q^(D-s+a-1) [a-r] [s-a+1],   r<a≤s.               (4)

Indeed the source writes x_{r+i}=-q^(D+e)(q^(i-d-1)-1)(q^i-1)/(q-1)^2, exactly (4) with d=s-r, a=r+i. Both raising and lowering are nonzero between consecutive string layers. The standard module decomposes orthogonally because the algebra is closed under transpose. These facts are for Γ (the full bipartite graph), not the multiplicities of Δ's own adjacency.

For 0≤i≤j≤D put k=j-i and compute T_{ij}=tr(L^k R^k restricted to layer i). For each vertex y at level i, all upward walks of k steps are geodesics in Δ (distance from x rises by one at each step). Their total number is ∏_{a=i}^{j-1} B_a. If such a path ends at z, then dist_Δ(y,z)=k. Every geodesic from z back to y lowers the level at every step: the total change is −k in k steps, and one edge changes level by at most one. There are ∏_{a=1}^k C_a such geodesics, by distance regularity relative to y. Hence

    T_{ij}=n_i (∏_{a=i}^{j-1} B_a)(∏_{a=1}^k C_a).

The empty-product case k=0 is the layer dimension. On an individual thin string, the trace is 0 unless r≤i≤j≤s, and otherwise it is ∏_{a=i+1}^j x_a; applying R^k and then L^k multiplies those scalars. Let [k]!=∏_{a=1}^k[a]. Divide both trace expressions by the common positive number E^k q^(ki+k(k-1)/2)[k]!². We obtain the exact normalized equations

    n_i G(D-i,k) =
      Σ_{r≤i≤j≤s} M_{r,s} q^(k(D-s)) G(j-r,k) G(s-i,k).     (5)

For the own interval (r,s)=(i,j) the coefficient is q^(k(D-j))>0. Every other summand is a strictly longer interval. Thus (5), solved for M_{i,j} from decreasing j-i, is an independent integer-arithmetic recurrence giving a unique answer to the original question even without the closed form (3). The number of intervals is O(D²), each involves O(D²) summands, so O(D⁴) arithmetic operations suffice after computing Gaussian coefficients and powers; integers have polynomial bit length in D, log q and log E. This is not a trace formula requiring actual graph matrices or walk enumeration.

## 3. Gaussian-binomial preliminaries

The Gaussian coefficients count j-subspaces of an n-dimensional space over F_q. They satisfy symmetry, the standard q-Pascal recurrence and the flag identity G(n,j)G(j,a)=G(n,a)G(n-a,j-a). The finite q-binomial theorem

    Σ_{a=0}^n (-1)^a q^(a(a-1)/2) G(n,a) z^a
      = ∏_{j=0}^{n-1}(1-q^j z)

follows by induction from q-Pascal. In particular at z=1 the sum is 0 for n>0 and 1 for n=0.

Equivalently the F_t in (1) are

    F_t = Σ_{a=0}^t (-1)^(t-a) q^((t-a)(t-a-1)/2)
                         G(t,a) E^a q^(a(a-1)/2).             (6)

For completeness, write Q=1/q, let P_t=F_t/q^(t(t-1)/2); since G_q(t,a)=q^(a(t-a))G_Q(t,a), (6) gives P_t=Σ_a(-1)^(t-a)G_Q(t,a)E^a. By coefficient comparison using q-Pascal and
(1-Q^t)G_Q(t-1,a-1)=(1-Q^(t-a+1))G_Q(t,a-1), one gets P_{t+1}=(E-1)P_t+E(1-Q^t)P_{t-1}. Multiplying by q^((t+1)t/2) proves (1), including F_0,F_1. This also establishes positivity directly, without assuming the desired multiplicities.

The flag identity, (6) and the q-binomial theorem at z=1 give

    Σ_{t=0}^i G(i,t) F_t
      = Σ_{a=0}^i G(i,a) E^a q^(a(a-1)/2)
               Σ_{u=0}^{i-a} (-1)^u q^(u(u-1)/2) G(i-a,u)
      = E^i q^(i(i-1)/2).                                    (7)

This is the only layer-size inversion used below.

## 4. The comparison model of weighted subspace lattices

We prove the string decomposition for an ordinary subspace lattice directly. Let N≥0. Its basis elements at rank u are all u-subspaces of F_q^N, an orthonormal basis. R_0 sends a subspace to the sum of its immediate superspaces; L_0=R_0^*. On rank u,

    [L_0,R_0] = ([N-u]-[u]) I.

For two distinct rank-u subspaces, their common immediate upper-neighbor count and common immediate lower-neighbor count are both 1 if their intersection has dimension u-1, and both 0 otherwise. On the diagonal the counts are [N-u] and [u]. This proves the commutator including boundary ranks.

Take a nonzero v in rank h with L_0 v=0. Iterating the commutator gives

    L_0 R_0^a v =
       (Σ_{j=0}^{a-1}([N-h-j]-[h+j])) R_0^(a-1)v
       = q^h [a][N-2h-a+1] R_0^(a-1)v                       (8)

for 1≤a≤N-2h+1 when h≤N/2; the sum is a geometric progression. If h>N/2 the coefficient at the first step is negative, impossible since ||R_0 v||²=([N-h]-[h])||v||²≥0. For h≤N/2, by L_0=R_0^*, all R_0^a v for 0≤a≤N-2h are nonzero, and R_0^(N-2h+1)v=0 by the zero coefficient and the norm identity. Thus they form an invariant string from h to N-h. Its orthogonal complement is invariant under both matrices and the layer projections; repeating on the minimum nonzero rank of the complement decomposes the whole space. The number of strings starting at h (0≤h≤N/2) is

    G(N,h)-G(N,h-1),                                        (9)

since all earlier strings are still present at ranks h-1 and h, and dimensions of those ranks are G(N,h-1) and G(N,h). This argument proves nonnegativity in (9) independently of a formula.

For each t=0,...,D let N=D-t. Form G(D,t) F_t disjoint copies of the rank-N subspace lattice, shifted so its rank u is global layer i=t+u. Give the edges from rank u to u+1 weight sqrt(E q^(t+u)) (a real positive number); define R' by weighted adjacency and L'=(R')^*. This changes neither the string spaces nor their support. A string starting at h ends at N-h; in global indices its interval is [r,s]=[t+h,D-h]. Formula (8) shows the weighted LR scalar across global layers a-1,a is
E q^(a-1) q^h [a-r][s-a+1], precisely (4) since h=D-s. Thus the string multiplicities in this comparison model are exactly (3), with no strings of negative t.

There are G(N,i-t) vertices at layer i of each copy. Therefore the comparison-model layer size is
Σ_{t=0}^i G(D,t)F_t G(D-t,i-t)=G(D,i)Σ_{t=0}^iG(i,t)F_t=n_i by (7).

An upward k-path from a given vertex at global layer i has ∏_{j=0}^{k-1}[D-i-j] choices, since its remaining rank is N-(i-t)=D-i. Each such path has ∏_{a=1}^k[a] reverse paths (all complete flags in the k-dimensional quotient). A weighted up-and-back path has product of edge weights E^k q^(ki+k(k-1)/2), independent of the copy or individual path. Consequently the weighted comparison model has exactly the same T_{ij} as Γ for every i,j. With the same individual string weights (4), its multiplicities satisfy the same triangular equations (5). Uniqueness proves (3). No graph isomorphism to a lattice union is asserted: this is an equality of weighted string data and traces.

## 5. Return to the adjacency eigenvalues

By source Corollary 7.7, a string of diameter d=s-r has the distinct eigenvalues θ_{D-d},θ_{D-d+2},...,θ_{D+d}, each once. Equivalently its contribution to θ_l is 1 iff d≥|D-l| and d≡D-l (mod 2). In (3), d=D-t-2h. For fixed t the condition is t≤k=min(l,2D-l), t≡k mod 2, and 0≤h≤(k-t)/2. Sum (9) over that interval of h; it telescopes to G(D-t,(k-t)/2), proving (2). This yields an O(D²)-arithmetic closed formula for the complete spectrum from precomputed Gaussian coefficients, F_t and powers. No approximate eigenvalue grouping is involved. For example D=3,q=2,E=2 (135 vertices) gives multiplicities (1,7,35,49,35,7,1), and D=4,q=2,E=2 gives (1,15,155,525,903,525,155,15,1). With q=4,E=2,D=3 the list is (1,21,231,385,231,21,1). Symmetry l↔2D-l is consistent with bipartiteness.

The calculation also shows that the orthogonal string data of the full bipartite graph depend only on D,q,E. The positive recurrence (1) extends to integer E≥1; the source question excludes E=1 (already-bipartite Δ). We do not assume its assertion of all 2D+1 distinct occurring eigenvalues for E=1; the algebraic formula then assigns zero to odd-indexed ones.

## 6. Reproduction, scope and priority

- [Exact integer check](../sims/check.py) computes (5) and (1)–(3) separately, with exact divisibility checks, nonnegative multiplicities and total dimension, across 156 parameter triples D=1..12 and 13 pairs (including off-family and E=1 diagnostics). It constructs binary symplectic polar graphs in ranks 1..4 directly from isotropic subspaces and checks the first D+1 even adjacency traces against (2). The distinct D+1 absolute squared eigenvalues and bipartite symmetry mean these exact moments determine all multiplicities for those examples.
- [Lean core](../sims/DualPolar.lean) kernel-checks the unbounded positive-diagonal triangular uniqueness argument for the literal normalized interval coefficients and verifies the small concrete tables by `decide` (no `sorry`, no `native_decide`). Local Lean 4.36.0-rc2: uniqueness depends only on propext, Classical.choice, Quot.sound; four concrete certificates axiom-free. The geometry, general q-binomial identities and weighted-lattice decomposition remain analytic; this is not a claim of full Lean formalization.
- Primary source fidelity: published DOI indexed text explicitly gives Eq. (19), Theorem 5.2, Eq. (23), Corollary 7.7 and the exact Problem 7.13 following Corollary 7.12. The published journal and preprint use the full bipartite graph, not double cover. The journal's full page was inaccessible to the browsing tool, but exact equations and problem text were returned in the indexed article; a reviewer should inspect the original PDF or version of record directly.
- Scoped discovery search (2026-12-06): DOI/arXiv ID + "Problem 7.13", "full bipartite" + "dual polar" + "multiplicities", Rogers–Szegő + dual polar, and endpoint/diameter multiplicity literature. Found the source open question, an open-problem index, Worawannotai (LAA 2013, DOI 10.1016/j.laa.2012.08.016) on dual q-Krawtchouk modules, and Bernard–Crampé–Vinet, *The Terwilliger algebra of symplectic dual polar graphs, the subspace lattices and Uq(sl2)* (Discrete Math. 345 (2022), DOI 10.1016/j.disc.2022.113169), giving module multiplicities in the symplectic case. The latter is substantial prior partial overlap, not evidence that all polar families are resolved; our uniform trace argument and closed formula do not depend on its group representation. Terwilliger (1990), *The incidence algebra of a uniform poset*, DOI 10.1007/978-1-4613-8994-1_15, is also relevant; source points to Thm 2.5(3). The accessible text did not establish the full all-family solution in prior literature. No global novelty claim is made; review of Terwilliger 1990 and later polar-space multiplicity papers remains essential. Original candidate count unchanged until independent A/B and final priority.

