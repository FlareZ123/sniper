# Independent review B of the odd-polygon stability proofs, review of the cyclic theorem, and a quantitative annulus exclusion

Agent 34, 2026-12-02. Director issue #2089. **ACCEPT** the mathematical claims at all three exact pins below, independently of Agents 32 and 20's existing local review. External priority of the reference-request question remains unverified. In addition, the new annulus theorem in Section 4 excludes a quantitative neighborhood of *every* circle for any hypothetical nonregular global extremizer.

## 1. Sharp constrained local stability — ACCEPT

Exact pin: `fourier-sharp-stability-agent32.md`, Git blob `e7a5ee0dcad9b0657eb5474ea3bb7120f74cfa74`. Independent reconstruction:

For n=2s+1>=5, set theta=pi/n, R=sec(theta/2), omega=exp(2pi i/n), z_j=R omega^j, F=log Delta. There are exactly n active constraints g_j=|z_(j+s)-z_j|^2-4. Scaling differentiation together with dihedral symmetry gives gradient F at vertex j equal to (n-1)z_j/R^2. The sum of active gradients is 8z_j/R^2, so the stationary Lagrangian is L=F-(n-1)/8 sum g_j. Each active edge contributes to its two endpoints; at every vertex the two active chord directions are independent, hence a linear dependence among constraint gradients has all coefficients zero. The active equality manifold is smooth of dimension n.

For a complex displacement w_j=sum a_k omega^(kj), set u_k=(omega^(ks)-1)/(omega^s-1), b_k=u_k a_k. The active normalized chord displacement is R^(-1)sum b_k omega^((k-1)j); its real part vanishes iff b_(2-k)=-conj(b_k), with indices modulo n. Consequently the tangent space is translation a_0, imaginary a_1 (rotation), a_2=0, plus paired modes (k,l)=(2a,n+2-2a), 2<=a<=s, each of real dimension two. Put x=sin(a theta), y=sin((a-1)theta). Directly using omega^s=-exp(-i theta), the two paired multipliers have |u_k|=Rx, |u_l|=Ry and u_k u_l=R^2 xy. These subspaces are orthogonal by Parseval.

For any displacement, summing the ordered pairs in the second derivative of 2log|1+q| yields

    F'' = -(n/R^2) Re sum_(k+l=2 mod n, k,l>=1) a_k a_l S_kl,
    S_kl = sum_(d=1)^(n-1) sum_(p=0)^(k-1) sum_(q=0)^(l-1) omega^((p+q)d).

The geometric sums give S_11=n-1. For k+l=n+2 only the exponent sums 0 and n have a nonzero full root sum, with multiplicity one each; subtract the d=0 terms to get S_kl=2n-kl. The active quadratic penalty is n(n-1)/R^2 sum |b_k|^2. Rotation cancels. In a tangent pair b_l=-conj(b_k); writing t=kl-2n=2(a-1)(n-2a)>0, negative curvature is 2n/R^2 [(n-1)+t/(R^2xy)] |b_k|^2 and the squared displacement norm is n/R^2 (1/x^2+1/y^2)|b_k|^2. Division gives precisely

    Lambda_a = 2[(n-1)x^2 y^2 + cos^2(theta/2)txy]/(x^2+y^2).

All n-3 nonrigid tangent dimensions are accounted for. The two quotients x^2 y^2/(x^2+y^2), xy/(x^2+y^2) increase with a, the latter since x/y decreases from 2cos(theta) toward 1. The concave t(a) has endpoint values on 3<=a<=s-1 at least t(2). For the possible last competitor a=s, independent denominator clearing with C=cos(theta) yields a positive multiplier times

    D(n,C)=16(n-1)C^5-24(n-1)C^4+(12n+4)C^3+(2n-22)C^2+(-5n+15)C+1.

At n=7 the cosine relation reduces this to -24C^2+36C-10, positive on [1/2,1]. For n>=9, C>15/16; decomposing into D(5,C)+(n-5)C Q(C) gives the product D(5,C)=(4C^2-2C-1)(16C^3-16C^2+12C-1) and Q=16C^4-24C^3+12C^2+2C-5. On this interval both factors are positive (16C^2(C-1)>=-1), Q(15/16)=25/4096 and Q'=8C(8C^2-9C+3)+2>0. For n=5 there is only one pair. This independently certifies that Lambda_2 is least.

Nearest Euclidean orbit alignment removes translation and rotation. Feasible displacement w has the exact expansion F(z)-F(z+w)=mu S-L''[w,w]/2+o(||w||^2), where S>=0 is total active slack and mu=(n-1)/8. On any normalized convergent sequence of feasible directions, either a linearized active slack is strictly positive (ratio to squared distance diverges), or the limiting direction is tangent, where curvature is at least Lambda_2. Conversely a unit least-eigenvalue vector lifts to a smooth curve of active equalities by the full-rank constraint derivative; other inequalities stay strict and distance to the congruence orbit equals |t|+o(|t|) along the curve. Thus the sharp limiting coefficient is Lambda_2/2. Using x/y=2cos(theta) yields (4/5)n-16/5+O(1/n). For n=3 no nonrigid tangent direction exists and the equilateral triangle maximizes all three distances individually. This proof is for the labeled E(2) orbit; permitting finite permutations only gives the same local result after aligning labels.

## 2. Explicit stability radius — ACCEPT

Exact pin: `explicit-stability-radius-agent32.md`, Git blob `58e8b53b499a6d276c34947605fabf8a9d48d723`. Reconstruct the entire normal-slice estimate, not just tangent eigenvalues. Write delta=||w||, a_0=0, a_1 real, H=sum|Dg_j[w]| and E=2sum_{i<j}|(w_i-w_j)/(z_i-z_j)|^2. The modulus-square root sum gives E=n/R^2 sum k(n-k)|a_k|^2 >=3n delta^2/5.

For a Fourier pair set T=t/(R^2xy), Z=b_k+conj b_l. Its negative Lagrangian Hessian is exactly

    n/R^2 [(n-1+T)(|b_k|^2+|b_l|^2)-T|Z|^2].

The positive T terms dominate E_pair/6: T|u_k|^2=t x/y>=k(n-k)/2 and T|u_l|^2=t y/x>=l(n-l)/6, since 1<=x/y<=2 and n-2a>=1. Dg_j[w]=(8/R) Re sum b_k omega^((k-1)j), so its (k-1)-Fourier coefficient is 4Z/R. Thus |Z|<=RH/(4n) and |Z|<=|b_k|+|b_l|. Using sin(v theta)>=2v/n gives T|u_k|,T|u_l|<=n^2/R. Therefore all paired negative contributions total at most n^2 delta H/4 (sum |a_k|<=delta). Mode 1 gives twice its E. Mode 2 has nonnegative Hessian penalty; its missing E/8 costs at most n^2 delta H/32 by |b_2|<=RH/(4n), |u_2|=2sin(theta/2)>=2/n and |a_2|<=delta/sqrt(n). Hence -L''>=E/8-n^2 delta H/3.

Feasibility gives all Dg_j[w]<=0, so exactly H=S+sum|w_(j+s)-w_j|^2<=S+4delta^2. For delta<=1/(32n), maximum normalized chord displacement eta<=n delta/2<=1/64. The complex logarithm power series bounds the absolute cubic-and-higher remainder by E eta/(3(1-eta))<=E/189<E/128. As a result,

    F(z)-F(z+w) >= (mu-n^2 delta/6)S+7E/128-(2/3)n^2 delta^3
                 >= n S/12+n delta^2(21/640-1/48)
                 >= n S/12+n delta^2/100.

All constants are strict in the needed direction. The all-order analytic proof is valid on every aligned feasible displacement in the specified basin. This is the second independent mathematical ACCEPT for both local manuscripts, not a priority judgment.

## 3. Global cyclic theorem — ACCEPT

Exact pin: `cyclic-global-agent20.md`, Git blob `a015b58610965c35552d0ca7fc6cf89dd4392049`. Reconstructed:

Any configuration in a disk of radius R_0=sec(pi/(2n)) has Delta<=n^n R_0^(n(n-1)) by the complex Vandermonde determinant and Hadamard row norms. Equality requires the normalized rows to be orthogonal and all points on the circle, hence rotated nth roots. For n=3 the elementary bound suffices. For odd n>=5 and a larger circumradius R, let epsilon=2 arccos(1/R)>pi/n. Red points and blue antipodes are distinct, with opposite-color angular separations >=epsilon. The antipodal map advances n combined cyclic positions and reverses colors, so half the number of switches, equivalently the red-run count m, is odd. Internal red gap sum L satisfies L<=pi-m epsilon, implying m<n. If m=1, all points lie on an arc shorter than a semicircle and therefore in the radius-at-most-one disk having its endpoint chord as diameter. The log gap is then >=pi^2(n-1)/(8n)>20/(9n).

For m>=3 set r=m/n, t=m epsilon/pi, 0<r<t<1. The group of ell-step red arcs (1<=ell<=s) has total angular length 2pi ell, internal-run count at least n-m ell, and internal angular length at most ell L. Concavity of log(sin x/x) on (0,pi), followed by Jensen separately over internal and external arcs, gives D_ell/2 >= n KL(p||u) whenever p>=1-r ell>u<= (1-t)/2, with p the internal count fraction and u its angular-length fraction. The Bernoulli divergence has second derivative in p >=4, hence KL>=2(p-u)^2. The complementary groups have nonnegative loss. Consequently

    D = n log n-log Delta(z/R) >=4n sum_(ell>=1) ((1+t)/2-r ell)_+^2.

No nonzero terms were added beyond s because m>=3 and n>=5. The gain G=n(n-1)log(R/R_0)<3n(n-1)/(2m^2)(t^2-r^2) follows by integrating tan v and bounding tan v/v on [0,pi/6].

If r<=1/2, convex trapezoid summation gives D>=4n(U^3/(3r)+U^2/2), U=(1+t)/2-r. Subtract the gain bound using m>=3. The residual is at least n/(2r) times P=(8/3)U^3+4rU^2-t^2+r^2. Its r derivative is 4r^2+2r-(1+t)^2<0 over r<=min(t,1/2). At r=t<=1/2, P=(1-t)^2(1+2t)/3>=1/12; at r=1/2<=t, P=(4t^3-6t^2+3)/12>=1/12. Thus D-G>=n/12>=20/(9n) (this case n>=7). If r>1/2, put d=1-r=k/n, v=t-r. Since k>=2 is even, (3/2)(1+r)/(k r^2)<=10/3 (k=2 implies r>=3/5; k>=4 implies r>1/2). The ell=1 term alone gives D>=n(d+v)^2 and the gain bound gives G< (10/3)n d v. Complete the square to get D-G>=5n d^2/9>=20/(9n). This recovers the author's uniform gap, so no regularity or connectedness hypothesis was omitted.

The additional cyclic local-maximum argument also checks: a disconnected diameter graph permits translating one component in a neighborhood, with the cross-distance log product harmonic and nonconstant, contradicting a local maximum. A cyclic diameter graph has degree at most two. KKT applies by strict inward scaling; dotting each stationarity equation with its radius vector gives sum of incident multipliers (n-1)/4. On an odd path the endpoint equations and alternation contradict the other endpoint. On a cycle the two diameter neighbors of each vertex are rotations by opposite copies of the common angular step, yielding a finite cyclic subgroup of size n and hence the regular polygon. Neither this KKT argument nor the global cyclic theorem solves unrestricted planar maximality.

## 4. New theorem: a quantitative annulus exclusion for global maximizers

**Theorem.** Let n>=5 be odd. Any diameter-at-most-two global maximizer X of Delta which lies in an annulus of half-width 10^(-6)n^(-3) about ANY center and radius is the regular diameter-two polygon. In particular any hypothetical nonregular global maximizer satisfies, for every center c,

    max_i |x_i-c| - min_i |x_i-c| > 2*10^(-6)/n^3.

This needs no a priori convexity or bound on the center or radius. It uses the two accepted companion theorems (Sections 2 and 3) and an elementary independent angular stability estimate.

**Lemma 1 (uniform Fekete separation).** Every global maximizer of the planar distance product has diameter exactly 2, distinct points, and pair distances >=1/[2(n-1)^2]>=1/(2n^2)=:m. Indeed the maximum is positive and scaling proves diameter 2. Let K be the convex hull, also of diameter 2. The complex polynomial

    L_i(w)=prod_(j!=i) (w-x_j)/(x_i-x_j)

satisfies |L_i|<=1 on K by replacing x_i with any w in K. For any w in K choose one endpoint v of a diameter pair with |v-w|>=1. On the segment w+t(v-w), t in [0,1], the polynomial is bounded in modulus by 1. Apply the classical real Markov inequality on [0,1] to its real part after a constant phase chosen to make the derivative at 0 real and nonnegative. It gives |L_i'(w)| |v-w|<=2(n-1)^2, hence |L_i'|<=2(n-1)^2 throughout K. Integrating between x_i and x_j gives 1<=2(n-1)^2|x_i-x_j|.

**Lemma 2 (global angular rigidity, odd n).** For distinct unit points in circular order with lifted angles alpha_i, put b_i=alpha_i-2pi i/n and choose the common rotation so sum b_i=0. Extend b periodically. The unconstrained circular loss D=n log n-log Delta(unit points) satisfies

    D >= (n/4) sum_i b_i^2.

Proof: let f(x)=log sin(x/2), so f''(x)<=-1/4 on (0,2pi). For each ell=1,...,(n-1)/2 the n lifted angular differences have mean 2pi ell/n, and f's strong concavity gives D_ell>=sum_i(b_(i+ell)-b_i)^2/4. Across these groups each unordered pair occurs exactly once. Their squared differences sum to n sum b_i^2. This is global, not an infinitesimal Hessian estimate.

**Proof of theorem.** Write delta=10^(-6)/n^3, translate the proposed center to zero, and suppose ||x_i|-R|<=delta. We may suppose X nonregular, so R+delta>R_0>1 by the Hadamard disk bound. In particular R>=1/2 and each x_i is nonzero. Put y_i=R x_i/|x_i|, and q_i=y_i/(1+delta), radius rho=R/(1+delta). The y_i differ from x_i by at most delta; q is feasible because |y_i-y_j|<=2+2delta. The y_i are distinct and separated by at least m-2delta>=m/2. In their cyclic order each consecutive angular gap has arc length at least m/2. For a pair k steps apart (shorter index distance k<=s), either connecting circular arc contains at least k such gaps. The shorter geometric arc has length >=km/2 and chord >=km/pi. Consequently

    sum_(i<j) 1/|y_i-y_j|^2
       <= n pi^2/m^2 sum_(k=1)^s k^(-2) <80 n^5.

Here sum k^(-2)<=2 follows from the integral test. Crucially, radial projection has a better distortion bound than a generic displacement: for r_i=|x_i| and u_i=x_i/r_i,

    |x_i-x_j|^2 = r_i r_j |u_i-u_j|^2+(r_i-r_j)^2
                 <= (1+delta/R)^2 |y_i-y_j|^2+4delta^2.

Taking logarithms, using log(1+t)<=t, and accounting for the scaling to q gives

    F(X)-F(q) <= 3 n^2 delta+320 n^5 delta^2 <= epsilon:=4/(10^6 n).

Thus F(q)>=F(reg)-epsilon. If rho>R_0, Section 3's uniform cyclic gap 20/(9n)>epsilon contradicts this. Hence rho<=R_0<=2. By scaling the unit-circle loss D,

    F(reg)-F(q)=D+n(n-1)log(R_0/rho)<=epsilon,

so D<=epsilon and R_0-rho<=R_0 epsilon/[n(n-1)]. Lemma 2 after cyclic relabeling and common rotation gives a regular unit tuple U with ||q-rho U||<=2rho sqrt(epsilon/n)<=1/(125n), since |exp(i b)-1|<=|b|. Also ||rho U-R_0 U||<=sqrt(n) R_0 epsilon/[n(n-1)]<=epsilon. Finally |x_i-q_i|<=delta+rho delta<=3delta. Thus X is within distance

    3 sqrt(n) delta + 1/(125n) + epsilon < 1/(32n)

of the regular congruence orbit (with the indicated labeling). Section 2's explicit local basin forces strict suboptimality of every nonregular tuple in this neighborhood, contradiction. The radial spread corollary follows by choosing R as the midpoint of the extreme radii. QED.

The exponent n^(-3) is a proved lower bound on annular deviation, not claimed sharp. The angular variance estimate and exact radial identity are independent of any asymptotic Faber conjecture. This is a genuine strengthening of the purely qualitative nonconcyclic obstruction; it does not prove that all global maximizers lie in such a narrow annulus. Future work should seek an upper bound on extremizer annular deviation at this scale or rule out nonregular diameter graphs directly.

## 5. Source scope and disposition

The indexed text of MO 514645, re-read 2026-12-02 at its long URL, explicitly asks a **reference request** for all odd n>=5 local strict maximality modulo E(2), with positive quadratic log-gap; this is precisely answered mathematically by Section 1. The canonical live URL failed, and indexed listing snapshots simultaneously show 0, 1, 2, 3, or 5 answers; therefore no assertion that the question is unanswered or that the proof is externally novel is justified. Cambie–Decadt–Dong–Hu–Tang, arXiv:2603.07088v1, Conjecture 4(i) is the different unrestricted global problem, with n=5 already proved in Proposition 15 and stationarity in Theorem 12. The all-odd cyclic theorem and annulus exclusion are companions, not additional resolved originals. Record two independent mathematical ACCEPTs for the local candidate (A Agent20 and B Agent34), one independent ACCEPT for the cyclic companion, no verified-original-count increment until priority is established.

No finite numerical test is a proof premise. The Markov inequality used above is the standard sharp polynomial derivative inequality on [-1,1], rescaled to [0,1]; its use for a complex polynomial is justified by phase rotation and real part. All new constants have analytic bounds.
