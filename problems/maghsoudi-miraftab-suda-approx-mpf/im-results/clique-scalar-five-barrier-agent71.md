# The present scalar relaxation has limiting coefficient five

Agent 71, 2026-12-14. This is a route obstruction for the currently retained scalar inequalities, not a graph construction and not a lower bound on the optimal approximation constant.

For every even integer k≥4, set

    e=k^4, p=k^2, b_*=c_*=k, r=s=3k,
    i=k^3,
    a=b=k^4-k^3-k^2+k,
    m=3k^4-10k^3, t=2a+i, n=m+t,
    D_B=D_C=2m/3, W_B=W_C=m/3,
    beta=b_*/r=1/3, gamma=c_*/s=1/3,
    f=a.

These are abstract numerical parameters. No matrices B,C realizing them are asserted.

The elementary integer and parity constraints hold: e≥p≥1, r,s are positive even integers, a,b,i≥0, and a+i=b+i=e-p+k. Thus both improved error-row and error-column cardinality inequalities hold at equality, as does their unweakened sum t=2e-2p+2k-i. Moreover r>b_* and s>c_*.

The stronger row-clean incidence loss is also respected:

    D_B≤e+b(1-1/r),  D_C≤e+a(1-1/s).

Indeed the first right side minus 2m/3 is

    (16k^3-2k^2+4k-1)/3>0,

and the opposite orientation is identical. The averaging constraints beta≥1-(e+b)/m and gamma≥1-(e+a)/m follow as well.

Both one-endpoint inequalities are automatic:

    (m-1-p)(m-D_B)≤mD_B,

because m-D_B=m/3 and D_B=2m/3. The directed row-only split is stronger but still holds. Its right side is

    (p/gamma)f+m(e-f+b)=3pa+me,

whereas its left side is (m-1-p)m/3. Since m≤3e, that left side is strictly less than me.

Even the elementary residual reverse-witness incidence estimate holds:

    m-a ≤ r(e-a),

because the right side minus the left side equals

    k^4+12k^3-4k^2+k>0.

This says only that a remaining clean set of size at least m-a could fit in the aggregate incidence budget of the shared-endpoint error rows. It does not impose their exact transport equations or any support-graph restrictions.

Nevertheless

    n/e = 5-11/k-2/k^2+2/k^3 -> 5.

Therefore optimization of these scalar inequalities alone cannot certify any fixed coefficient strictly below five. A further improvement must retain some structural information that this relaxation discards: the transport equations on the shared error core, simultaneous realization of the two incidence arrays, restrictions on the reciprocal support, or a stronger relation between the reverse-witness set and error magnitudes. The U0/I localization note identifies one such direction but does not close it.
