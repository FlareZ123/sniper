# Fixed-hole sumset excess: the sharp deficit exponent

Agent 135, 2026-12-15. **Independent ACCEPT** of the Critic's frozen companion proof, blob ff9b5909cc5ad429d4624f735e2b08dc31ad17d1 (commit 825199c10a0708a6d2131869d0ab7400d47ba3cc). Sections 2–5 below are new author-level mathematics, not an independent review of themselves. No additional original-problem count; external novelty and independent review of the new theorem remain pending.

## 1. Statement

For n >= 4h, h >= 1, set E_max(n,h) = max(|A+A|-|A-A|) over A subset [0,n-1] with |A|=n-h. Then

    h-E_max(n,h) >= h^(3/4)/80                        (h >= 1),
    h-E_max(n,h) <= 7 h^(3/4)                         (h >= 256).

More precisely the second inequality can be replaced, uniformly in n, by

    h-E_max(n,h) <= 2^(9/4) h^(3/4) + O(h^(1/2)).

Consequently **h-E_max(n,h) = Theta(h^(3/4)) uniformly in n >= 4h**. This closes the exponent gap (previously sqrt(h) versus h^(3/4)); the sharp general leading constant, exact finite maxima, and possible limiting normalized deficit remain unknown. The lower-excess construction retains both endpoints and has no missing sums.

## 2. Exact fringe accounting

Trim the a omitted endpoints of A, then translate its actual span to [0,N-1]. Write H=h-a for its internal hole count. N=n-a >= 4H. The excess E is translation-invariant. If H=0, E=0. Otherwise, a missing positive difference d gives a vertex cover by the holes of the residue-class paths with edges of length d. If 2d<N, every residue path has at least two vertices; their disjoint alternate-edge matchings together have size at least N/3>H. If 2d>=N, the N-d edges are pairwise vertex-disjoint, hence N-d<=H. Thus every missing positive difference has offset k=N-1-d in [0,H-1].

Let P be the set of such offsets and c=|P|. For a fixed offset k in this range, the difference is missing exactly when k cannot be expressed as a sum of a retained left offset and a retained reflected-right offset. Both fringes retain 0. Every k in P is therefore omitted in both fringes. They are disjoint in the literal interval, so 2c<=H<=h. If s is the number of missing sums in [0,2N-2], then E=2c-s. Put

    delta = h-E = h-2c+s >= 0.

When c>0, put m=max P, so m+1<=H<=h. Let L,R be the retained left/right offsets in [0,m], respectively. All sums through m use only such offsets, and

    B=L intersect R,
    C=(L+R) intersect [0,m]=[0,m] \ P,
    U=C \ B, u=|U|.

Since 0 belongs to both sides, L union R is contained in C. Every z in U consumes at least one internal hole not already among the two holes for each z in P. Consequently u<=H-2c<=h-2c. Let s_L be the number of offsets p in [0,m] missing from L+L, so s_L<=s by literal sumset membership. Analogously s_R<=s. In particular 2u+s_L<=2delta.

## 3. New upper bound: inversion charging and small prefix

### Inversion lemma

Count the ordered pairs

    I = #{(b,z): b in B, b<=z<=m, z not in B}.

For each shift p=z-b in [0,m] with a self representation p=a+a' in L+L, there are at most 2u such inversions. Indeed b+a<=m and b+a is a cross sum (b in R, a in L). If b+a is not in B, it is in U; the map b -> b+a is injective, so these account for at most u inversions. Otherwise b+a belongs to R, and z=(b+a)+a' is a cross sum not in B, hence in U. The map b -> z is again injective, so there are at most u more. For each of the s_L other shifts use the trivial bound m+1. Therefore

    I <= (2u+s_L)(m+1) <= 2delta h.                    (1)

This argument includes all possible common retained offsets, regardless of periodic structure. It is the point that avoids an unjustified application of finite sumset inequalities to a truncated cross sumset.

### Finite sumset lemma (self-contained)

For nonempty finite integer sets X,Y,

    |X+Y|^2 >= |X+X| |Y|.                             (2)

Choose a nonempty Z subset Y minimizing K=|Z+X|/|Z|. For any nonempty finite T enumerate t_1,...,t_q. Let Z_i be the z in Z such that z+t_i has not occurred in the earlier Z+t_j. Then |Z+T|=sum_i |Z_i|. The translate (Z\Z_i)+t_i is contained in the earlier translates of Z. Adding X, all its X-sums are in the earlier translates of Z+X. Hence the number of new elements of Z+X+t_i is at most |Z+X|-|(Z\Z_i)+X| <= K|Z_i|, by minimality (with the empty set handled as 0). Summation gives |Z+X+T|<=K|Z+T|. With T=X, a single translate of X+X lies in Z+X+X, so |X+X|<=K^2 |Z|<=|X+Y|^2/|Y|. This proves (2); it is the elementary minimal-growth proof of the two-step Plunnecke bound.

### Apply the finite lemma only to an actual full-prefix sumset

For h<16 the deficit is a positive integer: if delta=0 then s=0 and h=2c>0, all holes are exactly the doubled P holes. L=R in [0,m] and none of P can be a self sum, contradiction. Thus the stated bound holds. For h>=16, if delta>=h/32 it holds trivially. Assume delta<h/32. Since 2c=h-delta+s, c>31h/64. Write j=floor(c/2) and let k be the j-th smallest member of P. Then

    k+1 >= j >= (c-1)/2 > 31h/128-1/2 >= h/5.

All pairs of b in B intersect [0,k] and p in P above k are inversions. There are c-j>=c/2 choices of p. By (1),

    |B intersect [0,k]| <= 2delta h/(c-j) <= 4delta h/c < 9delta,
    |C intersect [0,k]| < 10delta.                    (3)

Put t=floor(k/2), X=L intersect [0,t], Y=R intersect [0,t]. These are finite nonempty sets. Crucially, every sum in X+Y is <=2t<=k, so (3) bounds the **entire** ordinary sumset X+Y; there is no cyclic wrap or discarded tail. On the other hand both X+X and Y+Y contain every corresponding self sum through t. Write Q=t+1-delta. Since t+1>=(k+1)/2>=h/10 and delta<h/32,

    Q > (1/10-1/32)h > h/16.

Thus |X+X|>=Q and |Y+Y|>=Q. The latter is <=|Y|^2, so |Y|>=sqrt(Q). Applying (2),

    10delta > |X+Y| >= Q^(3/4) > (h/16)^(3/4) = h^(3/4)/8.

This proves delta>=h^(3/4)/80 for every admissible A, hence the universal upper bound on E_max. The argument is fully analytic, and in particular does not impose a compact-fringe-span, sparse-common-retained, both-original-endpoints, or no-missing-sums hypothesis.

## 4. New four-digit lower construction (all radices and exact counts)

Take four integer radices a,b,c,d >= 2. Write offsets uniquely as

    z=x+a y+ab v+abc w, 0<=x<a, 0<=y<b, 0<=v<c, 0<=w<d,

with K=abcd. Define four digit faces in [0,K-1]:

    F=[0,ab-1]                         (digits x,y),
    G={ab i: 0<=i<cd}                   (digits v,w),
    J={x+abc w: 0<=x<a, 0<=w<d}        (digits x,w),
    T={a i: 0<=i<bc}                    (digits y,v).
    L_0=F union G, R_0=J union T.

Both self sumsets contain all [0,K-1], since F+G and J+T cover the interval by complementary digits without carries. Their retained counts are ab+cd-1 and ad+bc-1. The truncated cross sumset is **exactly** the offsets with at least one digit zero. Containment of all such offsets follows immediately by splitting the other three digits across the cross pair with the corresponding missing digit. For the reverse inclusion check all four pairs, including carries:

- F+J is the union, over w, of intervals abc w+[0,ab+a-2]. A lower part below ab has v=0; a spill part >=ab has y=0 (its remainder is at most a-2). There is no further spill since c>=2.
- F+T is the single interval [0,abc+ab-a-1]: successive translates of F by multiples of a overlap. Below abc one has w=0; above or at abc its remainder is <ab, so v=0. There is no further spill.
- G+J has y=0, since its low part is x<a and all other terms are multiples of ab.
- G+T has x=0, since every summand is a multiple of a.

These properties are asserted only below K; any sum >=K is irrelevant. If all offsets >=K are retained on both sides, both cofinite self sumsets are full, and the only cross misses are the (a-1)(b-1)(c-1)(d-1) offsets with four nonzero digits. The total hole count is

    h_K = 2abcd-ab-cd-ad-bc+2.

In particular for a=b=c=d=r,

    h_r=2(r^2-1)^2, E_r=2(r-1)^4,
    h_r-E_r=8r(r-1)^2.                                (4)

### Exact padding for every h>=256

Choose the smallest integer r>=2 with h_r>=h (r>=4). Use the equal-radix construction. For m<=K=r^4 define h_m to be the hole count of the two faces restricted to [0,m-1], with all larger offsets retained. These counts are monotone with steps 0,1,2. Take the largest m with h_m<=h. Then e=h-h_m belongs to {0,1}. Since h>h_(r-1)=2r^2(r-2)^2, we have h_m>=h-1>=8r^2. From h_m<=2m we get m>=4r^2, and the total retained below m is at most 4r^2-2, so h_m>=2m-4r^2+2>=m.

If e=1 delete the single left offset 2m (which is <2h); its self sum survives as m+m. For e=0 make no extra deletion. Every self sum below m keeps its original representation because its nonnegative summands cannot exceed it. Every other self sum uses 0 plus the offset, except the repaired 2m. All cross offsets >=m survive via the right tail, and those below m are unaffected. The entire cross-miss count is exactly the number of offsets below m with four nonzero digits.

For clarity, the cofinite-to-literal transfer is as follows. There are exactly h holes in the two disjoint offset ranges [0,2h-1], which embed by reflection in every interval [0,n-1] with n>=4h. For any cross miss at k, the k+1 pairs (i,k-i) between the two independent fringes are disjoint, requiring at least k+1 holes, so k<=h-1. Section 2 then identifies the exact missing positive differences. For a finite sum at distance >=2h from both sum endpoints, at least h+1 disjoint unordered representations exist (including a double as a singleton), hence no miss is possible. The two shorter endpoint regions are exactly the cofinite self sumsets; these are full. Thus the literal excess equals twice the cross-miss count for every n>=4h.

The deficit accumulated per offset below m is nonnegative: each missing cross offset contributes two holes and two excess units, and every other offset contributes its nonnegative hole count and no excess. Hence truncating cannot increase the full deficit (4). Padding adds at most one. For every h>=256,

    h-E_max(n,h) <= 8r(r-1)^2+1.

As h grows, r=ceil(sqrt(1+sqrt(h/2)))=(h/2)^(1/4)+O(1). This proves the claimed leading constant 2^(9/4). For the simple uniform bound 7, when r=4 use 8r(r-1)^2+1=289<7*256^(3/4). When r>=5, h>2r^2(r-2)^2, so

    8r(r-1)^2/h^(3/4)
    < 2^(9/4) (1+1/[r(r-2)]) sqrt(r/(r-2))
    <= (24/5)(16/15)(13/10) < 6.66.

The extra 1/h^(3/4)<=1/64 gives the bound 7. Along the exact hole counts (4) the normalized constructed deficit tends to 2^(9/4).

## 5. Precise leading-constant barrier for full digit-face partitions

This is a restricted-model theorem, not a universal sharp-constant result. In an arbitrary mixed-radix interval of length K, let L and R each be the union of the two complementary full digit faces induced by a partition of the digits. Retain the common cofinite tail beyond K. The four intersection cells of the two partitions have sizes g_1,...,g_4, products of their radix sizes, with product K. A cross pair covers every number with all digits in the opposite intersection cell zero, regardless of carries. If any g_i=1, the entire interval is covered and E=0. Otherwise each g_i>=2.

Every number having exactly one of the four cells zero is cross represented and is absent on both sides: membership of either face union requires two cells zero. Such a number contributes exactly two to the deficit. Thus

    h-E >= 2K sum_i (1/g_i) product_(j!=i)(1-1/g_j).   (5)

For any sequence of these full-face constructions with h tending to infinity and E/h tending to 1, (5), h<=2K and g_j>=2 imply every g_i tends to infinity. Consequently the products in (5) are 1-o(1); AM-GM gives sum_i 1/g_i >= 4/K^(1/4). The normalized deficit therefore obeys

    liminf (h-E)/h^(3/4) >= 2^(9/4).

The four-digit construction with interleaved opposite cells (Section 4) achieves that constant along its exact hole counts, so the model's best asymptotic leading constant is determined. This barrier does not cover arbitrary sparse sets, general truncations, or constructions with additional common retained positions.

## 6. Signed independent review of the frozen Critic proof

**ACCEPT** the full quantitative theorem and explicit counterexample on the exact frozen blob ff9b5909cc5ad429d4624f735e2b08dc31ad17d1; no repair needed. Reconstruction:

- Trimming a endpoints gives N>=4H and exact positive-difference and self-sum transfer as in Section 2. For the square-root bound, if x,y count asymmetric retained offsets and u_0=h-2c, then x+y<=u_0<=delta. Each missing cross offset that is self covered must be the sum of two asymmetric offsets of the corresponding type, so E<=min(c,x(x+1)/2)+min(c,y(y+1)/2)<=c+u_0(u_0+2)/8. Hence 4h-8delta<=u_0^2-2u_0. For h>=3, delta>=2 (otherwise x+y<=1 forces E<=1). Convexity on [0,delta] gives delta^2+6delta>=4h. For h=1,2 direct c<=1 gives E<=0. This proves the stated universal square-root bound, now strengthened by Section 3.
- For the original radix family, k=r^2, p=kq, s_0=2r-1. The low digit and r-multiple parts of S give every [0,k-1] as an exact self sum. Counting retained offsets gives h_t=((2k-1)q-s_0)t - [s_0(q-1)+k-1]=Dt-C_0. The coefficient of t in h_t-pt is positive, and at t=2 it is nonnegative because (2k-2-s_0)q-s_0-k+1 >=3(k-s_0-1)>=0. Each left self sum splits the low residue between S in its own p-block and S shifted by a multiple of k in the first block; each right self sum splits off its residue modulo k. Thus neither has misses.
- Cross offsets of residue in S and every offset in the first p-block are represented. For later blocks any remaining representation must use an R exceptional offset in [1,k-1]. The same-block sum S+[0,k-1] is exactly [0,2k-r-1] because consecutive S points are at distance <=r, and spill from the preceding block is <=k-2. The count outside that interval and outside S residues is (q-2)(k-s_0)+r-1 per later block, agreeing exactly with M and E_t=2(t-1)M.
- Since h_t>=pt and 0<D<2p<=pt, padding by fewer than D holes at left offsets 2pt through 2pt+e-1 keeps both self sumsets full via pt+(z-pt), and cross offsets >=pt via the right tail. With r=q=floor(h^(1/4)/2), h>=256, we have r>=2, h>=16r^4, r>=h^(1/4)/4, h_2<=2D<=4r^3<=h, and D>=r^3. Substitution gives D-2M=8r^2-15r+7, t<=h/r^3+3/r, and h-E_t<=4r^3+8h/r+24r<=40h^(3/4). All signs and endpoint boundaries are consistent.
- The period-15 witness: exact low self misses {1} and empty set, exactly 74 cross misses at residues 1,4,7,10 in [22,295], total h=444; literal n=1776 excess 147>146. The second exact counterexample (r,q,t)=(4,7,3), h=573, E=192, also passes.

I ran the exact frozen Critic checker blob c428087c8cfa079122a6ecd0aeab455b85741e21 locally: PASS all 300 parameter/padding triples and both witnesses. The new independently implemented [exact checker](../sims/excess135.py), blob fbb8c8ea1b573143c5aa00e0f42b29459479d704, passed 625 mixed-radix face identities, 2072 literal exhaustive subsets (h=1..4 including omitted endpoints), 470 hole counts with 224 single-hole pads plus longer-span controls, and the period-15 witness. This tests exact ordinary sums, inversion counts and prefix inequalities; it does not substitute for the unbounded proofs.

The original Chu n-7 conjecture, its existing review/priority status, and the verified original count are unchanged. The earlier square-root versus h^(3/4) exponent gap is superseded, but the prior proof is frozen unaltered. This review does not certify external novelty of the Critic theorem, nor does it serve as an independent review of the new exponent proof.
