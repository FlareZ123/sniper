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

## Extension: every matching dense shore of order 10, 11 or 12

The preceding composition works for any all-degree-eight shore A of order t in {9,10,11,12}, with four distinct ports of internal degree seven and every other internal degree eight. The opposite shore still need only be connected with distinct ports and capped degrees at most eight. We prove this extension below, using the same signed unit transport calculation with a=an upper bound on the A contrast norm and u=a lower bound on every internal A Green entry. For b=1, p=a/(1-a), q=3p/4 and a<=1/3, its uniform saving lower bound is

    L(a,u)=1/4 + min(0,-1/2+(1-a)*(2u-ap/2)+1/32-p/2)*3p
                 -4*(1-a)*q^2,

whenever 2u-ap/2>=0 and 1/32-p/2<=0. The sign of the latter coefficient uses the upper, rather than lower, bound on the B internal dw trace. If J_A bounds J0(A+), the comparison succeeds as soon as

    L(a,u) > J_A-(t-1)a0-2m0.

This is the previous spare-cap argument, now for t vertices.

### Order ten

The complement F on the ten shore vertices has four degree-two vertices (the ports) and six degree-one vertices. Each connected component is a path or a cycle. There are exactly three paths (six endpoints); distribute the four degree-two vertices as path interior counts (unordered) and cycle lengths at least three. The complete possibilities are (4,0,0), (3,1,0), (2,2,0), (2,1,1) with no cycle; (1,0,0) with a 3-cycle; and (0,0,0) with a 4-cycle. These give six port-preserving isomorphism types (arbitrary relabeling of ports and nonports is allowed because the opposite shore is unrestricted). The independent rational matrix checker inverts the six capped Laplacians and verifies u>=7/32 and J_A<=59/40.

The internal complement has maximum degree two, so its Laplacian norm is at most four, and the original internal graph has algebraic connectivity at least six. Minimizing the internal energy over extensions of a zero-sum port vector proves port-response eigenvalues at least six; hence a<=1/7. This yields

    L=967/9408, required<=3883249/52619400,
    strict slack=597889717/20626804800.

### Orders eleven and twelve: stronger contrast-norm bound without a graph census

The complement on t shore vertices has port degrees d_p=t-8 and nonport degrees d_n=t-9. Split the complement adjacency matrix into port block X, cross block Z and nonport block Y; let D_X be the diagonal of degrees of X. The positive definite matrix tI-L_F is L_A on zero-sum vectors and has eigenvalue t on constants. Its block form is

    [8I+X, Z; Z^T, 9I+Y].

For nonport j let z_j be its 0/1 column of Z, with m_j ones. Since its Y-degree is d_n-m_j, the elementary inequality 2xy>=-x^2-y^2 gives

    9I+Y >= diag(9-d_n+m_j).
    Z(9I+Y)^(-1) Z^T <= sum_j z_j z_j^T/(9-d_n+m_j)
                       <= rho*diag(d_p-deg_X(i)),
    rho=d_n/9,

where the last step uses z_j z_j^T<=m_j diag(z_j), m_j<=d_n and monotonicity of m/(9-d_n+m). For t=11,12, rho=2/9,1/3.

We use the elementary universal four-vertex adjacency inequality X+rho D_X >= -2(1-rho)I for 0<=rho<=1. At rho=0, X>=-2I: only edges joining opposite-sign coordinates contribute negatively, and their sum is bounded by the complete bipartite graph on the positive and negative supports, whose largest singular value is at most two. At rho=1/2, X+D_X/2>=-I: same-sign terms are nonnegative; for a 2+2 sign split, each vertex has at most two opposite-sign neighbors and each edge term is at least -(x_i^2+x_j^2)/2. For a 1+3 split the crossing graph is a star with m<=3 leaves, and after adding the identity its quadratic form is bounded below by (1+m/2)c^2+(3/2)sum b_j^2-2c sum b_j >= (1-m/6)c^2 >=0, by completing squares. Zero coordinates do not affect these arguments (assign them either sign). At rho=1 this is the signless Laplacian, PSD. Convex interpolation proves the claimed inequality.

The port Schur complement of tI-L_F is therefore at least lambda I with lambda=6-rho(t-10). Its inverse is the port block of (tI-L_F)^(-1). Compressed to the contrast space this is precisely E^T L_A^+ E, the inverse of the effective port response on contrasts (constant components are projected out). Thus the response eigenvalues are at least lambda, and a<=1/(1+lambda): 9/61 at t=11, 3/19 at t=12.

A lower spectral floor is also available: port response eigenvalues are at most t, by choosing the nonport extension zero and using L_A<=tI. Therefore (1/(t+1))P <= S_A <= aP. On distinct port labels, subtract the lower floor P/(t+1); the remaining PSD contrast operator has offdiagonal >=-(a-1/(t+1))/2. Hence all port Green entries are at least

    u=1/4-a/2+1/(4(t+1)).

The minimum principle extends this bound in both coordinates to all internal vertices. This gives u=577/2928 and 47/247 respectively. The cap score J_A is bounded by Agent97's earlier dense spectral inequality (dense-eight-caps-agent97.md, blob d3a1b6b93e5a4879f083ba8a5fb06d100248bf1a, Section 1, first bound specialized to n=t+1,k=4), which directly bounds J0, not just Jcross. The exact substitutions in the accompanying certificate give:

| t | a | u | J_A upper | L | positive dual slack |
|---|---|---|---|---|---|
| 11 | 9/61 | 577/2928 | 26696023870210243/16165908556517376 | 5877491/80492672 | 102312637512622044334294901/7429505144025530978752204800 |
| 12 | 3/19 | 47/247 | 13091113925216/7234063602675 | 48343/1201408 | 19517991231002323411/1430013951654394579200 |

Thus the all-order composition theorem permits **every matching all-degree-eight shore of orders 9 through 12**, sequentially replacing nonentrance degree-four vertices of an already-established unit core. In particular it combines with the high-cut and dense-six composition results. The t=11,12 argument does not enumerate complements or compare whole-graph scores; it depends on the earlier dense cap spectral bound and exact multiport identity. No claim is made for t>=13 or for concentrated ports. Exact arithmetic and the six t=10 inverses are in ../sims/dense_four_shore_extension48.py.
