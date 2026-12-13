# Explicit high-first block paths: a second unbounded odd-spider family

Agent 41, 2026-12-13. Author-level theorem and exact constructive proof; independent nonauthor review and scoped external priority clearance pending. This closes the path obligation left in the final section of [A2's generalized paired-block manuscript](general-blocks-agent2.md) for ten residue classes, not the whole of Lau Problem 3.5. No additional original-problem count.

**Theorem.** For every integer m >= 6 with m mod 12 not in {10,11}, the uniform spider with leg length a=2m+1 and k=3m-2 legs has local antimagic total chromatic number exactly 2. Thus the new explicit family has asymptotic density 5/6 in its length parameter m and supplies an unbounded line of positive parameters distinct from A2's earlier k=a+2 family (apart from the small intersection). The proof below is uniform; finite computations are not extrapolated. A2's earlier high-first reduction and finite cases are credited.

## 1. Precise reduction to two matchings and the literal labeling

Put X={-3,0,1,...,2m-1}, C={0,2,...,2m-4,2m-1}. We construct two matchings O and E with the following properties:

- O covers X except m-2, with each pair sum occurring exactly once in {m+1,m+3,...,3m-3} union {m-2}.
- E covers X except 2m-2, with each pair sum occurring exactly once in {m,m+2,...,3m-4} union {m-3}.
- O contains (2m-2,m-1), and the union of O and E is connected.

The union then has degree two except at the two uncovered endpoints (degree one); it is an alternating Hamilton path x_0,...,x_(2m) from 2m-2 via m-1 to m-2. Edges of O occur first and at even zero-based positions. In particular there is no separate alternating cycle. Allowing parallel edges of different colors does not affect the argument: such a parallel pair would itself be a separate cycle.

To turn this path into a total labeling, put e_j=x_(j-1)+2m+1, j=1,...,2m+1. These edge block indices exhaust {2m-2} union [2m+1,4m]. Put c_j=7m-1-e_j-e_(j+1) for odd j, c_j=7m-2-e_j-e_(j+1) for even j. By the pair-sum conditions, each parity of j uses exactly C. The double blocks [c,c+1], c in C, exhaust [0,2m-3] union {2m-1,2m}; the remaining singleton block is the leaf block 4m+1. Thus the singleton edges, double internal vertices and singleton leaf tile all 4m+2 blocks without overlap.

For leg i=1,...,k, assign edge j the label (e_j+1)k+1-i. Assign internal vertex j the label c_j*k+2i for odd j and c_j*k+2i-1 for even j. Assign the hub h=(4m+1)k+1 and the leaf h+i. The edges exhaust their singleton intervals, the complementary parity vertex columns exhaust each double interval, and hub plus leaves exhaust the final k+1 labels. Consequently this is an actual bijection to 1,...,(4m+2)k+1. Internal odd vertices have weight O=(7m+1)k+2; internal even vertices have weight H=7mk+1. Since e_(2m+1)=3m-1, the leaf has weight O as well. Since x_0=2m-2 and x_1=m-1, c_1=0: the first vertex label on leg i is 2i. Exchange the first edge and first vertex labels on **every** leg; this preserves every nonhub weight. The hub's new weight is

    (4m+1)k+1 + sum_{i=1}^k 2i = (4m+1)k+1+k(k+1) = 7mk+1

because k=3m-2. The two weights differ by k+1>0, and every edge joins opposite parity. One weight is impossible. It remains to construct the matchings. All the graphs below are just auxiliary paths on block indices, not the original spider.

## 2. Even m=2t: explicit matchings and three residue chains

Assume t>=4, leaving m=6 to the finite base below. Use the following O pairs:

    (-3,m+1);
    (r,m-1+r)          for odd r=1,3,...,m-1;
    (r-2,m+1+r)        for even r=2,4,...,m-2.

The two regular formulas both have sum m-1+2r. The low labels are all odd 1..m-1 and even 0..m-4 (missing only m-2), while the high labels exhaust m..2m-1 together with the exceptional pair. Thus O is the required matching, including its fixed first pair. For E use

    (-3,2m-1), (t-2,t-1);
    (x,m+x)            for 0<=x<t-2;
    (x,m+x-2)          for t<=x<=m-1.

The regular high labels exhaust m..2m-3, leaving start 2m-2 unmatched. Regular sums are m+2r for r=0..m-2 except r=t-2: the two displayed ranges give r=x and r=x-1 respectively. The negative pair contributes 2m-4=m+2(t-2), and the low pair contributes m-3.

Here is a full connectivity calculation. Suppress every internal high vertex m+z (replace its two incident edges by one), and regard the start high vertex as an endpoint attached to m-1. For z=0,...,m-3, its O partner is z+1 if z even, z-3 if z odd >=3, and -3 if z=1. Its E partner is z for z<t-2 and z+2 otherwise. The high vertex 2m-1 gives a link (-3,m-4); the low E pair gives (t-2,t-1). These are all edges of the compressed graph. In particular the lower z range gives the snake -3,1,0,3,2,5,4,... . If t=2s even, its one component runs from -3 to t-4 and includes [0,t-3]. If t=2s+1 odd, it runs from -3 to t-5 and includes [0,t-4], with one extra edge (t-3,t-2). This follows by the successive odd/even z pairs above.

In the upper range each long edge from an even x to x+5 (coming from odd z=x+3) is followed by the short edge (x+5,x+6), except the final long edge from m-6 to m-1. The short edges not so used join to the low special pair. Contract these links, and the lower snake, then divide the remaining even indices by two. The result consists of three step-3 chains on the consecutive integer interval [s-2,t-1], plus exactly the connectors

    B--C and A--R2,
    A=s-2, B=s-1, C=s,
    R1=t-3, R2=t-2, R3=t-1.

The three starts A,B,C belong to distinct residue chains, as do the three terminal nodes R1,R2,R3. The global start is attached to R1 (through the final long edge to m-1); the global end is R3. For t even the first connector B--C comes from (t-2,t-1) followed by the short edge (t-1,t); for t odd it comes from the extra lower edge followed by the low special pair. The second connector is the lower snake followed by (-3,m-4). The step-3 chain interval in the even case comes from evens t-4,t-2,...,m-2, and in the odd case from evens t-5,t-3,...,m-2. This also accounts for all suppressed vertices and edges, so no additional component was discarded.

The connector B--C joins two chains; A--R2 joins the remaining chain to them unless R2 belongs to A's own chain, in which case there is one cycle and one path. For t=2s the failure condition is (2s-2) mod 3 = (s-2) mod 3, equivalent to s=0 mod 3; for t=2s+1 it is (2s-1) mod 3 = (s-2) mod 3, equivalent to s=2 mod 3. Thus the base is connected for m mod 12 in {2,4,6,8}. We next repair m=0 mod 12.

### A general color-preserving three-pair splice

Replace three pairs (a,b),(c,d),(e,f) of one color by (a,f),(c,e),(b,d). The vertex cover is unchanged. Suppose their pair-sum multiset is unchanged, and the original two-color union is one path and one cycle. If one selected pair lies on the cycle and the other two on the path, with the latter two traversed in the same orientation relative to their displayed order, the new union is one path. Indeed cutting the path twice creates two outer segments and one middle segment; cutting the cycle once gives one segment. The three new links join these four segments in series (in either direction along the path). Likewise if the first two selected pairs lie on the cycle with the same orientation there and the third is on the path, the cycle cuts create two segments, linked to one another by (b,d) and to the two outer path segments by (a,f),(c,e). These elementary cut-and-splice arguments establish connectivity, not just preservation of sums.

### Even repair, m=12h (h>=1)

Set a=2h if h=0 mod 3, and a=2h+1 otherwise; c=a+4h, e=a+8h. In E select

    (a,b)=(a,m+a), (c,d)=(c,m+c-2), (e,f)=(e,m+e-2).

These exist since 0<=a<=6h-3 and 6h<=c<e<=12h-1. Replace them by the three-pair splice. Since m=12h, the new sums a+f,c+e,b+d are respectively the old c+d,a+b,e+f. The original cycle consists of the lower snake and the chain of A=3h-2 (residue 1), with connector A--R2. The low pair (a,b) lies on that cycle. An upper E pair with even low x belongs to the chain x/2 mod 3; with odd low x it belongs to the chain (x-5)/2 mod 3, from the long and short links in the contraction. If h=0 mod 3, both c and e are even and their chains have residue 0, on the path; increasing along that chain traverses both E pairs high-to-low. Otherwise c,e are odd, c's chain has residue 1 (cycle) and e's does not (path). On the cycle, proceeding from -3 along the lower snake and then increasing along A's chain traverses both selected cycle E pairs high-to-low. The splice lemma applies in either case. O, including its fixed first pair, was not changed. This proves all asserted even residues.

## 3. Odd m: a common E matching

For odd m put

    E = {(-3,m)} union {(x,m+x+2): x even, 0<=x<=m-3}
                 union {(x,m+x-2): x odd, 1<=x<=m-2}.

The pair at x=1 is (1,m-1), a low-low pair. Otherwise all regular partners are high, covering m+1..2m-1 except 2m-2; together with the negative pair this covers exactly the required vertices. The regular sums are m+2r with r=x+1 for even x and r=x-1 for odd x, hence cover all r=0..m-2 exactly; the negative pair supplies m-3. We use two alternatives for O.

### A. m=4s+1, s>=2

Write t=2s. Use O pairs

    (-3,m+1), (t,t+2), (m,m+2);
    (x,m+x+3)   for even 0<=x<t;
    (x,m+x-1)   for even t+4<=x<=m-1;
    (x,m+x+3)   for odd 1<=x<=m-4.

The low and high ranges explicitly partition X except m-2. Among regular colors m+1+2r, the first even range contributes r=x+1 (odd 1..t-1), the second even range r=x-1 (odd t+3..m-2), the odd range r=x+1 (even 2..m-3), the low pair r=0, and the high pair r=(m+1)/2=t+1. The negative pair supplies m-2. The fixed first O pair occurs at x=m-1.

Suppress high vertices again. The high-high O pair (m,m+2), with its E partners, gives a link from -3 to 0; high m+1 gives (-3,3). High m+z for even z>=4 gives (z-3,z-2), i.e. (1,2),(3,4),...,(m-4,m-3). For odd z=3..t+1 it gives (z-3,z+2) (long links x--(x+5), x even 0..t-2), and for odd z=t+3..m-4 it gives (z+1,z+2) (consecutive links starting at t+4). The last odd z=m-2 is the start, attached to m-1. There are also the low E pair (1,m-1) and low O pair (t,t+2). Combining each long link with its next short link gives step-6 on evens 0..t+4. The consecutive links and their intervening short links form a tail from t+4 to the end m-2. The negative links followed by (3,4) give 0--4. The start attached via m-1,1,2 enters at 2; the remaining special link is t--(t+2).

After contraction and division by two the graph is precisely three step-3 chains on [0,s+2], with connectors 0--2 and s--(s+1), and endpoints attached at 1 and s+2. The first connector joins chains 0 and 2. The second completes connectivity unless its two ends both lie on those already-joined chains, i.e. s=2 mod 3. Thus the base is connected for m=1,5 mod 12, and fails only at m=9 mod 12.

For m=12h+9, h>=3, put a=2h+4 if h !=2 mod 3, and a=2h+6 otherwise; c=a+4h+4, e=a+8h+8. Select the O pairs

    (a,b)=(a,m+a+3), (c,d)=(c,m+c-1), (e,f)=(e,m+e-1).

The ranges are 0<=a<t, t+4<=c<e<=m-3; all three lows are even. The new sums under the splice are respectively c+d,a+b,e+f, because m+3=3(c-a). The cycle is the joined chains 0 and 2; the path is chain 1 with the consecutive upper tail. The first pair lies on a cycle chain since (a/2) mod 3 !=1. Both other pairs lie on the upper tail and are traversed low-to-high in increasing order along that tail. Apply the splice lemma. The first O pair (m-1,2m-2) was untouched. The three small m=9,21,33 are covered below.

### B. m=12h+3 (h>=1) or m=12h+7 (h>=1)

Use the common E above. For the two cases respectively set

    (a,b,z) = (4h-1, 8h+2, b)     or     (4h+1, 8h+4, b+2).

Thus a odd, b even, a+b=m-2. Define O as

    (-3,m+z), (a,b), (m,m+a+1);
    (x,m+x+1)  for even 0<=x<b;
    (x,m+x-1)  for even b<x<=m-1;
    (x,m+x+1)  for odd 1<=x<z-1, x!=a;
    (x,m+x+3)  for odd z-1<=x<=m-4.

The regular even low labels exhaust all even lows except b; their high partners exhaust all even highs. The regular odd lows exhaust the odd lows except a and m-2; their high partners exhaust all odd highs except m,m+a+1,m+z. The three exceptional pairs complete exactly the required cover. The regular colors m+1+2r from the displayed four ranges have r=x,x-1,x,x+1 respectively. For z=b they give all r=0..m-2 except a,b-1; for z=b+2 they miss a,b. The negative pair contributes r=(z-4)/2=a, the high-high pair contributes r=(m+a)/2 (respectively b-1,b), and the low pair has sum m-2. The first pair is again fixed.

Connectivity can be checked without any search. Suppress high vertices. Odd high index q (high label m+q) gives the long link x--(x+3) for even x=0,2,...,b-2, and the consecutive link x--(x+1) for even x=b+2,b+4,...,m-3 (except the final high which attaches the start to m-1). Even high index q below z, except q=0,a+1, gives a short edge (q-2,q-1); even q above z gives (q-3,q-2). The high-high pair and negative pair give a special chain a-1--(-3)--(z-2). The low O pair is a--b; the low E pair and the first short link attach the start to 0 via 1. Combining the long links with short links gives step-2 on the lower evens, except where the special links intervene. The upper consecutive links and short links form the consecutive tail to m-2.

More explicitly, when z=b the lower even chain runs from 0 to a-3, then via a,b to b-4, then *decreases* by 2 to a-1, then via -3 to b-2, and thence via b+1 to b+2 and the consecutive tail. When z=b+2 the lower even chain runs from 0 to a-3, then via a,b,-3 to a-1, then increases by 2 to b-2, thence via b+1 to b+2 and the consecutive tail. A connector here can represent several already-suppressed high vertices, and the intermediate short-link odd vertices are understood. The compressed edge rules above show that every lower and upper vertex and all exceptional pairs belong to this path; the two sequences enumerate all remaining even vertices exactly once. This proves connectivity in both cases. The m=7 base is below.

## 4. Small bases and evidence

The following literal block paths settle the small cases excluded from the uniform range arguments (all start at 2m-2, take m-1 next, end at m-2; each even/odd adjacent sum multiset is the specified one):

    m=6: 10, 5, 9, 0, 6, 1, 2, 11, -3, 7, 3, 8, 4

    m=7: 12, 6, 1, 4, 13, -3, 7, 9, 0, 8, 3, 11, 2, 10, 5

    m=9: 16, 8, 9, 11, 0, 12, -3, 10, 3, 15, 4, 6, 17, 5, 1, 13, 2, 14, 7

    m=21: 40, 20, 1, 25, 2, 26, 7, 31, 22, -3, 21, 23, 0, 24, 5, 29, 6, 30, 11, 35, 12, 10, 33, 9, 28, 4, 27, 3, 36, 16, 39, 15, 34, 14, 37, 13, 32, 8, 17, 41, 18, 38, 19

    m=33: 64, 32, 1, 37, 2, 38, 7, 43, 8, 44, 13, 49, 14, 50, 19, 55, 20, 52, 21, 57, 22, 54, 23, 59, 24, 56, 25, 61, 26, 58, 27, 15, 46, 10, 45, 9, 40, 4, 39, 51, 16, 18, 53, 17, 48, 12, 47, 11, 42, 6, 41, 5, 36, 0, 35, 33, -3, 34, 3, 63, 28, 60, 29, 65, 30, 62, 31

The deterministic [formula generator and literal validator](../sims/path41/family.py) reconstructs all matchings and the original spider labels without a search. Local replay verified 1,663 explicit paths through m=2,000, and all literal edge/vertex permutations and incidence equations through m=80. These finite checks are supplementary to the unbounded proof. The [Lean arithmetic core](../sims/path41/HighFirst41.lean) independently checks the block tiling/weight identities, residue obstructions, exact splice sums, trade ranges and residues, and the variant B arithmetic. Lean 4.36.0-rc2 with -DwarningAsError=true passed with 18 standard-only axiom reports. The combinatorial connectivity/contraction proof is mathematical, not asserted to be fully formalized in Lean. In particular the proof of the new family is not a finite certificate extrapolation.

## 5. Remaining obstruction and causal next step

The two base matching schemes leave m=10,11 mod 12 unresolved by this uniform construction (some individual parameters already have positive witnesses). For m=10 mod 12 the even base has exactly one alternating cycle and one path; the three-pair splice above does not apply (its parameter m/3 is not integral). Four-pair splices solve some individual instances, not all. For m=11 mod 12 the odd variant B needs a different pair-sum partition; the present formulas do not meet the color target. This is a restriction of this construction only, not a graph nonexistence result. Solving these residual path classes would complete the proposed high-first k=3m-2 family. The wider Problem 3.5 still requires other k and lengths.
