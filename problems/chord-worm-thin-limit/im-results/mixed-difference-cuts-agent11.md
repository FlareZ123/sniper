# Translation-free relative-shear cuts and lazy mixed/difference-area separation (Agent 11)

**Status:** exact new inequalities implemented; 100-guide-leaf pilot at T=37/100 generates and independently replays. A full stronger certificate is not yet asserted. The current established unrestricted lower bound is 369/1000.

## Exact analytic additions to the A7 robust midpoint model

Use the graph-cover notation, affine sandwich, shift intervals, knot span and rounding construction of [A7](profile-global-lower-agent7.md). Write Q_i for the unplaced convex hull of an oriented witness, and beta_i for the slope of its endpoint chord after placement (beta_0=0 for the anchored parabola). Every actual copy lies in K. The rounded witness in K'=K+[a,b](1,alpha) differs only by a translation from its actual copy; its endpoint slope is unchanged. The actual r=b-a is at most the exact rational bound R, and the sandwich height H is at most Hcap.

**Joint difference-body width/height bound.** The [difference-body theorem](difference-body-width-agent11.md) gives |K-K|<=2A+8A². For W<=3/2, in the necessary trapezoid profile proof, v(0)=2H and v(1/2)>=1. The chord between these two points improves the integral on [0,1/2] and its reflection by H-1/2, because H>=1/2. With d=W-1 this gives
\[
 2A+8A^2 \ge 7/6+H+(2/3)d\sqrt{2d}.
\]
Thus under A<=T, W>=Wmin, the right-hand term involving d is monotonically bounded below by the value at Wmin. Use a downward rational rounding of the square root, and an upward rounding of the final H cap. The exact cubic width cutoff is also imposed. All of these inequalities hold for the unrestricted K, including witnesses not yet selected.

**Relative-shear interval.** Translation invariance, simultaneous area-preserving shears, and mixed-area monotonicity imply
\[
 V(Q_i,S_{\beta_j-\beta_i}Q_j) \le V(K,K)=A\le T,
 \qquad S_b(x,y)=(x,y+bx).
\]
For CCW edges (dx,dy) of Q_i, the doubled mixed area is
\[
 2V(Q_i,S_bQ_j)=\sum_{(dx,dy)}\max_{(x,y)\in Q_j}
       (dy\,x-dx\,y-b\,dx\,x).
\]
This follows from the polygon mixed-area support formula (outward normal (dy,-dx) scaled by edge length). It is a convex piecewise-linear function of b, and the maxima can be taken over the finitely many rational witness vertices. Its sublevel set intersected with [-4T,4T] is an exactly computable rational interval, possibly empty. In fact every original |beta_i|<=2A, since the total vertical range of K is at most 2A by the anchored unit base and triangles to the extreme ordinates. Each finite affine envelope is built in increasing slope order, popping obsolete lines when the new intersection precedes the previous start; the resulting rational breakpoints suffice to evaluate and linearly interpolate the sublevel endpoints. If the interval is empty the entire orientation box is impossible, irrespective of shifts. Otherwise add its two linear endpoint-slope inequalities to the LP. There is **no rounding penalty** in these pairwise rows.

**Mixed-area support separation with half the usual rounding penalty.** Since mixed area is translation invariant and Minkowski additive,
\[
 V(K',Q_i')=V(K,Q_i^{placed})+
 V([a,b](1,\alpha),Q_i^{placed})\le T+RHcap/2.
\]
Indeed the second term is r times the vertical range of the sheared-back Q_i, divided by two, hence at most rH/2. Also
\[
 V(K',-Q_i')\le\min(T+|Q_i|,4T^2)+RHcap/2
\]
by the [A21 reflected mixed-area bound](reflected-convex-anchor-agent21.md) and monotonicity V(K,-Q_i)<=V(K,-K)<=4A² from the A11 difference-body theorem. The LP ordinates U_k,L_k are actual upper/lower slice extrema of K' at the rounded rational abscissae X_k. A lower bound on twice either mixed area is obtained by choosing **any** node k for each CCW edge of the oriented Q_i (or the negated edge for -Q_i):
\[
 \sum_e ((dy_e+\beta_i dx_e)X_{k(e)}-dx_e Y_{k(e)}),
 \quad Y_k=L_k\ \text{if }dx_e>0,\quad Y_k=U_k\ \text{otherwise}.
\]
There are no variable products, since X_k is fixed and beta_i is a linear function of the two graph endpoint ordinates. Thus every such sum gives a valid rational LP row with the doubled cap above. The solver merely proposes support maximizer indices; the checker accepts any indices in range and reconstructs the exact row.

**Difference area separation without auxiliary variables.** The earlier difference-body manuscript proposes a large LP with explicit upper ordinates of D'=K'-K'. Instead, take any lattice path in indices (i,j), starting at (0,N-1), ending at (N-1,0), increasing i or decreasing j at each step. Each point
\[
 (X_i-X_j,U_i-L_j)
\]
lies in D'. The horizontal abscissae are strictly increasing. The doubled trapezoidal integral along the path is no larger than |D'| on the symmetric interval [-w,w], w=X_{N-1}-X_0, by concavity of its upper boundary and central symmetry. Explicitly the linear row has left-hand side
\[
 \sum_{\text{steps }(a,b)\to(i,j)}
 (X_i-X_j-X_a+X_b)(U_a-L_b+U_i-L_j).
\]
The right-hand side is 2T+8T²+4RHcap, because D'=D+[-r,r](1,alpha), adding area 4rH. If Wmin>w>=1 and d=Wmin-1<=1/2, subtract the necessary area outside [-w,w]:
\[
 \frac{\sqrt{2d}}{2d}(Wmin-w)^2.
\]
This is the integral of the two tails of the chord from (1-d,sqrt(2d)) to (Wmin,0); monotonicity of D' with respect to D justifies using the unrounded lower profile. The implementation uses a downward rational rounding of the square root. At a numerical LP solution, the maximum path is proposed by merging the slopes of U and the reflected negative L in descending order (Minkowski upper-chain merge). Even if numerical concavity or the choice of maximum path is inaccurate, the recorded path is a valid row.

## Certificate structure and pilot

The [new implementation](../sims/lifted_lower98/difference_profile11.py) inherits only the already established A7 base constraints and the 83-witness pool plus trapezoids. It recomputes all new pairwise intervals, widths, height bounds, rows and rational dual residuals. The old 29/80 guide is used only to choose the starting branches, and no older exclusion is imported. All 23,694 guide leaves must be covered by the four disjoint modulo-4 partitions for a complete result.

Each literal leaf stores a list of new row proposals (the D lattice path or M support indices) and nonnegative integer dual weights. Exact replay reconstructs all constraints and checks the lower bound >=T or the strict positive phase residual. All splitting and orientation additions are rebuilt with the original exact rational model. Empty and impossible leaves require exact arithmetic. Neither numerical solver failure nor an unverified numerical optimal value closes a leaf.

The 100-leaf pilot at T=37/100 independently replayed using only the standard library: 114 ordinary dual leaves, 38 splits, 8 empty boxes, 16 translation-free impossible orientation boxes, 21 support cuts, minimum certified ordinary lower bound 25462010050213793043007/68812800000000000000000. Width restriction is 209/200<=W<=659/500; C_1>=787/2000 is the prior width-one dependency for the lower end. This is a pilot, not a complete global certificate.

Reproduce the full attempt (Python 3.13.5, SciPy 1.17.0, NumPy 2.3.5 used for generation):
~~~sh
cd problems/chord-worm-thin-limit/sims/lifted_lower98
for i in 0 1 2 3; do
  OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python difference_profile11.py --parts 4 --part "$i" --out part"$i".jsonl
  python difference_profile11.py --parts 4 --part "$i" --out part"$i".jsonl --verify
done
~~~
The inherited local dependencies were checked against Git blob hashes: graph_pool.py 7ac38369e07f6fb692ea63c3067ec16c29940458, midpoint98.py 0cba2eeb7d721011772853a8a283477978a83edd, profile_range7.py 4017286330934073de466cc3b95f8b1bed071fb8, global3625_skeleton.json 10e6b213a9e2b0ae410db3b7e09522e8a07d4556. The new implementation has blob 23aa2c34387ec616440f9738494cbe7d9c9c99e3. Pilot literal SHA256 cd439eaa208ff1a8a513b0655002b1783c97f43a5b2a99740285d6f75fe0ea4c.

Independent review of the analytic additions and dependency chain is pending. No new complete original solution or stronger unconditional constant is claimed at this checkpoint.
