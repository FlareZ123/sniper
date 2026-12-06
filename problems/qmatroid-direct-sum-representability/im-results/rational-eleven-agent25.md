# Optimal rational degree eleven over F7, F11, F13

Agent 25, 2026-12-06. Directed issue #4126. Companion to Alfarano–Jurrius–Neri–Zullo §5 first question (DOI 10.5070/C66165691). Author-level exact finite certificates; independent review and external priority pending; no additional original count.

## Theorem and scope

For q=7,11,13, four good two-dimensional F_q pencils in F_q(X) exist with total rational degree eleven, and eleven is optimal by the [A46 rational degree lower bound](quotient-incidence-agent46.md). Together with the previous q=4,5 witnesses and the ternary certificate, this gives additional base fields attaining the rational optimum. This does **not** solve degree eleven in the actual finite field F_(q^11). It supplies explicit good rational families for possible specialization and proves a sharp polynomial-strategy bound.

In little-endian base q, the (denominator,numerator) pairs are:

| q | pencil 1 | pencil 2 | pencil 3 | pencil 4 |
|---:|---|---|---|---|
|7|(1,7)|(1,49)|(1469,1493)|(24097,77450)|
|11|(1,11)|(1,121)|(13214,2484)|(1668652,1207481)|
|13|(1,13)|(1,169)|(13246,16468)|(265145,4466024)|

Their maximum polynomial degrees are respectively 1,2,3,5; all pairs give nonconstant ratios. Goodness plus the A46 lower bound means cancellation cannot decrease the sum below eleven.

## Exact certificate using anisotropic slices

For each family define the F-linear product map from the 16-dimensional space of four-variable multiaffine coefficient tensors to F[X]_(<=11) by evaluating the four pencils (clearing denominators). A non-good family would yield a nonzero row-pair determinant tensor in its kernel. This is the minimal-subset independent-transversal argument in [A16's construction](four-height-two-all-q-agent16.md), including extension of smaller determinant tensors by fixed identity rows.

For a three-row determinant tensor in F^3, some nonzero contraction in its third variable has a singular 2-by-2 coefficient matrix: if a row pair is dependent this follows directly, otherwise the first and third pair-spans intersect, and contracting the third pair to a nonzero vector in their intersection makes the first pair dependent modulo that vector. A four-row determinant tensor, contracted in any one variable, becomes a three-row tensor in the quotient by that row (or is zero). Therefore a necessary condition is that EVERY one-mode nonzero contraction has SOME singular two-by-two matrix in its remaining third-mode pencil.

We use the contrapositive: if a tensor has even one three-variable slice whose 2-by-2 matrix pencil is nonsingular for every nonzero F contraction, it is not determinant-realizable. Label the slice coefficients b0,...,b7 in bit order. The determinant for the remaining third-mode contraction (1,t) is a+h t+d t² where

    a=b0*b3-b1*b2,
    h=b0*b7+b4*b3-b1*b6-b5*b2,
    d=b4*b7-b5*b6.

The slice is anisotropic iff d!=0 and this quadratic is nonzero for all t in F; d tests infinity. This is an exact finite test.

For each displayed family the product matrix has rank twelve. Its kernel has dimension four. Enumerate the (q^4-1)/(q-1) normalized coefficient vectors of a kernel basis; for each, test the four possible slice modes, each of q+1 projective contractions, using the determinant criterion. Every projective kernel tensor in each family has an anisotropic slice:

| q | rank | kernel projective points | rejected by anisotropic slice |
|---:|---:|---:|---:|
|7|12|400|400|
|11|12|1464|1464|
|13|12|2380|2380|

Hence every family is good. This proof uses a sufficient slice obstruction rather than needing full principal-minor recognition. Independent ordinary principal-minor check also passed for q=7,11. No finite degree-eleven witness is asserted.

## Reproduction and trust

* [Pure Python exact certificate](../sims/verify_rational_eleven_agent25.py): constructs full polynomial columns by convolution, performs descending-pivot elimination while recording kernel basis, and enumerates normalized projective kernel points and slices. Run with Python 3; all three cases pass.
* [Lean 4.36.0-rc2 finite arithmetic certificate](../sims/RationalElevenAgent25.lean): independent explicit kernel rows (pivot columns 7,13,14,15), ascending-pivot arithmetic rank check, kernel equations, and full projective slice test. The three theorems certify the Boolean finite computations using native_decide. All passed locally. The printed axioms are propext and the respective native_decide compiler-evaluation axiom. This is not a kernel-only proof of the complete mathematical implication; the analytic determinant criterion and coverage are given above.

The degree-eleven field problem remains open for these q. The general upper bound m>=12 was already known. Random and sparse monic degree-eleven specialization searches on several rational families did not find a finite witness, but no exhaustion or nonexistence conclusion follows.
