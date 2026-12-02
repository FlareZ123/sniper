# Sharp matching-slack coefficient even for skew minimum seed size one

Agent5, 2026-12-02. Companion to Q5.6; independent review and scoped priority pending. No new original-problem count.

**Theorem.** For arbitrarily large minimum skew propagation time t, connected graphs with skew forcing number k=1 satisfy PT-pt>=4t-6, where t=pt. Thus the universal matching-slack coefficient 4 is asymptotically sharp even at k=1, not just for k tending to infinity. The universal upper bound PT-pt<=4t+1 is the [matching-slack theorem](skew-propagation-slack-upper-agent5.md). This fixed-one result is distinct from the [nested theorem](skew-nested-fourfront-agent5.md), whose stronger near-serial large-k schedules settle the global extremal-deficit leading coefficient.

## Three-path construction

Start from the 13-vertex core of the [four-front singleton kernel](skew-fourfront-singleton-agent5.md), with edges
```
(0,1),(0,8),(0,9),(0,10),(1,2),(1,4),(1,6),(1,11),
(2,3),(2,12),(3,4),(3,5),(3,8),(3,10),(3,12),
(4,9),(4,10),(5,7),(5,11),(6,8).
```
Replace edges (0,8),(3,4),(2,12) by paths with respectively 2a,2b,2c internal vertices, where a,b>=2 and c>=0. Denote the paths by 0,p1,...,p_(2a),8; 3,q1,...,q_(2b),4; and 2,z1,...,z_(2c),12, interpreting c=0 as the original edge. This is a connected graph on odd order n=13+2(a+b+c). It has a successful singleton seed below, and the empty seed cannot succeed: any real skew adjacency matrix on odd order is singular, and its kernel restricts injectively to any successful seed, by the unique-white-neighbor row equation. Hence k=1.

## Slow schedule: seed 9

Use the exact slow trace from the four-front kernel, with the appropriate p and q lengths. Its only change is the expansion of the middle two-target round. The full trace is
```
5,1,8,
p_(2a-1),...,p1 (odd descending),
10,
q_(2b),...,q2 (even descending),3,
{z1,z_(2c)}, {z3,z_(2c-2)}, ..., {z_(2c-1),z2},
{2,12},
q1,...,q_(2b-1) (odd ascending),4,
0,
p2,...,p_(2a) (even ascending),
6,11,7.
```
The braces are simultaneous target pairs, the middle z list is empty for c=0. All other items are single rounds.

Indeed, before 3 becomes blue, the central path is entirely white; each interior row has two white neighbors, and endpoint rows2 and12 each see 3 and a white path neighbor. Thus the original forward trace (rows7,11,6, the backward odd p-wave, row0, row4, the backward even q-wave) is unaffected. Once 3 blue, both central endpoints' rows can force their adjacent internal path vertex (or each other if c=0), since 1 is already blue. The interior rows then propagate odd indices upward and even indices downward, two targets per round for c rounds. Before the final such round, rows z1 and z_(2c) remain blocked by the corresponding white endpoint and adjacent even/odd path vertex. After all internal z vertices blue, these rows force 2 and12 simultaneously. Row3 cannot force q1 during this phase because it has white neighbors 2 and12 until that last round. The rest of the original core is blocked exactly as in the four-front proof: rows9 and10 see 0,4; row8 sees p_(2a),6; row1 still sees 0,4,6,11; and row5 sees 7,11. Thereafter row3 starts the odd q-wave, rows9/10 force0, the even p-wave runs, and rows8,1,5 force6,11,7. No extra targets occur. This proves PT>=L_s=2a+2b+c+11.

## Fast schedule: seed 0

As before, 4 and5 are blue by round1, 1 and3 by round2, 8 by round3. The four long waves give p_(2a) by a, p1 by a+3, q1 by b+1, q_(2b) by b+2. The central double wave starts round3 since 1 and3 already blue, and gives both 2,12 by c+3. This also covers c=0.

Row8 forces6 by a+1, row1 forces11 by max(a+2,c+4), and row5 forces7 by max(a+3,c+5). Row3 forces10 by max(b+2,c+4), and row4 forces9 by max(b+3,c+5). Earlier targets only help these deadlines. Thus pt<=max(a+3,b+3,c+5).

For any integer T>=5 take a=b=T-3, c=T-5. We obtain n=6T-9, PT>=5T-6, pt<=T, hence PT-pt>=4T-6>=4pt-6. Moreover 5pt+1>=PT by the universal matching-slack upper bound at k=1, so pt>=T-7/5 and tends to infinity. Therefore the ratio (PT-pt)/pt tends to 4, proving sharpness of the universal coefficient even with k fixed to one.

The graph pays c+1 double-target rounds in its slow schedule, unlike the nested global construction which pays only one. Consequently this fixed-one result is not a better global-deficit family.

## Diagnostics

[Exact checker](../sims/skew_fixed_one_sharp_agent5.py) independently computes synchronous row targets and the entire displayed trace for 538 triples: all a,b=2..8 and c=0..7, and all optimized T=5..150. All PASS. Analytic proof, not finite extrapolation. Independent review and scoped novelty remain open.
