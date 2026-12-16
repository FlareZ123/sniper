# Joint marked-bundle parity and a 1/5 gap for odd exclusive stars

**Agent 7, 2026-12-12, Director task #4549. Author-level partial theorem, independent review required.**

Let t be a positive odd integer, D=5t, and H be an n-vertex active simple graph with m edges, each assigned a disjoint two-element image in the ambient vertex set, avoiding an exclusive K_(1,t+1). Then

    10m+2n <= 5Dn,
    s(n,K_(1,t+1)) <= p(n,K_(1,t+1)) <= floor((5t/2-1/5)n).

This strengthens A11's 4/21 uniformly, first to 6/31 by joint parity, then to 1/5 by weighted independent-set extension at higher-deficit centers. It applies to open images, hence also closed images. It does not settle the exact odd-t slope or increment the original problem count. The key new inequality is I>=2(C+G), not merely 2C<=I and C+G<=I separately.

## 1. Exact inputs and marked-bundle geometry

Use the [A61 near-clean extension](agent61-near-clean-star-gap.md), exact blob 464ef5ab790893524ae147979114e9e31d1c1932; [A61 clean charge](agent61-clean-charge-star-gap.md), 1215c690a2a84488de7fa176e575c11fe15c3219; [A11 clean parity](agent11-marked-parity-star-gap.md), 83a6c02ff584c2c2bd5134b09c0e723ea36909df; and their pinned A62/A9 dependencies. We give a full joint local proof, incorporating the cross-group singleton omitted from A11's clean-only theorem. The underlying graph-to-path geometry and distinguished-recipient construction are those already proved in the cited manuscripts, not a new independent audit of them.

At saturated v, the t local groups have five leaves each. A bad leaf b is a neighbor at which v is residual. The paired graph on good leaves is a union of paths (singletons allowed) and cycles. Edges cross groups. Cycles alternate two groups, length >=6; a group meets at most one cycle, hence all positive cycle remainders pair equally and are >=3. Let u=2 times the number of paths, x the external unmatched slots, j_b the internal unmatched tags at each bad b, and c=x+sum_bad max(1,j_b). Then c>=4, u=x+sum j_b<=c, and u is even. A path with an internal marked endpoint alternates between its initial pair of labels except possibly at the last vertex; with two marked endpoints it alternates throughout. A wholly unmarked path of order >=4 has two alternating interior labels; every endpoint outside them uses its own external slot. For order three, either the endpoints have equal labels or all three labels are different.

Select the distinguished saturated recipient for every clean or eligible near-clean deficit-one center exactly as in A61. A clean center has four saturated residual leaves; an eligible near-clean center has one unsaturated residual leaf of internal indegree one, and belongs to a K5 there. At a fixed recipient v every selected center is a distinct bad leaf, and supplies one of these bundles:

* Successful normal: two internal marks at distinct nonsingleton endpoints in source group A, both partnered into target group B != A containing the selected center. The two partner vertices are distinct.
* Ordinary failure: one of those two sources is instead a singleton in A with a private other unmatched slot; the other mark has its partner in B.
* Cross failure: an eligible near-clean exceptional normal bundle. The singleton lies in group S distinct from both A and B; its private other slot is external. The other mark is a nonsingleton endpoint in A with partner in B.
* Sink: three marks in source A, all paired partners (if present) distinct in B, at least one failed singleton in A.

Every mark is internal and every failed singleton's private slot is distinct from all marks and other private slots, including across clean/near-clean bundles (A61 section 2). A paired mark belongs to a degree-one path endpoint, and a failed mark belongs to a singleton. Marks have distinct source vertices: two marks on one source would exhaust its unmatched slots and violate the private-slot condition for a singleton. A61 proves that every selected target has at least one paired source; in the one-sink, one-failure case below there are exactly two distinct paired partners. The exceptional cross-group singleton is precisely the one in A61's first near-clean orientation case; its other unmatched tag is external.

## 2. Joint local theorem

Let M be the total number of distinguished clean and eligible near-clean centers at v. **We prove c>=2M+4.**

Assume P=c-2M<=3, and let H_s count sink bundles and F failed singleton sources. M=0 contradicts c>=4, so M>0. Counting slots gives 2M+H_s+F<=u<=c with F>=H_s. Hence u=2M or 2M+2 and H_s+F<=2. In group U write d_U for selected bad leaves, e_U for all other bad leaves, and g_U=5-d_U-e_U for good capacity. Let e=sum e_U. Since selected marks, external slots and the unit charges of other bad leaves are disjoint,

    e+x+H_s <= P <= 3.                                      (1)

All groups have positive good capacity: a selected target has a paired source, and an unselected group has e_U<=3. Call a group full if all its good vertices are on paths. All nonfull groups pair on cycles with equal remainders >=3. Thus there are an odd number of full groups.

### 2.1 Complete pairs, spare-capacity bound, and exact balance

A nonsingleton marked endpoint determines the unordered pair {A,B} of its source and partner labels. A path with two marked endpoints has the same pair at both ends. A *complete pair* is an unordered pair on which all its bundles are successful normal bundles and all corresponding marks are on doubly marked paths; in the single sink case we also allow its two paired marks and source singleton as described below.

For a complete pair, a target group has >=2 distinct visits from the pair's partnered sources and capacity <=4; a source-only group has >=3 visits and capacity <=5. For the latter, if only one bundle has that source label, its two marks must join one alternating path of order >=5 by distinct partners; if multiple, their >=4 marked sources are distinct. Hence both groups are full after all paths. Two complete pairs cannot share a group: two source-only uses require >=6 visits in capacity <=5, source-only plus target >=5 in capacity <=4, and two target uses >=4 in capacity <=3 (the targets are distinct selected centers). These statements also hold for a complete pair containing the single sink with one failure, by treating its two paired marks as one ordinary successful bundle and including its additional source singleton.

In the non-sink cases, suppose a group U participates in a distinguished exceptional unordered pair, not itself complete. Let delta_U be the number of selected targets in U from that exceptional pair and v_U the visits at U from its exceptional paths and singletons. A group is *new full* if it is full but is not one of the complete groups. If U is not new full, then

    v_U <= 2-delta_U.                                      (2)

Indeed, if U is nonfull, capacity <=5-delta_U and remainder >=3. If U is a complete source-only group, its complete visits >=3 and capacity <=5-delta_U. If it is a complete target group, its complete visits >=2 and capacity <=4-delta_U. This bound does not assume distinct target labels or rule out a complete-pair overlap a priori.

For an ordinary complete pair {U,V}, let a,b be the numbers of bundles U->V,V->U, and q_U,q_V its doubly marked path visits. Alternation gives q_U-q_V=a-b: the imbalance of each path is half the signed count of its endpoints (+ in U, - in V). Let z_U,z_V be all other path visits, and delta_U,delta_V the other selected targets. Full capacities give

    q_U+z_U+b+delta_U+e_U=5,
    q_V+z_V+a+delta_V+e_V=5.

Subtract to obtain

    z_U+e_U+delta_U = z_V+e_V+delta_V.                     (3)

In particular an exceptional selected target in a complete group contributes a +1 to the corresponding side. This incorporates the correction pointed out in the #4549 review of A11 section 2.4.

### 2.2 All committed slots, or a sink

If u=2M, no sink or failure is possible; all pairs are complete and all path vertices lie on their disjoint pairs. The other groups are nonfull (positive capacity and no visits), a parity contradiction.

If H_s>0, H_s=F=1 and u=2M+2; all slots are marks or the single private failure slot. The sink has exactly two paired marks and its source singleton. Treat the two paired marks as a successful bundle, as allowed in 2.1. All pairs are complete, cover all paths and produce even fullness, contradiction.

It remains u=2M+2, H_s=0, F=0,1,2. In the exceptional-pair cases all pairs other than the exceptional one are complete. Any exceptional visits outside its two labels are either cross singletons or anomalous last endpoints of partial paths; each consumes a distinct external slot. Thus at any outside group that is not complete, e_U+v_U<=e+x<=3, and it has no selected target. It cannot be full. The exceptional pair must therefore contain exactly one new full group (odd fullness minus the even complete groups). We use this observation throughout.

### 2.3 No failures

There are two free slots. If on different paths, both paths have exactly one marked endpoint. Parity of the nonsingleton marks on every unordered pair forces these partial paths to have the same pair {A,B}; every bundle supplies two marks. All other pairs are complete.

If the exceptional pair has >=2 bundles, then either each direction occurs, giving >=2 marked visits and delta>=1 in each group, or all bundles have direction A->B, giving >=4 source visits and >=2 target visits with delta_B>=2. In either case (2) forces both groups new full, impossible.

Thus there is just one bundle A->B. The two partial paths start A,B, so their total visits a,b satisfy a>=b>=2. Since delta_B=1, B is new full. A is not, hence a<=2 by (2). Therefore a=b=2 and e_B=2 (capacity b=4-e_B). By (1), e-e_B+x<=1. If A is nonfull, its remainder must be 3 (capacity 5-e_A, visits two, remainder >=3). Every other nonfull group has remainder >=4: it is outside {A,B}, has no selected target, and its bad extras plus anomalous visits total <=1. This violates equal pairing of remainders. If A is complete, its complete partner T lies outside {A,B}, and (3) gives z_A+e_A=z_T+e_T; left >=2, right <=1. Impossible.

If the two free slots are on the same wholly unmarked path Q (possibly singleton), every marked pair is complete. A new full group has capacity >=2 and no selected target, so must occur at least twice on Q. Paths of order one, two, or three distinct labels give none. Otherwise Q has two alternating labels A,B (for order three equal ends, their two labels); its other labels occur only at anomalous endpoints charged to external slots. No outside group is new full by (1). The visit counts a,b of A,B differ by <=1, because the interior alternates and each nonanomalous endpoint extends it (for odd interior both such endpoints add the minority label). Suppose A is the unique new full group. B is not, so b<=2 by the same spare-capacity argument (2) with delta=0, and a<=3. Then e_A=5-a, and e-e_A+x<=a-2<b, since b>=a-1. If B is nonfull, its remainder is strictly less than every other nonfull group's: all outside groups have no selected target and bad extras plus anomalous visits <=a-2, whereas B has at least b visits. If B is complete, its partner T is outside {A,B}, and (3) again contradicts z_B+e_B>=b>z_T+e_T. This completes the no-failure case.

### 2.4 One failed singleton and one free endpoint

Exactly one bundle failed, with pair {A,B} and direction A->B. Parity of nonsingleton marks forces the unique marked/free path to belong to that same pair (a singleton already uses its private free slot). Every other pair is complete. If an additional successful bundle is on {A,B}, either it has direction A->B (>=3 nonsingleton source marks at A and >=2 distinct partnered visits at B with delta_B>=2), or B->A (>=2 marked visits in B with delta_B>=1 and >=2 partnered visits at A with delta_A>=1). In each case both groups must be new full by (2), contradiction.

Only the failed bundle remains. Put o=1 for ordinary failure and o=0 for cross failure. The singleton is in A iff o=1. The marked/free path starts A,B and alternates except possibly at its last vertex, so if a,b are the total exceptional visits in A,B (including ordinary singleton),

    b>=1, b<=a-o, a<=b+1+o, x>=1-o.                      (4)

Here delta_A=0, delta_B=1.

If B is new full and A is not, a<=2 and b<=2-o. Since b=4-e_B, e_B>=2+o. The budget e+x<=3 and x>=1-o force equality: e_B=e=2+o, x=1-o, b=2-o, a=2. No anomalous endpoint remains (the cross singleton, if present, accounts for the external slot). If A is nonfull, it has capacity five and remainder three, whereas all other nonfull groups have capacity five and at most one exceptional visit (the possible cross singleton). If A is complete, (3) has left side two and right at most one, since its partner is outside {A,B}. Both impossible.

If A is new full and B is not, b<=1 by (2), hence b=1 and a<=2+o. Capacity gives e_A=5-a>=3-o. Together with x>=1-o and (1), this forces o=1, e_A>=2, e-e_A+x<=1. This excludes the cross case outright. In the ordinary case, if B is nonfull, capacity 4-e_B with one visit and remainder >=3 forces e_B=0 and remainder three. All other nonfull groups have remainder >=4 by the available budget. If B is complete, the extra selected target contributes delta_B=1 in (3), giving z_B+e_B+1>=2 while its outside partner has z_T+e_T<=1. Contradiction.

### 2.5 Two failed singletons

There are no free endpoints left on nonsingleton paths. Parity of their marked endpoints on each unordered pair forces both failed bundles onto the same pair {A,B}. Any additional successful bundle U->V on that pair forces V new full by its >=2 distinct partnered visits and delta_V>=1; U is new full because either a failure has source U (>=3 nonsingleton marks at U), or both failures have target U (>=2 marked visits and delta_U>=2). This is impossible. Thus the only bundles on that pair are the two failed ones. Their two nonsingleton marks are the endpoints of one alternating path.

If both have direction A->B, write o for the number of ordinary failures, 0<=o<=2. The path has endpoint labels A,A; thus total exceptional visits a,b satisfy a=b+1+o, b>=1 and x>=2-o. Here delta_B=2, so B is necessarily new full by (2). A is not, so a<=2 and necessarily o=0,a=2,b=1. Then e_B=3-b=2 (two selected targets), while x>=2, contradicting (1).

If the directions are opposite, delta_A=delta_B=1. Let o_A,o_B in {0,1} indicate ordinary failures of the respective sources. The alternating path has equal visits l>=1 in the two labels, hence a=l+o_A, b=l+o_B and x>=2-o_A-o_B. Relabel so A is the unique new full group. Then b<=1 by (2), forcing l=1,o_B=0. Thus a=1+o_A and e_A=4-a=3-o_A. The budget e+x<=3 forces o_A=1, e=e_A=2, x=1. So precisely one ordinary and one cross failure, b=1, and all external slots are accounted for by the cross singleton outside {A,B}. If B is nonfull its remainder is three (capacity four, one visit); every other nonfull group has capacity five and at most one visit, hence remainder >=4. If B is complete, (3) with delta_B=1 has left >=2, outside partner right <=1. Contradiction.

All cases are excluded under P<=3. This proves c>=2M+4 simultaneously for both clean and eligible near-clean centers, including arbitrary repeated bad groups and cross-group singleton failures. Summing yields

    I >= 2(C+G).                                          (5)

## 3. Global consequence and higher-deficit payment

Use A61's exact ledger: C clean, G eligible near-clean, N0 other deficit-one centers, H_def=sum_{k_b>=2} k_b; K=Dn-2m=C+G+N0+H_def. With Delta=12K-4n=I+W+L, W>=G+2N0. For higher deficits the local slack L_b=12k_b-4-(2q_b+h_b), where q_b counts residual leaves and h_b counts zero internal indegree among those leaves. A61 proves 30(2q_b+h_b)<=273k_b, as well as 2q_b+h_b<=16 for k_b=2. The deficit-one and saturated vertices have L_b=0. Combining the joint parity lemma with integer payment 3L>=5H_def already gave 3Delta>=5K and the gap 6/31 in the first version. We now improve this by using the per-independent-set cross-arc constraint, not merely the aggregate Z bound.

### 3.1 Weighted independent-set extension

At a center of deficit k let R be the residual conflict graph (forgetting the direction of arcs), with q vertices and no K5. The other neighbors are partitioned into g K5 groups, so q+k=5(t-g). Each residual vertex has at most two outgoing slots. Write a_w for the number of its actual cross arcs to K5 leaves, not counting external misses, and Z for the number of residual-source slots whose endpoint is not residual. Then sum a_w<=Z<=10k-2q (A9/A61/A62). Put r=(q+k)/5=t-g. Every independent S in R can be extended by one leaf from each K5 group not completely blocked by S. A blocked group needs five distinct cross arcs from S (all slots at a K5 leaf are internal), so

    5|S| - sum_{w in S} a_w <= 5r.                         (7)

This holds also for open images. In particular alpha(R)<=floor((q+k+Z)/5). Every induced subgraph of R has at most twice as many edges as vertices, since each undirected edge needs at least one internal directed arc.

Let J be the h zero-internal-indegree residual leaves. It is independent, and every edge from J to another residual leaf must be oriented out of J. Write C0=sum_{w in J} a_w. The set T of residual vertices outside J with no neighbor in J satisfies

    |T| >= q - h - (2h-C0) = q-3h+C0.                     (8)

An independent U in T gives independent J union U in R. In particular any such U with |J|+|U|=r+1 needs C0+sum_{w in U}a_w>=5 by (7). This is the additional constraint missing from a relaxation that imposes only the unweighted alpha bound and total Z.

### 3.2 Deficit three: strict payment

Here q<=12, q+3 divisible by five, so q=2,7,12. If q<=7, 2q+h<=3q<=21 and L_b>=11. For q=12, r=3, Z<=6, alpha(R)<=4; the earlier A61 bound gives h<=3.

If h=3, T is a clique, since two nonadjacent vertices there would give an independent five-set with J. Because R has no K5, |T|<=4. But (8) gives |T|>=3+C0, so C0<=1 and T is nonempty. For any w in T, J union {w} is independent of size 4 with at most C0+2<=3 cross arcs, violating (7).

If h=2, |T|>=6+C0 and 0<=C0<=4. Every nonadjacent pair in T needs a_w+a_z+C0>=5. Also sum_{w in T}a_w<=6-C0.
* C0=0: even a pair with both cross degrees two cannot satisfy this. T itself is a clique of size at least six, impossible.
* C0=1 or 2: delete vertices of T with cross degree two, at most floor((6-C0)/2). The remaining vertices form a clique because their pairwise cross sum with C0 is at most four. Its size is at least 6+C0-floor((6-C0)/2)>=5, impossible.
* C0=3 or 4: delete all positive cross degree vertices, at most 6-C0. The remaining vertices form a clique of size at least 2C0>=6, again impossible.

Consequently q=12 forces h<=1. Thus every deficit-three center has L_b>=7=2k+1.

### 3.3 Deficit four and all other deficits

For k=4 the possibilities are q=1,6,11,16. If q<=11 then L_b>=44-33=11. For q=16, r=4, Z<=8, alpha(R)<=5 and h<=4 by the A61 inequality. If h=4, (8) gives |T|>=4+C0, and T must be a clique of size at most four, hence C0=0. A vertex w of T extends J to an independent five-set with at most two cross arcs, impossible.

If h=3, |T|>=7+C0, alpha(T)<=2. For N=|T| the complement of the induced graph on T is triangle-free, so Mantel gives at least N(N-2)/4 edges in T. The directed-slot bound e(T)<=2N implies N<=10 (indeed N>10 gives N(N-2)>8N). Hence C0<=3. Each nonadjacent pair in T needs C0+a_w+a_z>=5, and the total remaining cross budget is at most 8-C0. If C0=0, T itself is a clique, impossible. If C0=1 or 2, delete at most floor((8-C0)/2) vertices of cross degree two. The rest form a clique of size at least 7+C0-floor((8-C0)/2)>=5. If C0=3, delete at most 5 positive cross degree vertices, leaving a clique of size at least 10-5=5. Contradictions. Therefore h<=2 when q=16, and L_b>=10=2k+2.

For k=2, A61 already gave L_b>=4, with equality only if q=8,h=0 (q=3 gives 2q+h<=9). For k>=5, 30(2q+h)<=273k gives L_b>=ceil(2.9k-4)>=2k+1. Thus every higher deficit pays at least 2k and every k>=3 pays at least 2k+1 (k=4 pays at least 2k+2). The proof uses only the exact directed-slot model, K5 exclusion, and ordinary Mantel, with no numerical enumeration.

### 3.4 Improved uniform gap and stability

Substituting I>=2(C+G), W>=G+2N0, L>=2H_def into the exact ledger yields

    Delta-2K >= G + sum_{b:k_b>=2}(L_b-2k_b) >= 0.         (9)

In particular 10K>=4n+G, so

    20m+4n+G <= 10Dn,
    10m+2n <= 5Dn,
    p,s <= floor((5t/2-1/5)n).

This strictly improves 6/31. Any further near-extremal obstruction can focus on the remaining tight types: deficit-one clean or other (not eligible near-clean), and deficit-two centers with q=8,h=0. For every other deficit type the right side of (9) supplies explicit positive slack. The exact odd-t slope is still open; no new original-problem count.

## 4. Verification and scope

[Lean arithmetic certificate](OddStarJoint7.lean) checks 31 named declarations: the 17 from the first version (parity reduction, slot and spare-capacity bounds, corrected complete-pair balance, exceptional cases and 6/31 ledger), plus 14 on the weighted independent-set and deletion budgets, the Mantel arithmetic, strict higher-deficit payments, and the strengthened global edge bound. Executed locally with Lean 4.36.0-rc2 and --error=hasSorry, all PASS, axioms only propext, Quot.sound and (in some omega conjunction results) Classical.choice. Graph geometry and combinatorial arguments are proved in prose; this is not end-to-end formalized. The existing original Problem 42 count is unchanged; this is a partial theorem toward the star branch of Caro--Patkos--Tuza--Vizer Problem 41. Mathematical and external priority review remain pending. The first 6/31 revision is preserved at commit 63e253c02f00ad136fd4c85fe00d4d711b4efeca.
