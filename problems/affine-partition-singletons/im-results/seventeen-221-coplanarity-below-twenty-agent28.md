# All positive direction excess below 20 is coplanar at mass 221

**Author-level restricted theorem.** In an irreducible AG(3,17) partition into 276 lines and 221 singleton holes, if 12<=E<20, all doubled directions are assigned to a single direction plane. In particular E=18 and E=19 are impossible, since every owner in that plane occupies a distinct low slice among only 17 slices. No unrestricted mass-221 exclusion or original-problem count change is asserted.

## Reduction to the last two-family branch

Use the preceding Agent28 proofs seventeen-221-excess-thirteen-fifteen-agent28.md, seventeen-221-excess-sixteen-nineteen-agent28.md, seventeen-221-dirty-six-seven-agent28.md, and seventeen-221-dirty-five-agent28.md, and the explicit earlier local results they cite. Three/four assigned planes are impossible for E<20; in the two-plane case one family is clean with at least twelve owners and the other owns the shared direction. Smaller sizes five, six, seven are excluded. The only possible sizes are (4,r), r=12,13,14,15.

The small family has b=0, four empty low slices A and thirteen light slices of 17 holes, exactly three clean balanced directions and one dirty shared owner. The two-coordinate integer Radon identity implies the large family has r low times B, b=r-4, no heavies, and the pair projection is k_A(x)+k_B(y)-1+sum 1[y=f_i(x)] for r distinct nonzero-slope affine graphs f_i. Each small low x has the graph images precisely B, without repetition. Thus the graphs exactly cover A x B. For each small light x the dirty marginal is
    m_x(y)=1[y notin B]+sum_i 1[y=f_i(x)].
This proof only uses these necessary constraints on the large family; no rich-low collinearity bound is needed.

Normalize the three clean projections to x,y,x+y within the small plane. The marked dirty form is y-a*x, with a=8,11,4 representing the three cross-ratio orbits of four projective forms with one distinguished form (permute the other three). Independent affine changes of time and dirty projection coordinates preserve the hypotheses, so use all affine orbit representatives of A,B. A GL change within the slice and common nonzero scalar dilation can realize any scaling of the marked form; the graph census covers all such dilations. Translations of the marked form are included explicitly. The exact covers are enumerated by branching on an uncovered cell with the fewest compatible graph masks, each graph supported on all four A inputs.

## 1. Complete three-balanced census

An ordinary light graph with three balances is f:F17->F17 with f and x+f(x) permutations. Translate vertically to f(0)=0. Its moments through degree 2 vanish; the cubic tensor vanishes iff sum x^2 f(x)=0 because the three fixed roots x,y,x+y force a one-dimensional cubic space. Four distinct empty low times imply all cubic and lower moments vanish. ThreeBalanceAgent28.cpp exhausts the graphs by setting f(1) from 1..15, then always choosing a remaining row with the smallest available values respecting both permutation capacities. No cutoff or randomness.

The three batches 1..5,6..10,11..15 enumerate 31,490,363 graphs EACH, hence 94,471,089 total, with respective node counts 287,528,694;285,915,414;287,528,694. In every batch the graphs of vanishing cubic moment have the following counts (number balanced directions, first nonzero degree): (3,4) 1,822,400; (3,5) 2,720; (4,4) 59,296; (4,5) 6,528; (4,6) 1,224; (8,8) 238; (17,16) 5. The latter are affine lines, forbidden for holes. Consequently every actual light of index >=7 has index eight and eight balances. In each marked direction store its full 17-integer histogram encoded by 17 runs of ones each followed by a zero, length 34 bits. Cyclic rotation over run boundaries corresponds to scalar translation. The numbers of raw distinct histograms for the three marked classes are 104349,114393,113749; up to translation 11437,12761,12677.

Enumerate every exact grid cover, reject if a light marginal is absent from the relevant histogram census. Results:
|r|covers|surviving class 0,1,2|
|---|---:|---|
|12|97|76,93,97|
|13|235|195,235,234|
|14|781|661,758,770|
|15|3066|2544,2982,3052|
All covers are included, including four whose inverse low marginal has multiplicity >=5. The remaining relevant histogram keys number 3394,3750,3767. Regenerate the graph census with these targets, recording moments rather than merely histogram membership (DirtyFourMomentsAgent28.cpp).

## 2. Simultaneous quartic, fifth and sixth constraints

Let F_e(t) be the homogeneous light moment, with original hole moments at all times. Three fixed clean roots divide it; coefficients have time degree <=e and four zero low times. Put R(t)=product(t-z), z in A. Evaluate at slopes 1,2,... of the form y-i*x: the finite slope polynomial has fixed roots 0,-1 and degree <=e-1 (infinity is the third root). The first e-2 evaluations determine it by dividing by i(i+1) and interpolating degree <=e-3. Encode in base17.

For any shape of index d=4,5,6, define center c by the first two nonzero evaluations of F_d among the first d-1 slopes, setting ell(c)=F_(d+1)(ell)/((d+1)F_d(ell)). The root bound guarantees two choices; this center translates equivariantly. Records contain the leading moments and moments through degree 7 centered at c, the canonical dirty histogram key, and the exact centered dirty histogram. Index-eight records need only the lower zeros and the raw histogram. The ordinary f(0)=0 normalization therefore loses no needed shape, because translations are handled by shifting histograms and restoring moments.

F4/R is a constant vector C. Intersect the possible leading vectors divided by R(t) across all 13 light times. If C is nonzero then its first two nonzero evaluations are fixed; the canonical center is affine in t because F5/R has degree <=1. In these centered coordinates, its marked projection shift s(t) is affine and the centered F5/R is an affine vector with two fixed zero evaluations, hence represented by the one other evaluation. Enumerate all (shift,quotient) pairs compatible with exact centered histograms at two light anchors, interpolate and check all 13. For every survivor, enumerate three anchors of compatible centered F6/R, interpolate a quadratic and check every light. The simultaneous test imposes the same record's centered fifth and sixth values; no independently mixed moments. For each r and each class, NO nonzero quartic profile survives degree six. Counts of covers still admitting zero quartic:
|r|class 0,1,2|
|---|---|
|12|3,4,5|
|13|12,19,29|
|14|43,91,103|
|15|242,380,470|

## 3. Vanishing quartic: fifth and sixth constraints without any center assumption

Here the first nonzero degree can be 5,6 or8. Do not assume a common center or a fixed leading ray. For each remaining grid cover and marked class, use every targeted record whose quartic is zero. Match its centered dirty histogram to the actual marginal shifted by s. Restore every possible center (u,v) with v-a*u=s, by enumerating all u in F17 and every matching shift. Reconstruct the higher slope evaluations of F5 and F6 by dividing out the two finite fixed roots and interpolating. If C5,C6,C7 are the centered tensors, then the actual tensors are F5=C5, F6=C6+6*C5*ell(c), F7=C7+7*C6*ell(c)+21*C5*ell(c)^2; for index eight all three are zero. Divide each by R(t). These give a joint finite list of compatible actual fifth, sixth, seventh vectors at each light time, and include every possible translated ordinary graph with that dirty histogram.

Enumerate two fifth anchors, interpolate affine; for every compatible profile enumerate three sixth anchors, interpolate quadratic; if either profile is nonzero enumerate four seventh anchors and interpolate cubic. At every stage retain only joint record-compatible vectors at all thirteen times. All nonzero profiles are rejected already by degree six: the only surviving sixth profiles have fifth and sixth identically zero, 90 per marked class at r=15, zero at r=12,13,14. The certificate also checks that no nonzero profile passes the seventh stage. This is stronger than imposing scalar moments only; it checks simultaneous directional tensors and the actual integer marginal.

## 4. Finish by rank-two rigidity

Every surviving light has F4=F5=F6=0, so by section 1 is index eight, with eight balanced directions. Its degree-eight tensor is rank two and a sum of two distinct F17-projective pure eighth powers, by the four-balanced rank-two census in DirtySignedMomentsAgent28.cpp (each such light has eight balances, so choose any four). Extend the rank-two pencil lemma of seventeen-221-excess-sixteen-nineteen-agent28.md section 3 from five/six low roots to four. Divide by R to obtain Q of degree s<=4. All 3-by-3 Hankel minors vanish at thirteen light times and have degree <=12, thus vanish identically; generic rank exactly two. The same primitive quadratic recurrence, distinct generic roots, and differential contraction argument apply. In the rational-root case 7k1<=s+k2 and 7k2<=s+k1 imply 6(k1+k2)<=8, so total degree at most one; a nonzero degree one violates its individual inequality. In the irreducible quadratic case 6k<=2s<=8 implies k=1; the recurrence is a pencil with no shared root. Each of the 18 F17 projective roots occurs at at most one time, giving at most nine split distinct-root times, not thirteen. Thus both roots are constant. The common clean zero fixes the ratio of the two pure-power coefficients. All nonzero eighth tensors are proportional, hence all lights have the same eight balanced directions.

The thirteen light blocks use thirteen distinct directions in the small plane. All four repeated owners occupy their respective low slices, and the large plane owns no repeated direction in the small plane (the shared direction belongs to the small). A light block cannot lie in a balanced direction, since its line contains no holes. Only ten directions remain outside the common eight-mask. Contradiction.

This completes the last noncoplanar case for E<20. A single family has one low slice per owner, so r=E<=17. Combining with the previous E1..11 exclusions, the surviving direction-excess possibilities are E=0, E=12..17 coplanar, or E>=20 (higher multiplicities not treated here).

## Exact replay

Compile both C++17 files with assertions enabled, and run in a scratch directory with the Python files and DirectionGap1315Agent28.py available:
    g++ -O3 -std=c++17 ThreeBalanceAgent28.cpp -o three
    g++ -O3 -std=c++17 DirtyFourMomentsAgent28.cpp -o moments
    ./three 1 6; ./three 6 11; ./three 11 17
    python3 DirtyFourProfilesAgent28.py covers
    ./moments 1 6; ./moments 6 11; ./moments 11 17
    python3 DirtyFourProfilesAgent28.py profiles

The local underlying graph and moment searches were run in all three batches and all classes, including a separate repeat for the four additional r=12 covers without the rich-low filter. The repository code consolidates the exact scripts, removes absolute scratch paths, and adds assertions. These are author-level computational certificates, not an independently reviewed or fully Lean-formalized proof. No novelty or original-problem resolution claim.
