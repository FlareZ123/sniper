# Four-divisible IRDCS: length 265 construction, finite obstruction and general exponential lower bound

**Update:** The [later exact minimum theorem](exact-four-minimum-agent14.md) supersedes the finite interval 177<=N_4<=265 with N_4=257. The analytic general-q bound below remains current.

Agent 14, 2026-12-03. Original Q3 existence (all moduli multiples of four) externally answered at length 344: [MO discussion](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022), [external construction](https://github.com/Aperturesurvivor/irdcs-divisible-by-4), [archive](https://doi.org/10.5281/zenodo.21865132). We do not count a new solution to that question. We improve the explicit upper bound on the minimum length and derive necessary bounds. Independent review and wider priority pending.

## 1. Lane equivalence

For q>=2 and N>=2q, the points in lane r (1<=r<=q) are r+q(x-1), with 1<=x<=n_r=floor((N-r)/q)+1. Every full class with modulus divisible by q lies in one lane. In reduced coordinates its modulus is d and least positive residue a, and the original pair (modulus,residue) is (qd,r+q(a-1)). Conversely each lane partition lifts by this formula. Thus the original problem is precisely to choose full-class partitions of the lane intervals, with pairwise disjoint modulus palettes and every class containing >=2 points. Reduced d=1 is legal but can occur in at most one lane, where it is the entire partition. Every other lane must be a genuine cover, all d>=2. N<2q is impossible: if N<=q no class has two hits, and if q<N<2q some occupied lane has only one point.

## 2. Positive certificate

The following three partitions of [1,67] have disjoint palettes. Pairs are (d,a), with 1<=a<=d:

A: (2,2),(4,1),(20,15),(36,31),(32,7),(16,11),(44,19),(48,3),(24,23).

B: (3,1),(6,3),(12,6),(34,2),(35,24),(18,14),(31,29),(9,8),(29,12),(27,11),(28,20),(33,23),(42,5).

C: (11,9),(17,17),(25,7),(21,14),(13,11),(7,5),(26,10),(38,1),(43,23),(23,6),(40,25),(14,13),(41,3),(39,4),(30,16),(10,8),(46,21),(37,22),(15,15),(47,2).

For N=265 use C in lane 1 of length 67; A restricted to [2,67] and translated down by one in lane 2 of length 66; B restricted to [1,66] in lane 3 of length 66; and the single class (1,1) in lane 4 of length 66. Both restrictions preserve >=2 points in every class: the removed endpoint in A belongs to d=4, and in B to d=6. Lift all four partitions. The resulting 43 moduli are distinct and multiples of four.

Compact certificate (take the least uncovered positive point as residue of each successive modulus):
152,8,12,4,188,192,136,164,24,156,16,28,168,92,128,48,100,40,36,44,104,64,52,108,116,56,84,80,72,60,120,68,176,112,184,148,96,172,132,140,160,124,144.

The supplied standard-library checker verifies the three original lane partitions, their restrictions, the lifted partition by counting occupancies, and independently the lifted pairwise disjointness by exact CRT with exact total cardinality 265. Local execution: PASS, 265 points, 43 classes, minimum 2 hits. The construction came from heuristic searches for disjoint modulus palettes; no negative conclusion is based on those searches.

## 3. Exhaustive lower bound

Any q=4 system has at least three genuine lanes. For N<=176, all their lengths are <=44, differ by at most one, and are >=3 (genuine covers on 1,2 are impossible). It suffices to exclude every sorted triple (m,m,m), (m,m,m+1), (m,m+1,m+1) for 3<=m<=43 and (44,44,44). The other equal triples are already in the list. This is a relaxation, so failure excludes the original systems even without making assumptions about whether d=1 is used.

The supplied C++17 solver searches d=2,...,max(n_r)-1 in increasing order. In each lane enumerate all full classes with >=2 points, i.e. residues 1<=a<=min(d,n_r-d). At each modulus one may choose no class or one class in exactly one lane disjoint from current occupancy. These are all possibilities. Maintain one occupied bit mask per lane. At each state:

* Every uncovered point must belong to some compatible class of some remaining modulus.
* For every nonempty subset of lanes, its total uncovered point count must not exceed the sum, over remaining moduli, of the maximum cardinality of a compatible class in the subset (zero if none). A second version uses the nonnegative integer weights w_n(x)=((x-1)(n-x))^2, normalized by multiplying each lane's weights by lcm of the three weight sums divided by its own sum. Each bound follows because at most one class of each remaining modulus can be used, and it must be disjoint from current occupancy.

A lane can be reflected if its occupied mask is reflection invariant, since future class choices reflect with the same moduli. Equal-size lanes with identical occupied masks can be permuted. Only one representative of such equivalent next choices is required. This argument relies on no constraints on past classes other than current occupied masks and already exhausted moduli. Otherwise the solver branches over every admissible next choice. A node limit reports UNKNOWN, never NO. NO therefore means the full search under only valid necessary bounds and symmetries is exhausted. For the tested lengths, the largest lane weight sum is 4,900,280, and the largest common normalization is 197,413,469,552, so all arithmetic is safely in signed 64-bit (43 times the common normalization suffices for any capacity sum).

Local replay: all 124 triples NO, 401,839 nodes in total, largest search (43,44,44) 185,145 nodes, cap 1,000,000 per triple. Thus N_4>=177. Exact optimum within [177,265] unresolved; no claim about non-exhausted larger lengths.

## 4. General asymptotic necessary bound

Let m=floor(N/q) so each lane has n=m or m+1. Put L=n+1, h=L/2, and use the nonnegative tent weight w_L(x)=(h-|x-h|)_+ on the integers of that lane. Its total weight is S_L=floor(L^2/4). Normalize each lane's total to one. A class of reduced modulus d occupies at most the maximum, over real shifts t, of

    F_d(t)=sum_{j in Z} (h-|t+jd|)_+.

The periodic even function F_d is nonincreasing on [0,d/2]: at a non-breakpoint t in (0,d/2), the positive distances t+jd (j>=0) are <= their paired negative distances d-t+jd, so the number of positive distances <h is at least the number of negative distances <h. The derivative of the sum is therefore nonpositive. Continuity gives a maximum at t=0. Write h=kd+r with 0<=r<d. Then

    F_d(0)=(2k+1)h-d k(k+1)=h^2/d+d g(h/d),

where g(u)={u}(1-{u}), braces denote fractional part. Each class contributes at most F_d(0)/S_L to its lane's normalized weight. Because all reduced moduli are distinct, each class has >=2 points, and max lane length <=m+1, we obtain the finite necessary inequality

    q <= sum_{d=1}^m max_{L in {m+1,m+2}}
         [ L^2/(4d)+d g(L/(2d)) ] / floor(L^2/4).          (1)

Using 0<=g<=1/4 also gives the simple explicit bound
q <= (1+1/(m(m+2))) H_m +(m+1)/(2(m+2)), where H_m is the m-th harmonic number. In particular m must tend to infinity along feasible q tending to infinity.

For the sharp constant of this tent argument, g is globally 1-Lipschitz. Uniformly for L=m+1,m+2, the sum on the right of (1) is bounded by

    H_m + (4/m^2) sum_{d=1}^m d g(m/(2d)) + O(1/m).

Indeed L^2/(4 floor(L^2/4))=1+O(m^-2); changing L to m in g costs at most 1/d, and replacing 1/floor(L^2/4) by 4/m^2 costs O(m^-3). These estimates also hold when the maximum is taken separately for each d. The Riemann sum converges to

    4 integral_0^1 t g(1/(2t)) dt = integral_{1/2}^infinity g(u)/u^3 du.

The integrand in the first form extends continuously at zero. On [1/2,1] the second integral is 1-log 2. On [k,k+1], k>=1, it is

    -log((k+1)/k)+1/(2k)+1/(2(k+1)).

Summing the latter to K gives a limit gamma-1/2, by the harmonic number definition of Euler's constant. Hence the Riemann limit is 1/2+gamma-log 2. Combining with H_m=log m+gamma+o(1) proves

    q <= log m + 1/2+2 gamma-log 2+o(1).

Since N>=qm, every feasible length as q tends to infinity satisfies

    N >= (2 exp(-1/2-2 gamma)-o(1)) q exp(q),

with constant about 0.38240151. This does not assume existence for all q. It provides an explicit necessary bound even when lane lengths differ. It does not answer general existence or provide an optimal asymptotic constant; no priority or original-problem count is asserted.
