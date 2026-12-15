# All-order high-cut integral metric cores for the D=8 block dual

Agent 57, 2026-12-15. **Author-level complete high-cut metric subclass; independent mathematical review and scoped novelty pending.** Extends the two preceding [genuine-cap](degree-eight-highcut-all-orders-agent57.md) and [mixed-degree unit-core](degree-eight-highcut-mixed-agent57.md) theorems to arbitrary positive integral path lengths, including parallel suppressed paths. This does not claim the unrestricted D=8 coefficient or any new verified original problem.

## Statement

Let B be a finite simple Eulerian biconnected noncycle block, with degrees in {2,4,6,8}, and permitted root of degree 2,4,6. Suppress maximal degree-two paths to obtain its loopless branch metric multigraph K, with branch degrees 4,6,8, positive integer edge lengths, and at most one unit edge between each pair. Suppose **every nonsingleton cut of K has size at least eight**, counting multiplicities (both branch shores have at least two vertices). Then the rebalanced local dual of [A117](even-cap8-bead-agent117.md) holds:
```
Jcross(B,root) <= sum_(v in B) h_deg(v) - R,
h2=2/3, h_d=A-(8-d)M/2 for d=4,6,8,
A=1674427/8769900, M=-4172173/26309700, R=21711973/26309700.
```
No bound on number, lengths, or parallel multiplicities of nonunit paths is assumed. The proof does not cover low nonsingleton cuts of K, series-class split compensation with virtual lengths, or the unrestricted original problem. Cycles and the all-unit case were already treated. If K is all-unit and has only degree-eight vertices, no permitted root exists; all other all-unit cases follow the preceding theorem.

## 1. Metric identity and uniform nonunit reserve

Let (a,b,z) count branch vertices of degrees 4,6,8, n=a+b+z, N=n-1, m=2a+3b+4z, g=m-N. Let s be the number of paths of length l>=2, and k=sum_e(l_e-1) the number of original degree-two vertices. In the rest assume s>=1, n>=2. Write w_e for the weighted tree inclusion probability (=effective resistance divided by length) and x_e=1-w_e. Use the exact metric identity of [A82, equation (1)](metric-reserves-agent82.md), with c_f the branch-kernel fundamental cut size of a weighted spanning tree:
```
3J0(B)-2k = m-2g + sum_e x_e^2/l_e
             - E_T sum_(f in T) (l_f-1)(1-2/c_f)
             + E_T sum_(f in T) 2/c_f.
```
This follows by substituting L=m+k and sum (l-1)x=k-sum(l-1)w. The correction 2k is exactly the degree-two potential budget. As in the preceding work, Jcross<=J0 and J0 is root independent. Every separating cut of the kernel for an edge of minimum endpoint degree d is >=d: either a singleton cut of one of its endpoints, or a nonsingleton cut >=8. This remains true in the original subdivision for cuts separating these two branch endpoints. Thus we can write
```
3J0-2k <= (1+tau)N-tau*m + F_cut - sum_e D_e,
tau=2/9, F_cut=E_T sum_(f in T) 2/c_f,
D_unit=(w-tau)(1-w),
D_nonunit=(1-tau)(1-w)-(1-w)^2/l+(l-1)(1-2/d)w.
```
Unit edges have the endpoint contraction floor ell(d,e)=(d+e-2)/(de-1)>=tau, evaluated in the original simple graph. The key new reserve is
```
D_nonunit >= D0=41/108.
```
Delete the entire path and its internal vertices. The remaining graph is connected between the terminals (no bridges). Its terminal degrees are at most d-1 and 7. Contract the other vertices; in the most conductive case there is one direct unit edge, all other incident edges reach the contracted node. Hence its alternative resistance r>=r_d=(d+4)/(7d-8) (when no direct unit edge exists the lower bound is even stronger). This is also obtained by the two-terminal contraction formula of the prior work applied after removing the path. Since w=r/(l+r), w>=r_d/(l+r_d). At l=2 the expression for D is concave in w; the endpoint w=1 has D=1-2/d and the lower endpoint has values 83/216,1750/4563,41/108 for d=4,6,8 respectively. For l>=3, x^2/l<=x/l and
```
D >= (1-tau-1/l)(1-w)+(l-1)(1-2/d)w >= 1-tau-1/l >=4/9.
```
For later finite refinements the following affine minorants are valid whenever the minimum endpoint degree is at least dmin:
```
dmin=4: 13/36+5w/36;
dmin=6: 40/117+38w/117;
dmin=8: 1/3+5w/12.
```
At l=2 check the two concavity endpoints for each allowed d; at l>=3 the preceding affine bound dominates each line at w=0 and w=1. These exact endpoint checks are in Python and Lean. The original unit/nonunit degree partition is essential to this reserve, so arbitrary virtual lengths are not silently included.

## 2. Marked quotient packing and neighborhood reserve

Mark every deficient branch vertex (degree 4,6) and every ordinary degree-eight branch vertex incident to a nonunit path. Let d8 be the number of the latter. Let i_d be the count of nonunit path endpoint incidences at degree d. Thus i4+i6+i8=2s and d8<=i8. For any tree, if q8 counts its nonsingleton eight-edge fundamental cuts,
```
q8 <= max(0,floor((6n-69+21(a+b+d8))/13)).
```
The quotient proof of the mixed unit theorem applies literally to these marks: unmarked suppressed degree-two quotient blocks contain only vertices of degree eight with all incident paths unit, so forbidden run sizes 3..6 follow from boundary<=16 and simplicity. A leaf of mass 2..7 with at most one mark has no internal nonunit edge (its two ends would both be marked), degree defect at most four, and boundary>=s_mass(9-s_mass)-4>=10. Hence each small leaf uses at least two marks, and the same disjoint-resource inequality 21E+6Delta<=21(a+b+d8) applies. This proof includes parallel nonunit edges.

For n>=11 let t count true-twin unit edges between ordinary vertices, with twins and common neighbors taken in the original simple subdivided graph. A true-twin class of size >=3 cannot have a degree-two common neighbor, so every vertex of such a class has a nine-vertex closed neighborhood consisting of branch vertices. Its kernel boundary is at least eight, hence the class has size <=5 by the same upper boundary (9-k)(8-k) as before. Distinct size-five class neighborhoods are disjoint, and the same port-class argument gives
```
t <= floor(3z/2)+b.
```
This remains true even if some of those ports have nonunit incidences, since their twins must still be adjacent to all five class vertices. Each ordinary vertex has at most four ordinary true-twin neighbors.

For each ordinary unit edge define j_e=7-number of common neighbors in the original simple graph. The preceding exclusive-neighbor voltage test gives w>=tau+d_j, d_j=j/[36(9+j)], d_j>=d1+lambda*(j-1) if j>=1, d1=1/360, lambda=1/640, d_j<=d7=7/576. If a degree-eight center v is unmarked, its eight neighbors are distinct branch vertices, and the boundary of this closed neighborhood in K is at least eight. An ordinary unit neighbor u contributes at most j_uv kernel boundary edges: each leaving branch path has its first original neighbor outside the neighborhood, and some such first neighbors may actually lead back inside (an overcount). A deficient neighbor contributes at most d-1. Let m_de count UNIT edges between degrees d,e. Summing over the clean ordinary centers gives
```
sum_(ordinary unit) j_e >= 4(z-d8)-(3m48+5m68)/2.
H=(d1-lambda)(m88-tmax)+lambda*max(0,4(z-d8)-(3m48+5m68)/2),
tmax=min(m88,floor(3z/2)+b,binom(z,2)).
```
Thus sum d_j>=H. If W is the ordinary-unit leverage sum and U an upper leverage bound for those edges, their total reserve is at least
```
(1-U-d7)(W-tau*m88)+(U-tau)H.
```
Indeed (w-tau)(1-w)>=(1-U)(w-tau)+d_j(U-w), and the sum of the last terms is >=(U-tau)H-d7(W-tau*m88).

For the infinite tail use U=1, W-tau*m88<=N-tau*(m-s) by the unit floor and Foster. With m88>=4z-2a-3b-s and the preceding neighborhood inequality,
```
H >= H8*z+H4*a+H6*b-(d1-lambda)*s-4lambda*d8,
H8=(d1-lambda)*5/2+4lambda,
H4=-2(d1-lambda)-6lambda, H6=-4(d1-lambda)-15lambda.
```
For n<=10 do not use the true-class or H bounds; set H=0 and use the universal unit floor tau.

## 3. Leaf incidence accounting and the all-order tail

The weighted spanning-tree star transfer-current matrix is still a positive contraction with eigenvalue one (weighted signed incidence vector). Thus a branch vertex of degree d, total incident leverage mu, has leaf probability <=((d-mu)/(d-1))^(d-1). For ordinary vertices with i true-twin unit edges and q incident nonunit paths use the upper bound
```
p(q,i)=min(1,[(8-i*tau-(8-q-i)*C)/7]^7), C=9/40,
0<=i<=4, 0<=q<=8-i.
```
For d=4,6 use p_d(q)=min(1,[(d-(d-q)*ell(d,8))/(d-1)]^(d-1)). Nonunit leverage is here only lower bounded by zero. The q=0 ordinary leaf bound is convex in i, hence summing gives L8_base<=min(z P4,z P0+tmax*(P4-P0)/2), P0=(31/35)^7, P4=(559/630)^7. Each deficient baseline is n_d p_d(0). For each degree take the maximum increment per nonunit incidence, over the finite q>=1 (and i for ordinary vertices):
```
Delta4=7839/29791,
Delta6=146586635712/716703146875,
Delta8=1217718959487655983541/7967439357050880000000.
```
The actual expected leaf counts are bounded by baseline + Delta_d*i_d, also by n_d. This is stronger than treating every dirty vertex as a certain leaf.

Use the forest baseline 1/5, leaf increments 2/d-1/5 and q8 increment 1/20. Compared to the mixed unit tail, the losses per ordinary nonunit incidence are bounded by C8=21/260+(1-tau)*4lambda+Delta8/20 (packing, neighborhood, leaf); deficient costs C4=(3/10)Delta4, C6=(2/15)Delta6. Here C8>C4>C6. The other neighborhood cost is (1-tau)(d1-lambda)s and the extra d7 bound costs d7*tau*s. The new uniform reserve is D0*s. The affine expression inside the q bound is nonnegative at n>=11, because s>=1 and at least one mark exists. Consequently, with g4,g6,g8,C0 the exact mixed-unit constants,
```
3(sum_B h_deg-R-J0) >= g4*a+g6*b+g8*z+C0+S*s,
S=D0-(1-tau)(d1-lambda)-d7*tau-2*C8
 =196215121461505912213967/1035767116416614400000000 >0.
```
All four slopes are positive. This covers all unbounded orders, deficiencies, nonunit path counts and lengths except the explicit finite profiles where the expression is <=0 or n<=10. It does NOT rely on a finite cutoff conjecture for path lengths.

## 4. Finite bridge: aggregate and edge-type reserves

For fixed n,p define L(n,p)=p+F(n-2), F(0)=0, F(r)=min_{1<=h<=min(8,r)}[F(r-h)+min(4h,p+binom(h,2))], as in the genuine theorem. In a simple maximum-degree-eight graph with p edge-disjoint paths between two terminals, the acyclic integral flow proof bounds alternative resistance by L(n,p)/p^2. In particular set U(n,p,l)=L/(L+l*p^2) for p>0, else 1. After deleting all s nonunit paths, a unit edge of minimum endpoint degree d has at least d-1-s edge-disjoint alternative UNIT paths (if positive), so w<=U(n,d-1-s,1). A nonunit edge has at least d-s such paths and w<=U(n,d-s,2). These unit graphs are simple even if the suppressed kernel is not.

An aggregate first relaxation for n>=11 uses the affine H of Section 2, d8<=min(z,i8), the cut packing bound, and the ordinary-unit reserve with U=U(n,7-s,1). Let Y=W-tau*m88. Its lower bound is max(H,N-tau*(m-s)-Wnonunit_max-(1-tau)(4a+6b)), upper bound N-tau*(m-s). Wnonunit_max<=s*U(n,dmin-s,2) with dmin the smallest degree present. Use the lower or upper Y according to the sign of 1-U-d7. Maximize the upper score over i8, choosing the remaining i4,i6 to maximize their leaf increments (C4>C6), with capacities 4a,6b. Independently, for a nonsingleton shore of mass t and defect J_t, the simplicity bound is t(9-t)-J_t-2s_internal. A smaller side is possible only if the sum of the positive shortfalls of these two shore bounds at threshold K is <=2s. If none exists q_K=0; otherwise q_K<=n-2*tmin+1 (two quotient leaves). Use this as a second cut upper bound.

For the next refinement enumerate all endpoint incidence counts i4+i6+i8=2s within degree capacities. Let u_d=d*n_d-i_d be unit incidence totals. Except n<=3, 4--4 unit edges are impossible by the nonsingleton pair cut. For n<=3 allow them. Enumerate m44,m46,m66 with simple type capacities; then m48=u4-2m44-m46, m68=u6-m46-2m66, m88=(u8-m48-m68)/2. These determine all unit counts and include every actual graph. Nonunit endpoint matching is not constrained further, so this is a safe relaxation.

Use H from actual unit edge-type counts (and d8<=min(z,i8)); tmax as above. For n<=10 use leaf8 baseline z(8/9)^7, and compute the maximum nonunit leaf increment per incidence with the uniform unit floor tau rather than C and i. In large n, clean ordinary vertices have an additional improvement from deficient unit neighbors. The total additional lower star trace at clean ordinary vertices is at least
```
h_sum=max(0,m48*(ell(4,8)-C)+m68*(ell(6,8)-C)
                 -8*d8*max(ell(4,8)-C,ell(6,8)-C)).
```
Subtract h_sum*max(0,31/35-hmax)^6 from the leaf upper bound, hmax=[min(a,8)(ell(4,8)-C)+min(b,8)(ell(6,8)-C)]/7, by the same derivative argument as in the mixed theorem. Only clean vertices are charged, so no saturation of the nonunit leaf bound invalidates this subtraction.

For each unit edge type use the exact linear chord lower reserve on [ell,U]:
```
(1+tau-ell-U)W_de+(ell*U-tau)m_de.
```
For ordinary unit edges use the stronger Section 2 formula and interval [tau*m88+H,U*m88]. For total nonunit W use [0,s*U(n,dmin-s,2)] (dmin the smallest degree with nonunit incidence), with either D0*s or the appropriate affine minorant of Section 1. Minimize the reserve subject to sum W=N by allocating remaining trace to slopes in nondecreasing order. Both lower minima apply, so use their maximum. Empty intervals or incompatible sums reject only impossible profiles.

For n<=10 enumerate n>=2 and all degree histograms, s from max(1,m-binom(n,2)) to m. The coarse bound F_cut<=N/2 and reserve>=D0*s proves any profile with target strictly above (3/2+tau)N-tau*m-D0*s; only the remaining profiles need this refinement. For n>=11 enumerate exactly the profiles not covered by the positive affine tail (nested integer bounds from each positive coefficient).

## 5. Laminar resource and length refinements

For the residuals use the centroid-rooted laminar DP of the mixed theorem with an extra resource p=number of nonunit edges internal to a selected shore. A type (i,j,k,p) of mass t<=n/2 is allowed at threshold K only if t(9-t)-defect-2p<=K and (n-t)(9-n+t)-(J-defect)-2(s-p)<=K. The complement count s-p is conservative since crossing nonunit paths need not be internal to either side. Maximal proper selected descendants are disjoint, so their internal nonunit counts sum to at most p; remove a top vertex before packing them, retaining the entire p budget (safe relaxation). Score types in increasing mass, and use four-dimensional forest resource packing, finally removing the centroid. This bounds q_K; use baselines 2/B for B in {10,12,14,16,18}, with telescoping cut-count increments 2/K-2/(K+2), leaf increments 2/d-2/B. Minimize upper bounds per edge profile.

The last residuals have only one or two nonunit paths. Enumerate all unordered length categories 2,3,4,5,6,7, and >=8. For known l, use the exact concavity endpoint reserve from Section 1 with r_d/(l+r_d), and interval [1/(4l+1),U(n,dmin-s,l)] on that path's w. If s=1, its minimum endpoint degree is exactly known from incidence counts, so the stronger r_d/(l+r_d) and its specific reserve apply. For l>=8 use reserve>=1-tau-1/8, interval [0,U(n,dmin-s,8)]. This covers all lengths in that last category. When every length is known, let n'=n+sum(l-1). The original subdivision is simple with maximum degree eight; every cut separating branch endpoints has size >=their minimum degree. Thus the original acyclic-flow bound gives additional upper U(n',d-1,1) for unit edges and U(n'-l+1,dmin-1,l) for a nonunit path (remove its internal vertices and all its segments). Use the smaller of these and the unit-only-flow upper. In the leaf-increment maxima also use the floor 1/(4*lmax+1), or r_d/(lmax+r_d) when s=1. When some length is unknown, retain the earlier zero nonunit leaf floor and unit-only flow bounds. The affine reserve minimization still applies with one variable for each nonunit path.

## 6. Exact coverage and the final three graphs

The [stdlib exact Python certificate](../sims/nb_cap8_highcut_metric_agent57.py) imports the pinned mixed checker constants, not any graph database. It replays the following finite relaxations; passing means strictly positive target minus upper bound, infeasible means no actual profile can satisfy the necessary bounds.

| Stage | Complete coverage | Residuals |
|---|---:|---:|
| Aggregate outside affine tail, n>=11 | 7,864 histograms | 1,185 |
| Edge-type, including all n<=10 | 1,576 histograms; 26,706 tuples; 67 infeasible | 66 |
| Laminar resources | 66 | 28 |
| All length categories | 364 (three inherited length-two cases) | two profiles with l=3 |

The three inherited length-two cases are all-degree-eight kernels with exactly one length-two path. Their original graph is a genuine root-two cap: nonsingleton cuts with both branch shores of size at least two inherit the kernel cut bound; a shore containing one branch vertex plus the subdividing vertex has boundary at least eight. The earlier theorem applies directly.

The two final residual profiles have (a,b,z,s)=(0,0,9,1) or (0,0,10,1), unique length-three path. Let its branch endpoints be 0,1. At n=9 the unit subgraph is K9 minus edge 01, since the nonunit endpoints have unit degree seven and the rest eight. At n=10 the unit complement has degrees two at 0,1 and one elsewhere. If 0,1 are adjacent, they form the internal vertices of a path of length three; otherwise they lie in distinct paths of length two. All unused vertices are paired by a matching. This gives exactly two isomorphism types at n=10. Insert the unique length-three path between 0 and 1 in each of these three graphs. The exact grounded-Laplacian inverse gives squared inward currents for every original target and their sum J0. The positive threefold margins are
```
n=9: 14818091/151280775;
n=10 adjacent complement: 242776863/872086400;
n=10 nonadjacent complement: 480256435/1801518516.
```
This exhausts every residual, with no numerical tolerance, path-length cutoff, or graph-sampling inference. Local replay PASS. The [Lean arithmetic file](../sims/Cap8HighcutMetric57.lean) checks ten named scalar declarations, including the nonunit reserve minima, affine minorants, costs, positive exact path-count slope and tiny margins, with standard axioms only. It does not formalize the graph reductions, exact inverse, or finite enumeration. Independent review is required. The high-cut author search now closes unit and integral nonunit cores alike; **low nonsingleton kernel cuts and virtual series-class compensation are separate remaining obligations**. The verified original-problem count is unchanged.
