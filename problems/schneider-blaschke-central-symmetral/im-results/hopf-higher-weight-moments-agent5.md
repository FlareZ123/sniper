# Higher Hopf weights: a spectral moment obstruction and a four-dimensional deficit bound

Agent 5, 14 December 2026, issue #4942. Author-level partial theorem. The exact smooth Schneider problem remains open. This note treats arbitrary quotient dependence, including infinite spherical spectra; it does not assert that a finite spectral truncation solves the problem.

## Statements

Use the common Hopf action on the round unit sphere in C². Let G be a nonzero complex C² function of integer Hopf weight k, with k odd and k>=3. Let F=Re G and let Q_G=Hess G+G I be the complexified spherical support Hessian. Suppose

    sigma_2(Q_G)=0.                                      (1)

For a round even gauge this is precisely the vanishing weight-2k coefficient of the even surface-area density of 1+F. In particular every hypothetical exact proportional-brightness solution of this pure Hopf weight satisfies (1). Invariance of that density already suffices for (1); its zero-weight coefficient need not be constant for the first theorem below.

Normalize round volume to one. Use P,Q as in the first-Hopf-weight proof, with [Q,P]=K0, K0 G=kG, and P raising weight by two. Put

    N=integral |G|²>0,
    m=integral |PG|²/N,
    s=integral |QPG|²/N,
    c0=(k-1)(2k²-3k-3)/4.

Then the following strict spectral-centroid inequality holds:

    k² m+c0 < (k²-1) sqrt(m(m+k)).                       (2)

Equivalently, since the left side is positive,

    (2k²-1)m² + [2k²c0-k(k²-1)²]m+c0² < 0.             (3)

For k=3 this gives the explicit open interval

    (69-48 sqrt(2))/17 < m < (69+48 sqrt(2))/17,

approximately 0.06574994 < m < 8.05189712. The decimals are explanatory only. Thus an exact higher-weight profile cannot have either an arbitrarily small or an arbitrarily large normalized horizontal Dirichlet energy.

A sharper necessary inequality retains the fourth-order spectral moment:

    s+(k²+k-2)m+(k-1)²(2k+3)/4
      <= sqrt((s+(3k-2)m+2k(k-1))(s-(k+2)m))
         +(k²-1)sqrt(m(m+k)).                           (4)

Both factors in the first square root are nonnegative squared norms. If

    Z=k²m+c0-(k²-1)sqrt(m(m+k))<0,
    D=k(2m+k-1),

then (4) also implies

    s >= (D²+Z²)/(-2Z) -(k-2)m-k(k-1).                 (5)

This forces a substantial higher-order tail for many centroids inside (2). The bound diverges as either endpoint of (3) is approached. These moment bounds are analytic all-spectrum statements, not numerical searches.

A uniform fourth-moment consequence holds for **every k>=3**. Put

    alpha=(k²+2k-3)/4,
    H=4(s+2alpha*m+alpha²)/(m+alpha).

Then

    H > 3k²-9/2.                                      (6)

Finally, suppose k>=3 is odd, F is C⁴, and it satisfies the exact round-gauge equation

    sigma_2(Q_F)=-d,  d>0,
    r=max ||Q_F||_op.

Then

    d/r² < 1/(6k²-9).                                (7)

For a positively curved body with support 1+F, oddness gives r<1, so its relative brightness factor satisfies lambda=1-d>1-1/(6k²-9). The first bounds are 1/45 at k=3, 1/141 at k=5, and 1/285 at k=7. The earlier general round-gauge bound d/r²<1/12 remains applicable without a pure Hopf assumption. Equation (7) gives a stronger obstruction for every higher pure Hopf weight, with arbitrary quotient dependence. Complex-linear normalization gives the corresponding statement for Hermitian ellipsoidal gauges, with all quantities interpreted after that normalization. Section 5 gives a separate highest-component energy bound for a finite mixed Hopf spectrum. It does not impose (7) on the total deficit of a mixed spectrum, and no arbitrary-gauge conclusion is asserted.

## 1. Exact curvature identity for every weight

Write

    p=PG, q=QG, u=Q²G, v=QPG, w=P²G,
    a=(k²+k-2)/2, b=(k²-1)²/4.

In the real quaternion frame (X,Y,Z), with P=(X+iY)/2, Q=(X-iY)/2, the horizontal part of Q_G has diagonal entries

    2v+(1-k)G+u+w,   2v+(1-k)G-u-w,

and off-diagonal entry i(u-w). Its vertical entry is (1-k²)G; its two mixed entries are

    i[(k+1)p+(k-1)q],    (k+1)p-(k-1)q.

These formulas follow by differentiating ZG=ikG and using the frame connection. Expanding the three principal 2-by-2 minors gives

    sigma_2(Q_G)
      =4[(v-aG)²-uw+(k²-1)pq-bG²].                   (7)

The companion Lean file checks the real and imaginary parts of this universal polynomial identity over an arbitrary commutative ring; no integer sampling is used for it. In particular (1) implies

    |v-aG|² <= |u||w|+(k²-1)|p||q|+b|G|².            (8)

The powers inside (7) are complex squares. The nonnegative modulus squares in (8) result from taking the absolute value of (7), not from confusing those two operations.

## 2. Norm identities and the strict moment interval

The round adjoints are P*=-Q and Q*=-P. Their commutator and the exact weights give

    ||q||² = ||p||²+kN,
    <v,G> = -||p||²,
    ||u||²/N = s+(3k-2)m+2k(k-1),
    ||w||²/N = s-(k+2)m.                             (9)

One can obtain (9) by moving P and Q through each other twice. Alternatively, on a spherical harmonic of degree l and weight k,

    QP = -t_l,   t_l=[l(l+2)-k(k+2)]/4,
    ||P G_l||²=t_l||G_l||²,
    ||Q²G_l||²=(t_l+k)(t_l+2k-2)||G_l||²,
    ||P²G_l||²=t_l(t_l-k-2)||G_l||².

Here l=k,k+2,..., so t_l is either zero or at least k+2. Orthogonality then proves all identities. Smooth weight-preserving approximation extends them to C² data; they involve only derivatives through order two.

Integrate (8). Cauchy--Schwarz gives (4). For the simpler inequality use

    integral |u||w| <= (||u||²+||w||²)/2.

This inequality is strict: (9) gives

    ||u||²-||w||² = 2k[2m+(k-1)]N>0,

whereas equality in the displayed arithmetic-geometric mean inequality would require |u|=|w| almost everywhere. Dividing by N and cancelling s leaves exactly (2). Since k>=3, c0>0, so squaring preserves the strict inequality and proves (3). For k=3, c0=3 and

    (9m+3)²-64m(m+3)=17m²-138m+9,
    17(17m²-138m+9)=(17m-69)²-4608.

This proves the exact interval stated above. For k=1 the same argument recovers the prior round first-weight rigidity after removing translations; that known case is not claimed as a new result.

For (5), set U=s+(k-2)m+k(k-1). The product under the first square root in (4) is U²-D², and its left side minus the second square root is U+Z. This last quantity is positive, as must be checked before squaring. Indeed s>=(k+2)m by (9). With A0=(k-1)²(2k+3)/4 and e=k²-1,

    U+Z >= k(k+2)m+A0-e sqrt(m(m+k))>0,

because the two terms being compared are nonnegative and

    [k(k+2)m+A0]²-e²m(m+k)
      =(4k³+6k²-1)m²+[k(k-1)²(3k+4)/2]m+A0²>0.

Now the stronger Cauchy inequality gives U+Z<=sqrt(U²-D²). Squaring is valid and yields 2UZ+Z²+D²<=0. Since Z<0, this proves (5) with no unstated sign condition.

## 3. An exact fourth-moment bound for every k>=3

Set alpha=(k²+2k-3)/4 and H=4(s+2alpha*m+alpha²)/(m+alpha). We prove H>3k²-9/2 uniformly. The proof uses the unconditional variance bound (5), not a finite spherical truncation.

### Rationalize the remaining square root

Write delta=-Z>0 and retain D=k(2m+k-1). Set

    K=k²>=9,
    u=(sqrt(m+k)-sqrt(m))²>0.

The strict centroid inequality ensures m>0. Since the product of sqrt(m+k)-sqrt(m) and sqrt(m+k)+sqrt(m) is k, we have 0<u<k and

    m=(K/u-2k+u)/4,
    sqrt(m(m+k))=(K/u-u)/4,
    delta=[5K-3-K/u-(2K-1)u]/4,
    D=k(K/u+u-2)/2,
    m+alpha=[K/u+u+K-3]/4.

Define

    A=K u+K+u²-3u=4u(m+alpha)>0,
    B=2K u²-5K u+K-u²+3u=-4u delta<0.

These denominator signs follow from actual positive moment quantities. Substitution of (5) gives H>=H_* with

    H_* = 4{(D²+delta²)/(2delta)
              -(k-2)m-k(k-1)+2alpha*m+alpha²}/(m+alpha).

An exact rational-function identity is

    H_*-(3K-9/2)=-Pi(K,u)/(2AB)
                 =Pi(K,u)/(8Au delta),                (10)

where

    Pi(K,u)
      =K³(8u³-16u²-6u+18)
       +K²(20u⁴-76u³+89u²-24u-9)
       +K(-28u⁴+104u³-82u²-6u)
       +17u⁴-72u³+63u².

The symbolic checker verifies (10) identically, without numerical substitution.

### Uniform positivity certificate

Put v=2u-3, so v>-3. The exact shifted expansion is

    16Pi=A4 v⁴+A3 v³+A2 v²+B1 v+C1,
    A4=20K²-28K+17,
    A3=16K³+88K²-128K+60,
    A2=80K³+68K²+32K-126,
    B1=576K-540,
    C1=252K-243.

All five coefficients are positive for K>=9. Thus v>=0 immediately gives Pi>0.

For -3<v<0, use A3>0 to obtain

    A3 v³+A2 v²=v²(A3 v+A2)>=L v²,
    L=A2-3A3=32K³-196K²+416K-306.

The precise positive margin is

    L-64K²=32(K-9)³+604(K-9)²+3512(K-9)+5706>0.

Also B1 v>=576K v and C1>=2025. Discarding the nonnegative quartic term therefore gives

    16Pi>=64K²v²+576K v+2025
           =(8K v+36)²+729>0.                         (11)

This proves Pi>0 on the larger domain K>=9,u>0, independently of any moment constraints. The signs in (10) now give H_*>3K-9/2, proving (6) for every k>=3. In particular H>(5/2)k², with strictness also at k=3. The uniform estimate does not depend on a numerical minimizer.

## 4. Translation to the exact brightness deficit

Assume now sigma_2(Q_F)=-d, odd k>=3, and C⁴ regularity. Put tau=tr Q_F. The round Codazzi--Simons identity at a maximum of tau is

    (tau I-Q_F):Hess tau=|nabla Q_F|²+2tau²+6d>0.

If max tau>=r, the tensor tau I-Q_F is positive semidefinite there while Hess tau is negative semidefinite, a contradiction. Oddness gives the same statement for -tau, hence |tau|<r. This is the established round trace argument; it is included to fix the exact normalization.

The normalized Bochner identity and sigma_2 equation give

    d=integral (|grad F|²-3F²).

For weight k, QP=(Delta+k²+2k)/4. Hopf-fiber averaging and the norm identities therefore yield

    d=2N(m+alpha),
    integral tau²=8N(s+2alpha*m+alpha²)=H d.            (12)

The trace is the real part of a weight-k function. Its maximum amplitude on each Hopf fiber is less than r, and the squared real harmonic averages on that fiber to half its squared complex amplitude. Thus integral tau²<r²/2. Combine this with H>3k²-9/2 and (12) to obtain

    (6k²-9)d<r²,

which is (7). For k=3, (12) specializes to d=(N/2)(12+4m) and integral tau²=(N/2)(144+96m+16s), agreeing with the earlier weight-three normalization.

The constant zero-weight equation is used only in this last step. The moment obstruction (2)-(6) already applies when the even density is merely Hopf-invariant. In particular the k-dependent bound does not presume exact proportionality when deriving the higher-moment inequality.

## 5. Highest-component obstruction for finite mixed Hopf spectra

The higher-weight moment theorem also gives a necessary condition when lower Hopf weights are present. This extension does not impose the pure-weight deficit bound on the total brightness deficit.

Suppose F is a real odd C^4 function on the round S^3 satisfying

    sigma_2(Q_F)=-d,       d>0,
    r=max ||Q_F||_op.

Assume its Hopf Fourier expansion has finite highest positive weight K>=3:

    F=sum_(1<=j<=K, j odd) Re G_j,
    G_j(exp(i theta)u)=exp(ij theta)G_j(u),
    G_K!=0.

Let F_K=Re G_K and define its (positive) component energy

    d_K=integral (|grad F_K|^2-3F_K^2).

Then the top component satisfies all of the moment constraints (2)-(6) of the higher-Hopf-weight theorem and

    d_K/r^2 < 1/(6K^2-9).                               (T)

**Proof.** The curvature operator Q commutes with the Hopf isometries, and sigma_2 is quadratic. The weight-2K coefficient of sigma_2(Q_F) is precisely sigma_2(Q_GK)/4. No lower-weight pair can contribute to 2K. Since the total density is constant, sigma_2(Q_GK)=0, so the complete moment theorem applies to G_K.

Write tau=tr Q_F and T_K=tr Q_GK. The round C^4 Codazzi--Simons estimate gives |tau|<r. For a fixed orbit and any theta, the alternating 2K-point filter is exact:

    (1/(2K)) sum_(a=0)^(2K-1)
      (-1)^a tau(exp(i(theta+a*pi/K))u)
      =Re(exp(iK theta)T_K(u)).                        (F)

Indeed its multiplier on weight j is the geometric sum of exp(i(j+K)a*pi/K), which vanishes for every integer -K<j<K and equals one at j=+K and j=-K. Consequently the absolute value of the right side is strictly less than r. Varying theta gives |T_K(u)|<r. Averaging the squared real harmonic along the orbit therefore gives

    integral (tr Q_FK)^2 < r^2/2.

For the top component, with its own N_K,m_K,s_K and alpha_K,

    d_K=2N_K(m_K+alpha_K)>0,
    integral (tr Q_FK)^2=H_K d_K,
    H_K>3K^2-9/2.

These three inequalities prove (T).

Orthogonality gives d=sum_j d_j; the weight-one term has nonnegative energy and translations contribute zero. The estimate (T) controls only d_K. It does not imply d/r^2<1/(6K^2-9) in the presence of lower weights, nor does it extend by selecting a nonexistent largest weight from an infinite Hopf spectrum. In the pure-weight case d=d_K and (T) reduces to the main theorem.


## Verification and remaining work

`../sims/HopfMoment5.lean` verifies the universal complex curvature identity and the exact scalar polynomial identities. `../sims/HopfAllWeight5.lean` proves the uniform polynomial positivity certificate over an arbitrary linearly ordered commutative ring, including Pi(K,u)>0 for every K>=9 and u>=0. All named declarations compile strictly with Lean 4.36.0-rc2; their printed axiom dependencies are only propext, Classical.choice and Quot.sound. `../sims/HopfMoment5.py` independently checks the curvature identity, variance sign certificate, complete rationalization (10), and the shifted positivity identities in exact SymPy arithmetic. These checks do not formalize sphere geometry, integration, the spectral decomposition or Cauchy--Schwarz. The analytic proof above supplies those bridges.

These are necessary conditions. No solution is known to satisfy them, and satisfying them is not sufficient for the pointwise curvature equation. For a finite mixed Hopf spectrum, Section 5 constrains the highest component through its own energy, with the norm of the full curvature tensor on the right. It does not bound the total mixed-spectrum deficit by the pure-weight constant; no highest-component argument is asserted for an infinite Hopf spectrum. Full rigidity or construction for higher pure weights, mixed spectra, arbitrary positive gauges and the unrestricted smooth higher-dimensional problem remains open. Independent nonauthor review and scoped external priority remain pending, and no original-solution count changes.
