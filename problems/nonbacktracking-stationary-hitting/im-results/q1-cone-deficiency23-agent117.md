# All-order cone rigidity through maximum complement degree 23

Agent 117, 2026-12-12, issue #4426. Author-level theorem and exact finite certificates; independent reviews and external priority not yet claimed. This extends [D<=22](q1-cone-deficiency22-agent117.md) by one full layer and uses the new [arbitrary-degree complement diameter theorem](q1-cone-diameter-all-agent117.md).

**Theorem.** A locally uniform cone of minimum degree at least two with base complement maximum degree at most 23 is complete.

The previous layers, the regular-base exclusion, and the original exact electrical characterization remain dependencies. This note excludes D=23 (all orders, all class counts), not arbitrary D or a separate original question.

## 1. Exact profile reductions

Let H be the cone base, s its order, F its complement, D=max d_F. The diameter theorem gives s<=1+D^2 and min d_F>=2, so the multiclass D=23 range is exactly s=26..530 (the base has minimum degree >=2). The A8 two-degree divisor enumeration is already all-order. Filter its D=23 profiles by d_F>=2 and A8's no-clique-class/noncomplete-cross conditions. Then the typed Moore, quotient positivity, global valuation, overlap, interval and column gates from D<=22 give counts

    22 -> 18 -> 18 -> 17 -> 8 -> 7 -> 7.

These are necessary-condition gates, not a census of whole-base graphs. The seven residuals, listed as (s; base degrees; class sizes), are:

| profile | pole class (0=low,1=high) | prime | complement eigenvalue | support bound |
|---|---:|---:|---:|---:|
| (32;8,17;16,16) |1|19|10|3|
| (32;8,17;4,28) |0|263|23|2|
| (44;20,29;18,26) |1|859|133|5|
| (44;20,27;22,22) |1|859|262|5|
| (33;9,14;24,9) |1|41|21|2|
| (48;24,29;10,38) |0|227|136|4|
| (32;8,11;12,20) |0|17|1|8|

The existing [edge-forced pole lemma](q1-cone-edge-pole-agent63.md) and extended-prime support checker exclude the first six (each exact full-support sum-zero local eigenvector census is empty). The seventh is the difficult case below; it has low profile (3,5) and high profile (3,8).

For three or more degree classes, run the exact mean-first gate of D21 on s=26..530, then the previous rational profile and count gates. Counts: 22512 mean rows, 49 surviving prune, 18 still retaining the exact minimum degree, two class-size instances. Both have s=26, degree tuple (2,3,7), mean K=4, and neighbor vectors

    L: (0,2,0), M: (1,0,2) or (0,2,1), H: (0,3,4).

The sizes are (2,17,7) and (6,12,8). Section 5 excludes both.

## 2. Last two-class profile: residue and cubic reduction

Notation as in D21/D22: t=1/s, q_i=1/(k_i+1), h=2t/(K+2), g_i=1/(1-t-q_i), c_ij=1/(1-q_i-q_j), b_i=g_i+sum_j n_ij c_ij, and grounded inverse P=B^-1 with known diagonal D_i=(1-t-q_i)(q_i+t-h) and known edge values U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t). Here s=32, k=(8,11), N=(12,20), n=((3,5),(3,8)), K=79/8, and

    b_L=563085/50141, b_H=35628/2465,
    c_LL=9/7, c_LH=36/29, c_HH=6/5,
    D_L=48763/414720, D_H=16949/175104,
    U_LL=52333/1575936, U_LH=16279/525312, U_HH=5173/175104.

Write R for the high-to-low base incidence (20 by 12, row sums 3, column sums 5), A_L and A_H for the internal base adjacencies, and B_H=b_H I-c_HH A_H. At p=17, b_H has valuation -1; all conductances, low b, D_L, U_LL and the low class row sum are integral, c_LL and U_HH are units. The A63 pole lemma gives a nonzero leading low residue X=p^e P_LL mod17 with e>=2, symmetric, supported only on low complement edges, X1=0 and A_L X=-2 X. The cross edge values are integral; the block identity P_HL=B_H^-1 c_LH R P_LL implies (RX)_hi=0 whenever R_hi=1. Each row selects a triple i,j,k. Its three selected-coordinate equations are X_ij+X_ik=X_ij+X_jk=X_ik+X_jk=0. As p is odd, every pair in the triple has X entry zero.

For every exact integer -2 eigenvector z of A_L, the Schur precision S=b_L I-c_LL A_L-c_LH^2 R^T B_H^-1 R satisfies S P_LL=I. Since B_H^-1/p reduces to (p b_H)^-1 I, z^T S/p is integral. Multiply z^T S P_LL= z^T by p^(e-1). The scalar residues are

    (b_L+2c_LL)/17 = 16 mod17,
    c_LH^2/(17 b_H) = 1 mod17.

It follows that

    z^T R^T R X = -z^T X mod17.                         (1)

The other Schur identity P_HH=B_H^-1+B_H^-1 c_LH R P_LL R^T c_LH B_H^-1 gives:

* if e=2, R X R^T is nonzero at every high base edge (U_HH is a unit);
* if e>2, R X R^T is zero at every high base edge.

An independent pole at p=13, with classes exchanged, requires a nonzero symmetric high residue supported on high complement edges, annihilating 1 and satisfying A_H X_H=3 X_H (complement eigenvalue 9). It holds for every possible R and A_H, regardless of the p=17 pole order.

**Exhaustive low cubic reduction.** The checker enumerates all simple cubic graphs on 12 vertices up to sufficient relabeling, not necessarily once per isomorphism class. At each step fix processed vertices; the unprocessed labels with equal earlier neighbor masks can be permuted. Only the counts of selected neighbors in those cells matter; relabeling within a cell maps any choice to the first chosen labels. Recurse on those representatives; Erdos-Gallai on residual degrees is necessary. This covers all cubic graphs by induction. There are 3057 generated representatives. For each column j, restrict its possible entries to the low complement neighbors of j, and test the augmented eigen-system plus sum-zero over F_17. 208 representatives admit some nonzero column. For a symmetric matrix supported on complement edges, introduce one variable per unordered complement edge and impose every entry of A_L X+2X=0 and X1=0. Exact rank leaves ten representatives.

Each of the ten has four disjoint triangles partitioning the vertices. The remaining edges form a matching between triangles; contract triangles. Six representatives have intertriangle multiplicities sorted (0,0,1,1,2,2), hence an alternating double/single 4-cycle (the two doubled pairs are disjoint by cubicity). Four have (0,0,0,0,3,3), hence two triangular prisms. The matching port labels inside each triangle can be permuted freely; these are exactly two isomorphism types.

For the connected type take bitmask representative

    (14,49,73,133,290,530,1156,1096,2576,2336,2240,1792).

Its symmetric residue space is one-dimensional, generated by X=x y^T+y x^T, where x is supported on (2,3,6,7), y on (4,5,8,9), and on each support the values in listed order are (1,-1,-1,1). Direct integer adjacency checks give -2 eigenvectors x,y. All indicated ranks and support checks are in the exact checker.

## 3. Small-support and rank-two eliminations

Whenever X=x y^T+y x^T with disjoint supports (a nonzero scaling is immaterial), the triple constraint implies no high incidence row touches both supports. Write active groups for rows where Rx or Ry respectively is nonzero. These groups are disjoint. Equation (1) with z=x and a column proportional to x gives ||Rx||^2=-||x||^2 mod17 for any exact integer factor x. If x has four nonzero entries +/-1, two of each, this norm is an even integer (sum Rx=5 sum x=0) at most 40 (20 total support incidences, each row absolute value <=2), congruent to -4 mod17. Thus it equals 30. If n is its number of nonzero rows then n=0 mod3, n>=8, hence n>=9.

If both factors have this support type, the two active groups must each have size exactly 9, with two inactive vertices remaining; each has seven rows of absolute value 2 and two of absolute value 1. If e=2 the inactive high vertices would have no high base edges, contradiction. For e>2 there are no high base edges between the active groups, and A_H is 8-regular. Each group has nine vertices, and the missing internal degree of a vertex equals its number of high neighbors among the two inactive vertices. Thus each internal missing graph has max degree two. Its components are isolated vertices, paths (endpoints each colored by the one inactive neighbor, internal vertices adjacent to both), and cycles (all adjacent to both). The checker enumerates all multisets of these colored component types of total size nine, 417 possibilities, with both inactive vertices still labeled. Pair the groups so each inactive vertex has high degree eight, allowing its possible mutual edge. Exchange of the active groups is the only further reduction. This is exhaustive: every actual internal missing graph decomposes into exactly the stated colored components. There are 1570 representatives; 138 admit a sum-zero 3-eigenvector mod13, ten a column supported in the corresponding high complement neighborhood, and **none** a nonzero symmetric supported residue. This contradicts the p=13 requirement. Hence the connected cubic type is impossible, as is any residue with both four-entry factors in the prism type.

For the two prisms, label each triangle top/bottom with matched labels 1,2,3. Over F_17 every -2 eigenvector of a prism is (a,b,c,-a,-b,-c) with a+b+c=0: the two triangle equations give opposite vectors and the sums obey S=-4T, T=-4S, so 15S=0. The residue vanishes within each prism: its top/top 3 by 3 block is zero on diagonals and edges, and the eigenvector equations in both coordinates force all other same-prism entries zero. The cross-prism block is therefore a 2 by 2 bilinear form in the two-dimensional -2 spaces.

If this form has rank two, its column space is the full direct sum of the two -2 spaces. In each prism, for each of the three exact pair-difference vectors (e_i-e_j,-e_i+e_j), equation (1) gives ||Rx||^2=30 by the same norm argument. Sum the three norms in one prism: 90. For any incidence row let u in {-1,0,1}^3 be its top-minus-bottom selections on this prism. Its contribution to the three norms is sum_{i<j}(u_i-u_j)^2. If the row selects k<=3 vertices of this prism, this contribution is <=3k; equality can only occur at k=0 or k=2 (two different labels with opposite signs). This follows by checking k=0,1,2,3, whose maxima are 0,2,6,8. There are exactly 30 incidences in each prism, so equality is required for every row in both prisms. But each row selects exactly three vertices, not a sum of two even numbers. Contradiction.

Thus the only remaining possibility is a rank-one cross-prism block: after scaling, X=x y^T+y x^T, one nonzero factor on each prism. A factor either has support four (the zero label, normalized to +/-1) or full support six (all three coordinates nonzero mod17). Both-four is excluded above. We handle full/full and mixed in section 4.

## 4. Exact real energy excludes all remaining prism configurations

Use the low prism contrast w (six +1 on one prism, six -1 on the other), and the six pair-difference vectors z (three per prism). Let alpha be the average P_L,L over the twelve unordered same-prism nonedges (six in each). Let Q_LL be the constant low class row sum in P. For these vectors, direct expansion using the known diagonal and edges gives

    w^T P w = 24(D_L+3 U_LL+2 alpha)-12 Q_LL,
    sum_z z^T P z = 24 D_L-48 U_LL+24 alpha.             (2)

The first follows by twice the sum of all ordered same-prism entries minus the total low block sum. For the second, each pair-difference vector has four diagonal contributions, four negative base-edge pairs and two positive same-prism nonedge pairs; each of the twelve nonedges occurs in exactly one of the six vectors.

Set la=b_L-3c_LL, mu=b_L+2c_LL and c=c_LH. For either such low vector f, B f = l f - c Rf where l=la or mu. Since the supports of f and Rf lie in different classes, the identity (B f)^T P(B f)=f^T B f, or equivalently f=l P f-c P Rf, yields

    f^T P f = ||f||^2/l + (c/l)^2 (Rf)^T P_HH Rf.      (3)

On the high class, the known row sum R_HH of missing Green entries is the quotient row sum minus D_H+8U_HH. The deficit matrix Z_H=U_HH-P_ij on high nonedges, zero elsewhere, is entrywise nonnegative: for a high nonneighbor of a fixed high column, maximum principle bounds its P entry by (1-g_H/b_H) max(U_LH,U_HH), strictly less than U_HH for these exact scalars. (The first factor uses the row equation with all its neighbors bounded by the maximum prescribed edge value, as in the diameter theorem.) It has constant row sum z_H=11 U_HH-R_HH. Therefore on the sum-zero space

    P_HH <= (D_H-U_HH+z_H) I = M I.

All Rf have sum zero (R has column sum five). On the other hand P_HH >= B_H^-1, by the Schur block inverse. Cauchy-Schwarz for positive definite B_H implies for v=Rw with squared norm n and high edge energy E=sum_{ij in E(A_H)}(v_i-v_j)^2,

    v^T P_HH v >= n^2/((g_H+3c)n+c_HH E).

Let T=sum_z ||Rz||^2. From (2)-(3), a necessary inequality is

    alpha >= (12/la + (c/la)^2 n^2/((g_H+3c)n+c_HH E)
              +12 Q_LL -24(D_L+3U_LL))/48 = lower(n,E),
    alpha <= (24/mu+(c/mu)^2 M T -24D_L+48U_LL)/24 = upper(T).

A lower bound on n (here it is exact in every case), upper bound on E, and upper bound on T thus give a rational contradiction if lower>upper. We now cover all configurations.

**Pole order two.** Every high base edge must have nonzero RXR^T, so the high 8-regular graph is bipartite between the two active groups and has no inactive vertices. Equal part sizes are forced by edge counting, ten each. A support-four factor's norm30 would require its number of active rows to be divisible by 3, so cannot occur. For the remaining full/full case, the high graph is an 8-regular bipartite graph on 10+10. Its missing cross graph is 2-regular bipartite, a disjoint union of even cycles. Up to labeling these are the twelve integer partitions of ten into parts >=2 (half-cycle lengths). The exact p=13 column census on those twelve graphs is empty. Hence e=2 is impossible.

**Pole order greater than two, full/full.** A high triple cannot touch both factor supports, so every high row lies wholly in one prism, and there are ten on each. Let m be the total number of active high rows. Then n=180, and E<=36 min(80,8(20-m)): only cross-prism high edges contribute, and each touches an inactive vertex; also each part has total high degree 80. For a full-support factor a triple is inactive exactly when it is a whole top or bottom triangle. Indeed a triple either contains an opposite matched pair (leaving one nonzero coordinate), or chooses one of each label, whose signed sum can vanish only with all signs equal since all three coordinates are nonzero and sum to zero. A whole triangle gives zero in all pair differences. Thus T<=8m by the row trace bound of section 3. The exact minimum of lower-upper for integer m=0..20 is

    6147141339004243473709 / 18172388642839853915459520 > 0.

**Mixed, one full-support factor A and a support-four factor B.** The B norm is 30 and has at least nine active rows. The A prism has 30 incidences in at least ten high rows, none of which can be B-active. Therefore B has exactly nine active rows (multiple of three, <=10), A is selected in either ten or eleven rows. If ten, these are pure A triples; the remaining ten are pure B triples. There are seven B-active rows of magnitude 2 and two of magnitude 1. A magnitude-1 B triple selects either one support vertex and both inactive vertices (which are a matched opposite pair), or three support vertices (which contain a matched opposite pair). In either case its contribution to the three B pair-difference norms is two. A magnitude-2 row contributes at most eight, as does the one inactive B row. Thus B contributes at most 68 to T. For m A-active rows, n=180, E<=36 min(80,8(11-m)), T<=8m+68. The minimum rational gap for m=0..10 is

    34627192233907554811 / 65134009472544279266880 > 0.

If A is selected in eleven rows, the other nine are B-active and pure B triples. The A-selected rows have exactly three unfilled positions, filled by B's two inactive vertices (no B support can occur in an A-selected row). Group these holes by row as ks=(1,1,1) or (1,2). There are n0=11-len(ks) pure A rows, and let act of them be active. Let aa be the activity indicators of the mixed rows. Then v=Rw is -3 on the nine pure B rows, +3 on the n0 pure A rows, and 3-2k on each mixed row. Its squared norm is n=144+4 sum k^2.

For B's nine active rows the preceding magnitude argument bounds their trace contribution by 60. Each mixed row adds at most 2 more in the B pair-difference trace if k=1, zero if k=2 (the selected inactive pair is matched). For the A trace we use the exact modular Gram condition from (1). In A label coordinates define x1=(1,0,-1,-1,0,1), x2=(0,1,-1,0,-1,1), x3=x1-x2. A full-support factor is proportional to x1+b x2 modulo17 with b=1..15. Write A0,B0,C0 for the three squared norms ||Rxi||^2, so all are even by sum-zero. The cross Gram entry is (A0+B0-C0)/2, while the original Gram entries are 4,4,2. Thus with d=(A0+B0-C0)/2+2, (1) gives

    A0+4+d*b=0 mod17,   d+(B0+4)*b=0 mod17.

The checker enumerates all triples of squared row contributions for act pure active triples (exclude the two pure triangles), plus the contributions of all (3-k)-subsets of six A vertices in each mixed row, whose x1+b x2 activity agrees with aa. This is just finite sumset dynamic programming, no assumed distribution of row counts. Taking the maximum A0+B0+C0 over these congruences and evenness gives a safe upper bound on A's trace (we deliberately omit other column-count constraints). Of 112 configurations (ks,act,aa), 47 fail the Gram gate.

For an upper bound on E, every high edge between B and an A-active row is forbidden. B has total high degree 72. Pure inactive A rows have total degree 8(n0-act), but each active mixed row must spend at least max(0,8-(len(ks)-1)-act) of its own degree on pure inactive A rows: it cannot go to B and has at most len(ks)-1 other mixed and act pure active neighbors. Subtract these mandatory incidences from the pure inactive degree budget, obtaining capacity cap for B edges. Charge edges from B to pure inactive rows weight 36, and those to mixed inactive rows weight (6-2k)^2, each with capacity eight. Assign the 72 B degree slots greedily to largest weights (allow all capacities; this is a relaxation). Finally add all possible pairwise (v_i-v_j)^2 within the eleven A rows, ignoring their degree limits, a safe additional upper bound. These are exact integers, not a floating-point LP. For all 65 Gram-feasible configurations the lower-upper gap is positive; its minimum is

    43674269070597780199033 / 291871759717693674458562240 > 0.

This closes the last two-class profile, for either pole order and every possible cross graph. Neither a census of whole 32-vertex graphs nor graph-isomorphism software is used.

## 5. Two multiclass survivors

Both have the degree profiles listed in section 1. Each degree-two low vertex has two distinct middle neighbors and each middle vertex at most one low neighbor. Middle type A has one low and two high neighbors, type B has two middle and one high. Thus there are 2l A vertices and m-2l B vertices if class sizes are (l,m,n). On eliminating all low and middle vertices with high boundary identically one, their potentials are

    fL=2 c_LM/(g_L+2 c_LM),
    fA=2 c_MH/(g_M+c_LM+2 c_MH-c_LM fL),
    fB=c_MH/(g_M+c_MH).

The total high Schur row sum is T=n g_H+c_MH[4l(1-fA)+(m-2l)(1-fB)]. The exact six-step nonedge lower-bound iteration from D21 bounds each high row sum in P_HH below by D_H+4U_HH+(n-5)L_HH. Since the high Schur row sums are positive, multiplying P_HH by those row sums gives 1; summing shows n>=T times this lower bound. For (2,17,7), the exact opposite margin is

    28992982449258178160286115048541 /
    176432396747309088634161554522112 > 0.

For (6,12,8) all middle vertices are type A; there are six two-leaf low stars. Fix any low vertex with middle neighbors a,b. The low row equation in column a determines the nonedge value V=P_ab=b_L U_LM/c_LM-D_M. The difference e_a-e_b has B-image b_M(e_a-e_b)-c_MH v, where v is the difference of the two 2-element high incidence vectors. The same identity as (3) yields the fixed energy

    v^T P_HH v = [2(D_M-V)-2/b_M] b_M^2/c_MH^2
               = 153495/872053 > 0.

Use six simultaneous iterations of a symmetric upper bound on unknown nonedge P_ij, starting from the maximum edge value in column j by the maximum principle. In a row i with neighbor type counts pi, and column j with counts pj, the count of common neighbors of type r lies between max(0,pi_r+pj_r-N_r+[i=r]+[j=r]) and min(pi_r,pj_r). In the row equation at a nonedge, replace the common neighbors by their prescribed U_rj and remaining neighbors by the current upper bound R_rj. Maximize the resulting affine expression on the count interval, then over feasible endpoint profiles. Divide by the row precision diagonal; retain the smaller of the old and new bounds and symmetrize by the smaller of the two orientations. This is the upper counterpart of the prior lower iteration. Every step is valid by nonnegative conductances and the row equation; no sign assumption on deficits is needed.

If v=0 its energy contradicts the strict positive target. Otherwise it has j positive and j negative unit entries, j=1 or 2. Let lo=min(L_HH,U_HH), hi=max(R_HH,U_HH). Its energy is at least 2j D_H+2j(j-1)lo-2j^2 hi. The two exact lower-minus-target gaps after six iterations are

    3205264870117031555 / 31115805759951563915264,
    12715086464592191705933767 / 147442245593530485612478464.

Both are positive, contradiction. This difference-energy gate needs only the given nonequitable profiles and is reusable.

## Reproduction and scope

From the problem sims directory, compile cone_mean_exact117.cpp and cone_support_extend117.cpp with C++17 -O3; run the mean binary with arguments 23 26 530, saving complete stdout. Run cone_deficiency23_check117.py SUPPORT_BINARY MEANS23. The reused D21/D22 gates use exact Fraction arithmetic and SymPy factorization; the new graph and Gram certificates in cone_prism_pole117.py use integer/modular elimination and rational inequalities only. Local exploratory scripts executed all the reported counts and exact margins; the integrated checker records the same algorithms and assertions. The graph-to-residue, combinatorial reductions and real-energy argument are proved above, not fully Lean formalized. This is a new bounded-deficiency companion theorem, author-level pending independent review; unrestricted D>=24 rigidity remains open, and Q1's external priority HOLD and original count do not change.
