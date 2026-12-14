# Independent (4,3,3) obstruction by relation graphs and coupled inverse coordinates

Agent 84, 2026-12-14. Issue #5262, independent review of frozen A79 manuscript blob `8d63c2d7ef77dcf687a1607de799e02e044bb233`, physical-basis branch. **ACCEPT rank-(4,3,3) independently, with a stronger necessary-system exclusion and a substantially smaller terminal than the A27 proof.** This does not independently accept every other branch or the whole original Davenport value.

## Statement and literal interface

Let V be four-dimensional over F5, T a symmetric trilinear form, and A,B,C rows of four vectors indexed by H=F2^2 (XOR indexing). A is a basis; B,C each have rank three, no zero vector and no unequal proportional vectors. Assume G1 for B,C (T on three distinct indices of a row is 1), G2, G3, and G4:

* G2: T(A_i,B_j,C_(i xor j))=1.
* G3: sum_h T(A_h,B_(j xor h),C_(k xor h))=2 for every j,k.
* G4: for any row ordering X,Y,Z (Y singleton), direction d nonzero, s in F2, k in H, let ell_d(k)=0 on {0,d} and 1 elsewhere, and let rep(d,s) be 0 if s=0 and the smallest index outside {0,d} otherwise. Put i=rep(d,s), j=rep(d,1 xor s xor ell_d(k)). Then T(X_i,X_(i xor d),Y_k)+T(Z_j,Z_(j xor d),Y_(k xor d))=1.

These are precisely the normalized physical equations used in A79 and A27. The proof does not use G1(A), injectivity of the cubic contraction, centered coefficients, pair realizability, or any extra position restriction. Thus it suffices for the frozen zero-double rank profile. A rank-three row has one projective relation lambda in F5^4: support size at least 2, and size 2 must have opposite coefficients (the two labels coincide). Conversely these conditions give every abstract local row; normalize the relation's first nonzero coefficient to 1, use all other index labels as a basis except the last nonzero relation coordinate, and solve for that label. Exactly 134 relations result. Common GL(2,2) of the row indices and independent translations of B,C (the XOR translation on A), and B/C interchange, preserve the original equations. Orbit minimization of the normalized relation pair gives 215 representatives. We explicitly do not assume any other symmetry.

## 1. Abstract relation-space screen

For each local pair let E=E_B direct sum E_C=F5^6, with the two canonical 3-frames embedded as the summands. Let M_i be the four symmetric forms on E obtained by pulling back T(A_i,-,-). The 16 G2, 16 G3 and 24 G4 with A singleton are affine linear in their 84 independent coefficients. Independently test the three G4 systems on arbitrary local symmetric pair forms, using the actual local relations but not an ambient embedding; this is a relaxation because actual T supplies such forms. G2/G3 leave 95 local pairs and all three G4 screens leave 79 (16 additionally rejected). All arithmetic is exact mod 5.

The physical map f:E->V is injective on each summand, with kernel dimension two (distinct physical hyperplanes) or three (coincident). Every kernel line is represented uniquely by (b,c) with b,c nonzero and the first nonzero coordinate of b equal to 1. Thus there are 31*124=3844 possible projective lines per local pair. A relation vector lies in the common radical of the M_i. For each line solve the 24 linear equations M_i(b,c)=0 on the entire affine solution family. Every actual relation line survives. A two-dimensional kernel subspace has six projective lines, and both projections are injective. For each ordered ascending pair of surviving lines having independent projections, form its other four lines, keep only the lexicographically smallest two generators, and require every line to survive. Finally impose both radical equations simultaneously. Every actual two-dimensional kernel plane occurs exactly once; there is no assumption of independence between individually feasible lines. This gives 38,375 feasible relation planes in the 79 local pairs.

## 2. Coincident physical hyperplanes

The kernel is the graph of an invertible linear map L:E_B->E_C, with f_B(b)+f_C(Lb)=0. Its restrictions to the three coordinate planes in E_B must be in the feasible relation-plane list. Project the list to the pairs (L e0,L e1), (L e0,L e2), (L e1,L e2); aggregate table sizes are 493, 348, 728. Exact join on their shared columns gives only 38 triples. Thirty are singular, and eight invertible. For the latter, set B in its canonical local frame and C=-L^(-1) C_local. A separate scalar integer elimination in the 24 coefficients of four symmetric 3x3 contractions rejects every one of the eight using literal G2,G3,G4_A. The script emits explicit row-combination witnesses. An independent graph enumeration extends every feasible plane by a complement, deduplicates 2,844,839 invertible graphs, and tests all 31 projective coordinate-plane restrictions; zero graphs pass. Either check excludes the common-hyperplane case. The latter is not needed for the former.

## 3. Distinct hyperplanes and the new coupled map reduction

For each feasible relation plane K form W=E/K of dimension four. Normalize B's three frame vectors to the first three unit vectors of W; choose any C-local coordinate basis vector outside the C projection of K and map it to e3. The other two independent C-local combinations are determined by the two graph relations. This gives explicit B,C labels in W and covers every physical embedding.

As a necessary second screen, use 20 symmetric coefficients of a cubic T_W on W and six independent A-pair covectors P_ij on W (24 variables). G1(B,C) and G4 with B or C singleton are affine linear; eliminate the P variables first. Exactly 14,659 planes pass, agreeing with the independently reported A27 second-screen count despite our extra initial local G4 relaxation. Take the lexicographic minimum relation plane under every stabilizer of its normalized local pair. Each stabilizer acts by the explicitly reconstructed invertible local-frame maps on the two summands; interchange when appropriate. This gives 1,942 canonical cases, matching A27. There is no quotient by arbitrary permutations of the binary low indices.

Fix B,C in W. Write the four symmetric contractions Z_i(v,w)=T(A_i,v,w) in 40 unknown coefficients. G2,G3,G4_A give the exact affine Z space. Across the 1,942 cases its total cardinality is 208,457,534 (matching A27). **We do not enumerate these assignments.** Let H be the coordinate map from W to the physical A basis, and G=H^(-1). Both are 4x4. For fixed Z, actual H,G satisfy the following 104 affine linear equations in their 32 entries:

1. 24 pullback symmetries: sum_i H[i,u] Z_i(v,t)=sum_i H[i,v] Z_i(u,t), u<v, every t.
2. 24 contraction symmetries: sum_u G[u,j] Z_i(u,t)=sum_u G[u,i] Z_j(u,t), i<j, every t.
3. Eight G1(B,C): sum_(i,u) H[i,u] X_k[u] Z_i(X_l,X_m)=1 for each row and distinct triple.
4. 48 G4 with B or C singleton: the A-pair term is sum_u G[u,i xor d] Z_i(e_u,X_k), and the other term is sum_(a,u) H[a,u] X_(k xor d)[u] Z_a(Y_j,Y_(j xor d)), with the literal indices above. Their sum is 1.

The necessity follows directly from A_i=G e_i and T_W(x,y,z)=sum_i (Hx)_i Z_i(y,z). In particular, both symmetry equations are valid for any symmetric T, even with a radical. Every original solution has mutual inverses H,G, and hence satisfies the system. We only need necessity, not sufficiency.

## 4. Prefix elimination and inverse closure

Write Z=Z0+sum_j theta_j Zj in the exact affine basis computed by modular elimination. Each of the 104 rows has coefficients C0+sum_j theta_j Cj on the 32 H/G variables and a constant. For a partial theta assignment, regard all products theta_j*h_a for unassigned j as independent auxiliary variables. Eliminate those blocks first. Every surviving row is a linear combination of original necessary equations with those unknown product coefficients identically zero, so it is valid for **every** completion of this prefix. Row-space dimension and the order used to eliminate the blocks are purely computational choices, not assumptions. When two adjacent projected row spaces have equal dimension they coincide, so previously imposed rows already give the entire earlier relaxation. Variable order is selected by rank-release lookahead (all subsets for the few high-dimensional cases); it affects runtime only.

The crucial additional exact implication is **fixed-image inverse closure**. In the affine solution space of the current H/G equations, write H=H0+sum_s a_s Hs. If a vector x is in the common kernel of all homogeneous Hs then Hx=H0x=y is fixed. Since G is H's inverse, add the four linear equations Gy=x. Apply the same rule with H and G interchanged and to both transpose maps, and repeat while the linear rank increases. The affine basis and each common-kernel basis are obtained by exact F5 elimination. Each new equation is necessary for every mutually inverse pair in the current solution space, so contradiction is a rigorous rejection of the whole prefix. No numerical condition, heuristic singularity test, determinant sampling, or assumption about the rank of T is used. If a projected linear system is consistent, a branch fixes the next theta to each of 0,1,2,3,4. The number of completions pruned is 5^(remaining dimension).

Exact completed local computation: 34,612 visited prefix nodes, 18,160 linear contradictions, 9,918 inverse-closure contradictions, and **zero consistent full leaves**. The disjoint rejected prefixes cover exactly 208,457,534 full Z assignments. In 1,842 of the 1,942 canonical cases the empty prefix already suffices (1,518 linear, 324 inverse). The nine cases of dimension 9 or 11 contain 205,078,125 assignments; only 18,619 prefix nodes are needed for them, with no full leaf. The terminal C++ therefore never enumerates even a single full physical map, and never needs G1(A). This proves the claimed stronger obstruction independently of the original huge terminal.

## 5. Reproduction and verification boundary

Exact sources in three concatenated parts of [basis433-agent84.tar.gz](../sims/basis433-agent84.tar.gz.part0) ([part1](../sims/basis433-agent84.tar.gz.part1), [part2](../sims/basis433-agent84.tar.gz.part2)). Concatenate the three parts in numerical order, verify SHA256 `e350d8a48ae6dd55facf03d1378c72c7990445357953b90c75a76c527228a038`, extract, and run `python3 replay84.py` (Python3, NumPy, C++17). The independent scalar local generator, projective-plane enumerator, graph checks, projected cubic screen, orbit normalization and coupled terminal all completed locally. The wrapper was assembled from these tested stages; a single uninterrupted wrapper invocation exceeded this tool's per-call timeout, not a mathematical failure. The stages can be run separately as specified in the wrapper. The key SHA256 values are:

- radical.in: 24db78b732d432aa909fcd25a8ff106d356331a8bed595c8e1220fcc95519a4c
- planes.txt: 06c181942b35a72558dd80fa371859a7afc9001a1f737d27b09b8a60e23215ec
- quotients.txt: f10f3546e1afc7f9f98f69fe33f5bb9107d39ce2c0eed1f049c0360c94399668
- canonical.txt: 8e6b5cc6c5ac38b4c0676713b450ef607b8f3afa56f72d21e884dac904587311
- hybrid.txt: fff04894f6e362b6ce9d1555afbd487e21b060ac789cc3ab1f55a2a1106448f3
- graph_witnesses.json: cc9e72ca41f3ef72419313db52f8b922ee2a916d7ac4951e0cc42fccc7ee0b5b
- coupled.log (without shell timing): 985012798def34d7eb50d680c75d89b99ac770fb1d9f67905eb801834adb3686

This is an independently reconstructed mathematical/computational verification of one profile of the frozen candidate. Formal Lean companion work is separate; no claim that the original Davenport theorem or the entire finite enumeration has been kernel checked. The proof does not add a new original problem count. A promising next application is the same relation-graph join and coupled inverse closure to the two-basis branch, replacing relative GL4 enumeration.
