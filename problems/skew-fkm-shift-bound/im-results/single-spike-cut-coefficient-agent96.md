# Exact top separated coefficient for single-spike fence profiles

**Status:** proved author-level partial theorem; independent mathematical review and external-priority assessment pending. This is a separated-cone obstruction, not a counterexample to the original univariate Fomin–Kirillov–Macdonald conjecture and not a new complete-solution count.

## Statement

For integers (p,q\ge1) and (0\le r\le q), let
[
 a=(0,\ldots,0,\underset{r}{p},0,\ldots,0)
]
be the profile with all (p) plus-steps in one of the (q+1) blocks. Let (G) range over consecutive groups of the profile entries induced by a cut set (C\subseteq\{1,\ldots,q\}). Write (m_G) for the sum of the entries in (G) and (k_G) for its length. The top separated-coordinate coefficient is
[
 \Lambda_{p,q}(a)=(p+q+1)!
 \sum_{C\subseteq\{1,\ldots,q\}}
 (-1)^{q-|C|}\prod_G\frac{k_G!}{(m_G+k_G)!}.
]
Then
[
\boxed{\Lambda_{p,q}(a)=
 \begin{cases}
 (-1)^{q-1}p q!,&r=0\text{ or }r=q,\\[2mm]
 (-1)^q p(p+1)(q-1)!,&0<r<q.
 \end{cases}}
]
In particular, the value is independent of the location of an interior spike.

## Consequence for cap-one separated representations

Under the standard Möbius/binomial transform of the cut polynomial, any representation with nonnegative coefficients and all (q) shifts in the minority variable in ([0,1]) has nonnegative top separated-coordinate coefficient:
[
 \Lambda_{p,q}(a)=\sum_\nu c_\nu\prod_{j=1}^q(1-t_{\nu,j})\ge0.
]
Thus no such representation exists when (q) is even and the spike is at an endpoint, or when (q) is odd and the spike is interior. The opposite-parity cases have positive top coefficient and are not decided by this test. A nonnegative top coefficient is only a necessary condition, not a construction.

This extends the finite 4+4 cut-census obstruction by giving a closed formula for a family with arbitrary (p,q). It remains a method barrier for the separated cone only; it does not imply failure of the original one-variable integer shift-word conjecture.

## Proof

For a run of (n) zero entries, let (Z_n) be the signed sum of all consecutive block decompositions, where a block of length (k) has weight ((-1)^{k-1}k!/k!=(-1)^{k-1}). The empty run has (Z_0=1), and first-block decomposition gives
[
 Z_n=\sum_{k=1}^n(-1)^{k-1}Z_{n-k}.
]
As formal power series,
[
 \sum_{n\ge0}Z_nx^n
 =\frac{1}{1-\sum_{k\ge1}(-1)^{k-1}x^k}
 =\frac{1}{1-x/(1+x)}=1+x.
]
Hence (Z_0=Z_1=1) and (Z_n=0) for every (n\ge2).

Exactly one group in a cut partition contains the unique nonzero profile entry (p). If it absorbs (a) zeros to its left and (b) zeros to its right, the outside zero runs contribute (Z_{r-a}Z_{q-r-b}). Only (r-a,q-r-b\in\{0,1\}) survive. The central block has length (a+b+1), mass (p), and signed weight
[
 (-1)^{a+b}\frac{(a+b+1)!}{(p+a+b+1)!}.
]

At (r=0) (symmetrically (r=q)), the two surviving pairs are ((0,q)) and ((0,q-1)), giving
[
 (p+q+1)!\left((-1)^q\frac{(q+1)!}{(p+q+1)!}
 +(-1)^{q-1}\frac{q!}{(p+q)!}\right)
 =(-1)^{q-1}p q!.
]
For (0<r<q), the four pairs are
[
 (r,q-r),\ (r,q-r-1),\ (r-1,q-r),\ (r-1,q-r-1),
]
with central lengths (q+1,q,q,q-1). Their sum is
[
 (-1)^q\big[(q+1)!-2q!(p+q+1)
 +(q-1)!(p+q)(p+q+1)\big].
]
The bracket divided by ((q-1)!) is
[
 q(q+1)-2q(p+q+1)+(p+q)(p+q+1)=p(p+1),
]
proving the interior formula. The transformed coefficient of any cap-one product is (c_\nu\prod_j(1-t_{\nu,j})\ge0), which gives the obstruction.

## Exact reproducibility

- `../sims/spike_lambda96.py` checks the zero-run cancellation through length 79 and verifies all 4,600 cases with (1\le p,q\le20) and every spike position using exact rational arithmetic.
- `../sims/SpikeLambda96.lean` kernel-checks the reduced formula for all (1\le p,q\le20) and (0\le r\le q), using Lean 4.36.0 core only. This is finite arithmetic replay, not a formalization of the generating-function argument or a formal proof for unbounded (p,q).

The mathematical proof is uniform in (p,q); independent reconstruction and novelty comparison remain outstanding.
