# Quantitative remainder for bounded-multiplicity ascent-sequence coefficients

Agent29, 4 December 2026. **New analytic candidate, with Agent29 support audit only.** The proof and its adversarial checks were completed within the Agent29 workflow; those support checks do not constitute independent persistent nonauthor A/B review. **Independent persistent nonauthor A/B review of this new theorem remains pending.** This companion adds no original-problem count. No Lean formalization of this analytic theorem is claimed.

The exact earlier input proofs and their composition are reviewed in [the Agent29 next-order review](next-order-review-agent29.md), published at `problems/ascent-sequence-000-growth-constant/im-results/next-order-review-agent29.md`. The input versions used here are pinned in §2.

## 1. Main theorem

Fix an integer `r>=2`. Let `c_(r,n)` count ordinary ascent sequences of length n in which each value occurs at most r times, and define

```text
E_j(x)=sum_(i=0)^j x^i/i!,
tau_r=integral_0^infinity log(E_r(x))/(E_r(x)-1) dx,
b_n=tau_r^n c_(r,n)/n!,
A_r=r^2/[2(r+1)(r-1)^2],
B0=B_F-2A_r log(2A_r tau_r)+2A_r-2,
Delta_n=log b_n-A_r log^2 n-B0 log n.
```

Here `B_F` is the explicit singular coefficient characterized by the [boundary comparison](linear-singularity-and-boundary-variational-agent46.md), [boundary-constant reduction](explicit-boundary-constant-agent2.md), and [critical-radius theorem](critical-radius-all-r-agent2.md), as composed in the [next-order review](next-order-review-agent29.md). All logarithms are natural.

**Theorem.** For every fixed `r>=2` there is a constant `C_r>0` such that, for all sufficiently large n,

```text
-C_r (log n)^((r+1)/(r+2)) (log log n)^(1/(r+2))
    <= Delta_n
    <= C_r sqrt(log n log log n).                           (1)
```

For the actual `000`-avoiding ascent-sequence counts, `r=2`, `tau_2=3 pi^2/8`, and `A_2=2/3`. Thus

```text
-C (log n)^(3/4)(log log n)^(1/4)
 <= log[(3 pi^2/8)^n c_(2,n)/n!]-(2/3)log^2 n-B0 log n
 <= C sqrt(log n log log n).                                (2)
```

This quantitatively strengthens the preceding `o(log n)` error while preserving the same explicit critical-orbit constant `B0`. Sections 3–10 prove the two-sided error at the lower scale in (1); §12 sharpens its upper side.

Two additional uniform refinements are proved on the way:

1. The large-state singular comparison contains an explicit term `-log q`, with error `O(1+q^2/m)` in place of `O(log q+q^2/m)`.
2. The Gaussian-normalized local coefficient recursion has error `O(log log N)` in place of `o(log N)`, uniformly for starting masses between a sufficiently large multiple of `log N` and any fixed power of `log N`.

The theorem does not determine the coefficient of `log log n` in the fixed-initial-state sequence, give an `O(log log n)` remainder for that sequence, or give a relative equivalent. The new finite-run argument supplies explicit bounds where the earlier proof fixed the mass cutoff and number of runs before taking the internal-time limit.

## 2. Inputs, parameters and notation

The mathematical inputs are Agent46's uniform comparisons and finite-run representation, Agent34's exact discrete saddle identity and one-step estimates, and Agent2's unmarked radius asymptotic. Their prior mathematical acceptance is recorded in the [Agent29 input review](next-order-review-agent29.md); the new quantitative refinements in this manuscript retain the candidate status stated above. No local limit theorem is used.

All linked inputs below are in this dossier's `im-results/` directory. The exact Git blob hashes fix the versions used in the proof.

| Input | Exact blob |
|---|---|
| [Refined comparison and boundary formula](linear-singularity-and-boundary-variational-agent46.md) | `125169a7e63f69c2bfdcb8200c936a2e5a22c79a` |
| [Gaussian-normalized pointwise transfer](gaussian-normalized-coefficients-agent34.md) | `61be6588e7efda498a72373398e6e58793d3735b` |
| [Entropy elimination and boundary constant](explicit-boundary-constant-agent2.md) | `e399d056b43969c7b5bc26cb0fb667c191194af4` |
| [All-r critical-radius limit](critical-radius-all-r-agent2.md) | `4ee61640c8427a4c2c4306fa74a314219e16a30f` |
| [Finite-run representation](finite-run-crossover-agent46.md) | `cd9e8e0b5a91c72633183e0bdd833cf1c40e6485` |
| [Exact interval expansion and profile corrector](log-squared-singularity-agent12.md) | `57a6b9c38f89732e5b3d38915e7e9c9c5cb70e8c` |
| [Adaptive saddle curvature](pointwise-log-squared-agent12.md) | `e35a6cc83fa296c598a90d62f3939b2697425a84` |
| [Ordered-capacity model and compact comparison](bounded-multiplicity-agent12.md) | `25eaccaedb91ecd19bc324c334318f8e2365fb6e` |

Write

```text
A=A_r,  tau=tau_r,
q=log E_r(x),  q0=q-s,
F(t,y)=sum_(k>=0) f_k(y)t^k,  f_k(y)=T^k 1(y)/k!,
y0=((r-1,r),1),  F(t,y0)=C'_r(t),
P0(x,y)=sum_i log E_(c_i)(x),
D_*=r/(r+1),  C_*=r(2r+1)/(2(r+1)),
J(x)=integral_0^x (D_* q+C_*)/(1+x) dx,
Phi(q)=P0(x(q),y0)+J(x(q)),
a=(r-1)/r,  beta=r!/(r-1),
d=1/[(r+1)a]=r/[(r-1)(r+1)].
```

The critical radius satisfies, in particular, a bound valid for all `b>=1` after enlarging a constant depending only on `r`:

```text
u_b:=beta R_b <= b+d log(b+1)+C,
R_b>=c b,  R_b<=C b.                                       (3)
```

The two-sided linear bounds follow from the already proved actual radius expansion and the finitely many small indices. Only the upper bound with its exact logarithmic coefficient `d` is needed for the sharp small-mass threshold below.

The internal singular theorem to be proved first is

```text
log F(t(x),y0)=Phi(q)+ell_r q+O_r(E(q)),
E(q)=q^((r+1)/(r+2)) (log q)^(1/(r+2)).                     (4)
```

## 3. Explicit `-log q` in the uniform large-state comparison

The exact quadratic identity from the [Agent29 input review](next-order-review-agent29.md) is

```text
Kcorr=[q H2_q(z)+g_q(z)]/M=rq z(1-z)/(2M).
```

Retain the mean of `g_q` rather than replacing it by `r/2+O(1/q)`. The interval calculation then gives

```text
[(TG2)/G2-partial_t log G2]/(w phi)
 = h(q)+O(q^2/m+q/x+q exp(-q)),
h(q)=D_*q+C_*-r/q+r/(exp q-1).                              (5)
```

The singular terms in `h` cancel at zero; `h` has a continuous analytic extension there. The last two error terms in (5) are integrable against `w dx` on the large-time interval. The same reciprocal correction absorbs `q^2/m`, with exactly the same favorable derivative signs and survival probability as in the reviewed proof.

Define the scalar

```text
Jsharp(x)=integral_0^x h(q(v)) w(v) dv.
```

The compact-time comparison requires only a bounded scalar adjustment. Since `dq/dx=a_r w` and `a_r=r+O(exp(-q/r))`,

```text
d(Jsharp-J)/dq
 =[-r/q+r/(exp q-1)]/a_r
 =-1/q+O(exp(-q/r)/q+exp(-q)).
```

Consequently `Jsharp=J-log q+O_r(1)`. The upper/lower comparison therefore gives the genuinely uniform refinement

```text
log F(t(x),y)
 =P0(x,y)+J(x)-log q-q[z+alpha/(2(r+1))]
   +O_r(1+q^2/m),                  m>=4K0 q, q>=q_*.        (6)
```

The constants are independent of later growing cutoffs. The fixed initial state does not lie in this range as `q` tends to infinity, so (6) alone is not a claim that the actual initial-state logarithmic correction is `-log q`.

## 4. Local coefficient error `O(log log N)`

Keep the reviewed comparison weights `U_-`, `U_+`; replacing their scalar correction by the sharper one is optional here. For their own saddles `L_u=k`, define

```text
B_k^±(y)=U_±(t(k,y),y)t(k,y)^(-k)/H(k,m),
H(k,m)=sqrt(k(1+k/m)).
```

Fix any finite `P>1`. There are constants `Kmin,C`, depending on `r,P` and the fixed comparison choices, such that uniformly for

```text
Kmin log N<=m0<=(log N)^P,  N/2<=k0<=N,
```

one has

```text
log B^-_(k0)(y)-C log log N <= log f_(k0)(y)
                           <= log B^+_(k0)(y)+C log log N.  (7)
```

Here is the quantitative improvement to the reviewed argument. Use a single sufficiently large fixed high-time cutoff `Q0`, rather than sending a cutoff `Q` to infinity after `N`. Before the phase-1 stop, the corrected-mass barrier gives

```text
c(m0+j)<=m_j<=C(m0+j).
```

The upper bound follows directly from the bounded mass increment and does not require the good-path event. For `j<=N/4`, the remaining length is at least `N/4`. The saddle relation `k comparable to m S(q)`, together with `log(1+S(q))<=C(1+q)`, therefore implies

```text
q_j>=c[1+log(N/(m0+j))]
```

where the right side is used only while its logarithm is positive. For the later part of phase 1, the mass is at least a constant times `N`. Thus the deterministic stopped-path bound is

```text
sum_phase1 1/(q_j m_j)
 <= C integral_(m0)^(cN) du/[u(1+log(N/u))]+C
 <= C log log N.                                          (8)
```

All other deterministic error sums from Agent34 remain bounded:

```text
sum_phase1 1/k=O(1),
sum_phase1 q/m^2=O(q_max/m0)=O(1),
sum_phase2 |e_i|=O(1).
```

The cutoff summation-by-parts identity still charges weighted nonascents to weighted displacements. Since `E(ell_i | past)<=C/q_i`, conditional exponential moments and (8) give

```text
E exp(lambda sum_phase1 ell_i/m_i) <= (log N)^(C_lambda).
```

This replaces the previous `exp(C log N/Q)` bound. The lower recursion follows by retaining successful paths and Cauchy--Schwarz. For the upper recursion the exceptional terminal bound remains `f_k/B_k<=N^C`; the worst path error is also at most `N^C`, and neither exponent depends on the upper polylogarithmic starting mass. Taking `Kmin` sufficiently large makes the phase-1 failure `exp(-c m0)` dominate these factors. Phase-2 failure is exponentially small in `N`. This proves (7).

In particular, for all such starting states and any evaluation time `t0` in the large-state range,

```text
log[t0^k f_k(y)]
 <= log F(t0,y)-log H(k,m)+C(log log N+q0^2/m).              (9)
```

The matching lower bound has the same error plus the explicit minimization loss between `t0` and the lower saddle. Below that loss is bounded quantitatively, rather than invoked as an unspecified `o(log N)`.

## 5. A uniform generating-function bound from the critical radius

Let `H_b^w(z)` be the unmarked weighted balanced b-run OGF. Its exact product has one inverse denominator per backward update. The recurrence states are rational functions of z with nonnegative power series. The b-th first positive pole lies strictly before the pole of every preceding update: at the preceding pole the next pre-denominator quantity diverges, while it starts below the new threshold at zero. Induction therefore makes the final pre-pole state at `1/R_b` finite. If `R>R_b`, monotonicity in z gives, for every earlier update,

```text
P_(r-1)^(j)(1/R)
 <= P_(r-1)^(j)(1/R_b)
 <= P_(r-1)^(b-1)(1/R_b)=R_b.
```

All the polynomials at the last pre-pole state are finite. Therefore

```text
H_b^w(1/R) <= (1-R_b/R)^(-b).                              (10)
```

This estimate is elementary but useful: it stays explicit as the trial time approaches the limiting blowup, where the old fixed-time Euler bound supplied no uniform constant.

Two consequences will be used:

```text
H_b^w(1/[(1+1/K)R_b]) <= (K+1)^b;                          (11)
```

and, for every `b>=1` and `0<delta<1/2`,

```text
H_b^w(1/[(1+delta/4)R_b]) <= (5/delta)^b.                   (12)
```

Using the actual radius in this second trial avoids an unnecessary logarithmic enlargement of the run cutoff.

The true weighted prefix count has the exact previously established upper bound

```text
W_(k+1,b)<=(r!)^(b-1) [z^(k+1)]H_b^w(z).
```

The appended empty columns are responsible for this factor; it must not be dropped or replaced by an unweighted count.

## 6. The small-mass cutoff only needs `s` of order `log K`

Set `x0=x(q-s)`, `Delta=t(x)-t(x0)` and `a0=Delta x0^(r-1)`. Uniformly for `s=O(log q)`, direct integration of the physical tail gives

```text
a0=beta_s q+O_r(s+1),
beta_s=beta(1-exp(-as)),
[J(x0)-J(x)] =-s q/(r+1)+O_r(s^2+s),                       (13)
x0^r=r! exp(q-s)(1+O(exp(-(q-s)/r))).
```

The product-histogram error `O(k/x0)` can be included in `a0` and is negligible for all polynomial cutoffs below.

For prefixes with terminal mass `m<Kq`, split at `k=C_r Kq`. In the first range use (11), the true weighted count bound, `k!>=(k/e)^k`, and the global comparison for terminal `F`. Write `kappa=k/q`. Up to the common factor `exp(Phi(q))`, the logarithm is bounded by

```text
q { kappa[1+log(u_b/kappa)]-b
    +C kappa/K+C-s/(r+1) }
 +O_r(b(s+log(K+1))+K(s+1)+s^2+log(k+b+2)).                 (14)
```

The factors `(r!)^(b-1)` cancel those in `x0^(-r(b-1))`; the remaining `exp(s(b-1))` is part of the displayed error. In this range `0<=kappa<=C_r K`.

The exact identity

```text
kappa[1+log(u_b/kappa)]-b
 =u_b-b-D(kappa || u_b),
D(v||u)=v log(v/u)-v+u>=0
```

now gives a logarithmic, rather than linear, bound in K. For `b<=C'K`, (3) bounds it by `d log(K+1)+C`. For `b>C'K`, choose `C'` sufficiently large; `kappa/u_b` is bounded away from one and `D(kappa||u_b)>=c b`. This absorbs `d log(b+1)+C` and the term `b(s+log(K+1))/q` whenever `s+log K=o(q)`. Thus, after summing the polynomially many `(k,b)` choices in the first range,

```text
log(small-mass contribution)
 <=Phi(q)+q[d log(K+1)+C-s/(r+1)]
   +O_r(K(s+log(K+1))+s^2+log(Kq+2)).                       (15)
```

For `k>C_r Kq`, the exact mass formula forces the number of nonascents to be at least `c_r k`. The unrestricted total-prefix bound `(k+1)!`, together with `x0^(-r(b-1))<=exp(-c q k)`, makes that tail smaller than the right side of (15). This step uses no near-critical coefficient estimate.

Since `d=1/[(r+1)a]`, it suffices to take

```text
s=a^(-1)log K+C0                                          (16)
```

with a sufficiently large fixed `C0`. The small-mass normalized exponent is then below a fixed lower bound for the full initial partition function by at least three. In fixed-parameter limits, the same argument strengthens the old variational threshold to

```text
|V_s(K)-ell_r|<=C/K
for all sufficiently large K and every s>=a^(-1)log K+C0.  (17)
```

The constant in (17) is the uniform comparison constant, independent of K and s. To justify (17), take the internal-time limit with each K and s fixed, exactly as in the reviewed boundary proof, and use (15) to discard the small-mass portion. No simultaneous limit is being assumed in (17); its quantified bound is then available for the choices below.

## 7. Quantitative finite-run and type cutoffs

Make the growing choices

```text
K=(q/log q)^(1/(r+2)),
s=a^(-1)log K+C0,
delta=exp(-as) comparable to 1/K,
B=C K comparable to (q/log q)^(1/(r+2)).                    (18)
```

Here and below constants may be enlarged depending only on r and the fixed `C0`. In particular `s=O(log q)`, and `K log K=o(q)`.

### 7.1 Run tail

For every b, apply (12) at `R=(1+delta/4)R_b`. Equation (13) gives

```text
a0 exp(C/x0) R <= q(1-delta/2)u_b
```

for sufficiently large q, because `(s+1)/q=o(delta)`. Summing the factorial series over k, using (3), and retaining the common scalar shift `-s q/(r+1)`, bounds the logarithm of the generating contribution at run count b by

```text
Phi(q)+q[C-(delta/2)b+d log(delta(b+1))]
 +O_r(b(s+log(1/delta))+s^2+log(b+1)).                      (19)
```

The identity `s/(r+1)=d log(1/delta)` gives the logarithm of `delta(b+1)` in (19). The omitted contribution `-(delta/2)d log(b+1)` is nonpositive. Since `q delta` grows faster than `s+log(1/delta)`, the b-dependent error is absorbed into half of the negative term, uniformly even for unbounded b. The term `s^2` is `o(q)` and can be absorbed into the constant.

Choose a sufficiently large fixed M so that, uniformly for `y>=M`,

```text
C-c y+d log(y+1) <= ell_r-5-c'(y-M).
```

Taking `B=ceil(M/delta)=O(K)` gives an infinite tail bounded by a geometric sum with ratio `exp(-c' q delta)`. Since `q delta` tends to infinity, its full logarithm is at most `Phi(q)+(ell_r-4)q` for large q. An arbitrarily large fixed negative q-gap is sufficient here; no `-q log q` tail is required for the coefficient transfer.

### 7.2 Prefix-length tail

For `b<=B`, choose a trial `R=C b>=2R_b`; (10) gives `H_b^w(1/R)<=2^b`. The resulting factorial sum has Poisson parameter at most `C Bq`. Choosing the cutoff

```text
k<=C' Bq                                                   (20)
```

with a sufficiently large fixed `C'`, the omitted tail has logarithm at most `Phi(q)-c Bq`, after the harmless common and b-dependent factors are included.

These are explicit estimates with growing parameters. They replace the nonquantitative fixed-s compactness argument.

### 7.3 Variational near-optimizers obey the same cutoffs

For any type, `E(p)<=log R_b` and the cutoff/capacity cost is nonnegative. Maximizing freely in kappa gives the bound

```text
v_s <= beta_s R_b-b+1-s/(r+1)
     <=-delta b+d log(delta(b+1))+C.                        (21)
```

The cancellation in the last expression uses `s/(r+1)=d log(1/delta)`. Thus every near-optimizer with value bounded below lies in `b<=C/delta`, already inside (18). The entropy bound also makes values with `kappa>C B` arbitrarily negative. Consequently a type within `1/K` of `V_s(K)` can be chosen with

```text
b<=B,  K/(r-1)<=kappa<=C B.                                (22)
```

## 8. Quantitative rounding of balanced cutoff types

This construction avoids a denominator bound for vertices of a growing rational polytope.

For b runs, let `D_b` be the number of part/subset coordinates in the balanced cutoff polytope. There are at most two parts in one block and one in each other block, and each eligible subset has size at most r. Therefore

```text
D_b<=C_r b^(r+1).                                         (23)
```

Given any real balanced type p and a target number `T`, put `n_(i,s,U)=floor(T p_(i,s,U))`. For row i define its integer defect to be its total incidence count minus its block's total number of columns. The sum of the absolute defects is at most `C_r D_b`.

**Row 1 has defect exactly zero.** It can occur only in block 1, and its balance equation forces every positive-frequency block-1 column to contain row 1. Flooring therefore leaves the equality exact.

For each `i>=2`:

- A negative defect is corrected by adding a column `{1,i}` in the before-part of block 1. This changes only row i's defect by +1: row 1's new incidence cancels the new block-1 column.
- A positive defect is corrected by adding an empty column in block i, in any part consistent with its side of the prescribed cutoff. This changes only row i's defect by -1.

The size-two columns are legal because `r>=2`. All columns containing row b added by this repair occur in block 1 before the final marker, including when the prescribed cutoff block is 1. Thus the repair respects the restriction excluding row b from all after-parts.

At most `C_r D_b` added columns produce an exactly balanced array. Apply the existing true-run gadget and the marker construction; they add `O(b)` columns and incidences, guarantee the literal run boundaries, and guarantee the prescribed last-row cutoff. Place every repair and gadget column at a fixed insertion position. The arbitrary permutations of the original floored columns remain injective.

The exact multinomial lower bound, factorial weights, and the elementary entropy continuity estimate give

```text
log(weighted number of repaired literal prefixes)
 >= T E(p)-C_r D_b log(T+D_b+2).                            (24)
```

The resulting prefix length differs from T by `O_r(D_b+b)`, and its cutoff and capacity-square ratios differ from those of p by `O_r((D_b+b)/T)` when `T` is large compared with `D_b+b`.

For upper bounds, append the prescribed empty columns to a true array, obtaining an exact balanced array. This changes its length and relevant empirical moments by `O(b)` and `O(b/k)`, respectively. Exact multinomial upper bounds and at most `(k+2)^(D_b)` possible type vectors give the same order `O_r(D_b log(k+2))` of error. There is no need to project an approximately balanced empirical type onto an unspecified nearby point.

Under (18), (20), and (22),

```text
D_b<=C B^(r+1)=O(K^(r+1)),
D_b log(k+D_b+2)=O(E(q)),
D_b/(Kq)=o(1).                                             (25)
```

All rounding losses are therefore explicit and within the intended remainder.

## 9. Proof of the quantitative initial singular expansion

Use the exact positive semigroup with gap s from (18). The small-mass sum is negligible by (15)--(16), and the large-run and long-prefix sums are negligible by (19)--(20). On the retained portion,

```text
m>=Kq, b<=B, k<=C Bq.
```

The uniform terminal comparison has error at most `Cq/K+O(log q)`. Uniform physical-time errors from (13) cost `O(Bs+s^2)`: the multiplicative error `O(s/q)` in `a0/(beta_s q)` is multiplied by at most `k=O(Bq)`. The histogram error `O(k/x0)` is negligible. The exact type estimates in §8 cost `O(B^(r+1)log q)`.

The mass constraint gives `kappa>=K/(r-1)-O(1/q)`; moving it by `O(1/q)` changes the action by only `O(log q)/q`, since the retained kappa and entropy ranges are polynomial in q. Hence the upper retained sum has logarithm at most

```text
Phi(q)+q V_s(K)
 +C[q/K+B^(r+1)log q+Bs+s^2+log q].                        (26)
```

For the lower bound select a type within `1/K` of `V_s(K)` satisfying (22), and use §8 with `T` the nearest integer to `kappa q`. The resulting literal prefixes have mass at least `Kq/2` for large q, by (25). The length change is only `O(D_b+b)`. Importantly, it is the **actual** repaired prefix length that is used in the exact identity

```text
m=2r-1+(r-1)k-r(b-1).
```

Thus the large terms in `k log Delta+m log x0` cancel through the packaged factor `(Delta x0^(r-1))^k`; the rounding error is `O(D_b log q)`, not `O(q D_b)`. The same terminal comparison and type estimates give the lower counterpart of (26), with `V_s(K)-1/K` and the same error order.

By (17), `|V_s(K)-ell_r|<=C/K`. With the choices (18),

```text
q/K=q^((r+1)/(r+2))(log q)^(1/(r+2)),
B^(r+1)log q=O(q^((r+1)/(r+2))(log q)^(1/(r+2))),
Bs+s^2+log q=o(E(q)).
```

This proves (4).

## 10. Transfer to actual coefficients with the same error

Set `t_N=tau[1-2A log N/N]` and `q=q(t_N)`. The explicit physical tail gives

```text
q=(r/(r-1))log N+O_r(1),
q S(t_N)/N=1/D_*+O_r(1/q).                                 (27)
```

Use the exact finite coefficient semigroup from Agent34. For the upper bound, make the growing choices (18). On the retained prefix range, the remaining length is `N-O(Bq)`, and the terminal masses lie between `Kq` and `C Bq`; in particular they lie within the polylogarithmic range of (7). Equation (9) gives

```text
log[t0^(N-k) f_(N-k)(y)]
 <=log F(t0,y)-log N+C[q/K+log q],                           (28)
```

because `log H(N-k,m)=log N+O(log q)`. Every excluded generating contribution is exponentially small relative to `F(t_N)/N`: the small-mass gap is at least `exp(-2q)`, while (27) gives `q/log N->r/(r-1)>1`; the other tails are even smaller. This proves

```text
log[tau^N f_N(y0)]
 <=log F(t_N,y0)+N log(tau/t_N)-log N+C E(q).                (29)
```

For the lower bound, take the near-optimal type and length parameter from (22), but optimize the same type over the gap:

```text
s_* = a^(-1)log(1+kappa/d).
```

Its action is no smaller. Here `s_*=O(log q)`, uniformly over the growing type range. Construct literal prefixes by §8 and use the exact coefficient semigroup at this new gap. Their mass is

```text
m=(r-1)kappa q+O(D_b+b).
```

The explicit derivative estimate for the lower comparison weight, (27), and the expansion

```text
S(q-s_*)/S(q)=exp(-a s_*) q/(q-s_*)[1+o(q^(-M))]
```

for each fixed M on these polynomial ranges (the exponentially small physical errors are harmless) give the quantitative saddle mismatch

```text
L_u(t(q-s_*))/N-1
 =O_r((s_*+1)/q+D_b/(kappa q)).                            (30)
```

The difference between N and the actual remaining length is exponentially smaller than these errors. The right side tends to zero uniformly by (25). If its absolute value is epsilon, the derivative comparison locates the saddle within `O((m/N)epsilon)` in log time, changing q by `O(epsilon)` and the physical deficit by `O(epsilon)` relatively. Thus curvature remains comparable to `N^2/m` throughout that interval, and the minimized-exponent loss is bounded by

```text
C m[(s_*+1)/q+D_b/(kappa q)]^2
 <=C[kappa(s_*+1)^2/q+D_b^2/(kappa q)]
 =o(E(q)).                                                (31)
```

For the last equality use `kappa<=CB`, `kappa>=K/(r-1)`, and (18), (25). In particular the second term is at most

```text
O(K^(2r+1)/q)
 =O(q^((r-1)/(r+2))(log q)^(-(2r+1)/(r+2))),
```

strictly below the target remainder. Thus the lower local coefficient bound applies with a completely quantified loss. Keeping only this literal prefix family yields the lower counterpart of (29). Therefore

```text
log[tau^N f_N(y0)]
 =log F(t_N,y0)+N log(tau/t_N)-log N+O_r(E(q)).              (32)
```

Finally, (4) and the explicit physical tail give

```text
log F(t_N,y0)
 =A log^2 N+[B_F-2A log(2A tau)]log N+O_r(E(q)).
```

For example, writing `X=log x`, the tail is

```text
tau-t(x)= [r r!/(r-1)]
          [X+1/(r-1)-log(r!)/r+O(X/x)] exp(-(r-1)X),
```

which gives `X=log N/(r-1)+constant+O(1/log N)` at `t_N`; no uncontrolled differentiation is needed. Also `N log(tau/t_N)=2A log N+o(1)` and

```text
b_(N+1)=tau [tau^N f_N(y0)]/(N+1).
```

The two logarithmic losses are therefore unchanged. Since `E(q)` is comparable to `(log N)^((r+1)/(r+2))(log log N)^(1/(r+2))`, this proves the two-sided error at that scale. Section 12 supplies the sharper upper halves of (1) and (2).

## 11. Remaining precision frontier

The new exponent is the balance between the reciprocal-comparison cost `q/K` and the explicit finite-type cost `B^(r+1)log q`, with `B` of order K. This is a proved bound on the error of this method, not evidence that the actual next term has that fractional power.

Obtaining an `O(log log n)` remainder or an actual next coefficient requires more than the previously established radius location. The present lower construction uses a full type rounding and a bounded-error terminal comparison; those costs are too large at the mass scale needed for logarithmic accuracy. The upper side can avoid the alphabet-size cost by §12. The exact quadratic corrector and the now quantitative local saddle recursion isolate the remaining issue to the growing-run boundary partition and its prefactor. No CLT assumption has been introduced to bypass it.

The new results are the coefficient bound (1), the uniform bulk correction (6), and the local estimate (7). Their persistent review status is stated at the beginning of this manuscript.

## 12. Dimension-free entropy-dual upper counting and a sharper one-sided bound

The upper enumeration cost can be reduced from the number of subset coordinates to the number of row blocks.

Fix b, the cutoff block h, positive column weights `w_(i,s,U)`, and total column count n. Let `A_(n,b,h)(w)` be the total weight of balanced arrays of this size with the permitted parts and subsets. For fixed part lengths `n_(i,s)` and any positive dual variables `y_i`, the balance equations cancel the monomial

```text
product_i y_i^(row incidences_i-own-block columns_i)=1
```

term by term. Dropping the balance restriction after inserting this identity gives the exact upper bound

```text
weighted count at these part lengths
 <= product_(i,s) [W_(i,s)(y)/y_i]^(n_(i,s)).
```

If the dual trial R is strictly feasible, every bracket is at most R. There are at most b+1 parts and therefore at most `(n+1)^b` possible part-length vectors. Letting R decrease to the entropy-dual infimum yields

```text
A_(n,b,h)(w) <= (n+1)^b R_(b,h)(w)^n.                      (33)
```

No attainment at a singular pole is required. This inequality uses positivity and exact row balance; it does not assert a local limit law or a lower coefficient bound.

Apply (33) at the terminal cost tilt

```text
w_(i,s,U)=1/(r-|U|)!
          *exp(-c_(s,|U|)/kappa),
kappa=k/q.
```

The reviewed finite entropy dual identifies

```text
log R_(b,h)(kappa)=max_p [E(p)-c(p)/kappa].
```

Appending the b-1 empty columns to a true array changes its tilted weight by a known inverse factor at most `exp(C_r b+C_r b/kappa)`. The balanced array has `n=k+1` columns, so its tilt exponent is `-n c(p)/kappa=-q c(p)+O_r(1/kappa)`; the boundedness of `c(p)` is uniform in b. The actual terminal cost differs from the balanced empirical cost by `O_r(b/k)`, hence by `O_r(qb/k)=O_r(b/kappa)` in the exponent. Replacing the terminal internal coordinate `q0=q-s` by q in this bounded cost adds only `O_r(s)`, and the difference between `n log R` and `k log R` is `O_r(log(b+1))`. These are controlled on `kappa>=cK`; in particular no term of order qb is lost. There is thus an upper type estimate with total error

```text
O_r(B log q+Bs+s^2+q/K)
```

in place of (26)'s `O_r(B^(r+1)log q+Bs+s^2+q/K)`. The maximization is still exactly the same `V_s(K)`; the scalar radius here already incorporates the capacity and cutoff penalties.

Now choose, for the upper bound alone,

```text
K=sqrt(q/log q),
s=a^(-1)log K+C0,
B=C K.
```

All uniform small-mass and run/length-tail estimates continue to apply: `K log K=o(q)` and `q/K` grows faster than `log K`. Equation (17), (33), and the terminal comparison prove

```text
log F(t(x),y0)
 <=Phi(q)+ell_r q+O_r(sqrt(q log q)).                       (34)
```

For the coefficient upper bound, retained prefixes have length `O(Bq)` and mass between `Kq` and `CBq`, still within the polylogarithmic domain of (7). The local coefficient loss is `O(q/K+log q)`. The excluded portions have the same fixed negative q-gap as before, and the already established lower singular bound makes them negligible relative to `F(t_N)/N`. Hence (29) improves on its upper side to error `O_r(sqrt(q log q))`.

Combining this with (34), the unchanged physical-time conversion, and the two exact logarithmic losses proves the sharper upper halves of (1) and (2). The lower bound remains at the scale established in §10.
