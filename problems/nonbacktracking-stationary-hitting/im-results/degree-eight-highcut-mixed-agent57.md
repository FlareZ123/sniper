# All-order mixed-degree high-cut unit cores for the D=8 block dual

Agent 57, 2026-12-15. **Author-level theorem for simple unit-resistance cores, independent review and external priority pending.** Extends the genuine-cap theorem in [degree-eight-highcut-all-orders-agent57.md](degree-eight-highcut-all-orders-agent57.md). It does not claim the unrestricted metric-core theorem or a new solved original problem.

## Statement

Let B be a connected finite simple graph, with every vertex degree in {4,6,8}, at least one deficient vertex (degree 4 or 6), and every cut with at least two vertices on each shore of size at least eight. For any permitted root of degree 4 or 6, the D=8 rebalanced local dual of [A117](even-cap8-bead-agent117.md) holds:
```
Jcross(B,root) <= sum_v h_deg(v) - R,
A=1674427/8769900, M=-4172173/26309700,
h_d=A-(8-d)M/2, R=A-4M=21711973/26309700.
```
If there are at least two deficient vertices, the stronger unmodified score inequality is strict. The one-deficient case is the preceding all-order genuine-cap theorem (including its inherited finite orders). Thus the theorem removes the high-cut simple-unit case even with arbitrary mixtures of degrees 4,6,8. Triangle freeness is NOT required. The remaining block cases include low nonsingleton cuts and nonunit/series metric cores. There is no assumption bounding the number of deficient vertices.

Write a,b,z for the counts of degrees 4,6,8, n=a+b+z, N=n-1, r=a+b, m=2a+3b+4z. We use precisely the KKW and transfer-current identities stated in the preceding genuine-cap theorem and [A97's block dual](triangle-free-eight-blocks-agent97.md):
```
Jcross <= J0, 3J0 = sum_e w_e^2 + E_T sum_(f in T) 2/c_f,
sum_e w_e=N, Pr(v leaf) <= ((d_v-sum_(e incident v) w_e)/(d_v-1))^(d_v-1).
```
Here w_e is effective resistance and c_f the cut size of the two components of a uniform spanning tree minus f.

## 1. Deficiency-weighted cut packing

Let q be the number of nonsingleton eight-edge fundamental cuts of any spanning tree. Then
```
q <= max(0, floor((6n-69+21r)/13)).
```
For q>0 contract the components after deleting those q edges of the tree to a quotient tree Q. All quotient edges have original cut size eight. The union of a consecutive segment of degree-two blocks has boundary at most sixteen (each leaving original edge crosses one of its two boundary tree edges). Let L be the number of leaf blocks, B the number of branch blocks of quotient degree >=3, E the number of degree-two blocks containing a deficient vertex. Suppress every degree-two block *not* containing a deficient vertex. The resulting skeleton has P=L+B+E-1 edges and B<=L-2; there are D=q-P suppressed blocks.

In a run of suppressed blocks all vertices have degree eight. A consecutive subsegment of size s has original boundary >=s(9-s), so sizes 3,4,5,6 are impossible. In particular every block has size 1,2 or >=7, and every consecutive small-block run has total mass <=2 (otherwise it has a subsegment of size 3 or 4). If H blocks are large, D<=3H+2P; their combined mass is >=D+6H. Consequently the mass of all suppressed blocks is >=max(D,3D-4P). Let Delta be the sum over leaf blocks of max(0,8-size). Every leaf has at least two vertices because its selected cut is nonsingleton. Thus
```
n >= 8L-Delta+B+E+max(D,3D-4P).
```
Split D<=2P versus D>=2P, and substitute B<=L-2; in either case 13q<=6n-69+21E+6Delta. This integer algebra is checked in Lean. Every leaf of size s between 2 and 7 contains at least two deficient vertices: with at most one, its cut is >=s(9-s)-4>=10. Such a leaf containing r_X deficient vertices has 6(8-s)<=36<=21r_X. The small leaves and the marked degree-two blocks are disjoint, so 21E+6Delta<=21r. This proves the claimed bound. It also applies without the min-cut assumption to a selection consisting only of nonsingleton cuts of size <=8, since all upper boundary estimates still hold.

## 2. Neighborhood reserve and global leaf bounds

For n>=11, every degree-eight closed neighborhood has size nine and at least two vertices outside; its boundary is therefore >=8. A class of k mutually true-twin degree-eight vertices has all k(9-k) edges to the other vertices of that neighborhood. The neighborhood boundary is at most (9-k)(8-k) (each of the 9-k outside-class neighbors has at most 8-k edges leaving the class, and some may be internal to the neighborhood). Hence k<=5.

Distinct size-five class neighborhoods are disjoint: adjacency between classes would force degree at least nine, and a common external neighbor would have degree at least ten. Each such neighborhood has five class vertices and four ports. A degree-eight port's true-twin class is contained in the ports, because all its twins must be adjacent to the five class vertices. If all four ports are ordinary, they cannot all be true twins, since then the entire neighborhood would be K9 with boundary zero. Deficient ports can only have degree six since they have five class neighbors. If there are p deficient ports, the number of true-twin edges within this neighborhood is bounded by 13,13,11,10,10 for p=0,1,2,3,4 respectively (ten class edges plus port edges). Each bound is at most 3(9-p)/2+p. Outside these disjoint neighborhoods all ordinary true-twin classes have size <=4. Hence the number t of ordinary true-twin edges obeys
```
t <= floor(3z/2)+b.
```

For an 8-8 edge e let j_e=7-number of common neighbors, in {0,...,7}; true twins are exactly j=0. The exclusive-neighborhood voltage test from the genuine theorem (A134's method) gives
```
w_e >= tau+d_j, tau=2/9, d_j=j/(36(9+j)).
d_j>=d1+lambda*(j-1) for j>=1,
d1=1/360, lambda=1/640, d_j<=d7=7/576.
```
Write m_dc for the edge-type counts (unordered degrees). In the cut of a degree-eight closed neighborhood, an ordinary neighbor contributes j_e and a deficient neighbor of degree d contributes at most d-1. Summing over ordinary centers therefore gives
```
K=sum_(8-8 edges) j_e >= 4z-(3m48+5m68)/2.
```
For tmax an upper bound on t, put H=(d1-lambda)(m88-tmax)+lambda*max(0,4z-(3m48+5m68)/2). Then sum_(8-8) d_j >= H and sum_(8-8) w_e >= tau*m88+H.

All edges of degrees d,e have leverage >=ell(d,e)=(d+e-2)/(de-1), by contracting the rest of the graph; this is >=tau. On ordinary edges the chord identity on [tau+d_j,U] yields
```
w_e^2 <= (tau+U)w_e-tau U-d_j(U-w_e).
sum_(8-8) d_j(U-w_e) >= (U-tau)H-d7(sum_(8-8) w_e-tau*m88).
```
This uses only d_j<=d7 and w_e>=tau. The affine tail can take U=1, and bound the negative term by -d7(N-tau*m) since every other edge has w>=tau.

For leaves let C=9/40, P0=(31/35)^7, P4=(559/630)^7. An ordinary vertex with i true-twin neighbors has i<=4; its star sum is at least i*tau+(8-i)*C. By convexity in i, its leaf probability is at most P0+i(P4-P0)/4. Summing gives
```
L8 <= z P0 + (tmax/2)(P4-P0), also L8<=z P4.
Ld <= n_d [d(1-ell(d,8))/(d-1)]^(d-1) for d=4,6.
```
A finite-bound refinement for an ordinary vertex v: deficient neighbors add h_v=sum_(u deficient adjacent v) (ell(deg u,8)-C) to the lower star sum. The original upper seventh-root leaf bound lies between 31/35 and 559/630. If hmax=[min(a,8)(ell(4,8)-C)+min(b,8)(ell(6,8)-C)]/7, then subtract at least max(0,31/35-hmax)^6*h_v from the unrefined probability (integrate the derivative of x^7 over a shift h_v/7). The actual lower star bound cannot exceed 8; the interval is nonnegative. Sum h_v=m48(ell(4,8)-C)+m68(ell(6,8)-C). Subtracting this common lower improvement from either leaf upper bound is valid. For n<=10 do not use the class bound or H; use L8<=z(8/9)^7, H=0. The deficient leaf formula holds at every n.

## 3. Infinite affine tail

For n>=11, use the lower bounds m88>=4z-2a-3b, K>=4z-6a-15b, and t<=3z/2+b in the ordinary reserve. With H8=(d1-lambda)*5/2+4lambda, H4=-2(d1-lambda)-6lambda and H6=-4(d1-lambda)-15lambda, this gives a valid (possibly negative) lower bound H>=H8*z+H4*a+H6*b. The forest score obeys
```
E sum_f 2/c_f <= N/5 + L8/20 +(1/3-1/5)L6 +(1/2-1/5)L4 + q/20.
```
All nonsingleton cuts not counted by q have even size >=10. Since 6n-69+21r>=0 here, we can drop the floor in section 1. Combining the chord and leaf estimates gives
```
3(sum h_d-R)-3J0 >= g4*a+g6*b+g8*z+C0,
g4=9733350624467/47330939822400,
g6=11940069636654573164429129192996299/137325081696208499946722360400000000,
g8=266267483146142368755413/399180499552532224800000000,
C0=-1415492239/1824139200.
```
For explicit coefficient derivation put beta=1/5, P_d=[d(1-ell(d,8))/(d-1)]^(d-1), and F8=(P0+3(P4-P0)/4)/20, F4=(1/2-beta)P_4, F6=(1/3-beta)P_6+(P4-P0)/40, where the symbol P4 without subscript _ denotes the ordinary four-twin seventh-power bound above. For d in {4,6,8},
```
g_d=3h_d-(1+tau-tau*d/2)
     -[beta+(6+21*1_(d<8))/(13*20)+F_d]
     +(1-tau)H_d-d7*(1-tau*d/2),
C0=1+tau+beta+69/(13*20)+d7-3R.
```
All three slopes are strictly positive. Exact rational arithmetic and Lean kernel checks establish the fractions. It remains only to prove the profiles with affine expression <=0, and n<=10.

## 4. Finite bridge by complete scalar relaxation

No degree 4--4 edge is possible: that pair is a nonsingleton shore of boundary six. Thus x=m46 and y=m66 determine all five edge-type counts:
```
m48=4a-x, m68=6b-x-2y, m88=4z-(m48+m68)/2.
```
Enumerate nonnegative x,y satisfying the incident-degree and simple edge-type capacities. This is a relaxation, so graph-realization is not required. Use tmax=min(m88,floor(3z/2)+b,binom(z,2)) for n>=11 and the actual edge counts in H.

If an edge has minimum endpoint degree d, every separating cut has size >=d (either singleton or a nonsingleton cut >=8). On removing the edge there are p=d-1 edge-disjoint paths between its endpoints. Cancel cycles in their integral oriented flow; the resulting acyclic flow has p arcs from source, p arcs into sink, equal in/out degrees at internal vertices, with in-degree at most four. In a consecutive block of s internal vertices in topological order, at most p arcs enter from preceding vertices (the preceding prefix has net p and no entering arcs), at most binom(s,2) are internal. Thus the number of incoming arcs of this block is at most min(4s,p+binom(s,2)). Partition the n-2 internal vertices into consecutive blocks of sizes 1..8, minimizing the sum of these upper bounds by DP. Calling the resulting upper arc bound L(n,p) including the p arcs into the sink, the alternative resistance is <=L(n,p)/p^2 by equal 1/p flow, and
```
w_e<=U_d=L(n,d-1)/(L(n,d-1)+(d-1)^2).
```
This is the same acyclic-flow lemma proved in the genuine theorem, with endpoint degree now varying.

For edge-type total leverage W_de, intersect the interval [ell(d,e)m_de,U_d*m_de] with the Foster sum sum W_de=N. On 8-8 edges strengthen its lower bound to tau*m88+H and use the square-score linear upper bound
```
(tau+U8+d7)*W88 - tau*(U8+d7)*m88 - (U8-tau)*H.
```
For other types use (ell+U_d)W_de-ell U_d*m_de. Even when H=0 and n<=10 the displayed 8-8 score is a valid weakened chord bound. Maximize the sum by starting at all lower interval endpoints and allocating the remaining Foster trace greedily in nonincreasing coefficient order. Exchange of a unit of mass from a smaller to a larger coefficient proves optimality. Empty intervals or incompatible sums reject only impossible edge-count profiles.

Combine with the refined leaf bound and q bound. Independently, for a selected nonsingleton shore of size s with counts i,j,k, its cut is at least s(9-s)-4i-2j, and the corresponding complement bound holds. If no eligible type exists at threshold 8, q=0; otherwise each of at least two quotient leaves has size >=the minimum eligible smaller-side size, yielding q<=n-2*smin+1 (also n-3). For n<=10 and two residual profiles use centroid-rooted laminar packing: root the tree at a centroid, so selected downward shores have size <=n/2. They form a laminar family; each selected shore contains its top vertex outside its proper maximal selected subshores. For each eligible type (i,j,k) in increasing mass order, score it as 1 plus the maximum forest packing in its resources after removal of one vertex of any available degree type. Forest packing is ordinary disjoint knapsack over three resource counts with unused resources allowed. Cache validity: newly appended items cannot fit a previously queried resource vector while scoring smaller types. Induction on mass bounds the number of selected subshores; for the entire tree omit its centroid. This yields q_K for thresholds K=8,10,12. Use baseline 2/B for B=10,12,14, adding (2/K-2/(K+2))*q_K for K=8,10,...,B-2 and leaf increments 2/d-2/B. This telescopes for every possible cut size.

The [exact Python certificate](../sims/nb_cap8_highcut_mixed_agent57.py) enumerates a+b>=2. For n<=10 it checks all histograms satisfying trivial degree and parity capacity (degrees even). For n>=11, positivity of the three slopes gives explicit nested finite bounds: 0<=a<=floor(-C0/g4), 0<=b<=floor((-C0-g4*a)/g6), 0<=z<=floor((-C0-g4*a-g6*b)/g8), n>=11. It tests 7,763 profiles and 79,885 edge-type count tuples. Fifty profiles are infeasible in the relaxation. All but two of the remaining profiles pass directly; smallest positive first-stage margin is the exact fraction printed by the certificate (at a,b,z=(1,1,9)). Refined residuals:
- (0,2,8), baseline 2/14, positive margin 1155360492194807869669/24317581976934302449575.
- (0,2,9), baseline 2/12, positive margin 4221578736497826064626457589334045239/42669166483259720633995209722880000000.

The certificate uses only the Python standard library and exact fractions. It asserts every residual margin and the full profile counts. Thus together with the infinite affine tail and the one-deficient genuine-cap theorem this proves the statement. The [Lean file](../sims/Cap8Highcut57.lean) checks the integer packing reduction and nine explicit arithmetic declarations, including the preceding genuine-cap tails; it does not formalize graph/electrical identities or finite Python coverage. Local Python PASS and Lean 4.36.0-rc2 strict-warning kernel replay PASS. Independent review remains required.
