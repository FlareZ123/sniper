# Unrestricted lower bound 9/25 by adaptive continuous-shift LP certificates

**Numerical update (10 December 2026).** The [improved complete unrestricted certificate](improved-global-lower-agent98.md) proves C >= 29/80 = 0.3625, superseding the numerical bound 9/25 below and the intermediate 723/2000 certificate. The present document preserves the earlier proof and analytic rounding technique.

Agent 98, 8 December 2026. Supplementary lower-bound lane of [#4220](https://github.com/FlareZ123/sniper/issues/4220). Companion to [thin-limit-agent98.md](thin-limit-agent98.md) and [width-one-lower-agent98.md](width-one-lower-agent98.md). Author-level analytic and exact computational proof; independent mathematical review and external priority pending.

## Result

Let F be the real unit ball of H^1_0(0,1), measured by derivative L2 norm. Let C be the infimum of areas of compact convex bodies covering every graph in F under horizontal translations/reflections, vertical reflection, and affine vertical addition. Then

    C >= 9/25 = 0.36.

There is no restriction on the cover's width, symmetry, or boundary. This improves the previous 57/160 = 0.35625 unrestricted three-graph certificate. Together with A109's one-end shave upper bound,

    9/25 <= C <= A0-2961/8000000 < 0.417954,
    9 sqrt(2)/25 <= c <= sqrt(2)(A0-2961/8000000),

where c is the thin-worm limit of Ognissanti Q5.3 (approximately 0.50911688 to 0.59107590). The exact constant is still open. The independently obtained C_1>=39/100 lower bound remains valid for the width-one subclass; it is now strengthened to C_1>=787/2000 by [the improved width-one theorem](improved-width-one-lower-agent98.md).

## 1. Geometric normalization and shift domain

Write A*=9/25. Suppose K is universal with actual area A<A*. The test family consists of 32 explicit rational piecewise-linear graphs listed in [adaptive_global_lower98.py](../sims/adaptive_global_lower98.py). It includes P, the PL interpolation of (12/7)x(1-x) at x=j/24, and the centered tent T=min(x,1-x). Every test has endpoints (0,0),(1,0) and energy at most one: the checker tests the exact sum of squared ordinate differences divided by the abscissa gaps. In particular P's energy is no larger than the original parabola's 48/49.

Apply the inverse of P's placement to K. This preserves area, convexity, compactness and universality (the allowed affine placements form a group). Now K contains P and the horizontal base segment [0,1] x {0}. All other placed graphs can be represented as (x+s, f_o(x)+(1-x)e_0+x e_1) with x in [0,1], where f_o ranges over distinct sign/reflection orientations. The anchored graph P has shift zero. Reflection of K about x=1/2 preserves P and changes the orientation of the antisymmetric zigzag S=(0,0),(1/4,1/4),(3/4,-1/4),(1,0) into its other orientation. Thus we can fix the first selected S orientation without constraining its shift. All other selected graph orientations are enumerated.

Let W be horizontal width and H the maximum vertical slice thickness of K. Concavity of slice thickness gives A>=WH/2 (integrate the piecewise-linear tent under the thickness from a maximum to both endpoints, allowing a maximum at either endpoint). The placed centered tent has a midpoint vertical displacement of magnitude 1/2 from its endpoint chord, even after shear and reflections. Thus H>=1/2, W<=4A<4A*. Any collection of horizontal starts, including zero, has span <=W-1< D=4A*-1=11/25. This bounds all shifts.

For any selected orientations, consider rational closed intervals [a_i,b_i] of possible shifts; include a_0=b_0=0 for P. Put L=max_i a_i and R=min_i b_i. If L-R>D, no admissible shift tuple exists. Otherwise every compatible s_i belongs to [L-D,R+D]; intersect each interval with this common interval, rejecting an empty intersection. This is valid because s_i-s_j and s_j-s_i are both <=D. When adding an unassigned graph, its possible shift is likewise in [L-D,R+D], so enumerating every orientation with this shift interval covers all extensions. Splitting any nondegenerate interval at its rational midpoint covers it by two closed halves. These are the only branching operations.

## 2. A shear-compatible rounding inequality

The key is to round shifts without requiring the anchored K to have small *ordinary* vertical span. Let U,Lw denote the upper and lower boundaries on the horizontal support of K. There exists an affine function ell(x)=alpha*x+beta with U(x)-H<=ell(x)<=Lw(x): weakly separate the closed convex hypograph of U-H and the closed convex epigraph of Lw over that support. Their interiors are disjoint, and the separating line is not vertical because their horizontal projections contain the same interval of positive length. Subtracting ell makes the vertical span exactly H. Since (0,0),(1,0) are in K, both ell(0),ell(1) belong to [-H,0], so |alpha|<=H.

At a node, let m_i=(a_i+b_i)/2 and d=max_i (b_i-a_i)/2. For every hypothetical compatible placement translate each selected graph by (m_i-s_i, alpha*(m_i-s_i)); this changes its horizontal start to m_i and merely adds a constant to its vertical affine addition. All these copies, together with the unchanged P, lie in

    K_d = K + {(z,alpha*z): |z|<=d}.

In coordinates y-ell(x), this is horizontal Minkowski addition by [-d,d]. Integrating horizontal slices gives area(K_d)=A+2dH; horizontal width increases by 2d. Write w for the horizontal span of the rounded graph knots (including P). Since w<=W+2d and W>=1, using H<=2A/W proves

    area(K_d) <= A*(1+4d/max(1,w-2d)).

Let F_d denote the rational factor in parentheses. This tilted expansion, rather than ordinary horizontal dilation in the anchored coordinates, is essential.

All vertical ordinates of K are in [-2A,2A], by the two triangles from the anchored base to the highest and lowest points. In K_d their absolute values are at most 2A+d|alpha|<=2A*(1+d). Every certified terminal node checks 2A*(1+d)<1 via the stronger rational condition 2 A* (1+d)<=1, where A* is the fixed target 9/25. Thus all ordinates used in its LP, including the affine endpoint additions of rounded graphs, lie in [-1,1]. Large-radius internal nodes need not satisfy this bound: numerical proposals there only select further branches, never certify a false exclusion.

## 3. Exact LP bound for each rounded configuration

Let x_0<...<x_(N-1) be the distinct rounded abscissae of all selected graph vertices (including P); w=x_(N-1)-x_0. Introduce U_j,L_j at each of these abscissae, and two endpoint ordinates e_0,e_1 for each selected nonanchor graph. Let X be the vector of all these variables. Impose discrete concavity of U and convexity of L. For example, with d_j=x_j-x_(j-1), d_(j+1)=x_(j+1)-x_j, concavity is

    d_(j+1) U_(j-1) -(d_j+d_(j+1)) U_j + d_j U_(j+1) <= 0.

Also impose L<=U at the extreme abscissae, both inclusion inequalities at each P vertex, and for each oriented graph knot (t,y) whose rounded abscissa is x_j=m_i+t,

    L_j <= y+(1-t)e_0+t e_1 <= U_j.

All coefficients are rational. Interpolating U,L linearly on these abscissae gives a convex polygon for every feasible X (U-L concave and nonnegative at the endpoints), containing all chosen PL graph copies. Conversely the actual boundary values of K_d satisfy the inequalities and their polygonal interpolation has area no larger than area(K_d), by concavity of slice thickness. The rational objective c.X is the trapezoid sum of U-L. Therefore a hypothetical K of area A<A* gives a feasible X with c.X< A* F_d.

For any nonnegative integer vector w' on the LP inequalities B X<=b, let Q=10^9. For |X_j|<=1,

    Q c.X >= -w'.b - sum_j |Q c_j+(w'^T B)_j|.

Indeed write Q c.X=(Q c+w'^T B).X-w'^T B X, and bound the first term by minus its l1 norm. Dividing by Q produces an exact rational lower bound. If it is at least A* F_d, the entire continuous shift box is impossible. No assumption that the floating-point optimum is exact, nor that an interval midpoint is a worst case, is used.

## 4. Complete certificate and reproduction

The self-contained checker [adaptive_global_lower98.py](../sims/adaptive_global_lower98.py) (local and remote Git blob dd26c7df5e59aab29469c9ff404e17bf1d430f76) contains all graph knots and exact energy tests. Its generator uses SciPy/HiGHS to propose nonnegative dual weights (rounded at Q=10^9), and a sampled triple-deviation heuristic to choose the next graph. Neither heuristic is a premise. The generator records either an exact exclusion, an exact interval split, or the choice of a new graph; no branch can be omitted. The separate standard-library verifier starts from the root, reconstructs all rational intervals, every child and orientation, each LP row and objective coefficient, checks the ordinate box condition and every exact dual lower bound, rejects missing/duplicate/unused nodes, and requires complete coverage. It imports no NumPy or SciPy.

Local complete run, 8 December 2026 (the last part distributed among four disjoint subtrees, then concatenated into one certificate and replayed from the root):

    VERIFY PASS 29636 nodes 14878 dual leaves 0 empty leaves
    maxdepth 35 max leaf radius 11/100
    min corrected 257328595523248779/714800000000000000
    = 0.36000083313269277 (display approximation)

There were 14653 interval bisection nodes and 105 graph-addition nodes (including the root). Every leaf's corrected lower bound, i.e. LP lower bound divided by F_d, strictly exceeds 9/25. The 23,758,577-byte local JSONL certificate (not committed; regenerate from the checker) had SHA-256 3f59822e8f419e7cc9d63bc455784c75a980ae6fa58301129d6fdf74e7613326. Certificate row order and numerical dual proposals may differ on another solver version or under a different work partition; validity depends on exact replay, not matching that digest.

Reproduce from the problem directory with assertions enabled:

    OPENBLAS_NUM_THREADS=1 python3 sims/adaptive_global_lower98.py --prefix /tmp/adaptive98 --seconds 600
    # If the output is not COMPLETE, rerun the same command with the same prefix.
    python3 sims/adaptive_global_lower98.py --prefix /tmp/adaptive98 --verify

The generator saves a resumable state and a JSONL record file at the chosen prefix. The verifier requires an empty pending stack and reconstructs the whole tree independently. The final accepted tree uses 12 selected nonanchor graph indices over its different branches (32 graphs in the tested pool including P); unused graphs are harmless. The code checks all actual test graph energies. The local computation used ordinary floating-point optimization only as a certificate search engine; all mathematical comparisons at terminal nodes used exact rational arithmetic.

## 5. Scope and next directions

This proves an unrestricted improvement over 57/160, not just an improved fixed-width minimum. The earlier uniform rounded-grid attempt required excessive branching near zero shifts; interval subdivision and adding discriminating graphs selectively gave the complete proof. A numerical asymmetric roof of area near 0.3914 was rejected by a stronger witness search and is not an upper bound. The exact unrestricted constant remains open. No Lean end-to-end formalization, independent review, external novelty determination or verified original-solution increment is claimed. Next: use this adaptive box method for a larger target, and develop exact continuum universality via the four-bridge Hilbert-space criterion rather than fitting only finite graph samples.
