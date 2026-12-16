# Moving tilted-hull barriers for higher-growth strip inputs

Agent 96, 2026-12-12. **Author-level partial theorem**, independent review pending. This extends the OP 3.3 detection results beyond finite exponential type and the nonreal counting-exponent obstruction. It uses no estimate of the number of zeros of the output crossing a fixed distant vertical side; instead a moving side is locally free of nonreal zeros throughout a compact positive parameter interval.

## 1. Statement

Use the canonical class S(A), LP, P_mu(D), and strict antecedent from the parent dossier. Let P be a nonzero, zero-Gaussian real LP symbol, P(0) != 0, with positive logarithmic curvature m(P)>0 and with a uniform bound K on the number of its zeros in every real interval of length one, multiplicities counted. The latter is a local upper-density condition, not a separation or simplicity condition. Such P has order at most one (possibly infinite exponential type).

For f in S(A), write gamma >= 0 for its canonical Gaussian coefficient. Fix Y>A, Y>0. Suppose there exist two sequences of real centers xi_n^+ -> +infinity, xi_n^- -> -infinity satisfying, for a common finite constant C,
```
S_f(xi_n^+) := sum_(r in Z(f)) |xi_n^+ + iY - r|^(-2) <= C,
S_f(xi_n^-) := sum_(r in Z(f)) |xi_n^- + iY - r|^(-2) <= C,
dist(xi_n^+, {Re r : r nonreal zero of f}) -> infinity,
dist(xi_n^-, {Re r : r nonreal zero of f}) -> infinity.
```
(Here S_f is just notation for the mass at height Y; the argument is real. Empty distance is infinity.) Assume additionally either gamma>0, or the real zeros of f are relatively dense on both tails: there is L<infinity such that every interval of length L sufficiently far to either side contains a real zero. Then the strict Laguerre antecedent implies f in LP.

In particular the hypotheses hold for every positive-Gaussian f in S(A) with n_f(R)=O(R) total zeros in |z|<=R and n_nr(f;R)=o(R), including infinitely many nonreal zeros of fixed positive height. There is no upper local-density hypothesis on f. The same counting assumptions work with gamma=0 if the real zeros are relatively dense on both tails. More generally one can replace the last Gaussian/relative-density condition by the requirement that every normalized input hull in section 2 is not a real exponential times a polynomial.

The positive-Gaussian branch is genuinely order two even when its canonical zeros have exponent less than one. Such infinite-defect inputs need not meet any of the earlier thin-defect, finite-type or counting-exponent criteria. E.g. take conjugate pairs u_j +/- iA at u_j=j^2 (j positive and negative, omitting 0), multiply their absolutely convergent genus-zero product by exp(-gamma z^2), gamma>0. The theorem detects this input for every P of the stated positive-curvature/bounded-density type.

## 2. Bounded drift-removed input hulls

Let xi run through either good sequence. Put
```
B_xi = Re L_f(xi+iY),  L_f=f'/f,
U_xi(z)= exp(-B_xi z) f(xi+z)/|f(xi+iY)|.
```
All U_xi are real entire, and |U_xi(iY)|=1. In the following, all indexed zeros include origin multiplicities. The canonical product ratio, at w=xi+iY, is
```
f(w+h)/f(w)=exp(L_f(w) h - gamma h^2)
             prod_r E_1(h/(r-w)).
```
This follows by taking the ratio of each canonical factor and collecting its linear term at w, with absolute convergence of the compensated product. Use |E_1(v)|<=exp(|v|^2/2). At height Y the compensating reciprocal terms of conjugate pairs are real and
```
-Im L_f(xi+iY)
=2 gamma Y + sum_r (Y-Im r)/|xi+iY-r|^2
<=2 gamma Y+(Y+A) C .
```
Thus |U_xi(z)| <= C_1 exp(C_2 |z|^2) uniformly. Montel gives subsequential local limits, all nonzero since their moduli at iY equal one.

We need these limits to be LP, not merely entire with real zeros. Form the realified canonical product g: retain all real zeros, replace each nonreal pair u +/- iv by two copies of u (use origin factors if u=0), keep Gaussian coefficient gamma, and choose a real linear exponent and constant sign such that the quotient f/g is positive on the real axis away from zeros of the two products. This sign is available because every conjugate-pair factor and every double-real replacement is nonnegative there. The replacement indexed roots satisfy reciprocal-square summability: for |u| large, u^2+v^2 and u^2 are comparable, and only finitely many original zeros have bounded real part. Let V_xi be the same normalization of g at xi+iY, using Re L_g there.

For any fixed disk |z|<=D containing iY, all replaced-pair centers tend to infinite distance from xi. The shared real factors cancel, so the ratio f(xi+z)/g(xi+z) is nonzero holomorphic throughout this disk for all sufficiently large xi, with removable shared zeros. Choose its logarithm R_xi(z) real at z=0. The canonical second logarithmic derivatives differ by the convergent sum of paired terms (with an overall minus sign)
```
1/(d-iv)^2 + 1/(d+iv)^2 - 2/d^2
 = -2 v^2 (3d^2+v^2)/(d^2(d^2+v^2)^2),
d=xi+z-u.
```
For complex d with |d|>=2A+1 the absolute value is <= C_A/|d|^4. Distances |d|, |xi+iY-u-iv| and |xi-u| are uniformly comparable over this fixed disk. If D_xi is the distance from xi to the nonreal projections, the absolute sum is therefore <= C_(A,D,Y) S_f(xi)/D_xi^2 -> 0. Gaussian second derivatives cancel, as do the linear canonical terms. Consequently R_xi'' -> 0 uniformly on compact disks. Integration on segments gives R_xi(z)=R_xi(0)+R_xi'(0)z+o(1) locally uniformly, with R_xi(0), R_xi'(0) real, and R_xi'(iY)=R_xi'(0)+o(1). Since the normalizations use real logarithmic slopes and positive absolute values,
```
U_xi(z)/V_xi(z)
=exp(R_xi(z)-Re R_xi(iY)-z Re R_xi'(iY)) -> 1
```
locally uniformly (with removable shared zeros). The V_xi are LP and converge to the same limits as U_xi. Moreover exp(gamma z^2) V_xi is LP, since multiplying by this Gaussian removes exactly the Gaussian coefficient gamma of each translated g, leaving only an entire real exponential and a real-zero genus-one canonical product. LP is closed under nonzero local uniform limits. Thus every limit U of U_xi is LP and exp(gamma z^2)U is also LP. When gamma>0, this means U has Gaussian coefficient at least gamma, so U cannot be a real exponential times a polynomial. Under the alternative real-relative-density hypothesis, every U has infinitely many real zeros: select infinitely many disjoint bounded intervals of length L in the local coordinate z, separated by positive gaps, each containing a real zero of each sufficiently far translated f; compactness of each interval and local uniform convergence imply a real zero of U there. This again excludes real exponential-polynomial U.

## 3. Uniform symbol hulls and real compensating shifts

For t real let
```
a(t)=Re L_P(t+i),
Q_t(z)=exp(-a(t)z)P(t+z)/|P(t+i)|.
```
These are real LP, |Q_t(i)|=1. With the uniform unit-interval zero bound K, the centered indexed real zeros lambda-t obey
```
sum_lambda (1+(lambda-t)^2)^(-1) <= C_K,
sum_(|lambda-t|<=2R) |lambda-t-i|^(-1) <= C_K log(2+R),
sum_(|lambda-t|>2R) |lambda-t-i|^(-2) <= C_K/(1+R), R>=1.
```
Each follows by splitting the real line into unit intervals about t and comparing the resulting series with the reciprocal or reciprocal-square integral. The canonical ratio at t+i and zero Gaussian give
```
|Q_t(i+w)| <= exp(C_K |w|) prod_lambda |E_1(w/(lambda-t-i))|.
```
For near roots use |E_1(v)|<=exp(2|v|); for far use exp(|v|^2/2). With R=max(1,|w|) the two bounds prove
```
|Q_t(z)| <= exp(C_3 (1+|z|) log(2+|z|))
```
uniformly in all real t. In particular these hulls have uniformly minimal quadratic type. Every locally uniform limit Q is nonzero LP, of order at most one, and has m(Q)>=m(P): at every real x with Q(x)!=0 pass to the limit in -L_Q'(x) using derivative convergence and nonvanishing. Since a zero-Gaussian LP function with finitely many roots has curvature tending to zero at real infinity, Q has infinitely many roots.

The canonical logarithmic derivative of P also yields
```
|a(t)| <= C_P (1+log(2+|t|)).
```
Indeed split at |lambda|=4(1+|t|): the near uncentered canonical corrections have absolute sum O(log(2+|t|)), apart from finitely many small nonzero roots; the near centered reciprocals at t+i have the same bound from the unit-interval condition. The far combined terms are (t+i)/(lambda(t+i-lambda)), with absolute sum O((1+|t|) sum_far |lambda|^-2)=O(1). The fixed real linear exponent and origin term are harmless.

For good input centers xi one also has |B_xi|=O_f(1+|xi|). This does not assume bounded input local density. Put R=1+|xi| and split the canonical log derivative at |r|=4R, with Y fixed. Near, the absolute sum of centered reciprocals is bounded by sqrt(n_f(4R) S_f(xi))=O(R), since reciprocal-square summability gives n_f(4R)=o(R^2). The absolute canonical corrections of nonzero near roots are bounded by Cauchy-Schwarz, O(sqrt(n_f(4R)))=O(R); the origin term is included separately. The far combined sum is O(R sum_far |r|^-2)=O(R). The Gaussian log derivative is O(R).

## 4. The moving nonreal-free barriers

Let J=[a,b] be any compact interval of positive real mu. For each fixed good center xi and mu in J put
```
t_xi(mu)=mu B_xi,
x_xi(mu)=xi - mu a(t_xi(mu)).
```
These real moving centers are continuous in mu, and
```
sup_(mu in J) |x_xi(mu)-xi|=O_J(1+log(2+|xi|)).
```
They therefore tend uniformly to their respective infinities. Crucially, the canonical input is always normalized at the original good center xi, not at a point in the moving window: no zero-count assumption in a logarithmically growing neighborhood is required.

Exact conjugation gives, for F_mu=P(mu D)f,
```
F_mu(x_xi(mu)+z)
 = C_(xi,mu) exp(B_xi z) [Q_(t_xi(mu))(mu D) U_xi](z),
C_(xi,mu) = |f(xi+iY)| |P(t_xi(mu)+i)|
             exp(B_xi (x_xi(mu)-xi)) >0.
```
To see this, write f(xi+w)=|f(xi+iY)| exp(B_xi w) U_xi(w). Conjugating P(mu D) gives P(t_xi+mu D), which equals |P(t_xi+i)| exp(mu a(t_xi)D) Q_(t_xi)(mu D). The real translation by mu a(t_xi) changes w=x_xi-xi+z to z. All these operations are justified by the absolutely convergent mixed-series calculus in the preceding A96 kernel proof: Q_t has uniform minimal quadratic type and U_xi uniform finite quadratic type, so local convergence passes through the differential series, uniformly on compact positive mu intervals. The exponential conjugation and real translations are identities for each fixed xi,mu, and do not require uniform bounds on the factored slope B_xi.

**Claim.** For either sequence of good centers, every fixed D<infinity, and all sufficiently large n, F_mu has no nonreal zero in |z-x_(xi_n)(mu)|<=D, uniformly in mu in J.

If not, choose a subsequence xi_n, mu_n in J, with such a nonreal zero. Pass further to mu_n->mu_*>0, U_(xi_n)->U and Q_(t_(xi_n)(mu_n))->Q locally uniformly by the uniform growth estimates. By sections 2 and 3, U is LP not exponential-polynomial, Q is zero-Gaussian LP of order at most one with infinitely many real roots. The mixed-series limit of the normalized outputs in the identity is Q(mu_* D) U. It is not identically zero by the exact strip kernel theorem ([thin-defect proof, Theorem A](thin-defect-detection-agent96.md)); by Cardon-de Gaston, Theorem 1 (JMAA 2005, DOI 10.1016/j.jmaa.2004.07.032; also source Theorem 3.1), it has only simple real zeros. The product of Gaussian coefficients is zero, as required. Alternatively the positive-curvature simplicity result used in A14/A96 applies. Nonreal zeros of the normalized sequence in a fixed disk would have a convergent subsequence; a limit at a nonzero point is impossible by local uniform convergence, and a limit at a simple real zero is impossible because Rouché on a small conjugation-symmetric disk gives exactly one zero, which must be real. This proves the claim. In particular take D=A+1 to obtain a whole horizontal-width band about each moving vertical side free of nonreal zeros throughout J.

## 5. Detection and counting sufficient condition

Suppose the strict antecedent holds. Then every F_mu is nonzero with simple real zeros. Each output belongs to S(A) by real LP differential strip preservation. Fix a>0 and choose b>a with b^2 m(P)/3>A^2. The independently verified A82 square-width contraction makes F_b real-rooted (nonzero by strictness). For J=[a,b] choose the two moving barriers at sufficiently distant good centers. Consider the number of nonreal zeros, multiplicities counted, in the rectangle between the two moving vertical lines and horizontal lines at +/-iY with Y>A. This count is locally constant in mu. At any mu_0, the barrier claim allows slight constant shifts of the vertical boundaries within the nonreal-free bands to avoid all real zeros of F_(mu_0) on the boundary, and continuity of moving lines allows those fixed shifted boundaries to be used in a neighborhood of mu_0 without changing the nonreal count. The horizontal boundaries have no zeros by strip preservation. Rouché preserves the total multiplicity in this fixed rectangle and each individual small disk around an enclosed zero; all real zeros at mu_0 are simple and hence stay real by conjugation and Rouché. Thus the nonreal count is locally constant. The connected interval J has zero nonreal count at b, so also at a. Letting both moving sides go to their respective infinities shows that F_a has no nonreal zeros. Finally a>0 was arbitrary, F_a->P(0)f locally uniformly as a downarrow 0, and P(0)!=0. Hence f has only real zeros, and its S(A) canonical product puts it in LP.

It remains to justify the announced convenient counting hypothesis. Assume n_f(R)=O(R) and n_nr(f;R)=o(R). On each interval [R,2R] and [-2R,-R], the integral of the mass sum S_f(x) at height Y is O(R). For |r|<=4R each kernel has integral over the full real line pi/(Y-Im r)<=pi/(Y-A); for farther roots, the integral is bounded by C R sum_(|r|>4R) |r|^-2=O(1), from the linear total count and a dyadic split. Markov's inequality removes at most one quarter of the interval when we impose S_f(x)<=C_4 for a sufficiently large fixed C_4. Remove also neighborhoods of radius
```
d_R=min(R/10, sqrt(R/(1+n_nr(f;4R))))
```
around all near nonreal root projections. Here d_R->infinity, and their combined lengths are at most 2 d_R n_nr(f;4R)=o(R). More distant nonreal roots have projections outside [-3R,3R] for sufficiently large R, since their imaginary parts are bounded by A. Thus at least one good center survives on each interval, yielding the hypotheses in section 1. The proof does not require bounded local multiplicities or spacing of the input.

## 6. Status and remaining gaps

Five exact scalar identities are strictly checked in [MovingTilt96.lean](MovingTilt96.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms): compensating center, Gaussian split, paired curvature numerator, shift cancellation and nonnegative separated error. The analytic compactness, canonical estimates, mixed-series limit, and contour argument are a prose proof, not a full Lean formalization.

This is a new partial theorem on the literal source OP 3.3, not an unrestricted solution. It differs from A12/Critic Gaussian-polynomial confinement because there may be infinitely many nonreal zeros and infinitely many total zeros, from A96 finite-type hulls because positive Gaussian yields order two and real slopes can diverge linearly, and from A96 quantitative winding because the nonreal count may be arbitrarily sparse. The key device is the moving shift xi-mu Re L_P(mu B_xi+i) which removes unbounded symbol drift without requiring a good translated input at every nearby point. The still-open barriers are unbounded symbol local density, zero-curvature endpoint, and input tails with no good normalized LP hull. Independent review and scoped priority clearance remain pending; no original count change.
