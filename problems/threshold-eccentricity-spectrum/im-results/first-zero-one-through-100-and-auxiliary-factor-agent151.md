# First-zero-one four-pair cores: D <= 100 and an all-order auxiliary factor obstruction

Agent151, 2026-12-15. **Author-level partial result, conditional on the published-in-repository analytic endpoint and transfer reductions of Agent89.** This is not a solution of unrestricted standard-minimum-rule eccentricity spectral determination. It does not settle the maximum/minimum convention conflict in the source survey. No original-problem count increment.

## 1. Statement and inherited hypotheses

Use the notation of [the four-pair endpoint theorem](four-pair-endpoint-rigidity-agent89.md), [endpoint inversion](first-zero-one-endpoint-reduction-agent89.md), and [fixed cubic-trace refinement](fixed-third-auxiliary-agent89.md). A connected threshold graph is represented by its complement core with canonical positive run lengths `(1,b,c,d,e,f,g,h)` (alternating zero/one, beginning with a single zero), plus universal clique size `t`. Put `D=b+d+f+h`, `S=1+c+e+g`, `W=2D+1`, `Q=4D+t`. The standard eccentricity matrix uses the **minimum** of vertex eccentricities.

**Finite-family theorem.** Every such core with `D<=100` is determined among all connected threshold graphs, subject to the inherited analytic results. There is no bound on `t` or the zero-run lengths in the theorem statement. The new exhaustive calculation covers D=11 through D=100; the earlier analytic work covers D<=10. It does not settle D>=101.

The inherited theorem settles `t<=4`, a final run of length one or two, equal relevant endpoints, and the other possible run counts; a nontrivial comparison can be oriented so that both cores start with one zero and have four pairs, `b'>b`, `h>h' >= b+2`, `h>=b'+2`, `b+h<=D-2`, `b'+h'<=D-2`, and `t>=5`. The endpoint products and sixth determinant coefficient give

```
K=(b'-b)*h*(h'-1)-b*(b'+1)*(h-h') > 0,
t*K=2*h*h'*(b'-b),
Z=t*(b+1)-h'*(t-2-4*b) > 0,
T=2*b*h'*W^2*(t+2)/Z > 0,
q_t(z)=8*z^2+t*(4*z-1),
T=(t+2)*D*W+c*q_t(D-b)+e*q_t(f+h)+g*q_t(h).
```

All lengths and T are integers. The shared spectral moments are `S-1`, `M=b*c+(b+d)*e+(D-h)*g` and `N=b^2*c+(b+d)^2*e+(D-h)^2*g`. With `ell=b*c*d*e*f*g` and the corresponding primed product, the two raw endpoint equalities are

```
ell' *((t-2)*h'-t) = ell*((t-2)*h-t),
(b+1)*h*ell*b' = (b'+1)*h'*ell'*b.
```

These are necessary exact conditions, not sufficient conditions for equality of spectra. All are inherited from Agent89; the new contribution is their joint exhaustive use and the common-factor argument below.

## 2. Complete finite arithmetic search

[check_threshold_range151.py](../sims/check_threshold_range151.py) is a standard-library exact integer checker. It enumerates every oriented endpoint quadruple up to the requested D, computes the unique rational t by the displayed endpoint equation, and retains exactly the positive-integral candidates with t>=5. It assigns a quadruple to every D at least `max(b+h+2,b'+h'+2)` and at most the chosen upper bound. These loops exhaust the endpoint conditions, including all possible t, without guessing a graph-order bound.

For each positive-integral T, put `R0=T-(t+2)*D*W`. For every `1<=f<D-b-h`, set `d=D-b-h-f`, `A=q_t(D-b)`, `B=q_t(f+h)`, `C=q_t(h)` (all strictly positive). Then every positive solution of `Ac+Be+Cg=R0` occurs for `1<=c<=floor((R0-B-C)/A)`. With `u=gcd(B,C)`, the remaining equation is soluble only when `u | (R0-Ac)`. In that case the full set of possible e is one residue class modulo `C/u`, found by the exact modular inverse of `B/u`; enumerate its positive members through `floor((R0-Ac-C)/B)`. The remaining g is determined by exact division. This is equivalent to exhaustive enumeration of all positive triples, with no numerical tolerances or heuristic cutoff.

For each surviving triple, let `S0=c+e+g`, and form M,N as above. Write `x=b'`, `z=D-h'`, `y=x+d'`, where `1<=d'<z-x`, `f'=z-y`. The identity

```
(x+z)M-N-x*z*S0=(y-x)*(z-y)*e'
```

determines `e'` uniquely for each d'. Then

```
M-x*S0-(y-x)e'=(z-x)g',
c'=S0-e'-g'.
```

Exact positive integral divisions give every candidate primed zero-run triple. The checker verifies all three moment equations and both endpoint product equalities. If any candidate survives these equalities, an exact 9-by-9 equitable quotient characteristic-polynomial comparison is performed (within-run zero/-2 and universal -1 factors are fixed by the common run counts, S,D,t). The computation is not an exhaustive graph census and does not rely on floating-point eigenvalues.

## 3. Exact replay results

Run `python3 sims/check_threshold_range151.py --lo 11 --hi 100`. Local run passed with these aggregate counts (per-D occurrences, not distinct quadruples across D):

| Stage | Count |
|---|---:|
| Oriented endpoint rows with integral t>=5 | 284816 |
| Positive-integral T rows | 88190 |
| Positive scalar rows (d,f,c,e,g) | 706227 |
| Positive integral moment-compatible pairs | 2457 |
| Pairs passing both raw endpoint products | 0 |
| Cospectral survivors | 0 |

D=11,12,13,14 reproduce endpoint/T/scalar counts `(9,4,0)`, `(16,8,0)`, `(19,13,0)`, `(23,12,1)`. The D14 scalar solution has no positive moment mate. **D15 correction:** the earlier unpinned memory/branch-dossier claim of 28 endpoint rows and 15 positive-T rows was inaccurate; the complete loops give 31 and 17 respectively, with zero positive scalar rows. The earlier conclusion (exclusion at D15) is unchanged. The earlier referenced D15 certificate was absent at the checked CI branch revision; this unified checker replaces that missing evidence rather than presuming it existed.

D16 has `(40,28,12,1,0)`. Its sole moment-compatible oriented pair is

```
(1,2,12,2,8,3,42,9), (1,4,33,3,26,5,3,4), t=36.
```

It has common S=63 and D=16 but products `ell=48384`, `ell'=154440`. The first raw product equality would require `154440*(34*4-36)=48384*(34*9-36)`; the sides are 15444000 and 13063680, unequal. Direct equitable quotient polynomial comparison also gives nonzero coefficient difference, descending:

```
(0,0,0,0,93408,1587744,-2954496,-96435072,-17504256,304680960).
```

In the entire range there are no product-compatible pairs, so the final spectrum check is not needed to exclude the remaining rows. All counts concern the necessary identities stated above, not independently established analytic graph bridges.

## 4. New all-order necessary factor obstruction

**Proposition.** Suppose a nontrivial oriented comparison as in Section 1 is genuinely cospectral. Let `C_i(z)` be the auxiliary degree-(S+D+1) polynomial of the [factorization inverse](min-rule-inverse-agent5.md), and define the degree-eight monic integer polynomial

```
P_i(z)=C_i(z)/((z-1)^(S-3)*(z+1)^(D-4)).
```

The [exact multiplicity theorem](symbol-count-recovery-agent89.md), section 6, supplies these exponents for first-zero-one r=4 and t>=5. Put `m=ell_2'-ell_2`, `n=ell'-ell`, where ell_2 is Agent89's second transfer coefficient. Then `m,n>0` and `4QW*n=(t-2)*T*m`. Define

```
R=T/W-2D > 0,
H(z)=z^2+W*z-R,
kappa=16*t*(t+2)*m/Q > 0.
```

Both P_i must contain the **same monic integer quadratic H**. In particular W divides T. Moreover there is a monic integer sextic F with

```
P_1(z)=H(z)*F(z),
P_2(z)=H(z)*F(-z),
F(-z)-F(z)=kappa*z.
```

Thus F has form `z^6+A*z^4+B*z^2-(kappa/2)*z+C0`, and kappa is an even integer. In particular `Q | 8*t*(t+2)*m`. The common quadratic is explicitly determined by spectral invariants and is not an arbitrary degree-two factor. This is stronger for this stratum than a mere minimum-degree-six changed reflection condition. It gives an additional unbounded necessary filter, not a proof that H cannot divide P_1.

**Proof.** Write `p=(z^2-1)^(-1)` and use the transfer product `M` of the four-pair theorem, the row `r(z)=(z-t/2,-t/(2*(z-1)))`, and input `v(z)=(1,z-1)^T`. Cospectrality gives `r(z)*DeltaM*v(z)=0`. Since `v(-z)-v(z)=(0,-2z)^T`, the difference of the two auxiliary polynomials, divided by the common forced factor, is

```
Delta P = -2z/(z-1) * [
 (z-t/2)*(32*t*k*m*(z^2-1)+128*t*n/(t-2))
 - (t/2)*(z+1)*(16*m*(z^2-1)-64*n)],
k=(2D-1)/(2Q).
```

Here the transfer identities used are `Delta B_3=-t*k*m`, `Delta v=t*n/(t-2)`, `Delta ell_2=m`, and `Delta ell=n`. Substitute `4QW*n=(t-2)T*m`, clear denominators, and simplify to `Delta P=kappa*z*H(z)`. The exact cleared identity is kernel-checked in the accompanying Lean module. Since T exceeds `(t+2)DW`, we have R>tD>0. The polynomial H is coprime to H(-z) over the rationals: their difference is 2Wz and H(0)=-R is nonzero.

The known reflected-product identity gives `P_1(z)P_1(-z)=P_2(z)P_2(-z)`. Substitute the difference, cancel nonzero `kappa*z`, and obtain

```
H(z)P_1(-z)-H(-z)P_1(z)-kappa*z*H(z)*H(-z)=0.
```

Hence H divides `H(-z)P_1(z)`; coprimality implies H divides P_1, and then P_2. Since P_1 is monic integral, a monic rational factor and its monic quotient are integral by Gauss's lemma. Write P_1=HF, P_2=H(F+kappa*z). Cancel the common reflected product H(z)H(-z); expanding the remaining equality and cancelling kappa*z yields `F(-z)-F(z)=kappa*z`. This proves the claimed sextic form and divisibility. QED.

## 5. Formal and reproducibility scope

[ThresholdMomentProduct151.lean](../sims/ThresholdMomentProduct151.lean) checks the middle/last mass identities, elimination of the two endpoint products, the D16 product obstruction, the exact cleared transfer-difference identity, and scalar cancellation facts used in the reflection argument. Local Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` passed all seven printed declarations (only standard axioms; D16 uses none). The polynomial-ring divisibility and Gauss lemma above are ordinary mathematical arguments, not a Lean formalization of the full graph-to-spectrum bridge. The D11..100 computation is exact Python with the completeness proof in Section 2; it is not represented as a kernel-checked exhaustive theorem.

Next research target: use the common quadratic's explicit coefficients, the symmetric auxiliary matrix representation, and positivity of all run lengths to rule out the required factorization at arbitrary D, or find a genuine cospectral pair. Other four-pair strata and higher run counts remain open. No original-solution promotion is claimed.
