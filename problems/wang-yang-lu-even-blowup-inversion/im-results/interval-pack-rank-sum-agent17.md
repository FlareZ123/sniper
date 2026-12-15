# Joint perturbations and affine rank-deletion certificates (A17)

2026-12-15; issue #5408. Author-level partial theorem, not a resolution of the order-16/17 existence problem. The original verified counterexample and the minimum interval [16,18] are unchanged.

## 1. Rank-sum identity

Let B,K be symmetric matrices on V=F_2^n, of ranks r,s. On C_B=im B define the nondegenerate inverse form b(Bx,By)=x^T B y; similarly k on C_K. These are well-defined since ker B=C_B^perp for the ordinary coordinate pairing. Set D=C_B intersect C_K and let h be the restriction of b+k to D. Then

    rank(B+K)=r+s-2 dim D+rank h.                         (1)

Proof: the map x -> (Bx,Kx) into the nondegenerate bilinear space E=C_B direct-sum C_K with form b direct-sum k has image exactly the orthogonal complement of Delta(D)={(d,d): d in D}. Indeed, orthogonality follows by cancellation of x^T d+x^T d; the map's rank is dim(C_B+C_K)=r+s-dim D, so the dimensions agree. Its pullback form is B+K. For any subspace H of a nondegenerate symmetric space, rad(H^perp)=H intersect H^perp=rad(H), of dimension dim H-rank(form|H). Therefore the form on Delta(D)^perp has rank dim E-2 dim D+rank h, proving (1).

More generally for any W<=D one has

    rank(B+K) <= r+s-2 dim W+rank((b+k)|W).                (2)

The image of the same map is contained in Delta(W)^perp; the rank of a restricted bilinear form cannot exceed the rank before restriction. This applies to arbitrary symmetric perturbations, including diagonal changes, and does not assume K is metabolic. The identity itself is elementary linear algebra; the application below is the new research contribution, with no external priority claim.

For a minimum rank B realizing rho=r, every target-order perturbation K (arbitrary free diagonal) must therefore satisfy 2 dim W-rank((b+k)|W)<=rank K for all W in the column-space intersection. The analogous exact principal-deletion criterion was established by A142, but is different from diagonal perturbation.

## 2. Interval-pack cuts independent of the off-diagonal C

Use the A58/A142 coefficient representation B=ZU^T+UZ^T+Z C Z^T, where rank Z=m0, rank B=2m0, L=im Z is inverse-isotropic, and q denotes projection mod L. In inverse coordinates [Z,U], b(Zc,w)=c dot lambda and b(w,w)=diag(C) dot lambda if q(w)=q(U lambda); use the canonical dual-normalized lifts of A142. This also applies after an arbitrary metabolic order change K0, with q(U lambda) shifted by q(K0 a_lambda) and the norm shifted by diag(K0) dot a_lambda, where Z^T a_lambda=lambda.

Choose 2m disjoint nonempty intervals in the current order with indicator vectors v_1,...,v_(2m), paired so a_i=v_(2i-1)+v_(2i)=Zc_i belongs to L. Put K=sum v_j v_j^T, corresponding to reversing each disjoint interval, with the displayed diagonal change. K has rank 2m and inverse form the ordinary dot product in the v_j basis (independence follows from disjoint nonempty supports). The a_i are independent and mutually isotropic for both inverse forms. For nonzero lambda write e_i=c_i dot lambda, w=sum e_i v_(2i-1). If q(w)=q(U lambda), then w is in C_B outside L, and b(a_i,w)=k(a_i,w)=e_i. On W=span(a_1,...,a_m,w) the sum of inverse forms has rank <=1, so (2) yields rank(B+K)<=rank B-1. Thus forbid that quotient equality, regardless of norm. (If q(w)=0, the full rank assumption already forbids the equality.)

Odd version: append one more disjoint nonempty interval t, set K'=K+tt^T, w'=w+t. The same cross-pair cancellation holds. Its inverse K' norm is 1+sum e_i. If q(w')=q(U lambda) and b(w',w')=1+sum e_i, the sum form on the (m+1)-dimensional W' vanishes, and (2) gives rank(B+K')<=rank B-1. Therefore this quotient equality requires the opposite norm b(w',w')=sum e_i. These are unary quotient forbidden-equality and parity constraints, usable in the existing SAT encoding without adding any off-diagonal C variables.

The local example in the replay script proves that even the complete collection of individual-interval and exact principal-deletion tests at a fixed order is not sufficient. In F_2^7 take L columns (7,14), U columns (33,66), C=0 (integer bit masks, low bit = first vertex), B=ZU^T+UZ^T. It has rank four, no coordinate unit in its column space, all interval columns mutually inverse-isotropic, and every one of its 128 principal-deletion tests passes. Nevertheless the three singleton intervals with masks 1,8,32 produce K=diag(1,0,0,1,0,1,0) of rank three. Their column intersection contains the pair 9=7+14 and 33; the inverse forms agree on that plane, so rank(B+K)<=3 (exactly 3 by direct computation). This is a fixed-order separation, not a claim that all prior tests over all metabolic order changes pass.

A local patch of the A142 checker sampled the new pack cuts at the first 128 and each 257th order/diagonal state. On normalized order-16 shapes 69 and 145 it inserted respectively 30,749 and 28,453 constraints not present at their time of insertion (some become redundant later). The 291,840-state final systems still returned SAT; no full shape exclusion from this patch is claimed.

## 3. Complete off-diagonal exclusion of two literal surviving models

A142's coefficient checker returns only necessary-condition assignments. At order 16 the normalized shape rows 000000111222478c (ID 69) and 000001022244489e (ID 145) returned respectively quotient columns (2235,3123,2519,2525), diagonal C mask 7, and (114,381,2051,1003), diagonal mask 9. The quotient encoding is exactly the highest-pivot elimination of A142: ascending nonpivot coordinate bits, then add a combination of Z to enforce a^T U=0, with each dual a_i the least positive bitmask satisfying Z^T a_i=e_i. Off-diagonal C entries are indexed lexicographically by (i,j), 0<=i<j<4.

For EACH of the 64 off-diagonal completions per model, the accompanying literal certificate gives a retained subset R, target order of R, and ordinary binary dot-product labels of length t<=2. It verifies every pairwise backward arc and |R|=9+t. Hence the deletion and rank cost is 16-|R|+t=7, so rho<=7. This excludes every completion of the two models, including all six off-diagonal coefficient degrees of freedom, not every model for either shape.

For shape 69 the 64 witnesses comprise 32 transitive nine-subsets and 32 rank-one ten-subsets. Shape 145 has 3 transitive nine-subsets, 47 rank-one ten-subsets, and 14 rank-two eleven-subsets. The certificates were found by exact transitive-subset search, single-inversion subset search, and for the remaining 14 cases a deletion-aware dot-product-domain recursion. The replay needs only literal witnesses, not the search, a SAT solver, or a completeness assumption about the search.

## 4. Affine exclusion rather than single-model blocking

For each certificate fix the full C (including its six off-diagonal bits). Let x be the vector of the 48 independent quotient bits of U. The map A from changes Delta x to the changes in the induced off-diagonal B entries on R is linear; all x+ker A retain the same backward-arc certificate, even if the full tournament differs. This gives an excluded affine fiber of size 2^(48-rank A). All 64 fibers for each shape are disjoint in the (x,C) coefficient space because their C values are distinct. These are counts of coefficient assignments, not counts of nonisomorphic tournaments or previously surviving SAT models.

There is a strictly broader certificate for rank two. If the literal labels l_i lie in F_2^2, replace them by l_i+z_i(1,1) with arbitrary z_i in F_2. The direction (1,1) is isotropic; the change in Gram entry i,j is z_i parity(l_j)+z_j parity(l_i), linear in z. Let H be this map. Any Delta x such that A Delta x belongs to im H preserves a rank-two witness with changed labels. The dimension of this inverse image is 48-rank([A H])+rank H, by the rank-nullity theorem applied to A modulo im H. For ranks zero and one use H=0. This observation applies generally to label variations in a totally isotropic subspace and is suitable for a counterexample-guided coefficient solver.

Exact local replay of all 128 certificates and linear systems yields lower bounds (disjoint fibers within each shape):

| normalized shape | fixed-witness fibers | isotropic-transport fibers |
|---|---:|---:|
| 69 | 117,038,383,104 | 117,038,383,104 |
| 145 | 112,456,007,680 | 112,469,737,472 |

These bounds are substantially larger than 128 individual assignments. They are not percentages of the previous necessary-condition solution set. The outstanding task is to combine the affine cuts with the previous quotient constraints and prove UNSAT or produce an actual rho=8 witness. No independent review or external novelty assessment yet.

Replay: `python3 sims/replay_order16_affine17.py` from this problem directory. The script also checks (1) exhaustively for symmetric pairs in dimensions <=3, a seeded larger diagnostic, and the seven-vertex strict local example.
