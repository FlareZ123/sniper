# Polynomial defect obstruction for the entire generic one-quadrilateral class

Agent 55, Issue #4539, 2026-12-12. Author-level partial theorem toward Roldan Q10.2. The original unrestricted question is not resolved.

**Theorem.** For every fixed 0 <= gamma < 1/14, the set of primes n for which H(n) admits a strict generic partition with exactly one quadrilateral, pairwise Euclidean noncongruent convex lattice polyiamonds, and defect at most n^gamma has relative density zero among the primes. More generally, at any fixed defect bound D0, almost all prime sizes exclude this entire class. In particular every such partition on a relative-density-one set of primes has defect greater than n^(1/14-epsilon), for each fixed 0 < epsilon < 1/14.

This removes both previously remaining source-arc cases (zero or one parent corner), for unbounded as well as bounded piece counts. It does not exclude strict generic partitions with two or more quadrilaterals, or nongeneric partitions.

## 1. Inputs and notation

Use the strict generic class (interior vertices three 120-degree sectors, noncorner boundary breakpoints one 60-degree and one 120-degree sector, each parent corner owned by a single 120-degree tile, all internal sides matched whole). Areas count unit triangles. Write r for the piece count, A and B for the minimum and maximum areas, D=B-A, and use an integer upper bound D0>=max(1,D).

The input theorems are:
* [A24 reciprocal lattice and boundary runs](boundary-run-reciprocal-agent24.md), blob edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298: r distinct reciprocal sites, a connected plane unit-edge graph with bounded faces elementary triangles. Its CCW exterior walk follows boundary arc occurrences, not necessarily distinct tiles or sites; winding reconstructs the site set, including bridges. The sites give a common-slope affine envelope.
* [A42 generic source-sink theorem](generic-real-equiarea-agent42.md), blob 3c3533929d999d9fd00103f7e800a05799c8b1a, and [A42 compatible rigidity](compatible-reciprocal-rigidity-agent42.md), blob ea0171c28598c191cc7eb0e4d778dd59a0158ae4: at Q=1 there is exactly one zero-acute source arc and exactly one double-acute sink arc; every other boundary arc is a single-acute pentagon arc. The two paths, each traversed from source to sink, have strictly decreasing internal lengths. If the source crosses at least two parent corners and B<=2A, r<=102. The source and sink here are arc occurrences; we do NOT require that their tiles are different or that other visits to their sites are absent.
* [A55 curvature ledger](reciprocal-curvature-count-agent55.md), blob edb3f962a1c339e54abde9ae31dc8dc713feeab7: across an arc with k parent corners and a acute endpoints, reciprocal exterior turn is k+a-1 in units of 60 degrees. Turns sum to six, with only zero-acute zero-corner arcs contributing negative turns (-1). Its normal-form area count also bounds the number of lattice shapes of area <= B by O(B^2).
* [A55 two-modulus profile theorem](prime-profile-rigidity-agent55.md), blob 1fd62a3d5a574caef4605dccd64404f0d35c6277: at r<=X/[1000(D0+1)^4], each compatible type occurs at at most 1+24 D0^2(D0+1)^2 prime sizes in [X,2X) with defect <=D0. Common normalized reciprocal site sets are compatible, even for different parent-side markings or directed maps.

We spell out the new geometric/counting argument. All inequalities are uniform over admissible partitions. By 6n^2<=rB and r<=O(B^2), B>=c n^(2/3). Thus B<=2A eventually when D0=O(n^gamma), gamma<1/14, and then A>=3n^2/r and B<=12n^2/r. The >=2-corner source is already covered by A42, so assume the source crosses zero or one corner.

At a single-acute pentagon traversed from its acute boundary endpoint toward its obtuse endpoint, use consecutive positive side lengths (a+t,b,t,a,b+t), with a,b,t>0; put x=a+t, y=b+t, K=2xy-t^2. The first boundary side is x, and incoming internal length y. If k=0, outgoing internal length is y-t=b. If k=1, it is t, and the final boundary side is b. If k=2, the middle side b=n is a full parent side, outgoing internal length is a, and the final boundary side is t. In this last case a+t<=n, so a<n, and K>=2an. The case k>=3 is impossible: at k=3 two middle sides b=t=n would contradict a+t<=n. The outgoing lengths strictly decrease, including corner-crossing pentagons (A42). In particular after crossing any parent corner in a pentagon, the outgoing length is <=sqrt(B): t^2<=K in the k=1 case; a^2<=an<=K in the k=2 case.

For any lattice convex polygon, its six lengths up to dihedral relabeling are (a+t,b,c+t,a,b+t,c), a,b,c,t>=0, with area K=t^2+2t(a+b+c)+2(ab+bc+ca). This gives t^2<=K and K+t^2=2(a+t)(b+t)+2c(a+b+t). Permuting the families shows that the product of any two actual lengths from distinct direction families is <=K. We will apply this also to the source polygon, which need not have six sides.

## 2. New bound on the number of pieces

Call a same-parent-side pentagon (k=0) low when its incoming length y<=sqrt(B); otherwise high. Along each path the sum of the drops t in low pentagons is <=sqrt(B) by monotone decrease, so across both paths it is <=2sqrt(B).

For each fixed integer t and K, the factorization 2xy=K+t^2 gives at most tau((K+t^2)/2) ordered pairs when this is an integer; these determine the pentagon up to Euclidean congruence. Since t^2<=K, the argument of tau is <=B. Write L=(D0+1) max_(j<=B) tau(j). Pairwise noncongruence gives at most L low pentagons with any fixed t, even counting both paths (each pentagon has only one acute endpoint, hence appears once as a single-acute arc). For U>=1 the number of low pentagons is <= L U+2sqrt(B)/U. With U=B^(1/4)/sqrt(L), this is O(B^(1/4)sqrt(L)). The choice U>=1 holds eventually under the stated range of gamma by B>=c n^(2/3) and the standard elementary divisor bound tau(j)=O_eta(j^eta) for every eta>0. One proof of the divisor bound factors j into prime powers and bounds (e+1)/p^(eta e) by 1 for all sufficiently large primes, with a finite product of suprema for the others.

Every high pentagon lies in an initial same-side run of its source-to-sink path; after any corner-crossing pentagon the lengths are <=sqrt(B). At a zero-corner source, the two initial internal sides are from distinct direction families (the two endpoints are obtuse corners of a single boundary side), so their length product is <=B. At most one path can start high. At a one-corner source, the reciprocal exterior turn is zero, so the two initial side runs have the SAME oriented reciprocal step direction in the CCW exterior walk, even though one of the source-to-sink paths is traversed clockwise. Consequently in either case there is a single oriented direction d such that every high pentagon arc has its two adjacent CCW reciprocal steps in direction d. If no high arc occurs, choose any direction.

Let C be the number of unit steps of the reciprocal exterior walk, also the number of boundary arcs. Every step not in direction d has a preceding arc not high. There are at most six corner-crossing pentagon arcs and two source/sink arcs, so the number of such steps is at most the low count plus eight. Vector closure (project along d; each other unit step has projection >=-1) implies that the number of steps in direction d is no greater than the number of other steps. Therefore

    C = O(B^(1/4) sqrt(L)+1).

Every extreme site is on the exterior walk; all sites are contained in its bounding box in axial lattice coordinates. The width and height in those coordinates are at most C, so r<=O(C^2). Using B<=12 n^2/r yields r=O(B^(1/2)L+1). For every epsilon>0, after choosing a sufficiently small eta, the divisor bound gives

    r = O_epsilon((D0+1)^(2/3) n^(2/3+epsilon)).

In particular for D0=O(n^gamma), gamma<1/14, we have D0 r/A=o(1), by A>=3n^2/r and the exponent -2/3+(7/3)gamma+2epsilon<0 for small epsilon. Henceforth assume D0 r/A<=1. The source crossing >=2 corners satisfies the same asymptotic bounds by r<=102.

## 3. Near-monotonicity of full parent-side run counts

For any pentagon x=K/(2y)+t^2/(2y). Along either source-to-sink path the sum of all correction terms t^2/(2y) is <=5sqrt(B). To see this, x>t, y>t give K=2xy-t^2>=ty, hence t<=B/y. For high k=0 steps whose outgoing y-t>=sqrt(B),

    t^2/(2y) <= (B/2)t/y^2 <= (B/2) integral_(y-t)^y u^(-2) du.

The intervals are disjoint by strict decrease; their total contribution is <=sqrt(B)/2. At most one k=0 step straddles the threshold, with correction <=t/2<=sqrt(B)/2. Low steps have total t<=sqrt(B), contributing <=sqrt(B)/2. There are at most six corner-crossing steps, each contributing <=sqrt(B)/2, proving the bound.

Order the parent-side portions traversed by one of the paths. Include full sides with no breakpoint as slots of count zero. A side portion's count N_j is the number of single-acute pentagons whose first boundary side is there. Its reciprocal step count M_j equals N_j plus one if the terminal step into the sink is on that side. This counts a pentagon by its acute-entry breakpoint, not by its exit; every nonterminal breakpoint on the directed path is the entry into a pentagon. If the source crosses one parent corner, the first side portion, provided the path continues past that side, is a full side after adding the boundary tail of the source from that corner. If the source crosses none, the initial side portion is partial, and we will not compare its count to the next. All subsequent nonterminal side portions are full, after including the boundary tail of the preceding corner-crossing pentagon.

Consider consecutive parent sides S_j,S_(j+1) along the path where S_j is full and the path reaches the next. If N_j>0, the full side consists of its initial tail of length b_j and the first boundary sides x_i of the N_j pentagons entering on it. The last of these crosses its terminal parent corner; let y_* be that pentagon's outgoing length. If that pentagon crosses two corners, the next side has no entry and the inequality below is trivial. Otherwise all incoming lengths on S_j are >=y_*, and those on S_(j+1) are <=y_*, even if the latter portion is terminal and partial. Also y_*<=sqrt(B).

The initial tail b_j times the path's internal length at its first breakpoint is <=B. If it is a source tail, the two sides are from distinct direction families, so use the product bound above. Otherwise, when the preceding pentagon crossed one or two corners, this is respectively the product bt or at in its side form, also <=K<=B. Thus b_j<=B/y_*.

Put h=A/(2 y_*), so h>=sqrt(B)/4 since B<=2A. On S_j sum the correction bound and use y_i>=y_*:

    n = b_j+sum_i x_i <= (B/A)(N_j+2)h+5sqrt(B)
      <= ((1+D0/A)N_j+24)h.

On the next portion every entering pentagon has x_i>=h, hence N_(j+1) h<=n. Since D0 N_j/A<=D0 r/A<=1, N_(j+1)<=N_j+25. If N_j=0 on a full nonterminal side, that entire side is the middle side b=n of one corner-crossing pentagon (neither the source nor the sink can cover this side and continue the path: the source crosses at most one corner, the sink ends the path). Its outgoing a<=B/(2n). Thus every entering pentagon on the next side has x>=An/B>=n/2, and N_(j+1)<=2. Including a possible terminal step in either case proves the absolute near-monotonicity rule

    M_(j+1) <= M_j+26.

This rule is only applied when the earlier side is full in the stated sense. If a direction is skipped by a k=2 crossing, include a zero-count side; the two comparisons involving it are covered above. No monotonicity from a zero-corner source's partial first side is asserted.

## 4. A six-direction closure lemma

Let d_j, j=0,...,5, be successive unit vectors at 60-degree angles. A nonnegative cyclically unimodal list U_j is one whose proper nonempty superlevel sets are contiguous circular arcs (equivalently, two monotone chains from a peak to a trough). Then

    |sum_j U_j d_j| >= (max U-min U)/2.

Subtract min U and express the weighted vector as a positive sum of vectors sum_(j in I) d_j over nested nonempty proper arcs I, weighted by consecutive level differences. Choose a minimum index absent from all those arcs and unwrap the remaining five indices. A k-element arc vector has magnitude 1,sqrt(3),2,sqrt(3),1 for k=1,...,5, and direction the midpoint of the arc. For nested arcs the two midpoint indices differ by at most half the difference of the lengths, hence at most two index units. Thus all these directions span at most 120 degrees and their projections onto the bisector of that interval are at least 1/2. Their positive coefficients sum to max U-min U. This proves the inequality (constant lists included).

If a closed six-direction list M has |M_j-U_j|<=c0 for a cyclically unimodal U, then |sum U_j d_j|<=6c0, so max M-min M<=14c0. In particular closure forces M to lie within a bounded integer offset of a constant list.

## 5. Counting sites when the source crosses one corner

Start the CCW exterior walk just after the source arc, at the outgoing step direction d_0. The source has zero turn; all other turns are nonnegative and total six. Encode the walk in seven consecutive direction slots L_0,...,L_6 with direction d_(j mod 6), inserting zeros for skipped directions. The first and last slots contain the steps adjacent to the source. Keep them separate at this stage. On the first source-to-sink path the slots are 0,...,ell in increasing order; on the second they are 6,...,h in decreasing order. The sink turn is h-ell=k_sink+1 in {1,2,3}, so all intermediate slots are zero. Within either path, every step between successive slots is a parent-side advance, and the first full-side comparison is allowed by Section 3 (the source crosses a corner). Thus along each path its counts are nonincreasing up to the additive error 26 per transition. Replace each path's counts by their successive running minima. Over at most six transitions each entry changes by <=156. Leave skipped and gap slots zero.

Merge the equal cyclic end directions: M_0=L_0+L_6 and M_j=L_j for j=1,...,5. The corresponding merged list U of corrected counts is cyclically unimodal: from its peak U_0, both paths decrease toward the sink gap (or toward the smaller of the two neighboring terminal counts). Its maximum coordinate error from M is <=312. By closure all M_j lie in [m,m+C_*], where m=min M_j and C_* is an absolute constant.

If m>0 the sorted closed edge list describes a convex hexagonal polygon of area in elementary reciprocal triangles at least 6m^2, by the six-side normal-form formula (a,b,c>=m). The exterior walk is precisely this sorted walk, up to cyclic start and merging, so its signed area equals the number F of bounded elementary triangular faces. By Euler's relation F=2r-C-2<=2r (count each bridge twice in the exterior length C). This bounds m=O(sqrt(r)); if m=0 the same bound is trivial and includes path/degenerate cases. For r<=R, only O(sqrt(R)) aggregate lists occur because the six offsets from m are bounded. The merged list determines the exterior walk up to translation and a finite orientation choice, with no need to specify which parent corner split M_0. The exterior walk determines the site set by the reciprocal theorem. Thus the number of normalized reciprocal site sets arising here is O(sqrt(R)).

## 6. Counting sites when the source crosses no corner

There is now precisely one negative turn, at the source, equal to -1. Start just after it. All other turns are nonnegative and total seven, so use eight slots L_0,...,L_7, with d_6=d_0 and d_7=d_1. As before the paths occupy 0,...,ell and 7,...,h in reverse order, with 1<=h-ell<=3 and intervening zero slots. The initial portions (slots 0 and 7) are on a single parent side and are partial. Apply the near-monotonicity rule ONLY along the remaining slots on each path: 1,...,ell and 6,...,h in reverse order. Replace their counts by running minima, changing each by <=156. Leave the initial partial slots unchanged, and the gap zero.

Aggregate M_0=L_0+L_6, M_1=L_1+L_7, M_j=L_j for j=2,...,5. The corrected aggregate U is cyclically unimodal. In detail the sequence of middle slots 2,3,4,5 decreases along the first path, is zero on the gap, and increases along the second; it is valley-unimodal even if one of these parts is empty. If slot 2 is on the first path, corrected L_1>=L_2, hence U_1>=U_2. If not, the middle starts in its nondecreasing part (or at zero), and adding any nonnegative U_1 at the left still gives a valley sequence. Symmetrically if slot 5 is on the second path then corrected L_6>=L_5, hence U_0>=U_5; otherwise the middle ends in its nonincreasing part and adding any U_0 at the right preserves a valley. Consequently U_1,U_2,U_3,U_4,U_5,U_0 is valley-unimodal, and closing the endpoints makes it cyclically unimodal. Closure again gives all M_j in [m,m+C_*] for an absolute C_* (enlarge the same constant if necessary).

At least one initial partial slot is bounded by an absolute constant. If ell>=2, the rule at slots 1,2 gives L_2<=L_1+26, hence L_1>=m-26 and L_7=M_1-L_1<=C_*+26. If h<=5, apply the rule at slots 6,5 to get L_6>=m-26 and L_0<=C_*+26. At least one condition holds since h-ell<=3. This covers empty paths, skipped directions, and sources/sinks on the same reciprocal site: the proof counts visits to the walk, not simple boundary vertices.

To bound m, rotate the exterior edge list cyclically to

    L_6 d_0, L_7 d_1, L_0 d_0, L_1 d_1, L_2 d_2, ..., L_5 d_5.

Swap the second and third vectors and merge consecutive same-direction vectors. This produces the closed sorted convex list of lengths M_j. The signed area in elementary triangles of a closed lattice walk is the sum of determinants of pairs of successive edge vectors taken in their order (sum over all i<j); cyclic rotation does not change it. Since det(d_0,d_1)=1 in axial coordinates, the adjacent swap increases that area by exactly 2 L_0 L_7. Thus the sorted convex area K_conv satisfies

    K_conv = F+2 L_0 L_7,    F=2r-C-2<=2r.

These identities hold also for repeated vertices and bridge edges (the winding of the exterior walk counts the elementary bounded faces, with bridge traversals canceling). If m>0, K_conv>=6m^2 by the normal form. Since each split length is <=m+C_* and at least one of L_0,L_7 is bounded, F>=6m^2-O(m+1), proving m=O(sqrt(r)); for m=0 trivial.

For r<=R there are O(sqrt(R)) choices of m, O(1) bounded offset lists, and then O(sqrt(R)) choices of the two splits (one is absolutely bounded, the other at most m+C_*). The resulting eight-slot word determines the exterior walk up to translation and finite orientation choice, hence the site set. We obtain O(R) possible reciprocal site sets. The >=2-corner source has uniformly bounded r and only finitely many unit-step graphs, so all Q=1 cases together have O(R) types under the geometric gates B<=2A and D0 r/A<=1.

## 7. Transfer to prime sizes

For n prime in [X,2X), with D<=n^gamma, set D0=ceil((2X)^gamma) (or a fixed positive integer bound for the fixed-defect assertion). Choose arbitrarily small epsilon>0 and put R=O_epsilon(X^(2/3+2gamma/3+epsilon)) as in Section 2; the constants can be fixed uniformly over this interval. Both geometric gates hold eventually. Because gamma<1/14, choose epsilon with 2/3+14gamma/3+epsilon<1. Then

    R*1000(D0+1)^4 < X

for all large X, so the A55 two-modulus compatible-type theorem applies to each of the O(R) site types. Each admits at most O((D0+1)^4) prime sizes in this interval. Multiplying gives

    #eligible primes in [X,2X) = O_epsilon(X^(2/3+14gamma/3+epsilon))
                             = o(X/log X).

Dyadic summation and the prime number theorem give relative density zero. The same proof with D0 fixed has exponent 2/3+epsilon. This proves the theorem.

## Evidence and limits

[OneQuad55.lean](../sims/OneQuad55.lean) passes Lean 4.36.0-rc2 with --error=warning; eleven declarations have only standard axioms (or none). It checks normal area/product identities and bounds, pentagon drop and corner-tail bounds, the minimum convex-area bound, integer count/split inequalities, and the exact eight-slot area identity. Geometry, the monotone-chain estimates, divisor bounds, closure lemma, and the analytic prime-density conclusion are proved in prose above, not fully kernel formalized. This is a new author-level obstruction relative to the repository's previously remaining Q=1 cases, with independent review and external priority not yet established. No original-solution count changes. For Q10.2 the essential remaining cases are Q>=2 strict generic maps and arbitrary nongeneric maps; the theorem does not answer real equiarea existence at Q=1 or rule out all individual large prime sizes.
