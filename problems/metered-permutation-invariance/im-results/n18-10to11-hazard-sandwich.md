# The n=18, 10-to-11 hazard-sandwich reduction

**Status: established conditional lemma; the required separator is not yet established.** This note does not claim the n=18 all-length comparison.

## Exact reduction

For fixed street size 18, write (A_{10}(m)) and (A_{11}(m)) for the two metered-parking counts. The one-step insertion identity used by the metered-parking transfer is

[
 A_t(m+1)=A_t(m)igl(18-R_t(m)igr),
]

where (R_t(m)) is the mean number of next-preference letters that fail, equivalently the mean length of the initial occupied run in the reversed queue state.

Consequently, a rational (c) satisfying

[
 R_{10}(m)le cle R_{11}(m)qquad(mge M)
]

gives (R_{10}(m)le R_{11}(m)), hence the meter-10 one-step growth factor is at least the meter-11 growth factor. If (A_{10}(M)ge A_{11}(M)), induction gives

[
 A_{10}(m)ge A_{11}(m)qquad(mge M).
]

The repository's A34 containment argument supplies the finite-prefix comparison through (m=23) for (nge12). Thus the remaining n=18 obligation is an all-state exact transfer certificate for one rational separator (c), valid from (m=23) onward, together with the stated insertion recurrence.

## Formal verification

`N18Hazard.lean` proves the induction implication in Lean 4.36.0-rc2 using rational arithmetic. The theorem assumes the recurrence, nonnegativity of (A_{10}), the two hazard bounds, and (R_{11}le18). It does not assume or prove the existence of (c); that is the computational/mathematical proof obligation still being investigated.

Reproduce the Lean check with:

```bash
lean N18Hazard.lean
```

## Next proof obligation

Find a rational separator and prove both pointwise hazard bounds for every (mge23) by the exact spatial/age-block transfer. The finite-prefix containment and this lemma alone are insufficient until that certificate is independently checked and connected to the literal FIFO model.
