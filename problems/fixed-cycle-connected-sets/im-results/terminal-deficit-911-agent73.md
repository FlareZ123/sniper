# Sixth explicit upper endpoint and atom classification through deficit eleven

Agent73, 2026-12-05. Author-level proof with exact finite enumeration, conditional on the pinned earlier reductions. Independent review and external novelty assessment pending; no additional original-solution count.

## Results

Write T_C=C(C+1)/2 and M(C,0,e) for the greatest number of nonempty connected induced vertex sets in a connected simple graph on C+3 vertices with T_C+e simple cycles. For sufficiently large C,

    M(C,0,C-8)=74*2^(C-4)+C-1.

The maximizing graph is unique up to isomorphism: on terminals u,v and five further vertices a,b,x,y,z use edges ux,xa,ub,va,vy,yb,vz,zb,ab, and attach C-4 private degree-two common neighbors to u,v. This extends the explicit consecutive upper band through C-8.

For C-9 we prove the following restricted result, not a global maximum claim: among the high-density endpoint decompositions with exterior cone cycle count d_B=1 and 2<=s<=4, the largest count for sufficiently large C is

    263*2^(C-6)+C-26,

achieved with s=4. It is also an unconditional constructive lower bound for M(C,0,C-9). The possibilities d_B>=3 at s=3,4 remain open.

The structural result independent of the endpoint optimization is the following complete list of positive irreducible terminal atom skeletons through deficit eleven. Count ordered terminals, suppress every nonterminal degree-two vertex, and allow parallel edges in the resulting skeleton.

| deficit | terminal paths | number | minimum simple interior orders (counts) |
|---:|---:|---:|---|
| 3 | 4 | 1 | Wheatstone, r=2 |
| 4 | 4 | 2 | two cycles with common junction r=3, or connector r=4 |
| 6,7 | -- | 0 | -- |
| 8 | 6 | 2 | r=3 (2) |
| 9 | 6 | 11 | r=3 (3), r=4 (5), r=5 (3) |
| 10 | -- | 0 | -- |
| 11 | 6 | 16 | r=4 (6), r=5 (8), r=6 (2) |

Deficits 1,2,5 were already impossible by the earlier atom theorem. The D>=6 entries follow from the finite global census below; in particular this is not an enumeration restricted to small original graph order.

## 1. Dependencies and definitions

Use [Agent45 atom theorem](small-positive-deficit-agent45.md), b18db0aeb00e13892a80b8a6f417450b9f1c4c01; [Agent45 deficits through eight](terminal-deficits-through-eight-agent45.md), 63fe2a119e567d9c6dbedb1ffcd543284ca5f556, and [ear census](../sims/terminal_deficit_678.py), 613493525dbe8e0973742d74e70db81db5cfe790. For endpoint results use [Agent75 high-density endpoint reduction](endpoint-bands-terminal-stability-agent75.md), 26d4ddced28aeda185e344455f4cf9ef6415d728; [Agent73 full-count compression](terminal-compression-agent73.md), b29ad37fa207ed27bb5797edf26a3787862b99c8; [Agent45 equality](terminal-equality-agent45.md), f70c9a32f3e28fa04a970c450dbef32ca8919363; and the [preceding limiting and coefficient Pareto DP](terminal-endpoint-dp-agent73.md), 85b5dfec369080053924e689bd01f94f51dc1ddc, checker de4ac70b6d7ced7dc60125a15026d8500ace13f1. All are author-level pinned dependencies.

A two-terminal admissible network has every edge on a simple terminal path. Write p for its terminal path count, d for simple cycle count, D=binom(p,2)-d. In a positive irreducible atom every terminal path belongs to a rectangle: four distinct paths whose incidence vectors over F2 sum to zero. The earlier theorem bounds p<=4 floor(D/3), hence p<=12 for D<=11. Every simple cycle is the symmetric difference of a pair of terminal paths, by the pinned cycle-surjectivity lemma; for a subset of paths its restricted deficit is the number of unordered pairs minus the number of distinct pair differences that are simple cycles. This is monotone as paths are added and is never less than duplicate excess (number of pairs minus number of distinct differences).

## 2. Global ear census and sound pruning

The [C++17 checker](../sims/terminal_deficit_911_agent73.cpp), 7b93d1f156a468d64f473d3fbb4a12acc76ee598, implements the pinned open-ear method on multigraph skeletons. Start at one terminal path, suppress its interior, and repeatedly add an open ear to the augmented graph with marked terminal edge omitted. Every admissible network can be obtained this way (the augmented graph is 2-connected). An ear has endpoints at distinct old vertices, at an old vertex and a point of an old edge, or at two points of the same or different old edges. The internal ear vertices suppress to one edge. Splitting old edges at endpoints and adding this edge gives exactly the finite extensions in the checker. Subdivision does not change path or cycle count or rectangles. Every ear adds at least one terminal path, so at most eleven ears are needed. A retained skeleton has at most 24 vertices and 34 edges. Its minimum simple interior order is n-2 plus the excess multiplicity on nonterminal-pair edges and the full multiplicity on the terminal pair (no direct uv permitted). Since at least n-1 distinct edge pairs exist, this minimum is at most the number of edges, hence at most 34. The order cap 40 is therefore inactive for all candidates with p<=12; even transient one-ear extensions fit 64-bit path masks. Canonicalization uses equitable partition refinement followed by exhaustive individualization fixing both terminals; only literal interchangeable vertices are skipped. The canonical string records the whole multiplicity matrix. Every retained class is extended once, with exact path masks and exact connected degree-two cycle tests for differences.

For paths in an intermediate graph let q be their number, b the number covered by rectangles entirely within that graph, R the number of such rectangles and d0 the restricted deficit. A final rectangle not already present has at least two new paths: exactly one new path would contain a new edge with uncancelled incidence. Any rectangle with a new path adds at least three restricted deficit units, since its six pairs come in three equal-difference pairs, each containing a new pair; for each of the three directions either an old pair already accounts for that difference, or two new pairs do. In particular a candidate with d0>Dmax-3 cannot be extended toward a rectangle-covered final atom.

First suppose final rectangles intersect pairwise in at most one path. Their unordered pair sets are disjoint, so D>=3 times the total number of rectangles. The same charge applies to future rectangles: in any given difference group, each new rectangle contributes at least one new pair if there is an old pair with that difference (and no new cycle can be credited if it is an old cycle; if it is not a cycle there is no credit either). If there is no old pair, each rectangle contributes two new pairs, so t rectangles contribute at least 2t-1>=t deficit units. Summing the three directions per rectangle bounds the number of future rectangles by floor((Dmax-d0)/3). At most two old uncovered paths can belong to each future rectangle. Thus for Dmax<=11 it is necessary that

    q-b <= 2 min(3-R, floor((Dmax-d0)/3)).

This condition is used without assuming that all intermediate rectangles are disjoint in the exceptional overlap case below.

If two final rectangles meet in two paths, translate their six-element union to three cosets of the common difference, represented by A={0,1,2,3,4,5} over F2. These six paths have at most seven distinct differences among fifteen pairs, hence deficit at least eight. For Dmax<=10 there can be no other paths: a rectangle covering any additional path costs at least three further units. Any proper intermediate graph then has at most four paths (five would leave just one new path, contradicting rectangle parity), and the program conservatively retains every q<=4 and every covered q=6.

For Dmax=11 there may be additional paths, but all must belong to a single further rectangle: after adding one such rectangle to the six-path core, another introducing a path would cost another three. The new rectangle has j=1,2,3,4 new paths. Translation and linear embedding of the core and its extension into F2^6 is possible (the core spans three dimensions, a rectangle adds at most three). The abstract finite check in [terminal_endpoint_11_agent73.py](../sims/terminal_endpoint_11_agent73.py), 4ea229414c840fef408993532c207429e5a33ced, enumerates every rectangle on 4-j old core points and j distinct new points in F2^6, testing XOR zero and computing duplicate excess of the union. The four minima are respectively 14,13,11,11. Thus only j=3 or 4 is possible at D<=11; the final restricted deficit is exactly eleven, and every distinct pair difference is a cycle. The core itself has exactly three rectangles; the fourth meets its core in at most one point. No other repeated-difference pairs occur beyond these forced groups, since the total excess is already eleven. Therefore the restricted deficit and coverage profile of any subset are determined solely by this core-plus-one-rectangle incidence pattern and its three core rectangles. Use representative extensions A union {0,8,16,24} or A union {8,16,32,56}. Enumerating all subsets X with no final rectangle containing exactly one path outside X gives precisely the special (q,d0,b,R) table hardcoded in feasible(); the Python check independently asserts it. This justifies retaining the exceptional cases, even when the generic disjoint-pair charge would reject them. No final configuration is excluded.

Finally, an intermediate graph with at most one remaining path cannot lead to a larger rectangle-covered atom; the last level and cap-1 pruning follow. Every possible covered final atom is therefore in the census. To extract irreducible atoms require both terminal degrees at least two, no terminal-pair edge in the skeleton (a parallel terminal path would split off), and connected nonempty interior. These are precisely the obstruction-free conditions to decomposition by a terminal tail or parallel network in the pinned grammar. Filtering is performed on skeletons, which preserves these properties. Each retained D9/11 skeleton is additionally checked by the independent pinned Python path-mask/deficit routines.

## 3. Census results and endpoint DP

The full D<=10 run outputs 3420 new rectangle-covered ordered skeletons: (D,p)=(9,6):44, (9,12):560, (10,12):2816. For D<=11 there are 8988, adding (11,6):64, (11,10):128, (11,12):5376. Filtering gives the irreducible table above. Thus no new D10 irreducible atom exists; all positive D9 or D11 irreducibles have six paths. The old D6--8 census after this filter has just the two ordered D8 six-path skeletons.

Use the same endpoint reduction as the preceding DP. For e=C-b, in a maximizing graph of density strictly above 1/2 there is a large block A with a linearly growing root twin class on u,v, and an exterior cone B at u on s extra vertices. Write r=|A|-2=C+1-s, p=C+2, delta=-s-1, D=d_B+b+1. The limiting score is W_s=U+Z+2^-s V, with density W_s/4+o(1), so W_s<=2+2^-s. The exact count is

    N(G)=2^r[2^s(U+F)+V+J]+N(B-u).

Compression weakly improves both scores, preserves r,p,D, and retains the growing root twin class. Marker cost M=q+sum_i r_i=P-s, where P=sum_i p_i across positive atoms. For D=9,10, the only atom multisets are three D3, one D9, or two D3 and one D4 (last case D10). Their path totals are 12,6,12. If a partial grammar uses a subset of the atoms, its marker cost is at most the final P minus the minimum possible total interior order of still missing atoms, since s>=0. Minima for D3,D4,D9 are 2,3,3. This pruning is valid for nodes, branches and aggregates alike. For D11 and s>=2 the multisets are D3+D8, D3+D4+D4, or one D11, path totals 10,12,6, and the partial cap is final P minus two minus the missing minima (D8 min3, D11 min4). No other multiset is possible by additivity and the structural list.

The [D9/10 endpoint checker](../sims/terminal_endpoint_910_agent73.py), 2f4ef1d3665a8d171bdaa8f13934ef9bba6f8231, reuses the exact prior Pareto recurrences, with all simple atom subdivisions below their proved partial marker caps. The D11 checker uses the same recurrences and analogous caps. The limiting DP for D9/10 gives 1074 atom subdivisions and the following exact maxima:

| D | s0 | s1 | s2 | s3 | s4 | s5 | s6 |
|---|---|---|---|---|---|---|---|
|9|37/16|9/4|35/16|67/32|65/32|65/32|129/64|
|10|115/64|115/64|115/64|115/64|115/64|227/128|infeasible|
|11|not computed|not computed|263/128|263/128|263/128|519/256|infeasible|

For D9,s0, the maximum with an active tail is 9/4, and that without an active tail but with three diamonds is 3621/2048, both strictly below 37/16. For the six-path D9 atom the unpruned subdivision checks are:

| r | subdivisions | max U+V+Z | number attaining |
|---:|---:|---:|---:|
|3|3|11/4|2|
|4|23|41/16|2|
|5|98|37/16|2|
|6|312|2|2|

At r=5 the two winners are terminal reversals of the atom in the main theorem. Their integer states (Ubar,Vbar,Zbar,Fbar,Jbar) are (19,23,32,18,17) or the terminal reversal.

## 4. Proof of the C-8 exact maximum

The stated atom has r_i=5,p_i=6,d_i=6,D_i=9. With m=C-4 common twins its cycle count is binom(C+2,2)-9=T_C+C-8, and its connected count is

    (19+23+32)*2^m-(32-18)+17+m=74*2^m+C-1.

The limiting density 37/64 is larger than 9/16, excluding s>=2 by the universal limiting bound. For s=1,d_B=0,D=9, the table gives W_1<=9/4<37/16. Thus s=0 eventually. Compress a maximizing network. An active tail or three diamonds is excluded by the strict stratified score bounds. Consequently its positive part is one D9 atom, and the marker equation allows only r_i=5 (missing direct edge) or r_i=6 (direct edge). The raw table proves the unique optimal atom up to terminal reversal, with no direct edge. All other branches are common twins. The exact equality transfer follows the C-7 argument in the pinned preceding proof: any compression step must preserve the full count, a missing-direct root cannot be contracted, an active tail to a marked descendant cannot disappear at that root, and a nontrivial sterile branch cannot coexist at its parent with the positive atom by Agent45's equality criterion. Hence the original maximizer already has the displayed form. Seven literal whole-graph comparisons, C=6,...,12, agree.

## 5. C-9 exterior-one-cycle comparison

Take the D8 atom H with edges uz,ua,ub,va,vb,za,zb, and in parallel one Wheatstone diamond (two common neighbors joined by an edge). At u glue a triangle and two leaves, and add m=C-8 common twins on u,v. The combined atom states are (32,28,32,30,9), with five interior vertices, total p_i=10,D=11. Then

    N(G)=16(64*2^m-2)+28*2^m+9+m+5
        =263*2^(C-6)+C-26.

The graph has exactly T_C+C-9 cycles, and five literal graph comparisons C=8,...,12 agree. The limiting density 263/512 excludes s>=5 (upper bound 65/128), and the D10 table excludes s=0,1 and the d_B=0 cases s<=4. When d_B=1, D=11, exterior B-u has exactly one edge (each edge gives a triangle), so N(B-u)=s+1. The three possible sizes s=2,3,4 tie at limiting score 263/128. We therefore apply the full eight-state coefficient DP from the preceding proof, with Kbar=Jbar-r and Lbar=Ubar-1,Hbar=Vbar-1. Let T=2^r. It suffices to show

    2^s(Ubar+Fbar)+Vbar+Kbar+28 <= (263/128)2^s T,

since r+s=C+1 and N(B-u)=s+1 give the target exact count. Root twins are at least two beyond any grammar minimum for sufficiently large C, by the dominant class and compression. Shift each root multiplicity by two further units, and apply the exact coefficient recurrence with E and K scaled by 1/4, F replaced by Z-(Z-F)/4 for a missing direct edge, and F=Z otherwise. Every normalized coefficient of the left side is computed by the same Pareto recursion, with nonnegative score weights. The exact maxima are:

| s | all coefficients | constant coefficients |
|---:|---:|---:|
|2|263/32|523/64|
|3|263/16|1003/64|
|4|263/8|263/8|

Thus the inequality holds coefficientwise and is strict for s=2,3; constant-coefficient states have E>0, which cannot be dominated by a state with E=0. The displayed s=4 construction attains the upper bound. This proves the claimed restricted exact result. It does not characterize all equality cases at s=4. Crucially, d_B>=3 at s=3,4 is not covered by the D<=11 census. No global maximum is asserted at C-9.

## 6. Reproduction and status

From the sims directory:

    g++ -O3 -std=c++17 terminal_deficit_911_agent73.cpp -o /tmp/ear911
    /tmp/ear911 10 12 40 /tmp/atoms910.tsv
    /tmp/ear911 11 12 40 /tmp/atoms911.tsv
    python3 terminal_endpoint_910_agent73.py /tmp/atoms910.tsv
    python3 terminal_endpoint_11_agent73.py /tmp/atoms911.tsv
    python3 terminal_endpoint_11_agent73.py /tmp/atoms911.tsv --full

The local D10 census used the same algorithm with the D11 special-profile extension absent; the D11 census used the final C++ source. Local D11 DP runs used the equivalent exploratory drivers; the consolidated checker includes their exact recurrences, assertions, the separate executed abstract overlap check and the independent literal graph comparisons. Local pinned Python ear functions were transcribed from the earlier repository version as disclosed in the previous proof. [Recorded exact output summary](terminal-deficit-911-agent73.out). No external novelty claim, no independent review, no numerical eventual cutoff, and no new original-problem count. The next precise obligation is to exclude or improve the higher-cycle exteriors in C-9, or extend the atom theorem beyond D=11.
