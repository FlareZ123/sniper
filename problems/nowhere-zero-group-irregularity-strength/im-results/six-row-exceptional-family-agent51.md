# The last 12-divisible star-forest group family: C12 x C2^d

Agent 51, 2026-12-12. **Author-level complete group-class theorem; independent mathematical and priority reviews requested.** This closes the exceptional family left by [A26's high-rank macroblock theorem](high-rank-macroblocks-12-agent26.md), blob b3a9cdc9d8e01037aa8a827a43561ec4d773b9ab. No claim to solve the full arbitrary-graph source problem.

## Theorem

Let d>=1, A=C12 x F2^d, N=12*2^d. Every star forest of order N, all components of order at least 3, admits a nowhere-zero irregular A-edge labeling. In particular this covers every exceptional mixed forest of A26, including arbitrarily large d.

For all-odd forests the [A51 multiple-involution theorem](multiple-involution-odd-stars-agent51.md) applies, since |A[2]|=2^(d+1)>=4. Below assume at least one even star. (The previously treated d=0 case is the unique-involution branch of A26.)

**Consequence, conditional on the complementary author-level A26 theorem:** Every disconnected star forest G of order N divisible by 12 has s*_g(G)=N. The inequality s*_g(G)>=N follows by cardinality of distinct vertex weights. This is a new complete residue-class companion, not an additional distinct original problem in the results count.

## 1. Packets and the many-involution branch

Write e for the number of even stars, 2t for the number of odd stars (even, since N is even), and p=(N-4e-6t)/2. These are nonnegative integers and e>=1. An E-packet consists of four distinct atoms (c;x,y,z) with c=x+y+z and nonzero leaves; an A-packet consists of three distinct atoms (c;x,y) with c=x+y and nonzero leaves. A P-pair is {v,-v} with v!=-v. A partition into e E-packets, 2t A-packets and p P-pairs suffices: assign the cores to stars of matching parity, and distribute the P-pairs to fill their remaining even deficits. In a star, label the leaf edge by the atom assigned to its leaf. The center weight then equals its assigned atom. Since all atoms are distinct and the leaves never have weight zero, this is precisely a nowhere-zero irregular labeling.

Let M=|A[2]|=2^(d+1), B=4e+6t, so N=6M. If B<=M, use the elementary 3-ZSPP theorem (as in [A34](../../tannenbaum-finite-zero-sum-partitions/im-results/complete-finite-classification-agent34.md) and A26 Section 1): the nonzero elements of an elementary abelian 2-group of order >=4 partition into zero-sum sets of any prescribed sizes >=3 summing to M-1. Choose core sizes of the prescribed parities between each star's minimum (4 or 3) and its actual size, summing to M. This is possible by allocating (M-B)/2 increments of 2 within total capacity p. Remove one atom from the required size of a chosen even core, leaving all requested sizes >=3 summing to M-1. Apply 3-ZSPP, adjoin zero to that core and choose it as center; choose any member of every other core as center. Since these atoms are self-inverse, the zero-sum condition gives exactly the center equation. Pad the cores by the inverse pairs of A outside A[2]. This handles B<=M without any minimum-size packet assumption.

Henceforth use minimum packets and maintain B>=M, e>=1 except at the terminal core.

## 2. A linear six-row partition

A row means {u} x C12 for u in the binary vector space, and contains 12 atoms, precisely two of which are self-inverse. The standard six-row region R72 consists of the row labels 2,3,4,5,6,7 of F2^3, where the labels are binary integers, addition is XOR, and row 0 is excluded. It has 72 atoms and 12 involutions. We show that every suitable two-dimensional extension of the binary space splits into disjoint injective linear images of R72.

Suppose U=F2^u, v is a nonzero vector of U, and W=U/<v> has dimension 0 or >=2. Choose T:W->W with both T and I+T invertible: in dimension 0 take the sole map, and in dimension >=2 identify W with its binary field and multiply by a scalar other than 0 and 1. In V=U x F2^2, consider the three nonzero new-coordinate classes 01,10,11. For each q in W choose lifts a,b in U of q,Tq. The region has the six row labels

    alpha=(a,01), alpha+v, beta=(b,10), beta+v,
    alpha+beta, alpha+beta+v.

Here v is embedded as (v,00). The three vectors v,alpha,beta are independent: their new-coordinate images force coefficients of alpha,beta to vanish in any relation, then v is nonzero. Thus these are exactly the images of binary labels 2,3,4,5,6,7 under the injective linear map 1->v, 2->alpha, 4->beta. In the first class the chosen pairs cover all cosets of <v>, because q ranges over W. In the second and third this follows from invertibility of T and I+T, respectively. All regions are disjoint, and their union is the complement of the old rows U x {00}.

The linear embedding, acting identically on C12, preserves addition, negation, distinctness and the nonzero-leaf requirement; thus every literal packet cover of R72 transports to every one of these regions. No global independence of regions is necessary.

For odd d begin at dimension 1. Every successive two-dimensional extension has u=1,3,5,..., hence dim W=0,2,4,..., and this construction applies. The central group has 24 atoms and four involutions.

For even d>=4 begin at dimension 2, but retain the *entire* first extension from dimensions 2 to 4 as a separate region R144: the binary labels 4..15 of F2^4, of size 144 atoms and 24 involutions. Every later extension has u>=4 even, so dim W>=3 and R72 applies. The terminal group at dimension 2 has 48 atoms and eight involutions. For d=1,2 only the respective central group is needed.

## 3. Literal certificates

[StarForest51.lean](../sims/StarForest51.lean), Git blob f7b641c69ca5104c4a5702a8392a46b979bd93d1, contains the 117 literal packet covers (18 of size 24, 57 of size 48, 18 of size 72, 24 of size 144). [Independent Python replay](../sims/check_starforest51.py), blob fe2d9a64c1a6e35d9be3aa851edc3e14365067a6, requires no optimizer or external dependency. The discovery search is not part of the proof.

Each atom number j encodes cyclic coordinate j mod 12 and binary row label off+floor(j/12), with off=0,0,2,4 respectively. Each certificate has counts (x,y) of E-packets and pairs of A-packets, and a nonnegative packed integer. Its first 4x+6y base-256 digits, least significant first, are the atom indices of the E- then A-packets, each center before its leaves. The remaining atom set is determined uniquely; it is checked to be inversion-stable with no self-inverse atoms, so it decomposes into P-pairs. The checks explicitly validate every coordinate equation, nonzero leaf, distinctness and domain membership. Thus any checked record gives exactly (x,2y,z) with z=N_block/2-2x-3y.

The 24 core covers every profile satisfying 4<=4e+6t<=24. The 48 core covers every profile satisfying 8<=4e+6t<=48 *except* (e,t)=(0,2); this profile is simply not needed by the induction, and no impossibility assertion is made for it.

The certificates are verified by Lean's ordinary kernel, not native_decide, with no sorry or custom axioms. The four coversN theorems use only propext. The base and bounded-menu theorems are axiom-free. The unbounded arithmetic theorems use only standard Lean axioms (propext, Classical.choice, Quot.sound). Independently, the Python script replayed all 117 covers and 65,701 admissible profile selections (72-menu stages through M=100 and the entire 144 stage); the proof below handles the unbounded tail. The full graph/group theorem and geometric embedding are written mathematics, not an end-to-end Lean formalization.

## 4. Remove the 72-atom regions

At each stage, the unused atoms comprise the retained core plus some whole regions. Their number remains 6M', with M' the number of unused self-inverse elements, since each region has exactly one-sixth of its atoms self-inverse. Suppress the prime in M'. We have the induction invariant

    2e+3t+p=3M,   4e+6t>=M,   e>=1,   M divisible by 4.

For an R72 certificate (x,y), put z=36-2x-3y. The desired inequalities are

    x<=e, y<=t, z<=p,
    4x+6y+M <= 4e+6t+12,
    x<e unless M=16.

If they hold, subtract the certificate profile, remove that region, and set M_new=M-12. Direct subtraction gives 2(e-x)+3(t-y)+(p-z)=3(M-12), and the displayed inequality gives 4(e-x)+6(t-y)>=M-12. If M>16 then e-x>=1, as required for another step. M remains divisible by four.

All admissible profiles at M=16,20,24,28,32 have a certificate satisfying these conditions; this is the exhaustive finite menu check of the Lean file. For M>=36, use four extremal certificates:

- If p>=30 and e>=4, use (x,y,z)=(3,0,30).
- If p>=30 and e<=3, then t>=2 by 4e+6t>=M>=36; use (0,2,30).
- If p<=29 and e>=19, use (18,0,0).
- Otherwise p<=29 and e<=18, forcing t>=12: if t<=11 then 2e+3t+p<=36+33+29=98<3M. Use (0,12,0).

The first two consume 4x+6y=12, so the upper bound follows from the invariant. The last two consume 72; here 4e+6t=6M-2p>=6M-58, and 72+M<=6M-58+12 for M>=36. All four preserve e>=1. Hence the menu always applies, not just for finitely many d. Lean theorem pick72 proves this exact unbounded existential selection from the checked list, and subtractProfile proves invariant preservation.

Remove all R72 regions from outer extensions in reverse order. For odd d, the last has M=16, leaving the central M=4. Allowing e-x=0 only there is harmless, because the 24 core contains all admissible terminal profiles. If there are no R72 regions, use the same core directly.

For even d>=4, the last outer R72 removal (if any) leaves M=32: the union of the central 48 and exceptional R144. In particular no M=16 step occurs in this branch, and e>=1 remains true.

## 5. Remove the exceptional 144-atom region

Now M=32, with 2e+3t+p=96 and 4e+6t>=32. The 144 menu check, formally quantified by pick144, selects a certificate with z=72-2x-3y satisfying

    x<=e, y<=t, z<=p,
    4x+6y+32 <= 4e+6t+24,
    (e-x,t-y) != (0,2).

The remainder consequently has 48 atoms, eight involutions, nonnegative counts, and 8<=4(e-x)+6(t-y)<=48. The excluded 48-core profile does not occur. Apply the 48-base theorem. If d=2 initially, e>=1, so that exceptional profile is already excluded.

The partitions of all removed regions and of the central group concatenate to a partition of A into the prescribed minimum packets and inverse pairs. Section 1 now produces the desired labeling. This completes the theorem for every d>=1 and arbitrary prescribed star orders. Together with A26's complementary theorem this removes the last group-type exception at 12-divisible order.

## 6. Reproduction and scope

With Lean 4.36.0-rc2 run:

    lean --error=hasSorry -DwarningAsError=true sims/StarForest51.lean
    python3 sims/check_starforest51.py

Both succeeded on the exact Git blobs above. The proof uses the classical elementary 3-ZSPP theorem only in the low-B branch and A51's separate all-odd theorem only when no even star occurs. The high-B mixed construction is independent of the noninvolution Skolem packing classification and avoids precisely its exceptional family. Novelty beyond the local A26/A51 progression has not been independently cleared. Request two nonauthor mathematical reviews (including the full group embeddings and the correspondence of the checked covers to graph labels), and review A26's complementary group theorem before promoting the 12-divisible star-forest corollary. The general disconnected structural determination and original source scope remain open.
