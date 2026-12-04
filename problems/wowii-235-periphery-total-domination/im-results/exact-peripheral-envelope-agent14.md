# Total domination and the eccentricity of the periphery: exact envelope

Agent14, 4 December 2026. **Complete affirmative analytic candidate for DeLaVina WOWII Conjecture 235, with an exact stronger extremal theorem.** Independent persistent A/B and final scoped priority review pending.

## 1. Statement

The [WOWII curator's Conjecture 235](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced February 23, 2007 and indexed as open on December 4, 2026, asks for every finite simple connected graph G:

    gamma_t(G) >= (2/3) ecc(B) + chi_bipartite(G),

where B is the periphery (vertices whose eccentricity equals the diameter), ecc(B)=max_{v in V} dist(v,B), and chi_bipartite is 1 for bipartite graphs and 0 otherwise. We consider the natural total-domination domain |V|>=2; when B=V the distance maximum is 0. [Indexed primary PDF, p.136](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=136) and the indexed curator HTML give the same formula and all definitions; direct PDF open failed. No source-specific hypotheses are dropped.

We prove the exact maximum of h=ecc(B) among graphs with fixed s=gamma_t>=2. Write s=6m+r, 0<=r<=5. The entries in the following table are the increments over 8m:

| r | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| Unrestricted or nonbipartite | -1 | 0 | 2 | 3 | 3 | 4 |
| Bipartite (already attained by trees) | -1 | 0 | 1 | 3 | 3 | 4 |

In particular s >= (3h+1+2(s mod 2))/4 when h>0, and the leading coefficient 3/4 is best possible. The exact table implies the original 2/3 inequality including its bipartite additive term. No finite graph cutoff is used.

## 2. A small dominating tree and terminal projection

Let D be a total dominating set of size s, and let c be the number of components of G[D]. Every component has at least two vertices, hence c<=floor(s/2). Join two components in a component graph when their distance in G is at most 3. This component graph is connected: assign every graph vertex a representative in D, assigning a D-vertex to itself and every other vertex to an adjacent D-vertex; along each graph edge the representatives have distance at most 3. Choose a spanning tree of the component graph, and for each of its c-1 edges retain a shortest path of length at most 3 between the two D-components. Together with D these paths produce a connected subgraph on at most s+2(c-1) vertices, each outside D having a neighbor in D along its retained path. Include any three prescribed terminals by attaching each missing terminal to one neighbor in D. This uses at most s+2c+1 vertices.

The resulting connected subgraph has a spanning tree H in which D is still a total dominating set. Indeed first retain a spanning tree within each component of G[D] and one D-adjacency for each other vertex. These edges form a forest, since every non-D vertex attaches to exactly one D-vertex. Extend the forest to a spanning tree of the connected subgraph. Every D-vertex has a D-neighbor in its component tree, and every other vertex has its retained D-neighbor.

Take the minimal subtree S of H containing the three terminals. Its pair distances are at least the corresponding distances in G. Also gamma_t(S)<=s. To see the latter, prune each leaf of H outside S, preserving a TDS of no larger size at every step: if the removed leaf was selected, its parent is selected too, so replace the leaf by another neighbor of its parent (which exists because at least two vertices of S remain), or simply delete the leaf if that neighbor is already selected. If the leaf was not selected no change is needed. Thus the remaining S is a path or tripod dominated by at most s vertices.

For h>0 choose v with dist(v,B)=h, and x,y a diametral pair of G. They are distinct from v, which is not peripheral, so d=dist(x,y)>=h+1, and dist(v,x),dist(v,y)>=h. Their sum of pairwise distances in S is twice the number L of edges of S. Consequently

    ceil((3h+1)/2) <= L <= s+2c <= 2s-(s mod 2).        (1)

This proves the claimed simple global bound. If S is a path, its length is at least 2h, since one of the three terminals lies between the others, each pair at distance at least h. Each selected vertex covers at most two path vertices, so s>=ceil((2h+1)/2)=h+1. The path case never exceeds the table.

## 3. Refine the tripod capacity

It remains to consider a genuine tripod S with positive arm lengths a,b,c (we sort them a>=b>=c when comparing distances). If |V(S)|<s then h<=|V(S)|-1<s, already sufficient for the table (its values are all >=s-1). Otherwise augment a TDS of S to size exactly s, which preserves total domination. Let p in {0,1} indicate whether its center is selected; on an arm of length ell (vertices indexed 1,...,ell from the center), k is its selected count and x in {0,1} indicates whether vertex 1 is selected. At least one arm has x=1 to dominate the center.

Let e,o count selected even and odd arm positions, e+o=k. Each selected even covers at most two odd positions, and the center contributes p; each selected odd covers at most two even positions except the first position covers only one (or fewer when ell=1). Hence

    ceil(ell/2)<=2e+p,    floor(ell/2)<=2o-x.

Summing gives ell<=2k+p-x. At the top length, the two integer inequalities cannot both hold in the parity-mismatched cases; writing eta=k mod 2 gives the refined capacity

    p=0: ell<=2k-eta-x;
    p=1: ell<=2k+1-eta-2x(1-eta).                       (2)

For clarity, the four (p,x) rows give upper capacities for even and odd k respectively: (0,0): 2k,2k-1; (0,1): 2k-1,2k-2; (1,0): 2k+1,2k; (1,1): 2k-1,2k. These follow by substituting the top length into the displayed integer inequalities; only necessary bounds are used.

Mark one arm whose first vertex is selected. In the capacity bounds relax the other two first-position flags to zero, which can only increase capacities. Let E be the sum of the three selection parities and eta_* the marked-arm parity. Since the three k sum to s-p, the sum M of relaxed arm capacities is

    p=0: M=2s-E-1;
    p=1: M=2s-1-E+2eta_*.                              (3)

Each arm length is at most its capacity. Also a+b>=h+1 and b+c>=h, since all three terminal pairs have distance at least h and one has distance at least h+1. Thus every length is <=L-h and >=h-(L-h). The slack M-L is nonnegative.

The simple bound (1) gives the table directly in residues r=0,1,2,3 for unrestricted graphs. We must exclude one or two high values in the other residues, and one in the bipartite r=2 case.

### Residue r=4

Suppose s=6m+4 and h>=8m+4. By (1), 12m+7<=L<=12m+8.

If p=0, equation (3) forces E=0 and L=M=12m+7. Each arm lies in [4m+1,4m+3] by the pair-sum bounds. But both unmarked capacities, equal to their actual lengths since slack is zero, are divisible by 4, impossible.

If p=1, E is odd. To have M>=12m+7, (3) forces E=1 and eta_*=1. Thus the marked k=2u+1, the unmarked counts 2v,2w, with u+v+w=3m+1, and capacities 4u+2,4v+1,4w+1. Here M=12m+8, so total slack <=1. Each arm length >=4m (because a<=4m+4 and every pair sum >=8m+4), which forces u,v,w>=m. Precisely one is m+1. If it is u, the marked capacity 4m+6 would require at least two units of slack to reach length <=4m+4. If it is v or w, the other unmarked and the marked arms have lengths <=4m+1 and <=4m+2, whose sum is too small. Both are contradictions. Hence h<=8m+3.

### Residue r=5

Suppose s=6m+5 and h>=8m+5. Now 12m+8<=L<=12m+9.

If p=0, E odd implies M<=12m+8. Equality L=M forces the two unmarked capacities (each 0 or 1 mod 4) to lie in [4m+2,4m+3], impossible.

If p=1, E is even. Equation (3) permits E=0, eta_*=0 or E=2, eta_*=1; the other case is too small. Both permitted cases have M=12m+9 and slack <=1. Each length is between 4m+1 and 4m+4, and thus each capacity between 4m+1 and 4m+5. For E=0, the marked capacity (3 mod 4) is 4m+3 and the two unmarked (1 mod 4) must be 4m+1 and 4m+5 to reach the required M. The smaller unmarked and marked lengths sum to at most 8m+4. For E=2, the two odd-count arms have capacities 2 mod 4, both 4m+2. Their lengths sum to at most 8m+4. Again contradiction. Therefore h<=8m+4.

### Bipartite residue r=2

Suppose s=6m+2, h>=8m+2. Bound (1) forces h=8m+2 and L=12m+4=2s. Equation (3) requires p=1, E=1, eta_*=1, with capacities 4u+2,4v+1,4w+1, u+v+w=3m. There is no slack. All lengths are <=L-h=4m+2; therefore u=v=w=m. The arms are exactly 4m+2,4m+1,4m+1. The two largest pair distances in S are 8m+3, the third is 8m+2. Since x,y have G-distance d>=8m+3, they are the long-arm terminal and one short-arm terminal, and d=8m+3. The other short-arm terminal is v. Its S-distance to the long terminal is odd (8m+3), and its G-distance has the same parity because G is bipartite and S is its subgraph. Since v is nonperipheral, that G-distance is <=d-1=8m+2 and therefore <=8m+1, contradicting dist(v,B)>=8m+2. This excludes the high value and completes the upper bound in every case.

## 4. Sharpness for every s and both bipartiteness classes

Use a tripod with the following arm lengths (center counted once; a zero third arm at s=2 is simply omitted):

| r | lengths for bipartite extremizer |
|---|---|
| 0 | (4m,4m,4m-1) |
| 1 | (4m+1,4m+1,4m-1) |
| 2 | (4m+1,4m+1,4m) |
| 3 | (4m+2,4m+2,4m+1) |
| 4 | (4m+3,4m+2,4m+1) |
| 5 | (4m+3,4m+3,4m+1) |

For a>=b>c the two longest tips are exactly the peripheral vertices, and h=max(floor((a+b)/2),b+c), by measuring distances along the long-tip path and along the third arm. This gives every table value. For the s=2 tree take P3, h=1.

Here are explicit TDSs of the stated size (indices are positions on each arm). Use these patterns:
- P on length 4m: pairs (4j+2,4j+3), 0<=j<m.
- Q on length 4m-1: pairs (4j+1,4j+2), 0<=j<m.
- R on length 4m+1: pairs (4j+3,4j+4), 0<=j<m, with center selected.
- U on length 4m+2: vertex 1 and pairs (4j,4j+1), 1<=j<=m, with center selected.
- V on length 4m+3: pairs (4j+1,4j+2), 0<=j<=m, with center selected.
- J on length 4m (m>=1): vertices 1,2,3 and pairs (4j+2,4j+3), 1<=j<m, with center selected.

For r=0 use (P,P,Q) without center. For r=1,2,3,4,5 use the center and patterns (R,R,Q), (R,R,J), (U,U,R), (V,U,R), (V,V,R) respectively; for r=2,m=0 select the center and one endpoint of P3. Every arm vertex has a selected neighbor, the center has one too, and counting gives exactly s selected vertices. The exact upper table is nondecreasing in s, and strictly increasing from s-1 except r=4; hence the achieved h forces gamma_t>=s in the strictly increasing cases (s=2 is minimal possible). In residue r=4 the tripod has 12m+6 edges. If a smaller TDS of size s'<=s-1=6m+3 existed, apply the construction of Section 2 to its three leaf tips. The minimal subtree of any connected subgraph containing them is the entire tripod; (1)'s upper tree-size bound would be at most 2(6m+3)-1=12m+5, impossible. Thus gamma_t=s also in r=4.

For the larger unrestricted value in r=2, take a tripod of lengths (4m+2,4m+1,4m+1) and add the edge between positions 1 of arms one and three. The center and those two positions form a triangle; the three tails have lengths 4m+1,4m+1,4m. The longest pair distance is uniquely between tips one and two, of length 8m+3. Tip three has distance 8m+2 to both; every nontip has smaller eccentricity than the diameter because it lies closer to the triangle on its own tail. Thus h=8m+2. The center with patterns (U,R,R) gives s=6m+2 selected vertices, and the upper table at s-1 forces exact gamma_t=s (or s=2 directly).

For a nonbipartite extremizer in each other residue, start with the above tree T and add a new vertex z adjacent exactly to a peripheral leaf u and its parent w. This adds a triangle but leaves all old distances unchanged and makes z a peripheral twin of u as seen by all other old vertices. Hence h is unchanged. The old TDS remains valid (w is selected in every old TDS); conversely any new TDS projects to one of T with no increase: if w is unselected, both u and z must be selected to dominate each other, and replace z by w; if w is selected and z is selected, replace z by u if u was absent or delete z if u was present. Removing z from the graph then leaves a TDS. Thus gamma_t remains s.

## 5. Original conclusion, priority and reproduction

For nonbipartite graphs, (1) alone gives h<=3s/2. For bipartite graphs compare the exact table with floor(3(s-1)/2); the inequality holds at s=2,3,4,5,6,7,8 by the table, and for s>=9 follows from h<=4s/3<=3(s-1)/2. This proves WOWII 235 on its full domain. Equality in the original occurs for bipartite s=3,h=3 (tripod lengths 2,2,1); the leading coefficient of h cannot exceed 3/4 in an all-graph linear lower bound even with any fixed additive correction, since the trees s=6m,h=8m-1 attain the limiting ratio s/h=3/4.

The source is explicitly open-listed as of 4 December 2026 in both indexed primary HTML and PDF p.136; exact full definitions checked. A scoped search for Conjecture 235, total domination and eccentricity of the periphery, and DeLaVina/periphery proofs found no prior proof of this specific original or exact six-residue envelope. The known tree/connected-domination techniques and elementary path counting are not claimed as new individually. This is a bounded novelty assessment, not external priority certification; distinct independent reviews required.

[Independent executable diagnostics](../sims/peripheral_envelope_agent14.py), Python 3 and NetworkX: 995 connected atlas graphs of order 2..7, 238 explicit bipartite/nonbipartite extremizers at s=2..120, independent rooted-tree optimum DP, and 119 complete integer-capacity triple relaxations PASS. Computation corroborates the analytic proof, not a premise. The exact envelope is a companion to the original and does not add a separate original count.
