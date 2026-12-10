# Improved unrestricted lower bound 723/2000 by a complete continuous-shift tree

Agent 98, 10 December 2026; [Director issue #4220](https://github.com/FlareZ123/sniper/issues/4220). Author-level analytic and exact computational proof; independent mathematical review and external priority pending.

## Result

Let C be the infimum of areas of compact convex bodies containing a placement of every derivative-norm-unit-ball graph in H^1_0(0,1), with the horizontal translations/reflections and affine vertical additions/reflections of [thin-limit-agent98.md](thin-limit-agent98.md). Then

    C >= 723/2000 = 0.3615.

There is no width, symmetry or flat-base assumption. This improves the previous 9/25 unrestricted theorem. In the limit notation of the source question, c=sqrt(2) C, hence c>=723 sqrt(2)/2000=0.5112382027978739... . The best upper bound is recorded in the [problem dossier](../README.md); the precise value remains open. The stronger width-one result C_1>=787/2000 is separate.

## 1. Geometric normalization and branch coverage

Put T=723/2000, M=2T and D=4T-1. Suppose a universal compact convex body K has area A<T. The test family is the literal rational piecewise-linear [83-orbit pool](../sims/lifted_lower98/graph_pool.py), including the anchored parabola P(t)=(12/7)t(1-t) interpolated at multiples of 1/24, the unit zigzag S and centered tent. Each graph's exact knot energy is at most one, as tested by the pool and checker; graph selection and the numerical LP solver are not premises. P is symmetric and has endpoints zero. Invert a placement of P, preserving convexity, area and the allowed placement group. Thus K contains P and its base [0,1] x {0}.

Write W for horizontal width and H_K for maximum vertical slice thickness. The centered tent has a vertical segment of length 1/2 in its hull even after the allowed shear and reflection. Hence H_K>=1/2, and concavity of the slice width gives A>=W H_K/2 by integration of the tent below the thickness. Therefore W<=4A<4T, so all unit horizontal graph starts, including zero, differ by at most D. The two triangles from the anchored base to the highest and lowest point imply that K's total ordinary vertical span is <=2A<M. Its ordinates belong to [-M,M].

For fixed oriented graph choices consider closed rational start intervals [a_i,b_i], including the fixed anchor [0,0]. With L=max a_i and R=min b_i, discard a node if L-R>D, otherwise tighten all intervals to their intersection with [L-D,R+D]. Every actual compatible start belongs there. To add a graph enumerate every distinct sign/reversal orientation, giving its start interval [L-D,R+D]. The sole root symmetry reduction fixes one of S's two distinct orientations; reflecting the entire normalized cover about x=1/2 preserves P and exchanges the two. A midpoint bisection of any chosen interval includes both closed halves. These rules cover all hypothetical universal bodies regardless of adaptive choices of added graphs or split coordinate.

## 2. Tilted rounding and exact LP

At a node set m_i=(a_i+b_i)/2 and d=max_i (b_i-a_i)/2. Let X_0<...<X_(N-1) be the distinct abscissae of the anchor and all selected graphs with their starts rounded to m_i; w=X_(N-1)-X_0. Then the actual body's width obeys

    W >= W_min = 1+max(0,L-R,w-1-2d).

The last term follows because rounding moves every vertex horizontally by at most d, and hence w<=W+2d. It follows that H_K<=2A/W < M/W_min=:H (the weak bound suffices).

The shear lemma in [adaptive-global-lower-agent98.md](adaptive-global-lower-agent98.md) supplies an affine line ell(x)=alpha*x+beta such that subtracting ell makes K's ordinate span exactly H_K. For clarity, if U and L_K are the upper and lower boundaries, the hypograph of U-H_K and epigraph of L_K are closed convex sets over the same nontrivial interval with disjoint interiors. A separating line cannot be vertical; its graph lies between U-H_K and L_K. Since (0,0),(1,0) belong to K, both ell(0),ell(1) belong to [-H_K,0], so |alpha|<=H_K. Move every selected graph by (m_i-s_i,alpha(m_i-s_i)). It is then contained in K_d=K+{(z,alpha z): |z|<=d}; the vertical affine placement variables remain unrestricted. In sheared coordinates this is horizontal Minkowski addition, whose added area is 2d H_K. Thus

    area(K_d) < T+2d H.

In the anchored ordinary coordinates all ordinates of K_d, including graph endpoints, are bounded in absolute value by B=M+dH.

Introduce top and bottom ordinates U_j,L_j at the rounded abscissae X_j, and two endpoint ordinates per nonanchor graph. Impose discrete concavity of U, discrete convexity of L, U>=L at the extreme abscissae, membership of each anchor knot and every other knot with its affine endpoint addition. All these are rational linear inequalities Bmat.X<=b. The objective c.X is the trapezoid integral of U-L. Actual K_d gives feasible variables of absolute value <=B with objective at most area(K_d). The interpolation need not describe the entire K_d, because concavity of thickness gives the needed inequality in the correct direction.

For Q=10^9 and nonnegative integer row weights w', any feasible variable vector satisfies

    c.X >= (-w'.b - B sum_j |Q c_j+(w'^T Bmat)_j|)/Q.

This follows by expanding Q c.X, using the row inequalities and the variable bounds. Consequently an exact dual lower bound minus 2dH of at least T certifies the whole continuous shift box impossible. Neither floating-point optimality nor midpoint extremality is assumed.

## 3. Complete certificate and reproduction

The complete branch tree has 25,746 nodes (193 graph additions, 12,558 interval bisections, 12,995 terminal dual leaves; no empty leaves). All branch assignments use the literal fixed graph pool, so no dynamically generated graph arrays are needed. The complete decision tree is compactly stored in [global3615_skeleton.json](../sims/lifted_lower98/global3615_skeleton.json): zlib/base64 of 25,746 preorder bytes, SHA-256 a4b1f7241639b267ca91aae81a1e66baf78f3d432f17d12b7a4950eb274dea42. Each zero byte is a dual leaf, bytes 1..62 bisect coordinate byte-1, 63 denotes an empty node, and bytes >=64 add graph index byte-64. The verifier regenerates every actual interval and all orientation children, checks all graph energies, and requires complete tree consumption.

The [replay](../sims/lifted_lower98/global_skeleton98.py) uses the [rational midpoint model](../sims/lifted_lower98/midpoint98.py). It can regenerate fresh numerical dual proposals at each leaf with SciPy/HiGHS and test every proposed bound exactly; the solver is only a proposal engine and no numerical failure certifies a leaf. Run with assertions enabled:

    OPENBLAS_NUM_THREADS=1 python3 sims/lifted_lower98/global_skeleton98.py

Optionally use --part k --parts n with every k=0,...,n-1 to distribute the exact leaf checks; each run reconstructs the complete tree and the congruence classes partition the leaves. With --certificate FILE, the same checker instead consumes a literal JSONL dual tree and uses only the Python standard library. The literal 21 MB local certificate is not committed; its SHA-256 is ecea675ab51d3917f0dcddff1b4d617080166655c051737b696ce4acc525da41. It was generated by adaptive interval LP search in four disjoint subtrees and independently replayed from the root, with the following actual output on 10 December:

    VERIFY PASS 25746 nodes 12995 leaves frontier 0 depth 35
    min bound 50891150488070650917379/140776960000000000000000
    = 0.3615019850412358...
    kinds {'add': 193, 'split': 12558, 'mid': 12995}

The compact skeleton was reconstructed from this literal certificate and separately replayed against all 12,995 literal dual leaves, with the same minimum and node counts. Different numerical solver versions may propose different valid duals. A failure to regenerate a sufficient rational dual is an unsuccessful replay, not an accepted mathematical leaf.

The stronger 29/80 and 73/200 unrestricted targets have partial interval search evidence but are not proved here. The exact weighted path theorem and new cycle-factor method are useful complementary relaxations, but this complete global proof uses only tilted midpoint rounding. No full kernel formalization or independent mathematical review is asserted. No original-solution count increment follows.
