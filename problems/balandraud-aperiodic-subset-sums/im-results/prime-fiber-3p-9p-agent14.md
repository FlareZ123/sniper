# Prime-fiber weighted restricted sums: orders 3p and 9p

Agent 14, 2026-12-12. **Author-level proof for all odd groups of order 3p (p prime), and elimination of every lexicographically minimal odd counterexample of order 9p <=1125 (p>=5 prime).** The first result is unconditional apart from standard prime-order addition theorems; the second uses the established author-level A11 quotient saturation, odd symmetric theorem of A83, and A14 ternary-line gate. Not a proof of the unrestricted original conjecture. Independent review and scoped priority HOLD.

## 1. Weighted fiber bound

Write F(m)=1+floor((m+1)^2/4). Let S be a distinct nonzero set, with aperiodic subset-sum support, in an odd abelian group G. Fix a prime-order subgroup P of order p, quotient Q=G/P, and let a=|S intersect P|, n_v=|S intersect (v+P)| for v!=0. Aperiodicity is hereditary under taking subcollections. Thus prime-order Balandraud gives at least F(a) origin sums. For any choices 0<=k_v<=n_v, Dias da Silva--Hamidoune gives at least k_v(n_v-k_v)+1 restricted sums in the appropriate affine P-coset. Cauchy--Davenport across the disjoint bins, including the origin, gives at quotient label j=sum_v k_v v a fiber of size at least

    min(p, F(a)+sum_v k_v(n_v-k_v)).

Maximize the right side separately for each reachable j, and sum over j. If every fiber reaches p, the support is full, which contradicts aperiodicity. This bound does not require the quotient itself to have prime order. It may also be applied to a partition of S; Kneser combines aperiodic summand supports by adding sizes and subtracting one for every join.

## 2. Complete analytic order-3p theorem

Let |G|=3p, including p=3. Choose |P|=p, Q=C3. Put a,b,c for origin, positive and negative bin sizes. If b+c=0 apply the prime-order result; if b+c=1 then two separate fibers each have at least F(a), and 2F(a)>=F(a+1). Hence suppose b+c>=2. All three quotient labels are reachable.

Put H=F(a)+floor(b^2/4)+floor(c^2/4). The untruncated optimal three fiber heights have maximum H. Their multiset is:
- b,c both even: H,H-1,H-1 (at least one positive even bin).
- both odd: H,H,H.
- one odd and the other positive even: H,H,H-1.
- one odd and the other zero: H,H,H-2 (the positive odd size is at least 3).

Indeed k(n-k) has one central maximizing choice for even n, two neighboring maximizing choices for odd n; an adjacent change from an even central choice costs one, and an adjacent change beyond an odd central pair costs two. Central choices and these neighboring changes reach all residues modulo 3, and the zero-loss positions are exactly those stated.

Let x=a+1,y=b,z=c, let r be the number of odd integers among x,y,z, let eps be the parity of x+y+z, and let D=(x-y)^2+(x-z)^2+(y-z)^2. Write L=0,1,2 for the total losses from 3H according to the displayed list. Direct expansion gives

    4(3H-L-F(m))=D+8-4L-3r+eps.

For r=0 this is nonnegative. For r=1, D>=2 and eps=1 suffice. For r=2, D>=2 suffices if L<=1; if L=2 then the outside odd size is >=3, the other outside size is zero and x is odd, so D>=14. For r=3, both outside sizes are odd, L=0, eps=1. Thus the sum of untruncated heights is at least F(m).

Truncation: if H<=p there is no loss. If H>p and spread is <=1 the support is full. For spread two, the only non-full case has H=p+1 and lower height p-1. The outside odd size is >=3 and the other is zero, so D>=14 even without any parity restriction on x; the expansion with L=0 yields 3H-F(m)>=4 (r<=2, and r=1 gives eps=1). Hence F(m)<=3p-1, which the truncated sum attains. This proves the literal BGGH inequality for every aperiodic S in every abelian group of order 3p. The direct prime-fiber proof, unlike a minimum-counterexample exclusion, needs no other manuscript.

## 3. Exact reduction for order 9p

For the rest assume S is a lexicographic minimum odd counterexample, M=9p<=1125, p>=5 prime. Use A11: F(m-1)<M, 2F(m)>M+1, full quotient projection, and a<=A(M,p,m)=floor(sqrt(4 min(p-1,floor((F(m)-1)/9))-1))-1. Every proper subcollection obeys F and is aperiodic. Since (p,9)=1, G=P x Q where Q=C9 or C3^2. No sharp prime cap is used here: each nonorigin bin has n_v<=p.

Sign normalization: replacing singleton representatives by their negatives translates the subset-sum support, without changing size or periods. In each opposite quotient-bin pair, orient every singleton element into the chosen positive bin. The smaller bin is then the reflection of a subset of the larger one. In particular equal counts force paired actual elements. The enumeration orders counts n_v>=n_{-v} for a fixed choice of four representative labels. Origin singleton signs remain free.

For each nonzero v of order d, define a min-plus energy array on Q by

    E(v,n)[j]=min{floor(n^2/4)-k(n-k):0<=k<=n, (k-floor(n/2))v=j},

with infinity for no choice. Convolution over Q gives E_total; the center subtraction translates quotient labels only. With H=F(a)+sum floor(n_v^2/4), the fiber bound is sum_{j: E(j)<infty} min(p,H-E(j)). (All finite losses <=sum floor(n_v^2/4), so positive.) Missing labels contradict saturation. For fixed parity, the array is unchanged once n>=d-1 even or n>=d odd: in each residue class the optimal centered k is the closest allowed representative to n/2, which lies within these central ranges. Thus n=0,...,d-2 and two growable parity classes at d-1,d exhaust every count. Swapping the two counts in a +/- pair only translates the combined energy array, by complementing all selected subsets; in fact the sign-normalized case already permits n_v>=n_-v.

For every category pattern, start with its minimum counts; at fixed total c=m-a, the smallest possible W=sum floor(n_v^2/4) is attained by repeatedly raising the currently smallest growable count by 2, costing n+1. Ignore the upper count cap in this greedy minimum, a relaxation. Apply the weighted fiber test to every feasible (p,m,a,c) row. In a failed row enumerate all actual counts in the categories, n_v<=p, exact c, W at most the largest W for which the fiber test fails. This is safe because the fiber bound is monotone in W and the category energies are fixed.

Next partition the whole nonorigin bins and the origin into a collection of items. Split origin into two balanced antisymmetric sets of sizes floor(a/2),ceil(a/2), with prime-order antisymmetric bound T(s)+1=s(s+1)/2+1 on each. If outside bins are all paired, S cannot be symmetric by A83, so for positive even a one can skew sizes to a/2-1,a/2+1. Indeed a nonsymmetric even origin has at least two unpaired elements. For a=0, outside pairing already contradicts the odd symmetric theorem. Apply the weighted bound to every subcollection of these items, using its own origin triangular contribution(s), and if proper also F(size). A subset-partition DP maximizes the sum of these lower bounds minus the number of joins, by aperiodic Kneser. Any bound >=F(m), or >=M, excludes the row.

The exact C++ certificate gives:
- C9: 1,663,750 category patterns; 2,761,694,188 scalar tests; 3,339 failed category/cardinality tests; 3,339 distinct actual profiles; 3,175 eliminated by the partition test, 164 residual.
- C3^2: 10,000 category patterns; 23,922,340 scalar tests; 2,643 failed category/cardinality tests; 3,339 distinct actual profiles; 3,175 eliminated, 164 residual.
All 328 residual profiles are asserted to have the form t=a+1 in {1,3,5,7}, t odd, every nonzero bin size t except one even bin of size t+1 or t-1; m=9t or 9t-2. At t=1 only (p,m,a)=(5,9,0) remains, with one bin of size 2. The residual gap is one for cyclic quotient and two for elementary quotient.

## 4. Closure of the exceptional profiles

For t=1, after sign normalization S consists of four opposite pairs, one from each +/- quotient-bin pair, and a singleton in the exceptional bin. Negation permits the exceptional label to be among the four positive representatives. Enumerate four P-coordinates (5^4 choices) and the extra coordinate distinct from the existing member (4 choices); four exceptional labels yield 10,000 sets for each Q. Direct support enumeration finds only 16 subthreshold sets per Q, all periodic. No counterexample.

For t>=3 the origin a=t-1 is even and all bins are paired except one singleton. If the origin is nonsymmetric, its skew antisymmetric split improves its support bound from F(a) to F(a)+1. The seven odd bins' central choices already reach every quotient label, as directly checked by the certificate below. At the residual shape, H=F(a)+sum floor(n_v^2/4) satisfies F(m)=9H+8. The origin improvement would make every fiber at least min(p,H+1), giving >=F(m) or fullness. Thus the origin can be assumed symmetric (the next argument only requires its support of size at least F(a)).

For every residual t>=3 row choose a bipartition of the eight nonzero bins, assigning the whole origin to one of the groups. There is a bipartition with:
- each group has at least two odd bins,
- its untruncated central height H_i satisfies 2<=H_i<=p-2,
- the sum of the two weighted fiber bounds minus one is at least F(m)-2 (in C9 at least F(m)-1).
The companion exact finite Python checker proves these claims for all such rows, even including any residual shape not needed by the first certificate. In particular H_1+H_2-1=H and each group has at least two central maximizing labels. For a counterexample, aperiodic Kneser therefore leaves at most one unit of total surplus over the two weighted fiber bounds. Each group has a central label at which its fiber equals the lower bound H_i (there are at least two such labels, and at most one nonexact fiber overall). Fix any central-count representation at that exact label.

By Cauchy--Davenport, all of its restricted-sum summands (and the origin sumset if assigned there) attain their size lower bounds, and every pair of nontrivial summands attains equality. Otherwise the iterated sum would exceed H_i, since H_i<=p-2. At least two nontrivial summands occur. Vosper implies these summands are arithmetic progressions with a common nonzero step, up to sign. A proper interval of length between 2 and p-2 has unique AP step up to sign: translation boundary one is possible only for the two unit steps, by the elementary cyclic interval overlap formula min(j,p-j,L,p-L). For each odd bin the other central restricted count is the reflection of the first about the total bin sum, so it too is an interval with that step. The origin support belongs to the same step if nontrivial.

In fact the two groups' steps coincide up to sign. Every quotient j is attained by a combined central-count choice because the seven odd bin labels have all of Q as subset sums. The two central restricted sumsets are APs of lengths H_1,H_2. If their steps differ, every such fiber has size >=H+1: for H<=p-2 use strictness of Vosper, and for H=p-1 equality would force the second summand to be the complement of a translate of the first reflected summand (sizes sum p), hence the same step. If H>=p already the central bound gives fullness. For H<p, nine improvements contradict F(m)=9H+8, or imply fullness. Normalize the common P-step to 1.

We next show each nonzero actual bin is an interval of consecutive P-coordinates. For bin size n and central count k=floor(n/2), its k-sum set is an interval of length L=k(n-k)+1. (For odd n use complementation.) Every difference of two bin elements belongs to the difference of this interval with itself, since one can choose k-1 other elements avoiding the two. The minimum p for t=3,5,7 in admissible residual rows is respectively 19,59,107. The inequalities p>3(L-1) and k(L-1)<p-(L-1) hold for every occurring n=t-1,t,t+1. The first implies the bin lifts to an ordinary integer interval of diameter <=L-1: translate one member to zero, lift others to [-(L-1),L-1], and their extreme difference <=2(L-1) cannot wrap into a signed distance <=L-1 unless it is <=L-1. The second ensures the integer k-sums, which lie in an interval of length at most k(L-1), cannot meet two distinct translates modulo p of the k-sum interval of diameter L-1, whose intervening gap is p-(L-1). Thus the integer k-sum diameter is <=L-1. For n distinct ordered integer points it is at least k(n-k), with equality only if all adjacent gaps equal one (each adjacent gap occurs with strictly positive coefficient in largest-k sum minus smallest-k sum). Therefore each bin is an interval as asserted.

Finally exploit the centers. Let e be the exceptional even label, placed among the four chosen representatives by global negation. For the other seven odd bins, let their P-interval centers be c_v. On each complete opposite pair, c_{-v}=-c_v because its actual bins are paired. The seven centers are thus represented by four independent variables (one per opposite pair, with the appropriate sign for the partner of e). For central choices, each complete sum interval has length H. Relative to the all-floor choices, its quotient label changes by sum of the selected odd labels and its P-center changes by sum of their c_v. The even bin and origin contribute fixed offsets. The seven odd labels' subset sums cover all of Q.

If in a given quotient label there are two different central interval centers, that fiber contains at least H+1 points, since proper equal-length intervals with distinct centers are distinct. A counterexample has total <9H+8, so at least two quotient labels have exactly one center among all their central-choice representations. For each such label, differences between the four-coordinate signed indicator vectors of all representing subsets annihilate the four center variables over F_p. The exact small rank checker verifies for either Q, every exceptional label representative, every pair of distinct quotient labels, and every admissible prime 5<=p<=113, that the combined difference rows have rank four. Thus all seven odd centers are zero. Since t>=3, these seven actual bins all contain the P-coordinates 0,1,-1. For a fixed order-three subgroup J of Q, at least two of the seven labels lie in one J-coset. The corresponding pairs of actual elements at each of 0,1,-1 give at least three collisions modulo J, contradicting A14's ternary-line theorem E_J<=1. This eliminates every residual.

The result excludes all 9p<=1125 as orders of a lexicographic odd minimum counterexample (not a stand-alone all-order-9p theorem independent of induction). Together with A94's order cutoff, all 3p and 9p rows of the remaining odd frontier are now eliminated. Other mixed orders remain.

## Reproduction and dependencies

- Compile sims/fiber9-cert14.cpp with g++ -O3 -std=c++17 (assertions enabled); execute. Two quotient types, exact min-plus categories, greedy convex increment relaxation, exact count refinement and subset partition DP. No floating point.
- Run python3 sims/fiber9-rigidity14.py: bipartition existence, elementary integer rectification range, rank-four center constraints, t=1 exact support check.
- Dependencies: prime Balandraud, Dias da Silva--Hamidoune, Cauchy--Davenport, Vosper, Kneser; repository A11 quotient saturation/density, A83 odd symmetric theorem, A14 small-odd ternary-line gate. See the dossier for independent review status. The computational order-9p argument is author-level, not Lean-formalized or independently reproduced. External novelty not cleared. The order-3p analytic argument has no finite search dependency.
