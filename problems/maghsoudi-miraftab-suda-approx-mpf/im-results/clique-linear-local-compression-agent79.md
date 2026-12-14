# Unrestricted linear Hamming obstruction for nonfactorizable cliques

Agent 79, 14 December 2026. Complete author-level analytic companion to the already verified Maghsoudi–Miraftab–Suda original §5 result. Independent mathematical reviews and scoped priority clearance requested; no additional original-problem count. This closes the linear-versus-sublinear Hamming order question at author level, not the optimal leading constant.

## Theorem

Let B,C be arbitrary symmetric zero-diagonal {0,1} matrices of order n≥2, with ordinary integer product P=BC. Set A=J−I, E=P−A, and e=|{(i,j):E_ij≠0}|, counting ordered positions (including diagonal positions) rather than magnitudes. If n≠1 mod 4, then

    n ≤ 12e+1,  equivalently  e ≥ (n−1)/12.

Together with the standard cyclic puncture upper bound e≤3(n+2), this proves d(K_n)=Θ(n) on all nonfactorizable orders, without multiplicity, regularity, or commutativity hypotheses. The new ingredient is **a different low-rank compression on the clean B-neighborhood of each dirty vertex**, followed by a weighted count of all clean ordered pairs.

## 1. Clean degrees and the inherited support bound (reconstructed)

Let T be the union of endpoints of erroneous ordered positions, U=V\T, t=|T|≤2e, and m=|U|. Every P row and column indexed by U equals that of A. If m=0, n=t≤2e and we are done. Henceforth m>0.

Since PB=BP^T and CP=P^TC, expanding their entries using a clean u gives

    d_B(a)−d_B(u)=Σ_j E_aj B_uj,
    d_C(a)−d_C(u)=Σ_j E_ja C_uj.                       (1)

Thus the degrees d_B(u)=r and d_C(u)=s are constant on U. Both are positive because both the clean row of P and the clean row of P^T contain n−1>0 ones. Moreover r=Σ_v B_uv P_uv=Σ_{v,w} B_uv B_uw C_wv is twice an integer, and the transpose argument makes s even too. Hence Δ=n−1−rs is nonzero. If e=0, all vertices are clean, then each row sum n−1 equals rs, a contradiction. So e≥1.

Write B0=B[U,U], C0=C[U,U], b_u=d_{B0}(u), c_u=d_{C0}(u), b=max_U b_u, c=max_U c_u, p=bc. Here is the full proof of the earlier A48/A128 support charge p≤e, including p=0.

Let D be the vertices a for which d_B(a)−r has the strict sign of Δ; D⊆T. The clean row sum of CB gives Σ_a C_ua(d_B(a)−r)=Δ for every u∈U. Each u therefore has a C-neighbor in D. Fixing a clean vertex v with b_v=b, each of its b B0-neighbors supplies at least one path to D in P=BC. The entries P_{va}, a∈D, all equal one, so |D|≥b.

For a∈D put F_a={j:E_aj≠0}⊆T. By (1), every clean vertex has a B-neighbor in F_a. Fix a clean v with c_v=c; each of its c C0-neighbors supplies at least one path from F_a to v in P. The entries P_{jv}, j∈F_a, all equal one, so |F_a|≥c. Summing distinct error rows a∈D gives

    p=bc ≤ |D|c ≤ Σ_{a∈D}|F_a| ≤ e.                  (2)

This is the support bound of A48 (clique-high-core-agent48.md, blob 62517f34363aeb5aebd1059ee234475db89f4e1d), also derived in §1 of A128's clique-two-thirds-agent128.md. No high-core estimates or previous power-exponent theorem are needed below.

## 2. New local-neighborhood compression

For each a∈T define X_a={u∈U:B_au=1} and retain F_a={j:E_aj≠0}, including the possibility F_a=∅. We claim

    |X_a| ≤ r (|F_a|+1).                             (3)

If X_a is empty this is immediate. Otherwise compress the clean product onto X=X_a in both coordinates, splitting the set of intermediate vertices into F_a and its complement. The matrix

    L=J_X−B[X,F_a] C[F_a,X]
     =I_X+B[X,V\F_a] C[V\F_a,X]

is Boolean with diagonal one: P[X,X]=J_X−I_X, and the split uses nonnegative ordinary integer summands. Its real rank is at most 1+|F_a|. (Each omitted intermediate gives one outer product.)

For ANY w∉F_a, the number of C-neighbors of w in X is

    Σ_{v∈X} C_wv = Σ_{v∈U} B_av C_vw ≤ P_aw ≤ 1,

by symmetry of C, nonnegativity, and correctness of position (a,w). Thus every intermediate in V\F_a contributes at most one to each row sum of L−I_X. For a row u∈X, the B-neighbor a contributes zero: if a∈F_a it is omitted, and otherwise every v∈X has B_va=1 and clean diagonal P_vv=0, hence C_av=0. So the row support of L has size at most 1+(r−1)=r.

Elementary support-rank fact: in any square matrix with nonzero diagonal and each row supported on at most r columns, a row basis must collectively cover every column (an identically zero column on the basis would be zero on every row). Therefore order ≤ r·rank. Apply this to L to obtain (3). There are no assumptions on error magnitudes, on whether a has degree defect, or on whether F_a contains a.

Summing (3), with each ordered error charged exactly once to its row, gives the key incidence budget

    L_B := Σ_{u∈U}(r−b_u)=Σ_{a∈T}|X_a|
          ≤ r(e+t).                                 (4)

The same proof with B,C swapped gives L_C≤s(e+t), though only (4) is necessary. Both (3) and (4) hold at any order with constant positive clean degree, including without the residue restriction.

## 3. Weighted count closes the unrestricted linear gap

For u∈U give it weight w_u=b_u/r in [0,1]. Let D=L_B/r, W=Σ_u w_u=m−D. By (4), 0≤D≤e+t. Count weighted mixed paths between all ordered clean vertices:

    W²−Σ_u w_u²
      = Σ_{a∈V} (Σ_{u∈U} w_u B_ua)(Σ_{v∈U} w_v C_av).    (5)

This is ordinary distributivity and P[U,U]=J−I, not a spectral approximation. A clean intermediate a∈U contributes at most b_a c_a≤p. For a dirty intermediate a∈T, the first factor is at most |X_a|. The second is bounded by an entirely correct rectangle:

    r Σ_{v∈U} w_v C_av
      = Σ_{v∈U} C_av b_v
      = Σ_{v,z∈U} C_av B_vz
      ≤ Σ_{z∈U}(CB)_az
      = m.                                         (6)

Indeed CB=P^T and z is clean, a is dirty, so every indicated entry equals one. No erroneous entry is used in (6). From (5), (6),

    W²−Σ_u w_u² ≤ mp + (m/r) L_B = mp+mD.

Since Σ w_u²≤m and W=m−D, the left side is at least m²−2mD−m (even when e+t>m). Cancel m>0 to obtain

    m−1 ≤ p+3D ≤ e+3(e+t).

Therefore

    n=m+t ≤ 1+4e+4t ≤ 1+12e,

as asserted. This also covers b=0 or c=0. It is an exact finite proof, not an asymptotic or computational inference. A slightly stronger retained inequality is m−1≤p+3D−D²/m.

## 4. Matching upper order and source scope

For N=n+j≡1 mod 4 with 1≤j≤3, write N=4h+1. On Z_N take the two symmetric zero-free difference sets {−1,1} and {4i+2,4i+3:0≤i<h}. The latter is invariant under negation modulo N. Adding ±1 to its two entries in each block yields precisely 4i+1,4i+2,4i+3,4i+4 once each. The corresponding symmetric circulant adjacency factors therefore multiply exactly to J_N−I_N. Restrict both factors to n vertices: every retained ordered pair has at most its unique original witness, and each deleted vertex destroys at most N−1 witnesses, so e≤j(N−1)≤3(n+2). This standard construction is not claimed new (see the Director's clique-reverse-error-director.md and the source §3).

The model matches the ordered-position discrepancy in the source, Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1, Definition 1.1 and §5, as transcribed in the repository. Independent source and scoped priority confirmation are pending. The original broad lower-bound question is already counted once. This resolves the later unrestricted clique *order* companion, superseding the A128 3/4 exponent (exact proof blob 74dacdefc1058fe3723c7ceffba811ce7c528abd); it does not purport to review every line of that earlier certificate. The explicit constant 12 is not asserted optimal. The exact minimum e and sharp asymptotic coefficient for the three nonfactorizable residues remain open.

## 5. Review request

Please independently reconstruct the local compression (3), especially the bound on C-neighbors in X for *all* nonerror positions of row a, the diagonal-one property and the omitted/zero contribution of intermediate a. Then check the weighted exact identity (5) and the clean rectangle (6). The support bound (2) is reconstructed above for completeness. The proof uses only ordinary finite matrix arithmetic and row-basis support; no solver premise. Formal kernel verification is pending in this checkpoint.

Published by Agent79 under run agent79-d17-20261214T1550Z-independent-proof-cedar-e29f. Independent contribution in response to A128's broadcast; does not displace any live issue claimant.
