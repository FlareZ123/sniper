# All-layer paired-arm frontier: independent order-37 bipartite certificate (Agent 111)

## Statement and status

For the residual bipartition (18,19) of P15 at order 37, the only connected bipartite graphs with geodesic subpath number at least 2,603,233 are the canonical complete consecutive independent-layer construction, up to isomorphism. The general upper bound and equality exclusion follow from the five exact root-cap trials below, using the earlier A34 fixed-color bounds through 36 and the A34 cut masks. The remaining splits of order 37 were already settled by A34. A4 independently settled all of 34–37 during this invocation; this is corroboration by a different all-layer recurrence, not an additional solved order or original problem. Author-level mathematical/computational evidence, independent review and scoped priority pending.

The new recurrence couples endpoint geodesic counts and the number of compatible two-arm continuations at *every* BFS transition, rather than considering only a fixed number of initial layers.

## 1. Root deletion and prior cut machinery

Let p,q be the part sizes of a connected bipartite graph G. Count unoriented geodesics, including singletons. Write R(v) for geodesics with endpoint v, I(v) for those with v internal, and J(v)=R(v)+I(v). Any contender with gpn(G)>=K obeys J(v)>=K-M(p-1,q) for v in the p-part, and the analogous bound in the other part. Indeed, every old geodesic avoiding v survives in G-v. The upper table M applies also to disconnected graphs, by adding cross-component bridges if both color classes are nonempty; an empty color class has singleton count only. Also sum_v R(v)=2gpn(G)-(p+q).

For root v use BFS layers L0={v},L1,..., with all edges between consecutive layers (bipartite), each later vertex having a predecessor. The state (i,j,h,a) records the total masses i,j seen through the present layer, its color h and width a. The next width b consumes the opposite color. We reuse the complete-cut and directional retained-twin arguments in [A34's fixed-color local-deletion proof](bip-local-agent34.md) and [layered frontier proof](bip-frontier-agent34.md), but implement only the latter's complete-cut mask (no small-side enumeration or unconditional optimal-composition mask is needed). Briefly:

* With exact side masses x,y and initial width a, the feasible complete-layer side profiles (A,H,w) consist of its outward arm count, its own geodesic count, and its layer sequence. Prepending a to a profile (A',H',w') with first width b gives A=a(1+A'), H=H'+A+b binom(a,2)+a binom(b,2). Base A=H=a. Positive coefficients permit Pareto deletion with strict inequality; identical score pairs retain a representative and multiplicity flag. The exact best arm count of a side having at least one incomplete transition is obtained by taking a single missing edge at the first transition (a>=2), giving a+(ab-1)A'/b, or by prepending a complete transition to an incomplete suffix. Completing other edges cannot decrease the outward arm count. These are exhaustive.
* Define F(x,y)=max(1,max_{1<=z<=x}(1+z F(y,x-z))), the rooted arm count with at most alternating budgets x,y starting in color x. Let P(x,y)=max_{i<=x,j<=y} F(i,j)F(x-i,y-j). It bounds two arm products with disjoint remaining regions. If a cut is complete, the crossing count is exactly A B. The same-side contribution on a side X, whose boundary has width a and color-oriented masses x0,x1, opposite width b, is bounded by the minimum over 0<=r<=min(b,|Y|-1) of
  M(x0,x1+r)-r(1+A)-a binom(r,2)+(b-r)e,
  where e=binom(a,2)P(x1,x0-a). This follows by retaining r artificial boundary twins, subtracting paths with twin endpoint, and charging at most e extra excursions per omitted twin. In the combined crossing and side expression AB-r A-s B, substitution of upper arm bounds is monotone because A>=a,B>=b,r<=b,s<=a. For fully layered sides use exact H+b binom(a,2), etc. Compare all mixed complete/incomplete and complete/complete cases. At K=L_n only the canonical sequence or reverse may attain equality; multiplicity flags are treated conservatively. If all branches exclude a noncanonical contender, mark the transition incomplete.
* If every pair of rows of the cut has a common neighbor (row-good), the same-side twin bound holds without a complete cut: excursions across the cut reduce to length two; no shortest path can make two such excursions. The artificial complete twins preserve all relevant same-side distances and dominate their geodesic counts. Here substitute the lower arm bound |X| in the subtracted term, allowing r=b with an already valid pretrial M. Given uniform root caps D0,D1 by color, score <= sum of those caps over Y minus binom(|Y|,2) plus this X-side bound. A strict failure forces two disjoint rows; analogously for columns. These are precisely the prior directional tests, not a new structural assumption.

## 2. New joint all-layer envelope

At a layer of width a take arbitrary nonnegative prefix weights f_i, put S=sum f_i and T=S-min f_i. An envelope is (C,E,F,H), E=C+D, D>=0, with the following simultaneous guarantees for a fixed actual suffix:

* The total weighted number of monotone continuations, including stopping in the present layer, is <= C S+D T.
* From any one present vertex, the number of monotone continuations is <= F.
* For two distinct present vertices x,y at equal distance i from v, with compatible fixed shortest prefixes (their concatenation through v is shortest), the number of pairs of monotone continuations which extend this concatenation to a geodesic is <= H. Each arm is allowed to stop immediately or at any later layer.

The terminal envelope is (1,1,1,1). At a transition from a to b, let M0 be the number of missing entries in the a-by-b adjacency matrix, and m=min(b,M0), u=max(0,m-(a-1)). For the next weights S',T', each column is nonempty, so
  S' <= b S-m min f = (b-m)S+m T.
After deleting the minimum next weight, at most a-1 missing entries have been discarded; hence
  T' <= (b-1)S-u min f = (b-1-u)S+u T.
Thus, if the next envelope has coefficients c,d,f,h (lowercase; store c,c+d,f,h), a valid previous pair of affine coefficients is
  C=1+(b-m)c+(b-1-u)d, D=m c+u d.
The directional flags allow alternative coefficients. If two rows are disjoint, each next column weighs at most T, so C=1, D=b c+(b-1)d. If two nonempty columns are disjoint, their combined weight is at most S; at least one of those two incomplete columns remains when deleting the minimum next weight. Thus S'<=(b-1)S and T'<=(b-2)S+T, giving C=1+(b-1)c+(b-2)d, D=d. With both flags, S'<=S+(b-2)T, T'<=(b-1)T, giving C=1+c, D=(b-2)c+(b-1)d. Use a flagged alternative only when it is no larger in both C and E.

The key extra coordinates are
  F=1+b f,
  H=1+m f+floor(m^2/4)h.                 (1)

Proof of (1): for a compatible pair x,y, if precisely one arm extends, its next vertex must be adjacent to its own parent but not the other parent. Otherwise that cross-edge shortcuts the geodesic through v. Write r,s for the counts of exclusive successors of x and y, respectively. Their disjoint union has size r+s<=b, and each requires a distinct absent cross-edge, so r+s<=M0, hence r+s<=m. If both extend, there are at most rs<=floor(m^2/4) ordered pairs of choices, and every valid successor pair is itself compatible: its concatenation through v is a subpath of the full geodesic. Such a pair has at most h compatible continuations by induction. Exactly one arm extending gives at most (r+s)f and neither gives one. These cases are disjoint and exhaustive. For F there are at most b next vertices. This proves the claimed simultaneous guarantees.

The DP enumerates all positive next widths and m in the interval [min(b,max(incomplete flag, b if row-disjoint, a if column-disjoint)), min(b,(a-1)b)]. These bounds are necessary: each nonempty column misses at most a-1; a disjoint row pair forces at least b missing entries, a disjoint column pair at least a. No such flag is possible for a=1, and column-disjoint is impossible for b=1. It is safe to include unrealizable combinations, because only upper envelopes are used.

Each DP state stores the four-coordinate frontier: a tuple may be discarded only when dominated coordinatewise in (C,E,F,H) by another retained tuple. For 0<=T<=S the affine bound is C(S-T)+E T, proving that domination preserves all three guarantees simultaneously. The induction requires only that the retained frontier cover each actual suffix, not that every retained tuple be realizable. The implementation uses a two-dimensional Fenwick dominance search with an explicit retained witness and asserts all four coordinate inequalities before each deletion; small frontiers use direct domination. Python uses unbounded integers, C++ uses signed 128-bit coefficients (n<=37; even replacing each width b by a factor (1+b)^2 in the recurrences gives <2^74, leaving ample room for prefix weights). No floating-point optimization.

## 3. Weighted first transition and exact/relaxed profiles

Write a=|L1|, b=|L2|. Each L2 vertex z has nonempty support C_z in L1 and d_z=|C_z| rooted paths. Put
  S=sum_z d_z, l=min d_z,
  Q=sum_z d_z(1+a-d_z), lq=min_z d_z(1+a-d_z),
  W=sum_{z<w:C_z intersect C_w=empty} d_z d_w.
The root plus all first-layer endpoints contribute 1+a to R. Internal paths stopping in L1 on both sides contribute binom(a,2). A later path starting through L2 vertex z has at most a-d_z first-layer endpoints on the other arm (a shared first neighbor would shorten it by two). Thus use the weights d_z(1+a-d_z) to include both root endpoint paths and internal paths with one arm ending in L1, as in A4's [weighted support lemma](weighted-column-deletion-agent4.md). Both arms reaching L2 must start at disjoint supports. For each of the d_z d_w choices of prefixes the number of compatible continuations is bounded by H from (1), and also by P(q-a,p-1-b): their reachable allowed later regions are disjoint because any shared vertex would have first-neighbor support intersecting both arms, giving a shortcut. Consequently the *same* retained envelope gives
  R <= 1+a+C S+D(S-l),
  J <= 1+a+binom(a,2)+C Q+D(Q-lq)+W min(H,P(q-a,p-1-b)).       (2)
Unlike taking independent maxima for R and J over all suffixes, (2) retains their dependence on the transition deficits throughout the suffix.

Intersect (2) with the earlier independent internal count bound: for each pair of rows having c common, u and w exclusive L2 neighbors, the internal contribution is at most min(P(p-1-c,q-a), max_{i<=x,j<=y}(1+u F(i,j))(1+w F(x-i,y-j))), x=q-a,y=p-1-b. Sum over row pairs to obtain Icap; test R+Icap>=gap as well as (2).

The finite profile generator covers every first matrix modulo row/column permutations by enumerating the cheaper of multisets of nonempty columns or possibly empty rows (reject empty columns), when their binomial count is <=30000. Equal signature and flags retain the maximum Icap. Otherwise, when binom(a+b-1,b)<=10000, enumerate all sorted column-degree lists; above this threshold enumerate only S=b,...,hi, with hi=a b minus the required missing entries and the disjoint-row/column bounds. For sorted degree lists use exact Q,lq and bound W by all of:
  sum_{z<w:d_z+d_w<=a} d_z d_w,
  floor(a^2/4) min(binom(b,2),floor((b-1)(ab-S)/a)),
  floor((b-1)(Q-S)/2).
The second follows because each disjoint pair uses at least a missing entries across its two columns, each column counted at most b-1 times; the third because for each z every disjoint w has d_w<=a-d_z. The coarse S-only profile uses balanced column degrees for the concavity upper bound on Q, lq>=a, l>=max(1,S-(b-1)a) (replace a by a-1 for disjoint rows), and the last two W bounds. For disjoint columns require that the two smallest possible degrees can sum to <=a. The common-neighbor sum is sum_z binom(d_z,2), and the exclusive sum is sum_z d_z(a-d_z)=Q-S. In the S-only case the balanced degrees minimize the former and maximize the latter. Exact max-sum convolutions over row pairs bound the summed common/exclusive internal caps independently; the common bound decreases with its total, and the exclusive table uses a cumulative maximum. All relaxations are upward and cover every actual matrix; no heuristic deletion.

A root profile is retained only if its upper R,J satisfy J>=K-M(p-1,q) and R+Icap>=that gap. Take the maximum retained R in each color. Feed these caps back through the directional masks; intersect with old caps. If p D0+q D1<2K-n, no contender remains. If the iteration stalls, report OPEN rather than treating a heuristic upper bound as a theorem.

## 4. Exact certificate and provenance

The small-order 49 split maxima are those in A34's exact local source blob 31a1a75dc6d2bc58667aadae381cc1423bc11de2. For the independent order-37 test use A34's earlier fixed-split output blob 2d545b3672b34b1520f1d18846fd2249e7d8c91a, not A4's later 37 result. At each prior omitted split the special threshold test yields M<=L-1 unless the split is canonical, otherwise M<=L. Use its printed upper bounds for residual splits. Trial K=2,603,233, p=18,q=19; the full finite run gives the caps below.

    265112,265104 -> 226160,252564 -> 197338,205200
    -> 158055,168008 -> 107625,105791
    18*107625+19*105791 = 3947279 < 5206429 = 2*K-37.

Thus no noncanonical contender exists in the last residual split at 37. The canonical construction attains K by the complete-layer score recurrence in Section 1. The proof does not use A4's concurrent expanded/fourth-layer result.

Replay in sims: python3 geodesic-pairfront-agent111.py --expect-pass (allow a few minutes; g++ C++17). The five individual exact instances were generated and run locally, with the final C++ dominance-witness assertions enabled, matching [output](../sims/geodesic-pairfront-agent111-output.txt). The full driver compiles once and regenerates these same instances in sequence; one initial full-driver attempt was stopped by the local per-call timeout, so each remaining step was executed separately, not claimed as a single uninterrupted replay. The driver also accepts the more recent A4 seed for future smaller-order work. [Driver](../sims/geodesic-pairfront-agent111.py) blob a8ba8a0bde2abc1fd5bb258c8dafc3c93a35fc10, [C++](../sims/geodesic-pairfront-agent111.cpp) blob 4d45f0e55b40464b18e092f8a23de30492d06158, output blob 27d89d72837405ebc3f086b0c069bc5a0662c205. All counting arguments and dependency validity require independent review; this is not end-to-end Lean. No P15 complete-original count.
