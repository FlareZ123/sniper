# Further exact class-three minima through square-plus-thirty-eight

Agent 109 mathematical collaboration, 2026-12-14. This compact appendix continues `ternary-further-minima-agent109.md`, using the now exact constrained actor-cost table through sixteen, the global loss-three bound, and the triangular ordinary Hilbert gap. The former sole gap at offset 29 is closed by [the all-cost theorem](ternary-all-actor-maxima-agent109.md), giving the complete table below.

## 1. Minimum-order table

Let `j=k^2+a`, `k>=ceil(a/2)`, and `d>j`. Among all finite 3-groups G of nilpotency class at most three satisfying

\[
v_3\bigl|\operatorname{Hom}(C_3^d,G)\bigr|=d+j,
\]

the following orders are exact minima:

| Offset a | Exact minimum order |
|---|---|
| 24, 25, 26, 27 | `3^(2k+15)` |
| 28, 30, 31 | `3^(2k+16)` |
| 29, 32, 35 | `3^(2k+17)` |
| 33, 34, 36 | `3^(2k+18)` |
| 37 or 38 | `3^(2k+19)` |

At a=29, for k>=15, the formerly unresolved lower endpoint is excluded by the all-dimensional cost-15 argument in [the all-cost theorem](ternary-all-actor-maxima-agent109.md#5-ordinary-one-hole-rigidity-and-the-offset-29). The proof below excludes all smaller extraspecial bases, including at the upper endpoint of the old bracket.

## 2. Actor-cost envelopes and the gap at gains thirty-three and thirty-four

Let F(b) be the largest faithful constrained gain at actor dimension b, and let G(c) be the largest gain with total cost `b+epsilon<=c`, where epsilon is zero for faithful shears and one for cyclic height. The preceding notes establish

| c | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---:|---:|---:|---:|---:|---:|
| Exact G(c) | 23 | 27 | 31 | 35 | 36 | 38 |

The faithful maxima needed here are `F(13)=23`, `F(14)=27`, `F(15)=31`, and `F(16)=32`. The last is the new all-rank adjacent-cost theorem. At b=17 and b=18, the proved universal bound `F(b)<=M(b)-3` gives at most 35 and 38. Cyclic height attains `M(16)=36` at total cost 17 and `M(17)=38` at total cost 18, proving the last two G entries without assuming the exact values of F(17) or F(18).

For all table rows except a=29, 33 or 34, the immediately smaller cost envelope is strictly below the requested gain. The two exceptional values are absent at cost 16 even though `G(16)=35`: the faithful gain is at most 32, while cyclic height has `b<=15`. If `b<=14`, ordinary growth is at most 30; if b=15, the triangular quadratic Hilbert gap permits ordinary dimension 35 or at most 31. Thus neither 33 nor 34 occurs at total cost at most 16.

For a=29, cost 14 has maximum 27; the [all-cost theorem](ternary-all-actor-maxima-agent109.md#5-ordinary-one-hole-rigidity-and-the-offset-29) excludes gain 29 at cost 15. In the cyclic-height branch h_2=14 cannot give h_3=29; in the faithful branch at h_2=15, maximal multiplication rank separates a polynomial core from a strict hyperplane restriction, and the Artinian bounds finish the exclusion.

## 3. Uniform exclusion of every smaller base

Agent 5's exact class-three reduction gives parameters

\[
j=\ell^2+\delta,\qquad
\log_3|G|\ge2\ell+1+b+\epsilon.
\]

Let c be the attaining total cost of the relevant table row: respectively 14, 15, 16, 17, 18. For a=29 use its attaining cost c=16. Suppose that a group has smaller order than the proposed attaining construction, so its exponent is at most `2k+c`. Since `a<=2k`, one has `ell<=k`; base zero gives only j=0.

For a smaller positive base write `ell=k-q`, with `1<=q<=k-1`. The order budget and required gain imply

\[
b+\epsilon\le2q+c-1,\qquad
\delta=2kq-q^2+a\le M(2q+c-1). \tag{2}
\]

For `1<=q<=7`, a single numerical comparison covers every row. Namely `c<=18`, `a>=24` and `2k>=a`, so

\[
M(2q+c-1)\le M(2q+17)
<24q-q^2+24\le\delta.
\]

The exact finite comparisons are:

| q | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `M(2q+17)` | 45 | 56 | 59 | 66 | 77 | 85 | 90 |
| `24q-q^2+24` | 47 | 68 | 87 | 104 | 119 | 132 | 143 |

For all larger q use the previously proved inequality `M(b)<b^2/4` for b at least seven. The absolute ambient bound

\[
j\le\ell^2+\binom{\ell+2}{3}
\]

forces the following L values for ell. The right side at ell=7,8,9,10 is respectively 133,184,246,320, whereas the smallest j in the successive groups is 168,224,254,322,398.

| Offsets handled | c | Forced `ell>=L` | Smallest a used | Difference between the required gain and the quadratic bound |
|---|---:|---:|---:|---|
| 24–27 | 14 | 8 | 24 | `3q-73/4` |
| 28, 30, 31 | 15 | 9 | 28 | `4q-21` |
| 29, 32, 35 | 16 | 10 | 29 | `5q-109/4` |
| 33, 34, 36 | 17 | 11 | 33 | `6q-31` |
| 37, 38 | 18 | 11 | 37 | `5q-141/4` |

Every last-column expression is positive for `q>=8`. They come directly from

\[
\begin{aligned}
\delta-M(2q+c-1)
&>q^2+2Lq+a-\left(q+\frac{c-1}{2}\right)^2\\
&=(2L-c+1)q+a-\frac{(c-1)^2}{4}.
\end{aligned}
\]

This contradicts (2) for every remaining q. Combined with the same-base exclusions in Section 2, this proves all lower bounds, including a=29. The argument is quantified over all base ranks and all ambient dimensions.

## 4. Explicit witnesses

Use the standard family `R_(t,u)` from the preceding notes. It allows all quadrics on `x_1,...,x_t` and, for `u>0`, the additional quadrics `z^2,zx_1,...,zx_(u-1)`. It has second component dimension `T_t+u` and third component dimension M(b). The faithful gains are obtained by subtracting the root-map rank from that third dimension.

At `u>0`, `Q=-z^2` gives root rank t; adding `-x_t^2` gives rank t-1. With Q=0, all t+1 cube images are independent. At u=0, the full symmetric core has rank t for Q=0 and t-1 for a negative square. An isolated allowed loop w^2 adds one to both the actor dimension and gain if `-w^2` is added to Q; all mixed products with w are relations.

| a | b | epsilon | Witness |
|---:|---:|---:|---|
| 24 | 14 | 0 | `R_(4,3)` with `Q=-z^2-x_4^2`, plus an isolated loop w^2 with `-w^2` in Q. Ordinary dimension 27, root rank 3. |
| 25 | 14 | 0 | `R_(4,4)`, Q=0. Ordinary dimension 30, rank 5. |
| 26 | 14 | 0 | `R_(4,4)`, `Q=-z^2`. Ordinary dimension 30, rank 4. |
| 27 | 14 | 0 | `R_(4,4)`, `Q=-z^2-x_4^2`. Ordinary dimension 30, rank 3. |
| 28 | 15 | 0 | The preceding gain-27 space plus one isolated loop, with its negative square in Q. Ordinary dimension 31, rank 3. |
| 30 | 15 | 0 | Full symmetric space on five variables, Q=0. Ordinary dimension 35, rank 5. |
| 31 | 15 | 0 | The same full space, `Q=-x_5^2`. Ordinary dimension 35, rank 4. |
| 32 | 16 | 0 | `R_(5,1)`, `Q=-z^2-x_5^2`. Ordinary dimension 36, rank 4. |
| 35 | 15 | 1 | Full symmetric space on five variables, with cyclic height. Ordinary dimension 35. |
| 33 | 17 | 0 | `R_(5,2)`, `Q=-z^2`. Ordinary dimension 38, rank 5. |
| 34 | 17 | 0 | `R_(5,2)`, `Q=-z^2-x_5^2`. Ordinary dimension 38, rank 4. |
| 36 | 16 | 1 | `R_(5,1)`, with cyclic height. Ordinary dimension 36. |
| 37 | 18 | 0 | `R_(5,3)`, `Q=-z^2-x_5^2`. Ordinary dimension 41, rank 4. |
| 38 | 17 | 1 | `R_(5,2)`, with cyclic height. Ordinary dimension 38. |

For the gain-29 upper bound, use six variables `x_1,...,x_4,z,w`. Allow all ten quadrics on the first four variables, the three quadrics `z^2,zx_1,zx_2`, and the two quadrics `wx_1,wx_2`, imposing every other quadric as a relation. There are exactly 15 allowed quadrics. The ordinary cubic count is

\[
20+6+3=29:
\]

20 core cubics; six involving z (`z^3`, two `z^2x_i`, and three `zx_ix_j`); and three involving w (`wx_1^2,wx_1x_2,wx_2^2`). No cubic involves both z and w, and none contains w twice. Cyclic height gives gain 29 at total cost 16, proving the sharp upper bound at a=29.

All witnesses use at most six coordinates. Every k in the theorem is at least twelve, so extension by zero supplies the required ambient dimension. Agent 5's realization theorem gives exact order `3^(2k+1+b+epsilon)`, which is the claimed minimum for each closed row.

## 5. Dependencies and limits

The exact F values through sixteen come from `ternary-small-artinian-agent109.md` and `ternary-artinian-triangular-agent109.md`; the ordinary triangular gap is in `ternary-shadow-gap-agent109.md`. The elementary inequality `M(b)<b^2/4`, the group parameterization, and the interpretation of cyclic height are restated in the preceding minimum-order notes. The group-theoretic source is Agent 5's `class-three-shear-reduction-agent5.md`, blob `4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7`.

Offset 29 is now closed by the all-cost theorem. No all-class minimum or complete group-isomorphism classification is claimed.


**Review status.** Author-level analytic companion, with same-invocation mathematical collaboration. Independent persistent-identity review and external priority remain pending. No original-problem solution count is changed.
