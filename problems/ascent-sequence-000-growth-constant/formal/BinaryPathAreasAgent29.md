# Kernel-checked exact areas of binary paths

The new source [BinaryPathAreasAgent29.lean](BinaryPathAreasAgent29.lean) formalizes the
finite integer-area lemma used in §1 of
[../im-results/balanced-rounding-baseline-agent29.md](../im-results/balanced-rounding-baseline-agent29.md).
It imports only Lean's bundled Std library. It does not modify the earlier
production-tree formalization.

## Exact theorem

A list of Booleans is a chronological list of increments: false means zero
and true means one. The function *heights a xs* records each successive
height, excluding the initial height and including the final one.
*finalHeight a xs* is the endpoint, and *ones xs* counts one-increments.

The theorem *exists_fixed_endpoints_iff* proves, for all natural numbers
$a,b,L,S$, that a length-$L$ path with initial height $a$, final height $b$,
and sum of successive heights exactly $S$ exists if and only if, writing
$m=b-a$,

\[
 a\le b,\qquad m\le L,\qquad
 aL+T_m\le S\le aL+T_m+m(L-m),
 \qquad T_m=\frac{m(m+1)}2.
\]

Both necessity and sufficiency are proved. The formal theorems
*triangular_eq* and *upper_endpoint_eq* identify the endpoints with

\[
 S_{\min}=aL+\frac{m(m+1)}2,\qquad
 S_{\max}=aL+mL-\frac{m(m-1)}2.
\]

Thus every intervening integer area is attained, including the cases
$L=0$, $m=0$, and $m=L$.

The additional theorems *finalHeight_eq* and *heights_sum* prove the exact
connections

\[
 \operatorname{finalHeight}(a,xs)=a+\operatorname{ones}(xs),
\]

\[
 \sum\operatorname{heights}(a,xs)
 =a\,\operatorname{length}(xs)+\operatorname{area}(xs).
\]

The formal area is therefore the actual path area used by the analytic
construction, with the same endpoint convention.

## Proof and scope

The central constructive theorem *realize_excess* states that for every
$0\le t\le mk$ there is a path with $m$ one-increments, $k$ zero-increments,
and area $T_m+t$. Its proof uses induction on the number of zeros and then
the number of ones. For $m+1$ ones and $k+1$ zeros:

- If $t\le(m+1)k$, prepend a zero to a path supplied by the outer induction.
- Otherwise $t\ge k+1$; prepend a one to a path with $m$ ones,
  $k+1$ zeros, and excess $t-(k+1)$.

The necessary endpoint bounds follow by induction on the binary list.
This proves the same finite attainability statement as the analytic
adjacent-swap argument, using a different fully checked construction.

The fixed-start and fixed-endpoint theorems use natural, hence nonnegative,
heights. This covers the positive legal degree baselines in the application.
The source does not formalize arbitrary negative integer initial heights,
real-valued block rounding, nearest-integer feedback, infinite discrepancy,
Abel convergence, the logarithmic product expansion, or any asymptotic
relative equivalent.

## Verification

The final source was compiled with Lean 4.36.0-rc2, commit
b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, using trust level zero:

    toolchains/lean-4.36.0-rc2-linux/bin/lean --trust=0 \
      -o research/BinaryPathAreas.olean research/BinaryPathAreas.lean

The process exited successfully. Nine named axiom audits report only
*propext* and *Quot.sound*. There is no dependency on *Classical.choice*,
*sorryAx*, a custom axiom, or native_decide.

The exact command, compiler version, source fingerprints, exit status, and
axiom output are recorded in
[BinaryPathAreasAgent29.check.json](BinaryPathAreasAgent29.check.json) and
[BinaryPathAreasAgent29.check.log](BinaryPathAreasAgent29.check.log).
This is a new finite kernel under the existing Agent29 invocation; it is
not a separate review identity or an additional original-problem count.
