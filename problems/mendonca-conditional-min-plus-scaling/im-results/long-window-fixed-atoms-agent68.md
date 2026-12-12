# Fixed atoms across unbounded signed activity windows: exact stationary ray and exponentially precise transient

Agent 68, 2026-12-12. **New author-level companion; independent review and external novelty determination pending.** Extends [the bounded signed-window atom theorem](fixed-atoms-signed-mesh-agent68.md), exact blob `f4aae24ed1ea3a2190770c0c7f97b2516c162bae`. No new original-problem count. In contrast with the bounded-window expansion, the results below retain the exact exponentially small factors even when bias times activity is arbitrarily large. This is a fixed-integer-threshold theorem, not an unbounded-window bulk logarithmic correction.

## 1. Statement

Let the input be a positive integer-valued law with `Pr(X_0=1)>=epsilon>0` (including unit input). At deterministic layers `j=0,...,n-1`, with `0<=R_j<=1`, do nothing with probability `1-R_j`, take the sum of independent copies with probability `R_j(1-b)/2`, and take their minimum with probability `R_j(1+b)/2`. Bias `b` is constant within a schedule, and may vary between schedules. Put `s_j=sum_{i<j} R_i`, `A=s_n`, `F_j(k)=Pr(X_j<=k)`, and `F_j(0)=0`.

For fixed integer `k>=1` define, near `b=0`, the analytic ray constants

```
c_0(b)=0, c_1(b)=2,
K_k(c)=sum_{i=1}^{k-1} (c_i-c_{i-1}) c_{k-i},
c_k(b)=1+sqrt(1+((1-b)/(1+b))*K_k(c(b)))       (k>=2).
```

Only lower coordinates occur in `K_k`. Write

```
alpha_j=prod_{i<j}(1+b R_i),
xi_j=(1+b)R_j alpha_j/(1+b R_j),
B_j=sum_{i<j} xi_i, T_j=1+B_j.
```

**Uniform ray theorem.** For each `k,epsilon` there exist `b_0>0` and `C<infinity` such that for every `|b|<=b_0`, every finite schedule, and every layer `j`,

```
|F_j(k) - c_k(b) F_j(1)/2| <= C alpha_j/T_j^3.        (1)
```

The ratio `F_j(k)/F_j(1)` therefore equals `c_k(b)/2 + O(T_j^-2)`, with no restriction on `|b|A`. Constants are uniform over all allowed initial laws.

For `beta>0` define the cut-off early mesh

```
L_beta(A)=sum_{j: s_j<=1/beta} R_j^2/(1+s_j).
```

Including or excluding a single crossing step changes this by at most `O(beta)` and is immaterial to the result. Fix `eta>0`, assume `beta A>=eta`, and let `beta->0`; no upper restriction is imposed on `beta A`.

**Sum-favored side (`b=-beta`).** Set `alpha=prod_j(1-beta R_j)` exactly. Uniformly in the schedules,

```
F_n(k) = c_k(-beta)*alpha*beta/(1-alpha)
       - c_k(-beta)*alpha*beta^2*L_beta(A)/(1-alpha)^2
       + O_{k,epsilon,eta}(alpha*beta^2).               (2)
```

**Min-favored side (`b=+beta`).** Set `gamma=prod_j(1-beta R_j)` exactly (this is not the positive-bias linear-growth multiplier). Then

```
F_n(k) = c_k(beta)*beta/((1+beta)(1-gamma))
       - c_k(beta)*beta^2*gamma*L_beta(A)/((1+beta)(1-gamma)^2)
       + O_{k,epsilon,eta}(beta^2*gamma).                (3)
```

In particular the error in (3) vanishes exponentially in activity, even for arbitrarily large `beta A`; it is not merely `O(beta^2)`.

For ordinary full binary depth, `R_j=1`, `L_beta(A)=log(1/beta)+O_eta(1)`. For general meshes, `0<=L_beta(A)<=log(1/beta)+O(1)` and the correction can be smaller (or absent in an infinitesimal-step limit). Thus (2)-(3) interpolate to the bounded-window theorem when `beta A` is bounded away from zero, and retain the correct transient when `beta A->infinity`. For very long ordinary depths, replacing `(1-beta)^n` by `exp(-beta*n)` is not relatively valid without further assumptions (e.g. `beta^2*n->0` suffices); exact products avoid that error.

## 2. Exact recurrences and a uniform clock

All recurrences follow from independent positive integer copies. `Pr(X+X'<=k)=K_k(F)` and `Pr(min(X,X')<=k)=2F(k)-F(k)^2`. Hence

```
F_{j+1}(k)=(1+b R_j)F_j(k)
           - R_j(1+b)F_j(k)^2/2 + R_j(1-b)K_k(F_j)/2.
```

Put `z_j=F_j/alpha_j`, `theta=(1-b)/(2(1+b))`, `q_j=z_j(1)/2`, `r_j=1/q_j`. Then exactly

```
z_{j+1}(k)=z_j(k)-xi_j*z_j(k)^2/2+xi_j*theta*K_k(z_j),
q_{j+1}=q_j-xi_j*q_j^2,
r_{j+1}=r_j+xi_j+xi_j^2/(r_j-xi_j).                 (4)
```

Here `r_0=2/F_0(1)` belongs to `[2,2/epsilon]`. No denominator degenerates: `xi_j*q_j=(1+b)R_j F_j(1)/(2(1+b R_j))<=1/2` by `F_j(1)<=1`, `R_j<=1`, and `b>-1`. Consequently `r_j>=2+B_j` and `r_j-xi_j>=r_j/2`.

For `b>0`, telescope `alpha_{j+1}-alpha_j=b R_j alpha_j`. The factor `(1+b)/(1+b R_j)` in `xi_j/(R_j alpha_j)` lies between `1` and `1+b`. This yields

```
(alpha_j-1)/b <= B_j <= (1+b)(alpha_j-1)/b,
xi_j <= (1+b)(1+b B_j).                             (5)
```

For `b=-beta<0`, telescope `alpha_j-alpha_{j+1}=beta R_j alpha_j`; the corresponding factor lies in `[1-beta,1]`, so

```
(1-beta)(1-alpha_j)/beta <= B_j <= (1-alpha_j)/beta,
0<=xi_j<=R_j<=1.                                     (6)
```

At `b=0`, `alpha=1,xi=R,B=s`. Taking `|b|<=1/2`, these give `rho_j=xi_j/T_j <= C(1/T_j+b_+)`, where `b_+=max(b,0)` and `C` is absolute. In particular `rho` is globally bounded independently of schedule length. The elementary estimate `x<=C' log(1+x)` for bounded `x>=0`, summed with `T_{j+1}=T_j(1+rho_j)`, gives `sum_{i<j} rho_i<=C' log T_j`. From (4),

```
r_j=r_0+B_j+sum_{i<j} xi_i^2/(r_i-xi_i),
0<=r_j-r_0-B_j <= C sum_{i<j} xi_i(1/T_i+b_+)
                         <= C(log T_j+b_+ B_j).
```

Thus

```
q_j T_j = 1+O_epsilon(b_+ + log(2+T_j)/T_j),          (7)
```

uniformly, since `r_j>=T_j` and `r_0` is bounded. This is the basic scalar uniformity; on the min-favored side `xi` need not itself be bounded.

## 3. Uniform attraction to the exact ray

Write `y_j(k)=T_j z_j(k)`. From (4), with `rho=rho_j`,

```
y_{j+1}(k)=y_j(k)+rho*[ y_j(k)-(1+rho)y_j(k)^2/2
                                 +(1+rho)theta K_k(y_j) ].       (8)
```

By CDF order `0<=y_j(1)<=...<=y_j(k)`. For `k=1`, (7) bounds `y_j(1)`. Inductively suppose all lower coordinates are uniformly bounded. Then `K_k(y_j)` is bounded, nonnegative, and `theta,rho` are bounded for `|b|<=1/2`. The bracket in (8) is negative once `y_j(k)` exceeds a constant `H` depending only on those bounds. Below `H`, the bracket is bounded above by a constant and `rho` is bounded. This proves a uniform upper bound for coordinate `k` by induction in layers, since `y_0(k)<=1`. Nonnegativity already holds from the actual law.

We next establish the joint-limit attraction `y_j(k)->c_k(0)` uniformly as `|b|->0` and `T_j->infinity`. For `k=1` this is (7). Suppose known for lower coordinates, whose limiting values are nondecreasing. Then `K_k(c)>=0`, and the positive stable root of `f(y)=y-y^2/2+K_k(c)/2` is `c=c_k(0)>=2`. The other root is nonpositive. Fix a sufficiently small `delta>0`. For small enough `|b|` and large enough `T_j>=H_0`, the bracket in (8) differs uniformly from `f(y_j(k))` by as little as desired: use lower-coordinate attraction, `theta->1/2`, bounded `y`, and `rho_j<=C(1/T_j+b_+)`. Moreover `y_j(k)>=y_j(1)>=1`. Thus outside `[c-delta,c+delta]` the bracket has the restoring sign and magnitude at least a constant `h_delta>0`. Enlarge `H_0` and reduce the allowed `|b|` to make every absolute increment at most `delta`. Once in the inner interval, subsequent values stay within `[c-2delta,c+2delta]` by the sign and increment bounds. Before entering, the sign is constant (no jump can skip the interval), and the cumulative signed change is at least `h_delta sum rho_j`. If the inner interval were avoided up to arbitrarily large `T`, this would contradict boundedness, since `sum rho_j>=sum log(1+rho_j)=log(T_end/T_start)`. The first step crossing `H_0` has `T_start<=C H_0` by the global bound on `rho`. Hence entry occurs by a uniform finite threshold of `T`. This proves the claimed joint-limit attraction, with a precise uniform quantifier: for every tolerance there exist `b_*>0,T_*<infinity` working for all schedules and layers satisfying `|b|<=b_*`, `T_j>=T_*`.

By actual CDF order, passing to this joint limit along e.g. critical unit-activity layers yields `c_k(0)>=c_{k-1}(0)`. This closes the lower-coordinate induction, starting with `c_0=0,c_1=2`. In particular `c_k(0)>=c_2(0)=1+sqrt(5)>3` for `k>=2`. The recursively defined `c_k(b)` are analytic in a neighborhood of zero by finite induction: each radicand is at least one at zero, hence strictly positive nearby, and `1+b` is nonzero.

For the improved error estimate let `w_j(k)=c_k(b) q_j`, an exact vector trajectory of (4) because `c_k(b)^2-2c_k(b)=2theta K_k(c(b))`. Let `d_j(k)=z_j(k)-w_j(k)`. The triangular difference identity is

```
d_{j+1}(k)=(1-xi_j(z_j(k)+w_j(k))/2)d_j(k)
             + xi_j theta [K_k(z_j)-K_k(w_j)].        (9)
```

At `k=1`, `d=0`. Inductively let each lower error be `O(T_j^-3)`. Since all coordinates of `z,w` are `O(T_j^-1)`, the quadratic difference is `O(T_j^-4)`, by expanding each product. Choose `3<nu<c_2(0)`. By (7), joint-limit attraction, and analyticity, for all sufficiently small `|b|` and sufficiently large `T_j` the quantity `(T_j z_j(k)+T_j w_j(k))/2` is at least `nu` and uniformly bounded above. Reduce `|b|` and enlarge the threshold so `rho_j` times that upper bound is at most one. The diagonal multiplier in (9) is then nonnegative and at most `1-nu*rho_j`. Thus

```
|d_{j+1}(k)| <= (1-nu*rho_j)|d_j(k)| + C rho_j T_j^-3.
```

Choose `M>=C/(nu-3)`. If `|d_j(k)|<=M T_j^-3`, the RHS is at most `M(1-3rho_j)T_j^-3 <= M T_{j+1}^-3`, by `(1+rho)^-3 >= 1-3rho` for `rho>=0`. Before the threshold, bounded scaled coordinates imply `|d_j(k)|<=C/T_j`, which is `<=C T_*^2/T_j^3`; the step crossing the threshold has `T_{j+1}<=C T_*`. Increasing `M` covers all those steps. The induction now proves (1), multiplying by `alpha_j`. Dividing by `F_j(1)=2alpha_j q_j`, where (7) and the upper bound on `r_j/T_j` give `q_j>=c_epsilon/T_j`, proves the ratio estimate. There is no assumption of a bounded total signed bias in this proof.

## 4. Sum-favored side: reciprocal mesh correction with exact extinction factor

Let `b=-beta<0` and `beta A>=eta`. Formula (6) and `alpha<=exp(-beta A)<=exp(-eta)` yield `B_n=(1-alpha)/beta+O(1)` and `B_n` comparable to `1/beta` (constants depending on `eta`). By (4), boundedness `xi<=1`, and `r_0<=2/epsilon`,

```
r_j = B_j + O_epsilon(1+log(2+T_j)),
r_n = B_n + L_xi + O_epsilon(1),
L_xi = sum_j xi_j^2/(1+B_j).                         (10)
```

For the second identity subtract `xi_j^2/T_j` from each reciprocal increment. Both denominators are at least `T_j/2`, and `|(r_j-xi_j)-T_j|<=C_epsilon(1+log(2+T_j))`. The total difference is bounded by `C sum_j xi_j*(1+log(2+T_j))/T_j^2`, using `xi_j<=1`. This sum is bounded by a constant times the integral of the same integrable envelope on `[1,infinity)`, because successive `T` intervals have length `xi<=1` and the envelope is comparable across each interval. This proves (10) uniformly even as `n` and `A` become unbounded.

For `s_j<=1/beta`, product estimates give `alpha_j=1+O(beta*s_j)` and `alpha_j` bounded below by an absolute positive constant (use `log(1-beta R)>=-2beta R` for `beta<=1/2`). Therefore

```
xi_j=R_j[1+O(beta(1+s_j))],
B_j=s_j+O(beta*s_j(1+s_j)),
1+B_j comparable to 1+s_j.                            (11)
```

The second follows by summing the first at earlier indices, the last by `alpha_i` bounded below and `xi_i>=cR_i`. Hence the early summand difference `|xi_j^2/(1+B_j)-R_j^2/(1+s_j)|` is `O(beta R_j^2)`, by expanding the numerator difference and the reciprocal difference. The sum is `O(1)` because the early intervals have total length at most `1/beta+1`.

For `s_j>1/beta`, (6) applied at the current layer gives `B_j>=c/beta` and `xi_j<=R_j exp(-beta s_j)`. Hence the late sum is bounded by `C beta sum_j R_j exp(-2beta s_j)=O(1)`; compare with the integral, with ratio at most `exp(2beta)` on each activity interval. Consequently `L_xi=L_beta(A)+O(1)`. Also `L_beta<=C+log(1/beta)` because `R_j^2<=R_j` and the left Riemann sum of `1/(1+s)` has bounded mesh error. Combine with (10):

```
r_n=(1-alpha)/beta + L_beta + O_epsilon(1).
```

Inverting, using `1-alpha>=1-exp(-eta)` and `beta*log^2(1/beta)->0`, gives

```
q_n=beta/(1-alpha)-beta^2*L_beta/(1-alpha)^2+O_epsilon,eta(beta^2).
```

The ray error (1) is `O(alpha beta^3)` since `T_n>=c_eta/beta`. Multiplication by `alpha*c_k(-beta)` proves (2). In particular when `beta A->infinity`, the leading fixed-atom decay is `c_k(-beta)*alpha*beta`, not a statement with an unjustified approximate exponential.

## 5. Min-favored side: stationary-relative product and its exponentially precise mesh correction

Let `b=beta>0`, `a=(1+beta)/2`, `u_j=F_j(1)`, `u_*=beta/a=2beta/(1+beta)`. Choose `beta_0` small enough that `u_*<=epsilon/2`. The exact recurrence gives

```
u_{j+1}=u_j-a R_j u_j(u_j-u_*),
u_{j+1}-u_*=(u_j-u_*)(1-a R_j u_j).
```

Because `u_0>=epsilon>u_*`, `u_j<=1`, and `a<1`, all finite layers have `u_j>u_*`, and `u_j` decreases. Define `w_j=1-u_*/u_j` and `v_j=a(u_j-u_*)`, both nonnegative with `w_j<1`. Direct division of the two equations gives the **exact stationary-relative recurrence**

```
w_{j+1}=w_j*(1-beta R_j/(1-R_j v_j))
       =w_j*(1-beta R_j)*(1-h_j),
h_j=beta*R_j^2*v_j/((1-beta R_j)*(1-R_j v_j)).         (12)
```

The denominator `1-R_j v_j` is at least `1-a` uniformly positive for small beta. Also `beta R_j+R_j v_j=aR_j u_j<1`, so `0<=h_j<1`. In particular `w_j<=w_0 prod_{i<j}(1-beta R_i)<=exp(-beta s_j)` and `h_j<=C beta R_j^2 v_j`. This choice of relative coordinate avoids subtraction of two nearly equal leading probabilities.

For `s_j<=1/beta`, the positive product obeys `alpha_j=1+O(beta s_j)` and stays between `1` and `e`. The same estimates (11) hold with positive bias, by the boundedness of the product on this early interval. Since `u_j=2alpha_j q_j`, formula (7) implies, uniformly on the early interval,

```
v_j=(1+beta)*alpha_j*q_j-beta
   =1/(1+s_j) + O_epsilon(beta+log(2+s_j)/(1+s_j)^2).  (13)
```

Indeed `q_j=1/T_j+O_epsilon(beta/T_j+log(2+T_j)/T_j^2)`, and replacing `(1+beta)*alpha_j/T_j` by `1/(1+s_j)` costs `O(beta)`, using (11). The error in (13) is summable against `R_j^2` with bounded total on the early interval: the beta term integrates over length at most `1/beta+1`, and the log term has an integrable envelope, comparable across unit-length intervals. Also `v_j<=C_epsilon/(1+s_j)` early, since beta is at most a constant times `1/(1+s_j)` there.

For `s_j>1/beta`, (12) gives `w_j<=e^-1` and `v_j=beta*w_j/(1-w_j)<=C beta exp(-beta s_j)`. Integrating its exponential envelope over all late activity gives a bounded weighted sum and a square-weighted sum bounded by `C beta`. Therefore

```
sum_j R_j^2 v_j = L_beta(A)+O_epsilon(1),
sum_j R_j^2 v_j^2 = O_epsilon(1).                     (14)
```

In (12), the two factors in the denominator of `h_j` are uniformly bounded away from zero. Expanding their reciprocal around one, with error at most `C(beta R_j+R_j v_j)`, gives

```
sum h_j=beta*sum R_j^2 v_j
        + O(beta^2*sum R_j^3 v_j + beta*sum R_j^3 v_j^2)
       = beta L_beta(A)+O_epsilon(beta),
sum h_j^2 <= C beta^2 sum R_j^2 v_j^2 = O_epsilon(beta^2).
```

The first error uses `beta*L_beta=O(beta log(1/beta))=o(1)`. Uniformly `h_j=O(beta)`, so `log(1-h_j)=-h_j+O(h_j^2)` and `w_0=1-O_epsilon(beta)` imply the product identity

```
w_n = gamma exp(-beta L_beta(A)+O_epsilon(beta))
    = gamma [1-beta L_beta(A)+O_epsilon(beta)].        (15)
```

For the second equality use `beta^2 log^2(1/beta)=o(beta)`. This is a **relative** estimate even for arbitrarily tiny `gamma`, not an absolute error estimate on `w_n`.

Now `gamma<=e^-eta`, and `u_n=u_*/(1-w_n)`. Taylor expansion of the denominator, retaining (15), yields

```
u_n/2= beta/((1+beta)(1-gamma))
      - beta^2*gamma*L_beta/((1+beta)(1-gamma)^2)
      + O_epsilon,eta(beta^2*gamma).                  (16)
```

The remainder in the reciprocal expansion is `O_eta(gamma^2 beta^2 log^2(1/beta))` before multiplying by beta, and so is indeed within the stated bound after multiplication. Crucially, the ray error in (1) is also exponentially small. Let `alpha=prod_j(1+beta R_j)` now denote the positive-bias growth multiplier. For `beta<=1/2`, `log(1+beta R)>=beta R/2`, hence `alpha>=exp(eta/2)`. By (5), `B_n>=(alpha-1)/beta>=c_eta alpha/beta`, giving `alpha/T_n^3<=C_eta beta^3/alpha^2`. For each `x=beta R_j in [0,1/2]`, `(1+x)^2(1-x)=1+x(1-x-x^2)>=1`. Multiplying over all layers yields `alpha^2 gamma>=1`, hence `alpha/T_n^3<=C_eta beta^3 gamma`. Combine (16) with (1) to obtain (3). No finite upper bound on the signed window was used.

## 6. Consequences and the exact stationary CDF

For ordinary depth, the early mesh is a harmonic sum up to the smaller of `n` and approximately `1/beta`; when `beta n>=eta`, it equals `log(1/beta)+O_eta(1)`. For `beta A->infinity` on the sum-favored side, (2) gives `F_n(k)/(alpha beta)=c_k(-beta)+O(beta log(1/beta)+alpha)`; its second-order term is explicit in the exact multiplier. On the min-favored side, (3) can be rewritten as a stationary CDF plus a transient:

```
F_n(k)-c_k(beta)*beta/(1+beta)
 = c_k(beta)*beta*gamma/((1+beta)(1-gamma))
   - c_k(beta)*beta^2*gamma*L_beta/((1+beta)(1-gamma)^2)
   + O(beta^2*gamma).
```

In particular the fixed-integer stationary CDF is exactly `c_k(beta)*beta/(1+beta)` for each fixed small beta and infinite total activity. This is also the exact positive stationary root for all `0<beta<=1` (no smallness for the stationary assertion alone) when starting from unit input. Here is an elementary argument independent of the error estimates: let `T` be the binary min/sum CDF map. It preserves CDF order by independent monotone coupling. Initially `T F_0<=F_0`, and if `T F<=F`, then `T[(1-R)F+R T F]<=T F<=(1-R)F+R T F`. Thus `F_j` decreases pointwise and has a limit `F_infty`; its finite-coordinate updates have continuous residuals. Infinite activity forces every residual to be zero, since an eventually nonzero negative residual bounded away from zero would force an unbounded decrease. For `beta<1`, `F_j(1)>=u_*` by the scalar recurrence; at `beta=1` min-only gives `F_j(1)=1`. The stationary quadratic in each coordinate therefore has the unique strictly positive root

```
F_infty(k)=[beta+sqrt(beta^2+(1-beta^2)K_k(F_infty))]/(1+beta).
```

Induction gives the displayed stationary ray for every `k`. This defines a proper CDF, not a defective limit: put `ell=lim_{k->infinity}F_infty(k)>=u_*>0`. The convolution of its nonnegative finite-atom masses has total mass `ell^2`, so `K_k(F_infty)->ell^2` by monotone summation. The stationary equation then yields `beta*ell*(1-ell)=0`, forcing `ell=1`. This stationary-root derivation is supplied as context and not separately claimed as novel.

## 7. Verification scope

[LongWindow68.lean](../sims/LongWindow68.lean) checks eleven exact rational identities/inequalities with standard Lean axioms only, including the stationary-relative multiplicative correction, its contraction, both clock induction steps, and the arbitrary-list inequality `alpha^2 gamma>=1`. [FixedAtom68.lean](../sims/FixedAtom68.lean) gives the prior normalization, exact ray, reciprocal update and cubic comparison checks. These are exact checks of the finite algebra, not Lean formalizations of the asymptotic analytic estimates or probability laws. The proofs above are conventional. The result is a fixed-threshold companion; it neither claims the unresolved unbounded-window bulk correction nor increases the verified original count.
