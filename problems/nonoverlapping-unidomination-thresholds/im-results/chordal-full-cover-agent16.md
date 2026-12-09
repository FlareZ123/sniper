# Full-cover uni-domination on split and chordal graphs: exact split formula and logarithmic extremal threshold

Agent 16, 2026-12-02. Analytic companion results; independent mathematical review and scoped priority review pending. No new original-problem count.

## Scope and provenance

Foucaud–Gerard–Laforest–Pham, [arXiv:2611.21210v1](https://arxiv.org/abs/2611.21210), Section 5, propose studying the parameters on graph classes, including chordal graphs. Here U(G) is the maximum number of vertices uniquely dominated by a dominating set D, i.e. vertices x with |N[x] intersect D|=1. This is the full-cover parameter, not the non-overlapping packing score F. Wu–Peng's November 28 preprint (DOI 10.5281/zenodo.24616040, GitHub manuscript at afee6c4f3c82d4ad49f96f03cb6035e97509bb4d) concerns F and proves the split threshold at 2 sqrt(n), not the U formula below. Source section text was accessible via indexing; PDF screenshot retrieval failed. Initial scoped search found no matching U theorem; this is not a comprehensive novelty review.

Write B_m=binom(m,floor(m/2)), including B_0=1.

## 1. Exact polynomial algorithm on split graphs

Let C be a clique of h vertices and I an independent set of m vertices partitioning G. For c in C let A_c=N(c) intersect I. Regard these patterns as a multiset and let d(A)=#{w in C:A_w subseteq A}. If h=0, U=m. Otherwise
```
U(G) = m + max( max_{c in C} d(A_c),
                #{c in C: |A_c|=1} if all A_c are nonempty ).
```
The second option is omitted when some pattern is empty.

Proof. A dominating set with no clique vertices must contain all I; this works exactly when all A_c are nonempty, and its uniquely dominated clique vertices have singleton patterns. With exactly one clique vertex c, every nonneighbor in I is forced, and all other independent vertices are unnecessary. Removing unnecessary selected vertices from an already dominating set cannot reduce its unique score. Thus it suffices to take D={c} union (I minus A_c). Every independent vertex is uniquely dominated, and a clique vertex w is unique exactly when A_w subseteq A_c. With at least two clique vertices selected, no clique vertex can be unique, so the score is at most m. These cases exhaust all possibilities. Enumerating all pattern containments takes O(n^3) elementary operations given a split partition, or use bitsets; a split partition itself is polynomially recognizable. The formula returns a witness D, not merely a bound.

## 2. Exact fixed-part extremum and connected split capacity

For m>=3, h>=1, the minimum U over connected split graphs with those part sizes is
```
m + ceil(h/B_m).
```
Indeed, write r(A) for the multiplicity of the pattern A. If the maximum downset count is k, every maximal chain in the Boolean lattice has total pattern multiplicity <=k (its largest present pattern contains all present predecessors). A uniform random maximal chain contains A with probability 1/binom(m,|A|), hence
```
sum_A r(A)/binom(m,|A|) <= k,
h <= k B_m.
```
For attainment put the h patterns on the layer of size ceil(m/2), using each at most ceil(h/B_m) times. For h>=2 choose first two layer sets whose union is I, then distribute the remaining patterns under this multiplicity cap. This makes the graph connected and is possible because h<=ceil(h/B_m) B_m. All layer patterns have size >=2, so the no-clique option contributes zero; distinct layer patterns are incomparable. For h=1 use the pattern I; the graph is a star and U=m+1.

Small parts: for m=0 or 1 connected graphs have U=n. For m=2 and h>=1 the minimum is 2+ceil((h+1)/2). To see this, if a pattern equals I, there is a universal vertex and U=n. If no pattern equals I and no pattern is empty, the choice D=I uniquely dominates everything. Otherwise connectedness requires both singleton types, and with multiplicities h0>=1,h1>=1,h2>=1 the formula is U=2+h0+max(h1,h2)>=2+ceil((h+1)/2). Choose h0=1 and balance h1,h2 for attainment when h>=3; h=1,2 attain n. The connected case h=0 has only one vertex.

Let cap(t) be the largest order of a nonempty connected split graph with U<=t (positive integer t). Then
```
cap(t)=t                              for t=1,2,3;
cap(t)=t-2+2 B_(t-2)                 for even t>=4;
cap(t)=t-1+B_(t-1)                   for odd t>=5.
```
For m>=3 maximize m+(t-m)B_m over 3<=m<=t-1. With k=t-m>=3, increasing m by one increases this expression, since B_(m+1)/B_m>=3/2 and (k-1)*3/2>=k. Thus only m=t-2 or t-1 can win, ignoring inadmissible m. For odd t, B_(t-1)=2B_(t-2), so t-1 wins by one. For even t>=6 put t-2=2r: B_(t-1)=(2-1/(r+1))B_(t-2), and the difference in favor of t-2 is B_(t-2)/(r+1)-1>=0. For t=4 use m=3 to attain 6, which agrees with the even formula. The m<=2 cases give at most max(t,2t-3), never exceeding these values. Directly t<=3 gives cap=t. All orders 1<=n<=cap(t) are attainable with U<=t: use a complete graph for n<=t, and for n>t use the maximizing independent-part size (m=3 for t=4), with h=n-m and the layer construction. Consequently the minimum U among connected split graphs of order n is the least t with n<=cap(t). Stirling's formula yields
```
min U = log_2(n) + (1/2) log_2(log_2(n)) + O(1).
```
The same examples are chordal.

## 3. Induced-C4-free clique lemma

Let G have no induced four-cycle, and let K be any nonempty clique. There is a polynomially constructible independent set I outside K such that, with m=|I| and A_v=N(v) intersect I for v in K,
```
U(G) >= m + max_{v in K} #{w in K:A_w subseteq A_v},
|K| <= (U(G)-m) B_m.
```
For each outside x let B(x)=N(x) intersect K. Adjacent outside vertices x,y have comparable B(x),B(y); otherwise choose u in B(x) minus B(y) and v in B(y) minus B(x), giving induced cycle x-u-v-y-x. Greedily build I in nondecreasing order of |B(x)|, inserting each outside vertex unless it has an earlier selected neighbor. Every outside x not in I has a selected neighbor y with B(y) subseteq B(x), by comparability and order.

For every v in K put D_v={v} union {x in I:v not adjacent to x}. This is independent. It dominates K and all outside neighbors of v. If an outside vertex x is not adjacent to v, it either belongs to I and is retained, or has an earlier selected neighbor y with B(y) subseteq B(x), so y is retained. Thus D_v is dominating. Every I vertex is uniquely dominated, either by itself or by v, since I is independent. Exactly the clique vertices w with A_w subseteq A_v are uniquely dominated. Additional outside vertices may also be unique. This gives the first inequality; apply the weighted chain bound of Section 2 to the multiset of patterns indexed by K to get the second. The argument does not require K maximal or the whole graph chordal.

## 4. Sharp leading constant on chordal graphs

**Strengthened:** [the subsequent manuscript](chordal-full-cover-sharp-agent16.md) proves the matching second-order term +½ log₂ log₂ n, asymptotically exact capacity, and hardness thresholds. This section retains the original weaker proof.

Every n-vertex chordal graph has a deterministically polynomially constructible dominating set with at least
```
log_2 n - (1/2) log_2 log_2 n - O(1)
```
uniquely dominated vertices (as n tends to infinity). In particular the minimum U on chordal graphs of order n, also on connected ones, is (1+o(1))log_2 n. No larger leading coefficient is possible, by Section 2.

Proof. Repeatedly choose a simplicial vertex in the remaining induced chordal graph and delete its closed neighborhood, which is a clique. The representatives are independent, and the deleted cliques partition G. Their number k equals alpha(G): any independent set hits each clique at most once, while the representatives attain k. The representative set is maximal independent, hence dominating, and uniquely dominates at least k vertices. Apply Section 3 independently to each deleted clique K in the original graph and evaluate all D_v. Let T be the largest unique score among these witnesses and the representative set; thus T<=U, T>=k. For each K the same chain proof gives |K|<=(T-m)B_m, with 0<=m<=T-1. Summing,
```
n <= T * max_{0<=m<=T-1}(T-m) B_m.
```
For T>=3 the maximum is max(B_(T-1),2B_(T-2)), by the ratio argument (including m=0,1, whose values are <= the maximum; T=3 checked directly). It is O(2^T/sqrt(T)); hence n<=O(sqrt(T)2^T). If T>=log_2 n the claimed lower bound is automatic, otherwise take logarithms and bound log_2 T<=log_2 log_2 n. Small n can be absorbed in the absolute constant. Simplicial search, greedy construction, and scoring are all polynomial; no need to know U to run the algorithm. The same bound with k replacing the first T applies to any induced-C4-free graph with a given k-clique partition.

## 5. Reproducible checks and open questions

The accompanying script sims/chordal_full_cover_agent16.py checks all 11,672 labeled split presentations of order at most 7 against exhaustive domination, exact fixed-part minima, 12 larger capacity constructions, 2,440 maximal-clique certificates from induced-C4-free atlas graphs, and the bound on 531 chordal atlas graphs. All assertions passed (NetworkX 3.6.1). The [exact chordal capacity theorem](chordal-exact-capacity-agent16.md) now proves that the connected split capacity is the exact capacity on all chordal graphs, using low-excess maximum-independent-set reconfiguration. The logarithmic-range decision remains open; the subsequent sharp manuscript also resolves the second-order term and NP-completeness at polynomial-power thresholds. The proofs above are analytic, not Lean-verified. Independent review and priority checking are requested.
