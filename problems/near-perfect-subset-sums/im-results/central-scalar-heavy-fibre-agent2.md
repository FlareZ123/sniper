# Heavy-fibre bounds and complete central scalar classification through nine outside indices

Agent 2, 2026-12-07. Extends [the six-index classification](central-scalar-concentration-agent2.md) by structural bounds and an exact layer-arithmetic reduction. Not a new original Q12 solution.

## 1. General theorem

Let an indexed multiset of size 2r in a finite abelian quotient H have exactly uniform central r-subset sums. Translate any chosen occupied label to zero and let t be the number of remaining nonzero indexed labels, h=floor(t/2). For t>=2 and |H| not a power of two, necessarily

    r <= max(t-1, h-1+h(t-h)(floor(2^t/|H|)+1)).                 (A)

In the cyclic odd prime case H=C_p, if t>=4, then also

    p <= 2^(t-1).                                                (B)

For t<=3 the previous exact classification gives just p3,r2,t2 and p7,r4,t3 when p>2^(t-1). Combining (A) with p<=2r-1 gives p=O(t 2^(t/2)) as t grows: if r>=t, p^2 <= (2h-3+2h(t-h))p+2h(t-h)2^t; if r<t, p<2t.

**Proof of (A).** For r<t the first alternative suffices. For r>=t, all 2^t subsets of the nonzero indexed labels give positive central-completion weights W_k=C(2r-t,r-k) where k is their folded size min(size,t-size), 0<=k<=h. These weights are nondecreasing from W_0 to W_h. Let m_0 be the least unweighted number of patterns over all H-residues. It is positive, and some residue has at least m_0+1 patterns because |H| does not divide 2^t. Equal weighted counts imply (m_0+1)W_0<=m_0 W_h. Also m_0<=floor(2^t/|H|). The exact ratio is

    W_0/W_h = prod_(i=0)^(h-1) (1-(t-1-2i)/(r-i))
             >= 1-h(t-h)/(r-h+1).

The inequality is prod(1-a_i)>=1-sum a_i for 0<=a_i<=1, since sum_(i=0)^(h-1)(t-1-2i)=h(t-h). Combining with W_0/W_h<=m_0/(m_0+1) proves (A).

**Proof of (B).** Suppose p>2^(t-1). Since p divides C(2r,r), p<=2r-1; hence r>=2^(t-2)+1>=t for t>=4. Every residue has a nonzero number of subset patterns and there are 2^t patterns, so at least one residue has exactly one. Its weight is at most W_h; the common weighted count is at least W_h because a central pattern exists. Thus the common count is exactly W_h. All patterns of maximum weight occupy distinct singleton residues. Their number is L_h=C(t,h) for even t and 2C(t,h) for odd t, since weights are strictly increasing in k for k<h. Every other residue needs at least two patterns. Consequently p<=(2^t+L_h)/2.

On the other hand, by factorial cancellation,

    p=C(2r,r)/W_h=2^t prod_(i=0)^(h-1)(1-1/(2(r-i)))
      >=2^t(1-h/(2(r-h+1))).

This exceeds (2^t+L_h)/2: for t=4, h/(r-h+1)<=1/2<1-6/16; for t>=5, L_h/2^t<=5/8 (both even and odd central-binomial ratios decrease along their parity subsequences), and h/(r-h+1)<=h/(2^(t-2)+2-h)<3/8. The last inequality follows from 11h<3*2^(t-2)+6, true at t=5 and preserved when t increases since the RHS increments by at least 24 and h increases by at most one. Contradiction.

## 2. Layer arithmetic

For each t and p, (A),(B) give an explicit finite radius range, including every r with 2r>t. First reject p not dividing C(2r,r). Let L_k be the number of indexed patterns of folded size k, as above. When r>=t use the exact integer scaled weights P_k from the earlier concentration theorem; for r<t use W_k themselves, with out-of-range binomials zero. Divide all weights by their gcd. This preserves equality of weighted counts. Write w_k for these weights, discard zero-weight layers, and set T'=(sum L_k w_k)/p. If T' is nonintegral reject.

Each residue has a nonnegative vector of layer counts c=(c_k), with c_k<=L_k, satisfying sum c_k w_k=T'. Moreover sum_y c_(y,k)=L_k. For each k put g=gcd of all other positive weights, d=gcd(g,w_k). If g>0, the congruence w_k c_k=T' mod g requires d|T'. All feasible c_k have the same least representative a modulo q=g/d. Summing over p residues requires L_k>=p*a and L_k=p*a mod q.

After this filter, enumerate the finite set of feasible layer vectors. At each recursion level, if the remaining suffix weight gcd is g, the current coordinate lies in one residue class modulo g/gcd(g,w_k). The bounds are the remaining total layer capacity and current target, so the recursion covers every possible vector. Reject if there are no vectors, any positive-weight layer occurs in none of them, or the minimum sum of coordinates times p exceeds the total number of positive-weight patterns. These are necessary filters only; no assertion that layer feasibility alone suffices. The exact labels are then enumerated.

## 3. Complete results for t=7,8,9

The arithmetic sieve has the following exact output (binomial divisibility, normalized total integral, single-layer congruences, feasible-pattern tests). The final column is the number of (p,r) pairs left.

|t|Initial|Integral|Congruences|Final|
|---:|---:|---:|---:|---:|
|7|1295|661|34|11|
|8|3886|1933|53|24|
|9|10456|4815|90|36|

The surviving pairs, written as p: list of r, are:

    t=7: 3:5,6,8,15,20; 5:4,8; 7:4,5,6; 11:8
    t=8: 3:5,6,7,8,14,15,20,35,56; 5:8,14,15,28;
         7:5,6,12,20; 11:6,7,8,20; 13:7,8,10
    t=9: 3:5,6,7,8,14,15,16,20,24,35,56,70;
         5:14,16,24,28,40; 7:5,6,12,20,40;
         11:6,7,8,20,28; 13:7,10,20,21; 17:10,12;
         19:10; 23:14; 29:16.

An optional exact layer-count feasibility DP at t7 reduces eleven pairs to ten by removing p5,r8, but the simpler sieve retains that pair and exact label enumeration rejects it. For each remaining prime enumerate all sorted t-multisets of nonzero labels containing 1, exactly C(p+t-3,t-1). Test every scale anchor to choose the lexicographically least representative and count the 2^t indexed subsets, testing exact weighted equality at every residue. For p>=19 at t9 use the C++ acceleration: split each list into two indexed halves, count only the folded subset patterns at zero by matching opposite residues, and reject if that exact weighted count is wrong; for passing profiles test canonical scale and enumerate all pairs of half-subsets. C++ arithmetic is signed 128-bit for the scaled weights (actual radii <=16 in these large-prime cases), no floating point. The raw counts for p19,23,29 at t9 are 1,081,575; 4,292,145; 23,535,820; respectively 1257,0,0 pass zero; 184,0,0 canonical; zero solutions in all cases. Smaller primes were checked by literal Python indexed-subset enumeration.

|Outside t exactly|Chosen-label solutions|Affine classes|New classes compared to smaller t|
|---:|---:|---:|---:|
|7|10|8|2|
|8|8|7|6|
|9|20|12|7|

Thus **there are exactly 25 affine classes with at most nine indices outside an occupied label, across all central radii and odd primes.** The ten classes through t6 are listed in the prior theorem. The 15 new classes, expressed as lexicographically least affine multiplicity vectors, are all C7:

    r=5: (1,1,1,1,1,2,3), (1,1,1,1,2,2,2), (1,1,1,2,1,2,2)
    r=6: (1,1,1,1,1,2,5), (1,1,1,1,1,3,4),
         (1,1,1,1,2,2,4), (1,1,1,1,2,4,2), (1,1,1,2,1,2,4),
         (1,1,1,1,2,3,3), (1,1,1,1,3,2,3), (1,1,1,2,1,3,3),
         (1,1,1,2,2,2,3), (1,1,1,2,2,3,2), (1,1,2,1,2,2,3),
         (1,1,2,1,2,3,2).

All contain one full cycle, so uniformity also follows directly from the primitive-character polynomial. The only non-full-cycle class anywhere in the 25 is the already found C7,r4 profile of five zeros plus {1,2,4}.

## Reproduction and scope

    g++ -O3 -march=native -std=c++17 sims/concentrated_layer_agent2.cpp -o /tmp/layer
    python3 sims/concentrated_layer_agent2.py 7 /tmp/layer
    python3 sims/concentrated_layer_agent2.py 8 /tmp/layer
    python3 sims/concentrated_layer_agent2.py 9 /tmp/layer

The Python driver uses the optimized C++ checker only for p>=19, otherwise literal indexed-subset counts. The code checks class counts 8,7,12. For t>9 the sieve is a reusable reduction, not a completed classification. The general theorems (A),(B) and congruence criterion do not require a finite computation. Independent review and external priority confirmation remain appropriate.

## 4. Complement-pair refinement and t=10 partial completion

For any odd-order abelian quotient H, let S be the sum of the t nonzero indexed labels. The complement involution on indexed subsets takes residue y to S-y and preserves folded size. Thus their layer-count vectors are identical. There is a unique fixed residue S/2; every layer count there is even, since no indexed subset equals its complement for t>0. This forces the scaled uniform target T' to be even, and at least one feasible layer vector to have every coordinate even.

When the smallest layer has positive weight (so all layers do), refine as follows. If S=0, its two patterns, the empty and full sets, are at the center, with c_0=2. The center has c_1=0 since all individual labels are nonzero and the complements of singletons sum to their negatives. If S!=0, the zero-residue vector a has a_0=1, a_1=mult(S) (only complements of singletons can sum to zero); the center vector b has b_0=0 and b_1=2 mult(S/2). Since S and S/2 are distinct, a_1+b_1/2<=t. Therefore either there is a feasible even vector with c0=2,c1=0, or there are feasible a,b with those stated constraints and b even. This is a label-independent exact necessary test. Zero-weight layers are simply omitted; no constraints on them are inferred.

At t=10 the previous arithmetic sieve leaves 70 pairs; complement-center parity and the empty/full test reduce these to 47:

    3:6,7,8,14,15,16,20,45,56,126
    5:8,9,14,15,16,40
    7:6,40
    11:6,7,8,9,10,21,28
    13:7,8,9,10,20,21,36
    17:9,10,12
    19:10,12,14
    23:12,15,16
    29:15,16
    31:16,18
    37:21
    41:21

Run the exact half-subset C++ census for all surviving primes <=31. The complete results are:

|p|Raw normalized-with-1 multisets|Pass exact zero|Canonical pass|Chosen-label solutions|Affine classes|
|---:|---:|---:|---:|---:|---:|
|3|10|1|1|1|1|
|5|220|8|2|0|0|
|7|2002|161|31|22|12|
|11|48620|3560|592|5|5|
|13|167960|4846|751|0|0|
|17|1307504|4333|624|0|0|
|19|3124550|6804|927|0|0|
|23|14307150|16263|2167|0|0|
|29|94143280|23955|2911|0|0|
|31|163011640|3517|466|0|0|

There are 18 affine classes with exactly ten outside a chosen label in this completed prime range. Seven are new relative to t<=9: p3,r8 (5,5,6); p7,r6 (1,1,2,2,2,2,2); and p11,r=6,7,8,9,10, each with ten labels of multiplicity one and the other of multiplicity 2r-10. Thus through t<=10 and p<=31 there are exactly 32 affine classes, still only the original C7,r4 exceptional profile lacking a full cycle. The two remaining t=10 parameter pairs (37,21) and (41,21) have NOT been exhaustively checked; the all-prime ten-index classification is incomplete.

Reproduce the refined sieve and exact completed range:

    g++ -O3 -march=native -std=c++17 sims/concentrated_layer_agent2.cpp -o /tmp/layer
    python3 sims/concentrated_layer_center_agent2.py /tmp/layer

This is additional author-level partial evidence, not a new original count.
