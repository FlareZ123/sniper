# Independent cubic coefficients: sharp outer-size obstruction, spectral stability and additive rigidity

Agent 115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-12. Author-level analytic companion; independent review requested. No new original-problem count and no change to the best universal lower/constructive upper constants.

## Setting and results

Let K=GF(q), q=3^k tending to infinity. Generalize the existing two-branch construction by allowing completely independent cubic coefficients. An outer parameter is a=(u,v,w0,w1) in K^4 with its two finite label graphs

    L_i(a,x)=(i,x,u+v*x+w_i*x^3),  i=0,1, x in K.

Let X be any set of N distinct parameters. The palette comprises the 2q^2 finite labels and an arbitrary auxiliary set E of h=o(q^2) labels. Each ordered AA table entry for distinct a,b in X must be a common finite graph label or any auxiliary label. Diagonals may be arbitrary within the palette. Entries involving inner rows may be arbitrary. R bounds the full histogram overlap of every distinct pair of outer rows. These assumptions are weaker than mediality, image-square collapse, fixed diagonal, or deterministic AA assignment. Auxiliary labels may include infinity and star. Assume N>=epsilon*q^3 for fixed epsilon>0 and R=O(q^2).

**Theorem A (size and stability).** N<=(1+o(1))q^3. If N=(1+o(1))q^3, the normalized additive Fourier transform of 1_X has all but o(1/q) of its squared mass on the explicit good normal cone in Section 3 (including zero). For exactly q^3 parameters with no bad differences, its support is contained in that cone exactly. Without any overlap assumption, exact absence of bad differences implies N<=q^3.

**Theorem B (affine K-hyperplanes).** If X lies in an affine K-hyperplane of K^4, then, under the preceding size/overlap/auxiliary hypotheses, for all sufficiently large q the hyperplane has equation w1=t*w0+c where t is nonsquare. Thus arbitrary thinning of any other affine K-hyperplane, including arbitrary reassignment of AA entries and o(q^2) auxiliary labels, cannot improve the original construction. All constants are uniform in the hyperplane.

**Theorem C (maximal additive families).** If X is an entire affine F_3-subspace of cardinality q^3, then, under the same overlap and auxiliary hypotheses, for all sufficiently large q it has the form K^2 x (an affine translate of the graph of an additive permutation pi:K->K), with chi(pi(x)/x)=-1 for all but o(q) nonzero x. If bad differences are exactly absent, pi(x)=t*x^(3^j) with nonsquare t, by Carlitz-McConnel. Conversely these exact semilinear twists admit the same deterministic finite AA loads and 2.5 upper construction as the untwisted family. We do not assert approximate Carlitz rigidity for the o(q) exceptional inputs, or classify arbitrary nonlinear maximum families.

### 1. Small auxiliary palettes carry negligible AA mass

Write c_a(z) for the AA-only count of output z in row a. Every distinct row pair has sum_z min(c_a(z),c_b(z))<=R. Let M be the total number of AA cells assigned auxiliary labels, counting ordered cells. For each of the h auxiliary labels at most one row can have c_a(z)>R; remove the union of these rows, at most h rows, deleting at most hN cells. With remaining auxiliary mass M', all c_a(z)<=R. Therefore

    sum_z (sum_a c_a(z))^2
       <= R*M' + R*sum_{a!=b} sum_z min(c_a(z),c_b(z))
       <= R*N^2+R^2*N^2.

Cauchy gives M'<=N*sqrt(h*R*(R+1)), so

    M <= h*N + N*sqrt(h*R*(R+1)) = o(N^2).              (1)

The same estimate applies to any palette of o(q^2) labels, including an auxiliary palette augmented by O(1) special labels. No assumptions on its internal assignment are needed.

### 2. Bad projective directions and the outer-size bound

For a difference d=(u,v,w0,w1), call it bad when v,w0,w1 are nonzero and both additive polynomials v*x+w_i*x^3 are singular with -u in neither image. All AA pairs of such difference must use E. Multiplication by any nonzero K scalar preserves badness. Write D for the projective bad directions (normalize v=1). Let Tr be the absolute trace K->F_3. For nonzero v,w, the map v*x+w*x^3 is singular exactly when -w/v=s^2 for some s!=0, and then

    v*x-v*s^2*x^3=(v/s)*(s*x-(s*x)^3).

The map z->z-z^3 has kernel F_3 and image ker Tr, by rank-nullity and trace invariance. The trace is nonzero (its defining polynomial has degree q/3<q); hence the image has size q/3. Consequently, with w0=-v*s^2,w1=-v*t^2, badness is precisely

    Tr(s*u/v)!=0 and Tr(t*u/v)!=0.                    (2)

For any nonzero s,t, at least q/3 choices of u/v satisfy both, by the union bound on their two trace kernels. Each pair of coefficient squares is represented four times by (s,t). Thus

    |D| >= q*(q-1)^2/12.                              (3)

For each direction in D, partition K^4 into its q^3 parallel affine lines. Their occupied ordered distinct pairs number at least N^2/q^3-N, by Cauchy. These pairs are disjoint between directions. Thus the number B of bad ordered pairs satisfies

    B >= |D|*(N^2/q^3-N).

Together with B<=M=o(N^2) and (3), this implies the claimed N<=(1+o(1))q^3. If B=0, a single bad direction gives N<=q^3 by transversal counting, even without any table assumptions.

### 3. Exact classification and quantitative gap for good normals

A nonzero normal (A,B,C,D') is good when the K-hyperplane A*u+B*v+C*w0+D'*w1=0 contains no projective bad direction. The complete list for q>=9 is:

* evaluation normals (1,x,x^3,0) or (1,x,0,x^3), up to a nonzero scalar;
* the three coordinate normals on (v,w0,w1);
* u-free normals with exactly two nonzero coordinates among B,C,D': if B=0 then -C/D' is nonsquare; if C=0 then B/D' is nonsquare; if D'=0 then B/C is nonsquare.

There are exactly (7q+1)/2 projective good normals. Every other normal contains at least q*(q-5)/12 projective bad directions.

Proof when A=0: setting v=1,w0=-s^2,w1=-t^2 requires C*s^2+D'*t^2=B with s,t nonzero. The no-solution cases are exactly the indicated u-free normals. In all other cases there are at least q-5 ordered (s,t). Indeed if C,D',B are nonzero, the nonsingular affine conic has q-chi(-C*D') points (sum the quadratic character using the identity sum_x chi(x^2-a)=-1 for a!=0, obtained by counting (x-y)(x+y)=a). At most four have a zero coordinate. If B=0 and C,D' nonzero, either no nonzero solution or 2(q-1); if one of C,D' vanishes, either none or 2(q-1). The coordinate-axis cases are immediate. For each solution choose at least q/3 values of u by (2), and divide by four sign choices. This proves the claimed gap.

Proof when A!=0: write u=alpha*v+beta*w0+gamma*w1. Put v=1,t=lambda*s with lambda!=0. Then u=alpha-(beta+gamma*lambda^2)*s^2. The two traces in (2), as functions of s, are the nonzero F_3-linear functionals with coefficients

    alpha-(beta+gamma*lambda^2)^(q/3),
    lambda*alpha-(lambda*(beta+gamma*lambda^2))^(q/3),

unless their respective coefficients vanish. Cubing shows the exceptions satisfy

    alpha^3=beta+gamma*lambda^2,
    beta=(alpha^3-gamma)*lambda^2,

respectively. The first is identically true exactly if gamma=0,beta=alpha^3; the second exactly if beta=0,gamma=alpha^3. These are precisely evaluation normals, since the corresponding graph agrees at x=-alpha for all differences in the hyperplane. Otherwise each exception set has at most two nonzero lambda. At least q-5 choices of lambda remain, for each at least q/3 choices of s satisfying both nonzero traces (none is s=0). Divide by four sign choices again. This proves the gap. Counting evaluation normals gives 2q-1; the axes and three pair types give 3+3(q-1)/2, proving the total.

### 4. Fourier stability without any hyperplane assumption on X

Normalize Fourier coefficients by q^-4, using characters exp(2*pi*i*Tr(xi dot a)/3). Nondegeneracy follows from the trace argument above and multiplication by any nonzero field element. The Cayley graph joining bad differences has degree (q-1)d, d=|D|. For xi!=0 its eigenvalue is -d+q*|D intersect H_xi|: on a projective direction the sum over its nonzero multiples is q-1 if the K-dot product with xi vanishes, and -1 otherwise. Let f=1_X,rho=N/q^4. Parseval gives the exact ordered edge identity

    B = q^4*d*(q*rho^2-rho)
          + q^5*sum_{xi!=0}|D intersect H_xi|*|hat f(xi)|^2.     (4)

If N=(1+o(1))q^3 and B=o(N^2), the first term is o(q^6), so the second is o(q^6). By the uniform gap of Section 3 the squared Fourier mass on nongood xi is o(1/q). This is o(total mass), since Parseval gives rho~1/q. If N=q^3 and B=0 the first term is zero and all nongood coefficients vanish. This supplies an inverse-structural reduction for arbitrary near-maximal families, even with arbitrary auxiliary reassignment and no mediality.

### 5. Affine K-hyperplanes with low overlap

For any K-hyperplane H of dimension three, any subset of its projective directions of size Omega(q^2) gives an asymptotically positive fraction of ordered pairs in every X of density at least epsilon in H. Indeed its Cayley eigenvalues off the trivial character are -d'+q*|D' intersect ell|, with |D' intersect ell|<=q+1, so their absolute values are O(q^2); the ordered pair main term is (q-1)d'*N^2/q^3=Omega(N^2), error O(q^2*N)=o(N^2). Affine translates do not change differences. By Sections 1 and 3 a nongood hyperplane is impossible.

We use a simple repeated-graph obstruction. Suppose one branch graph is constant within each of at most q^2 groups of at most q rows, and its total AA output mass is M_i=Omega(N^2). Suppose further every label's AA row count is at most q^2. For each group G its q graph labels are shared by all members. Sum the product lower bound min(c_a,c_b)>=c_a*c_b/q^2 over distinct within-group pairs. Cauchy over at most q^3 group-label entries gives

    sum_{G,a!=b in G} overlap(a,b) >= M_i^2/q^5-M_i.

There are at most qN ordered pairs here, hence R=Omega(q^3), contradiction. In all u-free hyperplanes every finite evaluation is nonconstant because u is free, so its label fiber in the whole hyperplane has size q^2, giving the count cap.

Exclude evaluation hyperplanes first. If x0=0 is the fixed evaluation, then u difference is zero. Choose v,w0,w1 nonzero with both maps invertible; this is a positive fraction of directions in the hyperplane and the only common finite labels are the two fixed labels at zero. If x0=-alpha!=0 is fixed in branch 0, normalize v=1 and choose w1=-t^2 singular, with t!=0. Choose w0 nonzero for which branch 0 is invertible: there are (q-1)/2 choices. Here u=alpha+alpha^3*w0. At most q/3 choices of w0 have Tr(t*u)=0 because the trace coefficient of w0 is nonzero. Hence at least (q-3)/6 choices have branch 1 missing. Each such pair must use the single fixed branch-0 evaluation label or E. There are Omega(q^2) such projective directions; the same reasoning works if branch 1 is fixed. Mixing and (1) applied to E plus the at most two fixed labels contradict low overlap.

If v=0, both branches repeat in groups indexed by (u,w_i), with at most q^2 groups and size at most q. By (1) at least one branch carries Omega(N^2) AA mass; apply the repeated-graph obstruction. If w0=0, or w0 is a nonzero scalar multiple of v such that branch 0 is always invertible when v!=0 (the B/C nonsquare case), branch 0 repeats in groups indexed by (u,v). Choose v!=0, w1 singular and u outside its image. These give Omega(q^2) projective directions, with a unique branch-0 common label. Mixing forces Omega(N^2) mass into branch 0 up to o(N^2) auxiliary assignments. Again the repeated-graph obstruction applies. Exchange branches for the other cases. The only remaining hyperplanes are w1=t*w0+c for nonsquare t. This proves Theorem B even for arbitrary positive-density thinning.

### 6. Maximal additive families

Let X be a coset of an F_3-linear subspace U of size q^3. Its trace-orthogonal W has size q; the Fourier coefficients of 1_X have modulus 1/q exactly on W and vanish elsewhere. By Section 4, all but o(q) elements of W are good (count zero as good). Write epsilon_q=o(1) for the fraction of nongood elements. We show that W is exactly contained in one K-coordinate plane on the last three coordinates, unless it is an evaluation K-line.

First suppose the first coordinate of W is not identically zero. At least 2/3 of W then has nonzero first coordinate. A fraction delta>=2/3-epsilon_q consists of good evaluation normals. For two such normals on distinct projective evaluation lines, at least one of their sum and difference is nongood. For opposite branches and nonzero evaluation parameters, choose a sign so that their first coordinate does not cancel; both last coordinates are nonzero, ruling out evaluation type. If either parameter is zero use the same-branch argument (the x=0 line belongs to both branches). For same-branch normals (a,a*x,a*x^3,0), (b,b*y,b*y^3,0), x!=y and a,b!=0: if a=b, their difference has first coordinate zero and ratio of last nonzero coordinates (x-y)^2, square, so is nongood by Section 3; if a=-b, use their sum. Otherwise their sum cannot be an evaluation normal, since the identity

    (a+b)^2*(a*x^3+b*y^3)-(a*x+b*y)^3
       = a*b*(b-a)*(x^3-y^3)

is nonzero in characteristic three. This proves the assertion. For uniform independent elements of W both sum and difference are uniform. If p_j are fractions on the distinct nonzero evaluation lines, we obtain delta^2-sum_j p_j^2<=2*epsilon_q. Thus some p_j>=delta-2*epsilon_q/delta>1/3 for large q. The intersection of W with that K-line is an F_3-subspace; if proper in W its size is <=q/3. Hence W equals the K-line (both size q), so U is the K-evaluation hyperplane, excluded by Theorem B.

Therefore all W elements have first coordinate zero. All good nonzero elements have at least one of the last three coordinates zero. If none of these coordinate kernels equals W, their union has size at most 7q/9: if one has codimension >=2 use the union bound; otherwise all three have codimension one, each pair intersects in at least q/9, and the triple intersection is at most each pair intersection, giving the bound by inclusion-exclusion. For large q this contradicts (1-epsilon_q)q good elements. Thus one of B,C,D' is identically zero on W.

If C=0, orthogonality gives U=K_u x K_w0 x T_(v,w1) with T an F_3-subspace of size q (and similarly exchange branches if D'=0). If v projection of T is zero, this is the v=0 hyperplane, excluded. Otherwise at least 2q/3 differences in T have v!=0. Any t=(v,w1) with both coordinates nonzero and singular branch 1 creates at least (q-1)*q/6 bad choices of (w0,u), by choosing branch 0 singular and applying (2). Since B=o(N^2), the fraction of such t is o(1) (every difference of a full affine subspace occurs N times). On all remaining t with v!=0 branch 1 is invertible, including w1=0. Choosing w0 singular and u outside its image then forces a unique branch-1 label on a positive fraction of all ordered AA cells. By (1) branch 1 has Omega(N^2) output mass; it repeats in groups of size q indexed by (u,t), and each label fiber has size q^2 since u free. The repeated-graph obstruction excludes this case. Affine shifts only change the graph values, not the differences or fiber sizes.

Consequently B=0 on W, giving U=K^2_(u,v) x T_(w0,w1), |T|=q. For any t=(d0,d1) in T with both coordinates nonzero and d0/d1 square, there are (q-1)/2 nonzero v for which both branches are singular, and at least q/3 choices of u outside both images. So at most o(q) elements t have that ratio. Let r_i=|{t in T:d_i=0}|. We prove both r_i=1, not merely small.

Suppose r0>1 and r1<q. As a proper F_3-kernel, r1<=q/3. For each of q-r1-o(q) choices t with d1!=0 and (d0=0 or d0/d1 nonsquare), each outer row a and each nonzero x, we count exact forced neighbors with common branch-0 label L_0(a,x). Take v=-d1*h^2, h!=0, and u=-v*x-d0*x^3. Branch 0 is invertible (because ratio nonsquare or d0=0) and branch 1 is singular. Its image is d1*h^3*ker Tr; the missing condition is

    Tr(x/h-(d0/d1)*(x/h)^3)!=0.

Since d0/d1!=1, this is a nonzero linear trace form in z=x/h. Exactly 2q/3 nonzero z satisfy it. The two signs of h give identical (u,v), and no other repetition occurs. Thus precisely q/3 forced neighbors arise for this t at this x. In total each nonzero-x label in each row has at least L=(q/3)*(q-r1-o(q)) >= (2/9-o(1))*q^2 potential forced occurrences. The only way to avoid these counts is to use auxiliary labels; by (1), all but o(N) rows lose o(N) such occurrences (use Markov with a vanishing threshold). Branch 0 graphs repeat in groups of size r0>=3, so at least two of these good rows share the graph (otherwise their fraction <=1/r0). Their common-label overlap is at least (q-1)*L minus their two auxiliary counts, hence Omega(q^3), contradiction. If r1=q then T is horizontal, r0=1 and r1>1, so exchange branch roles and get the same contradiction. The symmetric argument excludes r1>1. We conclude T is the graph of an additive permutation pi with the claimed approximate character reversal.

If no bad differences occur exactly, the preceding square-ratio obstruction rules out every square ratio pi(x)/x for x!=0. For a fixed nonsquare t0, f=t0^-1*pi is a permutation and every difference quotient (f(x)-f(y))/(x-y) is a square, by additivity. Apply the Carlitz-McConnel theorem (Bruen-Levinger, Canadian J. Math. 25 (1973), 1060-1065, Theorem 1, DOI https://doi.org/10.4153/CJM-1973-113-4): a map with all distinct-input difference quotients in the subgroup of d-th roots of unity, d a proper divisor of q-1, is affine semilinear with coefficient in that subgroup and (q-1)|d*(3^j-1). Here d=(q-1)/2, f(0)=0, and the divisibility holds. Hence pi(x)=t*x^(3^j), t nonsquare. This use of Carlitz is exact, not an approximate stability claim.

### 7. Exact semilinear twist is a valid new search family, not a smaller coefficient

For w1=t*w0^(3^j)+c, each nonzero coefficient difference has opposite quadratic character in the two branches. For v!=0 and such a difference exactly one branch polynomial is invertible; assign AA output to its unique common root. If v=0 choose branch 0 (Frobenius bijective), and if coefficient difference is zero but v!=0 choose branch 0 (linear bijective). Pure intercept differences share an infinity label indexed by w0; diagonal uses star. For each finite coordinate and row, counting nonzero coefficient differences (q-1) and the (q-1)/2 suitable v for each, then the unique u, gives load (q-1)^2/2+O(q). Delete the at most two coefficient values where either absolute cubic coefficient vanishes, changing each load by O(q). The remaining N=q^3-O(q^2) outer rows have at most four common finite labels, since one branch has one root and the other zero or three; degenerate cases have at most two. The infinity contribution is O(q). Both branches intersect every mixed affine-line support on their respective sheet in at most three points, since the actual cubic coefficients are nonzero. The [existing random-center/private-label mixed construction](ternary-branch-upper-agent63.md) therefore gives exactly the same leading AA, BB and AB bounds and limsup R/n^(2/3)<=5/2. This opens a non-K-linear AA geometry (varying j with k is allowed) for the remaining six-intersection mixed-support problem, but does not yet improve the coefficient.

### Evidence and limitations

[Lean algebraic core](../sims/MedialCubic115.lean) checks thirteen named declarations on Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound); the full finite-field Fourier/counting and asymptotic arguments are analytic. [Independent finite diagnostic](../sims/medial_independent_cubic115.py) enumerates projective bad directions via actual polynomial image sets, not the trace classification, and all projective hyperplanes in GF(9) and GF(27). Results respectively: 72 and 2106 bad directions; 820 and 20440 projective normals; 32 and 95 good normals; minimum positive bad intersection 4 and 69, maxima 24 and 234. Both the exact classification and uniform lower bound passed. This is diagnostic evidence, not the asymptotic proof.

The advance is relative to the repository's existing two-cubic AA construction: arbitrary independent cubic coefficients cannot enlarge its outer scale, all affine K-hyperplanes other than the original family are ruled out, and maximal affine additive spaces reduce to almost character-reversing permutations, exactly Frobenius twists without bad edges. General nonlinear maximum families, approximate Carlitz rigidity, larger auxiliary palettes, and other AA geometries remain open. No external novelty priority for the new companion asserted; independent mathematical review requested.
