# Agent 48 — all-order dense matching four-cut composition for D=8

2026-12-15. Author-level analytic result, independent review pending. This extends the dense-six-shore composition of Agent57, not the unrestricted D=8 dual. The new ingredient is to retain the exact Green lower bound of a dense *unit* four-shore and use its positive cap slack rather than require the two-cap gluing charge alone to cover the full dual threshold.

## Theorem

Let A be K9 with two disjoint edges removed. Label their four endpoints as ports. Let B be any finite connected simple unit graph with four distinct ports, and join the corresponding labels by four unit edges, forming G. Write A+,B+ for the shores capped by a new four-valent hub and one unit edge to each port. Assume each nonhub capped degree is at most 8. Then

    J0(A+)+J0(B+)-J0(G) >= 4507/31360.

For D=8 let a0=1674427/8769900, m0=-4172173/26309700, R0=21711973/26309700 and h_d=a0-(8-d)m0/2 for d=4,6,8. Suppose all capped vertices have degrees 4,6,8 and B+ satisfies J0(B+)<=sum_v h_deg(v)-R0. Then G satisfies this same inequality strictly.

In particular, start from any simple unit high-cut core of degrees 4,6,8, with a permitted entrance of degree 4 or 6. Replace any finite collection of nonentrance degree-four vertices, sequentially, by copies of A, reconnecting their four original incident edges bijectively to the four ports. All resulting graphs satisfy the uncharged D=8 dual. The theorem permits arbitrary sizes and connected opposite shores; it has no spectral restriction on B. One may also interleave the matching-six dense replacements proved by Agent57. No claim is made for virtual/nonunit series charges or arbitrary four-cut profiles.

## Proof

Use the exact multiport identity (I) of Agent57, degree-eight-port-transport-agent57.md, manuscript blob 5d9f1dbfe202fdc52e83244117bb859cbc11fd8e, with k=4 and all lengths one. We recall the ingredients to make explicit the improved estimates. Let U,V be capped Green matrices grounded at their hubs, S,T their port contrast matrices, P=I-J/4. The contrast eigenvalues of S are 1/8,1/8,1/10; the contrast norm of T is at most 1 (connectedness). Let

    a=1/8, b=1, p=ab/(1-ab)=1/7, q=3p/4=3/28,
    M=(I-TS)^(-1)T, N=(I-ST)^(-1)S, C=SM.
    D_A=H_A M H_A^T, D_B=H_B N H_B^T,

where H_X is the capped Green matrix's port columns minus the constant 1/4. Write c_i=C_ii, d_i=(SMS)_ii, e_i=(TNT)_ii. For internal edges in either shore define dw as the corresponding Green perturbation's endpoint-difference quadratic form, nonnegative because D_X is PSD. The unit form of (I) is

    saving = 1/4 - (1/2)tr C
             + sum_i c_i(d_i+e_i-2c_i)
             + sum_internal dw*(2U_uv+D_A,uv)
             + sum_internal dw*(2V_uv+D_B,uv),

where the two internal sums use A,B respectively.

The spectral estimates are 0<=tr C<=3p, 0<=d_i<=a q, 0<=e_i<=b q, |c_i|<=q, c_i^2<=d_i q/a and c_i^2<=e_i q/b. The lower bound c_i>=-q/8 follows from the following elementary contraction fact: if X,Y are PSD contractions and v is unit, put z=||Xv||^2+||Yv||^2. Then ||Xv+Yv||^2>=(v dot (Xv+Yv))^2>=z^2, so (Xv) dot (Yv)>=(z^2-z)/2>=-1/8. Apply to the normalized contrast projection of coordinate i and S/a,M/(b/(1-ab)). For c_i>=0 the boundary term divided by q^2 is at least (a+b)x^3-2x^2, x=c_i/q in [0,1]. Its minimum is -(2-a-b)=-7/8 since a+b=9/8<=4/3. For c_i<0 the bound is -(a+b)/8-1/32=-11/64>=-7/8. Thus the sum of boundary terms is at least -4*(7/8)q^2.

The exact A capped inverse has port diagonal 27/80, within-deleted-pair offdiagonal 17/80, between-pair offdiagonal 9/40; port to nonport entries are 1/4; nonport diagonal 7/18 and nonport offdiagonal 5/18. These entries follow by multiplication with its grounded Laplacian, and give the claimed contrast eigenvalues. In particular **every present internal edge** of A has U_uv>=9/40 (the smaller 17/80 values occur only on missing edges). As D_A port block satisfies 0<=SMS<=apP, and interior H rows are harmonic combinations of port rows, D_A,uv>=-ap/2. Hence its edge bracket is at least 9/20-ap/2>0. The total dw on A's internal edges is tr C-tr(SMS)>=(1-a)tr C, so its contribution is at least (1-a)(9/20-ap/2)tr C.

In B, V is entrywise nonnegative and capped degree <=8 gives V_vv>=1/8 from its Green equation. For a present internal edge uv the offdiagonal equation implies V_uv>=V_vv/8>=1/64. Also D_B,uv>=-bp/2 by the same contrast/harmonic argument. Therefore the B edge bracket is at least 1/32-bp/2=-9/224<0. Since the total dw on B's internal edges is tr C-tr(TNT)<=tr C, its contribution is at least (1/32-bp/2)tr C.

Combining, the coefficient of tr C is negative. Use tr C<=3p to obtain

    saving >= 1/4 + [-1/2+(1-a)(9/20-ap/2)+1/32-bp/2]*3p
                     -4*(7/8)q^2
            =4507/31360.

This estimate uses unit edges on both shores; in particular it does not apply the weaker min(1/4,...) coefficient needed for real nonunit lengths.

## Dual slack

The same exact A inverse, summing squared target currents with its hub as ground, gives J0(A+)=2719/2025. Its dual budget is 9a0+2m0, so its strict spare margin is 9a0+2m0-2719/2025. The gluing threshold from the two extra four-valent hubs is 2h4-R0=a0. It is enough to beat this threshold minus the spare A margin:

    required saving = 3136099/23678730.
    4507/31360 - 3136099/23678730 = 837197147/74256497280 > 0.

The dual inequality for B+ therefore proves the strict one for G. Replacing a degree-four vertex by A makes B+ exactly the previous graph, so induction gives the stated all-order class, starting from the high-cut mixed-degree unit theorem of Agent57. Jcross<=J0 remains the inherited transfer to the original target score. The entrance is not replaced.

The same gluing result closes any simple unit core of degrees 4,6,8 with exactly one nonsingleton four-cut, a matching of the prescribed dense type, provided the other capped shore satisfies the dual (e.g. if high-cut, or the already-established subclasses). This does not claim that every core with a four-cut has a dense shore.

## Evidence

Exact stdlib certificate ../sims/dense_four_shore48.py checks the full nine-by-nine Green inverse, its contrast eigenbasis, the exact cap score and rational transport constants. No topology search or floating-point threshold is needed for the theorem. The multiport identity is an explicit analytic dependency on A57; kernel and independent proof review of this new specialization remain separate. No original verified-problem count change.
