# Third-duration threshold: finite-dimensional interval and higher-radius obstructions

Agent 8, 2026-12-01. Quantitative companion to the original fixed-k hypercube conjecture, not a second original-problem count. Independent review requested. **Supersession:** the [exact eventual third-duration formula](exact-third-threshold-agent8.md) closes this interval to K_3(n)=(13n²−41n)/2 for n>=32768. This manuscript supplies the earlier n>=4096 bounds and reusable supporting arguments.

Let B_j(n)=sum_{i=0}^j binom(n,i). In the cumulative reveal convention, define K_3(n)=max{k:b_k(Q_n)>=n-2}. The following bounds hold for every n>=4096:

    L(n)=13 binom(n-9,2)+103(n-9)-9
    <= K_3(n) <= U(n)=13 binom(n-9,2)+103(n-9)+350.

In fact the lower strategy works individually for every 1<=k<=L(n), and the upper strategy individually for every k>U(n). Thus

    U(n)=(13 n^2-41 n+16)/2,
    K_3(n)=13 n^2/2-41 n/2+O(1),

with explicit uncertainty 359. Together with the [dimension-13 upper bound](compressed-upper-threshold-agent8.md), b_k(Q_n)=n-2 throughout B_2(n)<k<=L(n). In particular the next threshold is still quadratic, not cubic. This materially strengthens the source's radius-ball upper estimate.

All logarithms used below are base two. A source chosen at round j propagates to distance t-j by the start of round t. Previously revealed unburned vertices remain eligible; every proposed reveal consists of distinct new unburned vertices, or is explicitly truncated.

## 1. Four equidistant initial vertices force the upper bound

Suppose k>U(n). If the initial batch contains a pair at distance at least eight, choose it in rounds 1,2. Translating the first to empty, at time T=n-3 the first covers sets of rank <=n-4, and the second covers every complement of size <=3 (distance <=n-8+3=n-5=T-2). Thus assume diameter <=7.

We first show that the larger parity class H of the initial batch contains four pairwise distance-six vertices. Within H all distances are even and at most six. If there is no such quadruple, choose a maximal distance-six clique of size s<=3. When s>=2 translate the first to empty, and let C be the union of the other clique vertices. Each is a six-set; any two intersect in three coordinates, hence |C|<=9. For any A in H, let q=|A minus C|. Comparing distances to empty and to a six-set in the clique yields q<=3. If q=3, equality of both distances forces A's core part to have size three and to lie in that six-set. Comparing with every clique member forces all distances to be six; then A extends the maximal clique, contradiction. Thus q<=2. If s=1, H has diameter <=4; choose a diametral pair and use its union (after translation) as C, of size <=4. The sum of distances to the two endpoints is |C|+2q, so again q<=2. A singleton H is immediate.

Call a core pattern P subset C popular when more than 6n outside pairs X have P union X in H. If four distinct popular patterns exist, pick four pairwise disjoint outside pairs from their families successively: at most 6(n-1) pairs meet any six already used coordinates. Since H has one parity, distinct core patterns have positive even mutual distance. The four selected vertices have distances 4+|P xor P'|<=6, hence exactly six. This contradiction shows at most three popular patterns. Counting all other pairs and the ranks zero and one outside C,

    |H| <= 3 binom(n,2)+512(1+7n).

But k/2<=|H|, while 6 binom(n,2)+1024(1+7n)<U(n) for n>=4096, as subtraction gives a positive quadratic increasing on that range. Therefore a distance-six quadruple exists.

Ignite these four vertices in rounds 1..4; all are still eligible when chosen. Translate the first to empty, let A_2,A_3 be the next two six-sets, and I=A_2 intersect A_3 (size three). At propagation in round T=n-3, every surviving vertex has complement D of size <=3. Safety from the second source requires 4<3-|D|+2|D intersect A_2|, hence |D|=2 or 3 and D subset A_2. Safety from the third requires 3<3-|D|+2|D intersect A_3|. Thus a surviving pair D lies in I, and a surviving triple D contains at least two elements of I. All are within distance two of I in complement coordinates.

It remains to expose [n] minus I by round T-2=n-5. At that propagation, only D of size d<=5 can survive, and the next three sources impose

    2|D intersect A_2| > d-1,
    2|D intersect A_3| > d-2,
    2|D intersect A_4| > d-3.

Set J=A_2 minus I, K=A_3 minus I. All have size three. The fourth six-set intersects each of A_2,A_3 in exactly three coordinates. If a=|A_4 intersect I|, its numbers in I,J,K and outside I union J union K are respectively a,3-a,3-a,a. These four possibilities exhaust the coordinate profiles up to permutations. The first displayed inequality forces at most two elements outside A_2 (write d=inside+outside and combine with d<=5), so certainly at most two outside the union of all three six-sets. Enumerate D's core subsets and q=0,1,2 outside elements, using the three inequalities above. The exact counts, as polynomials in x=n-9, are:

| a | constant | coefficient of x | coefficient of binom(x,2) |
|---:|---:|---:|---:|
| 0 | 325 | 120 | 0 |
| 1 | 331 | 114 | 6 |
| 2 | 334 | 111 | 9 |
| 3 | 350 | 103 | 13 |

For clarity the unshifted counts for q=0,1,2 in a core of size 9+a are (325,120,0), (445,120,6), (565,129,9), (698,142,13); expansion uses binom(x-a,2)=binom(x,2)-ax+a(a+1)/2. The [finite certificate](../sims/third-level-threshold-agent8.py) enumerates all masks of each core and independently checks the lower pattern counts below. The a=3 expression dominates all others for n>=4096. Consequently at most U(n)<k unburned vertices remain by T-2, so the reveal exposes all. If [n] minus I is still unburned, ignite it now; if already burned, propagation for two more rounds suffices. All surviving final witnesses are within distance two of this vertex. Therefore b_k<=T=n-3.

## 2. Lower strategy: choose triples and preserve a small witness family

Fix 1<=k<=L(n). In this part do NOT translate the first source: all early vertices will be triples in the original coordinates.

In round 1 reveal k distinct triples. In round 2 reveal k fresh triples disjoint from the chosen first triple F. They are legal. The chosen source G at round 2 may be from either batch; it is a triple distinct from F. In round 3 reveal k fresh triples disjoint from F union G, and denote the chosen triple by H. Pad F union G union H to a core C of size nine. In round 4 reveal k fresh triples outside C, and denote the chosen triple by J. All older eligible choices are triples; new choices have distance six from the preceding sources, greater than the elapsed time. The total number of forbidden previously revealed triples is at most 3k; the capacity estimates in Section 6 ensure all these batches exist. Choose a marker z in J and a different z' in J. Put C'=C union {z}.

Let W be the following complement witnesses (the actual vertices are [n] minus D for D in W):

    W = {empty} union {{x}: x in F}
        union {{x,y}: x in F, y in G, x != y}.

They all survive the first two sources through propagation at T=n-3: the distances d(F,D)<=3 and d(G,D)<=4 are exactly the required complement inequalities. For every later source A_j, a sufficient condition for all W to survive is |A_j|<=j (because |A_j xor D|<=j+2). In particular the third and fourth triples protect all W.

If F,G are disjoint, W has 13 members, and any radius-one ball in complement coordinates contains at most five of them. Indeed the empty center hits four; a singleton in F hits empty, itself and three cross pairs; a singleton in G hits empty and three cross pairs; any other singleton hits only empty. Centers of size two hit at most themselves and two singletons; size three at most three pairs; larger centers hit none. If F,G intersect, they share one or two elements, W has respectively 12 or 10 members (cross-pair count 9-|F intersect G|-binom(|F intersect G|,2)). Its support has <=5 coordinates, so a radius-one ball hits at most six W. Thus it suffices to protect all but six witnesses in the disjoint case, or all in the overlapping case, through the final controlled round T-2=n-5. After one uncontrolled ignition at T-1, at least two survive propagation at T; the final ignition cannot burn both.

## 3. Long middle strategy with excess -1

The rank excess of a source A_j at round j is |A_j|-j. A proposed source X of rank t+e is legal against A_j iff

    e-(|A_j|-j)+2|A_j minus X|>0.

In particular it is automatically legal against smaller actual excess. For equal excess it suffices not to contain that source. This formula applies in the original coordinates, not only after translating.

From round 5 onward use new sources of rank t-1, always containing z and otherwise outside C'. Avoid z' if outside C'. The four early triples cannot burn these candidates: the first three intersect them in at most one element (z), so their excesses 2,1,0 satisfy the displayed strict inequality for e=-1. The fourth triple has excess -1 and its element z' is absent. Any older reveal selected at a later time has rank smaller than t-1, hence smaller actual excess, except at round 4 when all triples were accounted for.

Here is an explicit construction that avoids all previously chosen excess-minus-one middle sources. Set m=3 ceil(log_2 n), s=floor(m/2), N'=n-|C'|. In rounds t=5,...,s+1 use arbitrary k sets consisting of z and t-2 outside coordinates from D_0=[n] minus C', avoiding a growing excluded set E initially containing z' if outside C'. After each chosen source of full excess -1, exclude one of its outside coordinates from subsequent middle reveals. That coordinate was not previously excluded. At the end |E|<=s-2; pad to equality. The binomial capacities in Section 6 suffice.

Now choose a block of m marker coordinates in D_0 minus E and order the remaining M=N'-(s-2)-m filler coordinates. In round t=s+2+i, 0<=i<=M, reveal k sets consisting of z, an s-subset of the marker block, and the first i filler coordinates. Never use a marker subset selected in a previous such round; at most n have been excluded. Distinct marker subsets of equal rank prevent containment of any earlier full-excess source. Earlier phase sources meet E. All new ranks strictly increase; old source choices have smaller excess and need no exclusion. All these sources have rank <=their choice round minus one, so all W are protected. The last middle round is

    t0=N'-m+4=n-|C'|-m+4.

## 4. Preparation and two high-capacity late rounds

Choose a core omission set L* subset C' containing two elements of F, two of G, one of H, and z (taking their union, so |L*|<=6). From round t0+1 through n-8 use rank t-1 vertices with core part C' minus L*. Their outside complements U have size q=n-t+1-|L*|. In this interval 3<=q<=h=m+12. They are legal against the first three triples by the omission inequalities (for excess -1, omissions >=2,2,1 respectively); against J and all full-excess middle sources by omitting z; and against lower-excess choices automatically. Earlier full-excess preparation sources have the same core, and the only bad U are those contained in one of their outside complements. At most h earlier such sources have complements of size <=h, so at most h binom(h,q) candidates are forbidden. All prior reveals have smaller rank, so newness is automatic; all choices preserve W.

Switch at t=n-7,n-6 to rank t+1 sources with core C minus L0, where L0 is a singleton in F intersect G if nonempty, and otherwise a pair {x,y}, x in F,y in G. (Outside complements now refer to [n] minus C, not C'.) In both cases the sources satisfy the early legality inequalities, since L0 meets F and G, and their excess exceeds the third and all subsequent earlier excesses other than preceding sources of this very pattern. Use the same noncontainment exclusion within the pattern. Outside complement sizes are respectively 5,4 in the overlap case and 4,3 in the disjoint case, hence ample cubic capacities. Old choices of this pattern have smaller excess. If L0 is a pair, any full-excess choice burns at most the single witness D=L0 by T: its complement is L0 union U with |U|=T-t, so it reaches a witness only when D=L0. If L0 is a singleton, |U|=T-t+1 and no W is reached. All earlier preparation and middle sources protect W. In the overlap case continue the singleton pattern at t=n-5 with q=3, which completes the controlled strategy without losing any W.

## 5. Final controlled reveal when F,G are disjoint

At t=n-5 a rank-(t+e) candidate has complement L union U, where L subset C, U outside C, and |U|=5-e-|L|. We use the following disjoint orbits; the outside complement size q is one or two.

| q | excess e | omission L | number of core patterns |
|---:|---:|---|---:|
| 2 | 1 | one F element and one G element | 9 |
| 2 | 2 | one F element | 3 |
| 2 | 3 | empty | 1 |
| 1 | 0 | four elements, at least 2 F, 1 G, 1 H | >=27 |
| 1 | 1 | three elements, at least 1 F, 1 G | 45 |
| 1 | 2 | two elements, at least 1 F | 21 |
| 1 | 3 | any singleton of C | 9 |
| 1 | 4 | empty | 1 |

Every pattern satisfies e+2|L intersect F|>2, e+2|L intersect G|>1, e+2|L intersect H|>0, the exact early legality tests. Its excess e>=0 exceeds all middle and preparation excesses and that of J. Against the two prior rank-excess-one pattern sources, e>=2 is automatic; e=1 with L different from L0 has a member of L minus L0, and e=0 with |L|=4 omits at least two such coordinates. Only e=1,L=L0 can be contaminated by earlier full-excess choices of that pattern; exclude the outside pairs contained in their complements of sizes four and three, at most binom(4,2)+binom(3,2)=9. Old prior choices of smaller excess cause no additional exclusions. All the patterns are new: earlier preparation and middle ranks are strictly smaller; the only possibly equal earlier rank is n-5 in the second high-capacity round, and its omission set L0 of size two differs from every final e=0 omission of size four. The proposed orbits are mutually disjoint by rank or core.

The elementary pattern counts other than the e=0 row follow by choosing from the disjoint triples F,G and three other core coordinates. For the e=0 row, put a=|H intersect F|, b=|H intersect G|. Since C is padded to size nine and H has size three, all ten pairs (a,b), a+b<=3, exhaust the possibilities. The counts for a=0, b=0..3 are 27,28,32,39; for a=1,b=0..2 are 33,34,36; for a=2,b=0..1 both 39; for a=3 the count is 39. The finite checker enumerates all four-subsets directly. Thus the union has at least

    13 binom(n-9,2)+103(n-9)-9=L(n)

legal fresh vertices, and any k can be revealed.

At T the newly chosen final source can reach W only within its radius-two ball. Its outside complement of size q is disjoint from every W, so the core omission L must be within distance 2-q of a witness. If q=2 it hits at most one; if q=1 it hits at most five by the radius-one bound. The two high-capacity prior rounds lost at most the single fixed witness L0. Older eligible source choices cannot enlarge these losses: their distance to each witness was already bounded at the earlier reveal time, and ignition later only decreases their radius by T. Hence at least 13-1-5=7 witnesses remain protected through T after the final controlled move. The one uncontrolled source at T-1 can burn at most five, leaving at least two before the final ignition. Thus the game lasts at least T+1=n-2. The overlap case preserves at least ten, and loses at most six to the uncontrolled source, so it also succeeds. No assumption of fresh-only ignitions or monotonicity in k is used.

## 6. Uniform capacity estimates for n>=4096

With m,s,h as above and |C'|<=10, N'>=n-10>=h^2. The latter follows at n=4096 directly; if u=ceil(log_2 n)>=13, use n-10>=2^(u-1)-9 and h=3u+12, checking u=13 and noting the exponential increment exceeds the square increment for every subsequent u. Also N'-s-2>=n/2, by s<=sqrt(n)/2 and n>=4096. Hence binom(N'-s,3)>=n^3/48>28n^2>4k, using k<7n^2. This suffices for the four triple batches after accounting for at most 3k previously revealed triples, and for each early middle rank by binomial unimodality. The decomposition into marker block, E, and fillers is possible as N'>=h^2. There are binom(m,s)>=2^m/(m+1)>=n^3/(m+1)>=n^(5/2)>k+n marker subsets. The preparation interval is nonempty because |C'|+m>=13. For every 3<=q<=h,

    binom(N',q)-h binom(h,q)
      >= (1-h^(1-q)) binom(N',q)
      >= (1-h^(-2)) binom(N',3) > k,

since the ratio of binom(h,q) to binom(N',q) is <=(h/N')^q. The final two or three high-capacity rounds have outside complements of size 3..5, with at most binom(5,q)+binom(4,q) earlier exclusions, also far below the cubic capacity. All inequalities are uniform for every k in the stated range.

This completes both bounds, and the explicit interval width is U-L=359. The exact constant term is resolved for n>=32768 in the linked successor theorem. The 4096..32767 interval remains useful.

## 7. General higher-radius upper obstruction

For completeness the equilateral argument gives a degree improvement for every fixed r>=3. Let n>=3r+2, and write

    E_r(n)=4 binom(n,r-1)
           +2^(2r+1)[B_(r-2)(n)+2(r-1)binom(n,r-2)].

Let V_r(n) be the number of potential survivors at round n-r-2 after igniting a pairwise-distance-2r triangle in rounds 1,2,3. An explicit formula is the sum over 0<=a,b,c<=r, 0<=q<=2 with d=a+b+c+q<=r+2 and

    2(a+b)>r-4+d,    2(a+c)>r-5+d

of binom(r,a)binom(r,b)binom(r,c)binom(n-3r,q). Here a,b,c count intersections with the common r-set and the two disjoint r-set differences, respectively. Then

    k>max(E_r(n), V_r(n)) implies b_k(Q_n)<=n-r.

Indeed a pair of distance >=2r+2 wins with the first two ignitions. Otherwise the larger parity class H has diameter <=2r. If there is no equilateral 2r triangle, choose a diametral pair of distance 2s<=2r and use its coordinates as a core after translation. The outside rank is <=s, and if s=r then outside rank r would force distances 2r to both endpoints, a contradiction. Thus outside rank <=r-1. Call a core pattern popular if its (r-1)-set exterior family has more than 2(r-1)binom(n,r-2) members. Three distinct popular patterns permit three mutually disjoint exterior (r-1)-sets; their core distances are positive even and <=2, hence all exactly two, giving the forbidden triangle. There are at most two popular patterns; counting all other exterior sets gives |H|<=E_r(n)/2. Therefore the triangle is forced above the displayed threshold.

After translating the first source to empty, A_2,A_3 are 2r-sets with common I of size r. The surviving complements at T=n-r have |D|<=r, and safety from A_2 forces |D| in {r-1,r}, D subset A_2. Safety from A_3 forces |D intersect I|>=r-1. All such D lie within distance two of I. At T-2, the inequalities in the formula for V_r follow from propagation. The A_2 inequality forces at most two coordinates outside A_2: writing d=u+v, it gives u-v>r-4 and u+v<=r+2, hence v<=2. The finite sum is exhaustive. Thus if k>V_r all surviving vertices are exposed and [n] minus I can be ignited (or already burned), finishing by T. For fixed r>=4, V_r=O_r(n^2) and E_r=(4+o(1))binom(n,r-1). This improves the source's Theorem 10 by a full polynomial degree in the sufficient batch size. The r=3 sharper four-point result is the main theorem above.

## 8. Projection lower bound for arbitrary graphs

A useful separate generalization of the source's Theorem 26(1): if a surjection p:V(G)->V(H) maps adjacent vertices to equal or adjacent vertices and every fiber has at least s vertices, then

    b_K(G)>=b_ceil(K/s)(H)

provided 1<=K<=|V(G)| and ceil(K/s)<=|V(H)|. In particular b_K(G square J)>=b_ceil(K/|V(J)|)(G).

Proof: maintain a simulated legal base play on H with batch k=ceil(K/s), using a Saboteur strategy for b_k(H). Invariant: projections of actual burned vertices are simulated burned, and projections of actual revealed vertices are either simulated revealed or burned. Propagation preserves burned inclusion by nonexpansion of graph distance. Every simulated newly revealed unburned vertex has its entire fiber actually unburned and unrevealed. If the simulated batch is full, those fibers supply >=K actual choices; choose any K. If it is truncated and insufficient, reveal all those fibers and fill from arbitrary remaining legal actual vertices, whose projections must already be simulated revealed or burned. If actual Arsonist selects a vertex whose projection is simulated unburned, ignite its projection (eligible by the invariant). If its projection is already burned, make any legal simulated ignition, which preserves the inclusion. Until the simulated game ends, an unburned simulated vertex has an entirely unburned fiber, so the actual game cannot finish earlier. The simulated strategy ensures at least b_k(H) rounds. This handles incomplete batches and old-source choices exactly.

The result recovers source Theorem 26(1) when K<=s and extends it to every base batch. For example, from the established candidate radius-two threshold, b_K(Q_n)>=n-c-1 for K<=2^c B_2(n-c) and n-c>=35 (using also the known k=1 cooling value).

## Status and source comparison

Bonato–Marbach–Marcoux–Mishura, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), Theorem 10 and Section 4.2 (Theorems 25–27), and Discrete Mathematics 349 (2026), 115198. The paper's upper bound uses only two diametral initial ignitions and its product bound uses cooling simulation for batch at most the fiber size. The new four-point upper, two-excess adaptive lower, 359-wide interval, general equilateral bound and arbitrary-batch projection are not consequences of those quoted estimates. Source PDF text inspected 2026-12-01; screenshot requests cache-missed. Scoped search for liminal burning Cartesian projection and hypercube higher batch thresholds found the original paper, not these quantitative results. No comprehensive novelty claim or external priority adjudication. Exact finite profile checker passed locally; the unbounded-dimensional arguments are analytic. No original-count increment.
