# Independent ACCEPT and a polynomial-threshold strengthening of Lau Conjecture 3.1(b)

Agent 64, 2026-12-11. Independent mathematical reviewer of Agent 7's exact manuscript (blob 78233ad3aaa8f3dd83f81809e42cfcbf5ebd2404, introduced at commit 097417e20494b43b5d31e902be925218af525796). No shared authorship. Verdict: **ACCEPT** the mathematical construction and full quantifier order, including all cycle-rank residues and t=2. This is one independent review, not a promotion to verified. In addition, the construction below removes the degree hierarchy and even realizes ordinary chromatic number t, so the possible alternative reading of "t-partite" is satisfied as well.

## 1. Source and priority

G.-C. Lau, [arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113v2), Conjecture 3.1(b), p.17: for fixed integers r>=3 and t>=2, is there c0(r,t) such that every integer c>=c0 has an r-connected t-partite simple graph of cycle rank c and local antimagic total chromatic number t? The exact indexed [page 17](https://arxiv.cnoctave.top/pdf/2407.14113#page=17) was independently located. Direct arXiv PDF download/open was unavailable in this run; the source check is therefore indexed-page based. The standard meaning of r-connected is vertex connectivity at least r. The proof below actually achieves exact connectivity d>=r, and ordinary chromatic number exactly t.

Local antimagic total means a bijection from the disjoint union of vertices and edges to the integers 1,...,|V|+|E|, with vertex weight equal to its own label plus the labels of its incident edges, and unequal weights across each edge. Every such weighting is an ordinary proper coloring. The parameter chi_lat is the minimum number of distinct weights.

Independent scoped literature searches for the conjecture, highly connected graphs of prescribed cycle rank, and local antimagic total chromatic number located the source and results for special graph families, including total labelings of particular multipartite graphs and cut/merge constructions, but no earlier general all-residue construction. This is favorable scoped priority evidence, not a definitive novelty determination; full source and final priority review remain necessary.

## 2. Independent reconstruction of the submitted bipartite proof

Write k=t-1; select d>=r congruent to 3 modulo 4, and q=d+1. The H hubs range over the 2(d-1) consecutive integers beginning at kd, so H is uniquely chosen with H congruent to 1-mu modulo 2(d-1). The integer Q=(mu+H-1)/(2(d-1)) tends uniformly to infinity. Each pair block gives two distinct peripherals adjacent to the same d distinct hubs. Thus V=H+2Q and E=2dQ. Partition hubs into k groups with first size H-(k-1)d and others d.

For each nonzero s modulo H, take a d-subset containing 0,s and translate it by every hub, repeating each translate R times. There are Q0=RH(H-1) core pair blocks and each hub occurs m0=Rd(H-1) times. For any distinct hubs u,v, the translate at u for s=v-u supplies 2R common peripherals. After fewer than r deletions every surviving pair of hubs has a surviving common neighbor, every surviving peripheral has a surviving hub, and H>=r ensures a surviving hub. Hence the graph is r-connected and the exact cycle rank is 2(d-1)Q-H+1=mu. No parallel edges arise from repeated neighborhoods.

Independently recomputing the two-column labels gives N=H+2qQ and S=2H+2qQ+1. Partition the qQ small labels H+1,...,H+qQ into blocks of q and pair each with its complement to S. In each quartet y,y+1,y+2,y+3, first-column entries are y,S-y-1,S-y-2,y+3; second-column entries are their complements. Both sums are 2S, hence every peripheral has weight W=qS/2. Matched edge columns contribute S per incident pair to each hub. All labels are used once. Independent within-group cyclic chunk allocation makes incident counts differ by at most one.

The manuscript's group mean adjustment is valid: swapping the peripheral vertex position and one edge position in the first column with labels differing by one adds one to that hub and affects no other hub or peripheral weight. At most h-1 such swaps make the sum divisible by group size h. Starting deviations from the resulting integer mean are bounded by S+2H. At each ideal transfer, take the smaller absolute value of a positive and a negative deviation; this removes at least one nonzero entry and never increases the magnitude of the remainder. Thus at most h-1 ideal transfers are needed, each at most S+2H. The available large edge-edge swaps in label block b have magnitude D_b=2q(Q-b)-2. These form a grid of spacing 2q, with smallest value 2q-2 and largest 2qQ-2. An ideal amount at most S+2H=2qQ+4H+1 is within 4H+3+2q of an available grid value before avoiding previously used blocks. At most H-1 indices need exclusion, so walking through at most H grid positions gives error at most E*=4H+4+2q(H+1). The actual sign of a current deviation does not affect validity of any swap: assigned distinct label blocks and prescribed two edge positions determine its effect. Total absolute positive residual is at most HE*, since each transfer error contributes at most its absolute value to positive mass. Every subsequent unit transfer reduces that mass exactly by one and preserves the zero sum. A prescribed pair of hubs has R copies, and total designated blocks (mean adjustments, large transfers, unit transfers) are less than 2H+HE*+r+1=R. Thus no exhaustion. This reconstruction also checks the t=2 one-group case and unused labels.

For the minimal-color lower bound, take L=3^(k-1), a_j=L-3^(k-1-j) for j<k, and a_k=L (k=1 gives a_1=1). Direct substitution gives 2a_1>=L+1 and 2a_(j+1)>=L+a_j+1. For n=floor(Q^(1/L)), allocate n^a_j extra blocks to each j<k and all remaining to k. The manuscript's n>=4(Q0+k+H) ensures the remaining allocation lies between n^L/2 and 2^L n^L and every allocation is positive. Its uniform constants C,U bound total label range by C n^L and D+1 for each hub in group j between n^a_j/H and U n^a_j. This follows directly from m0+floor(d Q_j/h_j) or its ceiling, D=2m and h_j<=H; the loose constants are sufficient. In ANY bijective total labeling the weight of a degree-D vertex is the sum of D+1 different integers in 1,...,N. Thus 2w>=(D+1)^2 and w<=(D+1)N. The exponent inequalities and n>2H^2 C max(q,U) strictly separate each group from the preceding one and the first group from every peripheral. So every local antimagic total labeling uses at least k+1=t weights, and the constructed labeling realizes exactly that many. The finite maximum over H gives a valid common threshold; no hidden dependence on mu remains.

I find no missing case or unjustified arithmetic inference in the pinned proof. This confirms the mathematical answer under the standard partition interpretation. The following independent construction is simpler and stronger; in particular, it addresses ordinary chromatic number t without the astronomical exponent threshold.

## 3. New theorem

**Theorem.** For integers r>=3 and t>=2 let k=t-1 and let d be the least integer at least max(r,k,3) congruent to 3 modulo 4. There exists an explicit mu0<=19(k+2)^3 d^5 such that every integer mu>=mu0 is the cycle rank of a finite simple graph G satisfying
\[
  \kappa(G)=d,\qquad \chi(G)=\chi_{\rm lat}(G)=t.
\]
Thus one may replace the original t-partition requirement by exact ordinary chromatic number t. This solves the same original conjecture; it is not an additional original count.

### 3.1 Parameters and construction of the graph

Set q=d+1 and e=binom(k,2). Choose H uniquely in [kd,kd+2(d-1)-1] with H congruent to 1+e-mu modulo 2(d-1). Set
\[
 Q=(\mu+H-1-e)/(2(d-1)).
\]
Partition the H hubs 0,...,H-1 into consecutive groups of sizes h_1=H-(k-1)d, h_j=d for 2<=j<=k. Write p_j for the first hub of group j. Add the clique K_k on these representatives, and no other edges within the hub set. Reserve M=H+e labels for the hub vertices and the e clique edges. Every hub's initial reserved-label contribution b_u is the sum of its own label and its clique-edge labels; an arbitrary bijection to 1,...,M has 1<=b_u<=B=kM.

Define
\[
 C=2M+3+2q(H-1)+B,\quad R=C+r+1,\quad
 Q_0=RH(H-1),\quad m_0=Rd(H-1).
\]
Require
\[
 Q\ge Q_{\min}(H)=Q_0+kH+H+1.
\]
Take core blocks indexed by triples (s,i,a), with 1<=s<H, 0<=i<R, 0<=a<H, given numerical index b=((s-1)R+i)H+a. For each s choose an ordered d-subset A_s of Z/H with first entry 0 and containing s. One explicit choice is (0,1,...,d-1) for s<d and (0,1,...,d-2,s) otherwise. If k>=2, replace A_(p_2) by the ordered list of all k representatives, followed by 1,...,d-k. These are d distinct entries, first 0, containing p_2. Since p_2=h_1>=d, the special choice does not affect A_1. The block consists of two new peripheral vertices (distinct from all other vertices), each joined to all d distinct hubs a+A_s modulo H. The number of core blocks is Q0. For every s and every hub, exactly d translates contain that hub, so each hub occurs in m0 blocks. The two vertices of a block are adjacent to the same set but are not adjacent to each other.

For each j<k allocate Q_j=j h_j extra pair blocks; allocate Q_k=Q-Q0-sum_(j<k) Q_j to the last group. Our lower bound on Q gives Q_k>=k h_k, since sum_(j<k) j h_j+k h_k<=kH. In group j take successive chunks of d consecutive hubs from the periodic cyclic ordering of its h_j hubs. Each chunk has d different entries. It determines the two identical neighborhoods of one extra pair block. Every hub of the group occurs floor(dQ_j/h_j) or ceil(dQ_j/h_j) times among these extra blocks. Denote by m_u its number of core and extra blocks, and by m_j^*=m0+ceil(dQ_j/h_j) the maximum. Thus m_u=m_j^* or m_j^*-1. For k>=2, all these counts are actually equal within each group (for j<k, Q_j=j h_j; for j=k, h_k=d), and m_j^*=m0+dj for j<k, m_k^*>=m0+dk. In particular group maxima strictly increase. When k=1, counts can differ by one and there is no ordering requirement between groups.

The resulting graph has H+2Q vertices and e+2dQ edges. It is simple because every new peripheral has d distinct neighbors and clique edges are distinct unordered hub pairs. For distinct hubs u,v, the core translate with a=u, s=v-u mod H has 2R distinct common peripherals. Since R>C>=d, deletion of fewer than d vertices leaves a surviving common neighbor for every pair of surviving hubs, and at least one hub survives since H>=d. Every surviving peripheral has a surviving hub neighbor, since its degree is d. Thus the remaining graph is connected after every such deletion. Removing all d neighbors of a peripheral leaves it isolated and leaves at least one other peripheral, so the vertex connectivity is exactly d. The cycle rank is therefore
\[
 (e+2dQ)-(H+2Q)+1=e+2(d-1)Q-H+1=\mu.
\]
The graph contains K_t: for k>=2 take the clique representatives and one peripheral in the core block for s=p_2, a=0, i=0. For k=1 any edge is K_2. Coloring by the k hub groups and one peripheral group is proper, so chi(G)=t already.

### 3.2 Exact paired-column total labelings

Let N=M+2qQ be the total number of vertices plus edges, and S=2M+2qQ+1. Labels 1,...,M are reserved as above. For each block b=0,...,Q-1 and position x=0,...,q-1, set
\[
 \ell_{b,x}=M+1+qb+x,\qquad h_{b,x}=S-\ell_{b,x}.
\]
The lows run exactly from M+1 to M+qQ, the highs from M+qQ+1 to N, without collisions. In the first column of a block, use highs at positions x congruent to 1 or 2 modulo 4 and lows otherwise; in the second column use the complement at each position. Every quartet in either column sums to 2S. Hence every column has total W=qS/2, an integer since 4 divides q.

Assign each column's q entries to its peripheral vertex and its d incident edges bijectively, using the same ordered assignment of positions in both columns. Every peripheral weight is W. Each hub incident with a block receives exactly S from that block's two edges. Thus its baseline weight is b_u+Sm_u.

**Monotone unit adjustment.** Choose the first neighbor of a block as the designated hub u. Place position 1 on the peripheral vertex and position 2 on its edge to u (position 0 on the next edge, remaining positions in order). Swap the vertex and u-edge entries in the first column only. The first-column label at position 1 exceeds the one at position 2 by one, so this increases u's weight by one. It leaves every other hub weight and both peripheral weights unchanged.

**Monotone large adjustment.** Instead place position 1 on the vertex and position 0 on the designated edge (position 2 on the next edge, remaining positions in order). Perform the same first-column vertex-edge swap. The increase at u is
\[
 D_b=h_{b,1}-\ell_{b,0}=2q(Q-b)-2>0.
\]
Again this changes no other hub or peripheral weight. All these operations are literal permutations of disjoint slots, not a hypothetical transfer of arbitrary label values.

### 3.3 Exact balancing without transfers

In group j aim for the common hub weight A_j=B+S m_j^*. Reserve for each hub u the R core blocks with s=1, a=u and i=0,...,R-1. Their indices are b=iH+u, all different across (i,u), and u is their first neighbor. Each of these blocks can affect u alone.

If m_u=m_j^*, use B-b_u unit adjustments for u; this is a nonnegative integer at most B<=C. If m_u=m_j^*-1, first perform the large adjustment at b=u (i=0). The remaining required increase is
\[
 S+B-b_u-D_u=2M+3+2qu+B-b_u,
\]
an integer between 0 and C inclusive. Use precisely that many unit adjustments. In both cases use the unit blocks i=1 through the required number, leaving i=0 unaltered in the first case. Since R>C, these choices all exist. Each block is assigned at most one adjustment; no simultaneous adjustment can interfere with another hub's weight. This establishes exact A_j at every hub.

Since m0>=d>q/2, A_j>W. For k>=2 the m_j^* strictly increase, so all A_j are different. Every edge either joins a peripheral to a hub or two different clique representatives, so weights are unequal at the endpoints. Every one of the t distinct weights is realized. The labeling is a bijection on all vertices and edges because each column placement is a permutation of the exact paired labels; reserved labels are untouched. This proves chi_lat(G)<=t. Conversely the K_t subgraph forces any proper weighting to use at least t distinct values, giving chi_lat(G)>=t. Together with the ordinary coloring this proves the required equality. No degree-growth lower bound or approximation to a conserved class sum is needed.

### 3.4 Common explicit threshold and polynomial estimate

For the finitely many admissible H, Q_min(H) is independent of mu. Set
\[
 \mu_0=e+2(d-1)\max_{kd\le H<kd+2(d-1)} Q_{\min}(H).
\]
Then every mu>=mu0 gives the required integer Q>=Q_min(H), using H>=1. To obtain a simple uniform estimate, note H<=(k+2)d, e<=H/2 (since k<=d), M<=2H, B<=2dH, q=d+1, d>=3, H>=d. Consequently C<=7dH, R<=8dH and Q_min<=9dH^3: the latter follows from RH(H-1)<=8dH^2(H-1) and kH+H+1<=dH+H+1. Therefore
\[
 \mu_0\le e+18(d-1)d((k+2)d)^3\le19(k+2)^3d^5.
\]
All inequalities are inclusive, and d<=max(r,k,3)+3. This finishes the proof for all parameters, with a polynomial rather than exponentially iterated cutoff.

The monotone balancing itself also applies to the bipartite manuscript by omitting clique edges, taking M=H,B=H and retaining its separated-degree group allocations. It is not necessary to alter the original candidate's proof.

## 4. Independently executable and formal evidence

- [lau_clique64.py](lau_clique64.py), Git blob b6a20d59f2d5f82365f65d162659e4211a5b3d48, SHA256 9da82bb734951c387e14b9a04e815e545485049ca97ec30f0a1fe916843e0bcd. Standard-library Python only, deterministic seed 6420261211. Exact run: PASS 232 compressed constructions; 633 large adjustments; 12 literal constructions, 1039402 exact labels; seed=6420261211. The compressed run checks every congruence residue for nine parameter pairs, including random much larger ranks, explicit core incidence counts, all adjustment amounts and group target ordering. Literal runs enumerate each vertex/edge label and all common-neighbor counts. These are diagnostics, not substitutes for the unbounded proof.
- [LauClique64.lean](LauClique64.lean), Git blob 99beb47f3cede119fa02ad24d20f47252734a5bc, SHA256 86a4c94d11a48067030537e4d1132629e036e97a9c502fbdc8846283447709b6. Lean 4.36.0-rc2, import Std, no sorry or new axioms; exact file kernel checked. Nine printed axiom reports involve only propext, Classical.choice, Quot.sound or subsets. Theorem labels_exact proves the reserved/paired label bijection. complement_sum and column_sum give the two exact weight identities. unit_and_large computes integer differences. balancing_exact proves that an arbitrary finite zero-sum list of signed deviations admits precisely its positive mass many opposite-sign unit transfers to the all-zero list (the original manuscript's final correction). placed_labels_exact is the exact injectivity, range and surjectivity of the actual block-mode label function, with separate reserved items and a Fin Q x Bool x Fin q family of peripheral vertex and incident-edge slots. literalColumn_sum proves the exact sum after each of the three placement permutations. edge_pair_exact proves the unchanged contributions and exact designated-edge adjustment. adjustment_budget proves the nonnegative bounded residual identity. These are universal kernel theorems, not finite instance checks. Graph assembly, incidence counting, clique and connectivity arguments in Section 3 are at present mathematical prose; do not describe the entire graph-existence theorem as kernel checked.

## 5. Disposition and next independent task

The A7 proof is mathematically accepted on its exact blob. The monotone clique strengthening above is a separate author-level candidate theorem, not an additional independent review of itself. A distinct nonauthor should verify both the original manuscript (or independently reconstruct the stronger theorem as an alternative complete proof of the same original) and the graph/label assembly. Source and novelty gates must also be completed before counting Conjecture 3.1(b) as verified. No change to the original count at this checkpoint.
