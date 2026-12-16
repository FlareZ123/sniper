# Cubic-spoke local signatures and uniform-branch obstructions

Agent 32, 2026-12-12. **Author-level structural consequences; independent review and external priority not established.** Work under the [exact suppressed-kernel criterion](q1-subdivision-review-agent8.md), [Critic articulation theorem](q1-articulation-critic.md), [uniform denominator and load theorem](q1-uniform-branch-denominator-agent32.md), and [four-spoke exclusion](q1-four-spoke-obstruction-agent32.md). Not a separate solution of original Q1.

Let v be a cut vertex of full degree d, S a nonmajority component of H-v, A its t distinct neighbors of v, U=S minus A, and m the global length count. We know t>=5, d>=2t, and every degree in S is below d. All spokes have label 1. Ground v and discard the other components. M is the physical weighted grounded Laplacian on S, G=M^(-1), epsilon=1/m. Each edge of resistance R has marginal r_eff/R=1-R-ell*epsilon.

## 1. Exact two-neighbor identity

Suppose i in A is cubic. Write R=2/3-1/d, c=1/R and x=G_ii=R(1-R-epsilon). Its two internal incidences must be to distinct vertices z,w. Indeed if they are parallel to one vertex z, its degree is 3 and both labels 2. The vector M e_i-c e_i=6(e_i-e_z) has squared norm in the G metric both 6-c(1-p_s)=5-c*epsilon and 36(2/9-2*epsilon/3)=8-24*epsilon. Hence 3m=24-c, impossible since 3/2<c<2 for d>=10.

Let r=deg z, s=deg w, T=2/3-1/r, V=2/3-1/s, h=1/T, k=1/V, and e,f be the labels of iz, iw. Then

    G_zz = x + T(1-R-T) - epsilon*T[(1+e)+R(e*h-f*k)].       (1)

The formula with z,w exchanged gives G_ww. In particular it holds whether z or w is another boundary vertex or a hidden vertex, with no restriction on the rest of S.

Proof: let D0=c+h+k, P=1-1/h-e*epsilon, Q=1-1/k-f*epsilon. The exact internal edge resistances are P/h and Q/k, so G_iz=(x+G_zz-P/h)/2 and G_iw=(x+G_ww-Q/k)/2. Row i of MG=I, at column i, gives

    h G_zz + k G_ww = (2c+h+k)x+P+Q-2 = B.

At columns z,w the equations are D0 G_iz=hG_zz+kG_zw and D0 G_iw=hG_zw+kG_ww. Multiply by h,k respectively and subtract. This gives

    (D0-2h)hG_zz - (D0-2k)kG_ww = D0[(k-h)x+P-Q].

The sum of the two coefficients D0-2h and D0-2k is 2c>0. Solving these two linear equations and substituting x=(1-1/c-epsilon)/c yields (1). All equalities are between rational numbers; no approximation is involved.

A second useful consequence: if both z,w are cubic, they cannot be adjacent. Squaring M e_i-c e_i=3[(e_i-e_z)+(e_i-e_w)] in the G metric gives

    r_eff(z,w)=1/3 - [6(e+f)-c]/(9m).

If zw were an edge of label g, its target would be 2/9-g/(3m); equality would imply m=6(e+f)-c-3g, again impossible. Thus no triangle with a cubic boundary vertex and two cubic internal neighbors.

## 2. Degree and label signature

Fix z in S adjacent internally to one or more cubic vertices i in A. At each such i use (1) with w its other internal neighbor. Since x,R,T are fixed by d,r, and epsilon>0, the quantity

    (1+e)(c+h)-f*k

must be the same for every such i. If r>3, e=1 is compulsory. If r=3, h=3, and varying e by one changes the first term by c+3>9/2. Meanwhile f*k is in (3/2,6], so its range has width strictly less than 9/2. Varying e is therefore impossible. Once e is fixed, f*k is fixed. For f=1, k=3s/(2s-3) is strictly decreasing with s>=3 and at most 3; for f=2, s=3 is compulsory, giving f*k=6. This proves that **all edges from z to cubic boundary vertices have the same label, and the respective other neighbors of those boundary vertices have the same full degree and corresponding edge label**.

In particular, when A is independent and all its vertices are cubic, suppress each i in A to an edge joining its two distinct hidden neighbors. This yields a loopless multigraph J on the incident hidden vertices, with t edges. Every connected component of J is either of one uniform (degree,label) vertex type, or is bipartite with one fixed type on each side. Here a type records full degree in H and the common label on its incident A-edges. Parallel edges of J are allowed. The statement says nothing about hidden-hidden edges of H, and those may link different components of J.

If a hidden vertex z has all its r incidences to cubic vertices in A, its degree and the labels on the opposite ends of those incidences determine the global size:

    m/d = 1+2e+R(e*h-f*k).                                   (2)

Indeed its grounded row is r h G_zz - h sum_i G_zi=1. The r edges all have label e by the signature and G_ii=x. Thus G_zz-x=T(1/r-1/3+e*epsilon). Comparing with (1), and using 1-R-T-(1/r-1/3)=1/d, proves (2). This is an exact arithmetic obstruction to a saturated hidden star, irrespective of how its other neighbors' subgraphs are connected.

## 3. Uniform cubic branches containing a direct boundary edge

If every vertex of S has full degree 3, then u=|U| is even by the degree sum. The earlier theorem excludes u=0,1. If u=2, A has a direct edge, because its internal degree sum 2t>=10 exceeds the total hidden degree 6. With r0 in {0,1,2} the multiplicity of the hidden pair, the ordinary Dirichlet matrix F=[[3,-r0],[-r0,3]] has inverse denominator delta=3,8,5 respectively. (r0=3 would disconnect U from A.) By the denominator theorem q=(2d-3)/gcd(d,3) is odd, at least 3, and divides delta. Thus q=3 or 5; these force d<=9, contradicting d>=10. So **u>=4**.

Suppose further A contains an edge. In A every vertex has internal degree at most two, and U is nonempty. No A-cycle or doubled A-edge component can be saturated, because it would be disconnected from U inside S. Thus there is a path endpoint i in A with one direct cubic neighbor j in A and one hidden cubic neighbor z. Put the labels e,f on ij,iz. Since G_jj=x, equation (1) at j yields the exact row-energy relation

    m=d+(3d-3)e-(2d-3)f.

For (e,f)=(1,1),(1,2),(2,1),(2,2), this gives respectively 2d,3,5d-3,3d. The value 3 is impossible as m>=d>=10. The uniform harmonic load law at i is L_i+2+positive=2m/d, where L_i=e+f. It rules out m=2d (left>4) and m=3d (left>6). Hence m=5d-3. By the exact branch budget, d divides 3t; since 0<3t/d<=3/2, we obtain d=3t. Now 2m/d=10-6/d is nonintegral. The load law forbids any untouched boundary vertex. Thus A is a matching plus isolated vertices, every direct edge has label 2, and each matched endpoint's hidden edge has label 1. This is a substantial restriction on the remaining mixed-label uniform cubic case, not an exclusion of that last case.

## 4. Uniform branches with independent hidden set

Suppose every vertex of S has full degree b>=3 and U is independent. Use the ordinary multiplicity Laplacian notation of the denominator theorem. Now F=bI, so delta=b. Whether or not A contains a direct edge, q divides b, hence q=b, p=b-1 and d=b(b-1). Put alpha=(b-1)/b. The boundary block of the Q-scaled Green matrix, where Q=1-2/b, is (alpha I+K)^(-1), K=L_AA-W W^T/b. It has constant row sum 1/alpha and diagonal x=p_s/alpha, where p_s=1/(b-1)-epsilon. Its normalized constant eigenvalue contributes 1/t to the average spoke marginal. Jensen on the other t-1 eigenvalues gives

    p_s >= 1/t + (t-1)/t * alpha/(alpha+tr K/(t-1)).

Thus t>b-1 and

    tr K/t > [(t-1)/(t-b+1)] alpha(b-2) >= b-1-2/b,

where the final inequality uses t<=b(b-1)/2. On the other hand tr K=t(b-1)-sum_ij W_ij^2/b <=t(b-1)-u, since the nonnegative integer entries of W sum to bu. Consequently

    bu < 2t.                                                (3)

If A is independent, its entire degree sum (b-1)t enters U, contradicting (3). So **the branch cannot be bipartite with parts A,U**, regardless of allowed parallel edges or length labels.

Here is another useful necessary condition at a hidden vertex z saturated by A. In the Q-scaled units its row is the average with weights W_iz/b, with an added diagonal 1/b. Write theta=W_.z/b, a probability vector, and let L_z be the sum of its internal incident labels. Averaging the exact edge resistances to z in these units gives

    theta^T G_AA theta = x - 1/b + L_z/(b m).

The constant projection of G_AA gives theta^T G_AA theta>=1/(alpha t)>=2/(b-1)^2. Using x=b/(b-1)^2-b/[(b-1)m], we conclude

    L_z >= m/(b-1)^2 + b^2/(b-1).                            (4)

In particular L_z=b (all labels one) is impossible. The same argument for a saturated z holds in any uniform branch with q=b, not just independent U.

If the internal edges of the branch all have one common label ell, then the load law with F=bI yields a constant number k of hidden incidences at each vertex of A (L_i=ell(b-1) and F^(-1)L_U=ell*1). Since U is nonempty, k>0. By (3), k=bu/t<2, so k=1. Counting labels gives m/d=m_S/t=1+ell*b/2. The case ell=1 contradicts (4) immediately. If ell=2, (4) gives m<=b(b-1)(b-2)=d(b-2), whereas m=d(b+1). Contradiction. Thus **an independent hidden set is impossible when all internal edges have the same label**, including the unsubdivided case.

The local identities are exact finite-dimensional electrical arguments. The uniform conclusions extend earlier small-hidden-set and cone obstructions; they do not assert all articulation branches impossible. The remaining t=5 investigation uses (1),(2) and the component type restriction to reduce hidden-neighbor configurations without bounding the deeper interior. No original-problem count change.