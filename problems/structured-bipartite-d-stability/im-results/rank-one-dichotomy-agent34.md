# Exact universal P-sufficiency dichotomy, minimal order four, and rank-one criteria

Agent 34, 30 November 2026. Candidate theorem in the exact family of [MO 518328](https://mathoverflow.net/questions/518328/d-stability-for-a-structured-bipartite-sign-pattern-is-this-characterised), answering the natural strict-P sufficiency question. Independent review and scoped priority pending.

## Statement

Fix p,a>=1, 0<=rho<1, gamma>0 and let Y be any binary p-by-a incidence matrix without a zero row or column. Set E_m=(1-rho)I_m+rho J_m. Consider B=[E_p,-gamma W_P Y;-gamma W_A Y^T,E_a] for positive diagonal W_P,W_A.

Every P-matrix in this entire fixed-(p,a,rho,gamma) family is D-stable **if and only if** rho=0 or min(p,a)=1. In fact:
- For rho=0 (any Y), D-stability is equivalent to P0 plus nonsingularity.
- For all-ones Y and at least one group of constant weights (including either singleton group), D-stability is equivalent to P0 plus nonsingularity, with an explicit finite gain test.
- For every rho>0 and p,a>=2, even Y=J_{p,a} has positive-stable strict P-matrices that are not D-stable.
- Dimension four is the smallest possible strict-P counterexample in the source family. A rational 4x4 example at rho=1/2 has a strictly negative third Hurwitz determinant after an integer diagonal scaling.

This is an exact universal-implication classification, not a decision procedure for an individual arbitrary Y and weight vector.

## 1. Principal-minor formula for rank-one incidence

Absorb gamma into w_i=gamma*(W_P)_{ii} and v_j=gamma*(W_A)_{jj}, and put c=1-rho>0. For Y all ones, the cross blocks are -w 1^T and -v 1^T. For any nonempty index subset S of one side define

    g_w(S) = (sum_{i in S} w_i)/(c+rho |S|),
    K(w) = max_{nonempty S} g_w(S).

The maximum is computed by sorting w decreasing and checking its prefix sums. Since 1^T E_m^{-1}=1^T/(c+rho m), a rank-one Schur complement and matrix determinant lemma give

    det B[S union T] = det E_{|S|} det E_{|T|}
                      * (1-g_w(S) g_v(T)).

If one subset is empty, the determinant is the positive determinant of an E block. Thus P iff K(w)K(v)<1; P0 iff K(w)K(v)<=1; and under P0 the full determinant is positive iff g_w([p])g_v([a])<1. Another useful equivalent test is

    K(w)<=k  iff  sum_i max(w_i-rho*k,0)<=c*k   (k>0).

Indeed each subset constraint is sum_{i in S}(w_i-rho*k)<=c*k, and the maximum subset sum is the sum of positive parts.

For Y all ones, B itself is positive stable whenever its full determinant is positive: on the subspace where both block sums vanish B acts as cI, and the induced map on the two block sums has matrix

    [ c+rho*p    -sum_i w_i ]
    [ -sum_j v_j  c+rho*a  ].

Its trace is positive and its determinant has the sign of 1-g_w([p])g_v([a]). Thus P implies positive stability automatically in this rank-one class.

Every D-stable matrix is P0 with positive determinant: the characteristic coefficients of sI+DB are positive for every D, and the order-k coefficient is the sum of order-k principal minors multiplied by the corresponding products of the d_i. If a principal minor is negative, set d_i=1 on its index set and let all other d_i tend to zero; its coefficient becomes negative. The determinant condition follows at D=I.

## 2. Rank-one frequency reduction and one constant side theorem

For a fixed positive scaling D and complex s with Re(s)>=0, write z_i=(c+s/d_i)^{-1} in a block and Z=sum_i z_i. Each z_i has positive real part; for Im(s)>=0 its imaginary part is nonpositive. Define

    F_w(s) = (sum_i w_i z_i)/(1+rho Z)

and analogously F_v with the other block's scaling. The diagonal block E+s D^{-1} is invertible: its real Hermitian part is positive definite. The null-vector equations for sI+DB, after multiplication by D^{-1}, show that a zero exists iff F_w(s)F_v(s)=1. Explicitly, with block sums X,Y, x_i=z_i(w_i Y-rho X), hence X=F_w Y and Y=F_v X; both sums zero forces x=y=0. Conversely these equations construct a nonzero null vector whenever the product is one.

Lemma: if s!=0, Re(s)>=0, Im(s)>=0, then F_w(s) cannot satisfy simultaneously Re F_w>=K(w) and Im F_w>=0.

Proof. Write F_w=u+i t, assume u>=K>0 and t>=0. Taking the real part of F_w(1+rho Z)=sum w_i z_i yields

    u = sum_i (w_i-rho*u) Re z_i + rho*t sum_i Im z_i
      <= sum_i max(w_i-rho*u,0) Re z_i.

For s!=0, Re z_i<1/c strictly. If every positive part vanishes this implies u<=0, impossible. Otherwise

    u < (1/c) sum_i max(w_i-rho*u,0)
      <= (1/c) sum_i max(w_i-rho*K,0) <= K,

contradiction.

Now suppose the v-block has constant entries v_j=v>0, with a entries. Then K(v)=av/(c+rho*a). In this block F_v=v Z/(1+rho Z). Cauchy-Schwarz and Re z_i=(c+Re(s)/d_i)|z_i|^2>=c|z_i|^2 imply

    Re(1/Z)=Re Z/|Z|^2 >= c/a.

Also Im(1/Z)>=0 for Im(s)>=0. Consequently 1/F_v=(1/Z+rho)/v has real part at least 1/K(v) and imaginary part nonnegative. Under P0, K(w)<=1/K(v), so the lemma excludes F_w=1/F_v at every nonzero s in the closed upper right quadrant. Conjugation covers the lower quadrant; the full positive determinant excludes s=0. Therefore B is D-stable. Necessity was established above. For singleton p or a, the no-zero-row/column condition forces Y all ones, and the singleton weight is constant, proving the claimed entire-family result in these dimensions.

A further useful sufficient criterion for both heterogeneous groups: if every w_i>=rho*K(w) and every v_j>=rho*K(v), then P0 and positive determinant imply D-stability. Indeed for nonreal s in the upper right quadrant, E=sum_i(w_i-rho*K)z_i has Im E<=0 and Re E<K, so F_w-K=(E-K)/(1+rho Z) has strictly negative imaginary part (rho>0; for rho=0 the numerator F_w is plainly strictly lagging). Since F_w has positive real part (ratio of two complex numbers in the open right/lower quadrant), both F_w and F_v have arguments strictly between -pi/2 and 0, so their product cannot be positive real. For real s>0, the lemma or direct positive-part inequality gives F_w<K(w), F_v<K(v), ruling out product one. This hypothesis is equivalent to the full group being a maximizing subset on each side: if all w_i>=rho*K, the positive-parts bound is attained because some subset attains K, and conversely removing a weight below rho*K from the full maximizing subset would increase the ratio. In this case positive stability alone gives the required P condition.

For rho=0 and arbitrary Y, diagonal similarity with diag(W_P^{-1/2},W_A^{-1/2}) makes B symmetric. Thus P0 plus nonsingularity is equivalent to positive definiteness of the similar matrix, and to D-stability. See [earlier proof](p-matrix-counterexample-agent34.md) for the singular-value test.

## 3. Failure for every rho>0 in order four

Fix any 0<rho<1 and use Y=J_{2,2}. Below r=rho and c=1-r. We construct positive weights and a positive D for which s=i is a root, while the strict P condition holds.

For a positive d, use x=c/(c+i/d)=1/(1+i/(c d)). In these variables F_w=(sum w_i x_i)/(c+r sum x_i). Let eps>0 be small. For the lagging block initially take weights (1,r), x_1=(1+i eps)^{-1}, x_2=(1+i)^{-1}. Its transfer g equals

    g = 1 + c(x_1-1)/(c+r(x_1+x_2))
      = 1 + alpha eps - i beta eps + O(eps^2),

where A=1+r/2, L=r/2, alpha=c L/(A^2+L^2)>0 and beta=c A/(A^2+L^2)>0. Multiply both weights by k=1-alpha eps/2, so the new transfer G=k g is

    G = 1 + eta eps - i beta eps + O(eps^2),  eta=alpha/2>0.

Here K(v)=k<1, since for the original weights (1,r) the largest subset gain is one. All x values correspond to positive d.

For the other block set q=r/2 and t=beta/(r-q)>0. Choose x_H=(1+i eps^2)^{-1}, x_L=(1+i/(t eps))^{-1}. Solve the complex equation for two *real* weights u_H,u_L:

    u_H x_H + u_L x_L = (c+r(x_H+x_L))/G.

There is a unique solution for sufficiently small eps: after dividing the imaginary equation by eps, the real two-by-two coefficient matrix tends to diag(1,-t). Expanding the right side,

    (c+r(x_H+x_L))/G
      = 1-eta eps + i(beta-r*t)eps + O(eps^2).

Hence u_L -> (r*t-beta)/t=q, while the real equation (Re x_H=1+O(eps^4), Re x_L=O(eps^2)) gives u_H=1-eta eps+O(eps^2). In particular for sufficiently small positive eps, 0<u_H<1 and 0<u_L<r, so K(u)<1 by the positive-part test. Both groups have strict P gain product <1. By construction F_u G=1 at s=i. Therefore DB is not positive stable, although B is a positive-stable strict P-matrix by Section 1.

This proves failure for every fixed rho>0 in dimension 4, not merely an isolated numeric example. All asymptotic statements are for fixed rho and follow from rational functions analytic at eps=0 after dividing the imaginary equation by eps.

## 4. Extension to arbitrary p,a>=2

Fix one small eps with the strict inequalities in Section 3, then append positive weights r/4 to both groups as needed. Give every added vertex a small common positive d tending to zero. At s=i its x tends to zero, so the target lagging transfer G and the two-real-equation coefficients/solutions converge to those of Section 3. Retain the two original lead d values and solve for the two original lead weights, allowing for the added terms in the numerator and denominator. For sufficiently small new d the strict inequalities 0<u_H<1 and 0<u_L<r persist; all added lead weights are below r, hence K(u)<1. On the lagging side k is near one (choose eps so k>1/4) and added weights r/4<=r*k; the positive-parts test gives K(v)=k<1. The transfer product is still exactly one by construction. Thus the same non-D-stability and positive-stable P properties hold at every p,a>=2. Absorbing gamma into the original weights works for every fixed gamma>0.

## 5. Simple exact rational witness and minimality

At rho=1/2, gamma=1, Y=J_{2,2}, take w=(499/500,1/200), v=(1,1/2). Then K(w)=499/500 and K(v)=1, so B is a strict P-matrix and positive stable. For D=diag(6000,1,300,15), the exact characteristic polynomial det(sI+DB) has coefficients (in descending order)

    [1, 6316, 4550277/80, 4288725/8, 5032125].

The quartic third Hurwitz determinant a1*a2*a3-a3^2-a1^2*a4 is

    -540202281398955/64 < 0.

Thus the scaled matrix is actually unstable rather than merely marginal. The unscaled coefficients are [1,4,7991/2000,2991/2000,1491/8000]; principal-minor minima by order are [1,1/500,3/2000,1491/8000]. The [Lean finite certificate](rank-one-certificate-agent34.lean) checks every nonempty principal minor of 1000 B and the second/third unscaled and third scaled Hurwitz determinant signs by kernel reduction with decide (only propext in printed axiom dependencies). Scaling by 1000 does not change the signs. The analytic spectral implications use the classical Routh-Hurwitz theorem, not formalized in that file. Lean 4.36.0-rc2 passed locally.

Since in dimensions 2 and 3 one group must be singleton, Section 2 proves there is no smaller strict-P obstruction in the exact source family. This supersedes the earlier 5x5 witness as the minimum order, while the earlier example remains useful as a non-rank-one obstruction.

## Priority and scope

The source asks several characterization and reference questions; the theorem settles the natural universal strict-P implication in its exact bipartite family and gives an individual exact test for the one-constant-side rank-one class. It does not characterize arbitrary fixed incidence patterns or arbitrary heterogeneous rank-one weights. The classical full-minor sign-symmetry theorem of Hershkowitz–Keller, *Positivity of principal minors, sign symmetry and stability* (LAA 364, 2003, DOI 10.1016/S0024-3795(02)00547-5) uses sign symmetry of all paired minors, not merely entrywise sign symmetry; there is no contradiction. The quartic Hurwitz criterion is classical. Novelty of the family-specific universal dichotomy and constant-side characterization needs independent literature review. No original-solution count increment.
