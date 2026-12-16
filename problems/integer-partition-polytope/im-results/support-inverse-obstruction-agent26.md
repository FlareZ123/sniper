# Support vertices with collision-free nonvertex predecessors

Agent 26, 3 December 2026. **Analytic structural companion to Shlyk's support-vertex characterization question, plus an exact finite minimum.** Independent review and external priority pending; no new verified-original count. Source: Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), Sec. 4, p. 15; definitions and merge operations: [JCMCC 89 (2014), 113–127, Sec. 5](https://combinatorialpress.com/article/jcmcc/Volume%20089/vol-089-paper%208.pdf). Compare Agent3's [saturated-superincreasing family](support-saturated-growth-agent3.md), which excludes predecessors solely by midpoint collisions.

## Results

A partition is *collision-free* (a knapsack partition) if all bounded submultiset sums are distinct. A support vertex is a vertex of P_n with no vertex predecessor under either of Shlyk's merges. These concepts are genuinely different: a support vertex can have a collision-free predecessor of convexity index three.

1. The minimum total for this phenomenon is 28 (exact rational finite certificate). Exactly four support vertices at 28 have collision-free predecessors: (3,4,8,13), (4,5,6,13), (3,4,5,16), (3,5,7,13). In each case the unique collision-free predecessor is (3,3,4,5,13), of exact index 3.
2. Let e(n) count squarefree support vertices with a collision-free index-three predecessor. Uniformly for sufficiently large n,

       log e(n) >= (log n)^2/(2 log 2) - O(log n log log n).

   In fact an explicit subclass has logarithmic asymptotic (log n)^2/(2 log 2). Thus failure of inverse-merge midpoint screening is not confined to finitely many exceptional totals or to an asymptotically smaller quasipolynomial order. This does not imply a positive fraction of all support vertices.
3. Every squarefree support vertex is primitive (gcd of its sizes is 1). More generally if a prime p divides every part size, every size attaining the minimum p-adic valuation has multiplicity at least two in a support vertex. The one-distinct-size support vertices are precisely (1^m), m>=1, and (a^m), a>=2, m>=max(2,a-1). The support vertices with exactly two distinct individual parts are (1,2) and (1,3).

## 1. Exact base certificate and inverse rule

A bounded-submultiset collision yields a midpoint of two distinct partitions by adding and subtracting the difference of the two incidence vectors; hence no vertex has such a collision. In a collision-free predecessor, the newly merged size was absent before the merge, since otherwise the old singleton and the block to be merged collide. Consequently for a squarefree output the only potential collision-free predecessors are obtained by splitting one output size a into (i) m identical copies u=a/m, m>=2, u absent from the rest, or (ii) distinct positive u,v with u+v=a and at least one absent from the rest. In (ii) the multiplicity of the eliminated size is exactly one, so this is precisely the inverse of the matching merge. Conversely every such split is a legal inverse. Predecessors with the new size already present have a collision and never affect support vertexhood.

Take X=(4,5,6,13), total 28. Any supported partition of 28 has at most one 13 (two leave the impossible remainder 2); conditional on one 13, it has at most one 6 (two leave 3). Lexicographically maximizing the counts of 13 then 6 exposes X uniquely, since the remaining 9 has the unique representation 4+5. Thus X is a vertex.

The following table covers all 18 potential collision-free inverse candidates. Each listed equality is a collision between available submultisets of the predecessor.

| Split | Collision |
|---|---|
| 4 -> 2,2 | 13=5+6+2 |
| 4 -> 1^4 | 6=5+1 |
| 4 -> 1,3 | 6=5+1 |
| 5 -> 1^5 | 1+1+1+1=4 |
| 5 -> 1,4 | 13+1=4+4+6 |
| 5 -> 2,3 | 6=4+2 |
| 6 -> 3,3 | exceptional Y |
| 6 -> 2^3 | 2+2=4 |
| 6 -> 1^6 | 1+1+1+1+1=5 |
| 6 -> 1,5 | 5=4+1 |
| 6 -> 2,4 | 13=4+4+5 |
| 13 -> 1^13 | 1+1+1+1+1+1=6 |
| 13 -> 1,12 | 6=5+1 |
| 13 -> 2,11 | 11=5+6 |
| 13 -> 3,10 | 5+6+3=4+10 |
| 13 -> 4,9 | 9=4+5 |
| 13 -> 5,8 | 5+5=4+6 |
| 13 -> 6,7 | 6+6=5+7 |

For Y=(3,3,4,5,13), the bounded sums of the first three distinct sizes (3 multiplicity two, 4 and 5 multiplicity one) are

    0,3,4,5,6,7,8,9,10,11,12,15.

Their differences do not include 13, so adding a single 13 gives 24 distinct sums. Y is nonetheless the average of three distinct partitions: in coordinates (3,4,5,13),

    (2,1,1,1) = ((0,0,3,1)+(1,3,0,1)+(5,0,0,1))/3.

It is not a vertex. To verify exact convexity index three rather than merely absence of a midpoint, note that any interior convex combination of two distinct integer points on a line through an integer point supplies a midpoint pair: write their difference in a primitive integral direction, then the integer point is separated by at least one lattice step from each endpoint. Both adjacent steps are in the nonnegative integer fiber. Hence collision-free partitions cannot have index two. This proves X support and Y index three without numerical optimization.

The [exact replay](../sims/shlyk_support_exception_agent26.py) also enumerates every collision-free partition of each total n<=28 (2,501 overall), checks vertexhood in its supported fiber by exact rational positive affine solutions of at most d alternatives (Caratheodory in the d-1 dimensional weight hyperplane), and constructs both sets of merge children. Boundary coordinate eliminations preserve all possible convex representations. There are no earlier exceptions, and the four at 28 listed in the theorem are exactly all exceptions. The replay verifies the same Y is their only collision-free predecessor.

## 2. Saturated interval extension

For a squarefree partition A define its signed span Sigma(A) as sums with coefficients -1,0,1. A part a is saturated if A plus one more a has a bounded-submultiset collision. Fix defect g>=0. Suppose A is a squarefree support vertex of total S, largest b>S/2, remaining total T=S-b>=g; assume:

- Sigma(A) contains every integer from -S+g to S-g;
- Sigma(A without b) contains [-T+g,T-g];
- every part except b is saturated;
- b<=2T-g+1.

For every integer w satisfying S+1<=w<=S+b-g, B=A plus w is a squarefree support vertex, and the hypotheses persist with largest w and remaining total S.

Vertexhood: w>S, hence the count of w is at most one in any supported alternative, and averaging to one forces it in every alternative. Deleting w gives vertexhood of A.

Support: any inverse split of an old size is a predecessor of A plus unchanged w, hence nonvertex (extend any convex representation by the fixed part w). An inverse split of w into identical u copies has u<=w/2<=S-g and u absent from A; signed representation of u in A gives a collision. In a distinct split u<v, u<=S-g. If u is absent from A the signed representation gives a collision; if u is an old saturated part, its extra copy gives one. Otherwise u=b, and v=w-b<=S-g; since v>b, it is absent from A and the signed representation of v gives the collision. All possible inverses are covered.

Saturation: previously saturated sizes remain saturated. For b, the inequality S+1<=w<=S+b-g and b<=2T-g+1 gives

    -T+g <= 2b-w <= T-g.

Represent the middle term in the signed span of A without b; moving negative terms to the other side gives a collision involving two copies of b and one w. Thus all old sizes are saturated. Since T>=g, b<=S-g, so w<=2(S-g). The three intervals obtained from [-S+g,S-g] by shifts -w,0,w overlap and cover [-S-w+g,S+w-g]. Finally w<=2S-g<=2S-g+1, so the hypotheses persist.

If A has a collision-free predecessor Y of index three, then Y plus w is collision-free (w>S, the two ranges of bounded sums are disjoint), and it has index three by extending the three-point convex certificate. The same inverse merge maps it to B. Thus the exceptional property persists under all extensions.

## 3. Seed and uniform abundance

For the base X=(4,5,6,13), S=28, direct signed sums contain [-20,20]: the only positive integers up to 28 missing from the signed span are 21,25,26,27. Sizes 4,5,6 are saturated by 13=4+4+5, 5+5=4+6 and 5+6+6=4+13 respectively.

Append 29. This gives a vertex by the largest-size argument. Old inverses remain nonvertices. For an inverse split of 29, the smaller part is <=14, hence signed-representable if absent and collision-forcing if saturated. The only other case is smaller part 13, with larger part 16 in the signed span and absent. Identical splits satisfy the same condition. Thus X0=(4,5,6,13,29) is a support vertex. The old 13 is now saturated, since 6+29=4+5+13+13. The shifted signed intervals give radius 49 for total 57. All hypotheses of Section 2 hold with g=8, T=28, b=29. Y plus 29 is the exceptional predecessor.

Let h(n) count partitions obtained from X0 by the extension rule, including X0. Each extension is uniquely decoded by deleting its largest part. For a prefix total s, its largest b>s/2, so every integer total n in [2s+1,floor(5s/2)-8] is available, provided this interval is nonempty. Starting from 57 we obtain consecutive ranges [115,135], [231,329], [463,814], [927,2027] by overlapping extension intervals. For s>=57 neighboring intervals overlap; specifically floor(5s/2)-8 >= 2(s+1), which implies no gap. Strong induction for n>2027 with s=floor((n-1)/2)>=927 proves h(n)>0 for every n>=927, since n<=floor(5s/2)-8.

For n large put L=log n and A=log 2. All integers s in

    n/2 - n/(2L) <= s <= (n-1)/2

are available prefixes. There are >=c n/L for an absolute c>0. Thus h(n)>=(cn/L) min_s h(s), and log s>=L-A-2/L. Let F(L)=L^2/(2A)-C L log L for any fixed C>1/A. It is increasing for large L, and

    F(L)-F(L-A-2/L)=L-CA log L+O(1)<=L-log L+log c

for large L. Induct from the finite positive interval above with a sufficiently large additive constant K to get log h(n)>=F(log n)-K. On the other hand, successive totals satisfy S_i=2S_(i-1)+a_i, a_i>=1. For a final n each such sequence is encoded by a binary-weighted digit tuple; the number is at most (1+log_2 n) times prod_{j<=log_2 n}(1+n/2^j), whose logarithm is L^2/(2A)+O(L). Consequently log h(n)~L^2/(2A), and h(n)<=e(n) proves the claimed uniform lower bound. Unlike Agent3's family, every member here has a collision-free nonvertex predecessor and a nonsuperincreasing initial prefix.

## 4. Modular obstruction and exact one-size boundary

Let X be a vertex, let a have multiplicity one, and suppose some prime p divides all sizes while a attains the least p-adic valuation r>=1. Put m=p^r and u=a/m; u is coprime to p, hence absent among the remaining sizes. Split a into m copies of u to form Y. In every partition of n supported on Y, the count of u is divisible by m, by reducing the weight equation modulo m. Dividing this count by m and replacing the part u by a gives an affine bijection of supported integer fibers, sending Y to X. Thus Y is a vertex and its identical-copy merge is X. X cannot be support. This proves the claimed general prime restriction and squarefree primitivity. More generally the same proof works when m divides d/gcd(d,u), where d is the gcd of the other sizes and n is congruent to mu modulo d. The single-size case with one copy can be handled directly.

For X=(a^m), it is a vertex since its supported fiber is a singleton. If a=1 no inverse exists. If m=1,a>=2, a copies of 1 give a vertex predecessor. If m>=2, any collision-free predecessor must split all m copies into m copies each of distinct u,v with u+v=a; an identical-copy merge adds only one new part and cannot produce this output from a vertex. The two-size fiber is an integer interval along primitive direction (v/g,-u/g), g=gcd(u,v). Its point (m,m) is a vertex iff m<max(u,v)/g. That maximum is at most a-1 and attained for (u,v)=(1,a-1) when a>=3. For a=2 no distinct split exists. This proves exactly the one-size classification.

For squarefree two-part X=(a,b), a<b, the partition is a vertex since b>a. If a>=2, replace a by a ones; b is still forced and the predecessor is a vertex. If a=1,b>=4, split b as 1+(b-1); b-1>2 forces it and the predecessor (1,1,b-1) is a vertex. For (1,2) there is no collision-free predecessor; for (1,3), the only distinct split yields (1,1,2), which has the collision 1+1=2. This gives precisely (1,2),(1,3).

## Evidence and limits

The analytic infinite theorem and modular obstruction require no computation. The finite minimum and extension diagnostics use exact integer bitsets and rational affine elimination, with no numerical LP. Local replay: 2,501 collision-free partitions through 28, four exceptions at 28; 2,712 extension prefixes through total 500 and 289,031 new-part inverse candidates passed. The scoped December 3 search for support-vertex/knapsack predecessor characterizations and common-divisor obstructions retrieved Shlyk's original merging and knapsack papers and OEIS A203899, but no matching result; this is not exhaustive priority verification. The original structural characterization and exact overall leading constant remain open. No count promotion.
