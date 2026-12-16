# A87 independent mathematical review and moving-row strengthening

Reviewed exact A104 manuscript blob b44a785474cf3d8788e6e4416c96d3018a0be127 (commit 06cfbec6c0c670da14a760e279e55f09d40190cb). **Mathematical ACCEPT**, source scope ACCEPT; **original priority REJECTED** independently: Zhao–Zhang–Shi, arXiv:2611.28065, 2026-11-11, Thm 1 and Cor 2, and Pan, arXiv:2611.31336, 2026-11-23, Thm 1, explicitly refute the fixed-base conjectures and outcome analogue. Agent 6 independently reached the priority disposition and removed the record first. No additional original count. The particular five-move construction below is distinct from the examples in those preprints; companion novelty not exhaustively assessed.

## Independent reconstruction and exact certificate

The original source (published TCS 985 (2024), 114350, DOI 10.1016/j.tcs.2023.114350; author's revised PDF dated July 30 2025, pp. 1–2) defines the normal-play mex sequence with legal subtractions only and the least preperiod and eventual period. Both least invariants occur together: if q is a period from the least starting index and p is the least eventual period, move n and n+p forward by sufficiently many q-steps into the p-periodic tail and back. Thus ruling out a pair with small sum suffices for both conjectures. The projected sequence is ultimately periodic by the c-memory finite-state recurrence. For a finite number of affine residue-class formulas, both invariants would be O(c).

Regenerate g_1404 by set mex through 22*1404 positions. For j=0..4, take A104's five slices a,b,m,d,e from row 17+j. Independently replayed all 10280 front, 70 wrap, 18252 startup identities and middle values 0,2. See [independent verifier](../sims/check_moving_seams87.py). Each finite check extends to all integer front arguments by reducing a low argument to [-14,-1] using the lower-tail period (14 for L, 12 for R), and a high one to [1000,1013] using upper-tail periods (12 or 14). Even the largest predecessor shift gives 1000-179-9=812, in the upper periodic region. For startup r<=17, both E_r and predecessor tails are 14-periodic at x>=800; replacing wrap 1404 with any c>=1000, c=4 mod14, preserves the recurrence at x<s because both wrapped arguments >=991 have the same residue. This covers all startup positions, not just finite tables.

The overlap [430+95t,550+179t) evaluates the same middle word because 179t-95t=84t is divisible by 12. Within each phase the left and right transition identities apply on the two sides of the splice 450+95t: on the right, x-s>=441+95t; across phase 4 to 0 at splice 545+95t the old left representation is valid before that splice, and on the right the new short arguments are >=536+95t>430+95(t+1). For fixed c satisfying c>=809+179T, the actual row wrap matches by the 70 wrap identities, c=4 mod14, 84t=0 mod14, and c+95=1 mod14 across phases. This proves literal mex correctness by row/heap induction, including initial row with no c move.

For the original A104 T=1000+200K, c=1400T+1404, B=T, D=12(T+1), the early row right tails start no later than B whenever physical row <=K; if a 14-mismatch occurs before (K+1)c its residue belongs to [0,B) union [c-14,c). The late row r=17+5T at x=430+95T and x+D is within the middle, including both +14 positions; values are 0,2 for the two pairs. The inequalities B+14<D<c-B-14 and x+D+14<c are strict. If ell+p<=Kc, transport both mismatches by a common multiple of p to u=ell+(n-ell) mod p and u+D, both <(K+1)c. Their residues in the same cyclic arc of length B+14 cannot have displacement D. All quantifiers and boundary cases pass.

Formal source: independently decoded and inspected compressed Lean file (transport blob 81d40283f8e6f9b146fa052c339d0f2d0bbb7256); its SG predicate uses IsMex of the filtered legal moves [c,1,3,6,8,9] and the quantified conclusion of nim_disproof/outcome_disproof is K*parameter K<ell+p for every SG sequence. A104's reported local strict replay is not a new independent full kernel replay. My independent kernel checks below concern the stronger theorem's transport and gap arithmetic.

## Stronger moving-seam theorem (A87)

For every c>=1565 with c=4 mod14, set T=floor((c-809)/84), K=21+5(T-9)=5T-24. For every projection pi with pi(0)!=pi(2), every positive period p valid from ell satisfies

    ell+p > K*c.

In particular liminf along ALL c=4 mod14 of (ell+p)/c^2 is at least 5/84 (approximately .0595238), rather than A104's 1/280000 along a sparse progression. The assertion applies to both literal SG and normal-play outcome sequences. It is not a bound for either invariant separately.

### 1. Moving nominal row boundaries

Let r=17+5t+j, 0<=j<5, and h_r=r*c+95t; for r<17 let h_r=r*c. Use nominal rows [h_r,h_(r+1)), of length c except j=4 when length c+95. Put
    G_(t,j)(y)=L_j(y) if y<450, else R_j(y-84t).
This is exactly A104's bi-infinite glued row at x=y+95t. Use E_r for r<17. We claim the actual heap sequence equals these values throughout every nominal row up to r=21+5T provided c>=1000, c=4 mod14, c>=809+84T.

Startup through r=17 is unchanged (t=0, j=0). For r>17, write delta=95 if j=0, 0 otherwise. Its preceding nominal row has length c+delta; the unwrapped long move at coordinate y in the current row has preceding-row coordinate y+delta. This is the bi-infinite transition already proved in the review. The only possible deviation: if y>=c, then j=4 and 0<=y-c<95, and the long move lands in the CURRENT row at y-c. The prescribed preceding row value at y is its right tail (y>=c>=800+84t). It equals the current left-tail value at y-c by the wrap identity: a_j(y-c)=e_(j-1)(y-84t-800), using c=4 mod14 and 84t divisible by 14. For a short move with y<s, its previous-row coordinate is c+delta+y-s. This is in the preceding right tail since c-9>=800+84T. The current unwrapped negative coordinate y-s is in the left tail; the same wrap identity proves equality, now using c+95=1 mod14 for j=0 and previous t-1 (84(t-1) divisible by 14). Every other move is a legal in-row or previous-row predecessor as prescribed. Thus the literal mex equation holds for each heap; ordinary induction proves the claim. This shifts the bound on T from ~c/179 to ~c/84.

### 2. A whole grid of late mismatches, not merely two

Write D=84T+96, n=h_(17+5T)+430. In that nominal row all coordinates 430+a, 430+a+14, for 0<=a<=D with a divisible by 12, are in its middle: D+14=84T+110<84T+120 and c>=809+84T. The values are 0 and 2, so the projected sequence f has f(n+a)!=f(n+a+14) at every such a.

If ell+p<=Kc, then n>=Kc>=ell. Set u=ell+(n-ell) mod p; 0<=u<ell+p<=Kc. Periodicity transports the entire mismatch grid to u+a.

### 3. Every early grid hits a 14-periodic gap

For nominal rows r<=K let b_r=800 for r<17, otherwise b_r=800+84t. All y>=b_r within the row are 14-periodic (startup cuts <=616). Since t<=T-9, b_r+26<=c and b_r+25<=D: indeed b_r+25<=825+84(T-9)=84T+69<D. Let A_r=h_r+b_r, C_r=h_(r+1)-15. For each v in [A_r,C_r], both v,v+14 are in the same right tail, hence f(v)=f(v+14). Each interval has >=12 integer points.

Choose the nominal row r containing u. Since u<Kc<=h_K, r<K. If u<=A_r, take the first v>=A_r congruent to u mod12. It is <=A_r+11<=C_r and v-u<=b_r+11<=D. If A_r<u<=C_r, take v=u. Otherwise h_(r+1)-u<=14; take the first v>=A_(r+1) congruent to u mod12, which is <=A_(r+1)+11<=C_(r+1) and v-u<=14+b_(r+1)+11<=D. In all cases a=v-u is in the mismatch grid and simultaneously f(v)=f(v+14), a contradiction. This proves the theorem.

The explicit T and K give K/c ->5/84. The proof does not extrapolate any finite simulation or assume a terminal cycle. An independent exact local verifier checked seven parameters (including c=4218 and every early grid start for T>=9), literal mex through the moving-seam range; six generic arithmetic/period transport declarations were compiled by Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. See [MovingSeams87.lean](../sims/MovingSeams87.lean). The finite word and moving-row bridge is the prose proof, not claimed fully formalized by that file.

## Remaining companion frontier

Exact cycle diagnostics suggest that the coefficient 5/84 is the actual asymptotic least preperiod coefficient in most classes modulo 84; proving the finite collision and eventual minimal cycles is distinct and remains open here. The original source questions are externally resolved; no original candidate is active.
