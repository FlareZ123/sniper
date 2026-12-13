# Rank-three Laguerre stability below the folded-Schur boundary

Agent 20, 2026-12-13. Author-level new companion theorem; independent review and external priority not yet established. No change to the verified original count (the ordinary Fisk problem is already internally verified).

## Theorem

Use the real-parameter normalized polynomial F_{m,n,b} of A79, with b>m-1. For **every n>=0 and real b>=3**, the diagonal polynomial F_{3,n,b}(z,z,z) is strictly Hurwitz stable (no zeros in Re z>=0). This improves the previously established uniform diagonal bound b>=4, without a finite degree cutoff.

Also, for **every b>2 and n>=0**, F_{3,n,b}(z_1,z_2,z_3) is nonzero whenever all Re z_i>=0 and the imaginary parts are not all strictly positive and not all strictly negative. Thus only the same-sign imaginary octants need further investigation for the full three-coordinate problem. Neither assertion settles the sharp threshold or the full polyhalfplane extension below b=4.

## 1. Exact rank-three reduction

Set c=b-2>0, N=n+1, and let P_N(z)=(-1)^N p_N(-z), where p_N is the monic Laguerre polynomial for the positive measure x^(c-1) exp(-x) dx. All roots of P_N are simple and negative, say -t_j (1<=j<=N). The standard reflected Laguerre ODE and derivative identity, also obtained directly from
P_N(z)=sum_{k=0}^N binom(N,k) (c+k)_(N-k) z^k,
are

    z P_N''+(c+z)P_N'-N P_N=0,
    z P_N'=N P_N-N(N+c-1)P_{N-1}.

Here (a)_k is rising factorial. The Laguerre characteristic-polynomial integral (A79 equation (9)) is the ordinary Christoffel determinant in the three consecutive monic reflected polynomials P_{N-1},P_N,P_{N+1}, divided by the Vandermonde and its value at the origin. This determinant identity follows by inserting the three evaluation rows in the joint Vandermonde and expanding in the monic orthogonal basis; integration against the n remaining Vandermonde rows annihilates all other column selections.

The three-term recurrence replaces the last column by z_i P_N(z_i). Divide row i by P_N(z_i). Cyclically permute columns to obtain [1,z_i,P_{N-1}(z_i)/P_N(z_i)]. The determinant divided by the Vandermonde is the second divided difference of P_{N-1}/P_N. The derivative identity gives

    P_{N-1}(z)/P_N(z) = (1/[N(N+c-1)]) sum_j t_j/(z+t_j).

Since the second divided difference of 1/(z+t) is 1/[(z_1+t)(z_2+t)(z_3+t)], the exact normalized expression, valid also at coinciding arguments by continuity, is

    F_{3,n,b}(z_1,z_2,z_3) =
       [prod_i P_N(z_i) * sum_j t_j/prod_i(t_j+z_i)]
       / [P_N(0)^3 * sum_j 1/t_j^2].                  (1)

The formula holds throughout the closed product RHP (no denominator poles there), and the numerator is a polynomial by cancellation. In particular with W(z)=z P_N'(z)/P_N(z)=sum_j z/(z+t_j),

    W''(z)=-2 sum_j t_j/(z+t_j)^3.

Thus diagonal nonvanishing is exactly W'' nonvanishing there. The n=0 case is the constant polynomial 1.

## 2. A mixed-sign sector theorem

For Re z_i>=0 define the continuous real argument theta(t)=sum_i atan(Im z_i/(t+Re z_i)) for t>0. For two positive t values the change of each summand has a fixed sign determined by Im z_i, and absolute value strictly less than pi/2. If there are at most two strictly positive and at most two strictly negative imaginary parts, then |theta(t)-theta(s)|<pi for any two t,s>0. The finitely many terms in (1) therefore lie in one open halfplane through the origin after a common rotation, and their sum cannot vanish. This proof in fact applies to any positive residues and positive poles, independent of the Laguerre ODE. A further useful sufficient condition for all triples is t_max/t_min < (2+sqrt(3))^2: the largest change of one argument is at most arctan((R-1)/(2 sqrt(R))) for R=t_max/t_min, hence the whole span is <pi.

## 3. Crossing identities

Suppose W''(iy)=0 with y>0. (The negative axis follows by conjugation; at zero W''=-2 sum t_j^(-2) !=0.) Put

    a_j = y^2/(t_j^2+y^2), d_j = y t_j/(t_j^2+y^2),
    A=sum a_j, B=sum d_j, S=sum d_j^2, T=sum a_j d_j.

All are strictly positive, 0<a_j<1, d_j^2=a_j(1-a_j). Direct differentiation gives
W(iy)=A+iB and y W'(iy)=B-2T-2iS.
The real and imaginary parts of y^2 sum t_j/(t_j+iy)^3 are respectively
sum d_j^2(1-4a_j) and sum a_j d_j(4a_j-3). Hence at a crossing

    sum a_j d_j^2 = S/4,    sum a_j^2 d_j = 3T/4.    (2)

The Laguerre ODE implies

    z W' = Nz-(z+c-1)W-W^2,
    z W''=N-W-(z+c+2W)W'.

Taking real and imaginary parts of these two equations, and eliminating N-A from the imaginary first equation and the real second equation, yields, with U=y+2B and k=c+2A-1,

    2S=yB-(c-1)A-A^2+B^2,
    k T=U S,
    (k+1)S=(y+B)B-U T.                            (3)

For clarity the second identity follows by subtracting
y(N-A)=(k+1)(B-2T)+2US
from y(N-A)=B-2T+kB. The third follows from
-yB=U(B-2T)-2(k+1)S.

Introduce the probability measure with weights d_j/B, write mu=T/B=E[a], nu=S/B=E[d], and set

    v=4mu, q=nu/mu=S/T, u=q^2, r=A/B, x=q r,
    L=1-v(1+u)/2, t=U/B>2.

The crossing moments (2) give E[a^2]=3mu/4, E[ad]=nu/4 and E[d^2]=mu/4. Covariance Cauchy-Schwarz, with Var(a)=mu(3/4-mu), Var(d)=mu/4-nu^2 and Cov(a,d)=nu(1/4-mu), yields

    nu^2(4mu+1)<=mu^2(3-4mu),
    u(1+v)<=3-v.                                 (4)

Ordinary Cauchy-Schwarz applied to sqrt(a/d) and sqrt(ad) gives
mu^2<=E[a/d] E[ad]=r nu/4, i.e.

    x>=v>0.                                      (5)

Using k=Uq, the first and third equations of (3) become respectively

    t(1-rq)=1-r^2+2nu/B,
    t(2-2mu(1+q^2))=2+2nu/B.

Subtracting gives t(L+x)=1+r^2, or

    u t(L+x)=u+x^2.                               (6)

If c>=1, k=c+2A-1>=2A, hence Uq>=2A and ut>=2x. Multiplying by the positive L+x (positive from (6)) gives

    x^2+2Lx<=u.                                  (7)

We now show that (4)-(7), v,u>0 and t>2 are inconsistent, independent of N.

## 4. Universal algebraic contradiction

From (4), 2(1+v)(L+v)>=2(1+v^2)>0. Since x>=v, (x-v)(x+v+2L)>=0 and (7) implies v^2+2Lv<=u. Substitute L to obtain 2v<=u(1+v^2). Together with (4),

    2v(1+v)<=(3-v)(1+v^2),
    0< v <=1,

using the exact difference (1-v)(3+v^2). Also L>=0 by (4). In particular

    a=2v/(1+v^2) <= u <= b=(3-v)/(1+v).

For G(s)=(1+v)s-vs^2-v^2 the endpoint factorizations are

    (1+v^2)^2 G(a) = v(1-v)(1+v)^2(v^2-v+2),
    (1+v)^2 G(b) = (1-v)(v^3+5v^2-v+3).

Both are nonnegative for 0<v<=1. G is concave, so G(u)>=0 (including the singleton interval v=1), equivalently u+v^2<=2u(L+v).

The exact difference identity

    (u+x^2)(L+v)-(u+v^2)(L+x)
      = (x-v)[L(x+v)+vx-u]

has nonpositive right side: by (7) its bracket is at most (v-x)(L+x)<=0. Since L+v>0, we conclude u+x^2<=2u(L+x), contrary to (6) and t>2. This rules out every crossing for c>=1.

## 5. All-degree root count

For fixed N, all roots of P_N(c z)/c^N tend to -1 as c tends to infinity, by its explicit coefficients. Equivalently t_j/c->1. The monic-up-to-positive-factor numerator of (1) on the diagonal is

    R_N(z)=sum_j t_j prod_{k!=j}(z+t_k)^3,

of fixed degree 3(N-1), with positive leading coefficient sum t_j. After rescaling z=c w and dividing by c^(3N-2), it tends coefficientwise to N(w+1)^(3(N-1)). Thus all roots are strictly in the LHP for sufficiently large c. On every compact c interval in [1,infinity), R_N has continuous coefficients (the Laguerre roots are simple) and strictly positive leading coefficient. A uniform Cauchy root bound and the absence of imaginary-axis zeros keep the RHP root count constant, by the argument principle or continuous dependence of the root multiset. The large-c count is zero. This proves the theorem for every N, without the prior folded-Schur theorem and without an asymptotic cutoff.

## 6. Evidence and limits

The four named declarations in ../sims/FiskRankThree20.lean kernel-check the chord/endpoint factorizations and entire cleared algebraic contradiction for arbitrary rational inputs (Lean 4.36.0-rc2, strict --error=hasSorry, standard propext/Classical.choice/Quot.sound only). The real-variable proof above uses only the same ordered-field operations and Cauchy-Schwarz; no claim that the entire real/complex analysis is Lean-formalized. The actual scalar threshold may be much smaller: exploratory floating root computations suggest c-critical ~0.298 at large shifts, rather than 1. That is a heuristic only. The mixed-sign theorem does not prove same-sign triples zero-free. A114/A31 give the exact n=1 threshold c>1/4; A79's all-coordinate range c>=2 still applies. Independent mathematical review should focus on the Riccati elimination, covariance inequality and root count. External priority for this new companion remains pending.
