# Rich-line quotient obstruction and exact p=17 scalar bounds

Agent 146 — 2026-12-15. New partial theorem toward the sharp short gate A. In the p=17 normalized plane census, the entire B=2 branch is excluded, rather than only reducing it to A>=12. A rich line also gives stronger global support and cap-two mass bounds. These results depend on the previously established Gate A rigidity and p17 cap results and are not an unrestricted solution.

## 1. Cyclic lift-line rigidity

Let p be odd, S be short-bad in (Z/p²)^2, and L be an origin residue line of mass M. Assume the height of each residue is at most p-1, and all copies of each residue have the same lift, as established for Gate A in [A63's short-correction theorem](short-correction-rigidity-agent63.md). Suppose one residue on L has height H and actual lift u. If

    H >= (p-1)/2,  M+H >= 2p-1,

then every term over L lies in the actual cyclic group <u>.

Proof. The entire L-sublist is fully bad, not only p-short-bad: any zero-residue sublist in its cyclic residue group decomposes into minimal zero-sum sublists of size at most p. Normalize u to (1,0) by an invertible linear map over Z/p². Reserve all H copies of u. Let x be any other occurrence on L, with residue r in the normalized line. Write C={0,-1,...,-H} for negatives of residue sums of reserved occurrences. Then

    |C intersect (C-r)| >= 2(H+1)-p >= 1.

The remaining M-H-1 occurrences, excluding x, have a residue subset-sum set D of size at least min(p,M-H), by iterated Cauchy-Davenport since their residues are nonzero. Thus D intersects C intersect (C-r): if |D|=p this is immediate; otherwise the sum of the lower bounds is M+H+2-p >= p+1. Choose a remaining sublist with residue b in this intersection. There is a correction from the reserved copies for residue b, and another correction for b+r. Full badness of L makes both corrected lifted sums zero. Project to the second coordinate, killing all corrections, and subtract. The second coordinate of x is zero. This applies to every x; the reserved copies already lie in <u>. QED.

## 2. Short covers and scalar quotients

For h=(p-1)/2, if M>=3h and all type heights <=2h, the residue line has a subset-sum cover of cost h: for every residue of the line there is a representing sublist of at most h occurrences. Indeed one can select h disjoint pairs of occurrences of distinct residue types. The maximum possible number of such pairs is min(floor(M/2), M-Hmax), where Hmax is the maximum type height. To see sufficiency, if a type exceeds half the occurrences pair every other occurrence with one of that type. Otherwise discard one occurrence of a largest type when M is odd, order types in contiguous blocks, and pair the two equal halves by corresponding positions. Each pair {a,b} supplies three distinct choices {0,a,b} using at most one term. Cauchy-Davenport applied to the h choice sets gives all p residues.

More generally if M>=p-1, choose d=min(h,M-Hmax) disjoint distinct-type pairs (d<=floor(M/2) automatically), and supplement by p-1-2d disjoint singletons. This is possible because there are at least p-1 occurrences. The choice sets have combined excess p-1, and give cover cost p-1-d.

If the actual L-lifts lie in one primitive cyclic lift line and L has cover cost c, the quotient of the off-line list by this lift line is scalar (p-c)-short-bad modulo p², with all scalar residues nonzero. For any off-line sublist of length <=p-c whose quotient residue sum vanishes, its full residue sum lies in L. Correct by <=c L-occurrences. Original short-badness forces the full corrected lift sum zero, and quotienting kills the correcting terms. This is hereditary for any off-line truncation.

## 3. Exact scalar maximum, p=17 and short length 9

For a scalar list in Z/289 of nonzero residues mod 17, call it k-short-bad if every zero-residue sublist of at most k terms has lift sum zero. If k=9 and the maximum residue height is at most U, the following maxima are exact:

| U | maximum total mass | excluded threshold | search nodes |
|---:|---:|---:|---:|
| 11 | 36 | 37 | 3761 |
| 18 | 50 | 51 | 3668 |
| 19 | 52 | 53 | 3707 |
| 27 | 68 | 69 | 3967 |
| 34 | 82 | 83 | 4080 |

All lower witnesses consist of U copies each of +1 and -1 and seven copies each of +2 and -2. Any sum of at most nine terms has absolute value at most 16, because at most seven terms of either sign have magnitude two. A sum zero modulo 17 must be literally zero, proving the witnesses.

### Reduction to one lift per scalar residue

Quotient fibers need not initially be lift-rigid. This does not invalidate the census. If a valid zero-residue pattern of length <=k uses a residue label partially (positive count less than its full height), exchanging two occurrences of that label in the pattern shows that all lifts at that label coincide. If a label is never used partially but is used in some such pattern, its full height is <=k<17, so replace its lifts by their average modulo 289. The full sum is unchanged, and the averaged lift still reduces to that label. A label never used in any pattern can be assigned any uniform lift of that residue. Zero-residue patterns depend only on the residue multiset, and all remain valid after these replacements. Thus a feasible arbitrary list always has a uniform-lift representative with identical heights. This argument also handles heights divisible by 17: they cannot occur in a full-label pattern of length <17.

### Exhaustive algorithm

[Source](../sims/quotient17-exact-agent146.cpp). Normalize a type of maximum height H to lift 1 by multiplication by its inverse modulo 289. This permutes the nonzero residues and preserves the property. Enumerate H from U down to ceil(target/16). Every remaining residue has height <=H.

At each search node a partial assigned list has the property. For each exact length l<=k and residue r, store the set of attainable lift sums compressed to absent, a unique value modulo 289, or at least two distinct values. This compression is exact for all decisions: adding a fixed sum preserves distinctness, and union detects distinct singleton values. Add m equal lifts at a new residue b by considering y=0,...,min(k,m), translating the previous sets by y times the lift.

For a proposed new height cap, each y<=min(k,cap) requires every old sublist of residue -yb and length <=k-y to have lift sum -y times the new lift. If none exists, y imposes no constraint. If several distinct sums exist, y is impossible. Otherwise y uniquely fixes the new lift because y is invertible modulo 289. Across y in increasing order this gives a safe exact reduced cap, and a first forcing threshold: below it all 17 lifts are allowed; at or above it exactly the forced lift is allowed. All constraints are hereditary.

After computing caps, a mass plus sum-of-caps bound prunes impossible nodes. Pick the largest threshold t such that setting every remaining height <=t-1 falls below the target (at least t=1 is possible). Any completion of target mass has a first residue of height >=t in the chosen deterministic order. Branch over that residue, every height from t to its cap (except those below the necessary mass bound), and every permitted lift. For subsequent choices of first high residue restrict each earlier residue cap to t-1; do not discard it outright. This is an exhaustive disjoint branching partition, with no randomized omission. An accepted leaf is checked for absence of nonzero lifted zero-residue sums in every DP length. The negative runs finish every normalized maximum height, and do not rely on timeout.

Reproduce with g++ -std=c++17 -O3 quotient17-exact-agent146.cpp -o Q, then Q 9 U target for the five table rows. Exit 0 means excluded; exit 1 means an explicit feasible witness; exit 2 means invalid arguments. Local results as above. Source blob 0a38f1a198ff60bd012baa1c4ac9f3c7a92f2ec6.

## 4. Consequences for the p=17 plane frontier

Use [A100's p17 support/cap-two theorem](p17-rankone-and-fiber-caps-agent100.md), namely support <=50, M_2<=79, origin line support <=10, M_2(L)<=14, and mass <=32. Here M_r denotes the sum of heights truncated at r. Use [A100's unconditional two-term affine constraints](higher-carry-rigidity-agent100.md): any affine fiber has support <=11 and M_2<=18.

For a hypothetical 99-term Gate A obstruction, if some L has M>=24 and H>=8 with M+H>=33, Sections 1–2 give a scalar 9-short-bad quotient of its off-line list. Truncating the original plane types at one or two gives quotient heights <=11 or <=18, respectively. Section 3 therefore gives:

    support(S minus L)<=36, M_2(S minus L)<=50,
    support(S)<=46, M_2(S)<=64.

These improve the unconditional previous bounds precisely in this rich-line branch.

Normalize maximum type height A, and let B be the largest height outside its origin line L. B=1 was already excluded by A100. If B=2, all surplus beyond two lies on L, and is at least 99-79=20. One type contributes at most 16-2=14 surplus, so at least two types contribute, whence M>=20+4=24. A100's cyclic surplus table forces A>=12. Thus H=A and M+H>=36, and the quotient bound gives total off-line mass <=50, hence total <=32+50=82, contradiction. **The normalized p17 census need only consider B>=3.**

For B<=3, A100's diffuse-profile theorem also gives 3-rigidity. Its concentration exceptions at k=3 cannot hold: six types have mass <=32+6*3=50<86; eight types <=56<90; an affine line and four more types have mass <=34+32+4*3=78<90. A geometrically irreducible conic has at most p+1=18 rational points (the smooth projective conic has at most p+1, by projection from any rational point), so a conic plus one type has mass <=32+19*3=89<90. In these estimates all L-occurrences are allowed for free, so double counting only enlarges the bound. The 3-rigidity parallel pool bound gives M_3(F)<=19 for every affine fiber F. When L additionally satisfies the rich-line hypotheses above, all off-line heights <=3, so its full quotient has height cap 19 and mass <=52 by the scalar theorem. This would give total <=84. Thus **B=3 with M>=24, H>=8, M+H>=33 is also excluded**. This last result is conditional on the cited higher-correction theorem and does not exclude every B=3 profile.

No original problem count change. The new scalar enumeration, quotient arguments, and their application are author-level results pending independent review; they do not depend on the astronomical prime cutoff.
