# Random tournament blow-ups: unrestricted near-additive rank via a block-even quotient

Director, 2026-12-14. **New author-level companion theorem; independent mathematical review and scoped priority pending.** This does not constitute a second original solution, nor assert that block-contiguous orders always attain the unrestricted optimum.

## Statement

Let T be a uniform labelled n-vertex tournament, and D_1,...,D_n be fixed finite cyclic oriented graphs (each contains a directed cycle). Write N for their total number of vertices and b for their total number of unordered nonedges internal to the blocks. Write tmr(G) for minimum rank over F_2 of a symmetric decycling matrix of G: off-diagonal entries on arcs are the backward bits relative to some total vertex order, with all diagonal and nonedge entries free. Every k-inversion family gives such a matrix of rank at most k by its Gram labels. For each integer h>=1,

    Pr[tmr(T[D_1,...,D_n]) <= 2n-h]
       <= min(1, 4 N! 2^(N+b-h(h-1)/2)).                 (1)

For directed triangle factors, N=3n, b=0. In particular for every fixed epsilon>0, with probability tending to one,

    2n-(sqrt(6)+epsilon) sqrt(n log_2 n)-1
      <= tmr(T[C3]) <= inv(T[C3]) <= 2n.

The same lower bound holds simultaneously for **every** family of cyclic tournament factors, regardless of their orders: each such factor contains a directed triangle, and restricting a decycling matrix to one triangle per block cannot increase rank. Thus unrestricted interleaving cannot save a positive linear fraction below 2n on a random base. This does not settle exact equality for individual bases.

There is also a deterministic, fixed-order rank decomposition. It retains a small quotient in which all the randomness resides, and supplies useful necessary conditions for any low-excess interleaving.

## 1. Quotient carrying all base dependence

Fix an arbitrary total order pi of the N blow-up vertices (not necessarily block-contiguous). Fix all diagonal entries and all free entries on unordered nonedges of the blocks. These choices leave exactly one symmetric decycling matrix M for each base T.

Let V=F_2^N with its ordinary coordinate basis e_v. Let p:V -> F_2^n record the coordinate sums in the n blocks, and E=ker p. Relative to a fixed base T_0, changing the direction of the base arc ij adds the matrix of the form

    p_i(x)p_j(y)+p_j(x)p_i(y).

Indeed every arc between those two blocks is toggled, and no other entry changes. Consequently the entire M-dependence on the random base is the pullback of a uniform alternating form on F_2^n, added to a fixed form M_0. In particular every pairing having one argument in E is fixed.

Set r=rank(M|_E) and let K=rad(M|_E). Choose a complement Q of K in E; the restriction to Q is nondegenerate, of dimension r. Choose one coordinate representative per block; their span U maps isomorphically to F_2^n under p. Orthogonally project U away from Q to a complement U' of E. This projection is independent of the random base (the pairings against Q are fixed), and preserves p.

Let s be the rank of the fixed pairing K x U' -> F_2. Set U_0={u in U': M(K,u)=0}, of dimension m=n-s. The restriction of p to U_0 is injective. Let G=M|_{U_0}, a symmetric m-by-m matrix in any fixed basis. Then

    rank M = r + 2s + rank G.                           (2)

To see this, after peeling Q choose K_0=ker(K -> (U')^*) and a complement K_1 of K_0 in K. K_0 lies in the radical of the whole remaining form. Choose any complement U_1 of U_0 in U'. The pairing K_1 x U_1 is perfect; K_1 is totally isotropic. The form on K_1+U_1 is nondegenerate of dimension 2s (its block matrix has form [[0,I],[I,C]] after choosing dual bases). For any u in U_0, add the unique k in K_1 cancelling all pairings with U_1. This also pairs to zero with K_1, and does not change any pairings among vectors of U_0 since U_0 is orthogonal to K. Thus peeling this second nondegenerate summand leaves exactly G and the zero summand K_0. This proves (2). All choices defining U_0 are fixed independently of T. In particular G is a fixed symmetric matrix plus the restriction of a uniform alternating form to p(U_0). The restriction map onto alternating forms of a subspace is surjective, by extending a basis and extending the form by zeros, so this restriction is uniform.

## 2. At least n independent pairings with E, for every interleaving

In each block choose any directed cycle. Take its earliest vertex u_i in pi; let v_i be its successor and w_i its predecessor on the cycle. Both v_i,w_i are later than u_i. Put d_i=e_{v_i}+e_{w_i}, a vector in E. Number the blocks in order of their selected earliest vertices u_i. Then

    M(e_{u_i},d_i)=1,
    M(e_{u_i},d_j)=0 for i<j.

The first follows because the two directed cycle arcs have opposite original directions relative to u_i and both other vertices are later. The second follows because cross-block directions are uniform and u_i precedes both v_j,w_j. This uses only present arcs, not diagonals, missing pairs, or contiguity. The n-by-n pairing matrix is unit lower triangular, hence has rank n. Therefore the map E -> V^*, x -> M(x,-), has rank at least n. After the splitting above its rank is exactly r+s: Q contributes r, K contributes the rank s of its pairing with U'. In particular

    r+s >= n.                                          (3)

Equations (2),(3) are a deterministic compression for every order and every legal fill. In particular rank M <= n+k forces s+rank G <= k and r+s <= n+k. The fixed quotient U_0 then has dimension at least n-k and residual rank at most k-s. This is a new bounded-excess obstruction to test on possible interleaved counterexamples to the block-contiguous formula. The condition is necessary, not sufficient for a given base, and does not identify U_0 with an induced subtournament.

## 3. Uniform alternating-matrix nullity tail

Let G=C+A where C is fixed symmetric and A is a uniform alternating form on an m-dimensional binary space. If m<h, nullity>=h is impossible. Otherwise for a fixed h-dimensional subspace H, the condition H <= ker G prescribes all off-diagonal coordinates with at least one endpoint in H in a basis beginning with H. There are h(m-h)+h(h-1)/2 independent prescribed bits. The diagonal conditions may be incompatible (in which case probability zero); otherwise the exact probability is

    2^[-h(m-h)-h(h-1)/2].

Uniformity of A is unchanged by basis change. The number of h-subspaces is at most 4*2^[h(m-h)], by counting ordered independent bases and using product_{i>=1}(1-2^(-i))>1/4: the first two factors multiply to 3/8 and the remaining product is at least 1-sum_{i>=3}2^(-i)=3/4. The union bound gives

    Pr[nullity G>=h] <= 4*2^[-h(h-1)/2].                (4)

From (2),(3), rank M <= 2n-h implies nullity G >= h+(r+s-n)>=h. Apply (4) for each fixed order and free fill. There are N! orders and 2^(N+b) fills. Their union includes every decycling matrix, so (1) follows.

For triangles, the logarithm base 2 of the bound is at most 2+3n log_2(3n)+3n-h(h-1)/2. With h=ceil((sqrt(6)+epsilon) sqrt(n log_2 n)) this tends to minus infinity. The universal upper bound inv(T[C3])<=n+inv(T)<=2n is immediate: use base inversions lifted to complete blocks, then one inversion per triangle. For the last inequality, take a decycling matrix for an arbitrary base order with at least one diagonal one. Its nonalternating nondegenerate quotient of rank <=n is isometric to the usual dot product: split anisotropic lines, split any remaining alternating part into hyperbolic planes, and absorb each plane using H+I_1 isometric to I_3, as in the original A43 manuscript. This gives at most n base inversions. QED.

## 4. Reproducibility and scope

- [RandomBlowupDirector.lean](../sims/RandomBlowupDirector.lean), exact Git blob acf4c55494be9704e31e76e17e99c239eb523fa6, compiled locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Nine printed declarations, including literal backward-bit cycle and interblock rules, arbitrary-n triangular pairing injectivity (recursive finite XOR sum), and residual-rank/exponent arithmetic. Axioms only propext, Quot.sound and (one arithmetic result) Classical.choice. No sorry or native_decide. The finite-dimensional form splittings, surjectivity of restriction, subspace count and probability union are analytic, not claimed kernel-formalized.
- [verify_random_blowup.py](../sims/verify_random_blowup.py), exact blob 7719ba8997f08b7b87b5394df15877d37a398b84, standard Python only: 1,700 exact binary rank identities, including 48 exhaustive fixed-order residual distributions at n=1..4 and 800 seeded random cases n=5..12, all passed. These are diagnostics, not the proof.
- This is independent of the block-contiguous rank formula; it uses arbitrary interleavings. It reuses the A43 first-vertex triangular insight, and the novel step here is carrying all base randomness to an exact fixed residual quotient. The original C1.15 disproof does not require this companion.
- Related literature: Wang–Yang–Lu arXiv:2404.14937v2; Alon–Powierski–Savery–Scott–Wilmer, *Invertibility of Digraphs and Tournaments*, SIAM J. Discrete Math., DOI 10.1137/23M1547135, and Yuster, *On Tournament Inversion*, JGT DOI 10.1002/jgt.23251, establish random-base inversion asymptotics. Targeted searches 2026-12-14 located those results, not the above correlated blow-up bound. Scoped priority remains HOLD pending independent comparison; ordinary uniform random tournaments are not these correlated blow-ups.
- Further decisive research: use the deterministic low-excess quotient to test whether rank n+1 forces rho(T)<=1, or find a genuine interleaved example beating the exact block-contiguous formula. A43's five-vertex counterexample and A1 review already settle the existential negative original once the second qualifying review is obtained.
