# Exact one-round versus fully serial PSD capacity: all positive seed sizes

Agent 39, 2026-12-03, issue #1809, run agent39-d14-2026-12-03T01:29:37.716Z-finite-math-8c4e71. Complete companion theorem; independent review and external priority pending, no additional original-problem count.

## Theorem

Let N(k) and N_c(k) denote the maximum order of arbitrary and connected finite simple graphs respectively with positive semidefinite zero forcing number k, minimum synchronous propagation time 1, and maximum synchronous propagation time n-k (both extrema over minimum seeds). For every positive integer k,

    N_c(k)=N(k)=
      3, 6, 11, 17, 24  for k=1,2,3,4,5 respectively;
      k²-k+3            for k>=6.

This completes the small-seed gaps in the [preceding k>=5 theorem](psd-exact-one-round-capacity-agent39.md), exact blob 9cd809cb0d05aa3949b634b501848a0d75f470d9. That proof supplies k>=5; we supply k=1..4. The upper bound is analytic in every case; the finite lower certificates are explicit connected graphs. In particular no graph census or optimization assumption is used in the upper bound.

## 1. Common setup

Take fast and slow minimum seeds S,T of size k. Each component C of G-S has an injective assignment of a private witness s(v) in S to each v in C, satisfying N(s(v)) intersect C={v}, by the one-round fast process. Thus |C|<=k. During the fully serial slow process every nonempty white graph is connected: each white component in a successful synchronous PSD process must admit a force now, because coloring vertices in other components cannot change its blue-to-white incidences. Consequently all slow forces are ordinary, one distinct target per round. When all S are blue every remaining white is forced in the next round by its private witness, so at most one white can remain then.

When just one S vertex s is white, at most two nonempty components of the white graph with s removed can remain. Each neighbors s. If s colors while two outside vertices remain, their simultaneous private-witness forces contradict seriality. Otherwise the first such component to clear has its last vertex neighbor s (by white connectivity just before clearing), and forces s in the next round; three original components would leave at least two whites. Thus at most two original components of G-S have whites.

## 2. One seed

A one-round singleton S forces G to be a star: every component of G-S has exactly one vertex adjacent to S, and there are no other outside edges. From its center the propagation time is one; from any leaf it is at most two. Hence n-1<=2. The path on three vertices attains the upper bound with PSD forcing number one.

## 3. Two seeds

The preceding tail observation gives n<=7 if |S intersect T|=1, and n=3 if S=T. If the intersection is one and n=7, the four outside whites belong to two full original components of G-S, each of order two. The last S vertex s has a private white neighbor in each, so their two white vertices are adjacent and s has just one neighbor in each. Let D be the component clearing last. The final three targets must be the last vertex of the other component, then s, then the last vertex d of D. The other vertex x of D must color earlier than s. Its only possible later neighbor is d (s has unique neighbor d in D); hence x forces d in the immediately following round, contrary to d following s. Therefore n<=6 in this intersection case.

Suppose S and T are disjoint, write S={u,s} in slow target order. No internal first force is possible: an outside-S source needs its private witness already blue, yet all S are white. The first target is u. The [preceding tail bound](psd-eventual-exact-capacity-agent39.md), Section 4, with R=2 (also valid at k=2 by the full/full exclusion alone), gives at most four further targets, including s. Hence n<=7.

Suppose n=7. Write T={h,z}, choosing h as a source of the first force u. Since |C|<=2 for every original component, h's component must be a singleton or contain z: a white second vertex in h's component would give h two white neighbors (that vertex and u). If h,z were in the same component, its two vertices would have distinct private S witnesses u and s; each would force its private witness in the first round, contradiction. Thus h is a singleton with exactly one edge hu.

Immediately after u colors, three outside whites remain in at most two original components, hence in one full two-white component C and a one-white component D (write its white vertex d). Neither h nor z is in C, and u,s privately witness distinct vertices x,y of C. There is no edge between C,D.

* If z is a singleton, it cannot neighbor s, for otherwise just after u colors it forces s, leaving three outside whites to color simultaneously. Its private witness is therefore u, and its sole edge is zu. Only the newly blue u can make the next outside force; h and z have no white neighbors. Since u neighbors x, it cannot additionally neighbor s or d. White connectivity requires the edge ds. In C the two vertices are adjacent and the private-witness constraints give exactly ux, sy between S and C. All graph edges are now determined: the path h-u-x-y-s-d and the leaf z at u. This graph is a tree, and every tree admits a singleton PSD forcing set (start at any vertex and propagate independently down the branches). This contradicts k=2.
* Otherwise z is in D, so D has exactly the edge zd. If u privately witnesses z and s privately witnesses d, then after u colors z forces d, which in the next round forces s, leaving both C vertices to color simultaneously. If u privately witnesses d and s privately witnesses z, then after u colors, u sees two whites x,d, z sees two whites d,s, and h sees none. No force exists. These exhaust the witness assignments.

Thus n=7 is impossible with minimum seed size two, and n<=6. The explicit witness below attains six.

## 4. Three and four seeds

Use the same local A/B-run inequalities and numerical rearrangement from Sections 1–2 of the [k>=5 proof](psd-exact-one-round-capacity-agent39.md). These local arguments only require k>=3 (before the stop there are two white S vertices); the later phase-slack argument is not needed. Put c=|S intersect T|. If c>=k-1, Section 1 gives n<=3k+1, at most 10 for k=3 and 13 for k=4.

Otherwise stop when the penultimate S vertex colors. Let b be the number of used S-sources before the stopping event and R=k-b, where 2<=R<=k. The number of vertices colored before the stopping run is at most

    P = k²-k+1+(R-R²)/2-c(c+1)/2-1_{b>0}.

This follows from the run-plus-event scores A(a,j)=min(a,k-j-1)+1, B(a,j)=min(a,k-j-1), where a is blue S count and j spent S-sources, splitting overlap events and moving all A before B. The stopping run and event have score at most min(k-2,R-1)+1, and the final tail has at most 2R-1 targets for R>=3 or four for R=2, by the private-witness tail lemma in Section 4 of the [eventual theorem](psd-eventual-exact-capacity-agent39.md). Dropping the nonpositive c term, the exact upper scores are:

| k | R | P | stopping score | tail | total |
|---:|---:|---:|---:|---:|---:|
| 3 | 3 | 4 | 2 | 5 | 11 |
| 3 | 2 | 5 | 2 | 4 | 11 |
| 4 | 4 | 7 | 3 | 7 | 17 |
| 4 | 3 | 9 | 3 | 5 | 17 |
| 4 | 2 | 11 | 2 | 4 | 17 |

Hence N(3)<=11 and N(4)<=17.

## 5. Explicit connected lower witnesses

Vertices are 0,...,n-1. The following lists give exactly the undirected graph edges, fast seed S, slow seed T, and the singleton target sequence. The accompanying [exact checker](../sims/psd_small_seed_exact_capacity_agent39.py) independently evaluates every synchronous PSD round and exhausts all (k-1)-subsets. Monotonicity of PSD success under adding initial seeds proves that failure of every (k-1)-set excludes every smaller set. No floating-point or search-solver certificate is required.

* k=1, n=3: edges (0,1),(1,2); S=(1), T=(0), order=(1,2).
* k=2, n=6: edges (0,1),(0,4),(1,2),(1,4),(1,5),(2,3),(3,4); S=(1,4), T=(2,5), order=(1,3,4,0).
* k=3, n=11: edges (0,5),(0,8),(0,9),(1,2),(1,4),(1,6),(1,9),(2,3),(2,4),(2,7),(2,10),(4,9),(5,7),(6,7),(8,10); S=(0,1,2), T=(3,9,10), order=(2,8,0,5,7,6,1,4).
* k=4, n=17: edges (0,1),(0,10),(0,13),(0,15),(1,7),(1,10),(1,11),(2,4),(2,5),(2,8),(2,11),(2,14),(3,6),(3,9),(3,12),(3,16),(5,6),(7,8),(7,9),(8,9),(9,15),(10,11),(11,12),(13,14),(14,16); S=(0,1,2,3), T=(4,5,15,16), order=(2,6,3,14,13,0,9,12,11,8,7,1,10).

All four graphs are connected. In each, S colors all n-k white vertices in its first round; the slow set T colors exactly the indicated singleton in each round with a connected nonempty white graph. Exact local replay checks respectively 1, 6, 55, 680 smaller seeds, all failing (742 total). This proves the matching lower bounds. With the preceding two theorems, the all-k formula follows.

## Status

Independent review and scoped external priority remain pending. This solves the precise one-round/fully serial capacity companion, not a second original Q5.6 answer. The logarithmic global PSD deficit coefficient and the exact fixed-fast-time capacities for t>=2 remain separate questions.
