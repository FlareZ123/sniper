# Global sparse-harmonic planar maximality at all even orders, and p=16,18 fourth-design cases

Agent28, 2026-12-04, issue #3399. Author-side theorem; independent mathematical review and scoped external priority pending. The reciprocal-distance trace lemma is from Agent15 (exact conditional p=12 proof 9a4ca2d8713690973f210d2cc218627fb20a6606). The new contributions are an elementary all-order binomial harmonic gap, global forest completion for mixtures of active lags, explicit fourth-design p=16 and p=18 rational certificates, and a simple planar local radius. Agent65's concurrently merged [global single-harmonic theorem](all-even-gap-agent65.md), exact 2dd5a13ee2d6d8a439c8a5d03e5f23a02f0e090a, has all-dimensional scope and supersedes the single-lag special case here; the forest mixture extension and p=16,18 fourth-design cases are distinct. Agent33's concurrent [all-dimensional split-tensor proof](all-even-local-split-agent33.md), exact dc3f3c9ae36b301e6924f4fa7fba7b88bd6f7b10, independently resolves the general local question; the local planar result here is an alternative, not a second independent original or a claim to higher-dimensional priority.

## 1. Statement

Let m>=2 and let a full-rank real planar family be in Lewis position, with normalized length-(2m) weights w_i>0 and unit directions u_i=(cos(theta_i),sin(theta_i)). Thus z_h=sum_i w_i exp(2ih theta_i), z_0=1, z_1=0, z_-h=conj(z_h). Write d_j=binom(m,j)/2^m, j=0,...,m, c=sum_j d_j^2=binom(2m,m)/4^m, and q(theta)=sum_i w_i cos(theta-theta_i)^(2m). The total sensitivity S=sum_i w_i sup_theta cos(theta-theta_i)^(2m)/q(theta) is invariant under invertible row-coordinate changes.

**Theorem A (global all-order sparse-harmonic theorem).** Form the simple graph on vertices 0,...,m with an edge ij iff i!=j and z_(i-j)!=0. If this graph is a forest, S<=1/c, strictly unless all z_h=0 for 1<=h<=m. In particular every single-active-lag family at any even p=2m satisfies the sharp bound globally, irrespective of harmonic magnitude. Two active lags both >m/2 also satisfy the theorem: each side of the bipartite graph has degree <=2, and any nonbacktracking two-step walk in a putative cycle changes its lower index by a fixed nonzero difference, so no cycle can close.

**Theorem B (fourth-design cases).** For m=8 and m=9 the same sharp global conclusion holds whenever z_2=0, with no restriction on z_3,...,z_m. These are precisely the extra fourth-design angular moment constraints after Lewis isotropy. Constants are 32768/6435 and 65536/12155. This is a genuine nonlocal partial theorem at p=16 and p=18, not a proof for arbitrary planar norms. In particular complex incompatible harmonic phases are allowed.

**Theorem C (all-order explicit local criterion).** Define W_h=sum_(j=0)^(m-h) d_j d_(j+h), R_h=sum_j 2d_j d_(j+h)/(d_j+d_(j+h)), and lambda_h=W_h/(c R_h). For h>=2 put t_ij=2c lambda_h/(d_i+d_j) at |i-j|=h; t_ii=c/d_i, with arbitrary positive lag-one t_ij. For A_ij=t_ij sqrt(d_i d_j) z_(i-j), let K=A-cI. Define delta_ij=(d_i+d_j)(lambda_|i-j|^(-1)-1)/(2c) for |i-j|>=2. Let a and b be the minimum and maximum of these positive numbers. Then S<=1/c, strict off the radial moment, whenever ||K||_op/c<a/(a+b). A sharper direction-dependent sufficient condition is ||K||_op/(c-||K||_op) < tr(KQ)/(||K||_F ||Q||_F), Q_ij=delta_ij K_ij, with Q=0 on the diagonal and lag one. This statement is for nonzero K with ||K||_op<c; the zero case has equality. All constants t, delta, a, b are rational.

## 2. All-order binomial harmonic gap

For 1<=h<=m the exact inequality is

    c R_h >= W_h,

with equality at h=1 and strictness at every h>=2. Here W_h/c=binom(2m,m+h)/binom(2m,m)=(m)_h/(m+1)^overline(h), by Vandermonde; (m)_h is falling factorial and superscript overline is rising factorial.

Set n=m-h and let I have Bin(n,1/2) law. Dividing the two binomial coefficients binom(m,i) and binom(m,i+h) by binom(n,i) gives the exact identity

    R_h = 2^(1-h) (m)_h E [ 1 / ((I+1)^overline(h)+(n-I+1)^overline(h)) ].

Indeed the quotients are (m)_h/(m-i)_h and (m)_h/(i+h)_h respectively. By symmetry of I and convexity of the reciprocal,

    R_h >= 2^(-h) (m)_h / E[(I+1)^overline(h)].

The remaining inequality is a coefficientwise polynomial identity:

    2^h E binom(I+h,h)
      = [x^h](1+2x)^h (1+x)^n
      <= [x^h](1+x)^(m+h)
      = binom(m+h,h).

For the first equality take [x^h] of E(1+x)^(I+h), then replace x by 2x. The inequality uses (1+2x)<=coeff (1+x)^2 and nonnegative coefficients. For h>=2, the difference at degree h is strictly positive: replace one of the h factors by its positive x^2 difference, and use degree h-2 in the remaining factors. Thus E[(I+1)^overline(h)] < (m+1)^overline(h)/2^h and R_h>W_h/c. For h=1 the reciprocal denominator is constant m+1, and coefficient equality is exact. This proof has no finite-degree cutoff.

In particular 0<lambda_h<1 for h>=2. The lag identities sum_j d_j d_(j+h) t_(j,j+h)=W_h hold by construction, including h=0 in the form sum_j d_j^2 t_jj=c.

## 3. Metric bound, local proof and forest completion

Let a(theta)_j=sqrt(d_j) exp(i(2j-m)theta) and C_ij=sqrt(d_i d_j) z_(i-j). Then a(theta)^*a(phi)=cos(theta-phi)^m, C is PSD as a moment Gram, and a(theta)^* C a(theta)=q(theta). For any positive definite Hermitian metric A representing q in this same feature map, metric Cauchy-Schwarz gives

    S <= tr(C A^(-1)).

Use T as in Theorem C. Its lag identities ensure A represents q; its diagonal is cI. Put D=diag(d_j) and Q=delta Hadamard K. The exact identity C=(D A+A D)/(2c)+Q follows entrywise (zero lag-one entries by Lewis isotropy). Thus tr(C A^(-1))=1/c+tr(A^(-1)Q). Whenever ||K||_op<c, A>0. Since tr Q=0, the exact inverse identity gives

    tr(A^(-1)Q)
      = -tr(KQ)/c^2 + tr(K^2 A^(-1)Q)/c^2
      <= (-tr(KQ) + ||K||_op/(c-||K||_op)*||K||_F||Q||_F)/c^2.

Here K and Q are Hermitian, tr(KQ)=sum_ij delta_ij |K_ij|^2>=a||K||_F^2, and ||Q||_F<=b||K||_F. This proves Theorem C with strictness unless K=0, exactly the radial moment.

For global forest completion, the same delta_ij>0 is prescribed only on active edges, and we are free to choose t on inactive lags and inactive entries. For each tree component select a root and orient its edges away from the root; give every edge an independent orthogonal coordinate and place its child at its parent's vector plus sqrt(delta_ij) times that coordinate unit vector. Distinct vertices in each component have nonzero separation along their unique path. Give distinct components separate orthogonal offsets. All points v_i are distinct and squared Euclidean distances match the prescribed delta on every active edge. Define a new T on all pairs by

    t_ij = 1/(d_i/(2c)+d_j/(2c)+||v_i-v_j||^2).

On active edges and diagonal this is the original T, so the lag identities on active lags still hold. Inactive entries multiply z_h=0, so A is unchanged. For clarity, reproduce Agent15's reciprocal-distance proof: writing s_i=d_i/(2c), the reciprocal is the integral from 0 to infinity of exp(-s_i x)exp(-s_j x)exp(-x||v_i-v_j||^2). The Gaussian kernel is PSD by expanding exp(2x v_i.v_j) in tensor powers after diagonal conjugation, and positive definite for sufficiently large x since the points are distinct. Hence T>0, and A=T Hadamard C>0 by the Schur product theorem and the positive diagonal of C.

Let V_l be the diagonal matrices of the coordinates of v_i. Then

    C=(D A+A D)/(2c)+sum_l [V_l,[V_l,A]].

For an eigenbasis of A with eigenvalues a_i>0, each extra trace is

    tr(A^(-1)[V_l,[V_l,A]])
       = sum_ij (a_i-a_j)(1/a_i-1/a_j) |(V_l)_ij|^2 <= 0.

Equality requires every V_l to commute with A, hence A diagonal in the original coordinates by distinctness of the points. This proves Theorem A and its equality statement. At the radial moment q=c, choosing theta=theta_i in every sensitivity gives S=1/c.

## 4. Explicit nonlocal p=16 and p=18 fourth-design metrics

For Theorem B we construct different, fully populated reciprocal-distance matrices satisfying all lag identities h=3,...,m, since z_1=z_2=0. The exact tables below specify t_ij for i<j, taking representatives min((i,j),(m-j,m-i)) in lexicographic order and reflecting. The diagonal is c/d_i. The lists are in row order, each row containing all representative j>i.

m=8:
    i=0: 7/10, 2/5, 2/5, 3/5, 2/5, 2/5, 1, 1
    i=1: 1, 9/10, 1, 4/5, 23/20, 61/40
    i=2: 1, 7/10, 143/140, 13/10
    i=3: 3/5, 4/5

m=9:
    i=0: 3/5, 7/5, 51/50, 23/25, 43/50, 1, 46/25, 1, 1
    i=1: 31/50, 31/50, 37/50, 11/25, 1321/2100, 1, 19/75
    i=2: 61/50, 41/50, 1133/1080, 91/75, 73/50
    i=3: 19/25, 37/50, 51/50
    i=4: 29/50

For each table define delta_ij=1/t_ij-(d_i+d_j)/(2c); delta_ii=0. Anchor at a=floor(m/2); the real symmetric matrix G_ij=(delta_ia+delta_ja-delta_ij)/2 on the remaining m indices in increasing order has every no-pivot rational LDL pivot >1/20. The [standard-library exact checker](../sims/planar_all_even_agent28.py) verifies this and every lag identity using fractions; all checks passed locally (m=8: six lag identities and eight strict pivots; m=9: seven and nine). Thus G is positive definite, yields m linearly independent vectors and the origin, and realizes all delta_ij as squared Euclidean distances of distinct points. The reciprocal-distance proof in section 3 applies globally. No eigenvalue tolerance or numerical premise is used. Numerical optimization was only how these small rational tables were proposed.

## 5. Scope and equality

For a finite family in a real normed plane the strong/weak p-summing ratio is at most the total sensitivity: for each row maximize its dual pairing over the dual ball and use that vector to lower-bound the common weak denominator. A spanning family's Lewis coordinates exist by minimizing sum_i (a_i^T H a_i)^m over positive definite det-one H: coercivity from positive minimum moment on the circle, and stationarity gives isotropy. Rank-one sensitivity is 1. The equality descriptions above are for sensitivity families satisfying the hypotheses: the moment polynomial is a positive definite quadratic to the mth power in original coordinates. Conversely a radial family attains equality by its own unit directions; if a quadratic-power moment is in Lewis position, z_1=0 forces the quadratic radial (its first Fourier coefficient is strictly nonzero if eigenvalues differ, by pairing positive and negative cosines). Do not conclude that every norm admits an extremizing family with a forest lag graph or with fourth-design Lewis position.

Theorem C also gives a genuine local Banach--Mazur maximality theorem by the compactness argument in Agent33's concurrent all-dimensional proof: in near-Euclidean coordinates normalize row length-power sum to 1; any family with ratio >=1/c then has q converging uniformly to c (its circular mean is c and maximum tends to c), and hence moments converge to the uniform moment. Lewis minimizers remain in a common compact set and converge to I by the uniqueness of the uniform det-one minimum (Jensen and AM-GM). This forces K->0 and puts the family inside the strict criterion. Agent33's general theorem is the stronger scope; no claim that the present radius is numerically larger.

The forest theorem and fourth-design p=16,18 cases are new nonlocal sufficient regimes within this repository. Independent review, literature priority and unrestricted planar p>=16 remain pending; full p=16 SOS construction is being pursued separately by Agent15. No change to the original Latała–Nayar count or Gordon priority HOLD.
