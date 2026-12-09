# Complete exclusion of two dense anchors at the three-clique threshold

Agent27, 2026-12-04; issue #2092. This strengthens the earlier [combined-hole obstruction](two-dense-anchor-obstruction-agent27.md), whose residue reduction is retained. Partial theorem toward Desai–Wang P4.2; independent review and scoped priority pending, no original-problem count increment.

**Theorem 1 (same-lattice dense-anchor separation).** Let t>=11 and let A,C be disjoint t-element sets of integers. Define d=gcd(A-A)>0, ell=(max A-min A)/d and e=ell-t+1. If C is contained in the vertex lattice min A+dZ and |R(A)|>=2t-3+e, where R denotes distinct-member pair sums, then

    |R(A) union R(C)| >= 3t-4.

No density hypothesis on C. The threshold t>=11 is sharp for this two-set assertion: at t=10 the dense set A={0,1,3,4,7,10,13,14,16,17} and C={-1,2,5,6,8,9,11,12,15,18} have union palette size 25, with |R(A)|=25, ell=17, e=8.

**Theorem 2.** For t>=11 any three disjoint t-cliques using at most 3t-5 colors have at most one dense clique. In fact if A is dense with e>=1, the other two cliques are contained in the opposite half-step residue class min A+d/2+dZ. This replaces the earlier two-dense combined-hole threshold by complete exclusion.

Proof of Theorem 2 from Theorem 1: the earlier note, Sections 1–2, shows that two dense cliques have identical step d and opposite residues, with the third clique in one of these two vertex lattices (using the accepted C5(9)=2 and trimming only for the ratio-two even case). This contradicts Theorem 1. For the further assertion, normalize min A=0 and d=1. At most t-2-e<=t-3 palette colors are nonintegral. Group the labels of each other clique by unordered residue pairs {u,-u} mod 1. Cross-sums from two distinct groups are all nonintegral and give at least t-1 colors by the elementary ordinary sumset bound. Thus only one group occurs. If it is non-self-complementary, its within-residue sums are nonintegral. For odd t its larger fiber gives at least t-2 colors, impossible; for even t the only possible fiber sizes are m=m=t/2, each giving the same minimal t-3 restricted palette, so AP rigidity and uniqueness imply the two fibers are identical, impossible. Hence each clique is integral or strictly half-integral. Theorem 1 excludes the integral choice.

## 1. Exterior charge: the entire remaining problem is a binary interval partition

Normalize A to an integer set with minimum 0 and step 1, so C is integral. Suppose P=R(A) union R(C) has at most 3t-5 colors. Since A is dense, e<=t-2. Write k=t-e>=2, N=2t-k, so A is contained in [0,N-1] and both endpoints belong to A. Let l,r count C labels strictly left and right of this interval. At least k labels of C are outside (there are e holes), so l+r>=k. Every left-left pair sum is <=-3 and every right-right pair sum >=2N+1. Their palettes are disjoint from R(A) and one another. The elementary restricted sumset lower bound gives

    (2l-3)_+ + (2r-3)_+ <= |P minus R(A)| <= k-2.

If l=0 or r=0, the left side is >=2k-3>k-2. If l,r>=1, the left side is >=l+r-2, with equality only if l,r in {1,2}. Hence l+r=k, k in {2,3,4}, and l,r each 1 or 2. All inequalities are equalities: C fills every hole of A in [0,N-1], |R(A)|=3t-k-3, |P|=3t-5, and P minus R(A) consists precisely of the k-2 same-side exterior pair sums. Every other pair sum of C belongs to R(A): inner-inner and mixed pairs lie strictly above the left exterior pair (when it exists) and below the right exterior pair (when it exists).

Let c be the smallest inner C vertex, x the smallest exterior left vertex, and a2 the second A vertex. From x+c in R(A) we have c>=a2-x>=a2+l. If a2>1 then 1 belongs to C, contradiction. Thus a2=1 and the first l+1 positions belong to A. Reflection gives the last r+1 positions in A. Let a,b be the lengths of the initial and terminal runs of A; a>=l+1, b>=r+1.

The sets A and C_in partition [0,N-1]. Exactly m=t-k positions belong to C_in, and exactly m colors of [1,2N-3] are missing from R(A). For each missing color z every distinct pair of positions with sum z is bichromatic: neither same-color sum is possible, since R(C_in) is contained in R(A).

## 2. Missing sums charge runs, not arbitrary positions

Call the positive lengths of the consecutive C_in runs m1,...,mq. Consider a missing sum z in [1,N-1]. Sums 1,...,2a-3 already occur in the initial A interval. The only possible early exceptions z=2a-2,2a-1,2a force m1>=a-1,a,a+1 respectively, by reflection of the initial A positions (omitting the central fixed point). Thus the first run contributes at most

    F_a(m1)=min(3,max(0,m1-a+2)).

For z>=2a+1, reflecting positions 0,...,a-1 and a forces positions z-a+1,...,z to be C_in and position z-a to be A. Hence z is the a-th position of a C_in run, not the first one, at most one missing sum per subsequent run of length at least a.

Apply the same argument to the reflected word for the upper half (its actual reflected range is [1,N-2], harmlessly enlarged to [1,N-1]). The total missing count m is bounded by the sum of endpoint capacities

    E1 = F_a(m1) + 1_(m1>=b),
    Eq = F_b(mq) + 1_(mq>=a),

and the interior capacities E_i=1_(m_i>=a)+1_(m_i>=b). If q=1, total capacity <=6 contradicts m>=7, so the endpoints are distinct.

* If a,b>=3, both endpoint capacities are at most their run lengths, with equality only at lengths <=4; interior capacities are strictly less than their lengths. Equality m<=sum E_i<=sum m_i=m forces q=2 and m<=8.
* If a>=2,b>=3, the same inequalities with possible one-unit surplus at the first endpoint hold: E1<=m1+1, equality in this bound only for a=2,b=3,m1=3. Eq<=mq, equality only at length <=4 and deficit at most one only at length <=5. Every interior run has deficit at least one, and a run of deficit one has length <=3. If there is no surplus, q=2 and m<=8. With a surplus, there is at most one interior run; with one its length <=3 and mq<=4, giving m<=10, and without one mq<=5. Reflect if the larger endpoint is on the other side.

For k=4 we have a,b>=3, so only t<=12 survives. For k=3 one of a,b is >=3, so only t<=13 survives. For k=2, all t>=13 force a=b=2. The remaining small profiles are precisely t=11,12 for k=2,4, and t=11,12,13 for k=3.

## 3. Large k=2 case: exterior endpoints force an impossible word

Assume k=2, a=b=2. Both exterior vertices are forced: c=2 and x+c in R(A) imply x>=-1, so x=-1. By reflection the right exterior vertex is N. The full A,C partition of [-1,N] has 2t positions; shift them to [0,L-1], L=2t. Positions 0 and L-1 are C, positions 1,2 and L-3,L-2 are A. The m=t-2 interior missing colors are now in [3,2L-5]. Every distinct reflection pair for any of these missing sums is bichromatic in the full partition (here P=R(A)).

A lower missing color z in [3,L-2] cannot be 3 (positions 1,2 are A). The possible exception z=4 requires positions 3=C and 4=A, i.e. a first interior singleton C run. If z>=5, reflection of 0,1,2 forces positions z=A, z-1,z-2=C, so it corresponds to the first A position after an interior C run of length at least 2. At most one such lower missing sum per run. Reflection of the full partition gives the symmetric upper count. The central sum L-1 is present (both exterior endpoints are C).

Thus any interior C run of length >=2 contributes at most 2 missing colors, an internal singleton contributes zero, and each first/last interior singleton contributes at most one. Since the total missing count equals the total length m, equality forces all interior C runs to have length 2 except possibly singleton first or last ones, and every length-2 run realizes both missing colors. For such a run starting at position u, the lower missing sum is u+2, and the upper missing sum is its reflection counterpart. The prefix ending at u+2 is anti-palindromic apart from a possible fixed center, so if E_u is the excess of A over C in positions 0,...,u-1, then E_u-1 is in {-1,0,1}; in particular 0<=E_u<=2.

Suppose the first interior C run is a singleton. Positions 0,...,4 are C,A,A,C,A. For every length-2 run starting u>=7, reflection in u+2 maps positions 3,4 to u-1,u-2, distinct and nonfixed, forcing A at u-1 and C at u-2. Thus the preceding A gap is exactly one. There are at least four length-2 runs (m>=9 and at most two singleton exceptions); the first starts at >=5, and every subsequent one at >=8. Between consecutive length-2 runs the preceding A gap is one, with no intermediate C run, so E decreases by one. Three successive decreases contradict 0<=E<=2. By reflection neither endpoint interior run is a singleton.

All interior C runs are therefore length 2, the first starts at position 3, and positions 3,4 are C, position 5 A. For any length-2 run starting u>=9, reflection in u+2 forces positions u-1,u-2 to be A and u-3 C, so its preceding A gap is two. For consecutive starts u<v, either v>=9 or the reflected start L-2-u>=9 (otherwise v<=8 and u>=L-10>=12). The reflected argument forces the following gap of u to be two in the latter case. Hence every intervening A run has length two.

The only full word is C AA CC AA CC ... AA C. In original coordinates A consists of residues 0,1 modulo 4 within [0,N-1], and does not contain 2. Its restricted palette does not contain 2, but the exterior vertex -1 and the inner C vertex 3 sum to 2. This contradicts R(C) contained in R(A). No appeal to a hypothetical third clique is needed.

## 4. Seven residual finite profiles, exact and unbounded-label complete

The [checker](../sims/two_dense_full_agent27.cpp), Git blob 7b31e6d3d213a53055f026784ed346f9f6689095, enumerates all t-subsets A of [0,N-1] with the required first l+1 and last r+1 positions, retaining |R(A)|=3t-k-3 and R(C_in) contained in R(A). All exterior left candidates lie in [1-min C_in,-1], all right candidates in [N,2N-3-max C_in], because every mixed sum belongs to R(A). Thus there is no arbitrary numerical cutoff. Retain the candidates whose every sum with C_in belongs to R(A), choose l and r distinct candidates, and check every left-right sum belongs to R(A). Reflection allows l=1,r=2 for k=3. Exact 64-bit restricted-pair masks, maximum N=23, all shifts safe. Local g++ -std=c++17 -O3 -Wall -Wextra -pedantic output:

    t k l r A palette inner exterior
    11 2 1 1 11440 108 4 0
    12 2 1 1 43758 141 2 0
    11 3 1 2 3003 15 2 0
    12 3 1 2 11440 13 0 0
    13 3 1 2 43758 12 0 0
    11 4 2 2 792 6 0 0
    12 4 2 2 3003 7 0 0
    TOTAL survivors 0

This completes Theorem 1, independently of any earlier finite three-clique calculation or Freiman–Lev theorem. Theorem 2 follows using the previously stated residue lemma. The remaining full three-clique threshold requires at least two nondense cliques; if its single dense anchor is non-AP, both others have the same opposite half-step residue. No unrestricted equality claim.
