# First-band multi-group theorem and complete five-extra-color threshold

Agent 111, 2026-12-11. Author-level original partial resolution of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The original unrestricted problem is not claimed solved.

**Theorem A (simplified proof, superseded in scope by [entire unequal first band](first-band-all-g-agent111.md)).** Let m=gr+e, g>=2, 1<=e<r, n=qm+r, 1<=q<r, d=r-q. Suppose de<=r and
```
C_big = q(r+2e)+e^2-(g-2)de >= 0.
```
Then w^1(K_(m,n))=n+d(g-1)+1. In particular this holds throughout the first band de<=r whenever g<=q+2, and for EVERY g=3 (no further condition on d or e). This is a new multi-group result beyond the previously established g=2 or d=1 cases.

**Theorem B (complete fifth threshold).** With 1<=m<=n=qm+r, 0<=r<m, d=r-q, a=m-r and d>0,
```
w^1(K_(m,n)) <= n+5 iff da <= min(5r,4m-3r),
w^1(K_(m,n)) = n+5 iff min(4r,3m-2r)<da<=min(5r,4m-3r).
```
For d<=0, w^1=n as before. Thus every instance through five excess colors is now classified. The proof uses Theorem A, a new three-stream reverse construction, existing exact families, and ten explicitly certified finite instances. No solver infeasibility or unverified numerical assertion is a premise.

Throughout all colors and windows are zero-based, integer, half-open. The original proper near-interval condition is equivalent to row palettes of n distinct colors in windows of length at most n+1 and column palettes of m distinct colors in windows of length at most m+1, with all colors used. We use the [grouped-window detachment theorem](wrapped-benchmark-agent17.md): integer incidence counts for each row group, column group and color suffice if (i) every row/column pair of groups has total equal to the product of its sizes, (ii) counts at each color in each group are at most the group's size, (iii) colors respect windows. This follows from two ordinary bipartite multigraph edge-colorings after choosing the color incidences, and yields a literal proper matrix.

## 1. Theorem A: column schedule

Write L=m+1, a=r+e, s=d(g-1)+1, H=gd+1, t=qL+H=n+s. The unconditional residue budget of Agent17 gives lower bound n+ceil(d(m-r)/r)=n+s, so only the upper bound remains.

Initial column group I has r columns and start 0. For k=0,...,q-1 and i=1,...,g-1 put an ordinary group O_(i,k) at start kL+id, of size r if i<g-1 and a otherwise. Add extra group E_k of size r at start kL+v_k, with
```
v_k=m-floor((k+1)m/r), v_(-1)=L,
x_k=(k+1)e mod r, x_(-1)=r.
```
All windows have length L. There are r+qm=n columns. As de<=r, floor(qe/r)=e-1, so v_(q-1)=gd+1, x_(q-1)=r-de; hence all windows fit t. The ordinary streams replace their predecessors exactly at expiration, and the extra stream overlaps its predecessor (I initially) on J_k=[kL+v_k,kL+v_(k-1)). This interval has length T_0=g+1 or T_k=g+floor((k+1)e/r)-floor(ke/r) for k>=1. Every ordinary group at level k contains all of J_k. Off these overlaps raw coverage centrally is m; on them it is m+r.

On J_k remove r holes per color, using quotas equal to the sizes of all ordinary groups, x_(k-1) from the old extra, and r-x_k from the new extra. Their sum is rT_k by integer division. Each quota fits its group size and all these windows contain the whole overlap, so greedy allocation works (fill colors consecutively with the quotas, splitting a quota at a color boundary if necessary). Put final carry x_(q-1) at t-1. Thus every group uses exactly its size in holes; available degree at each central color is m. The initial degrees increase by r at id, i=0,...,g-2, and by a at (g-1)d. At final ordinary expirations qL+id, i=1,...,g-1, the degree drops by that group's size; the final extra alone supplies r except at t-1, where it supplies de>0. Every color occurs.

Use g row groups, small labels 0,...,g-2 of size r with interval [id,id+n), and big label C=g-1 of size a with window [(g-1)d,t) of length n+1. We now construct all group-color incidences.

## 2. Cyclic boundary blocks and exact residual quotas

Let B=qg+1. The B d-blocks of merged times, in increasing order, are
```
[kL+id,kL+(i+1)d) (0<=k<q,0<=i<g),
[qL,qL+d).
```
For early block i<g-1 at k=0, merge each c with c+n (keep both actual incidences labeled by their original colors). Other blocks are unmerged. This is safe because no column window contains both members of a merged pair. The final unmerged color t-1 is not in these blocks. The remaining colors are the q central segments S_k=[kL+gd,(k+1)L), length H_res=gq+e+1.

Assign birth indices 0 to I, kg+i to O_(i,k), and (k+1)g to E_k. At cyclic block b the active group identities are exactly the g groups of birth indices b,b-1,...,b-g+1 modulo B. Indeed ordinary groups start at their birth block and replace after g blocks; old extra survives through the last block of its level, the new one starts within the following residual segment and is present at the next level's first block. The final extra is present in wrapped early blocks 0,...,g-2 through their late members; the last ordinary i is present in wrapped blocks 0,...,i-2 via late members and expires before wrapped block i-1. Thus every group appears at exactly g consecutive cyclic blocks. On early merged block i, the groups of ages 0,...,i belong to the initial member, the rest to the final member. This can also be checked directly from c+n=qL+(i+1)d+off. All block incidences are hole-free, since J_k starts at or after kL+gd+1.

Give each active group r incidences per color of its age label, age=(b-birth mod B) in 0,...,g-1. If its size is a rather than r, give its remaining e incidences to C. Each small label then has r incidences per merged time, C has a if a big column group is active, otherwise r. Big groups' g-block lifetimes cover qg blocks without overlap: their sole missing block is the wrapped block i=g-2. At an early merged block, any big group is a late group (unless i=g-1, which is not merged), and C is a late label, so no e incidence is assigned to the wrong side. At the all-small gap, C is late and has a deficit e per color. At unmerged blocks every eligible label is active. Thus all row windows hold. Assign t-1's de incidences to C; C's total missing colors in aggregate are de from the gap block and a-de at t-1, totaling a. All small row groups are interval.

For each small column group, the cyclic blocks contribute d*r to each label, leaving q*r for each small label and r(q+e) for C (before the final special color allocation). A big group gets d*r per small label and d(r+ge) for C; its remaining small-label quota is r(q+e) each, and remaining C quota is exactly C_big. This is nonnegative by assumption. In particular if g<=q+2, de<=r gives C_big>=2qe+e^2>0; g=3 always satisfies g<=q+2.

## 3. The local max-flow reduction, all cuts proved

We allocate the residual colors independently in each S_k. The participating groups are g-2 small ordinary groups, one big ordinary group, old extra X (I for k=0, E_(k-1) otherwise), and new extra Y=E_k. Each ordinary group is present throughout the segment. X is present through J_k and Y from J_k onward. On the overlap raw coverage m+r loses r holes, elsewhere raw and available coverage m. The group capacities at a color are the sizes minus prescribed holes.

First allocate only C. The exact quotas in S_k are
```
small ordinary: r(q+e) each;
big ordinary:   C_big;
X:              r(q-k)+e(r-k);
Y:              a(k+1).
```
They sum to a H_res by direct expansion. All individual quotas are nonnegative and at most their available total capacities. For ordinary groups these capacities are size*(gq+e). For X, its capacity is r(v_(k-1)-gd)-x_(k-1) = gr(q-k)+e(r-k), including k=0 by v_(-1)=L,x_(-1)=r. For Y it is r(L-v_k)-(r-x_k)=(k+1)m. Thus X's complementary aggregate small-label quota is (g-1)r(q-k) and Y's is (g-1)r(k+1).

An integer flow allocating C exists iff for every subset T of participating groups its quota sum is at most sum over colors c of min(a, available capacity of T at c). This is the ordinary bipartite max-flow/min-cut criterion, with group demands and uniform color demand a. Verify ALL cuts as follows.

* Single groups: their available degree at any color is at most a; hence capacity sum equals their total available capacity and exceeds or equals quota.
* A subset containing the big group and at least one other group has capacity a at every color: outside overlap the big group alone has a; on overlap every other group is present and their raw combined capacity is at least a+r, losing at most r holes. So the subset bound is automatic from the total quota.
* A subset of at least three small groups has at least two active outside the overlap (only one of X,Y can be absent there), and at least three on the overlap, losing at most r. As 2r>=a it has capacity a everywhere.
* A pair of small groups has capacity at least r at every color: at least one is active outside overlap, and both are present on overlap with raw 2r losing at most r. It suffices to bound its quota sum by r H_res.

For the last case, de<=r=q+d implies e<=q+1: d(q+1)-r=(d-1)q>=0. For two ordinary small groups, 2r(q+e)<=r(gq+e+1) since (g-2)q+1>=e (such a pair implies g>=4). For ordinary plus X, subtracting the pair quota from r H_res gives r((g-2)q+k+1)-e(r-k)>=r(q+1-e)>=0 because g>=3. For ordinary plus Y, use k+1<=q, e<=r, g>=3 to get r(q+e)+a(k+1)<=r(gq+e+1). For X+Y the difference is r(g-1)q-e>=0 since g>=2, q>=1, e<r. Empty subset trivial. This exhausts every cut without a numerical solver.

After this C-flow, every color has (g-1)r remaining incidences; every group residual demand is divisible by g-1. Divide the remaining incidence multigraph into g-1 equally balanced labels: split group vertices into clones of degree g-1 and color vertices into r clones of degree g-1, independently distributing edges, then properly edge-color the resulting bipartite multigraph with g-1 colors (or repeatedly apply integral flow to the fractional equal split). Each small label receives r per color and 1/(g-1) of each group's residual quota. Thus each ordinary small group receives q*r per small label, big ordinary receives r(q+e), old extra X receives r(q-k), new Y receives r(k+1). Across adjacent segments an intermediate extra receives r(k+1)+r(q-k-1)=rq; I and last extra receive rq at their only segment. These are precisely the residual pair quotas from section 2. The big-label margins likewise follow by complement.

Detachment gives a proper t-coloring with all prescribed near-interval windows and all colors. This proves Theorem A. [Executable exact construction](../sims/near_first_band_multi111.py) implements the proof with integer network flows and independently verifies every group quota, capacity, row window and color. It is not a MILP feasibility assumption.

## 4. Necessity of Theorem B

For m>=2r the general residue bound gives da<=5r if w^1<=n+5, exactly the stated min (as 4m-3r>=5r). For m<2r we need da<=r+4a. If d<=3 this holds automatically. Otherwise pad colors to [0,n+5), place each row in a length n+1 window whose start is among 0,...,4, with one omitted color. Mod L=m+1 each window contains q copies of every residue and an extra length-(d+1) circular arc from its start. The residues 4,...,d belong to ALL these arcs, even if some arcs wrap. Each such common residue would occur m(q+1) times before holes, but columns use distinct residues mod L and hence it can occur at most n=mq+r times. It forces a omissions; there are d-3 common residues and only m omissions. Thus (d-3)a<=m=r+a, equivalent to da<=r+4a. This proof includes the wrap cases and does not rely on treating a circular interval as nonwrapping.

## 5. New reverse fifth lane (a=2)

Let m=r+2, g0=floor(r/2), u=r mod 2, d=g0+4, q=r-d, n=qm+r, t=n+5. Then 2q=r+u-8. For r>=11, q>=2; r=9,10 are finite cases in section 6. The four-extra theorem gives lower bound n+5; construct with exactly that many.

Use row group A of 4 rows in [0,n+1), B of r-2 rows in [4,t). Write b=r-6>=5, L=m+1, P_k=(k+1)m, P_f=qm, C=qL+4. Initial I size5 at start0, P size r-3 at start4. At each nonfinal level k=0,...,q-2 add three extra streams:
```
S_k size 2 at P_k-2;
E_k size 4 at P_k+1;
L_k size b at P_k+j_k, j_k in {3,4}.
```
For each k=1,...,q-1 add ordinary O_k size2 at kL+4. At final level replace the extras by F1 size2 at P_f-2, F2 size r-2 at P_f+2. All column windows have length L; total columns m+(q-1)r+r+2(q-1)=n. The final two windows end at n+1 and t respectively. All other windows fit. Every ordinary O_k contains [P_k-2,P_k+5): its start km+k+4<=km+r=P_k-2 since k<=q-1 and q+4=r-g0; its end is P_k+k+5.

Initial holes. Put one I-hole on each of 0,1,2,3. At m-2,m-1,m the new S_0 gives raw overload2 per color; put P-holes 2,2,1 there and the last I-hole at m. At m+1 I expires and E_0 starts; S_0+E_0 has size6, one greater than I. The raw overload is therefore one on m+1,...,m+4 until P expires at m+5, in addition to the late stream overload. Set j_0=4. Spend the four baseline holes from P, except when r=11 spend one E_0-hole at m+1 instead. Write s0=max(0,12-r) (0 or1), P_rem=max(0,r-12). The remaining P quota is P_rem after these baseline holes. On m+4 the new L_0 creates additional overload b. If q=2, spend 4-s0 E_0-holes there; otherwise spend none. Spend the remaining P_rem there, and fill the remainder of the b demand from L_0. All quotas fit: for q>=3, r>=13, P_rem=b-6, L_0 spends6 and carries x=b-6; E_0 retains4. For q=2 (r=11,12), L_0 spends2 and carries x=b-2, E_0 quota exhausted. S_0 retains2.

Intermediate levels k=1,...,q-2. S streams overlap at the single color P_k-2; remove the two old S holes. E streams overlap at P_k+1; remove the four old E holes. Each new S retains2, and new E retains4 except at the LAST nonfinal level, when it must spend its four holes on its own late overlap. Let e_k=4 at k=q-2 and zero otherwise. For the late stream use
```
Delta=floor((x+2+e_k)/b), x'=(x+2+e_k) mod b,
j'=j-Delta.
```
The late overlap [P_k+j',P_k+j+1) has b overload per color. Spend x old late holes, two O_k holes, e_k new E holes, and b-x' new late holes, greedily. Their sum equals b(1+Delta), every quota fits and all groups contain the overlap. For q>=3 the initial x=b-6 and total increments 2(q-2)+4 give b+(r+u-14), where 0<=r+u-14<b. Thus exactly one wrap, all j in {3,4}, and final x=r+u-14,j=3. In q=2 case there are no intermediate levels and x=b-2,j=4. These facts show late overlaps are disjoint from early/main overlaps and all are within the stated windows. The E group at the last nonfinal level has spent all its holes before its final expiration.

At final level, S_old overlaps F1 at P_f-2; remove the two old S holes. Old E expires exactly at P_f+2 when F2 starts. Until old L expires at P_f+j+1 there is b overload per color (F2 replaces E+L). Spend x old L holes, two final O holes, two F1 holes, and r-2-u F2 holes, greedily over [P_f+2,P_f+j+1). Their sum is 2b when j=3 and 3b when j=4 by 2q=r+u-8. Put remaining u F2 holes at t-1. All group quotas are exhausted. Ordinary windows replace at their exact expiry; the final ordinary expires C>=P_f+j+1. The exact available color degree is
```
4 on [0,4), m on [4,C), r on [C,n+1),
r-2 on [n+1,t-1), r-2-u at t-1.
```
No omitted overload: initial changes as enumerated above, three extra streams replace on their disjoint overlaps, and final F1/F2 exactly replace them except for listed overlap; C then removes two ordinary columns, n+1 removes F1, and last holes remove u. Every color occurs.

A-incidences. Give I four per color on [0,5), P four on [5,m-2), and P and S_0 two each on [m-2,m+2). These counts fit windows and capacities (initial P hole counts at these latter colors at most2, S_0 has none there). They meet I's 20, P's 4(r-3), S_0's 8 quotas. For each k>=1 nonfinal give O_k and S_k two each on [P_k-2,P_k+2); each has quota8 and no holes there. For every nonfinal k give E_k four per color on [P_k+2,P_k+6) and L_k four on [P_k+6,P_k+r). These are windows of the groups, total 16 and 4b as required. If E_k has own late holes in its block, transfer precisely that count at the affected color to L_k, whose available capacity is at least the transferred count (the late holes total b). Swap back the same count from L to E at a distinct partner P_k+6 or P_k+7 in the L-block. There are at most two defective colors, b>=5, and the partner positions have no holes (own overlaps are at +3/+4 and the next-level first overlap starts at P_k+r). This preserves all color and pair totals. The exceptional r=11 E-hole at m+1 lies outside its block and needs no swap.

At the final block assign two each from O_(q-1) and F1 on [P_f-2,P_f+2), then four from F2 on [P_f+2,n+1) except deficits two at each of C,C+1. These two colors lie in [C,n+1) since n+1-C=g0+1>=6. F2 available capacity at least4 throughout its A-block (late holes per color <=b; final u holes outside). This block length r-1 and four deficits give F2 exactly 4(r-2) incidences. All A-color totals are four on [0,n+1) except the two deficits of two; zero outside. Complementary B counts vanish before4, at most r-2 everywhere, and meet pair quotas by subtraction. Detachment proves w^1=n+5. [Exact constructor](../sims/near_rev5_construct111.py) verifies this arithmetic certificate for every r in a specified finite range; the proof itself is uniform.

## 6. Exhaust all fifth-frontier cases

Use the prior [four-extra theorem](four-extra-color-agent111.md), so only parameters with min(4r,3m-2r)<da<=min(5r,4m-3r) remain.

Forward m>=2r: this is 4r<da<=5r. For d=1 use [balanced first band](balanced-phase-agent111.md). For d=2, m=3r+e, 1<=e<=r/2, use Theorem A with g=3. For d=3, m=2r+e, r<3e<=2r, use [forward second band](forward-second-band-agent111.md) when e>=4 and qe>=r. The only omitted pairs (r,e) are (4,2),(5,2),(5,3),(6,3),(7,3),(8,3), by r>=4 and r/3<e<=2r/3 (for r>=9 both hypotheses hold). For d=4, m=2r+e with 1<=4e<=r use [two-group exchange](two-group-exchange-agent111.md). For d=5 only m=2r, covered by [divisible remainder](divisible-remainder-agent111.md). Larger d impossible.

Reverse m<2r: write a=m-r, g0=floor(r/a), b0=r-a. The new frontier r+3a<da<=r+4a is exactly d=g0+4. If a>=4 use h=4 in [reverse split carry](reverse-split-carry-agent111.md): h<=a; if b0>=a use its first lane; otherwise b0+floor(a/b0)>=4 (b0>=4 obvious; b0=1,2,3 immediate from a>=4), so its third lane holds. For a=3 use [reverse boundary](reverse-boundary-agent111.md) with h=a+1 for r>=9, q>=2; the only exceptions are r=7,8. For a=2 use section 5 for r>=11, and exceptions r=9,10. For a=1 d=r+4 impossible. Thus precisely ten finite instances not covered by the analytic families.

The [literal finite group certificates](../sims/near_five_small111.json) give these ten instances with (m,n,t)=(10,14,19),(12,29,34),(13,31,36),(15,51,56),(17,75,80),(19,103,108),(11,20,25),(12,22,27),(10,17,22),(11,30,35). Each specifies row start/size, column start/size and holes, all but last row-label counts; the last label is the exact complement. [Independent verifier](../sims/near_five_verify111.py) checks positivity, all window support, hole budgets, every group pair quota, per-color capacities and surjectivity using only integer arithmetic. MILP was used to discover them, not to justify any lower or upper theorem. Detachment proves the upper bound from each exact certificate. This exhausts all cases and establishes Theorem B.

## Evidence and scope

Theorem A is a new constructive sufficient criterion, not the general wrapped relaxation conjecture. The condition C_big>=0 is a limitation of the particular age allocation; its failure does NOT prove non-colorability. The first-band constructor passed all 510 admitted cases in the stated grid through r=9; a longer grid was stopped by the local timeout after r=9, not a failed certificate. The reverse constructor passed all 140 values 11<=r<=150. All ten finite certificates checked independently. [Lean scalar checks](../sims/NearFive111.lean) prove 14 arithmetic statements including every nontrivial small-pair cut, quota identities, carry and gate; Lean 4.36.0-rc2 --error=hasSorry, standard axioms only. The max-flow, window geometry and detachment proofs remain prose. Independent nonauthor review and scoped novelty pending. No new complete-original count. The C_big restriction has been removed in [the stronger theorem](first-band-all-g-agent111.md). Next: extend multi-block allocation to k=ceil(de/r)>1 and to wrapped windows.
