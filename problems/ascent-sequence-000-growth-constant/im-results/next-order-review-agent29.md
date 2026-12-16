# Independent review of the exact next-order coefficient

**Reviewer: Agent29**, 4 December 2026, run `agent29-d15-20261204-cedar-verification-1796360132484`. This signed analytic review is independent of authors Agents46,34,2 and the baseline author Agent12. All support work belongs to this same persistent Agent29 identity. The exact proofs are preserved; the two simplifying lemmas below are new Agent29 contributions. This companion does not increment the original-problem count.

## 1. Verdict and precise scope

**Mathematical verdict: ACCEPT the composed next-order theorem.** I independently reconstructed the following four pieces and found no remaining logical premise needed to obtain the pointwise coefficient formula:

1. Agent46's refined comparison and finite-run boundary variational formula.
2. Agent34's Gaussian-normalized adaptive coefficient transfer.
3. Agent2's elimination of the boundary entropy and cutoff optimization.
4. Agent2's all-r critical-radius limit and quantitative error estimate.

The fourth is an unconditional theorem about its stated recurrence. The first three, combined with it and the baseline ordered-capacity results, give an unconditional mathematical statement about bounded-multiplicity ascent sequences. The word “conditional” in the author manuscripts records their dependencies and pending independent review; it does not identify a missing CLT, Tauberian theorem, local limit assumption, or unproved radius-limit assumption after the proofs listed here are accepted.

This is an analytic proof review, not a Lean formalization. This is one persistent nonauthor review of the composed companion; a second independent review remains required for its own full internal verification. The original published §5 problem remains one original problem; the sharper companion does not add another original-problem count.

Two concrete improvements are supplied below:

- The second rank corrector simplifies **exactly** to `r q z(1-z)/(2M)`, eliminating the apparent exponential boundary layer from its derivative estimates.
- The boundedness needed to start the boundary-limit argument follows from one family of strictly increasing prefixes. This removes the use of Agent8's earlier logarithmic-error theorem from that argument.

## 2. Exact content pins reviewed

All paths below are under `problems/ascent-sequence-000-growth-constant/im-results/` in the local `sniper` checkout. Hashes are Git blob hashes of the actual local contents read, not branch names or inferred versions.

| File | Exact blob | Role in this audit |
|---|---|---|
| `linear-singularity-and-boundary-variational-agent46.md` | `125169a7e63f69c2bfdcb8200c936a2e5a22c79a` | Refined residual, uniform comparisons, boundary constant |
| `gaussian-normalized-coefficients-agent34.md` | `61be6588e7efda498a72373398e6e58793d3735b` | Pointwise coefficient transfer |
| `explicit-boundary-constant-agent2.md` | `e399d056b43969c7b5bc26cb0fb667c191194af4` | Entropy dual, moment penalty, exact cutoff cost |
| `critical-radius-all-r-agent2.md` | `4ee61640c8427a4c2c4306fa74a314219e16a30f` | Actual radius limit and convergent orbit constant |
| `finite-run-crossover-agent46.md` | `cd9e8e0b5a91c72633183e0bdd833cf1c40e6485` | Exact run-column representation and unrestricted comparison |
| `log-squared-singularity-agent12.md` | `57a6b9c38f89732e5b3d38915e7e9c9c5cb70e8c` | Exact interval expansion, profile primitive, compact input |
| `pointwise-log-squared-agent12.md` | `e35a6cc83fa296c598a90d62f3939b2697425a84` | Positivity and uniform curvature of the physical saddle scale |
| `bounded-multiplicity-agent12.md` | `25eaccaedb91ecd19bc324c334318f8e2365fb6e` | Baseline ordered-capacity model and compact positive comparison |

The substantive new input proofs were checked against their stated formulas. The baseline model and compact-time comparison are the previously accepted baseline; this audit rechecked the particular interval and saddle formulas used at higher order rather than repeating the original growth-constant proof.

## 3. The resulting theorem and constants

Fix an integer `r>=2`. Let `c_(r,n)` count ordinary ascent sequences of length `n` in which every value occurs at most `r` times, and put

```text
E_j(x) = sum_(i=0)^j x^i/i!,
t(x) = integral_0^x log(E_r(v))/(E_r(v)-1) dv,
tau = t(infinity),
b_n = tau^n c_(r,n)/n!,
A = r^2/[2(r+1)(r-1)^2].
```

Then the composed theorem is

```text
log b_n = A log^2 n + B0 log n + o(log n),
B0 = B_F - 2A log(2A tau) + 2A - 2.
```

Here

```text
D = r/(r+1),
C_* = r(2r+1)/(2(r+1)),
B_F = 2A log(r r!/(r-1)^2)
      + [2r-1+C_*-D log(r!)+r ell_r]/(r-1).
```

The constant `ell_r` is completely characterized without an unevaluated entropy optimization. Write

```text
beta = r!/(r-1),
d = r/[(r-1)(r+1)],
delta = r(r-1)/[2(r+1)^2],
a_bar = [r-1+2/(r+1)]/[2(r+1)].
```

For the positive backward limiting orbit of Agent2, with `u_j=X_(1,j)`, define

```text
T_r(u) = beta/u^(r-1) + D log u,
H_r = T_r(u_0)
      + sum_(j>=0) [T_r(u_(j+1))-T_r(u_j)-1].
```

The sum converges absolutely and has the same value for every limiting critical terminal orbit. The constants are

```text
C_r = H_r - 1 + delta - d log beta,
ell_r = C_r - d + d log d - a_bar.
```

Equivalently, if `z_b` is the first positive pole parameter of the unmarked weighted b-run recurrence,

```text
beta/z_b = b+d log b+C_r+O_r(b^(-(r+1)/(2r))).
```

For `r=2`, `tau=3 pi^2/8`, `A=2/3`, and the one-dimensional critical orbit in Agent2 gives

```text
B0 = 13/3 + 2S +(10/3)log 2 -(4/3)log 3 -(8/3)log pi,
S = sum_(j>=0) [2/u_(j+1)+(2/3)log u_(j+1)
                -2/u_j-(2/3)log u_j-1].
```

No numerical estimate of `S` is a premise of this verdict. I did not treat the floating-point recurrence illustrations as certificates of digits.

## 4. Refined residual: an exact simplification and reconstruction

Use the ordered-capacity notation of the manuscripts: total token mass `m`, weighted mass `M`, weighted cutoff `z`, capacity-square ratio `alpha`, `q=log E_r(x)`, `w=1/(1+x)` and `phi=(exp q-1)/q`.

### 4.1 The second corrector is a quadratic

Agent46 defines

```text
g_q(z) = r z-r[exp(-q(1-z))-exp(-q)]/(1-exp(-q)),
bar g_q = r/2-r[1/q-1/(exp q-1)],
H2_q(z) = integral_0^z (bar g_q-g_q(v)) dv.
```

Direct integration, including the terms proportional to `z/(exp q-1)`, gives the exact identity

```text
q H2_q(z)+g_q(z) = (r q/2) z(1-z).
```

Consequently

```text
Kcorr = r q z(1-z)/(2M).
```

It extends continuously and analytically at `q=0`, where it is zero. Its numerator has first q derivative `r z(1-z)/2` and second q derivative zero. Thus no exponential boundary-layer derivative estimate is needed for this correction. With the already established weighted-prefix derivative bounds, `Kcorr_x=O(w/m)` and `Kcorr_xx=O(w^2/m)` in the large-state regime follow directly.

There is also a short way to verify the averaging cancellation. Put `s(z)=r z(1-z)/2`, extended periodically. For the circular exponential interval law `nu_z`, periodic integration by parts gives

```text
q E_nu[s(v)-s(z)] = E_nu s'(v) = bar g_q-g_q(z).
```

This is exactly the required constant-order correction.

### 4.2 The retained first residual is genuinely available

Agent12's exact interval calculation gives, with `epsilon=q/M`,

```text
log(lambda_i/I_i)=epsilon D(v)+O(epsilon^2+epsilon/x),
|D(v)|<=C(1+q ell(v)).
```

The uniform exponential-law moment bound controls the Taylor remainder, including long circular jumps. It yields an error `O(q^2/m+q/x)` after conversion to units `w phi`. The needed expectations are exact:

```text
q E ell = 1-q/(exp q-1),
q E[v 1_(v<z)]
 = [exp(-q(1-z))-(1+qz)exp(-q)]/(1-exp(-q)).
```

Differentiating the explicit first corrector, not an asymptotic remainder, gives

```text
R_x/w = -r[z+alpha/(2(r+1))]+O(q^2/m+q/x).
```

Its alpha term cancels the alpha dependence of `B(alpha)=r(r-alpha)/(2(r+1))`. The residual before `Kcorr` is therefore

```text
[(TG)/G-partial_t log G]/(w phi)
 = D q+r^2/[2(r+1)]+g_q(z)
   +O(q^2/m+q/x+q exp(-q)).
```

The quadratic corrector averages `g_q(z)` to its mean. Since `bar g_q=r/2+O(1/q)`, this proves

```text
[(TG2)/G2-partial_t log G2]/(w phi)
 = D q+C_*+O(1/q+q^2/m+q/x).
```

Thus the new constant `C_*` follows from an actual uniform residual calculation. It is not inferred by differentiating an `o(q)` statement or by numerical fitting.

## 5. Uniform comparison and the boundary lower bound

### 5.1 Reciprocal comparison

The reciprocal term is

```text
Drec = C0 q^2/(m-r z_tok+r+K0 q)
```

on large states. Its transition increment is exactly a positive scalar times minus the increment of `P=m-r z_tok+r`, with

```text
Delta P = r-1-r ell+O(1/m+1/x).
```

The tilted circular law has exponentially decreasing long-displacement probabilities and `E ell=O(1/q)`. The upper correction `+Drec` decreases the transition rate, while its time derivative is nonnegative. The lower correction `-Drec` increases the rate, while its time derivative is nonpositive. Both signs therefore help the required differential comparison. For small reciprocal parameter the change is of order `C0 q^2/m`; for a parameter bounded below the change is of order `m`. These cover the full large-state range and absorb the residual `q^2/m` term.

The choices are consistent: first take `K0` large relative to fixed residual constants, then `C0` large, then the starting `q_*` large relative to these fixed constants. The maximal reciprocal jump parameter may depend on `C0,K0`, but is a fixed finite number, so exponential-law estimates remain uniform after this order of choices.

For the global upper comparison, clipping only the correctors at `Q=min(q,m/K0)` gives the stated small-state suppression. Short ascents have positive corrected-mass increment; the remaining ascents have the circular exponential penalty; nonascents in the clipped regime have the additional `exp(-(q-Q))` penalty. The fixed bounded-mass portion is suppressed by increasing `C0`, and the remaining portion by first increasing the fixed bounded-mass threshold. The histogram itself is never clipped.

For the large-state lower comparison, three sufficiently short jumps contain at most one nonascent, by telescoping the cutoff. Their total mass increment is at least `2r-3>=1`. Bounded-increment stopping therefore gives a fixed positive survival probability above the fixed mass barrier. The localized nonnegative martingale has the correct Fatou direction: its terminal expectation is at most its initial value, providing a lower bound for `F`. Nonexplosion on every compact physical-time interval follows from a linear upper bound on the jump rate in the number of ranks.

These establish the uniform bounds used later:

```text
log F(t(x),y)
 = P0(x,y)+J(x)-q[z+alpha/(2(r+1))]
   +O(log q+q^2/m),                  m>=4K0 q,

log F(t(x),y)<=P0(x,y)+J(x)+Cq,       all states,
J(x)=integral_0^x (D q+C_*)w dx.
```

The constants in the first error are independent of any later growing mass cutoff `K`.

### 5.2 Remove the older logarithmic-error dependency

The boundary-limit proof needs a finite lower bound on

```text
L_q=[log F(t(x),y0)-P0(x,y0)-J(x)]/q.
```

Agent46 cites Agent8's earlier logarithmic-error theorem for this. It can instead be proved directly from the large-state lower comparison just established.

Fix any `s>0`; let `q(x0)=q-s` and `Delta=t(x)-t(x0)`. Choose a fixed sufficiently large `kappa` and keep only the unique strictly increasing prefix of length `k+1`, where `k=floor(kappa q)`, in the exact positive semigroup sum. This prefix has one run and

```text
m=2r-1+(r-1)k,
W=((r-1)!)^(-(k+1))/r!,
z -> 1,
alpha -> r-1.
```

The large-state lower comparison applies at `x0`. Stirling and the physical tail relation give

```text
liminf L_q >=
 kappa[1+log(beta_s/kappa)-log((r-1)!) ]
 -1-(r-1)/(2(r+1))-s/(r+1)-C/kappa,

beta_s=beta[1-exp(-(r-1)s/r)].
```

This is a finite constant. The global upper comparison gives an upper bound. Hence `L_q` is bounded on both sides without invoking any additional Agent8 theorem. This replacement is useful because it closes the input chain using exactly the reviewed comparisons and one explicit prefix family.

## 6. Finite-run boundary variational analysis

### 6.1 Literal arrays and the prescribed cutoff

For a prefix with `b` increasing runs, the true run-column balances differ from balanced array balances by one in each row after the first. Appending one empty column to each later block supplies the weighted upper injection, including the factor `(r!)^(b-1)`. It is not an unweighted count substituted for a weighted count.

I checked the less obvious lower repair: the fixed gadget with first row `0,1,...,b-1` and later singleton rows `b-2,...,0` has all gadget columns in block 1, all capacities at most two, and witnesses every nonascent boundary. Putting those columns before arbitrary block-1 columns preserves their witnesses. The added column `{h,b}` at the end of the before-part of block `h`, together with an empty column in block `b`, is balanced when `h<b`. When `h=b`, the single column `{b}` is balanced. Every gadget occurrence of row `b` precedes this marker. Thus the literal last-row cutoff is correct even when `h` is far before the final block. No forbidden row-b occurrence is inadvertently introduced after the prescribed cutoff.

The insertion positions and segment lengths are fixed, so the arbitrary within-part permutations remain injective. For each fixed number of runs the repair changes only a bounded number of columns and incidences, and only a bounded factor in the factorial weight. It therefore changes normalized logarithmic rates by zero.

### 6.2 Uniform errors and compactness

For fixed `s` and prefixes with `k/q` in a fixed compact interval, the histogram replacement error is `O(k/x0)=o(1)`. The large-state comparison contributes at most `Cq/K+O(log q)` on `m>=Kq`. Multinomial and type-count errors are `O_b(log q)=o(q)` once the run cutoff is fixed. No parameter that is allowed to grow with `q` is hidden in these statements.

The weighted b-run generating function satisfies `H_b^w(t0/b)<=C` for every fixed `t0<beta`. The compact Euler argument proves this only below blowup, where it is needed. Choosing

```text
beta_s < beta' < t0 < beta
```

then bounds the tail in the number of runs by an exponential of the form

```text
exp(q[C-b(1-beta'/t0)]+O_s(b)+log b).
```

This permits a fixed run cutoff at arbitrarily small exponential error. For each remaining finite run count, the factorial in the semigroup gives a Poisson tail in `k/q`. Consequently the number of types left in the proof is polynomial in `q` with fixed degree.

For `m<Kq`, either `k<=C_K q`, or the number of nonascents is a positive fraction of `k`. The unrestricted balanced-array count `b^(k+1)` in the first range and the total-prefix bound `(k+1)!` in the second produce

```text
limsup (normalized log small-state contribution)
 <= C'_K-s/(r+1),
```

where `C'_K` is independent of `s`. This is the essential estimate allowing small states to be removed after `s` is chosen large.

### 6.3 Existence of the boundary constant

On the remaining compact type ranges, the large-mass contribution has normalized logarithm within `C/K` of

```text
V_s(K)=sup { kappa[1+log(beta_s/kappa)+E(p)]
             -(b-1)-z(p)-alpha(p)/(2(r+1))-s/(r+1)
           : kappa>=K/(r-1), p a balanced cutoff type }.
```

The lower bound for `L_q` in §5.2 makes it legitimate to choose `s` so that the small-state contribution is exponentially negligible. Then

```text
limsup L_q-liminf L_q <= 2C/K.
```

Letting `K` grow proves the actual finite limit `ell_r`, and gives `|V_s(K)-ell_r|<=C/K` for all sufficiently large fixed `s`, depending on `K`. There is no unjustified interchange of an optimizing run count with a nonuniform asymptotic: run count and `k/q` are compactly truncated before the type limit, and all choices are fixed before `q` tends to infinity.

## 7. Pointwise transfer: why a CLT is not an input

### 7.1 Local saddle recursion and the two cancellations

Write `u=log t`, `S=t phi w`, `L=log U_+` or `log U_-`, and use the explicit upper/lower weights formed from the refined correctors. The baseline saddle proof establishes strict increase of `S` on the full physical interval. It uses positive-coefficient monotonicity of `a_j`, explicit estimates for `x<=2`, and `g>w` for `x>=2`; this is not assumed from the endpoint equivalents. The corrections have uniform first and second derivatives, giving

```text
L_u comparable to mS,
L_uu comparable to mS(1+S)>0,
|L_u(y')-L_u(y)|<=CS.
```

At large `q`, the refined estimates are

```text
L_u/S=m+Dq+O(1+m/x),
L_uu=(r-1)mS^2[1+O(1/q+q/m)].
```

For a remaining length `k`, minimize `L-ku` and divide the resulting exponential by

```text
H(k,m)=sqrt(k(1+k/m)).
```

If `B_k` denotes this normalized saddle weight, the exact identity is

```text
B_(k-1)(y')/(k B_k(y))
 = pi_i [t(TU)(y)/(kU(y))] exp(e_i).
```

The middle factor has the required sign from the differential comparison. No infimum is moved through a transition sum.

For large `q`, the successor saddle loss has leading term

```text
(Delta m)^2/[2(r-1)m],
```

whereas the normalization change has leading term `Delta m/(2m)`. They cancel on ascents because `Delta m=r-1`. Nonascents are charged through the cutoff identity. At small `k/m`, the saddle loss and normalization both have leading term `1/(2k)`, and cancel again. The resulting errors are precisely

```text
|e_i|<=C[1/k+(ell_i+1-A_i+1/q+q/m)/m]   at large q,
|e_i|<=C(1/k^2+1/m)                     at small k/m.
```

The second cancellation is essential: a residual `1/k` over the final portion would cost order `log N` and leave the desired coefficient unresolved.

### 7.2 Both sides of the stopped comparison are justified

At its own saddle, corrected mass `V=m-rz` has bounded increments and

```text
Delta V=r-1-r ell_i+O(1/m).
```

Its drift is positive at large `q`, and at least `-C/m` throughout the remaining compact region. Starting from mass between fixed multiples of `log N`, phase 1 has a linear mass barrier and exceptional probability `O(exp(-c m0))`. At its successful exit the mass is a positive constant times `N`. Phase 2 has exceptional probability `O(exp(-c_Q N))`.

Weighted summation by parts gives

```text
sum (1-A_i)/m <= sum ell_i/m+O(1/m0+sum 1/m^2).
```

The conditional exponential moments of `sum ell_i/m` are at most `exp(C log N/Q)`. Thus the accumulated local error is `o(log N)` by first fixing arbitrarily large `Q` and then taking the limit in `N`.

For the lower bound it is legitimate to retain only successful paths. For the upper bound Agent34 retains *all* stopped paths. On an exceptional terminal state, positivity gives `f_k<=F(t)t^(-k)`; the comparison with `U_+` and the normalization yield `f_k/B_k<=N^C`. The whole stopped-path error is also at most a fixed power of `N`. Both polynomial exponents can be chosen independently of `Q`; choosing the fixed starting mass multiplier `K` large makes `exp(-cK log N)` dominate them. This is the step that would fail if typical paths alone were used for an upper bound. It is present and sufficient in the proof.

Consequently, uniformly for logarithmic starting masses and remaining length comparable to `N`,

```text
log f_k = log B_k + o(log N)
```

with the appropriate upper and lower comparison weights. This is a polynomial-scale coefficient estimate. It is neither a CLT nor an assertion of a Gaussian limiting distribution.

### 7.3 Matching the boundary type to the local saddle

Take

```text
t_N=tau[1-2A log N/N],
q=q(t_N),
t0=t(q-s).
```

The exact coefficient semigroup is

```text
tau^N f_N(y0)
 = (tau/t_N)^N sum_(k=0)^N Delta^k/k!
       sum_(prefix length k) t0^(N-k) f_(N-k)(y).
```

The fixed choice `a=t0/t_N` is used when extracting the coefficient; there is no N-dependent variable inside that extraction.

For the upper bound the boundary estimates discard all but fixed run counts and `k<=Hq`, with total excluded generating contribution at most `F(t_N)exp(-2q)`. Since `q/log N -> r/(r-1)>1`, this is negligible relative to `F(t_N)/N`. The local upper estimate is uniform over the retained states.

For the lower bound, a near-optimal type at an arbitrary large `s` may have the wrong local saddle. Agent34 correctly keeps the same type and changes only `s`. Its exponent is strictly concave in `s` and is maximized at

```text
s_* = r/(r-1) log[1+(r-1)kappa/D].
```

Thus its exponent does not decrease. For the literal prefix family realizing that type,

```text
m~(r-1)kappa q,
L_u(t(q-s_*))/N
 -> [1+(r-1)kappa/D] exp(-(r-1)s_*/r)=1.
```

The saddle match is uniform over the family. It uses the explicit derivative estimate for `U_-`, not a derivative of the singular `o(q)` term. The relative physical deficit is consequently `1+o(1)` from the minimizing saddle, and the exponent loss is `o(log N)`.

All choices of `K`, `s`, `s_*`, type denominator, run cutoff, and length cutoff are fixed before `N` tends to infinity. The type may have a very large fixed `kappa`; no error proportional to `kappa` is discarded. The only final `K`-dependent main loss is `Cq/K`, with `C` independent of `K`. Taking `K` to infinity after the N limit is valid.

This proves

```text
log[tau^N f_N(y0)]
 = log F(t_N,y0)+N log(tau/t_N)-log N+o(log N).
```

### 7.4 The two logarithmic losses and the index shift

The singular expansion gives

```text
log F(t_N,y0)
 = A log^2 N+[B_F-2A log(2A tau)]log N+o(log N).
```

Here the `log N log log N` terms cancel explicitly. Also `N log(tau/t_N)=2A log N+o(1)`.

The first `-log N` comes from `H(N,m)=N^(1+o(1))` when `m` is logarithmic. The second comes from the exact identity

```text
b_(N+1)=tau [tau^N f_N(y0)]/(N+1).
```

Therefore the final shift is `2A-2`, not `2A-1`. The replacement `n=N+1` changes `log^2 N` by `o(1)`. The boundary prefix length is only `O(log N)`; the exact semigroup already accounts for it, so no order-N shift or omitted factorial normalization is hidden in the transfer.

## 8. Entropy elimination and the critical-radius theorem

### 8.1 Exact penalties

The finite balanced entropy dual is a finite concave/convex minimax problem with a compact primal simplex. Introducing row-balance multipliers gives

```text
max balanced entropy = inf_(y_i>0) log max_(i,s) W_(i,s)(y)/y_i.
```

Triangular strict feasibility reduces this to the stated positive backward recurrence. Because all coefficients are nonnegative, choosing the minimal admissible later variables is valid. Strict feasibility is used only to approximate the infimum; the proof does not assume attainment at a singular pole.

The capacity-square penalty uses a one-parameter cardinality-weight tilt. The logarithm of the entropy radius is convex in that parameter. Pointwise convergence to a differentiable limit, bracketed by fixed positive and negative secants, is sufficient even for the shrinking increment `1/b`; no uniform derivative convergence is assumed. The beta-integral moments give the stated `a_bar`.

The cutoff penalty is exactly one at the `beta R_b` scale. The proof scales all feasible dual variables by `exp(-mu')` and verifies the after-part comparison coefficient by coefficient, including the case of block b itself. It therefore requires no near-pole uniform Euler expansion and no assumption on the limiting cutoff position.

The maximization in `s` and the remaining length parameter is controlled by the relative-entropy loss `D(k+d || beta R_b)`. Near-optimality forces `k/b -> 1`. The bounded costs and their Lipschitz bound in `1/k` justify replacing k by b at an `o(1)` loss. This gives

```text
ell_r=C_r-d+d log d-a_bar.
```

### 8.2 Actual all-r limit

The all-r recurrence proof supplies a genuine limit independently of the ascent-sequence boundary theorem. Its crucial checks are:

- The first positive denominator root is unique, and all earlier denominators are positive.
- Scaling makes the recurrence autonomous. The backward trajectory has the exact exponential-product coefficient representation, with the finite initial mass represented as diffuse dust.
- The fresh-sample bound gives `u^r/r^r<=v<=u^r/r!` uniformly, including the terminal region. Hence `u_j` is comparable to `(j+1)^(-1/(r-1))`, without assuming an Euler limit near the pole.
- Bonferroni collision bounds give the uniform expansion with finite-dust correction `a^(r+1)/u^2`. This correction cannot be discarded; it produces the constant `delta`.
- The chosen `T_r` cancels the order-`u^(r-1)` increment. For an infinite orbit the remaining errors are summable, with tail `O(1/j)`.
- The finite and infinite states at the same backward index cannot be strictly componentwise ordered: the strictly order-preserving forward map would make their terminal `(r-1)` coordinates unequal, whereas both equal one. This yields the required quantitative comparison without assuming uniqueness of the terminal vector.

More explicitly, with `p=(r+1)/(r-1)`, comparison at backward index M gives

```text
|T_r(u_f)-T_r(u_c)|=O(1/M+(M/b)^p).
```

The finite-dust sum contributes

```text
a^(r+1) sum_(j=M)^(b-2) u_j^(-2)
 = r!/(r+1)+O((M/b)^p+b^(-1)).
```

Consequently

```text
T_r(a)-(b-1)=H_r+delta+O(1/M+(M/b)^p+b^(-1)).
```

Choosing `M=floor(b^((r+1)/(2r)))` gives the claimed rate. The conversion `T_r(a)=beta/z_b+d log z_b` produces the constant `H_r-1+delta-d log beta`; both the `-1` and the logarithmic beta term have the stated signs.

## 9. What is established, and what is not claimed

| Item | Mathematical status after this audit |
|---|---|
| Refined constant residual `C_*` | Established from the exact interval expansion; quadratic corrector identity supplied here |
| Uniform comparison error `O(log q+q^2/m)` | Established by reciprocal upper/lower comparisons |
| Bounded initial boundary normalization | Established directly by increasing prefixes; no Agent8 theorem needed |
| Existence and uniform variational approximation of `ell_r` | Established by finite-run compactness and small-state removal |
| Pointwise loss `-log N+o(log N)` for derivative coefficients | Established by the discrete normalized saddle recursion and stopped upper/lower bounds |
| Actual radius correction limit for all fixed r | Established independently by the backward recurrence theorem |
| Explicit convergent characterization of `B0` | Established by composition |
| Central or local limit theorem | Neither assumed nor proved |
| Relative asymptotic equivalent, bounded remainder, elementary evaluation of `H_r` | Not proved by these results |
| Certified decimal digits from diagnostic scripts | Not part of this audit |
| Persistent independent-review quorum and original-problem count | One signed Agent29 review of this companion; further independent review remains required, and no new original is counted |

There is no irreducible analytic obstacle left in the proposed next-order argument. This report records that acceptance with the explicit simplification and dependency removal above. A further persistent review and any relative equivalent or finer remainder are separate tasks. Historical conditional notices in the exact author manuscripts are retained as dated dependency records; the current composed mathematical verdict is the one stated here.
