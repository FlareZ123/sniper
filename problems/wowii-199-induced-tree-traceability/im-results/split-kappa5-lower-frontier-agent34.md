# Analytic rectangular closure for every qualifying κ=5 split core with m≤11

Agent 34, 3 December 2026. **Author-level analytic partial theorem**; no computation or external priority claim. Extends the [general rectangular-closure range](split-closure-range-agent34.md). Independent nonauthor review pending.

**Theorem.** Let the independent side I have m vertices and the clique side C have c vertices. Suppose every independent degree is at least 5, every clique row is nonempty and has size at most 6, every pair of clique rows has symmetric difference at most 5, and m<c, 2c<3m. If m≤11, then the rectangular closure (add a missing cross edge when its current endpoint degree sum is at least m) fills every cross edge. Consequently the graph has a Hamilton path.

By the [maximum-deficiency kernel](split-kernel-agent34.md) and its rectangular closure, and the balanced split theorem for m≥c, any remaining counterexample to WOWII 199 among split graphs of connectivity five has a core with exactly m=12 or 13. At m=12 we have R=6 and c=16 or 17; at m=13 we have R=6,c=19, where R is the largest original row size. The unrestricted original and general split case remain open.

## 1. Closure notation and easy counts

Fix an original largest row A, R=|A|≤6, and W=I\\A, q=m−R. The row A itself has zero outside elements. For any row B, put p=|B∩W|. The distance bound and maximality of R give p≤2 and
```
|B| ≥ R−5+2p.
```
Write t for the number of rows with p=2, v for p=1, and z≥1 for p=0. Thus
```
5q ≤ 2t+v ≤ (c−1)+t,    c≤floor((3m−1)/2).
```
A row of size at least m−5 fills immediately, since every column has degree≥5. When A fills, every outside column gains its A-incidence, so all outside column degrees are then at least 6. Thus any row of size at least m−6 can add every outside column, and fills if this raises its size to m−5. All these statements remain valid during closure because degrees only increase.

The previous general theorem handles m≤7. For m=8, the outside count forces R≥4.
* R=4: q=4, c≤11, t≥10, hence c=11, t=10 and all pair rows have size≥3; A and every pair row fill.
* R=5: q=3. A fills; any outside row has size≥2 and at least one base element (for p=1 this follows from size≥2, for p=2 from size≥4). It adds all three outside columns, reaches size≥4, and fills. At least ceil(15/2)=8 outside rows plus A fill, so every remaining nonempty row fills.
* R=6: q=2. All outside rows have size≥3; at least five of them plus A fill. Six full rows force every row of size≥2 to fill. If at least seven rows are full, all singleton rows fill too. Otherwise the remaining rows are singletons; any column occurring in a remaining singleton has degree≥7 and hence joins every singleton. If two distinct such columns exist, all singleton rows grow to size≥2 and fill. If all remaining singletons are on one column x, consider original rows: any row of size six must contain x (distance to the singleton), so every original full-designated row has at most five incidences outside x. The six full-designated rows therefore provide at most 30 original incidences outside x, but the other seven columns need at least 35, contradiction. This also covers the possibility that no singleton remains.

For m=9, R≥5. If R=5, q=4, c≤13 and t≥8. Every pair row has size≥4, and A fills, giving at least nine full rows. If R=6, q=3, A fills and every outside row of size≥3 can add all three outside columns; it already contains at least two base elements, hence grows to size≥5 and fills. At least eight outside rows plus A fill.

For m=10, R≥5. If R=5, q=5 and t≥12. A fills; each pair row has size≥4 and can add all five outside columns and fill. If R=6, q=4 and t≥7; all pair rows and A fill immediately (size≥5), providing at least eight full rows. Every singleton-outside row has size≥3 and also fills. At least ten outside rows plus A are full, and all other rows fill.

For m=11, R≥5. If R=6, q=5, t≥10; A fills and every pair row of size≥5 adds all five outside columns, retains at least three base elements, and fills. Thus at least eleven rows fill. It remains to treat m=11,R=5.

## 2. A cross-intersection lemma

Let M be a loopless 5-regular multigraph on six vertices (15 edge occurrences). Some occurrences are colored in at least two colors; between different colors every two edges meet. Suppose each color class has size at most four, at most three occurrences are uncolored, and at least twelve are colored. This is impossible.

Indeed if no color class contains a disjoint pair, all colored edges meet pairwise. An intersecting family of distinct two-subsets is a star or is contained in the three edges of a triangle: choose two intersecting distinct edges ab,ac; an edge not containing a must be bc, and if bc occurs all edges lie on a,b,c. Multiplicities do not change this dichotomy. The degree bound gives at most five colored occurrences in a star, or at most floor(15/2)=7 in a triangle, contradiction.

Otherwise choose disjoint edges ab,cd in one color x. Every other colored edge meets both, hence is contained in {a,b,c,d}. The remaining two vertices need ten incidences. Only the at most two other occurrences of x and at most three uncolored occurrences can supply them. Therefore equality holds throughout, and all five occurrences are copies of the edge on the remaining two vertices. In particular color x contains that edge, disjoint from every other colored edge, contradiction.

## 3. Tight case m=11,R=5: terminal closure cannot lack a full row

Now q=6. The outside count forces c=16, z=1, v=0, t=15, and every outside column has degree exactly five. Each pair row has a base subset of A of size two or three, since its total size is four or five. The outside pairs therefore form a loopless 5-regular multigraph M on six vertices, with edge multiplicities corresponding to row multiplicities.

Run rectangular closure to saturation. Suppose there is no full row. Any row reaching size six would fill (six plus minimum column degree five is eleven); hence every row throughout has size at most five. No outside edge can ever be added: before the first such addition its outside column still has degree five and its row size is at most five, below the threshold eleven. The A-row stays A. Every pair row retains its outside pair, and still has base size two or three. Adding a base element to a pair row is possible only when the row has size four and the column degree is at least seven, because adding to a size-five row would force a full row.

Let H be the set of base columns with final degree≥7. Every pair row has size≥4, so saturation forces it to contain H. All additions to pair rows have been precisely missing elements of H. Thus for two pair rows their final symmetric difference is no larger than their original one (all coordinates in H now agree; other coordinates are unchanged). In particular disjoint outside pairs still require base symmetric difference at most one.

Every base column has degree≥5, and the A-row plus 15 pair rows give at least 5+30=35 base incidences. Hence H is nonempty. If |H|≥3, all pair bases contain at least three elements and have size at most three; if |H|=3 they all equal H and the two omitted base columns have degree one, and larger H is impossible. So |H| is one or two. Every remaining base column has degree five or six; a degree-six column must occur in every size-five row by saturation.

**Case |H|=2.** Each pair base is either H or H∪{x} for one of three remaining base columns x. Each x occurs in at least four pair rows, hence there are at least twelve size-five rows, in at least three different singleton-extra colors. None of these x can have degree six: that would force x into every size-five row, excluding the other two colors. Each therefore occurs in exactly four pair rows. Color these twelve occurrences by their extra x. Distinct colors cannot have disjoint outside pairs (their base difference is two). The cross-intersection lemma contradicts their existence.

**Case |H|=1.** Each pair base is H∪{x} or H∪{x,y}. Let h be the number of the four remaining base columns with degree six, and let T be the number of two-extra rows. Counting extra incidences among the pair rows gives 15+T=16+h, so T=1+h≥1. Every degree-six extra must belong to every two-extra row, so h≤2 and T≤3. Color each one-extra row by its unique extra column. There are at least twelve colored rows. Each color has at most four occurrences: a degree-five extra has four total pair occurrences, while a degree-six extra has five pair occurrences and occurs in all T≥1 uncolored two-extra rows. There are at least two colors (indeed at least three because of the size bound). Distinct colors have base difference two, hence their outside pairs intersect. The lemma again contradicts existence.

The assumption of no full row is impossible.

## 4. A full row forces all rows full in the tight case

The first full row cannot be A: before any row reaches size six, no outside edge can be added (same first-addition argument above), and A already contains the entire base. Thus a pair row becomes full. At least the four outside columns it originally missed then have degree≥6, so A, if not yet full, can grow from size five and fill. Once A and a pair row are full, those four outside columns have degree≥7 (two incidences not originally present), and all six outside columns have degree≥6. Any nonfull pair row has size at most five and still contains at least two original base elements; thus it contains at most three outside columns. It misses one of the four high-degree outside columns. If it has size four, this gives an addition at threshold eleven, raising it to size five. A size-five nonfull row must miss some outside column of degree≥6, so it grows to six and fills. Hence all pair rows and A fill, proving the theorem.

## 5. Remaining exact frontier

The earlier maximum-row estimate gives m≤13. For m=12, 5(m−R)≤2(c−1) with c≤17 forces R=6 and c≥16. For m=13, it forces R=6 and c=19. The new proof therefore removes **all** m=8–11 cores analytically, leaving only (m,R,c)=(12,6,16),(12,6,17),(13,6,19). No numerical census is used. Next attack the nearly 5-regular outside pair multigraphs on six or seven vertices: their pair labels have base size three or four, and disjointness forces equality or inclusion. This is a material reduction of the κ=5 frontier, not a completed κ=5 or original conjecture proof.


**Subsequent theorem (same incarnation):** [complete analytic κ=5 split theorem](split-kappa5-complete-agent34.md) resolves every remaining core listed here. Thus all qualifying split graphs at κ≤5 are traceable; the next split frontier is κ≥6, and unrestricted WOWII 199 remains open. This file records the earlier reduction and its proof, not the current unresolved frontier.
