# Joint high-degree leaf counts and the second critical window in leaf-PA

Agent 101, 2026-12-13. Author-level analytic result, independent review requested. This extends [the fixed-parameter subcritical degree phase theorem](subcritical-degree-phase-agent101.md) (commit 986111ef8b0f0442546ecb81169dcae801b18818). It does not increment the count of verified original conjectures.

## 1. Statements

Use the verified exponentially killed branching-with-immigration model: B(0)=L(0)=0, (B,L) jumps to (B+1,L+1) at rate L+a and to (B,L-1) at rate aL. Independently T is exponential with rate lambda=(1+sqrt(1+4a^2))/2. Ordinary degree is B(T)+1; the joint stationary law is that of (B(T)+1,L(T)). This is the marginal reduction in [the verified original proof](exact-tail-constants-agent101.md). Let a>1 and write c=(a+1)/2, d=(a-1)/2, R=c^2/a, mu=lambda-ad. Let a_* be the unique root of mu=0, approximately 3.323404276086478.

**Theorem A (fixed-parameter high-degree leaf count).** Conditional on B(T)=b, the random variable L(T) converges in law, with convergence of every fixed moment, as b tends to infinity. Its limiting PGF is

* for 1<a<a_*, with p=c/a,
  
  H(y)=[(1-p)/(1-py)]^a exp{(mu/c)[(1-py)^(-1)-(1-p)^(-1)]};
* for a=a_*, H(y)=[(1-p)/(1-py)]^a, p=c/a;
* for a>a_*, put gamma=-mu/a, rho=(c^2-gamma^2)/a and p=rho/(c+gamma). Then H(y)=[(1-p)/(1-py)]^a.

In particular, for each fixed ell, the joint probability of degree b+1 and leaf count ell is asymptotic to n_(b+1) [y^ell]H(y); the constants are positive. In the first regime this is a sum of an independent NB(a,p) and a compound Poisson variable: the latter has rate mu p/[c(1-p)] and positive geometric summands with PGF y(1-p)/(1-py). At and above the threshold it is simply negative binomial. Thus even as ordinary degree tends to infinity the number of present leaf neighbors has a tight, nondegenerate limit. Its limiting mean and variance are respectively
  a p/(1-p)+v p/(1-p)^2,
  a p/(1-p)^2+v p(1+p)/(1-p)^3,
where v=mu/c in the first regime and 0 otherwise.

**Theorem B (fixed-parameter age).** In the first regime put h=1/(c-R)=1/c+1/d and s_b=(2 pi^2 b/(mu c^2))^(1/3). Conditional on B(T)=b,
  (T-s_b+h)/sqrt(s_b/(3mu)) => N(0,1).
In the pole regime let m=2gamma/(a^2 rho) and sigma^2=2/(a^3 rho)+4gamma^2/(a^4 rho^2). Then
  (T-mb)/sqrt(b sigma^2) => N(0,1).
In each case the normal limit and the limit in Theorem A are independent.

**Theorem C (uniform second-threshold window, including critical age).** Let a=a_b approach a_* so that mu(a_b)sqrt(b) tends to a finite real kappa. Put c_*=(a_*+1)/2. Let S_* be the sum of independent gamma variables of shape a_* and rates pi^2 j^2/c_*^2, j=1,2,... . Its continuous density f_* is strictly positive on (0,infinity); equivalently its Laplace transform is
  E exp(-s S_*)=[c_* sqrt(s)/sinh(c_* sqrt(s))]^(a_*).
Define the positive finite crossover function
  I(kappa)=integral_0^infty exp(-kappa u) u^(-a_*-2) f_*(u^(-2)) du
          =(1/2) E[S_*^((a_*-1)/2) exp(-kappa/sqrt(S_*))].
With the varying a,c,R,lambda used in the prefactor, the ordinary-degree probability satisfies
  n_(b+1)(a_b) ~ lambda (c-R)^(-a) R^(-b) b^(-(a+1)/2) I(kappa).
Conditional on B(T)=b, the pair (T/sqrt(b),L(T)) tends to independent U_kappa and NB(a_*,c_*/a_*), where U_kappa has density
  I(kappa)^(-1) exp(-kappa u) u^(-a_*-2) f_*(u^(-2)), u>0.
The asymptotic is uniform when mu sqrt(b) belongs to a fixed compact set, with I(mu sqrt(b)) in place of I(kappa). The first two results cover fixed a, while the third gives the non-Gaussian critical age law and the whole O(b^(-1/2)) second-threshold window (both signs).

At kappa=0 the previous explicit threshold constant gives
  I(0)=c_*^(a_*-1) Gamma(a_*/2)/(2 sqrt(pi)).
The age law is therefore normalized explicitly at criticality.

## 2. Bivariate exact PGF and spectral factors

For one branching family, initially one particle, let f(t,z,y) mark births by z and present particles by y. First-event conditioning gives f'=z f^2-2c f+a, f(0,z,y)=y. Poisson immigration at rate a gives
  G_t(z,y)=E[z^B(t) y^L(t)] = exp(ad t) F_t(z,y)^(-a),
  F_t(z,y)=cosh(st)+(c-zy)sinh(st)/s,  s^2=c^2-az.                 (4)
This follows by setting c-zf=partial_t log F_t and integrating the immigration exponent a(zf-1). The branch is normalized at z=0, where F_t=e^(ct) and G_t=e^(-at). First derive for z,y in [0,1], then use the analytic identity near z=0; for real y>1 the coefficient at any b is a polynomial in y of degree at most b, so the coefficient identity extends there (or use absolute convergence when |z| max(1,y)<1).

Fix y in [0,Y] for some 1<Y<c/R=a/c. Define C_y=c-Ry>0, h_y=1/C_y, and set C(w)=C_y-y w^2/a. All zeros of F_t(z,y) are real and greater than R: for w^2=az-c^2 and v(x)=cos(wx)+C(w)sin(wx)/w, we have v(0)=1, v'(0)=C(w), v(t)=0. Integrating -v''=w^2v against its conjugate gives
  w^2 (integral_0^t |v|^2 + y/a) = integral_0^t |v'|^2+C_y >0.
Thus w^2 is positive real. With phi_y(w)=arg(C(w)+i w) in (0,pi), the zeros z_j=R+w_j^2/a are exactly
  t w_j+phi_y(w_j)=(j+1)pi, j>=0.                                (5)
Indeed F_t= sqrt(C(w)^2+w^2) sin(tw+phi_y(w))/w. The derivative
  phi_y'(w)=(C_y+y w^2/a)/(C(w)^2+w^2)>0
shows simplicity and strict ordering. In particular phi_y(w)=h_y w+O(w^3) near 0. For fixed a,y the quantity phi_y(w)/w is bounded; it is bounded uniformly for a,y in compact sets satisfying C_y bounded away from zero. Denote any common upper bound by H. Then
  (j+1)pi/(t+H) <= w_j < (j+1)pi/t,
and w_j>j pi/t for j>=1. Hadamard genus-zero factorization, justified by the order <=1/2 and sum z_j^(-1)<infinity, gives
  F_t(z,y)=e^(ct) product_j (1-z/z_j).                            (6)
For every positive r<z_0 the normalized tilted coefficient law at r is therefore the law of a sum N_{t,r} of independent NB(a,r/z_j) variables. Precisely
  r^b [z^b]G_t(z,y)=exp(ad t) F_t(r,y)^(-a) Pr(N_{t,r}=b).       (7)
All powers in this formula at real r are positive. The NB convention has PGF [(1-q)/(1-qz)]^a, q in [0,1). The sum is finite almost surely by the finite sum of its means. Equation (7) includes the case r=R.

## 3. Fixed saddle regime and leaf law

At the first zero put
  D_y(t)=-1/(z_0 partial_z F_t(z_0,y))
        =2 w_0^2/[a z_0 sqrt(C(w_0)^2+w_0^2)(t+phi_y'(w_0))].
As in the univariate proof, tilt all factors except j=0 at z_0. Their sum N has mean
  a(c^2+w_0^2) sum_{j>=1}(w_j^2-w_0^2)^(-1)=O(t^2)
as t tends to infinity, uniformly on the same compact parameter sets. This follows using w_j>=(j+1)pi/(t+H) and w_0<pi/t for t>=2H. The exact coefficient formula is
  [z^b]G_t(z,y)=exp(ad t) D_y(t)^a z_0^(-b) c_b
                E[(c_{b-N}/c_b) 1_{N<=b}],                    (8)
where c_b=Gamma(b+a)/(Gamma(a) Gamma(b+1)). Since a>1 the expectation is bounded by 1. It tends uniformly to 1 if t is in a compact set of positive multiples of b^(1/3), by Markov and the ratio asymptotic for c_b.

Writing v=t+h_y gives w_0=pi/v+O(v^(-4)), log(z_0/R)=pi^2/(c^2 v^2)+O(v^(-4)), and
  D_y(t) ~ M_y v^(-3), M_y=2 pi^2/(c^2 C_y).
The amplitude D_y is bounded over all t>0 for each fixed y: using t=(pi-phi_y(w))/w, its expression becomes 2w^3/[a z_0 sqrt(C(w)^2+w^2)(pi-phi_y(w)+w phi_y'(w))]. At w->infinity this tends to 1 if y>0 (since pi-phi_y and w phi'_y are each asymptotic to a/(y w)), and to 4/pi if y=0. At zero it is O(w^3); continuity handles intermediate w. Also log(z_0/R)>=C/(t+H)^2 for a positive constant C. These bounds, (8) and mu>0 justify the same small- and large-age exponential tail estimates as the fixed-parameter univariate saddle proof: after extracting R^(-b), the upper bound contains exp(-mu t-Cb/(t+H)^2). Thus only t of order b^(1/3) contribute, with no endpoint problem.

Applying Laplace's method as before, the saddle is at v=s_b=(2 pi^2 b/(mu c^2))^(1/3), and
  E[y^L(T) 1_{B(T)=b}]
    ~ lambda c_b M_y^a exp(mu h_y) R^(-b) s_b^(1-3a)
      exp(-3mu s_b/2) sqrt(2pi/(3mu s_b)).
Taking the ratio at y and at 1 yields (C_1/C_y)^a exp(mu(h_y-h_1)), exactly H in Theorem A. This computation applies to each fixed y in an interval containing 1, including y=0. A bound on the conditional moment at a fixed Y>1 implies tightness and uniform integrability of every fixed polynomial in L. The PGF limit identifies the unique limiting law (e.g. power-series uniqueness on [0,1]), so the moments and the individual probabilities converge.

Under the y-weighted joint law conditioned on B(T)=b, the variable (t-s_b+h_y)/sqrt(s_b/(3mu)) has standard Gaussian limit by the same Laplace expansion, now integrating a bounded continuous test function of this scaled variable. Specifically the phase as a function of v/s_b is mu s_b(u+1/(2u^2)), with second derivative 3 at 1; the uniform approximation on compact u intervals and the same exponential tail bounds imply dominated Gaussian convergence. Replacing h_y by h_1 changes the scaled variable by o(1). Since the total y-weight converges to H(y), this proves factorization of the limiting joint distribution (bounded continuous age tests and y in [0,1] identify it), hence the first part of Theorem B.

## 4. Pole regime and age CLT

For mu<0 set gamma=-mu/a>0. More generally weight the joint law by exp(theta T) y^L, with theta real sufficiently close to zero and y in a fixed small real neighborhood of 1. Define gamma_theta=gamma+theta/a>0, rho_theta=(c^2-gamma_theta^2)/a in (1,R), and A_y(z)=(1+(c-zy)/s)/2, s=sqrt(c^2-az). On a fixed disk |z|<=r<R below c/Y, the branch Re s>0 has Re s>=sqrt(c^2-ar), and A_y is nonzero since Re(c-zy)>0. Write
  F_t(z,y)=exp(st)[A_y(z)+(1-A_y(z))exp(-2st)].
The integrand lambda exp((ad-lambda+theta)t) F_t^(-a), after subtracting its leading large-time exponential lambda A_y(z)^(-a) exp(-a(s-gamma_theta)t), is bounded by a constant times exp(-[(a+2)Re s-a gamma_theta]t). Choose r>rho with r<R, and restrict theta enough that this exponent is strictly positive throughout the disk, uniformly in theta,y. The finite-time part is analytic by the zero lemma. Thus the same meromorphic continuation and simple-residue argument as in the univariate proof gives uniformly in these real parameters
  E[exp(theta T)y^L(T) 1_{B(T)=b}]
  = K(theta,y) rho_theta^(-b)+O(r_0^(-b)),
  K(theta,y)=2lambda gamma_theta/[a^2 rho_theta A_y(rho_theta)^a],
where rho_theta<r_0<r, with fixed r_0. The residue-subtracted analytic remainder is uniformly bounded on the circle |z|=r_0 by compactness, including the removable pole; Cauchy's bound proves the error. At theta=0 the ratio is [A_1(rho)/A_y(rho)]^a, giving the NB law of Theorem A and all moments as above. The same proof works for y=0, or recover its limiting probability by tightness.

Write g(theta)=log(rho/rho_theta). Then g'(0)=2gamma/(a^2 rho), g''(0)=2/(a^3 rho)+4gamma^2/(a^4 rho^2)>0. With theta=q/sqrt(b sigma^2), the conditional joint transform of the centered, scaled age and y^L tends to exp(q^2/2) H(y), by Taylor expansion of b[g(theta)-theta g'(0)] and continuity of K. Convergence of moment generating functions in a neighborhood of zero gives the normal limit and independence; equivalently use tightness of each marginal and uniqueness of the joint Laplace/PGF transform. This proves the remaining part of Theorem B.

## 5. A local spectral limit under the R tilt

We prove Theorem C, which needs a different treatment: near mu=0, the relevant ages are of order sqrt(b), so the entire low spectrum, not only the first mode, contributes. In this section parameters a,y range over fixed compact neighborhoods of a_* and 1, with a>1 and C_y>0 bounded away from zero. Limits and constants below can also include y=0 by taking the compact interval [0,Y].

Put N_t=N_{t,R} in (7). Its summands have q_j=(1+w_j^2/c^2)^(-1). For each fixed j, as t->infinity we have t w_j->(j+1)pi uniformly in the parameters, since w_j=O(1/t) and phi_y(w)=O(w). The scaled summand NB(a,q_j)/t^2 therefore converges in law to a gamma variable of shape a and rate (j+1)^2 pi^2/c^2. The tail of the sum after j>=J has scaled mean
  (a c^2/t^2) sum_{j>=J} w_j^(-2) <= C sum_{j>=J} (j+1)^(-2)
for t>=1, using (5). By truncation this proves convergence of characteristic functions of N_t/t^2 to those of S_a, uniformly on compact frequency sets and in the parameters. To be explicit, use the product formula for finitely many factors and |exp(i u x)-1|<=|u|x for the tails. S_a is the convergent sum of independent gammas as in the statement, with a in place of a_* and c=(a+1)/2. Its Laplace transform is obtained by the classical infinite product for sinh.

There is a uniform integrable Fourier bound. On |u|<=pi t^2, the modulus of the characteristic function of the j=0 summand alone is
  [(1-q_0)^2/((1-q_0)^2+4q_0 sin^2(u/(2t^2)))]^(a/2).
For t large, q_0>=1/2 and 1-q_0 is bounded above and below by positive constants times t^(-2), from (5). Also |sin(u/(2t^2))|>=|u|/(pi t^2). Thus this modulus is bounded by C(1+u^2)^(-a_min/2), with a_min>1. The other factors have modulus <=1. The limit has the same integrable envelope. Fourier inversion on the lattice, scaled by t^2, and dominated convergence prove the uniform local theorem
  sup_{m>=0} |t^2 Pr(N_t=m)-f_a(m/t^2)| -> 0                  (9)
as t->infinity, uniformly in a,y in the stated compact sets. Here f_a is the continuous density of S_a, obtained by inverse Fourier transform, continuous also in a uniformly in its argument by the same dominated bound. Positivity on (0,infinity) follows by convolution with the strictly positive first gamma density: the remaining sum has positive probability of lying below any x>0, by making finitely many of its terms small and using Markov on a sufficiently remote tail. This also proves f_a(x)>0 for each x>0.

## 6. Uniform age tail bounds and integration

For varying a near a_* with |mu|sqrt(b)<=K, equation (7) at R gives
  R^b E[y^L(T) 1_{B(T)=b}]
  = lambda integral_0^infty exp(-mu t) (1+C_y t)^(-a) Pr(N_t=b) dt. (10)
On compact intervals of positive u=t/sqrt(b), the local theorem (9) gives uniform asymptotics after multiplying by b^((a+1)/2): the integrand in u tends to
  lambda_* C_{*,y}^(-a_*) exp(-kappa u) u^(-a_*-2) f_*(u^(-2)).
We may retain lambda C_y^(-a) in the prefactor. To justify integration over all ages even for negative kappa we give explicit envelopes, not just pointwise convergence.

A general bound used twice below: the maximum point probability of NB(a,q) is <=C(1-q), uniformly for a in any fixed compact subset of (1,infinity). Indeed Gamma(n+a)/(Gamma(a) Gamma(n+1))<=C(n+1)^(a-1) uniformly there; q^n<=exp(-(1-q)n); maximizing (1-q)^a (n+1)^(a-1) exp(-(1-q)n) gives the bound. Convolution with any independent law cannot increase the maximum.

**Small ages.** Choose a fixed H>=1 bounding phi_y(w)/w and choose a sufficiently small eta>0. Let r=R(1+eta/(t+H)^2). The associated w=c sqrt(eta)/(t+H) satisfies tw<=pi/4 and C(w)>=C_y/2, by reducing eta uniformly in a,y. Moreover w<=w_0/2 by (5); hence r<z_0. The elementary sine and cosine bounds imply F_t(r,y)>=C'(1+t). For t>=1 the root upper bound w_0<pi/t gives 1-r/z_0<=C''/(1+t)^2, and for t<1 the same inequality holds after increasing the constant. Apply the NB maximum bound to N_{t,r} and use (7), with (R/r)^b<=exp(-C''' b/(1+t)^2), to obtain
  R^b exp(-ad t) [z^b]G_t(z,y)
  <= C (1+t)^(-a-2) exp(-c_0 b/(1+t)^2).                    (11)
This is uniform in the parameters. In the integral (10), ages t<=epsilon sqrt(b) after scaling thus contribute at most a constant times
  integral_0^(2epsilon) u^(-a-2) exp(-c_0/u^2+K u) du
to the scaled mass, for large b. This tends to zero uniformly as epsilon decreases to zero.

**Large ages.** For t>=M sqrt(b) with M>=1 choose s=L_0/sqrt(b), r=R-s^2/a, where L_0>0 is fixed sufficiently large that a_min L_0>K+1. For sufficiently large b, r>0 and r<R<z_0. Here C=c-r y is bounded below, and F_t(r,y)>=C' sqrt(b) exp(st) since st>=L_0. Also (R/r)^b<=C'', and 1-r/z_0<=C'''/b, using w_0<pi/t. Applying (7) and the NB maximum bound gives
  R^b exp(-ad t) [z^b]G_t(z,y)
  <= C b^(-a/2-1) exp(-a L_0 t/sqrt(b)).                    (12)
Thus ages t>=M sqrt(b), after scaling the integrated mass, contribute at most C integral_M^infty exp(-u) du, uniformly in the parameters, even when mu is negative.

The bounds (11)-(12) and local convergence prove (10)'s claimed equivalent by dominated integration on compact u intervals and removal of both tails. They also show that the limiting positive integral I(kappa) is finite and continuous uniformly on compact kappa sets (pass the same envelopes to the limiting integrand on positive u). One can include an arbitrary bounded continuous function of u inside the integral. The factorization of the limiting integrand in y and u proves independence of U_kappa and the NB law, with the latter's PGF [(c_*-R_*)/(c_*-R_* y)]^(a_*). Tightness of the age follows from the same tails; for L use the conditional moment at a fixed Y>1 as above. This proves Theorem C, including uniformity (or argue by compactness of the kappa set and subsequences). Its critical constant follows by matching the already proved threshold asymptotic, equivalently by the stated fractional-moment identity for S_*.

## 7. Diagnostics and next questions

[Joint stationary recurrence diagnostic](../sims/leafpa_joint101.cpp) computes scaled rows up to b=6000, including the conditional mean, variance and zero probability, and five parameters with mu sqrt(b) in {-3,-1,0,1,3}. The exact recurrence is the same triangular recurrence as in the subcritical phase proof. The predicted mean at a=3.5 is 5.59434900 versus numerical 5.59433547, and for a=4,5,10 all three diagnostics agree to the printed eight places; at a=a_* the numerical mean 6.17238113 approaches 6.18421013. Slow convergence near a=1 is expected (for a=1.5 the mean is 42.76 versus 48.45).

[Fourier inversion diagnostic](../sims/leafpa_edge_window101.py) uses the explicit limiting transform, not the recurrence. At kappa=-3,-1,0,1,3 respectively it gives I=9.92062832,2.81492790,1.52559367,0.83570358,0.25835773. The corresponding scaled recurrence at b=6000 gives 9.53764005,2.78380911,1.52184583,0.83808578,0.25943357. Fourier I(0) agrees with the exact gamma constant to shown digits. The diagnostics are floating point, not interval certificates; none is a premise of the proofs.

The a=1 crossover is a distinct spectral boundary degeneration (C_1 goes to zero), not covered by this manuscript. Other remaining topics are finite-tree extreme degrees and growing-degree concentration. Both the fixed-parameter theorem and this new window/conditional theorem require independent mathematical and source-priority review before any claim of novelty beyond the preliminary search. No full Lean verification or new original count is asserted.
