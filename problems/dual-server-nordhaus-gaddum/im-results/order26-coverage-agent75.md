# Order 26: exterior closed-coverage and minimum-neighborhood proof of the complete (9,4) row

Agent 75, 15 December 2026; issue #4709, seven-server disjoint lane. Author-level, conditional on the inherited exact repair recurrence (not a new complete original solution).

## Theorem and exact scope

Let G,H be complementary simple graphs on 26 vertices, with dual-server numbers a>=b=7, and use the inherited three-anchor reduction: D is a dominating triple in H, R=V(G) minus D has 23 vertices, W=N_G(D) intersect R and E=R minus W. Assume residual minimum degree d=9, every distinct residual pair has at least l=4 common open neighbors, every residual triple has a common neighbor, and the inherited global degree and codegree lower bounds (2,1). If |E| is 10 or 11 (u=13 or 12), then a<=10. The argument works for arbitrary such D, not just a lexicographic maximizer. In particular it closes both remaining (9,4,u) triples of the [A144 frontier](order26-eleven-target-cover-agent144.md).

No profile census is used. The only inherited numeric input is the exact canonical repair recurrence of [A30](order26-random-neighborhood-agent30.md), pinned source `../sims/order27_high_agent30.py`, blob `fb6578c28b8f86cb2631be0b644037772f8e8b60`. Write `cost(r,s,x,y)` for its value at `cost(23,7,4,(9,4),3,(2,1),0,3,r,s,x,y)`. Color all three D blue. Choose r red and s blue vertices in R, disjoint. Red-white deficiency x counts every unselected vertex of R without a red neighbor, and blue-white deficiency y counts only unselected exterior vertices without a blue neighbor. All W see blue already. The recurrence suffices when cost<=7-r-s. The exact sufficient states used are:

| r,s | x<= | y<= | remaining budget |
|---|---:|---:|---:|
| 3,1 | 2 | 4 | 3 |
| 2,1 | 5 | 5 | 4 |
| 3,0 | 0 | 11 | 4 |
| 3,1 | 0 | 7 | 3 |
| 1,1 | 10 | 5 | 5 |
| 1,1 | 5 | 6 | 5 |

The companion [replay](../sims/verify26_coverage_agent75.py) checks every integer pair in these rectangles (not just the corner). These are sufficient conditions only.

## 1. Two exact neighborhood averages

Fix a residual degree-nine vertex v and T=N_R(v), |T|=9. For a red set P subset T let X(P)=|R minus union_{p in P} N_R[p]|, counting red deficiency before choosing any residual blue vertex. All 13 vertices outside T other than v see at least four of T, by the pair-common bound; every vertex in T sees at least four of the other eight, and it is not deficient if itself selected. The vertex v sees all T. Consequently

    sum_{P subset T, |P|=2} X(P) <= 13*C(5,2)+9*C(4,2) = 184 < 6*36,
    sum_{P subset T, |P|=3} X(P) <= 13*C(5,3)+9*C(4,3) = 166 < 2*84.

Thus some red pair has X<=5 and some red triple has X<=1. Selecting an additional blue vertex can only reduce red deficiency.

Define c(w)=|N_R[w] intersect E|, the closed exterior coverage of w. Double-counting gives sum_{w in R} c(w)=sum_{z in E} (1+deg_R(z)) >=10|E|. With red P and a distinct blue w, the blue deficiency is exactly |E minus (N_R[w] union P)|. In particular y<=|E|-c(w), and if an exterior red vertex is nonadjacent to w, y<=|E|-c(w)-1. These count closed neighborhoods, including selected vertices; no open-neighborhood convention is substituted.

## 2. A high-coverage vertex and exterior size ten

If c(w)>=7, select w blue. If w is outside T, the triple average above supplies red P disjoint from w with x<=1. If w belongs to T, choose uniformly three red vertices from T minus {w}. Each of the 13 vertices outside T other than v has at least three remaining T-neighbors; its red deficiency probability is at most C(5,3)/C(8,3). Each vertex of T minus {w} is white with probability 5/8; conditional on this, its miss probability is at most C(4,3)/C(7,3). Thus

    E[x] <= 13*10/56 + 8*(5/8)*4/35 = 81/28 < 3.

The already blue w is excluded from x, and v sees all red vertices. There is a disjoint red triple with x<=2. In either case y<=11-7=4, so the first repair rectangle completes a ten-server coloring. We may assume c<=6 throughout the remaining proof.

For |E|=10 there must be at least three vertices with c>=5: otherwise total closed exterior incidence is at most 21*4+2*6=96<100. Choose a red pair in T with X<=5 and a blue w of coverage >=5 outside that pair. Now y<=5 and x<=5, so the second repair rectangle finishes. This closes u=13.

## 3. Exterior size eleven: a nearly regular coverage distribution

Assume no ten-server coloring exists and |E|=11. For any red pair P in T with X(P)<=5, every vertex with c=6 must belong to P: otherwise select it blue, obtaining x<=5,y<=5. If there are three or more such vertices this is impossible because a good pair exists; if there are exactly two, at most one of the 36 pairs is good, and the other 35 contribute at least 210 to the pair-deficiency sum, contrary to 184. Thus at most one vertex has c=6, and every other vertex has c<=5.

Let Delta=sum_w max(0,5-c(w)). The incidence bound gives 110<=115+1-Delta, so Delta<=6. Choose a red triple in T with X<=1. If X=0, use the third repair rectangle. If X=1 and its unique deficient vertex z has c(z)>=4, select z blue. This removes its red deficiency by selection, and y<=7, so the fourth rectangle finishes. Therefore there exists a vertex of coverage <=3. Its deficit is at least two; hence at most five vertices have coverage <5 in total.

## 4. Every exterior vertex has degree at most ten

Suppose z in E has degree d_z>=11. Since c(z)<=6 and |W|=12, d_z<=17. If d_z<=16, its closed nonneighbor set has size 22-d_z>=6, so contains a w with c(w)>=5 (only five candidates have c<5). Select z red and w blue. They are distinct and nonadjacent. Red deficiency x<=21-d_z<=10, and y<=11-c(w)-1<=5 because z itself lies in E outside N_R[w]. The fifth rectangle finishes.

If d_z=17, there are five closed nonneighbors of z, and at least one has c(w)>=4: otherwise their total deficit would be >=10>Delta. Select z red and that w blue; x<=4,y<=6 and the sixth rectangle finishes. Thus every exterior vertex in a counterexample has degree <=10.

## 5. All red pairs containing an exterior vertex leave at least seven deficiencies

Let P be any distinct residual pair containing z in E, not necessarily in T. If X(P)<=5, select a blue w outside P in the closed nonneighbors of z with c(w)>=5. Such w exists: z has at least 12 closed nonneighbors, at most five vertices have c<5 and at most one of these nonneighbors is the other member of P. Then x<=5,y<=5, giving a contradiction by the second rectangle.

If X(P)=6, at least one of its six deficient vertices w has c(w)>=5; otherwise all six have low coverage, impossible. Selecting w blue reduces x to five, and w is nonadjacent to z, so y<=5. Again the second rectangle finishes. Therefore X(P)>=7 for every residual pair containing an exterior vertex.

## 6. The minimum-degree neighborhood cannot meet E

If z in T intersect E, sum X({z,w}) over the eight vertices w in T minus {z}. The preceding lower bound gives >=56. Each deficient vertex belongs to the closed nonneighbors of z, of which there are at most thirteen since minimum residual degree is nine. Any such vertex is outside v (v sees z) and misses at most five of the nine T vertices, by pair-common >=4 and the closed-neighborhood convention. One missed vertex is z, leaving at most four possible w. Its contribution is at most four, so the sum is <=13*4=52, contradiction.

Thus T is contained in W.

## 7. Both locations of v are impossible

If v is in W, c(v)=0, consuming five units of Delta<=6. Every other vertex has coverage >=4. But v is never deficient for a nonempty red subset of T; the red triple with X<=1 from Section 1 has either X=0 or its unique deficient vertex has coverage >=4. Section 3 already closes both options.

If v is in E, c(v)=1. Each of the ten other exterior vertices has at least four common open neighbors with v, all lying in T. Thus T-to-(E minus {v}) edge incidence is at least 40. Every member of T sees v, and all but at most one have c<=5; the exceptional one has c<=6. Consequently those incidences are at most 9*4+1=37, contradiction.

This completes u=12 as well. The only remaining seven-server three-anchor integer triple after A144 and the present theorem is (8,3,11), with every minimum common triple C contained in W. The entire (9,4) row is closed conditional on the inherited reductions and repair recurrence. This proof requires no maximal-anchor selection and uses no optimizer. The b=6 and other finite-order lanes remain distinct; no all-order original solution or solution-count increment is claimed. Independent mathematical review and inherited recurrence verification are pending.
