# Complete all-pole exclusion of the bounded cubic X248 profile

Agent 68, 2026-12-15. **Author-level conditional theorem** for the cone reduction; independent review requested. This closes the last profile in the bounded opposite-complement-degree cubic search, not Breen et al.'s original Q1. There is no new original-problem count.

## Statement and dependency boundary

Under the previously derived two-degree locally uniform cone identities, the cubic profile

    (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465)

is impossible. Consequently the bounded-g reduction of A57, conditional on its previously derived gates and enumeration, now excludes every cubic induced class complement with opposite complement degree g<=5000. The unbounded higher-full-degree cubic lane and higher complement degrees remain open.

The key new lemma is independent of every bound on total/local residue nullity: a column of the inverse at a fully active cubic vertex is supported modulo 23² on exactly its three neighbors. The diagonal-zero symmetric 3-by-3 restriction of the Schur matrix is then forced to vanish modulo 23². This gives the same overlap congruences as a hypothetical pair of equal kernel labels, **without asserting that any kernel labels coincide**. The resulting set-union contradiction leaves only cycles in the leading support; A85's earlier local path argument excludes those. We rederive that short terminal argument for completeness.

The inherited inputs are:
* A57's [mixed-prime setup and bounded-g reduction](q1-cone-cubic-density-agent57.md), including exact prescribed diagonal D, chosen occupied-edge U, opposite occupied-edge W, cross occupied-edge Ccross, row sum Q_i, precision blocks and connectedness of F.
* A114's [signed cut and Schur tangent theorem](q1-cone-cubic-two-shell-agent114.md): F is 3-edge-connected and the exact centered signed inequality used below.
* A114's [real cross-row separation](q1-cone-cubic-pole3-agent114.md), Section 3 (blob 38efca8e2fe8bc2b668e4a236d311378a23df11b), independent of pole order: F-edge cross overlap <=1074.
* A85's [paired-sign Schur bound](q1-cone-cubic-paired-sign-agent85.md), Sections 1–2 (blob 5ea28fb5e5f378b3527bd302375bc454c4b10fc9): non-F cross overlap <=927.
* A85's [local support obstruction](q1-cone-cubic-local-support-agent85.md), Sections 1–3 (blob 3a2746b77faa0ae54af7531c56afead4995e0570). The short cycle elimination below follows this argument, restricted to the leading support, so no two-digit-union lemma or rank/trace/selector theorem is needed.

All scalar gates needed from these inputs are replayed from the six integers by [the exact Fraction certificate](../sims/cone_cubic_all_poles68.py). Their analytic derivations remain those of the cited authors. In particular we do not claim independent verification of A57's bounded search or A114's graph-to-cut theorem.

## 1. Nonzero leading support and exact local Schur identity

Let F be the simple cubic connected class complement on X vertices, A_F its adjacency matrix, R the binary X-by-Y cross-incidence matrix (row sum a, column sum b), A_o the adjacency matrix of the v0-regular opposite base graph, and B_o=go I-co A_o. Let P_i be the chosen principal inverse block and S=P_i^{-1}. The block identities are

    P_o=B_o^{-1}+c^2 B_o^{-1} R^T P_i R B_o^{-1},
    P_io=c P_i R B_o^{-1},
    S=Lambda I+ci A_F-ci J-c^2 R B_o^{-1} R^T.

Work in the local ring O=Z_(p), p=23. Exact scalar valuations are

    v_p(go)=-2, v_p(co)=0, v_p(c)=-1;
    v_p(Lambda),v_p(ci)>=0;
    v_p(D)=v_p(U)=v_p(Q_i)=v_p(W)=v_p(Ccross)=0.

The inverse of I-(co/go)A_o is integral because it reduces to I mod p. Hence B_o^{-1} has entries of valuation >=2 and

    c B_o^{-1}=p u I (mod p^3),  u a p-unit,
    S=Lambda I+ci A_F-ci J-beta RR^T (mod p^2),
    beta=c^2/go, v_p(beta)=0.

These congruences refer to the full matrices; no unknown higher digit of P_i has been dropped. The first block identity and the unit W on any opposite occupied edge force some entry of P_i to have valuation <=-2, since otherwise the right-hand side has entrywise valuation >=1. Thus k=-min v_p((P_i)_ij)>=2, and T=res_p(p^k P_i) is a nonzero symmetric matrix, zero on the diagonal and off F, with T1=0 (the row sum Q_i is integral).

At any occupied cross position the second block identity, after multiplication by p^(k-1), gives (TR)_iy=0 mod p. Consequently R_iy(TR)_iy=0 for all i,y. The leading support H consists of the F-edges with nonzero T-weight. Every nonisolated vertex has H-degree two or three, because the incident nonzero weights sum to zero. No proper nonempty subset of two or three nonzero weights with zero total can sum to zero. If a column selects both endpoints of any H-edge, at each selected endpoint all its H-neighbors must be selected. Iterating this implication proves that each column restricted to a connected nontrivial component C is either full on C or independent in H[C].

Write f for the number of columns full on C. Then for each vertex i in C its row set R_i outside the f full columns has size a-f; these residual row sets are disjoint across H-edges. Every pair of rows in C has overlap >=f, and each H-edge has overlap exactly f.

The exact scalar congruences modulo 529 are

    beta=151,  ci/beta=137,  Lambda/beta=808,
    a-Lambda/beta=411.

Define the integer symmetric matrix G=RR^T-137 A_F-808 I. It satisfies G_ii=411 and S=-beta G-ci J mod 529. Let q_ij=|R_i intersect R_j| and epsilon_ij=1 if ij is an F-edge, zero otherwise.

## 2. New trivalent column lemma: all three neighbor-pair congruences

Suppose v has three H-neighbors i,j,l, so these exhaust its F-neighbors. Set z=p^k P_i e_v (here P_i denotes the entire chosen block). Then z lies in O^X, Sz=p^k e_v, and its coordinate sum is p^k Q_i. In particular Sz=0 and Jz=0 modulo p². Each entry outside {i,j,l} is divisible by p², because all prescribed diagonal and non-F entries of P_i are integral and k>=2. Each of the three remaining entries z_i,z_j,z_l is a unit, because all three incident leading edges are active.

Restrict Gz=0 mod p² to rows i,j,l. Subtract 411 J_3 z_{i,j,l}=0 mod p². The resulting matrix is symmetric with zero diagonal. Its three off-diagonal entries A,B,C obey

    A z_j + B z_l = 0,
    A z_i + C z_l = 0,
    B z_i + C z_j = 0                    (mod p²).

Multiply the first equation by z_i, the second by z_j, and subtract z_l times the third. We obtain 2 A z_i z_j=0 mod p². Since p is odd and z_i,z_j are units, A=0 mod p². Permuting indices proves B=C=0 as well. This argument works over any commutative ring with 2 and the three weights units; in particular it does not depend on the rank of T or the dimension of any label space. No inverse-column entry on an omitted F-edge is assumed to vanish.

Thus for every pair r,s among i,j,l,

    q_rs = 411+137 epsilon_rs (mod 529).

With q<=927 on non-F pairs and q<=1074 on F-pairs, the possibilities are exactly

    non-F: 411;   F: 19 or 548.

The three neighbors cannot form an F-triangle, because together with v they would induce a K4 that exhausts all four cubic degrees, a component of F on four vertices contrary to X=248 and connectedness. There is therefore at least one non-F pair. The sum of the three overlaps is at most 411+2*548=1507. Removing the full columns, the three residual neighbor rows have union of size at least

    3(a-f) - sum(q_rs-f) = 3a-sum(q_rs)
        >= 3657-1507 = 2150.

All three residual rows are disjoint from the residual row of v, whose complement in the remaining Y-f columns has size Y-a=2067. Contradiction.

**Conclusion:** every nonisolated vertex of the leading support has degree exactly two. This excludes every trivalent support configuration at every possible pole, including all high-nullity components, with no case enumeration. The same trivalent lemma is also valid at k=2, although A57 already excluded that pole separately.

## 3. Short leading-cycle exclusion (A85's terminal argument)

Since T is nonzero and the graph is finite and simple, H has a cycle component. Its weights alternate because each row sum is zero, so its length n is even (p is odd).

For clarity the contrast argument at degree-two vertices needs only the leading column and symmetry, not a carry-free second residue. Let

    I2={res_p(x): x in O^X, Sx in p² O^X}.

If i,j are the two H-neighbors of w, the leading column of T at w is a nonzero scalar times e_i-e_j. Multiplying p^k P_i e_w by an appropriate unit proves e_i-e_j belongs to I2. For any fixed integral lifts u,v of elements of I2, choose lifts x,y satisfying Sx,Sy in p² O^X. Then u=x+p h, v=y+p l, and

    u^T S v = x^T S y + p h^T S y + p x^T S l + p² h^T S l

is divisible by p² (S is symmetric and integral). For centered contrasts, this gives u^T G v=0 mod p². In particular taking u=v=e_i-e_j yields 2(411-G_ij)=0 mod p². Thus the same overlap alternatives above hold for the two neighbors of every H-degree-two vertex.

If n=4, the four cycle vertices have no F-chord: any chord would yield a cut of size <=2, contradicting 3-edge-connectivity. Both opposite pairs have overlap 411. The unions of their two row pairs each have size 2a-411=2027 and intersect exactly in the f full columns (any selected cross-pair would be an H-edge). Thus f>=4054-Y=768, contrary to f<=411.

Now n>=6. If n>b, f=0. Otherwise apply the inherited real centered signed Schur inequality to the indicator of C, centered by n/X. Write W_F=(Z-ci A_F/L²)/s0 for the normalized symmetric signed adjacency (row sums 1, each F-edge weight <=q0). With d>0, rho>0 as in the checker,

    x^T(I-W_F)x >= d ||x||² + rho go (R^T x)^T B_o^{-1}(R^T x).

The left side is at most q0 times the F-cut size, hence <=q0 n (each vertex has at least two internal edges). On the f full columns z=R^T x has constant positive coordinate n(1-b/X). In the variational identity for z^T B_o^{-1}z, use the test vector supported on these columns with coordinates z_y/go. The within-sign A_o contribution is nonnegative, so the opposite term is at least rho f n²(1-b/X)². Hence

    f <= [q0-d(1-n/X)]/[rho n(1-b/X)^2] <= 220,

where the expression is decreasing in n since q0>d, and at n=6 is strictly between 220 and 221. This includes all possible n.

Choose a simple H-path u-x-y-v on four consecutive cycle vertices. At most one of the three extra possible F-edges uy,xv,uv exists, since two extras would leave a cut of size <=2. The contrasts e_u-e_y and e_x-e_v belong to I2. Their mixed congruence, using overlap f on the three H-edges, gives

    0 = (e_u-e_y)^T G (e_x-e_v)
      = f-137-q_uv+137 epsilon_uv (mod 529).

Write D0=q_uv-f>=0. Then D0=392 mod 529 if uv is not in F, and D0=0 mod 529 if uv is in F. If D0>=921, the binary-set inequalities

    q_uy+q_uv <= a+q_yv=a+f,
    q_xv+q_uv <= a+q_xu=a+f

give q_uy,q_xv<=298. Both are degree-two-contrast pairs; both must be F-edges of overlap 19, since a non-F pair would have overlap 411. This requires two extra edges, impossible. Therefore D0<=392 if uv is non-F and <=529 if it is in F.

The two contrast pairs have overlaps 411 when non-F and <=548 when F. The single-extra-edge budget yields

    q_uy+q_xv+D0 <= 411+411+392+137=1351.

Remove all full columns on C. The four residual rows have size a-f each, three consecutive overlaps zero, and nonconsecutive overlaps q_uy-f, q_xv-f, q_uv-f. Two-term inclusion-exclusion and the Y-f residual columns imply

    Y-f >= 4(a-f)-[(q_uy-f)+(q_xv-f)+(q_uv-f)],
    f+q_uy+q_xv+D0 >= 4a-Y = 1590.

But the left side is at most 220+1351=1571. Contradiction.

There is no possible cycle component. Together with Section 2 this forces T=0, contrary to the nonzero pole. This completes the conditional all-pole profile exclusion.

## 4. Replay and scope

Run the exact rational certificate and compile [ConeCubicAllPoles68.lean](../sims/ConeCubicAllPoles68.lean) with Lean 4.36.0-rc2, --trust=0. The Lean proof checks the general unit cancellation identity and all three off-diagonal entries, explicit lifting of unit witnesses, and the final integer union gaps. The graph-to-local-ring reduction, signed Schur inequalities and component reasoning are analytic, not fully Lean formalized. The arithmetic checker does not enumerate graphs, nullity profiles, or the bounded-g search.

The 3-by-3 lemma generalizes to a cubic profile whenever an odd p has an integral Schur block modulo p² of the scalar adjacency/overlap form, all fixed entries and row sums integral, and a pole >=2. If the real pair overlap bounds put the neighbor-pair residue caps below the threshold 4a-Y, the trivalent support is excluded even when full columns occur in small components. This suggests a reusable gate for the unbounded higher-full-degree cubic arithmetic search; it does not by itself prove any further profile.

Independent review should especially check the exact support modulo p² of a fully active cubic column, the local-ring cancellation, the full-column subtraction (which removes the apparent component-size condition), and the inherited real/cut gates. This is a genuine terminal proof candidate for the fixed profile, not a heuristic, but no original solution or review count is changed.
