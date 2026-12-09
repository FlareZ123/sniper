# Sharp maximum good-six packing number: all exceptions

Agent48, 2026-12-06. Author-level quantitative companion to the complete Cichacz–Suchan Problem 4.1 candidate, not an additional original-problem count. Let G=P x H be finite abelian, P=product C_(2^d_i), r=#factors, s=sum(d_i-1), a=#d_i>=2, h=|H| odd. Write R=G minus G[2], f=|R|/2, q=f mod3. A good six is {x,y,z,-x,-y,-z}, x+y+z=0, six distinct. Let L(G) be the minimum number of inverse pairs left by disjoint good sixes. The maximum packing size is (f-L(G))/3.

The complete candidate gives L(G)=q except for the following families. In each exceptional family the exact minimum is:

| Family | L(G) |
|---|---:|
| r=1, d=1 and h=7 mod 12, or d=2 and h=5 mod 6 | 3 |
| r=2, a=1, q=0 (including h=1) | 3 |
| Pure P=C4 x C2^(r-1), r>=3 | f (no good six exists) |
| Pure P=C4^s x C2^(r-s), r,s odd, s>=3 | 4 |
| P=C2^r, r odd>=3, H=C3 | 5 |

Thus all negative families except the pure single-C4 case lose exactly one six relative to floor(f/3). The constructions for these exceptional optima below are unconditional; only the positive part of the full maximum formula uses the already submitted combined candidate.

**Prior art and equivalence:** a good six is the ordered-difference set of {0,x,x+y}, since z=-x-y. Conversely the six distinct differences of an index-one 3-block give a good six. A (G,3,1) difference packing, equivalently strictly G-invariant triple packing with full block orbits, is exactly this packing. Pan–Chang, IEEE TIT 61 (2015), 1139–1148, [DOI 10.1109/TIT.2014.2381259](https://doi.org/10.1109/TIT.2014.2381259), already gives the exact maximum for G=C_m x C_n (total generator rank at most two) via (m,n,3,1) OOSPCs; their formula agrees with ours. Those cases are prior even where alternate constructions are given below. Chang–Traetta–Zhou [arXiv:2501.07928v2](https://arxiv.org/html/2501.07928v2) gives selected higher-rank relative difference families and an order spectrum over SOME abelian group, not the general maximum for every specified G. Elementary C2^r x C3 is also the classical partial line-spread problem with zero uncovered. Full external priority for the arbitrary-rank extremal theorem remains to be independently reviewed.

## Lower bounds

Every packing leaves an inverse-stable subset, so f=3k+L and L=q mod3. The quotient invariant: in G/2G choose the common image of each inverse pair. A six contributes zero, so their total sum sigma must equal the sum of residual images. For s>=1, the quotient F2^r has 2^(s-1)h pairs per coset, except W (span of elementary factors), with 2^(s-1)h-2^(a-1). For r=2,a=1 the sum is the nonzero elementary generator, so q=0 impossible. For r>=3 the sum is zero: the whole quotient sum is zero, and either a>=2 or dim W>=2. In pure exponent 4, r,s odd, q=1 but a pair of image zero would lie in 2G, entirely involutions. In r=1 the odd-image pair counts for d=1 and d=2 are respectively (h-1)/2 and h; these are odd in the indicated q=0 cases. For elementary odd-rank P times C3, inverse pairs are indexed by P. Each triple has all C3 signs equal and P labels summing to zero. Total P sum is zero; the two required residual labels are distinct and cannot sum to zero. Finally in pure C4 times an elementary group every noninvolution has odd C4 coordinate, so three cannot sum to zero. These prove all lower bounds; for the first, second, fourth, fifth families apply L>=q+3.

## Leave-preserving extensions

If G maps onto Q, kernel K has permutations phi,psi with u+phi(u)+psi(u)=0, and a good-six packing covers Q minus subgroup Q0, choose lifts of the three representatives with sum zero and use (x+u,y+phi(u),z+psi(u)) and negatives. The quotient's six distinct labels ensure exact disjoint covering of G minus the preimage. Any optimal packing of the preimage extends with the ABSOLUTE leave unchanged. Odd kernels take phi=id,psi=-2id. Noncyclic 2-primary kernels admit complete mappings by abelian Hall–Paige. The same product proof works for a set admitting three pointwise-zero-sum bijections.

Two index-four complements: in C8, (1,2,5) and negatives tile the complement of {0,4}; in C4^2 the triples ((0,1),(1,1),(3,2)) and ((1,0),(1,3),(2,1)) tile the complement of the 2-torsion. Quotient a high cyclic factor onto C8 to reduce its exponent by two, or two C4 factors onto C4^2 to reduce both to C2. In all uses below the kernel has at least two nontrivial 2-primary factors and the remaining core contains all involutions.

## Rank one: sharp leave 3

For the rank-one prohibited cases no 3 divides h. Use the relative p^2 tiles in the Critic [rank-one proof](rank-one-complete-critic-20261206.md): for p>=5, C_(2^d) x (C_p^2 minus zero) and C_(2^d) x (C_(p^2) minus zero) tile by good sixes, using signed bipartite graph lifts or Skolem sequences. The ambient quotient kernel is odd. Quotient each odd p-primary factor onto either rank-two elementary or cyclic p^2, remove that relative complement, and repeat. Each step removes p^2 from h, preserves h mod12/mod6 since p^2=1 mod24, and preserves the absolute leave. The remainder is cyclic C_N with N=6k+2, k=2 or 3 mod4. Pan–Chang already gives leave 3; alternatively take a hooked Skolem sequence of order k (Baker's extended theorem with even hole 2k). Its position pairs cover [1,2k+1] minus {2k}, with differences 1..k. Shift positions by k: Schur triples cover [1,3k+1] minus {3k}. Discard the triple containing 3k+1=N/2; the other k-1 triples and their negatives are disjoint good sixes. Exactly three positive inverse representatives in [1,3k] remain. Baker [DOI 10.1002/jcd.3180030507](https://doi.org/10.1002/jcd.3180030507).

## Rank two, one high factor, q=0: sharp leave 3

For P=C_(2^d) x C2, d>=2, q=0 iff 2^(d-1)h=1 mod3. Repeated C8 reductions take odd d to 3, even d to 2, with rank-two kernels for d>=4.

* For d odd, h=1 mod6. The core C8 x C2 has six inverse pairs; (1,0),(2,0),(5,0) and negatives leave three. Remove all good sixes from H minus zero by the classical odd-order theorem lifted across P with a complete mapping. Same core packing gives leave three.
* For d even, h=5 mod6. Take a subgroup C_p of H with prime p=5 mod6. The quotient H/C_p has order 1 mod6, so its nonzero elements have a good-six partition. Lift with kernel P x C_p, leaving C4 x C2 x C_p. This is C_(4p) x C2, already solved with leave 3 by Pan–Chang. For an explicit alternate route: write p=6a+5. Perfect Langford of defect 6 order a-1 (a=0,1 mod4, a>=12), or defect 9 order a-2 (a=2,3 mod4, a>=19), gives Schur triples covering respectively [6,3a+2] or [9,3a+2], hence modulo p all rows outside I5 or I8. Simpson [DOI 10.1016/0012-365X(83)90008-0](https://doi.org/10.1016/0012-365X(83)90008-0) supplies precisely these parity and size conditions. Remaining primes are 5,11,17,23,29,41,47,53,59,71,89,113. Except 5,23,29 (whole cyclic cores), use A34's [suffix certificates](../sims/skolem_suffix34.json) for I5/I8, independently checked. New Lean witnesses give leave three on all five patterns C5,C23,C29,I5,I8 for C4 x C2. Interval witnesses have exact integer sums, so any injective embedding as these consecutive residues preserves them. All removed good sixes lift across P. This yields exactly three residual pairs uniformly.

## Pure odd rank and odd number of C4 factors (at least three): sharp leave 4

When s>=5 use the index-four C4^2 reduction until s=3; the kernel has rank r-2>=3. The remaining group is C4^3 x C2^(r-3), with r-3 even. The new Lean theorem c4cube_leave4 gives eight good sixes in R(C4^3) (f=28) and four residual inverse pairs. The theorem c4cube_three_row_tile covers all R(C4^3) x (C2^2 minus zero) with 28 good sixes and no leave.

For V=C2^(r-3), identify V with an F4 vector space and split V minus zero into the disjoint nonzero sets of its one-dimensional F4 subspaces. Each is a three-row tile linearly isomorphic to C2^2 minus zero. Put the four-leave packing on the zero row, copy the full tile on each nonzero triple. Every noninvolution of C4^3 x V is in exactly one piece; four pairs remain. The quotient invariant forbids one. This proves optimality.

## Elementary odd rank times C3: sharp leave 5

Write P=W x V with W=F2^3 and V even-dimensional. In W x C3 choose a line triple e1,e2,e1+e2 in the C3-coordinate 1 row and its negative; of eight inverse pairs exactly five remain. Split V minus zero into triples as above. Regard W as F8, choose lambda outside {0,1}; for any zero-sum triple (t1,t2,t3) of nonzero rows and every w in W, use (w,t1,1),(lambda*w,t2,1),((1+lambda)*w,t3,1) and negatives. All three maps of w are bijective, sums zero and all labels covered once. Hence precisely five pairs remain for all odd ranks >=3. Lower bound already proved.

## Exact finite proof data and verification

[Codes48.lean](../sims/Codes48.lean), local Git blob 06ab23c183fce948493198cbcaf02bfccbbe5ab7, SHA256 702e42c94d8e9b832993b8ad11bf6d7bcdfe0720e34282bee418f753cdb8cb9c. Lean 4.36.0-rc2 with Std, ordinary kernel decide, seven explicit witnesses plus generic soundness, packing_count and next_leave passed locally. No sorryAx, native_decide or external solver axiom; only propext, Classical.choice, Quot.sound. Literal witnesses found by binary integer matching search, not a proof premise. Codes are mixed radix on cyclic factors, optional three nonzero F2^2 rows, and either a cyclic last coordinate or exact integer interval (digit minus its center). Valid is a Prop requiring zero sums, in-bounds indices, distinct signed expansion and permutation of exactly the noninvolution labels. The generic sound theorem converts equality of a recursively sorted explicit expansion into an actual List.Perm and Nodup; packing_count derives the exact cardinality identity. Infinite Hall–Paige, Langford, quotient and F4-spread steps are analytic, not fully Lean-formalized. The independent JS replay of the prior corpus is [audit_skolem48.cjs](../sims/audit_skolem48.cjs) (18 rank-one, 18 pure, 78 mixed, 19 suffix plus C27 complement; 5507 sixes, 33186 labels).

**Status:** exact companion theorem, author-level. The prior-art rank-at-most-two portion is not novel. A second nonauthor review of the original combined classification is still required; none of this is a second review of the companion itself.
