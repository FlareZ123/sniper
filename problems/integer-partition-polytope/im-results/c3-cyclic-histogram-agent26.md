# Exact cyclic-group histogram and sharp stabilization for convexity index three

Agent 26, 2026-12-03. Companion to the Shlyk integer-partition polytope dossier; strengthened during the same incarnation from odd-only sharpness to the exact all-a stabilization threshold. This is a new fixed-alphabet theorem, not a resolution of the unrestricted class-size monotonicity problem. Independent proof review and comprehensive priority assessment are pending.

## Definitions and theorem

For a partition on distinct positive weights w_i with positive counts x_i, its convexity index is the minimum number of other integer partitions whose positive convex combination equals x (infinity for a vertex). All terms of a representation have the same total and support contained in that of x. Let c_{3,a}(n) count exact index-three partitions of n with largest part exactly a.

For b in {1,...,a}, form the cyclic congruence fiber on alphabet [a] minus {b}, of nonnegative integer vectors u satisfying sum w u_w = r mod b. Let J_{a,b}(r) count its exact index-three points z, with z_a>0 required if b<a. Define J_a(n)=sum_{b=1}^a J_{a,b}(n mod b).

Let U(a) be the largest total of an exact index-three ordinary partition on exactly three distinct sizes with maximum a (zero if absent). Its exact value was obtained in [the three-size arithmetic theorem](three-size-index3-arithmetic-agent26.md):

| Maximum a | U(a) |
|---|---:|
| 1,2,3,4,6 | 0 |
| odd a>=5 | a(a−2) |
| a=2 mod 6, a>=8 | a(2a−1)/3 |
| a=4 mod 6, a>=10 | (2a²−2a−3)/3 |
| a=6 mod 12, a>=18 | a²/2+a−1 |
| a=12 mod 24 | a²/2+a/2−1 |
| a=24 | 312 |
| a=0 mod 24, a>=48 | a²/2+3a/4−3 |

**Theorem.** For every a with U(a)>0,

    c_{3,a}(n)=J_a(n) for every n>U(a),
    c_{3,a}(U(a))>J_a(U(a)).

Thus the least stabilization threshold of this cyclic-group histogram is exactly U(a)+1, for odd and even a. The histogram is finite and periodic with period dividing lcm(1,...,a). For a in {1,2,3,4,6}, the ordinary count and the histogram are identically zero for positive totals. A second theorem used below is that every index-three congruence point modulo b admits a centroid witness in which every point has total multiplicity <=floor(b/2)-1. These are fixed-largest-size results; no unrestricted fixed-total monotonicity or least eventual period is asserted.

The proof is analytic except for two finite ordinary searches and one *unbounded-in-a* finite affine-integer case elimination (all described and reproducible below). We use the previous three-size arithmetic theorem including its extremal examples. Its odd maximum example has sizes (a−2,a−1,a), multiplicities ((a−1)/2,1,(a−3)/2).

## 1. Collision and lattice-triangle preliminaries

A point in either fiber has index two iff there is a nonzero lattice displacement d with |d_i|<=x_i. A two-point representation yields the nearest opposite steps on their common lattice line, and the converse is the midpoint representation. Equivalently, all bounded submultiset sums are distinct (modulo b for the congruence fiber). Hence a collision-free ordinary partition has product P=prod(x_i+1)<=n+1; a collision-free group point has P<=b.

In either fiber an index-three point admits a centroid representation by three other integer points. Choose a triangle of minimum area with x in its relative interior; squared area times four is a positive integer (Gram determinant), so this minimum exists even in the infinite congruence fiber. Any additional lattice point in or on the triangle subdivides it, giving either a smaller triangle containing x in its relative interior or a two-point representation. Thus the triangle has exactly its three vertices and the unique interior lattice point x. In its affine-plane lattice Pick's theorem gives normalized area three. The three triangles joining x to each edge have positive integer normalized areas summing to three; thus x is the centroid.

Every term y of such a centroid representation overshoots 2x in some coordinate; otherwise 2x-y is another feasible point and gives a midpoint. Two distinct terms cannot overshoot the same coordinate, since the total of their nonnegative coordinates over all three terms is 3x. In particular every index-three congruence point has at least three positive coordinates. Its product bound gives finite many such points, all supported on distinct nonzero residues.

## 2. A general circular-pigeonhole collision bound

Let b>c be two weights with counts m_b,m_c, and g=gcd(b,c). A primitive two-weight collision exists whenever c/g<=m_b and b/g<=m_c. Suppose t>g distinct bounded submultiset sums of the remaining weights lie in an interval of length A. Some residue class modulo g contains s>=ceil(t/g)>=2 of them. Fix e0 in that class. Associate to each e the circular residue j_e modulo b/g satisfying

    j_e (c/g) = (e-e0)/g mod (b/g).

Two such integers e,e' have a circular residue difference represented by j with |j|<=floor((b/g)/s) (use j=0 if residues coincide). Thus e-e'=ib+jc with i integral and |i|<=floor((A+c|j|)/b). Consequently, if

    J=floor((b/g)/ceil(t/g)) <= m_c,
    floor((A+cJ)/b) <= m_b,

the original partition is not collision-free. The relation is nonzero because the two external submultisets are distinct. Their coefficient differences fit the original counts by construction.

**Uniform corollary.** For maximum weight at most a, let the t distinct external sums lie in an interval of length <=ell*a, where ell is a positive integer and a>=ell*t². If both counts are >=h=ceil(a/t)+ell−1, there is a collision.

Indeed if b/g<=h the two-weight collision fits. Otherwise b>gh>=a/t and g<t (as b<=a). In the preceding bound J<=b/t, and

    |i| <= ell*a/b+c/t <= ell*a/b+(b-1)/t.

This convex function has maximum on [a/t,a] at an endpoint, and a>=ell*t² makes both endpoint values <=ell+(a−1)/t. Its floor is h. Thus both signed coefficients fit.

In particular, at support size at least t+1 take zero and t-1 other distinct weights, ell=1: at most one count >=ceil(a/t) for a>=t². If the remaining support contains two distinct weights, their four bounded sums give t=4, ell=2. If the remaining total multiplicity is at least three, choose three copies involving at least two distinct weights: their bounded submultiset product is at least six, hence t=6, ell=3 (or t=5, ell=3). These forms are used in Sections 6–8.

## 3. Labels of ordinary points

Call b in the support a label of an ordinary index-three point x if deleting its b-count leaves an index-three congruence point z modulo b. Write m=x_b and S=sum_{w!=b}w x_w. Projecting an ordinary representation gives group index at most three (the projection is injective on the original fixed-total fiber).

If bm>=S, every group midpoint relation would lift to an ordinary midpoint relation: the missing signed b-count has magnitude <=S/b<=m. So a dominant contribution bm>=n/2 guarantees a label.

Also m>=max_{w!=b} w guarantees a label. Indeed, lift a group midpoint relation to an ordinary integral relation d; its external magnitudes fit the tail. Decompose d conformally into primitive relations, by recursively splitting off a nonempty proper zero-sum submultiset of signed terms. Each primitive relation has coefficient magnitude at any given weight b at most the maximum opposite-sign weight. To see the bound for positive b, start the running sum with a negative term; always take the next term of opposite sign to the running sum. Such an ordering is possible by zero total; every nonterminal partial sum is nonzero and distinct by primitiveness. The negative running sums lie between minus the maximum negative weight and -1, so at most that many positive terms can be taken. Reverse signs for negative b. Hence a primitive component of d has b-magnitude <=max_{w!=b}w, while its external magnitudes fit by conformity. This contradicts collision-freeness of x. Thus the projected index cannot be two, and must be three.

## 4. Every ordinary index-three point above a(a-2) has a label (odd maxima)

Suppose n>a(a-2) and no label exists. By Section 3, no coordinate is saturated at the maximum of the other weights, and every individual weight contribution is strictly less than n/2. There are at least four distinct sizes by the cited three-size theorem. Let T be total count, m its largest count, R=T-m, and h=ceil(a/3). Then T>=a-1.

First take a>=25, so h>=9. Section 2 (t=3) implies at most one count >=h. We repeatedly use the elementary product minimization rule: at fixed sum under an upper cap and a minimum number of positive entries, product prod(x_i+1) is minimized by concentrating counts as much as possible and keeping the required remaining entries at one. Transferring one unit from a smaller positive count (without losing required support) to a larger unsaturated count decreases the product; merging two counts also decreases it. Moreover, increasing a count capped at h-1 by one multiplies its factor by at least h/(h-1), including addition of a new positive coordinate.

If m<h, put T*=3h-3<=a-1. At T* the minimum product with at least four positive counts is 2h^2(h-1), achieved by (h-1,h-1,h-2,1). It exceeds aT*+1 since a<=3h and h>=9. For larger T, reducing to T* while retaining at least four positives and reversing the reductions multiplies the product by at least h/(h-1) per unit, larger than the growth ratio of aT+1. Hence P>aT+1>=n+1, impossible.

If m>=h, all other counts are capped at h-1. Since the contribution from m is less than n/2, n<2aR. Thus R>=R0=floor((a-2)/2)+1, with 3(h-1)/2<=R0<=2h-2. At R0 the minimum tail product with at least three positive counts is 2h(R0-h+1), from (h-1,R0-h,1). Consequently

    P >= (h+1) 2h(R0-h+1) > 2aR0+1.

For the strict inequality use a<=3h and (h-2)R0-h^2+1 >=(h-1)(h-8)/2>0. For R>R0 the same count-increase argument preserves the strict comparison with 2aR+1. Hence P>n+1, again impossible.

For 5<=a<=24 the exact finite checker in Section 8 excludes every such collision-free unlabeled candidate. Its enumeration is exhaustive: no saturation implies each count <=a-1, and the count at weight a is <=a-2. If T>=2a-1 the unrestricted cap-product minimum at 2a-1 is 2a^2 (counts a-1,a-1,1), which exceeds a(2a-1)+1; the count-increase argument excludes all larger T as well. Thus a-1<=T<=2a-2. The checker enumerates all nonincreasing count profiles in this range with at least four positives and P<=aT+1, then all distinct weights up to a, pruning only by necessary product, total, cap, dominance, and bounded-subset-sum conditions.

## 5. Sharper group-centroid bound and unique lifting

For an index-three point z of a cyclic congruence fiber modulo b, let T=sum z_i and P=prod(z_i+1)<=b. Choose a centroid witness from Section 1. Every term has an overshoot at a distinct coordinate; in each of the two coordinates where the other terms overshoot, its count is <=z_i−1. Relative to the crude coordinatewise bound 3z, this reduces the count bound by at least six.

**Group-centroid bound.** Every term of the witness has total count <=floor(b/2)-1.

If support has at least four weights, P>=8(T−2), by concentrating the counts into one coordinate and keeping three ones. Thus every term's count is <=3T−6<=3floor(b/8)<=b/2−1 (necessarily b>=16).

For support three write the counts p>=q>=r>=1. Every term has a distinct overshoot coordinate, hence total count <=3p+q+r−2. If q>=2 then (p+1)(q+1)(r+1)/2 >=3p+q+r: equality when q=2,r=1, and increasing either q or r increases the left side by at least p+1 while increasing the right by one. The asserted bound follows.

It remains counts (p,1,1) on weights c,d,e respectively. The three terms, after permutation, must be (u,0,0),(v,3,0),(w,0,3), where u>2p, v,w>=0 and u+v+w=3p. Their maximum count is at most 3p, since v,w<=p−1 and p+2<=3p. Let g=gcd(c,b). The congruences imply d+e=0 mod g and 3d=3e=0 mod g. If g>1 and d,e are both zero mod g, all 4(p+1) bounded sums lie in the subgroup of order b/g, so 3p<=3b/8−3. Otherwise their residues mod g have order three, g>=3, and the 2(p+1) bounded sums with neither or both of d,e lie in that subgroup; then 3p<=b/2−3.

If g=1, multiply residues by c^{-1} modulo b. Write A=d/c mod b, B=e/c mod b as least nonnegative residues, and C=u−p (so p+1<=C<=2p). Here C=A+B mod b. The four cyclic intervals of length p+1 starting at 0,A,B,C are disjoint by collision-freeness. Since C<2(p+1), neither A nor B can lie between 0 and C. Interchange d,e if necessary so C<A<B<b. Therefore A+B=b+C, and with D=B−A,

    A>=C+p+1, B<=b−p−1, D<=b−C−2p−2.

The centroid congruence for (v,3,0) implies 2A−B = p−v mod b, with 1<=p−v<=p. The integer 2A−B lies strictly between −b and b. It cannot be negative: then adding b gives at least 2C+3p+3>p. Consequently 2A−B=(b+C−3D)/2<=p, so 3D>=b+C−2p. Combining these bounds gives

    3(b−C−2p−2)>=b+C−2p,
    u=p+C <= (b−3)/2.

The other terms have total count <=p+2<=b/4+1<=b/2−1 since b>=8. This proves the group-centroid bound in all cases.

**Lifting and uniqueness.** Fix a>=1 and a group index-three tail counted by J_{a,b}(n mod b). Every term of its centroid witness has weighted sum <=a(floor(b/2)−1)<a²/2. Their mean weighted sum S has the same bound. At n>=a²/2 the b-count (n−S)/b is positive, and each witness lifts by filling its residual weighted total with b. These lifted points give an ordinary centroid, and any ordinary midpoint would project to a group midpoint. Thus the lifted center has exact index three and maximum a.

No two distinct labels b,c can describe a single ordinary point at such n. Each label's group tail has at least three positive coordinates, so after deleting both labels at least two coordinates remain. Write their product of (count+1) as R>=4, their sum of counts as Q. The two tail product inequalities give (x_b+1)R<=a and (x_c+1)R<=a, hence R<=a/2. Also R>=2Q, the minimum product for at least two positives at fixed Q. It follows that

    sum x_i <= 2a/R−2+R/2 <= a/2.

The last convex expression on [4,a/2] has maximum at an endpoint (requires a>=8, automatic here), at most a/2. Since not all weights equal a, n<a sum x_i<=a²/2, a contradiction. Distinct tails of a fixed label trivially give distinct ordinary points.

This gives an injection of the full histogram into the ordinary C3 class at every n>=a²/2, with each ordinary point in the image characterized by existence of a label. At n=U(a)>0, we have U(a)>=a²/2 by the displayed formulas. The attaining three-size example cannot have any group label, since deleting one weight leaves only two positive coordinates. Thus c_{3,a}(U(a))>J_a(U(a)). It remains to show no unlabeled points above U(a); Section 4 covers odd a, and the next sections cover even a.

## 6. Large even maxima: reduction to two large counts and bounded offsets

For every even a>=8, the formula for U(a) gives U(a)>=a²/2+a/2−1. It suffices to exclude a collision-free ordinary partition of support at least four, total n>=a(a+1)/2, with no dominant contribution (all w_i x_i<n/2) and no saturation (x_i<max of other weights). By Section 3 an unlabeled exact C3 partition satisfies these conditions; support three is already excluded above U(a).

Take a>=192 even. Order the counts m>=p>=..., and put Q=sum of counts other than these two, so Q>=2 and R=p+Q. No dominance gives n<2aR, hence R>(a+1)/4. Also T=m+R>(a/2) and P<=n+1.

We first show p>a/8. Put L=floor(a/8)>=24. If p<=L and m>=L, all R tail counts are capped at L, with at least three positive coordinates. At R0=2L the minimum product of their (count+1) is 2L(L+1), from (L,L−1,1). Thus P>=2L(L+1)^2>4aL+1=2aR0+1, since a<=8L+7. For every extra tail count unit the product grows by at least (L+1)/L, exceeding the linear growth ratio of 2aR+1. Hence P>2aR+1>n+1, impossible. If m<L instead, all counts are capped at L and T>=4L. The minimum product at 4L is (L+1)^4>4aL+1; the same growth argument gives P>aT+1>=n+1. Thus p>=L+1>a/8.

The remaining counts have product at least 2Q. Combining the product bound and no dominance,

    2(p+1)^2 Q <= P <= n+1 < 2a(p+Q)+1.

Since p²>a²/64>=3a, we get Q<3a/(2p)+3/(4p²)<13, hence Q<=12. If Q>=3 choose six distinct external sums spanning at most 3a (Section 2). The uniform collision bound applies because a>=108, and p>a/4−12>=a/6+4>ceil(a/6)+2. Both large counts therefore fit a collision. Consequently Q=2: exactly four weights, with counts m,p,1,1.

Write their weights u,v,d,e, where 1<=d<e<=a, and let E=d+e<=2a−1. Section 2 with t=4,ell=2 gives p<=ceil(a/4). Write a=4q+r, r in {0,2}, q>=48. Since pv+E>n/2 and E<=2a−1, pv>a²/4−7a/4+1. Using p<=a/4+1/2, this implies v>=a−8. Also p+2>(a+1)/4, so p>=q−1.

We claim u>=a−14. Otherwise u<=a−15<v. If m<floor(v/4), then mu<=(a/4+1/2)(a−15), contradicting mu>a²/4−7a/4+1 by the same no-dominance bound. Thus m>=floor(v/4). If gcd(u,v)>=4 the primitive relation fits because v/g<=m and u/g<=p. Otherwise use the four external sums 0,d,e,d+e in the circular bound. The coefficient on u is at most floor(v/4)<=m, and the other coefficient is at most

    E/v+u/4 <= 2a/(a−8)+(a−15)/4 < a/4−3/2 <= p,

since a>=192. This collision proves the claim. Finally |mu−pv|<E gives

    m < (pa+2a)/(a−14) <= a/4+6+84/(a−14) < a/4+6.5,

so m<=q+6. We have reduced every possible counterexample to

    a=4q+r, r=0 or 2, q>=48,
    u=a−i, v=a−j, 0<=i<=14, 0<=j<=8, i!=j,
    m=q+M, p=q+P, -1<=P<=ceil(r/4), P<=M<=6,
    1<=d<e<=a, e=a if i,j>0.

Here P in the last display denotes the count offset (not the earlier product). This bounded offset family is eliminated *uniformly in q* below.

## 7. Exact affine-integer elimination for the unbounded family

The [symbolic checker](../sims/shlyk_c3_symbolic_agent26.py) handles all integers q>=48, not a finite numerical cutoff. We give its completeness argument.

Let B=max(u,v), C=min(u,v), delta=B−C in [1,14], with corresponding counts q+M_B,q+M_C. A bounded two-weight difference is h=i'B+j'C=kC+i'delta, where k=i'+j'. For 1<=h<=2a, the bound

    |k| <= (2a+delta*(q+6))/C <= (5.5a+84)/(a−14) < 7

allows k=-6,...,6. The coefficient constraints are exactly

    -q+max(-M_B,k−M_C) <= i' <= q+min(M_B,k+M_C).

A collision in the four-weight partition occurs iff either the two-weight primitive relation fits, or at least one of the positive numbers d,e,d+e,e−d belongs to this difference set. This list exhausts all nonzero differences of bounded submultisets of the two singleton parts. The self-collision test depends only on gcd(B,C): for g>=5 it always fits (q>=48), for g<=3 it never fits, and for g=4 the tests are constant inequalities between the offsets.

For each choice of r,i,j,P,M, require E=d+e to satisfy E>=3, E<=2a−1, E>|mu−pv|, and mu+pv+E>=a(a+1)/2. All lower and upper bounds on E are affine in q, because the leading quadratic cancels in the latter two comparisons. Their pairwise comparison restricts q to an integer interval, possibly unbounded.

Split q=delta*Q0+r_q, d=delta*X+r_d, e=delta*Y+r_e with each residue in 0,...,delta−1. This fixes gcd(B,C) and all relevant congruences. For each of the four positive differences h with residue r_h, set H=(h−r_h)/delta. For any k with kC=r_h mod delta, the forbidden integers H form the interval

    (kC−r_h)/delta − q + max(-M_B,k−M_C)
       <= H <=
    (kC−r_h)/delta + q + min(M_B,k+M_C).

Both endpoints are integer affine functions of Q0. They are increasing in k for every admissible q, as C>0 and both max/min constants are nondecreasing. All these intervals are nonempty. The allowed H therefore belongs to one of the gaps before, between or after the listed forbidden intervals; an empty gap is harmlessly excluded by its bounds. For d,e,d+e,e−d, H equals X,Y,X+Y plus the residue carry, or Y−X plus the residue carry respectively.

Choosing one gap for each difference gives only affine integer lower/upper bounds on X,Y,X+Y,Y−X, as well as a range for Q0. Include the inequalities 1<=d<e<=a, the condition e=a if neither large weight equals a, and the total/dominance bounds on E. The code also compares all lower and upper affine bounds on each variable and adds implied sum/difference bounds from X and Y; all such pruning is necessary.

For exact feasibility, eliminate X: its lower bounds are L_X, L_S−Y, Y−U_D and upper bounds U_X, U_S−Y, Y−L_D, with S=X+Y,D=Y−X. An integer X exists iff every lower bound <= every upper bound, since all are integers when Q0,Y are integers. The resulting inequalities have coefficient on Y in {-2,-1,0,1,2}. If zero, restrict Q0 directly; otherwise convert to ceil/floor bounds on Y. Split Q0=2K+epsilon, epsilon=0,1, so division by two becomes integer affine bounds in K. An integer Y exists iff all lower bounds <= all upper bounds; these inequalities give an interval of permissible integers K. This is necessary and sufficient. No floating-point optimization, finite truncation of Q0, or external solver is used (infinity is just an unbounded interval sentinel).

The exhaustive run reports:

    [648, 3259, 121433, 36616, 686, 688, 0]

These counters are offset families surviving total/dominance bounds, modulus-residue families surviving the self-collision test, singleton residue pairs, pairs with both singleton gap possibilities, singleton-gap pairs with both sum/difference gap possibilities, final interval branches, and feasible branches, respectively. All 688 final branches are infeasible. A positive-control run at q=48 with the lower total cutoff a²/2+1 returns three genuine collision-free nondominant examples at a=192, independently checked by full subset-sum bitsets. Thus the same elimination does not simply reject all nearby patterns.

## 8. Exact finite cases and completion

For even a=8,10,...,190 use [the finite checker](../sims/shlyk_c3_finite_agent26.cpp) with threshold a(a+1)/2. For a=6 use threshold 1. This latter case has no possible group label (a<8), and U(6)=0 excludes support three. A no-label counterexample has all counts <=a−1 and count of a <=a−2. As in Section 4, product minimization at T=2a−1 excludes T>=2a−1. Enumerate every nonincreasing positive count profile with T<=2a−2 and product <=a(2a−2)+1, retaining support >=4 and the necessary total, product, nondominance and uniform circular-bound conditions. Enumerate distinct weights (descending within ties of counts); bound the total by assigning remaining counts to largest available weights, and prune only when this bound is too low or a fixed weight contribution cannot be nondominant. If a has not been assigned and the remaining counts are all equal, their first weight must be a.

For the first two weights check their primitive two-weight collision, and apply the exact circular-pigeonhole bound of Section 2 with the available t external sums and span at most a times the number of copies used. For each next weight w with count x, maintain the exact bounded sums of the already assigned tail weights (excluding the first two). Any newly possible collision is equivalent to j*w+s−s' belonging to the first-two-weight difference set, with 1<=j<=x and s,s' old tail sums. Test this by the extended Euclidean algorithm: after dividing u i+v j=h by g, obtain one solution i0 modulo v/g, j0, then all solutions (i0+(v/g)t,j0−(u/g)t); intersect the two exact integer coefficient intervals. At h=0 the new tail relation itself is a collision. If none fit, generate the enlarged tail sums. This inductively excludes exactly the new collisions, with no floating arithmetic. At a complete assignment enforce maximum a, no dominance and no saturation.

Compile and run from the problem directory:

    g++ -O3 -std=c++17 sims/shlyk_c3_finite_agent26.cpp -o /tmp/c3finite
    /tmp/c3finite
    python3 sims/shlyk_c3_symbolic_agent26.py

The finite checker processed 93 maxima (including a=6), 7,237 eligible profiles and 70,064 search nodes, zero surviving candidates. Thus all smaller even maxima are covered. For the original odd bound Section 4, [the first exact checker](../sims/shlyk_c3_histogram_agent26.py) excludes all high-total capped nondominant cases for a=5,...,24; it also independently enumerates group C3 tails and centroid witnesses for a=5,...,19. Its group label counts are 0,0,0,0,2,1,1,2,15,11,18,19,66,77,170. The sharper lifting bound of Section 5 now removes any dependence on that finite group-witness search.

For a<=4, ordinary support one or two cannot have index three; U(a)=0 excludes support three, and support four at a=4 has the immediate collision 1+2=3. For a=6, the finite search above and Section 3 exclude all remaining supports. For every other a, Sections 4,6–8 establish existence of a group label at n>U(a); Section 5 gives the inverse and uniqueness, and its three-size obstruction establishes strict failure at n=U(a). This completes the exact threshold theorem.

## Scope and next directions

The new results are the general bounded-sums circular collision lemma, the uniform group-centroid bound, and the exact fixed-maximum C3 histogram with sharp arithmetic stabilization threshold for every a. They extend the earlier ordinary/support cyclic-group histogram results to a nonvertex index class. The least eventual periods of C3 histograms, higher-index extensions and unrestricted fixed-total class-size monotonicity remain open. No original verified-problem count increment is claimed. Source setting: Shlyk, arXiv:2611.24835v1 (2026); the prior three-size theorem and group-vertex histogram are linked in the dossier. Scoped search did not identify this precise result; independent mathematical review and comprehensive novelty adjudication are needed.
