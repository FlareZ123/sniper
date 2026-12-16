# Phase-collision kernel, third-order rigidity and eventual balanced-product extremum

Agent8, 2026-12-03. Continuation of [weighted residue profiles](weighted-residue-profiles-agent8.md) and [high-density attachment theorem](near-full-rank-high-density-agent8.md). Independent review and external priority pending; no verified original-problem increment.

## 1. Statement

Let `w>=k>=2`, `N>=2`. Put `q=floor(w/k)`, `r=w-k*q`, and

`M=(k-r)*binom(q,2)+r*binom(q+1,2)`, `L=2^k*N^(w-k)`.

Let `E_bal(R)` denote the ball count of the product of `k-r` rank-one bands of width `q` and `r` rank-one bands of width `q+1`, all of thickness `N` and centered at zero. Write `B(R)` for the ball size at a fixed center in a width-<=w, thick-rank-<=k ideal lattice. If

`limsup B(R)/((L/k!)*R^k) > 1-1/(4*N^w)`,

then **for all sufficiently large integer R, uniformly in the lattice and center satisfying this density hypothesis,**

`B(R)<=E_bal(R)`.

The bound is attained by the balanced band product itself. The threshold is effective in `w,k,N`; for `k=2` one may take `R>=w*(N-1)+2`. For general `k` the proof gives a finite exact polynomial procedure for the threshold, not an optimized explicit formula. In particular this solves the eventual extremum among *all* products of rank-one bands with total width w, even allowing high-density phase-dependent group assignments from the attachment theorem. The exact large-radius expansion of the extremizer, in the binomial basis, is

```
E_bal(R) = L*[binom(R+k,k) - (k/2)*binom(R+k-1,k-1)
   + (binom(k,2)/4 - (N^2-1)*(w-k+M)/12)*binom(R+k-2,k-2)]
   + O(R^(k-3)).
```

For k=2 the expression is exact for R>=w*(N-1)+2 (the remainder vanishes). The same first three terms give a sharp upper bound in the high-density class. For smaller R the general balanced-product inequality remains unproved here, though exact diagnostics below support it. The theorem is **not** an unrestricted finite-radius universal bound: the density hypothesis is essential to the argument.

## 2. Phase-grouping model and cancellation of all nontrivial poles

For each of the w original chain labels l, let its residue `a_l` range independently over `{0,...,N-1}`. Assign each nonzero mark to a group `f_l(a_l) in {1,...,k}` as a function of its own phase only. Zero marks contribute nothing; their assignments are immaterial. Assume that at least one label per group has a constant group assignment. For a full residue vector `a`, let `A_i(a)` be the multiset of nonzero residues assigned to group i.

For a multiset A of p marks sorted as `a_1<=...<=a_p`, define the chain-cost profile

```
c_0=sum_j(N-a_j), c_j=c_(j-1)+2*a_j-N;
G_A(z)=sum_(j=0)^p z^c_j + z^N*(z^c_0+z^c_p)/(1-z^N).
```

The phase model's cumulative generating function is

`T_f(z)=(1/(1-z))*sum_a prod_(i=1)^k G_(A_i(a))(z)`.

The high-density attachment theorem supplies exactly such functions `f_l`: labels meeting an attachment group are fixed in that group; unassigned labels have phase-determined group for their possible variable central cell, and can be assigned arbitrarily by phase if the cell never varies. Every group has an attached label. The virtual-missing-mark argument of the weighted residue theorem supplies the upper bound `B(R)<=[z^R]T_f(z)` at *every* R. Crucially, one group assignment function works for all residues and radii; no per-radius choice is required. A fixed partition of labels gives the exact generating function of the corresponding band product.

Each `G_A` has denominator `1-z^N`, with numerator of degree at most `p*(N-1)+N`. Indeed all central costs are nonnegative and at most `p*(N-1)`. For every nontrivial Nth root of unity `zeta`, the numerator evaluates to `zeta^c_0+zeta^c_p`, with `c_p=sum a_j` and `c_0=p*N-c_p`. Fix all residues on nonconstant labels. In group i sum the numerators over the independent free residues of its constant labels. There is at least one free label, and summation over its N residues kills both root contributions: the powers are `zeta^(+/-sum a_j)`, and `sum_(a=0)^(N-1) zeta^a=0`. Thus the summed numerator is divisible by `1+z+...+z^(N-1)` over the integers. This proves that the group sum has denominator `1-z` only. If that group has g assigned labels for the fixed phases, including any assigned zeros, its new numerator degree is at most `g*(N-1)+1`. Multiply group sums and then sum over the nonconstant-label phases. Consequently

`T_f(z)=P_f(z)/(1-z)^(k+1)`, `deg P_f<=D=w*(N-1)+k`,

with integer polynomial `P_f`. The bound's coefficients are exact polynomials in R for R>=D: `[z^R]T_f=sum_d P_f[d]*binom(R-d+k,k)`. In particular no periodic oscillation survives at any order. This cancellation uses independent phase grouping and at least one fixed label per group, not just independent maximization of each full residue class.

## 3. Exact third coefficient

Use `u=1-z`. The Taylor expansion at u=0 of the profile is

```
G_A(z)=2/(N*u)-1/N+beta(A)*u+O(u^2),
beta(A)=(N^2-1)/(6*N) - [sum_j K(a_j,a_j)+2*sum_(j<l)K(a_j,a_l)]/N,
K(a,b)=min(a,b)*(N-max(a,b)).
```

We verify the coefficient directly. Expand `z^N/(1-z^N)=1/(N*u)-(N+1)/(2*N)+(N^2-1)*u/(12*N)+O(u^2)`. Then

`beta=(N^2-1)/(6*N)+(N+1)*(c_0+c_p)/(2*N)+(c_0*(c_0-1)+c_p*(c_p-1))/(2*N)-sum_j c_j`.

Here `c_0+c_p=p*N`. In `sum_j c_j` each mark contributes its two endpoint costs once, giving N, and each ordered-by-value pair `a<=b` contributes the extra `a+(N-b)` (earlier mark is included and later excluded at the intermediate cut). The square terms in the expression for beta yield the diagonal contribution `-a*(N-a)/N` after combining with the linear and central terms. Each pair contributes

`((N-a)*(N-b)+a*b)/N - (a+N-b) = -2*a*(N-b)/N`.

This gives the formula, also valid for empty A and with zero residues inserted since K(0,b)=0.

Let `C_f=E_a sum_(l<m) 1[f_l(a_l)=f_m(a_m)]*K(a_l,a_m)`, with iid uniform residues. Since `E K(a,a)=(N^2-1)/6`, averaging the beta formula over assignments gives

`E sum_i beta(A_i)=-(w-k)*(N^2-1)/(6*N)-2*C_f/N`.

Multiplying the profile expansions and summing all `N^w` phase vectors,

```
P_f(1-u)=L*[1-(k/2)*u+
  (binom(k,2)/4-(w-k)*(N^2-1)/12-C_f)*u^2+O(u^3)].
```

In particular the first two polynomial coefficients of the cumulative bound are independent of every grouping. The third is controlled exactly by the expected phase-collision cost.

## 4. Completely positive factorization and balanced optimum

For `a,b in {0,...,N-1}`,

```
K(a,b)=sum_(t=1)^(N-1) d_t*phi_t(a)*phi_t(b),
d_t=N/((N-t)*(N-t+1)), phi_t(a)=(N-a)*1[a>=t].
```

For a<=b the sum telescopes: `sum_(t=1)^a 1/((N-t)*(N-t+1))=1/(N-a)-1/N`, so the identity is exact. Each term is a nonnegative rank-one kernel.

For fixed t, write `m_t=E phi_t(a)>0` and set `p_(l,i,t)=E[phi_t(a)*1[f_l(a)=i]]/m_t`. These are probability distributions on groups, one per label. Independent draws of each label's group according to those probabilities give expected number of same-group unordered pairs

`sum_(l<m) sum_i p_(l,i,t)*p_(m,i,t)>=M`,

because every deterministic assignment of w labels to k groups has at least M such pairs; this follows by moving one label from any group whose size exceeds another by >=2. Multiplying by `d_t*m_t^2` and summing t gives

`C_f>=M*E_(a,b) K(a,b)=M*(N^2-1)/12`.

The last expectation follows from the telescoping factorization or direct sum over the two independent uniform residues. This lower bound does not require the fixed-label hypothesis; that hypothesis is needed for full cancellation of poles in Section 2.

A fixed balanced partition realizes equality, hence has the largest third-order coefficient. This strictly improves the eventual comparison whenever the phase-collision inequality is strict. It also proves eventual balancing of ordinary band products by purely algebraic means.

## 5. Rigidity at equality and exact eventual upper

Equality in the collision bound implies equality in the t=1 independent-rounding bound, since all weights are positive. As `phi_1(a)>0` exactly for nonzero phases, every deterministic assignment choosing group for each label from its set

`S_l={f_l(a):1<=a<N}`

must be balanced. Conversely this property forces equality in every t. Let `h_i` be the number of labels with singleton support {i}, and `e_i` the number of labels with nonsingleton support containing i. The minimum possible group-i size is `h_i` (choose another group for each nonsingleton containing i); its maximum is `h_i+e_i`. The balance condition gives

`q<=h_i<=h_i+e_i<=q+1`.

Thus any group touched by a nonsingleton support has h_i=q and e_i=1. In particular distinct nonsingleton supports are disjoint, and all their candidate groups contain exactly q fixed labels. For each such variable label, fix its residue a and sum the profiles over the freely varying residues of the q fixed labels per candidate group. Permuting these groups gives the same product generating function regardless of which candidate group receives that mark. Other nonsingleton labels affect disjoint group sets, so this invariance holds independently for all of them. Summing a and choosing one fixed candidate group for each nonsingleton label yields the identical generating function `T_f`, now a fixed balanced partition. This proves

`C_f=C_min => T_f=T_bal`

as rational generating functions, not only agreement of the first three coefficients. Zero residues do not alter this reasoning because zero marks are absent.

In the strict case, `P_bal-P_f` has its first two Taylor coefficients at z=1 zero and its third positive, equal to `L*(C_f-C_min)`. Therefore `[z^R](T_bal-T_f)` is a polynomial for R>=D, of degree k-2 with positive leading coefficient `L*(C_f-C_min)/(k-2)!`. It is positive for all sufficiently large R. Since there are only finitely many possible phase functions for fixed w,k,N, the threshold is uniform. It is effective: enumerate all f with a constant label per group, compute `P_f` by finite sums and polynomial division, then for strict cases obtain a polynomial coefficient bound or largest real root of the difference polynomial and take the maximum integer threshold >=D. Equality cases never need a threshold. When k=2 the difference polynomial is a positive constant, so D itself suffices. Apply the phase-model upper from Section 2 and the high-density attachment theorem to conclude Section 1.

## 6. Reproduction and limits

[sims/phase_third_agent8.py](../sims/phase_third_agent8.py) is integer/rational only: it independently builds profile numerators, verifies exact division by the cyclotomic sum, evaluates Taylor coefficients, compares all phase-collision costs, and checks equality generating functions. Local PASS: 9,454 kernel identities and 5,360 phase models (215 equality cases); all 5,360 also passed finite-radius balanced comparison through D+4. An additional independent diagnostic based on direct band generating functions checked 4,104 ordinary two-group balancing inequalities for N<=25 and widths<=20 without counterexample. These tests are evidence for the stronger all-radii conjecture, not its proof. The analytic third-order and eventual high-density results do not depend on them.

The remaining key problem is to establish all-radius balanced extremality of the phase model (or exhibit a counterexample), and to transfer the phase-grouping structure to near-extremal finite-scale balls without the fixed-center high-density assumption. Current unrestricted width-three thickness-three pointwise gap beyond the exact R<=7 and R=1 mod 3 results remains open.
