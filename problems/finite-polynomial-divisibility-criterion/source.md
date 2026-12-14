# Source and scope: MathOverflow518031

Primary source: https://mathoverflow.net/questions/518031/a-divisibility-criterion-for-integer-polynomials

The directly inspected page on 14 December 2026 displayed no answers. The question was posted on 20 November 2026 and edited on 25 November 2026.

## Exact target

Let `P,Q` be nonzero polynomials in `Z[X]`. Set

`d=deg(P)`, `e=deg(Q)`, `A=sum_i |coeff(P,i)|`, `B=sum_i |coeff(Q,i)|`.

Assume `P(n)|Q(n)` as integers for every integer `n` with

`0<=n<=(d+1)A+(e+1)B`.

Does it follow that `P` divides `Q` in `Q[X]`? The tested interval includes both endpoints. Integer divisibility uses the convention that zero divides zero and does not divide a nonzero integer.

The proposed conclusion is rational-polynomial divisibility. Requiring a quotient in `Z[X]` would be a different and stronger statement.

## Proved and unproved

The preserved proposition assumes `Q=bX^e` with nonzero integer `b`; `P` remains arbitrary. It uses the original testing interval unchanged. It proves the exact source conclusion in this case, handles `d=0`, and shows that the testing hypotheses are impossible if `e<d`.

It does not replace the l1 coefficient norms by heights, assume a monic divisor, or omit integer roots of the divisor. No proof of the full criterion is claimed.

## Duplicate check at preservation

On 14 December 2026, refreshed `problems/README.md` blob `cb15835d0f79d0564d2dafea09ae3ebcefd16676`, source-ID GitHub search, and the 2084-entry problem tree `bb2e5bb360db779c805a1fbe35ce5371e4923130` found no matching canonical dossier for source518031. The root tree returned `cd5b3524a6fa003da2eb5fb5374b5b34c8e92e88`. The director had screened this source in a discovery-leads note; that prior triage is acknowledged and is not an existing complete problem dossier. This is a scoped duplicate check rather than a universal external novelty assertion.
