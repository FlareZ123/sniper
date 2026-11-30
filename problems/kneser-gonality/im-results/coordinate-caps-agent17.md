# Coordinate restrictions at the nine residual ordinary Kneser pairs

**Status:** partial necessary conditions, not complete solutions of these pairs. Independent review pending. See [finite tail](small-rank-tail-agent17.md) for the residual list.

Let F be a hypothetical size alpha+1 family with no admissible component, let f=1_F and let its orthogonal affine projection be g=p+sum_i a_i(x_i-k/n), with sum_i a_i=0. As in the previous proofs every component has size at most L-1, where L is certified by iterated spectral cuts. Set q=k(n-k)/(n(n-1)).

## A sharper negative coefficient bound

Fix i. Restrict F to sets omitting i; this is a family in KG(n-1,k), of density C_i=p-k a_i/(n-1). The equality follows from conditional expectation of g and orthogonality of f-g to the indicator of omitting i. Every component in the restricted induced graph has at most L-1 vertices, since each is contained in an original component.

Let E be any exact radial PSD bound for normalized average internal degree of all subsets of KG(n-1,k) of size at most L-1. Summing over the restricted components, the normalized edge quadratic form is at most C_i E. Hoffman applied to the restricted Kneser graph gives the lower bound (1+r')C_i^2-r'C_i, where r'=k/(n-k-1). Dividing when C_i>0 gives C_i<=(r'+E)/(1+r'); the zero case also satisfies this inequality. Consequently every coefficient satisfies

    a_i >= -A,
    A = ((r'+E)/(1+r')-p)(n-1)/k.

This is stronger than bounding the restricted quadratic form merely by the global edge budget. Also, summing the positive-part Hoffman bounds over all i is valid: every disjoint edge omits exactly n-2k coordinates, and the normalization ratio is ((n-k)/n)(1-k/(n-k))=(n-2k)/n. Hence the original normalized edge quadratic form is at least

    (1/n) sum_i max(0,(1+r')C_i^2-r'C_i).

## Positive coefficient exclusion by conditional PSD retention

If any a_i>=B, the corresponding full-star outsiders number t_actual=N(p(1-k/n)-q a_i). This follows by the same orthogonality and the slice covariance matrix. Thus t_actual is at most ceil(N(p(1-k/n)-q B)). From this initial bound, the exact mixed-slice cross-loss and componentwise PSD retention bootstraps of the preceding manuscript apply without a Boolean pair-gap assumption. Three rational plans force contradiction, so every a_i<B in those cases.

| k | n | L | A (upward rational bound) | B (strict upper, if proved) |
|---:|---:|---:|---:|---:|
|5|13|18|.503|—|
|6|15|46|.516|—|
|6|16|26|.297|.300|
|7|18|66|.299|—|
|8|20|173|.309|—|
|9|22|473|.329|—|
|9|23|265|.183|.300|
|10|25|697|.198|.400|
|11|27|1912|.208|—|

[Exact replay](../sims/coordinate-caps-agent17.py) reconstructs the rational PSD records (compressed JSON data only) and checks all nine negative caps and the three conditional positive exclusions. It imports the earlier local-retention replay code, not any optimizer. The same records passed exact local replay.

A useful next step is a stronger Boolean moment / affine-coefficient obstruction exploiting these two-sided bounds. In particular at (9,23), all coefficients have span below .483, close to the joint Johnson/Kneser all-low Dirichlet exclusion threshold (about .465). The cubic Hermite moment envelope, ordinary variance bound, and the currently available Dirichlet criterion do not close this gap. Do not report any of the nine pairs as resolved by this note.
