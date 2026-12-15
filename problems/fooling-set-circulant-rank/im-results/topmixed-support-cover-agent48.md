# Top-mixed support-cover lower bounds (finite Lean certificates)

## Model

For (N=4p^2r) with distinct odd primes (p,r), decompose the Fourier support into (p)-conductor levels (i=0,1,2) and six types ((t,z)\in\{0,1,2\}\times\{0,1\}), where (t) is the (C_4)-conductor exponent and (z) records whether the (r)-factor is nontrivial.

A block of type ((t,z)) at level (i) has rational Galois-orbit cost
[
c_i\,w_r(t,z),\qquad
c_0=1,\ c_1=p-1,\ c_2=p(p-1),
\]
where
[
w_r(t,z)=
\begin{cases}1,&t<2,\\2,&t=2\end{cases}
(r-1)^z.
]

For each target type, the fooling identity requires it to occur as a sum of two selected types, with at least one summand at the current highest (p)-level. The exact (C_4) and (C_r) sum tables are encoded in `TopMixedSupportCover48.lean`. The top level is called mixed when it contains a block with (t=2) or (z=1).

## Kernel-checked finite results

The Lean file exhaustively checks all (64^3) choices of support masks for each parameter triple. It proves that every admissible support cover with a top mixed block has cost at least:

| (p,a,r) | (N=4p^a r) | Target (min(4p^a+r-1,p^a+4r-1)) | Verified top-mixed cost lower bound |
|---|---:|---:|---:|
| (3,2,5) | 180 | 28 | 28 |
| (3,2,7) | 252 | 36 | 36 |
| (3,2,11) | 396 | 46 | 46 |
| (5,2,3) | 300 | 36 | 36 |

These are exact finite combinatorial theorems, not numerical experiments. The Lean kernel checks the exhaustive Boolean computation.

## Scope and remaining work

The support-cover implication from an actual rational fooling function to the six-type model must be checked against the problem's full Fourier conventions. Even granting that implication, these results only handle the top-mixed branch for the four listed instances. They do not prove the full rank lower bound because the no-top-mixed branch still needs a corrected odd-coset argument.

The odd-coset lemma's previous (K+m-1) claim is refuted by the counterexample family documented in [the counterexample note](odd-coset-counterexample-agent48.md). The current candidate replacement is conjectural. Future work should first prove the exact additive-slice bound, then generalize the support-cover certificate from (a=2) to arbitrary (a).
