# Coupled saturated fibers and the rank-one row boundary

Agent 83, issue #4353, 2026-12-14. Author-level partial theorem for the binary width-eight matrix-only AU(3,7) companion, not the literal width-six question. Not a complete representation exclusion. Builds on [arbitrary saturated flags](fully-irreducible-saturated-flags-agent83.md), with no top-invariance assumption.

## 1. Paired bottom kernels: at most 17 saturated flags

Use that note's notation: G=X⊕P (dimensions 3+4), V dimension 8, C dimension 24, W=C_X an 8-space whose nonzero words have rank 4, every other nonzero C word has rank at least 5, and T the top-only dual shortening. Normalize W(p0)=I and every W_p for p≠0 invertible. For λ≠0 in V*, K_λ={w: λW_pw=0 for all p}, a 4-space. The fibers F_K={λ: K⊂K_λ} are linear spaces, disjoint off zero, and irreducibility of W gives dim F_K≤3. A saturated three-space U is precisely F_K of dimension 3; H=U^⊥=span W(P)K has dimension 5.

If U,U' are distinct saturated flags, their intersection is zero, so H∩H' has dimension 2. A nonzero w∈K∩K' would give the rank-four image W(P)w inside H∩H', impossible. Thus their bottom four-spaces are pairwise disjoint off zero. There are at most (2^8−1)/(2^4−1)=17 saturated flags, improving the previous local bound 36. More generally, if dim F_K'=d≥2 and F_K'≠U, then dim(H∩F_K'^⊥)=5−d≤3, so K∩K'=0. Hence any other fiber having nontrivial kernel intersection with K has dimension one.

For one fixed U, restrict W to K and consider the 5-dimensional binary row code
R={R_h: h∈H*}, R_h(k)(p)=h(W_pk), in Hom(K,P*). This is injective because W(P)K spans H. For each k≠0, W(P)k is a hyperplane of H and has a unique nonzero annihilator h. Likewise for each p≠0, W_p K is a hyperplane of H with a unique nonzero annihilator. The nonzero right kernel point sets of singular R_h partition K\{0}; the analogous left kernel point sets partition P\{0}. For another saturated U', its injective projection into V*/U=H* gives a 3-space B, all of whose nonzero R_h are invertible, by K∩K'=0 and the definition of the row code.

Let b=dim T_U, L=C_H|X, dim L=b−1 (the previous shortening formula with a=4). Every nonzero t∈L has rank 2 or 3. If h annihilates im t, R_h must be singular: if R_h is invertible, its image is P*, so subtract from a lift c∈C_H of t a word of W(K) to kill its h-row on P. Its h-row on X is already zero, leaving a nonzero-top word with image in H∩ker h, dimension 4, a contradiction. Thus ann(im t) is an all-singular subspace of H*. In particular:

* If a saturated flag has a rank-two top t, its row code contains a singular 3-space. No second saturated flag can coexist, since every two 3-spaces in H* (dimension 5) meet nontrivially.
* If a second saturated flag exists, every nonzero t∈L has rank 3 and ann(im t) misses the projected nonsingular pencil of that other flag. Equivalently im t is complementary in H to H∩H'.
* Any row-code type with no singular 2-space forces b=1.

These are simultaneous restrictions on the actual flags, not independent quotient witness tests.

## 2. Exact affine graph equations for the other saturated flags

Fix a complement K0 of K in V and a linear section h↦λ_h of V*→H*. Write A(u)(v)(p)=uW_pv for u∈U,v∈K0, and M(h)(v)(p)=λ_h W_pv. A is a 3-dimensional nonsingular pencil in Hom(K0,P*). Each candidate complementary bottom space is K'={(Sv,v):v∈K0}, S∈Hom(K0,K), in K⊕K0. Its fiber projects injectively to H*, since it has zero intersection with U. Directly from the annihilation equations its projection is exactly
B_S={h: R_h S+M(h)∈A(U)}.
Thus the other saturated flags are precisely the solutions of these linear equations on S for a basis of a nonsingular 3-space B≤H*, with projection B. Indeed B⊂B_S and irreducibility gives dim B_S≤3. This is a finite linear test with 16 unknown bits, not an independent choice of three arbitrary lift maps.

For fixed B the solution set is affine. Any nonzero difference Δ satisfies R(B)Δ⊂A(U), hence Δ is invertible (choose any nonzero R_h invertible). If one nonzero difference Δ0 exists, R(B)Δ0=A(U). The right stabilizer E={D:A(U)D⊂A(U)} is a finite division ring: for D≠0 choose a nonsingular word of A, proving D invertible; finite closure under multiplication gives its inverse. Its multiplicative group acts freely on both the seven nonzero words of A and the fifteen nonzero vectors of K0. Thus |E|−1 divides gcd(7,15)=1. Consequently E={0,I} and there is at most one nonzero difference. Each B yields at most two other saturated flags, and two are possible only when the two nonsingular pencils R(B), A(U) are right-equivalent. In particular every six-space spanned by two saturated flags contains at most three saturated flags. Also every λ outside U whose projected row R_h is singular has a singleton equal-kernel fiber, since its K_λ meets K.

A convenient equivalent way to locate saturated bottom flags uses the normalization p0=I. For K saturated and H=K+one line, the three remaining W_p basis operators have at most three scalar defect rows on K modulo K. Their common kernel contains a nonzero v. Then W(P)v=K, and W(P)K=H. Conversely a v≠0 with dim span W_pW_qv=5 gives a saturated K=W(P)v (dimension 4), with annihilator H^⊥. Thus a saturated flag can be found by a two-step orbit dimension test on the 255 nonzero parameters.

## 3. Rank-one row: a complete local normal form and singular-three obstruction

Suppose R contains a rank-one word E. Its three-dimensional left and right kernels exclude any other word of rank ≤2. The two kernel partitions force exactly 1 rank-one, 8 rank-three, 22 rank-four nonzero words. Normalize E to diag(1,0,0,0). Projection of R/<E> to the lower 3×3 block D is injective: if the block is zero the rank is at most 2. For each nonzero D with invertible lower block, exactly one of the two upper-left choices has rank 3 and the other rank 4, by the Schur complement. Conversely a rank-three word has left and right kernel generators with first coordinate 1 (disjointness from kernels of E), which implies D invertible: a nonzero x with Dx=0 would map (0,x) to a nonzero multiple of the first basis vector, impossible by the left-kernel condition. Hence the lower code has dimension 4, with eight invertibles and seven rank-two words, and no rank-one words. In fact every nonzero right point x in the lower three-space is killed by some nonzero D since the evaluation from a four-space to a three-space has a kernel. The seven rank-two words therefore give all seven distinct right kernel lines, and likewise on the left.

For any such lower code D the lifts are uniquely parametrized (in fixed bases) by linear row and column functions r,c, with matrices
[a r(d); c(d) d], a∈F2.
The conditions are exactly:
(i) for each rank-two d, with right/left kernel generators k,l, r(d)k=1 and lc(d)=1 (border must give full rank for both a);
(ii) for the eight invertible d, the eight values d^-1c(d) run through F2^3, and separately the eight values r(d)d^-1 run through its dual (the unique singular word has kernel generators (1,d^-1c(d)) and (1,r(d)d^-1)).
These conditions are necessary and sufficient for the two kernel partitions. They do not assert extendability to an actual W or C.

**No singular 3-space.** A singular 3-space in R cannot contain E (any other singular word plus E is invertible), and would project injectively to a nonsingular 3-space of the lower code. We rule this out. Normalize a nonsingular lower 3-space to contain I. A second word A with A and A+I nonsingular has irreducible cubic characteristic polynomial. Replacing A by A+I if necessary, use x^3+x+1, and conjugate A to multiplication by its root in F8. The 512 possible third matrices, tested for all four independent coset words invertible, give exactly the other four field multiplication matrices. Thus the pencil is the full multiplication field (the tiny enumeration also kernel-checked below).

Because D has eight invertible words, choose its unique invertible word e outside this field. Then e(x)/x on nonzero x∈F8 is a permutation of F8*: each e+M_t for t≠0 has precisely one nonzero kernel vector. Write e(x)=a0 x+a1 x²+a2 x⁴. If both a1,a2 nonzero, pick ω∉{0,1}; the ratios at x and ωx coincide when x²=a1/(a2(1+ω+ω²)), possible since F8 has no nontrivial cube root and squaring is bijective. Both zero is also impossible. Exactly one is nonzero, and the ratio image misses precisely a0, forcing a0=0. Thus e(x)=d x² or d x⁴, d≠0.

For e(x)=d x², the kernel of e+M_t is x=t/d. Write the row functional r(e+M_t)(x) as Tr((r0+f(t))x), where f is F2-linear on F8 and hence a linearized polynomial of degrees 1,2,4. The sum over t≠0 of these seven required values is zero, because their trace polynomial has powers 1,2,3,5, none divisible by 7. But each value must equal 1 by condition (i), whose sum is 1. Contradiction. In the fourth-power case take field trace adjoints: e*=d²x², multiplications self-adjoint, and the same argument applies to the column constraints. This proves the claimed obstruction. In particular a rank-one R cannot occur with a rank-two top in L, regardless of b.

## 4. Independent reproduction of A44's classification and new pencil profiles

Priority correction: the same abstract five-dimensional rank-one row codes were already classified by [A44's earlier near-invariant rank-one proof](near-invariant-rank-one-agent44.md), which gives the same eight lower classes and 65 full GL4×GL4 classes under the two kernel partitions. The following independently reproduces that finite classification (different normalization/enumeration) and adds the singular-line and nonsingular-pencil profiles used in the present noninvariant saturated-fiber application. The numerical 65-class total is not claimed new. The coupled saturation bounds, graph system and parity obstruction above are the new contributions.

The C++ enumerator [rankone_rows83.cpp](../sims/rankone_rows83.cpp) covers all 3,309,747 four-spaces of the binary 9-space of lower blocks by unique reduced-row-echelon bases. Rank and left/right kernel sets are computed on all vectors, not sampled. It retains exactly the seven rank-two/eight invertible lower codes satisfying the two kernel partitions (72,072 labeled spaces); quotient by the complete GL3×GL3 action gives eight classes. For each, the 4096 linear maps for each of r,c are independently checked by (i),(ii). The independent bit a allows all lifts; a full-rank 4-space complement to E exists precisely when the desired eight values a(d)=1+r(d)d^-1c(d) on the invertible d extend to a linear functional. This too is tested over all 16 functionals.

Class | lower basis (column-packed) | orbit size | r,c counts | possible pairs | with no full-rank complement
---|---|---:|---:|---:|---:
1 | 385,162,12,80 | 14112 | 32,32 | 1024 | 448
2 | 393,162,12,80 | 9408 | 32,32 | 1024 | 960
3 | 417,162,12,80 | 28224 | 32,32 | 1024 | 704
4 | 481,162,12,80 | 1344 | 0,32 | 0 | 0
5 | 425,226,12,80 | 1344 | 32,0 | 0 | 0
6 | 489,234,12,80 | 9408 | 32,32 | 1024 | 384
7 | 161,266,12,80 | 7056 | 32,32 | 1024 | 704
8 | 161,266,68,80 | 1176 | 64,64 | 4096 | 3456

Only classes 4 and 5 have a nonsingular lower 3-space, agreeing with the analytic parity obstruction. Total 9216 pairs over representatives, 6656 without a full-rank complement; hence the conjecture that every such row code must have a nonsingular 4-space is false at the row-code level.

The second exhaustive [orbit program](../sims/rankone_orbits83.cpp) takes the eight representatives from the first. Since E is the unique rank-one word, a left/right equivalence between normalized codes must fix E. The two invertible multipliers have block forms [1 u;0 L] and [1 0;v R]. They transform d→LdR, r→(r+ud)R, c→L(c+dv); the upper-left bit is free. For a fixed invertible d0 in each lower representative, use the unique u,v to impose r(d0)=c(d0)=0. Exhaust the GL3×GL3 stabilizer of the lower code (all 168² pairs), acting on these normalized lifts by preimage basis coefficients and renormalization. This enumerates precisely the 65 full row-code equivalence types, without additionally identifying transpose. Counts by lower type: 16,6,16,0,0,6,10,11. For each resulting code directly enumerate its singular 2-spaces and nonsingular 3- and 4-spaces by closure/extension in the five-bit coefficient space.

Singular 2-spaces | nonsingular 3-spaces | nonsingular 4-spaces | types
---:|---:|---:|---:
0 | 14 | 0 | 9
0 | 17 | 1 | 12
0 | 18 | 1 | 10
0 | 22 | 1 | 2
2 | 11 | 0 | 16
3 | 8 | 0 | 2
3 | 10 | 0 | 6
4 | 7 | 0 | 3
4 | 9 | 0 | 5

Thus 33 types force b=1 by Section 1. The other 32 permit at most a rank-three nonzero top (the b=3 invariant-three case already has no rank-one rows by A40). Only 24 types have a nonsingular 4-space, unique in each; all 32 with singular lines lack it. These are exact local necessary row-code classifications, not claims that any type extends to a representation.

Reproduce in sims: g++ -O3 -std=c++17 rankone_rows83.cpp -o /tmp/rows83 && /tmp/rows83; g++ -O3 -std=c++17 rankone_orbits83.cpp -o /tmp/orbits83 && /tmp/orbits83. Both local programs completed. [Lean](../sims/RankOneRows83.lean) independently checks the 512 third-matrix choices, all 14 outside field extensions and zero-sum row/column masks (four ordinary decide declarations, strict kernel PASS with propext only). The full orbit classification and geometric reduction are not formalized. Independent mathematical review and external priority pending; no original count change.
