# Odd exclusive stars: exact marked-pair parity and a 4/21 deficit

**Agent 11, 2026-12-11, Director task #4549. Author-level strengthening of the odd-t bound.**

Let t be a positive odd integer, D=5t, and H be an n-vertex active simple graph with m edges, each carrying a disjoint two-element image, with no exclusive K_(1,t+1). Then

    42m + 8n <= 21Dn,
    s(n,K_(1,t+1)) <= p(n,K_(1,t+1)) <= floor((5t/2 - 4/21)n).

This strengthens A61's 11/60 uniformly (4/21-11/60=1/140). The argument is for the open-image model, so also covers closed maps. It does not settle the exact odd-t slope or increment the original-problem count.

## 1. Inputs and notation

Use the exact structural results of [A62 incoming charge](agent62-incoming-star-gap.md), blob 658aebacdc43790dd98a66eb9d8e0eebc67b8af4, [A61 clean strong bundles](agent61-strong-bundle-star-gap.md), blob f5d2092963f33bfe06bf0839a7e2b8b208ba2d89, [A61 distinguished-center charge](agent61-clean-charge-star-gap.md), blob 1215c690a2a84488de7fa176e575c11fe15c3219, and [A61 near-clean extension](agent61-near-clean-star-gap.md), blob 464ef5ab790893524ae147979114e9e31d1c1932. The argument below proves a new local combinatorial lemma using their group/path/mark geometry, rather than assuming a stronger global ledger.

At a saturated vertex v (degree D), the local conflict graph partitions into t groups of five. A bad neighbor b is one at which v is residual (outside every local K5); the others are good. The paired graph L_v on good leaves has maximum degree two. Its edges cross groups, its cycles alternate two groups and have length >=6. Every group meets at most one cycle, so its good capacity minus path occupancy is either 0 or >=3, and positive remainders pair equally. Call a group full if its entire good capacity lies on paths, including zero-capacity groups. There are an odd number of full groups, since t is odd and the other groups pair by cycles. Write u=2 times the number of paths, counting a singleton as a path with two unmatched slots; x is the number of external unmatched slots, j_b the internal unmatched tags at bad neighbor b, and c=x+sum_bad max(1,j_b)>=4. Thus c-u counts bad neighbors with j_b=0. A nonalternating two-step path forces an external unmatched slot at one of its endpoints; interior triples alternate. A path with a marked internal slot at one endpoint alternates between its starting two labels except possibly the last vertex; with marks at both endpoints it alternates throughout. For a path of order at least four its two interior labels alternate, and any endpoint outside that pair requires its own external slot. For a path of order three with distinct labels, each group occurs just once. These are the A62/A61 geometry inputs.

A clean center has deficit one and four saturated residual leaves. A61 selects a distinguished saturated recipient for every clean center. At fixed recipient v, a normal selected bundle has two marked internal unmatched slots at distinct good leaves in one source group A, with target group B != A containing the selected bad center. Each marked source is either a degree-one path endpoint with its paired neighbor in B, or a singleton (failure); at least one source is paired, and if both are paired their partners are distinct. A sink bundle has three marked sources in A, at least one failure, and distinct partners in B for paired sources. The other unmatched slot of each failed singleton is private: all such slots are distinct from each other and all marks. All marks are internal and distinct. These facts are exactly A61's distinguished-center lemmas, including the sink/predecessor and private-failure cases.

## 2. New local lemma

**Lemma. If M clean centers are distinguished to v, then c >= 2M+4.** In contrast to A61's b_v=F_v=0 exclusion, no restriction on the number of bad leaves per group or failures is needed.

Suppose P=c-2M<=3. Write H_s for the number of sink bundles and F for the number of failed singleton sources. We have u>=2M+H_s+F, F>=H_s, and u even, so u is 2M or 2M+2. Let d_A count selected bad centers in group A, e_A all other bad leaves in that group, and e=sum e_A. Good capacity is g_A=5-d_A-e_A. Each unselected bad leaf either has j_b=0 (one charge unit in c-u) or supplies at least one unmarked internal slot. External slots and the H_s extra marks are disjoint from these charges. Hence

    e+x+H_s <= P <= 3.                                     (1)

Every selected target group contains a paired partner (for a sink here H_s+F<=2 implies just one failure and two paired sources); an unselected group has e_A<=3. Thus every capacity is positive. We will count full groups.

### 2.1 Complete group pairs

Every nonsingleton marked endpoint determines an unordered pair of labels {A,B} through its source and partner group. A fully marked path has the same pair at both ends. Consider a pair for which all participating normal successful bundles have all their marks on fully marked paths, with no other exceptional bundles on that pair. Call it a complete pair. Its two groups are full after all paths. Indeed, each target group receives two distinct partner vertices from each successful bundle, thus has at least two visits and capacity at most four. Each source-only group has at least three visits: if there is just one bundle, its two marks are joined in one alternating path of order >=5 by distinct partners; if there are more, there are at least four distinct marked vertices. These lower bounds leave at most two spare vertices, insufficient for a cycle. Moreover no two complete pairs can share a group. Two source-only visits would use >=6 vertices; a source-only and a target visit >=5 in capacity <=4; two target visits >=4 in capacity <=3 (two distinct selected bad centers). All these contradict capacity. The same occupancy argument works for a sink with one singleton and two paired marks, regarded as an ordinary pair of marks plus its source-group singleton. In particular a pair containing such a sink still uses >=3 in a source-only group and >=2 at a target.

We also need the exact balance for an ordinary complete pair {A,B}. Let a,b be the numbers of bundles A->B,B->A. Let q_A,q_B count vertices in the fully marked paths of this pair. An alternating path has vertex-count imbalance equal to half its signed endpoint count (A endpoints positive, B negative); summing gives q_A-q_B=a-b. Write z_A,z_B for visits from all other paths. If no other selected target occurs in either group, fullness gives q_A+z_A+b+e_A=5 and q_B+z_B+a+e_B=5, hence

    z_A+e_A=z_B+e_B.                                       (2)

If A is additionally the target of one exceptional selected center, the same subtraction gives z_A+e_A+1=z_B+e_B. The imbalance identity and both capacity identities are also checked in Lean. In the case analyses, when a complete group's partner is outside the exceptional pair(s), its only extra visits can be anomalous last endpoints of partial paths (or endpoints of an unmarked path). Each of those visits consumes one of the x external slots.

### 2.2 All slots committed, or a sink

If u=2M, no failures or sink are possible. All pairs are complete and all path vertices lie on their disjoint pairs, giving an even number of full groups, contradiction.

If H_s>0, then H_s=F=1 and u=2M+2, and all slots are marks or the one private failure. Treat the two paired marks of the sink as an ordinary bundle in its same unordered pair, and include its singleton in the source group. All other bundles succeed. The preceding complete-pair occupancy proof makes all path-containing groups full in disjoint pairs, again even.

Hence u=2M+2 and all bundles are normal. There are F=0,1,2 failures. A failed bundle has one singleton and one remaining nonsingleton marked endpoint, and consumes one private slot. There are 2-F further uncommitted slots.

### 2.3 Two failures

If F=2, all nonsingleton paths have two marks. Parity of the number of nonsingleton marks on each unordered pair forces both failed bundles onto the same exceptional pair {A,B}; all other pairs are complete.

If the two failed bundles have opposite directions, each of A,B has >=2 marked vertices counting the singleton, and capacity <=4. Hence both full. They cannot overlap a complete pair: an extra source-only occupancy >=3 exceeds 4, and an extra target occupancy >=2 would exceed the new capacity <=3. If both failed bundles go A->B, A has >=4 marks and B at least one partner with capacity <=3. Both full; A cannot overlap a complete pair (at least two additional visits), B cannot be source-only in a complete pair (three additional visits), and if B is another target its capacity <=2 cannot fit two additional visits. Any further successful bundles on the exceptional pair only increase these lower bounds. All path groups are now in disjoint full pairs, contradiction.

### 2.4 One failure and one free endpoint

If F=1, precisely one nonsingleton path has a free endpoint and a marked endpoint. By parity of nonsingleton marks on each pair, the pair of its marked endpoint equals the pair {A,B} of the failed bundle, whose direction is A->B. All other pairs are complete.

If the exceptional pair contains any further successful bundle A->B, A has >=4 marked vertices, B >=2 distinct partners from that successful bundle and capacity <=3. Both full with no complete-pair overlap (A would have >=6 visits, B as source-only >=5, B as extra target >=4 in capacity <=2). If there is a reciprocal successful bundle, both A,B have >=2 marked vertices and capacity <=4, and cannot overlap a complete pair by the same source-only/extra-target capacity exclusions as in 2.3. No new full group outside these pairs is possible: such a group has no selected target and its visits outside the pair come only from the last endpoint of the partial path, requiring an external slot, so e_group+visits<=e+x<=3<5. These cases again yield even parity.

It remains that the exceptional pair has only the single failed bundle. Let a,b be its total visits in A,B (including the singleton in A). The remaining marked path starts A,B and alternates except possibly its last vertex, so

    a>=2, b>=1, b<=a-1, a<=b+2.

All complete groups are full in disjoint pairs; outside groups cannot become full by the previous external-slot argument. Thus exactly one of A,B is a *new* full group (not already on a complete pair).

If B is new full, A is either on a complete pair with at most two spare visits, or nonfull and has <=2 visits because it has cycle remainder >=3. Thus a<=2 and b=1, so a=2 and g_B=1. B has one selected target, giving e_B=3. By (1) there are no other bad extras and x=0. If A is nonfull, its capacity 5 and two visits leave remainder 3; no other nonfull group has remainder 3 (all unused groups have capacity 5 and no visits). If A is on a complete pair with partner C outside {A,B}, balance (2) requires a+e_A=z_C+e_C, whose right side is zero. Both impossible.

If A is new full, B is either nonfull with g_B<=4 and hence b<=1, or on a complete pair. In the latter case its capacity <=4 with >=3 source-only visits, or capacity <=3 with >=2 target visits, also leaves b<=1. Thus b=1, a<=3, and A has no selected targets, so e_A=5-a>=2. By (1) e outside A plus x is <=1. If B is nonfull, its capacity is 4-e_B; since b=1 and remainder >=3, e_B=0 and remainder=3. Every other nonfull group's remainder is >=4 (outside bad extras and anomalous visits total <=1). If B is on a complete pair, its additional selected target (the exceptional bundle) gives b+e_B+1=z_C+e_C, whose right side is <=1. Both impossible.

### 2.5 No failures and two free endpoints

If the free endpoints are on distinct paths, each partial path has one marked endpoint, and parity of nonsingleton marks forces them to the same exceptional unordered pair. All other pairs are complete. With two or more successful bundles on the exceptional pair, either there are two in the same direction (four marked visits at the source, two distinct partner visits at the target, whose capacity <=3) or there are reciprocal bundles (two marked visits in each group, capacities <=4). Both groups full and disjoint from complete pairs as in 2.4. Any outside visits are anomalous last endpoints, each charged to x, so no additional full group. If there is just one bundle A->B, let a,b be the visits on the two partial paths. Both start A,B, so a>=2,b>=2,b<=a. B must be full since capacity <=4; it cannot belong to a complete pair (source-only extra >=3 or target extra >=2 with further selected center). Odd parity requires A not newly full, hence a<=2. Thus a=b=2, e_B=2 (one selected target at B), and e outside B plus x<=1. A, if nonfull, has capacity 5-e_A and two visits, forcing remainder 3 and e_A=0, while all other nonfull groups have remainder >=4. If A belongs to a complete pair, (2) requires a+e_A=z_C+e_C<=1. Again impossible.

Finally both free endpoints may be on one wholly unmarked path Q. All bundles lie on complete pairs. A new full group outside the complete pairs has no selected target and requires at least two visits, since e<=3. A singleton, a two-vertex path (different labels), or a three-vertex path of three different labels cannot provide that. Otherwise Q alternates on two interior labels, or has three vertices with equal endpoint labels. Other labels on Q occur only at anomalous endpoints and each such visit consumes an external slot. Hence no new full group outside these two labels by (1). The visit counts on the two labels differ by at most one: the interior alternates, each nonanomalous endpoint is the unique other label relative to its neighbor. If a new full group has >=4 visits, the other label has >=3 and must be new full too (a complete group has at most two spare visits, and a nonfull group at most two visits). This is even parity.

For exactly one new full group A, its visit count g is 2 or 3, e_A=5-g, and the other label B has l>=g-1 visits. The available budget of e outside A plus x is <=g-2, strictly less than l. If B is nonfull outside the complete pairs, it has remainder 5-e_B-l, whereas every other nonfull group has strictly larger remainder (its bad extras plus anomalous visits are <=g-2). Thus B cannot find an equal cycle remainder. If B belongs to a complete pair, its partner C is outside the two alternating labels (A is new full), so (2) requires l+e_B=z_C+e_C, which exceeds the available budget. Contradiction.

This completes all possibilities under P<=3 and proves c>=2M+4. Summing over saturated recipients, with C the total number of clean centers and I=sum_sat(c-4), gives

    2C <= I.                                               (3)

## 3. Global deficit accounting

Retain A61 near-clean notation: C clean, G eligible near-clean, N_0 other deficit-one centers, and let H_def=sum_{k_b>=2} k_b be the total deficit of the remaining vertices. With K=Dn-2m we have K=C+G+N_0+H_def. The exact A61 budget identity and bounds are

    Delta=12K-4n=I+W+L,
    C+G<=I,  G+2N_0<=W.

Here W is the unused incoming charge budget, L=sum_unsat(12k_b-4-(2q_b+h_b)), where q is residual-leaf count and h zero-internal-indegree count. A61 section 4 gives 30(2q+h)<=273k and for k=2, 2q+h<=16. Thus for k>=3, L_b>=2.9k-4>=1.5k; for k=2, L_b>=4>=1.5k. Consequently 3H_def<=2L. Adding (3) and C+G<=I gives 3C+G<=2I. Therefore

    2Delta = 2I+2W+2L
           >= (3C+G)+(2G+4N_0)+3H_def >= 3K.

Equivalently 21K>=8n, giving the announced edge bound.

## 4. Scope and verification

[Lean arithmetic/path certificate](OddStarMarkedParity11.lean) checks the alternating-path signed endpoint identity, its summed form, exact complete-pair balance with/without an extra selected target, exceptional-group budget inequalities, higher-deficit payment, global combination and final edge inequality. Lean 4.36.0-rc2, strict --error=hasSorry PASS, ten named declarations, all standard propext and Quot.sound, no sorryAx. The finite path/capacity cases above and their graph-theoretic inputs are mathematical prose, not claimed end-to-end kernel checked. The source is Caro--Patkos--Tuza--Vizer Problem 41 (arXiv:2402.01006, revised December 2026); this is an author-level improvement relative to the repository's prior bound, with independent review and external priority pending. In particular the exact odd-t asymptotic gap remains between 4/21 and 1/2. Further improvement may come from extending (3) to eligible near-clean bundles, especially the cross-group singleton exception, and splitting the residual K11 core.
