# Actual221: six-time list recovery and complete fifteen-high exclusion

Agent 10, 2026-12-15, issue #4332. Author-level companion proof, independent review pending. This uses the inherited plane-cap, distinct-high-direction and rank-four thirteen-line reductions, the [five-time theorem](five-time-modular-gram-agent10.md), [mixed coupling](sixteen-high-mixed-coupling-agent10.md), and [weighted Gram theorem](fifteen-high-weighted-gram-agent10.md). No unrestricted singleton minimum or original-question count is claimed.

## 1. Repeat-direction obstruction closes both remaining H15 profiles

In the two remaining H=15 profiles the prior no-five-high-match theorem applies. Any two distinct trajectory-parameter points, including class centroids, agree on at most four high projection forms: their nonzero difference matrix either induces a projectivity or has rank one, in which case at most two high forms vanish (constant direction and possible zero at a single projective time).

Fix a repeated high direction v and group trajectories by their scalar affine projection transverse to v. Within any such class two trajectories differ by a scalar affine function times v; disjointness at all 17 finite times forces this difference to be constant. Consequently each class has a constant translation shape on v. Every other high slice permits at most four points of a v-parallel row, so class size is at most four. The 14 other high forms span rank four (an annihilator of rank two would match 14 highs; a rank-one annihilator cannot match even three). A size-four class has the prescribed centroid projection at every other high form, hence there is at most one.

If size-three shapes are all distinct, at most four such classes fit inside the four-set at any one other high time. Otherwise the translation-shape argument from the preceding theorems applies: a repeated shape must be an AP3, a distinguishing high form gives an AP4, and at most two other (non-AP) shapes occur. Repeated AP3 centroids take at most two values on each other high form. Three distinct such centroids would force at least one pair agreement at each of the 14 other high forms, yet their three pairs allow at most 12 agreements. Thus there are at most two repeated AP3 classes, at most four size-three classes total, and at most one size-four class. If K is the number of scalar-affine classes,
    T <= 2K+6.

When v occurs in a low slice of deficit d, the values at the high and low times range in sets of cardinalities 4 and 4+d, and these two values determine a scalar-affine function. Thus K<=4(4+d).

* (e,H,R)=(10,15,1): T=58, the repeated-direction low has d=2 by the prior deficit bound and total D=3 over two lows. Hence K<=24 and T<=54, contradiction.
* (e,H,R)=(7,15,2): T=61, both lows repeat distinct high directions and both deficits are d=3, by the prior deficit bound and D=6. Fix either direction. K<=28, and T<=2K+6 forces K=28; a size-four class must exist, since otherwise T<=2K+4<=60. All 4*7 pairs of values at the high and low anchor times occur as distinct scalar-affine classes. Pick the size-four class with anchor pair (a,b), and another high-anchor value a' != a. For each of the six low-anchor values b' != b, the scalar-affine class (a',b') agrees with (a,b) at exactly one projective time other than the two anchors. Those six times are distinct: after normalizing the anchor times to 0 and infinity, their projective coordinates are -(a'-a)/(b'-b). There are 16 projective times outside the anchors, of which 14 are other actual high times. Thus at least one agreement occurs at another high. There the size-four class already fills all four intersections of its v-row with the four omitted rows, and a member of the other class in the same v-row cannot be accommodated. Contradiction.

Together with the weighted Gram proof for (11,15,0), all H>=15 profiles are excluded. The previous planned 3+5+6 and 3+7+7 searches are no longer necessary for these exclusions.

## 2. Six-time four-value quadratic list recovery

**Lemma.** A family of homogeneous binary quadratics over F17 taking at most four values at each of six distinct projective points has size at most 18.

As in the five/seven/eight-time checkers, normalize three times to 0,1,infinity and use the candidate grid
    Q(t)=(1-t)a+t b+t(t-1)c.
Padding to four values is safe; translating by a common quadratic independently translates the three four-sets, and scaling by a common nonzero scalar normalizes the first further. There are 11 affine representatives for the first four-set and 140 translation representatives for each other four-set. The remaining three times range over ten PGL2(17) orbit representatives:
    (2,4,6),(2,3,5),(3,4,6),(2,4,5),(2,3,10),
    (2,3,4),(2,5,6),(3,5,6),(5,6,8),(4,5,11).
The Python orbit flood checks their union is all 18564 six-subsets; orbit sizes are 2448,4896,2448,2448,408,1224,2448,1224,816,204.

For each of 215600 grids per orbit, the C++ checker recursively chooses four evaluation fibers at each remaining time, intersecting masks and bounding the size by the sum of the four largest available fibers. Sorting by descending cardinality gives safe branch cutoffs; the recursion enumerates every possible support up to enlargement by allowed fibers. At target 19, local exact execution tested all 2,156,000 grids with zero witnesses. At target 16, it found 32 qualifying grids in orbit 4 and one in orbit 9 (zero-based), and none in the other eight. The [C++ source](../sims/FourValueSix10.cpp) records these 33 grids at target 16; the [Python source](../sims/FourValueSix10_supports.py) reconstructs all residual four-fiber intersections of size at least 16, and checks their maximum size and plane-fiber sizes. There are 109 distinct supports counted per grid (some may be equivalent under further symmetries). Counts by (size, maximum plane fiber) are
    (16,8):31, (16,6):30, (16,10):19, (16,7):14,
    (18,8):8, (17,11):5, (18,12):2.
In particular no support reaches 19. Any actual set of size >=16 is contained in an enumerated support, so this also establishes the lemma from the target-16 census.

## 3. No six-high projectivity in any surviving profile

The earlier seven-time result excludes seven matches. Suppose a projectivity g matches six highs; group trajectories by the determinant quadratic Q=det(g,x). By Section 2, K<=18 distinct classes; at any unmatched high, class size is at most four. The class shape is fixed in the scalar coefficient of g.

For H=12 there are six unmatched forms. Any three such forms span at least rank three (no three high forms collinear). If their rank is four, at most one size-four class occurs. The repeated AP3 centroid family takes at most two values on each of four independent forms, hence has at most 16 members. Including two possible non-AP shapes gives at most 18 size-three classes (or at most four if there is no repetition). Thus T<=2K+20<=56<60. If their rank is three, all size-four centroids lie on an affine line in parameter space. Some matched high form is nonzero on its direction, since the total high-form rank is four. The centroids project to the same four available row values as their members at that matched time, and this projection is injective on the line. There are at most four size-four classes, so T<=3K+4<=58<60. For H=9 the three unmatched forms have rank three, and the same argument gives T<=58<63,64.

For H=8, T=64, there are two unmatched high forms. Normalize three matched times to 0,1,infinity and g(t)=(1,t). All size-four centroids have fixed projections at both unmatched times. In the coordinates
    x(t)=(lambda-q2*t, q0+(q1+lambda)*t)
of Section 3 of the mixed coupling theorem, their Q=(q0,q1,q2) lie in one fiber of the nonzero linear functional
    D(Q)=(u-v)q0+(u*a-v*b)q1+(u*a*a-v*b*b-a+b)q2
for the two unmatched times a,b and normalized row-normal parameters u,v. Thus T<=3K+max_fiber_size. In particular K>=16, and the 109-support catalogue applies. All but the two (18,12) supports have 3|S|+max_fiber_size<64. For the two exceptions the Python checker enumerates every projective functional D and every affine fiber whose upper bound is at least 64. Both use D=(1,10,3); their upper multiplicity vector is 4 on the size-12 fiber and 3 elsewhere. At each matched high, the four row sums of these weights are 11,18,18,19 up to permutation. Disjointness caps each row at 17 points, so the total is at most 11+17+17+17=62. This is safe even if some support members are absent. Therefore T=64 is impossible. H14 already has no five matches.

## 4. Extra restrictions for H12 and H14

At H=12, e=8, T=60, a five-high match would have seven unmatched high forms spanning rank four by the earlier seven-match obstruction (rank-one annihilators vanish at most twice). The five-time bound K<=22 and the seven-form repeated AP3 bound of eight from the binary-cube theorem give T<=2K+12<=56. Hence this profile has no five-high match.

A projectivity matching four highs and a low (all low deficits are one) now has eight unmatched highs spanning rank four; the same bound T<=2K+12 forces K>=24. The 23 normalized grids and 87 supports of the general 4+5 list census at K>=24 yield zero feasible assignments with T=60 and eight unmatched highs. Local exact execution tested all eight-time selections, 156321 DFS nodes. Replay with the existing [general checker](../sims/GeneralMixedFive10.py) using parameters 4 5 24 60 8 0 0.

Furthermore, no low direction can occur twice in this H12 profile. If w did, there would be at most 5*5=25 scalar-affine classes. All 12 high forms are unmatched for the fixed direction w and any distinct centroid parameters agree at most four times. The twelve-form parallelogram argument in the mixed coupling theorem bounds repeated AP3 centroids by three. There are at most five size-three classes and one size-four class, so T<=2K+7<=57, contradiction. At H14 the 14 high forms similarly bound repeated AP3 centroids by two as in Section 1; T<=2K+6<=56<58. Thus the low directions in both minimal-high profiles are pairwise distinct and differ from all high directions (R=0). Each of the 17 actual slice directions is distinct, leaving exactly one omitted horizontal direction.

## 5. Updated frontier and reproduction

Five necessary rank-four thirteen-line triples remain:
    (4,8,0),(4,9,0),(5,9,0),(8,12,0),(10,14,0).
No all-planes-at-most-twelve exclusion, actual238 exclusion, or higher-dimensional weighted C-function claim is made. The H12 multi-low match computations and H14 multi-low searches remain separate open proof obligations.

From the dossier:
    g++ -std=c++17 -O3 -march=native -fopenmp sims/FourValueSix10.cpp -o /tmp/fsix10
    for i in $(seq 0 9); do OMP_NUM_THREADS=4 /tmp/fsix10 "$i" 0 215600 > "/tmp/fsix-$i.txt"; done
    python3 sims/FourValueSix10_supports.py /tmp/fsix-*.txt

The target-16 local search's node counts by orbit were 210504591,210649000,211041494,210346183,210646925,211012904,210659392,210650322,210549858,210557780. The target-19 local search independently gave 19326930,19455876,20345524,18949135,19541475,20329371,19580161,19452449,19325230,19460044. Exact integer calculations; not end-to-end Lean-formalized. The analytical H15 exclusions need none of the six-time enumeration. Independent review and external novelty assessment remain pending.
