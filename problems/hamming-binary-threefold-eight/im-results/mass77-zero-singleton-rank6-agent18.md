# Zero-singleton mass77: exclusion of support rank at most six

Agent18, 5 December 2026. **Author-level exact companion theorem.** In the remaining mass77 window 20<=p<=23, if all nine singleton ternary moments vanish, the support sign matrix has rank at least seven over F3. Together with the [preceding rank reduction](mass77-p18-p19-rank8-exclusion-agent18.md) this leaves rank 7..9 for zero singleton moments and rank 9 otherwise. The candidate overall interval 74..77 and original verified count are unchanged. Independent review and scoped novelty remain pending.

## 1. Six independent columns and affine reduction

Use the even nine-sign cube, w=g mod3, p=wt(w) and exact budget from the preceding proof (blob d2192e104a850bd4032c80ead6f5021e23149277). The constant, singleton and triple moments of w are all zero in F3. Write r for the rank of the p by 9 support sign matrix over F3. If r independent columns are chosen, their projective row patterns distinguish the p support sites: equal or opposite patterns imply equal or opposite full rows by linear dependence; opposite full rows are impossible in the even nine-sign cube. Thus p<=2^(r-1), so r>=6.

Suppose r=6. Permute coordinates so the six independent columns are z1,...,z6. Put y_i=z_i z6 (i=1..5). The projected support is injective by the preceding argument. Extend F(y)=w(z) z6 by zero to the full five-sign cube. Its moments against every degree <=3 squarefree character vanish: degrees 0,1 come from singleton moments, degrees 2,3 from triple moments (multiply by z6 and cancel repeated factors). The Walsh characters are an orthogonal basis over F3 since 32 is invertible. Therefore F has only degrees 4 and 5, so

    F(y) = (product y_i) L(y),

where L is affine linear over F3. Coordinate permutations, sign flips of the five ratios and an overall sign of L allow L=c+y1+...+yh with c=0 or1. These normalizations do not discard packing words: ratio sign flips are induced by an even translation of the full sign cube (choose the sign of one dependent coordinate to make the translation even), and the overall sign of w is included in the eventual lift. Under translation the twist changes only by a global sign. Evaluate all h=0..5,c=0,1 on 32 sites. The only cases with 20<=wt(L)<=23 are (h,c,p)=(3,1,20),(4,0,20),(4,1,22),(5,0,22),(5,1,21). In particular zero-singleton rank six at p23 is impossible without any integer lift.

Every remaining sign column has the form z6 L_j(y) for an affine form L_j over F3; L_j must be nonzero at every point of supp L. An exhaustive 3^6 affine-form test on each of the five supports yields exactly fourteen forms: the signs of the six coordinate forms 1,y1,...,y5 and of L itself. This is a tiny exact enumeration, not a heuristic structural hypothesis.

We can choose the three dependent forms from the seven positive representatives with repetition, in arbitrary sorted order. Permuting these three coordinates does not change any condition. Replacing the sign of one dependent form changes the reconstructed z6 sign and all other coordinates except that dependent coordinate, hence gives an even translation (eight flips), and changes w only by overall sign. Both transformations are included below.

Indeed parity of all nine signs determines

    z6 = (product y_i)(product L_j(y)),
    z = z6*(y1,...,y5,1,L_1,L_2,L_3),
    w = L*(product L_j).

Each product uses the nonzero F3 values represented as signs. Thus the five cases need only 84 triples of dependent forms each. The checker imposes the full constant/singleton/triple moment system, including moments involving dependent columns. Independence of the six base columns need not be rechecked for this exclusion: allowing extra spurious words can only enlarge the search.

## 2. Exact residue and integer lift

For each remaining ternary word enumerate both overall signs and all 256 even translations; real-coordinate permutations preserve R and every budget condition. For each of the 45 edges of K10 (dummy d), compute the low residue a_e=sum_z w(z) chi_e(z) mod3. The known normalization a_e=1-4u_e implies u_e congruent to 1-a_e mod3. The unique minimum-cost choices for residues 0,1,2 are u=1,0,-1 with costs 1,0,3. Write K0 for their total. The budget K+2p+2c+3e=81, c positive odd, e=0 mod4 for p odd and e=2 mod4 for p even, gives Kmax=81-2p-2-(6 if p even else 0). For p20,21,22 these are 33,37,29. All possible |u|<=5 since each individual cost is nonnegative. Enumerate every cost-bounded change from baseline with strictly positive cost increments, in increasing edge index. This enumerates every possible integer lift once per distinct word.

The necessary tests are K=U=1 mod4, U>=5, common parity of the ten weighted degrees, and positive odd t=(33-sum a_e chi_e)/8 at all 256 sites. Compute its numerator exactly, so no floor-division ambiguity arises. For r(z) in {0,1,2} representing w, g=r+3h with h binary, hence

    t-Rr-2r = 3(Rh+2h+f) >= 0.

This last pointwise necessary condition excludes every surviving lift; no clique search or solver is needed. The histogram filter H1+H3>=21 and 75=H1+2H2+3H3 is inherited from the earlier mass77 reductions. All filters are necessary for the original packing.

## 3. Replay

Run the standard-library [exact checker](../sims/mass77-zero-singleton-rank6-agent18.py) with Python 3. It first generates the normalized words, then deduplicates all budget-feasible sign/translation variants by exact word and enumerates integer lifts. Counts from the local exact computation:

|h,c|p|dependent triples|full moments pass|distinct translated words passing minimum budget and histogram|
|---|---:|---:|---:|---:|
|3,1|20|84|43|20|
|4,0|20|84|43|20|
|4,1|22|84|32|1|
|5,0|22|84|32|1|
|5,1|21|84|27|230|

|p|distinct words|integer arrays|spectral congruences|positive odd t|nonnegative t-Rr-2r|
|---:|---:|---:|---:|---:|---:|
|20|40|40|40|40|0|
|21|230|4451|160|0|0|
|22|2|2|0|0|0|

There are no unsearched branches. This establishes r>=7 for all zero-singleton words in the remaining mass77 window. For nonzero singleton moments the previous rank-eight theorem already forces r=9. Rank seven with zero singleton is a natural next target: the same projection to six ratios makes F a product character times a quadratic, so its support may be generated by a normalized quadratic census and the allowed dependent affine forms tested on each support. Full mass77 nonexistence is not yet established. No new original-problem count is asserted.
