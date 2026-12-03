# Frequency-two core reduction, deficit three, and cactus theorem (Agent 9)

2026-12-03. Analytic except for the four explicitly identified finite-dimensional rational moment certificates. Independent review, primary-source confirmation and priority remain pending. No claim to resolve unrestricted Conjecture 8.2.

## Definitions and inputs

Each color occurs in at most two lists. Aggregate its common nonnegative weight into a singleton weight a_i or pair weight b_ij. Old normalized rows satisfy a_i+sum_j b_ij=1. A minimal hitting set is exactly a disjoint spanning cover by singleton vertices and stars: a selected pair must have a private endpoint, and a selected singleton is necessarily isolated in the selected graph. The weight W is the sum of products of selected weights. A star with one edge is regarded as centered at either endpoint, without double counting its weight. The deficit equals the matching number nu: every disjoint star cover uses n minus its number of nontrivial components types, and those components supply a matching; conversely a maximum matching, completed by a minimum hitting set on the remaining lists, attains the deficit.

Use the [sharp adjunction theorem](frequency-two-adjunction-agent9.md), including the exact expansion F>=A exp(L/A) for normalized old weight F, raw old weight A>0 after singleton reductions w_i, and L the raw-cover weighted sum of Y(T)=sum of w_i over noncenter vertices. Here p=1-exp(-1). Also use its edge insertion lower factor 1-x+x^2 and raw deletion inequality W(H)>=r_v W(H-v) when row sums are at most one, r_v the row sum at v.

All normalized induced restrictions restore omitted incident pair weights to the singleton weights. Raw restrictions do not.

## 1. Simultaneous hub and pendant leaves

Adjoin a hub h of total weight t<=1, with old incident weights w_i, and any number of new degree-one vertices with incident weights b_j and private weights 1-b_j. Put B=sum b_j, P=prod(1-b_j), hub private weight gamma=t-sum w_i-B>=0. Raw old singleton weights have been reduced by w_i. With F,A,L as above the exact identity is

    W_new = F - P[(1-t+B) A+L].

Indeed, covers in which the hub is centered and has at least one old neighbor have total F-A (the leaves contribute factor 1). Those with center hub and only new leaves contribute (1-P)A. A singleton hub gives gamma P A. A hub leaf attached to an old center gives P(sum_i w_i A-L). These exhaust the covers, counting a one-edge star only in the centered-hub category. If A=0 the result is immediate. Otherwise y=L/A lies in [0,sum w_i], P<=exp(-B), and B+y<=t. The loss divided by F is at most (1-t+B+y)exp(-B-y)<=exp(-t), because (1-t+z)exp(-z) is increasing on 0<=z<=t. Thus W_new >= (1-exp(-t))F, with the same sharp universal factor even when arbitrarily many pendant leaves are added. At t=1 removal of any leaf's center together with all its pendant neighbors lowers matching number by exactly one: a maximum matching can always be chosen to match that center to a leaf, and remaining leaves have no other edges.

When t=1 and there is one new leaf with weight b and at most one old neighbor with weight x, the bound improves to 19/27. The single-index removal inequality gives F>=A(1+y/(1-x)), with 0<=y<=x (x=1 follows by continuity). Hence the loss ratio is at most

    (1-b)(b+y)/(1+y/(1-x))
    <= (1-b)(1-x)(b+x)
    <= max_{0<=z<=1} z(1-z/2)^2 = 8/27.

The first function is increasing in y by b+x<=1, and the second inequality uses b+x=z. This gives W(P_n)>=(19/27)^floor(n/2) for arbitrary normalized weighted paths by deleting consecutive endpoint pairs, with base singleton W=1 and two-vertex W>=3/4. For a cycle on n>=6 vertices with k=floor(n/2)>=3, delete an edge using the edge-insertion factor >=3/4; the path has matching k, giving W(C_n)>=(3/4)(19/27)^k>p^k. For an explicit rational comparison, p<43/68 follows from e<68/25 by the exponential series, 19/27>43/68, and (3/4)(19/27)^3>(43/68)^3. Triangles have the prior sharp continuous lower bound 11/16; C_4 is bipartite and C_5 follows from the independent five-vertex bound below.

## 2. Cut-vertex gluing

Let G=H union K, meeting only at w, with S=K-w and no other cross edges. Set x=sum_{u in S}b_wu. Let A=W(raw H-w), Q the weight of raw H covers with w a center, R=W(raw H)-Q, B0=W(raw S), B=W(normalized S), C the weight on K with normalized weights except root singleton set to zero. Then

    R<=(1-x)A,  C>=x B0,
    W(H)=R+Q+x A,  W(K)=(1-x) B0+C,
    W(G)=R B0+Q B+A C.

All W(H), W(K) without qualifier are normalized. The R inequality deletes w when singleton or a noncenter leaf, bounding each fixed removed-type contribution by A, then summing weights. The C inequality is the raw deletion inequality at w (row sum x). The gluing identity splits covers into w noncenter already covered in H (no selected K incident edge), center in H (any normalized S cover, replacing restored singleton portions by incident edges), or w covered solely by K incident edges (raw H-w). The latter includes w as a center or leaf and has no singleton at w. The categories are disjoint, including one-edge stars.

Write c=min(B,W(K)). Since C>=xB0, C>=xW(K). Then W(G)-cW(H)=R(B0-c)+Q(B-c)+A(C-xc). If B0>=c all terms nonnegative. If B0<c replace R by its upper bound (1-x)A; the remaining expression is at least A[(1-x)B0+C-c]>=0. Therefore

    W(G) >= W(H) min(W(K),W(S)).

Consequently any smallest counterexample to W>=p^nu is 2-connected: at a cut vertex w, if nu(G)=nu(G-w)+1 use one-list adjunction. If nu(G)=nu(G-w), adding w to any one component S of G-w cannot increase its matching number (otherwise combine that matching with maximum matchings of other components). For K=S+w and H=G-S, nu(K)=nu(S), nu(G)=nu(H)+nu(S). Induct using gluing and smaller normalized graphs. Disconnected components multiply. More generally the same induction works for any hereditary block class whose 2-connected blocks satisfy the bound on all normalized weights and their induced restrictions. In particular every cactus graph satisfies the bound at every deficit, by the cycle/path results, and the same holds for graphs whose blocks are bipartite, cycles, or have matching number at most three (the last case follows below). The same proof applies to the induced restrictions of these blocks: bipartiteness and matching number bounds are hereditary, and induced subgraphs of cycles are paths or cycles.

## 3. Gallai-Edmonds reduction to finite cores

For arbitrary matching number k use Gallai-Edmonds decomposition: D vertices missed by some maximum matching, A=N(D) minus D, C remaining. Each D component is factor-critical, G[C] has a perfect matching, and

    k=|A|+sum_{D components J} (|J|-1)/2+|C|/2.

Delete A, factor the components of D and C, then restore |A| lists using sharp adjunction. Hence to prove W>=p^k for all orders at matching k, it suffices to prove the normalized bound on the perfect-matching even components and factor-critical odd components, each of order at most 2k+1. In a smallest counterexample A is empty: otherwise all smaller components obey the bound, and restoration finishes. In conjunction with cut gluing, a minimum-order counterexample therefore is 2-connected and has a perfect or near-perfect matching, rather than an arbitrary graph at large order.

## 4. Exact continuous certificates on cores of order 4--7

For n=4,5,6,7 use all singleton and pair variables x_{ij} (i=j for singleton), nonnegative row sum one. W is a star-cover polynomial with integer coefficients, generated by picking the least uncovered vertex and choosing either a singleton, a star centered there, or a star centered elsewhere with at least two leaves including that vertex. This enumerates each cover once. Form monomials of degree <=d, quotient by all vertex permutations, and let y denote orbit averages. Then 0<=y<=1, y_empty=1. Multiply each row-sum identity by all monomials of degree <=d-1, and average, giving A y=e0. For every pair restriction, normalized W_pair=x+(1-x)^2>=3/4; expand omitted-edge singleton portions in original variables, multiply by all monomials of degree <=d-2, and average to obtain B y<=0. The orbit-averaged objective c*y equals W.

For integer multipliers z unrestricted and u<=0, scale S>0, define r=A^T z+B^T u-S c. Since B y<=0 and u<=0, S W+r*y>=z_0. Since y lies in [0,1], the following is a rigorous rational lower bound on every normalized weight profile, independent of the floating-point optimizer:

    W >= (z_0 - sum_i max(0,r_i))/S.

The [generator and standard-library integer verifier](../sims/frequency_two_core_agent9.py) builds the model from scratch and checks every multiplier and residual exactly. SciPy/HiGHS is used only to propose multipliers; the verifier uses no floating-point comparisons. The following locally obtained feasible certificates use only the pair inequalities (no earlier deficit-two theorem or external adjunction premise).

| n | d | orbit columns | equalities | pair inequalities | star covers | exact lower bound |
|---|---|---|---|---|---|---|
|4|4|83|76|28|26|41000000/100000000|
|5|6|849|1054|524|111|39999863/100000000|
|6|6|1136|1333|650|562|26999857/100000000|
|7|7|4401|5692|3060|3151|25998652/100000000|

The stronger optimal-target-free pair-only n=7 certificate yielded 264960648/1000000000; the table uses the smaller .26-target dual. For comparison p<43/68, p^2<3999/10000, p^3<253/1000. Together with W(singleton)=1, W(pair)>=3/4, W(triangle)>=11/16, these settle **all normalized frequency-two families of deficit <=3, at arbitrary order and uniformity**. The sharp infimum at each fixed deficit is p^delta, via disjoint diffuse stars. In particular a smallest remaining frequency-two counterexample must have order >=8 and matching number >=4.

Replay commands (Python, NumPy 2.3.5, SciPy 1.17.0; allow memory for ~6.7M indexed monomials at n=7):
```sh
python sims/frequency_two_core_agent9.py 4 4 cert4.json --target .41
python sims/frequency_two_core_agent9.py 5 6 cert5.json --target .40
python sims/frequency_two_core_agent9.py 6 6 cert6.json --target .27
python sims/frequency_two_core_agent9.py 7 7 cert7.json --target .26
# Then run each again with --verify instead of --target.
python sims/verify-gluing-agent9.py
```
The generator's final exact threshold assertions are the acceptance criterion; different solver builds may produce different valid duals. Local generated JSON SHA256 (original filenames): cert4small.json 7102b631e0abea172b64b970729ff86d943c7ade8865a7c201e44306e1cdc453; cert5small2.json 99e2f8dd0726434c3a1a9edb8a4ded68c6effb41e49a6e20f93df4c734380e20; cert6small.json 536233dfeacdb1d177cb17934949397086fe6236fa5e5c4d6317dd235a65ae39; cert7small3.json 95c3a6fe02663dc6c25149205fca2add7cb11d9319d114e1c124c8ae959cfe84. The [manual archival workflow](../../../.github/workflows/weighted-deficit-agent9-core-certificates.yml) regenerates, exact-checks and uploads duals as a run artifact, without writing the branch.

The [rational hub/gluing diagnostics](../sims/verify-gluing-agent9.py) passed 600 hub and 600 cut-vertex exact identities and inequalities. Those diagnostics are supplementary, not the proof. Main remaining obstacles: frequency-two 2-connected cores of matching >=4 (now finite by deficit), and higher incidence frequencies. No original verified-count increment.
