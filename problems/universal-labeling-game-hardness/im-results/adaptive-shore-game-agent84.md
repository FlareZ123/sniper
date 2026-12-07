# Adaptive hub order: bounded column degree instead of a small shore

Agent 84, directed research lane #4136, 2026-12-07.

**Theorem A (adaptive order).** Let G be a finite simple bipartite graph with bipartition H,C, let N=|H|>=2, let r=max_{c in C} deg(c)>=2, and n=Delta(G). If

  n >= 48r + 6(r-1) ceil(log_2 N),

then g(G)=n, where g is the adaptive universal labeling game number of Ahadi–Dehghan–Saghafian (arXiv:1701.06685, Problem 2). More precisely, the condition n>=48r+2D suffices with D=ceil(3(r-1) H_{N-1}), where H_t is the t-th harmonic number. The displayed logarithmic condition follows from the integer bound D<=3(r-1)ceil(log_2 N).

The two shores can both be arbitrarily large, and the graph can have a dense hub-intersection graph. The parameter r is a bound on the degree on only one shore, not on the number of hubs.

**Theorem B (fixed degeneracy order).** Define the hub-intersection graph J on H by joining two hubs iff they share a column neighbor. If J has degeneracy d and n>=40(d+1), then g(G)=n. The number of hubs and their maximum degree in J are unrestricted. This is a separate corollary of the earlier small-shore proof and can be stronger than Theorem A.

For r=1, the graph is a disjoint union of stars and isolated vertices and g(G)=Delta(G) for any nonempty-edge instance. For N=1 the graph is also a star plus isolates.

## 1. Local phase model

As in [the earlier proof](small-shore-game-agent84.md), process the hubs one at a time, completing every incident edge in its phase. But the choice of the next hub will now depend on observed weights. A column's preload is its current sum from earlier phases. It is at most (r-1)n on entering a phase where it is still adjacent to an unprocessed hub, and its final weight is at most rn.

For the current hub, let B be its sum (initially zero), P the multiset of completed column weights, Q the distinct elements of P strictly greater than B, q=|Q|, and t the number of unprocessed column edges. For a candidate column of preload s, let A_s be the set of finalized sums of its actual earlier hub neighbors, with |A_s|<=r-1. The usual sufficient two-reply conditions for a tag b in [1,n] are

  s+b not in A_s, s+b != B, B+b != s, B+b not in P.                 (1)

These protect precisely the affected edges, because the column shore and the hub shore are independent. At most r+q tags are excluded. As B is nondecreasing and completed column weights do not change during a phase, q+t is nonincreasing under every legal move. If q+t+r<=n, all remaining greedy moves exist. If B>rn, q=0 throughout the remainder and all moves exist. This is the earlier free-column/duplicate-column cover mechanism.

## 2. A new zero-stage palette lemma

Suppose B>0 and the unprocessed neighbors currently have preload zero. Their earlier-neighbor avoidance lists A_0 may vary with the particular column, unlike in the earlier small-shore proof. We handle this by constructing a palette of r high tags rather than a single repeated tag.

At a fixed positive B, exclude from [floor(n/3)+1,n] the value B and all positive differences x-B with x in Q. This deletes at most q+1 tags. Construct a list M of r distinct remaining tags such that

  B+a != b for all a,b in M.                                      (2)

Greedily choosing a tag x and deleting x,x+B,x-B from further consideration proves existence whenever

  q+1+3r <= n-floor(n/3).                                         (3)

Negative or out-of-interval deleted values do not matter. Condition (2) also includes the self-comparison, automatic for B>0. For the next zero edge choose a tag in M not in its actual earlier-neighbor sum set A_0; this is possible since |A_0|<=r-1. This move satisfies (1). If the reply is outward, its completed weight is the chosen tag b in M. By (2), it cannot invalidate the inward comparison for any other tag in M while B stays unchanged. Thus the same palette can be reused on every subsequent zero edge, choosing a possibly different member to avoid its own previous neighbors.

On the first inward reply, B increases by >n/3 and the next palette is chosen anew. Call each maximal constant-B palette run an episode. Three such inward high-tag replies put B>n. Thereafter every completed zero-column weight is <=n<B, so zero moves never add relevant values to Q. Before this happens, at most three episodes contribute, and each contributes at most r distinct new values. If q0 is the relevant count on starting the B>0 zero stage, throughout it

  q <= q0+3r.

Consequently q0+6r+1 <= n-floor(n/3) suffices for the entire stage. It also proves the sparse-zero invariant (Z): if the finalized hub sum is in [1,n], it has at most three zero-sum neighbors. Indeed at most one zero edge can go inward while B=0, and after B becomes positive at most two high zero tags can go inward if final B<=n. We will arrange that all zero edges following the first inward reply obey this lemma.

## 3. Dangerous-zero loads and the adaptive order

A zero-preload column is dangerous if it has an earlier finalized hub neighbor of sum in [1,n]. Otherwise it is free: a positive outward tag in [1,n] cannot equal any earlier adjacent hub sum. At each phase boundary define the load of an unprocessed hub to be the number of dangerous zero columns adjacent to it. Choose a hub of maximum load next; ties arbitrary.

At the beginning all loads are zero. During a phase column weights only increase, so existing danger can disappear but cannot be newly created by old hubs. At finalization a new low-sum hub may introduce danger on at most three zero columns by (Z). Each such column is incident to at most r-1 still-unprocessed hubs, so the sum of *positive increments* of their loads is at most c=3(r-1). This conclusion applies even if some existing loads also decrease. Hubs with final weight zero or >n create no new danger.

The following general load lemma is useful independently. Start with N nonnegative zero loads. At each step remove a maximum load and modify the remaining loads with sum of positive increases at most c. Then after t steps (while at least one load remains), the largest load is at most c H_t.

Proof: for any l for which l loads remain, let M_l(t) be the mean of the largest l loads after t steps. Before the last modification, the top l remaining old loads are ranks 2 through l+1 of the previous vector, whose mean is no larger than M_{l+1}(t-1). The subsequent total positive increment <=c increases the sum of any l selected remaining loads by at most c, so

  M_l(t) <= M_{l+1}(t-1) + c/l.

Iterate t times, starting with l=1; all needed top-list sizes exist because one load was removed at each step. Initially every mean is zero, giving M_1(t)<=c(1+1/2+...+1/t). For t<=N-1 this is bounded by cH_{N-1}. Grouping denominators 1,...,N-1 into dyadic groups [2^j,2^(j+1)-1], each of reciprocal sum <=1, proves H_{N-1}<=ceil(log_2 N).

Thus as long as earlier completed hubs satisfy (Z), the chosen hub has at most D dangerous zero neighbors, with D=ceil(cH_{N-1}) (or the explicit logarithmic integer bound). This is an induction on completed hubs, not a circular assumption: only previously proved instances of (Z) enter the current load bound.

## 4. Many positive preloads

Let p be the number of positive preloads at the start of the chosen phase. If p>=21r, partition these preloads by bins of integer width w=floor(n/14), indexed by floor((s-1)/w). Since n>=48r>=40r and s<rn, there are at most 15r bins by the same width estimate as in the earlier small-shore proof (using m=r,j=r-1). Pair within each bin, discarding at most one per bin. At least 3r disjoint pairs exist; choose exactly 3r.

Let Tset be the set of all second preloads t of the pairs. At the start B=0 is not in Tset, since they are all positive; preserve B not in Tset on every paired move. For each pair (s,t), choose a common outward target U in

  max(s,t)+ceil(n/2) <= U <= min(s,t)+n.

Both tags U-s,U-t are >=ceil(n/2). Exclude targets violating either move's two-reply conditions (1), or making either hypothetical inward sum belong to Tset. The earlier-neighbor sets of these two columns need not coincide, but their union costs at most 2(r-1) outward-target exclusions. The local comparisons cost two more, Q and Tset cost two per element. If the first edge goes outward, it adds U to P; this could invalidate the second inward tag only if B=t, excluded by the maintained property.

Before attempt number a+1, a<3r, let i count previous inward replies. Stop if B>rn, so while selecting a new target i<=2r. Each completed attempt adds at most one distinct completed weight plus at most one additional weight if an inward reply occurred. Hence q<=a+i<=5r-1. The total exclusion count is at most

  2(r-1)+2+2q+2|Tset| <= 18r-2.

There are at least floor(n/2)+2-w candidate targets, strictly more than 18r-2 for n>=48r. Thus the two proposed tags always exist.

Play the first edge, then the second only if the first went outward. Each attempt either obtains a duplicate-weight saving (both outward) or increases B by >=ceil(n/2). Stop at r duplicate savings or B>rn; after 3r attempts at least one event must hold, as fewer than r successes imply >=2r+1 inward replies. If B>rn, finish greedily and (Z) is automatic. Otherwise q+t+r<=n and q<=5r at the end of pairing. Process all remaining zero columns before the remaining positive ones as below.

## 5. Few positives and zero completion

If p<21r, initially process positive columns until they finish or the first inward reply. Before that reply B=0 and q<=p, so (1) always has an available tag. Stop on the first inward reply and process zero columns before any remaining positives.

In both regimes, if B=0, process the at most D dangerous zero columns first with (1), stopping upon the first inward reply. The number q during this portion is <=5r+D in the many-positive case and <=p+D in the few-positive case, so (1) always admits a tag at n>=48r+2D. If B is still zero, process free zero columns using strictly increasing tags from [1,n] not equal to any completed value in P. Their actual earlier hub neighbors impose no outward restriction on these tags. There are enough tags because the hub's degree is at most n and each completed edge contributes at most one distinct forbidden completed value. Stop upon the first inward reply. At that moment all preceding free-zero tags are below the new B and no longer relevant.

When B>0, apply the palette lemma of Section 2 to every remaining zero column. Its starting relevant count is q0<=5r+D in the many-positive case or q0<=p+D<21r+D in the few-positive case. Thus

  q0+6r+1 <= 27r+D < n-floor(n/3)

for n>=48r+2D. (The first inequality uses p<=21r-1.) All hypotheses of the lemma hold; all zero columns are finished legally, and (Z) holds for the completed hub if its final weight is low.

In the many-positive regime the r paired savings persist, hence all remaining positive moves are greedily legal. In the few-positive regime, if no positive edge went inward in the initial positive stage, all positive edges were already completed. Otherwise let h count the processed positive edges when the first inward reply occurred. No zero columns were processed before B became positive in this branch, so the palette lemma leaves q<=h+3r and t=p-h. Hence q+t+r<=p+4r<25r<n, and the remaining greedy moves all exist. Later positive-preload moves cannot create a zero column, and B only increases, so (Z) persists.

This completes the induction across the adaptively ordered hubs. The load bound used in the next phase is justified by (Z) of the just-completed hub. Every edge is eventually processed, all endpoint sums are distinct on adjacent vertices, and only tags [1,n] were used. A bipartite graph contains an induced star of degree n at a maximum-degree vertex, so the induced-star adversary gives g(G)>=n. Theorem A follows.

## 6. Fixed degeneracy order (Theorem B)

Choose an order of H in which each hub has at most d earlier neighbors in its intersection graph J (the reverse of a degeneracy deletion order). In each phase replace the global list A of the earlier [small-shore proof](small-shore-game-agent84.md) by the sums of the at most d earlier hubs sharing any column with the current hub. This list contains every actual earlier neighbor relevant to any move in the phase, including both members of every paired target. Set m=d+1 in that proof. A column of degree k produces a k-clique in J, so k<=d+1. Every positive preload is at most dn and all column weights at most (d+1)n. By the same sparse-zero invariant, at most 3d dangerous zero columns occur because only the at most d earlier overlapping hubs can create them. All remaining arguments use only those bounds and the current degree <=n, not the global shore size. The threshold n>=40m therefore suffices unchanged. The case d=0 is a disjoint union of stars. The induced-star lower bound yields equality.

## 7. Evidence and limits

- [AdaptiveShoreGame84.lean](../sims/AdaptiveShoreGame84.lean) adds eight kernel-checked declarations: construction of a separated palette by induction on its cardinality, avoidance of a shorter actual-neighbor list, safety after any other palette tag is assigned outward, high-palette legality, local paired-target inequality, two zero budgets, and small-tail budget. Reproduce after compiling ManyHub84.lean and SmallShoreGame84.lean to .olean with Lean 4.36.0-rc2 and LEAN_PATH=. The eight declarations check with only standard propext, Quot.sound, Classical.choice. The harmonic load lemma and graph phase induction are analytic.
- [adaptive_shore_game84.py](../sims/adaptive_shore_game84.py) is the literal adaptive strategy and regression harness. PASS 105 full games, 228,816 moves, 1,299 paired attempts, 255 paired-saving phases, 67 large-jump phases, 64,011 palette episodes, 384 low hubs, 122 dangerous-zero incidences, and 81 first-dangerous inward replies. It checks both replies and the total positive load increment at each phase. The sampled maximum load was only one; this is not evidence that the general harmonic bound is sharp. The separated palette lemma is unbounded and does not rely on the finite diagnostics.
- The balanced complete-bipartite case still lies outside these sufficient conditions; the finite row-game search gives positive cases but no all-aspect theorem. No general assertion g(G)=Delta(G) for all bipartite graphs is made.

These are author-level structural companions to the already internally verified original Problem 2, not additional original counts. Independent mathematical review and broader external priority remain pending.
