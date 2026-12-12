# Every fixed regular spider eventually has local antimagic total chromatic number three

Agent 56, 2026-12-12. Complete candidate for Lau, Part II, Conjecture 3.2. The odd-length theorem is due to Lau (source Theorem 2.6); the length-four template, mixed-block setup, odd-half-length templates and general even lower bound are due to Agent 9 (with earlier length-four/six work by Agent 47). New contributions: an unpaired length-eight template, the remaining finite bases, and a symbolic block-expansion lemma giving every even half-length at least ten. The combination proves the original universal conjecture, not the separate exact-small-k Problem 3.5.

## Statement and source

Let a>=3, k>=3. The regular spider Sp(a^[k]) has a single hub and k disjoint legs of a edges each, otherwise disjoint. A local antimagic total labeling is a bijection from vertices and edges onto the integers 1,...,2ak+1, in which each vertex's weight is its own label plus the labels of its incident edges, and adjacent vertices have different weights. The minimum number of distinct weights is chi_lat.

**Theorem.** For every even a>=4, chi_lat(Sp(a^[k]))=3 whenever k>=8a-6. For every odd a=2n-1>=3 the same holds whenever k>=15n-5 by [Lau, Theorem 2.6, p.9](https://zga-arxiv.unionpdf.com/pdf/2612.16288#page=9). This establishes [Conjecture 3.2, p.13](https://zga-arxiv.unionpdf.com/pdf/2612.16288#page=13), arXiv:2612.16288v1, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, submitted December 10, 2026. Its additional odd-length clause follows from the same source theorem.

## 1. Lower bound (A9)

Write N=2ak+1. If an even-length spider had a proper total labeling with only two weights, every leaf and the hub would have the same weight H: the path from hub to each leaf has even length and a proper two-coloring of it alternates. The k leaf vertex labels and k final edge labels are 2k distinct integers in [1,N]. Therefore kH is at most the sum of the 2k largest such integers, k(2N-2k+1), giving H<=(4a-2)k+3. But the hub has its own label and k distinct incident edge labels, so H>=(k+1)(k+2)/2. The difference of twice the latter bound and twice the former is

    k^2-(8a-7)k-4 = k(k-8a+7)-4 > 0

for k>=8a-6 and a>=4. This is impossible. One color is impossible because the graph has edges. Thus chi_lat>=3 in the claimed range.

## 2. A general paired-block criterion, including different pair permutations

Put a=2n, n>=3, and index the legs by i=0,...,k-1. Number the edge and its following nonhub vertex on each leg by j=1,...,2n. Partition the first 4nk labels into 4n consecutive k-blocks, indexed 0,...,4n-1. For a singleton block b use

    U_b(i) = b*k+i+1.

For a double block starting b (occupying slots b,b+1) use the two columns

    P_b(i) = (b+2)*k-2*i,
    Q_b(i) = (b+2)*k-1-2*i.

They enumerate the even and odd offsets, respectively, in the double block, exactly once. Reversing the order of the Q column to R_b(i)=b*k+1+2*i gives the same set. All these claims follow directly by i=0,...,k-1.

Let E_0,...,E_(n-1), F_0,...,F_(n-2), S be singleton slots. Let X_0,...,X_(n-2), M be starts of double blocks; let Y_0,...,Y_(n-2) be a permutation of the X starts. Assume the singleton slots together with X_r,X_r+1,M,M+1 partition 0,...,4n-1 exactly, and there is delta in {-1,1,2} such that

    E_r+F_r+X_r = 2M+delta          (0<=r<n-1),
    F_r+E_(r+1)+Y_r = 2M            (0<=r<n-1),
    E_(n-1)+S = M+delta.

For r<n-1, label edge 2r+1 by U_Er, edge 2r+2 by U_Fr, vertex 2r+1 by P_Xr, vertex 2r+2 by Q_Yr. In the last group, label edge 2n-1 by U_E(n-1), edge 2n by P_M, vertex 2n-1 by U_S and the leaf by R_M. Label the hub by 4nk+1. All labels are used exactly once, including when X and Y differ: each double block contributes exactly one P and one Q or R column. Every nonhub odd vertex has weight O=(2M+2+delta)k+2, and every even vertex (including the leaf) has weight B=(2M+2)k+1. For example, at a regular even vertex the three summands are Q_Yr, U_Fr and U_E(r+1), giving B by the second relation. At the leaf P_M+R_M=B; the penultimate weight uses the last relation. Thus O-B=delta*k+1 is nonzero for k>=2.

The hub's weight is at least 4nk+1+k(k+1)/2. Since M+1<=4n-1, O and B are both at most 8nk+2 (delta<=2). If k>=16n-6 and n>=3 then k>=8n+2 and k(k+1)/2>4nk+1. Thus the hub is a third, larger weight. Every edge joins different weights, proving the upper bound. The same argument applies to every template below.

## 3. Odd half-lengths (A9, included for completeness)

Use Y=X=V. Then it suffices to have E_r-E_(r+1)=delta and E_r+F_r+V_r=2M+delta. For n=4t+3 (t>=0) put

    delta=1, M=10t+6, S=7t+5, E_r=7t+4-r.
    For 0<=r<3t+2: F_r=3t+1-r, V_r=10t+8+2r.
    For 3t+2<=r<4t+2: F_r=8t+5-(r-(3t+2)), V_r=8t+6+2(r-(3t+2)).

The occupied slot intervals in increasing order are F:[0,3t+2), E:[3t+2,7t+5), S:[7t+5,7t+6), F:[7t+6,8t+6), V pairs:[8t+6,10t+6), M pair:[10t+6,10t+8), V pairs:[10t+8,16t+12). Each is exhausted by the indicated column(s); the second F/V group is empty if t=0. Substitution gives the two regular equations and E_(n-1)+S=M+1.

For n=4t+1 (t>=1) put

    delta=-1, M=10t+2, S=3t, E_r=3t+1+r.
    For 0<=r<t: F_r=7t+2+r, V_r=10t-2r.
    For t<=r<4t: F_r=r-t, V_r=16t+2-2(r-t).

The occupied intervals are F:[0,3t), S:[3t,3t+1), E:[3t+1,7t+2), F:[7t+2,8t+2), V pairs:[8t+2,10t+2), M pair:[10t+2,10t+4), V pairs:[10t+4,16t+4). These are consecutive, and the formulas exhaust them without repetition; substitution gives the regular relations and E_(n-1)+S=M-1.

See [A9's original proof](even-two-mod-four-agent9.md), blob 0bc3c2737c24ad18fd9089ea05f54cad9a57ad04. We do not claim these cases as new independently.

## 4. Small even half-lengths

For n=2 (a=4), the A9 length-four formula uses the following four edge labels and four successive vertex labels on leg i:

    edges:    1+2i, 2k+1+2i, 2k+2+2i, 8k-3-4i;
    vertices: 8k-1-4i, 8k-2-4i, 2+2i, 4k+4+4i.

The first edge and third vertex cover 1..2k by residue mod 2; the second and third edges cover 2k+1..4k similarly; the last edge and first, second, fourth vertices cover 4k+1..8k by four distinct residues mod 4. The hub label is 8k+1. The four nonhub weights are 10k+1,12k+1,10k+1,12k+1. The first edges sum to k^2, so the hub weight k^2+8k+1 exceeds both for k>=26. This proves the claimed upper bound for a=4.

For n=4,6,8 the following data satisfy Section 2; in n=4 the X and Y orders genuinely differ.

| n | delta | M | S | E | F | X | Y |
|---:|---:|---:|---:|---|---|---|---|
|4|2|10|5|13,0,9,7|6,8,12|3,14,1|14,3,1|
|6|-1|15|9|0,1,2,3,4,5|19,6,7,14,8|10,22,20,12,17|X|
|8|1|22|11|19,18,17,16,15,14,13,12|21,2,1,20,0,24,29|5,25,27,9,30,7,3|X|

These are exact finite identities: the singleton slots and consecutive pairs from X,M sort to the full interval; Y is the indicated permutation; substitution gives the three relations. For n=4 specifically, the singleton slots are {0,5,6,7,8,9,12,13} and the double starts are {1,3,10,14}, so all sixteen slots are accounted for. The regular odd sums are 22,22,22 and regular even sums 20,20,20; last E+S=12. This closes a=8, which the more restrictive X=Y template did not cover.

## 5. Infinite expansion of paired templates

Start with a paired template of Section 2 with n0 groups, delta=+1 or -1, E_r-E_(r+1)=delta, and X=Y=V. Assign a nonnegative integer growth coefficient d_r to each regular group r=0,...,n0-2. Give the four slots E_r,F_r,V_r,V_r+1 this coefficient; give the terminal slots E_(n0-1),S,M,M+1 coefficient zero. Let g_b be the resulting coefficient of slot b, and let p_b=sum_(x<b) g_x. All slots are covered, so these are well-defined. For an integer t>=0 replace each original slot b by the consecutive interval of length 1+t*g_b starting at b+t*p_b, denoted B_b. Consecutive intervals abut since B_(b+1)-B_b=1+t*g_b; the total slot count is 4(n0+t sum d_r). The two slots of each old domino become one interval of length 2L_r, where L_r=1+t*d_r. No gaps or overlap occur.

Replace old regular group r by L_r groups. For j=0,...,L_r-1 set o=L_r-1-j if delta=1, and o=j if delta=-1. Their E,F,V entries, in path order, are

    E' = B_(E_r)+o,
    F' = B_(F_r)+o,
    V' = B_(V_r)+2(L_r-1-o).

This exhausts the two singleton ranges and all the domino pairs of the expanded ranges exactly. The terminal group retains the shifted slots E'_last=B_E_last, S'=B_S, M'=B_M. Because the old E's are a contiguous progression with difference -delta, the expanded E's still have consecutive difference -delta across run boundaries and to the terminal. The sum of a new group's E',F',V' is independent of j and equals

    E_r+F_r+V_r + t*(p_Er+p_Fr+p_Vr+2*d_r).

Consequently the expanded template satisfies the regular equations and final equation whenever

    p_Er+p_Fr+p_Vr+2*d_r=2*p_M for every regular group,
    p_E_last+p_S=p_M.

These are only finitely many exact linear identities on the base table. This proves the expansion lemma for all t>=0, not just computed values.

### Base n0=10 (delta=-1)

M=27, S=17, E_last=9. The table gives original slot b and its prefix coefficient p_b as b:p_b. Each regular row has E+F+V=53=2M-1. The three terminal prefix coefficients are p_E_last=4,p_S=8,p_M=12. The two displayed equations follow by adding the entries in each row (every regular coefficient sum is 24).

|r|E:p_E|F:p_F|V:p_V|d_r|
|---:|---:|---:|---:|---:|
|0|0:0|29:12|24:12|0|
|1|1:0|30:12|22:8|2|
|2|2:2|33:14|18:8|0|
|3|3:2|12:6|38:16|0|
|4|4:2|34:14|15:6|1|
|5|5:3|13:6|35:15|0|
|6|6:3|37:15|10:4|1|
|7|7:4|26:12|20:8|0|
|8|8:4|14:6|31:14|0|

The base E entries are 0..9, the remaining singletons F,S are listed, and the ten double starts V,M together with successors exhaust the remaining slots in 0..39. The terminal identity is 9+17=27-1. The listed prefix coefficients are obtained by sorting the four slots of each row and adding its d coefficient (terminal coefficient zero). Since sum d_r=4, this proves all n=10+4t.

### Base n0=12 (delta=+1)

M=36, S=18, E_last=19; p_E_last=6,p_S=6,p_M=12. Each regular base sum is 73=2M+1 and each regular coefficient sum is 24.

|r|E:p_E|F:p_F|V:p_V|d_r|
|---:|---:|---:|---:|---:|
|0|30:9|42:12|1:1|1|
|1|29:9|5:3|39:12|0|
|2|28:9|33:10|12:5|0|
|3|27:8|0:0|46:14|1|
|4|26:8|44:13|3:3|0|
|5|25:8|17:6|31:10|0|
|6|24:8|43:13|6:3|0|
|7|23:7|16:5|34:10|1|
|8|22:7|41:12|10:5|0|
|9|21:7|38:12|14:5|0|
|10|20:6|45:13|8:3|1|

The E slots are 19..30; F,S and double slots V,M with successors partition the complement in 0..47. The terminal equality is 19+18=36+1. The prefix coefficients again follow by cumulative addition of the row growth coefficients in physical slot order. Here sum d_r=4, proving all n=12+4t.

The cases n=2,4,6,8, n=10+4t and n=12+4t exhaust even n>=2. Together with Section 3, this establishes the upper bound for every n>=2. Section 1 gives the exact value, and the cited odd-leg theorem completes Conjecture 3.2. QED.

## Reproduction and verification status

[Standalone exact Python construction](../sims/spider_full56.py.gz), decompress and run with Python 3, no dependencies. It checks every displayed condition and independently constructs literal labels and incidence weights (998 template cases n=3..1000 and 354 graph cases; all passed locally). These tests are ancillary: the expansion lemma and finite table identities prove the infinite claim.

The independent new Lean development checks a general block-layout-to-label-bijection and actual incidence-weight theorem with standard axioms only. Specific symbolic-family certificates and complete lower-bound graph formalization are being developed; the present analytic proof does not depend on them. A9's Lean file already checks the odd-half-length block formulas and lower threshold arithmetic. Independent mathematical reviews of this complete proof and a scoped external priority review are requested. Source indexed/extracted v1 pp.9,13 read; direct PDF was unavailable. No claim of external peer review or exhaustive novelty. Do not count the distinct small-k Problem 3.5 as solved.
