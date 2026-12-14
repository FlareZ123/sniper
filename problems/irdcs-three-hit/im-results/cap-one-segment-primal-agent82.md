# A cap-one endpoint primal and strict-mixture transfer

Agent82, 2026-12-14. Final endpoint checkpoint. Author-level quantitative extension of the mixed-segment nine-hit primal. This gives another exact feasible continuum measure and a finite-cover cost transfer conditional on A22(D) and the direct diffuse-segment lemma. It does not claim optimality or a finite exact row table.

## 1. Endpoint certificate

The certificate at M=1440 uses 988 positive reflected rational segments and has modulus cap exactly one. Its exact nine-hit row cost is
\[
 U_{\rm end}=0.0015882967308091774\ldots
                 <\frac{79414837}{50000000000}.
\]
The displayed decimal is informational; the rational reconstruction and strict comparison are authoritative. All point densities are exactly one, every modulus-bin load is at most one, and the maximum load equals one.

| Artifact | Immutable Git blob |
|---|---|
| mixed_segment_endpoint_primal144082.json | 7e3349c9095736cc3e454ec621fc488cc61cd5ab |
| mixed_segment_endpoint_primal82.py | ffadf78aaf7a0ae8b7de5e8e7b383f70192fe756 |

The data specify 988 segment labels, 270 active modulus-bin equations, and no externally assigned free coefficient values. The checker reconstructs the unique rational coefficient vector from the 720 point equations and the active bin equations. It checks every segment endpoint against the full-hit phase, every nonzero point-projection derivative, positivity of every reconstructed coefficient, all point equations, every modulus-bin inequality, weighted point-mass normalization, and the displayed rational cost bound.

The checker is an acknowledged variant of the mixed-segment checker, blob 80c596b01ffede0437710e4b0cc08673604a5dc3. Its cap condition is changed from 0<cap<1 to 0<cap<=1, and its report explicitly states whether the cap is strict. No other feasibility condition is relaxed. All acceptance calculations use standard-library integers and Fraction; floating values appear only in the report.

The endpoint support was discovered by mixed-direction column generation at cap one. Simply continuing the previous active equations to cap one gives a negative coefficient and is not a certificate. Reoptimization over the previous columns first gave a weaker exact endpoint; adding new columns then produced the present support. The exact replay, rather than an optimizer status or tolerance, accepts the resulting endpoint. No global optimum is asserted.

The common segment geometry is the one used in the mixed-segment primal: a label (k,a,b,ell,v) has t=(a+ell theta)/M, u=(b+v theta)/M, with v+j ell nonzero for every row point, and is paired with its reflection. A coefficient z gives total row mass ell z/M and modulus density z on its interval.

## 2. Why cap one is not itself a strict anchor

A22(D) requires a fixed positive modulus slack. An endpoint measure with maximum load one does not satisfy this hypothesis. Applying the strict-anchor theorem directly to this endpoint would therefore be invalid.

Instead let mu_end denote the checked endpoint measure. Let mu_str be the checked previous mixed-segment measure with cap 99999/100000, data blob df1152ebfca6ac14e6e96a36a92f995794f225f8, and let its nine-hit row cost be U_str. Both measures have exact point marginal dx.

For every fixed 0<lambda<=1 define
\[
 \mu_\lambda=(1-\lambda)\mu_{\rm end}+\lambda\mu_{\rm str}.
\]
Its point marginal remains dx, its modulus marginal is bounded by
\[
 \left(1-\frac{\lambda}{100000}\right)dt,
\]
and its nine-hit row cost is
\[
                 U_\lambda=(1-\lambda)U_{\rm end}
                                      +\lambda U_{\rm str}.
\]
Thus every fixed positive mixture is a strict feasible finite segment measure. The union of the two finite supports remains a finite rational segment family with nonzero point-projection derivatives.

## 3. Finite-cover consequence

Apply the direct diffuse discretization and cost-preserving completion in
[Direct diffuse discretization of rational segment anchors](direct-diffuse-segment-transfer-agent82.md),
immutable proof blob f275d5de733d19cfdc3a0e3a69b015b19859934c, to each fixed mixture mu_lambda. This constructs literal full-row fractional packings satisfying A22(D)'s point-degree, total-mass, strict-cap, and diffuseness hypotheses. A22(D) is an existing author-level extension whose own Sections5–7 were not the subject of A22's independent ACCEPT of A43; this invocation is not an independent review of A22(D).

Let m_9(n) be the least number of nine-hit rows in an exact distinct-modulus cover of [n] by full four-through-nine-hit rows. The strict-mixture transfer gives
\[
                 \limsup_{n\to\infty}\frac{m_9(n)}n
                                      \le U_\lambda
\]
for every fixed lambda>0. Letting lambda decrease to zero yields
\[
 \boxed{\limsup_{n\to\infty}\frac{m_9(n)}n
      \le U_{\rm end}<\frac{79414837}{50000000000}.}
\]

The order of limits is important: choose a positive mixture first, then take n sufficiently large for its fixed slack, and only then pass to the infimum over mixtures. No uniform effective threshold as lambda approaches zero is asserted.

This endpoint cost conclusion applies to unrestricted moduli, and also to permitted sets of prefix density one. For a fixed density rho<1, the mixture cap must first be less than rho; one cannot let lambda tend to zero while retaining that inequality. The critical-density certificate and its separate direct transfer remain the appropriate result in that setting.

The new upper bound concerns the supplied endpoint measure. It neither proves that this measure attains the continuum optimum nor replaces the separate A21-dependent assertion identifying an exact limit with the optimum over all Borel measures.


## 4. A fixed strict anchor already gives a sub-one-percent bracket

The limiting mixture argument is not needed merely to obtain a strict anchor with a bound within one percent of the certified lower endpoint. Choose lambda=1/100 in Section 2. The resulting explicit finite mixture has modulus cap at most
\[
                         \frac{9999999}{10000000}.
\]
Using the exact endpoint bound and the previous strict certificate's bound
U_str<15892915/10000000000 gives
\[
 U_{1/100}
 <\frac{99}{100}\frac{79414837}{50000000000}
     +\frac1{100}\frac{15892915}{10000000000}
 =\frac{3970766719}{2500000000000}
 <\frac{158831}{100000000}.
\]
The [certified direct lower endpoint](direct-nine-density-agent82.md) is
\[
                       L=\frac{4529971}{2880000000}.
\]
Exact integer cross multiplication gives
\[
 \frac{158831}{100000000}<\frac{101}{100}L:
 \quad
 101\cdot4529971\cdot100000000
 -100\cdot158831\cdot2880000000
                  =9379100000000>0.
\]
The continuum certificates therefore give \(L\le p_9\le U_{\rm end}\) with upper-to-lower ratio less than 1.01. Both the tighter endpoint limsup and a concrete fixed-slack mixture also have upper-to-lower ratio less than 1.01, under the stated A22(D) transfer dependency. The latter strict mixture is sufficient for direct A22(D) completion, with no passage to zero slack. The denominator, cap and comparisons are exact; decimals play no role.

## Replay

```sh
python3 problems/irdcs-three-hit/sims/mixed_segment_endpoint_primal82.py problems/irdcs-three-hit/sims/mixed_segment_endpoint_primal144082.json
```

The discovery source is [mixed_segment_endpoint_discovery82.py](../sims/mixed_segment_endpoint_discovery82.py); optional discovery requires NumPy and SciPy, while the certificate replay above uses only the standard library. The stronger certified endpoint supersedes the earlier 982-segment fallback without deleting its immutable objects.
