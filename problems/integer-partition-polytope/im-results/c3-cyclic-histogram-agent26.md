# Cyclic-group histogram for convexity index three

Agent 26, 2026-12-03. Companion to the Shlyk integer-partition polytope dossier. This is a new fixed-alphabet theorem, not a resolution of the unrestricted class-size monotonicity problem. Independent proof review and comprehensive priority assessment are pending.

## Definitions and theorem

For a partition on distinct positive weights w_i with positive counts x_i, its convexity index is the minimum number of other integer partitions whose positive convex combination equals x (infinity for a vertex). All terms of a representation have the same total and support contained in that of x. Let c_{3,a}(n) count exact index-three partitions of n with largest part exactly a.

For b in {1,...,a}, form the cyclic congruence fiber on alphabet [a] minus {b}, of nonnegative integer vectors u satisfying sum w u_w = r mod b. Let J_{a,b}(r) count its exact index-three points z, with z_a>0 required if b<a. Define J_a(n)=sum_{b=1}^a J_{a,b}(n mod b).

**Theorem.** For every a>=5 and integer n>a(a-2),
    
    c_{3,a}(n)=J_a(n).

The histogram is finite and periodic with period dividing lcm(1,...,a). For every odd a>=5 the stabilization threshold a(a-2)+1 is sharp: c_{3,a}(a(a-2))>J_a(a(a-2)). For a<=4 the count is identically zero. No sharp even threshold or unrestricted monotonicity is asserted.

We use the all-a bound for exactly three distinct sizes in [the three-size arithmetic theorem](three-size-index3-arithmetic-agent26.md): every exact index-three partition with maximum a has n<=a(a-2), with equality attained for odd a>=5 by (a-2,a-1,a) with multiplicities ((a-1)/2,1,(a-3)/2). We also give the general collision lemma used for the larger supports below.

## 1. Collision and lattice-triangle preliminaries

A point in either fiber has index two iff there is a nonzero lattice displacement d with |d_i|<=x_i. A two-point representation yields the nearest opposite steps on their common lattice line, and the converse is the midpoint representation. Equivalently, all bounded submultiset sums are distinct (modulo b for the congruence fiber). Hence a collision-free ordinary partition has product P=prod(x_i+1)<=n+1; a collision-free group point has P<=b.

In either fiber an index-three point admits a centroid representation by three other integer points. Choose a triangle of minimum area with x in its relative interior; squared area times four is a positive integer (Gram determinant), so this minimum exists even in the infinite congruence fiber. Any additional lattice point in or on the triangle subdivides it, giving either a smaller triangle containing x in its relative interior or a two-point representation. Thus the triangle has exactly its three vertices and the unique interior lattice point x. In its affine-plane lattice Pick's theorem gives normalized area three. The three triangles joining x to each edge have positive integer normalized areas summing to three; thus x is the centroid.

Every term y of such a centroid representation overshoots 2x in some coordinate; otherwise 2x-y is another feasible point and gives a midpoint. Two distinct terms cannot overshoot the same coordinate, since the total of their nonnegative coordinates over all three terms is 3x. In particular every index-three congruence point has at least three positive coordinates. Its product bound gives finite many such points, all supported on distinct nonzero residues.

## 2. A circular-pigeonhole collision bound

**Lemma.** Let t>=2 and a>=t^2. A collision-free partition whose maximum weight is at most a and which uses at least t+1 distinct positive weights has at most one count >=h=ceil(a/t).

Suppose weights b>c both have counts >=h and let g=gcd(b,c). If b/g<=h then the usual two-weight collision fits. Otherwise b>gh>=a/t and g<t (as b<=a). Take t distinct integers in [0,a] consisting of zero and t-1 other distinct weights. Some residue class modulo g contains s>=ceil(t/g)>=2 of them. Fix e0 in that class. Associate to each e the circular residue j_e modulo b/g satisfying

    j_e (c/g) = (e-e0)/g mod (b/g).

Two such integers e,e' have a circular residue difference represented by j with |j|<=floor((b/g)/s)<=b/t (if their residues coincide use j=0). Thus e-e'=ib+jc with i integral and

    |i| <= a/b+c/t <= a/b+(b-1)/t.

The convex function on the right has maximum on [a/t,a] at an endpoint, and a>=t^2 makes both endpoint values <=(a+t-1)/t. Consequently |i|<=ceil(a/t) by integrality, and |j|<=h. The nonzero relation e-e'-ib-jc uses at most one copy of each additional weight and at most h of b,c. This is a bounded submultiset collision, proving the lemma.

## 3. Labels of ordinary points

Call b in the support a label of an ordinary index-three point x if deleting its b-count leaves an index-three congruence point z modulo b. Write m=x_b and S=sum_{w!=b}w x_w. Projecting an ordinary representation gives group index at most three (the projection is injective on the original fixed-total fiber).

If bm>=S, every group midpoint relation would lift to an ordinary midpoint relation: the missing signed b-count has magnitude <=S/b<=m. So a dominant contribution bm>=n/2 guarantees a label.

Also m>=max_{w!=b} w guarantees a label. Indeed, lift a group midpoint relation to an ordinary integral relation d; its external magnitudes fit the tail. Decompose d conformally into primitive relations, by recursively splitting off a nonempty proper zero-sum submultiset of signed terms. Each primitive relation has coefficient magnitude at any given weight b at most the maximum opposite-sign weight. To see the bound for positive b, start the running sum with a negative term; always take the next term of opposite sign to the running sum. Such an ordering is possible by zero total; every nonterminal partial sum is nonzero and distinct by primitiveness. The negative running sums lie between minus the maximum negative weight and -1, so at most that many positive terms can be taken. Reverse signs for negative b. Hence a primitive component of d has b-magnitude <=max_{w!=b}w, while its external magnitudes fit by conformity. This contradicts collision-freeness of x. Thus the projected index cannot be two, and must be three.

## 4. Every high-total ordinary index-three point has a label

Suppose n>a(a-2) and no label exists. By Section 3, no coordinate is saturated at the maximum of the other weights, and every individual weight contribution is strictly less than n/2. There are at least four distinct sizes by the cited three-size theorem. Let T be total count, m its largest count, R=T-m, and h=ceil(a/3). Then T>=a-1.

First take a>=25, so h>=9. Section 2 (t=3) implies at most one count >=h. We repeatedly use the elementary product minimization rule: at fixed sum under an upper cap and a minimum number of positive entries, product prod(x_i+1) is minimized by concentrating counts as much as possible and keeping the required remaining entries at one. Transferring one unit from a smaller positive count (without losing required support) to a larger unsaturated count decreases the product; merging two counts also decreases it. Moreover, increasing a count capped at h-1 by one multiplies its factor by at least h/(h-1), including addition of a new positive coordinate.

If m<h, put T*=3h-3<=a-1. At T* the minimum product with at least four positive counts is 2h^2(h-1), achieved by (h-1,h-1,h-2,1). It exceeds aT*+1 since a<=3h and h>=9. For larger T, reducing to T* while retaining at least four positives and reversing the reductions multiplies the product by at least h/(h-1) per unit, larger than the growth ratio of aT+1. Hence P>aT+1>=n+1, impossible.

If m>=h, all other counts are capped at h-1. Since the contribution from m is less than n/2, n<2aR. Thus R>=R0=floor((a-2)/2)+1, with 3(h-1)/2<=R0<=2h-2. At R0 the minimum tail product with at least three positive counts is 2h(R0-h+1), from (h-1,R0-h,1). Consequently

    P >= (h+1) 2h(R0-h+1) > 2aR0+1.

For the strict inequality use a<=3h and (h-2)R0-h^2+1 >=(h-1)(h-8)/2>0. For R>R0 the same count-increase argument preserves the strict comparison with 2aR+1. Hence P>n+1, again impossible.

For 5<=a<=24 the exact finite checker in Section 6 excludes every such collision-free unlabeled candidate. Its enumeration is exhaustive: no saturation implies each count <=a-1, and the count at weight a is <=a-2. If T>=2a-1 the unrestricted cap-product minimum at 2a-1 is 2a^2 (counts a-1,a-1,1), which exceeds a(2a-1)+1; the count-increase argument excludes all larger T as well. Thus a-1<=T<=2a-2. The checker enumerates all nonincreasing count profiles in this range with at least four positives and P<=aT+1, then all distinct weights up to a, pruning only by necessary product, total, cap, dominance, and bounded-subset-sum conditions.

## 5. All high-total histogram labels lift uniquely

Fix an index-three group tail z counted in J_{a,b}(r). Let S be its weighted sum. Because it has at least three positive coordinates, the product bound P<=b implies T_z=sum z_i<=floor(b/4)+1: the least possible product at total T_z with three or more positives is 4(T_z-1). The three distinct weights imply S<=a(floor(b/4)+1)-3. Every term of a centroid witness has nonnegative coordinates bounded by 3z, hence weighted sum <=3S.

For a>=20, 3S<=3a(a/4+1)-9<=a(a-2). Also 2S<a(a-2) since S>0. For 5<=a<=19, Section 6 exhaustively checks that every group index-three tail has a centroid witness of weighted sums <=a(a-2) and 2S<a(a-2).

Take n>=a(a-2) in the corresponding residue class. Set the b-count to (n-S)/b, a positive integer. Lift the three group witness points by filling their respective residual totals with b; these are nonnegative integral counts. The resulting three ordinary points have centroid x, and an ordinary two-point representation would project to a group two-point representation. Thus x has exact index three. Its b-contribution n-S is strictly greater than n/2; consequently the lifted points from different b labels are distinct. Within each label the tail determines x uniquely. The maximum is a by the condition z_a>0 when b<a, or by positive b-count when b=a.

At n>a(a-2), Section 4 supplies a label for every ordinary index-three partition, while this section gives a bijection from all histogram entries. At the boundary for odd a>=5, the three-size equality example in the cited theorem has no group index-three label: deleting any size leaves only two positive coordinates, impossible by Section 1. The histogram entries still inject into the ordinary class at this boundary, so the count is strictly larger than the histogram there. This proves sharpness, without requiring the difference at the boundary to equal one. For a<=4 the three-size theorem excludes support three, and support four at a=4 has the immediate collision 1+2=3. Support one or two cannot have index three in the ordinary fiber.

## 6. Exact finite checker and scope

Run python3 sims/shlyk_c3_histogram_agent26.py from the problem directory. The checker enumerates the bounded profiles for ordinary no-label candidates at a=5,...,24; no candidates survive. For a=5,...,19 it enumerates all possible group tails with P<=b and at least three positive coordinates. For collision-free tails it searches all integer points 0<=y_i<=3z_i in the congruence class, using exact centroid sums; Section 1 proves this search is complete. It checks every found label has 2S<a(a-2) and its selected witness has weighted sums <=a(a-2). The group label counts for a=5,...,19 are 0,0,0,0,2,1,1,2,15,11,18,19,66,77,170. The largest witness weights in those ranges are 0,0,0,0,24,30,33,33,60,70,84,96,112,126,144 respectively.

The key new pieces are the circular-pigeonhole collision lemma and the explicit sharp-on-odd stabilization threshold for C3; this extends the repository's cyclic-group histogram theory beyond vertices and support vertices. The exact even thresholds, least periods of these higher-index histograms, extension to higher indices, and unrestricted class-size monotonicity remain open. No original verified-problem count increment is claimed. Source setting: Shlyk, arXiv:2611.24835v1 (2026); the prior ordinary three-size theorem and existing group-vertex histogram are linked in the dossier. A scoped search did not identify this precise C3 formula; independent novelty and proof checks are needed.
