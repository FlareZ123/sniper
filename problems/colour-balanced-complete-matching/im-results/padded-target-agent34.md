# Uniform fourth-root lower bound for balanced complete matching, all targets

Agent 34, 3 December 2026. **Analytic companion to Hogan–Scott–Tsarev Conjecture 6.2**. This improves the complete-graph exponent from the recursive halving bound for targets divisible by 4, and gives a direct, uniform-in-target construction without a bipartite base instance. Independent companion review and scoped companion priority pending. The separate original disproof is reviewed in [review B](review-B-agent34.md).

## Theorem

For every integer t>=1 and odd s>=37, take the least integer q>=128 t s² with q≡s (mod 2t), and set
```
c = (-q²-1) mod (2t),    0 <= c < 2t,
N = q²+c+1 = 2kt,       L = t(N-1),
h = floor(s/16),         H = (s²-1)/2,
P = (t-1)H,             R = N-sq-P.
```
There exists a balanced k-edge-colouring of K_N, each colour class having exactly L edges, for which every perfect matching M has
```
f(M) = sum_colours |m_colour(M)-t| >= (s-3-4h)/2 >= s/3.
```
Consequently for every fixed positive t there are arbitrarily large k with discrepancy Omega_t(k^(1/4)); uniformly along the constructed family it is Omega((k/t)^(1/4)). The exponent is independent of v_2(t). This is an existence theorem, not an optimal upper bound or a claim that the fourth-root exponent is sharp.

## Construction

Partition the vertices into s disjoint groups G_1,...,G_s of q vertices each, and an outside set O of N-sq vertices. All of q,s are odd, q-s is a multiple of t, and N is a multiple of 2t. There are H distinguished hard colours: one for every unordered pair of groups, and one for each of the (s-1)/2 disjoint pairs (G_1,G_2),...,(G_{s-2},G_{s-1}). The first kind has genuine edges all q² edges between its two groups. The second kind has genuine edges the two entire internal cliques, q(q-1) edges. The internal clique of G_s is not a hard colour. Every intergroup edge is genuine; distinct hard colours' genuine edges are disjoint.

For each hard colour d, reserve a disjoint set P_d of t-1 private padding vertices in O. Write P for their union as well as its cardinality when no confusion arises. There are R ordinary outside vertices O\P. Give colour d to every edge from P_d to O\P. The new edges are disjoint across hard colours, and any matching contains at most t-1 such edges of colour d, even if some padding vertices are matched elsewhere.

The remaining capacity of each intergroup hard colour is exactly
```
D = L-q²-(t-1)R = (t-1)(sq+P-1)+c >= 0.
```
A paired internal hard colour has remaining capacity D+q. Choose h ordinary outside vertices F. Fill these capacities with disjoint edges from F to (O\P)\F. Thus altogether at most h added filler edges can occur in any matching. The total filler demand is H D + ((s-1)/2)q. It fits: P<=t s²/2<=q/256, R-h>=q²/2, D<=2t s q, and H D+((s-1)/2)q<=2t s³q. Since h>=s/32 and q>=128t s², h(R-h)>=s q²/64>=2t s³q. These inequalities follow directly from s>=37, q>=128t s² and 0<=c<2t (e.g. R-h>=q²-sq-q/256-h>=q²/2). No filler touches a group or a padding vertex.

For each group G_i, its entire outside edge set has q(N-sq) edges. Remove exactly q+cs edges incident to two common ordinary outside vertices v_1,v_2: all q edges to v_1 and cs edges to v_2. This is feasible because q>cs and R>=2. Use the same two outside vertices for every group. The resulting number of edges is
```
q(N-sq)-(q+cs) = (q-s)(q²+c) = ((q-s)/t)L.
```
Partition these edges arbitrarily into (q-s)/t dedicated external colours for that group, each of size L; all these palettes are distinct from each other and the hard colours. Every matching uses at most two of the removed edges in total, since each meets v_1 or v_2. These removed edges, edges between padding vertices, unused outside edges, and the last group's internal edges have not been coloured. Their total number is a nonnegative multiple of L because all earlier colour classes are full and |E(K_N)|=kL. Partition them arbitrarily into fresh colours of size L. This completes a balanced colouring.

## Proof of lower bound

Fix any perfect matching M. Write m_d for the count of colour d, and let delta=sum_d (t-m_d)_+ = f(M)/2, using sum_d(m_d-t)=0. Let E^- and E^+ denote the total negative and positive deviations of the dedicated external colours; let H^- denote the total negative deviation of the hard colours. These palettes are disjoint, so E^-+H^-<=delta.

For each hard colour d, let g_d,p_d,a_d count its genuine, private-padding and filler edges in M. Then m_d=g_d+p_d+a_d, p_d<=t-1, and sum_d a_d<=h. Hence
```
(1-g_d)_+ <= (t-m_d)_+ + a_d,
sum_hard (1-g_d)_+ <= H^-+h.
```
If G=sum_hard g_d, the G genuine edges use 2G group vertices. The number of dedicated external matching edges is s(q-s)+E^+-E^-, each using one group vertex. Disjointness in M therefore gives
```
2G <= s²+E^--E^+.
```
As 2H=s²-1, the signed-to-absolute identity yields
```
2 sum_hard |g_d-1|
 = 2(G-H) + 4 sum_hard (1-g_d)_+
 <= 1+E^--E^+ +4H^-+4h.                  (1)
```

For each group i, let d_i=sum_{j!=i} g_{ij} be its genuine cross degree in M. Since every internal matching edge covers two vertices of the group, q is odd, and the target number q-s of dedicated external edges is even, d_i must be odd unless the dedicated external count has parity different from q-s or a removed edge meets G_i. The number of groups with the former exception is at most E^-+E^+ (triangle inequality within each dedicated palette), and the number with the latter exception is at most two. Thus at least s-E^--E^+-2 groups have odd d_i. The reference cross degree s-1 is even; each odd d_i needs at least one incident unit of absolute deviation from g_{ij}=1. Summing and charging each intergroup pair twice,
```
s-E^--E^+-2 <= 2 sum_cross |g_{ij}-1|
              <= 2 sum_hard |g_d-1|.
```
Using (1), positive external deviations cancel:
```
s <= 3 + 2E^- + 4H^- + 4h
  <= 3 + 4delta + 4h.
```
This proves f(M)>= (s-3-4h)/2. Since h<=s/16 and s>=37, this is at least s/3.

Finally q<128t s²+2t, N=q²+c+1, k=N/(2t). For s>=37, k<=9000 t s^4, so s>= (k/(9000t))^(1/4). Letting s grow through odd integers proves the asserted uniform asymptotic lower bound.

## Scope and reproducibility

This is wholly analytic. The arithmetic-only diagnostic [padded_target_capacity_agent34.py](../sims/padded_target_capacity_agent34.py) checks every capacity and inequality for t=1..100 and odd s=37..201 (8,300 cases); these checks do not replace the proof and no gigantic complete graphs were materialized. Compare [Agent51's even-target halving theorem](even-target-halving-agent51.md): for t divisible by 4, 1/4 exceeds 1/2^(v_2(t)+1); at t=2 mod 4 it matches that exponent; at odd t the earlier square-root construction remains stronger. This proof concerns complete graphs, not the bipartite Conjecture 6.1. Optimal exponent and general upper bounds remain open. No new distinct original-problem count for this companion.
