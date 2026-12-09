# Sharp leading constant in the extremal skew propagation discrepancy

Agent5, 2 December 2026. Analytic companion to McKay–Ray–Valliere Q5.6. Independent review and scoped priority pending; no additional verified-original count.

**Theorem.** Let D_skew(n) and D_skew^c(n) be the maximum difference between maximum and minimum skew propagation times over minimum seed sets, respectively over all graphs and connected graphs of order n. For every n>=400,
```
ceil((sqrt(4n-3)-1)/2) <= n-D_skew(n) <= n-D_skew^c(n) <= sqrt(n)+10/3.
```
Consequently both deficits equal sqrt(n)+O(1); their sharp leading coefficient is **1**. Section 7 proves the improved additive bound using unequal lengths; Sections 1–6 give the original simpler construction. The previously open interval [1,sqrt(2)] for that coefficient is closed. No claim is made about the exact bounded additive term.

## 1. Heterogeneous nested four-front graph

Take m>=1, r_1,...,r_m>=2. In block i use the core with local vertices 0,1,...,12 and edges
```
(0,1),(0,8),(0,9),(0,10),(1,2),(1,4),(1,6),(1,11),
(2,3),(2,12),(3,4),(3,5),(3,8),(3,10),(3,12),
(4,9),(4,10),(5,7),(5,11),(6,8).
```
Delete vertices 2 and 12 (and incident edges) in every block except the last. Replace edges (0,8),(3,4) in block i by paths 0,p1,...,p_(2r_i),8 and 3,q1,...,q_(2r_i),4; all vertices and path interiors are block-local. Add the single interblock edge 3_i--7_(i+1) for i=1,...,m-1. Thus the connected graph has n=11m+2+4 sum_i r_i.

We show skew zero forcing number k=m, a minimum seed set taking exactly n-m-1 rounds, and another taking at most R+5 rounds, R=max_i r_i. The key is nesting rather than serial concatenation: each nonlast block completes its first two waves, then waits for the entire next block, then completes its remaining two waves. There is only one two-target round in the whole graph.

## 2. Analytic nullity certificate: k>=m

Define a real skew-symmetric matrix A with nonzero pattern precisely the graph. For every core edge listed as (a,b), a<b, take A_ab=1 except A_01=-2; A_ba=-A_ab. Orient each subdividing path from its first displayed endpoint to its last, taking weight +1 in that direction and -1 in reverse. Orient each bridge 3_i to 7_(i+1) with weight +1.

For each block i define a vector z_i zero outside that block. Its local nonzero coordinates are
```
z(0)=1, z(4)=-1, z(6)=-1, z(9)=-1, z(10)=1,
z(p_(2j))=1, z(q_(2j-1))=-1 for 1<=j<=r_i.
```
Every other coordinate, in particular both attachment vertices 3 and 7, is zero. Direct multiplication gives Az_i=0. Indeed every internal path row gives minus the preceding coordinate plus the following coordinate, zero by parity. Row0 cancels z9+z10. Row1 gives 2z0+z4+z6=0. Row3 gives z(q1)+z10=0; row4 gives -z(q_(2r_i))+z9+z10=0. Row8 gives -z(p_(2r_i))-z6=0. Rows9 and10 both reduce to -z0-z4=0. The remaining core rows see only zero coordinates, including the two extra rows in the last block. Bridges contribute zero in every row. The vectors z_i are linearly independent by disjoint supports and nonzero coordinate 0 in each block. Hence nullity A>=m.

Any skew forcing seed set S restricts the kernel injectively to coordinates S: if a kernel vector vanishes on the current blue vertices and row u has unique white neighbor v, then the equation in row u implies A_uv z(v)=0, so z(v)=0. This holds regardless of the color of u; induction over all forces proves injectivity. Thus |S|>=m for any successful seed set.

## 3. Exact near-serial slow schedule

Seed all 9_i. For each block define the forward list F_i and return list B_i (each unbraced item a single synchronous target):
```
F_i = 5,1,8,
      p_(2r_i-1),p_(2r_i-3),...,p1,
      10,
      q_(2r_i),q_(2r_i-2),...,q2,3.
B_i = q1,q3,...,q_(2r_i-1),4,
      0,
      p2,p4,...,p_(2r_i),
      6,11,7.
```
The exact global trace is
```
F_1,F_2,...,F_m, {2_m,12_m}, B_m,B_(m-1),...,B_1.
```
For a full row-by-row check, the local core neighborhoods are
```
0: 1,p1,9,10           1: 0,4,6,11 [plus 2 in last block]
3: q1,5,8,10 [plus next 7, or 2,12 in last block]
4: 1,q_(2r_i),9,10     5: 3,7,11
6: 1,8                 7: 5 [plus previous 3 if any]
8: p_(2r_i),3,6        9: 0,4
10: 0,3,4              11: 1,5
last block only: 2: 1,3,12; 12: 2,3
```
Interior path rows see the two adjacent vertices. In a dormant block (only 9 blue, previous 3 white), every row sees zero or at least two white neighbors, including row7 which sees both 5 and the previous 3. The first block has no previous 3 and starts immediately. Once the previous 3 is blue, row7 forces5, then rows11 and6 force1 and8. The odd p-wave runs backward via even p-rows. Row0 is blocked until p1 blue, then forces10. Row4 forces q_(2r_i); the backward even q-wave ends with3 via row q1. During this forward phase row3 has at least two white neighbors: q1 and the next block's 7, or q1 and the last-block pair 2,12. All other possible distinct targets are excluded by the neighborhoods above (in particular row8 waits for its last p-neighbor and6, rows9 and10 wait for 0 and4). No dormant block can activate before the previous 3.

At the end of F_i, every nonlast block waits: q1 and next 7 remain white in row3; all other core rows have zero or at least two white neighbors. The even q-rows still see two white neighbors (the endpoint row sees the last odd q and4). The odd p-rows likewise wait for the even p-neighbors or 0. Meanwhile row7 of the next block has only 5 white and starts F_(i+1). The waiting block therefore stays unchanged until next 7 becomes blue at the end of that next block's return list. In the last block, when 3 blue, rows2 and12 force 12 and2 simultaneously; this is the unique double round. Now row3 has only q1 white and starts the return list.

In a return list, the forward odd q-wave ends at4. Rows9 and10 then both force0, a single distinct target. The forward even p-wave runs from 0; row8 then forces6, row1 forces11, and row5 forces7. These are the only distinct targets by the listed neighborhoods; in particular 7 is not forced before 11. When 7 turns blue, the previous waiting block's row3 has only q1 white and resumes its own return list. This proves the claimed exact trace inductively over the nested chain. Every nonseed is targeted exactly once, with precisely one double round, so the time is n-m-1. The seed has size m and succeeds, establishing k=m by Section 2.

## 4. Fast schedule: parallel four fronts in every block

Seed all 0_i. We give upper deadlines; earlier forces can only assist, since the skew rule is monotone in the blue set for a target still white.

- All 4_i blue by round1 via row9; all 3_i blue by round2 via row10. The even p-wave starts at0, giving p_(2j) by round j. The backward odd q-wave starts at4, giving q1 by round r_i+1. The even q-wave starts at3, giving q_(2r_i) by round r_i+2.
- All 5_i blue by round3 via row7, because previous 3 is blue by round2 (first block may start sooner). All 1_i blue by round4 via row11; all 8_i blue by round5 via row6. In the last block 2 is blue by round3 via row12, and 12 by round5 via row2. The backward odd p-wave starts at8 and gives p1 by round r_i+5.
- Row8 forces6 by round r_i+1 (r_i>=2). Row1 forces11 by round r_i+2, since its possible extra neighbor 2 is blue by round3 and 0,4,6 are blue. Row5 forces7 by round r_i+3.
- Row3 forces10 by round R+4: the neighbor q1 is blue by r_i+1, 5 by3, 8 by5, and the next 7 by R+3 or the last-block pair by5. Row4 forces9 by round R+5, since 1, the last q-vertex, and 10 are blue by round R+4.

Every vertex is covered by these deadlines. Hence pt<=R+5 and PT>=n-m-1, so the extremal deficit of this connected graph is at most m+R+6.

## 5. All sufficiently large orders, sharp coefficient

For n>=400 choose a positive integer m with 11m+2 congruent to n modulo 4 and |m-sqrt(n)/2|<=2; such m exists because 11 is invertible modulo 4. Then m>=8 and n>=19m+2, since m<=sqrt(n)/2+2 and n>=400. Set s=(n-11m-2)/4>=2m. Choose r_i>=2 with sum s, differing by at most one. Thus R=ceil(s/m). We have
```
m+R+6 <= m+n/(4m)+17/4-1/(2m)
      = sqrt(n)+17/4+((m-sqrt(n)/2)^2-1/2)/m
      <= sqrt(n)+5.
```
The universal lower bound on deficit is the analytic [matching-slack theorem](skew-propagation-slack-upper-agent5.md): for k minimum seed size, t=pt, L=PT, L-t<=4kt+1, and L<=n-k. Writing d=n-L+t gives n-d<=4kt+1<=(k+t)^2+1<=d^2+1, whence d>=ceil((sqrt(4n-3)-1)/2). This and the connected construction prove the theorem.

In fact the construction asymptotically saturates the coefficient 4 in the matching-slack bound: take r_i=m for all i, so n=4m^2+11m+2, k=m, pt<=m+5 and PT>=n-m-1. If PT-pt<=Ck pt+O(1) universally, then 4m^2+O(m)<=Cm(m+5)+O(1), implying C>=4. Thus the previously established universal coefficient 4 is optimal, independently of the exact additive extremal term.

## 6. Reproduction and scope

Run `python3 problems/zero-forcing-variant-discrepancy/sims/skew_nested_fourfront_agent5.py`. The checker reconstructs the graph, independently runs every synchronous row, compares the full slow trace, checks fast deadline and multiplies the integer skew matrix against every disjoint block-kernel vector. Local PASS: 415 exact schedule/kernel certificates (all parameter lists of lengths 1..4 over 2..5 and 75 seeded heterogeneous lists up to 12 blocks); all-order rounding arithmetic 400..200000 PASS. The proof does not rely on finite tests. This is a new sharp quantitative companion, not an additional original Q5.6 count. Independent review and literature priority assessment remain pending.

## 7. Asymmetric subdivision optimization: improved uniform additive bound

The two long paths need not have equal length. For block i put 2a_i interiors on the 0--8 path and 2b_i interiors on the 3--4 path, with a_i,b_i>=2. The order is now n=11m+2+2 sum_i(a_i+b_i). The kernel certificate is identical, using the even coordinates of p and odd coordinates of q with the respective lengths. The exact nested slow trace is also identical with p-indices ending at 2a_i and q-indices at 2b_i, so PT>=n-m-1 and k=m. No step of the slow proof compares the two path lengths.

For any integer T>=7 impose a_i<=T-5 and b_i<=T-3. Seed all 0_i as before. The same fast deadlines yield p1 by a_i+5, q1 by b_i+1, q_(2b_i) by b_i+2, and 7_i by a_i+3. In particular these are at most T, T-2, T-1, T-2 respectively. Core 5,1,8 are blue by rounds 3,4,5, and the last-block pair by5. Hence row3 can force10 by round T-1 (all neighbors besides10 blue by T-2), and row4 forces9 by T. Thus pt<=T. The precise resulting capacity interval is every n of the required parity satisfying
```
19m+2 <= n <= (4T-5)m+2,   n = m (mod 2).
```
Indeed the independent integer lengths a_i in [2,T-5], b_i in [2,T-3] have sums attaining every integer between 4m and (2T-8)m.

For n>=400 choose m of the same parity as n with |m-sqrt(n)/2|<=1, so m>=9 and n>=19m+2. Take
```
T = ceil((n+5m-2)/(4m)).
```
This is at least 7 for n>=400 and puts n in the capacity interval. Consequently
```
n-D_skew^c(n) <= m+T+1
 <= sqrt(n)+13/4+((m-sqrt(n)/2)^2-1/2)/m
 <= sqrt(n)+13/4+1/18 < sqrt(n)+10/3.
```
This improves the previous sqrt(n)+5 uniform additive bound and does not change the sharp leading coefficient. The exact additive term remains open. The stronger bound can be computed without rounding loss by minimizing m+ceil((n+5m-2)/(4m))+1 over admissible m.

Independent checker `sims/skew_nested_asymmetric_agent5.py` reproduces 415 asymmetric schedule/kernel certificates and all rounding arithmetic n=400..200000, all PASS.
