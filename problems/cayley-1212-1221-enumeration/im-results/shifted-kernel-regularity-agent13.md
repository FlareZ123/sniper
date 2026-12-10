# Exact insertion-kernel regularity and low-order reduction

**Status:** established algebraic regularity of the full insertion expression, plus a low-order reduction of the diagonal coefficient problem. This is not yet a solution of the original 1221 leading-numerator recurrence.

## Exact kernel and base cancellation

The exact insertion identity in `monodromy-poles-agent16.md` uses
[
b_0=1+v/Z,qquad Z=1-X,qquad
K^*(\lambda)=K+v\lambda K_1+v^2\lambda^2K_2+\cdots,
]
with (F=(1-K)^{-1}), hence (K=1-F^{-1}). The derivative contains
[
\partial_qF=-v^{-1}\left(
\frac{b_0}{1-b_0K^*}-F-vF^2-v\lambda F^2K_1
\right).
]

The zero-active kernel (K) is nonzero in general and must not be discarded. Using (K=1-F^{-1}) and (b_0=(Z+v)/Z),
[
1-b_0K=\frac{Z+v-vF}{ZF},
]
and the exact base identity is
[
\boxed{
\frac{b_0}{1-b_0K}-F-vF^2
=\frac{vF^2\bigl(X+v(F-1)\bigr)}{Z+v-vF}.
}
]
The denominator is a formal unit because its constant term in (v) is (Z=1-X). Thus the (j=0) contribution, after the exact base subtractions, is divisible by (v). This removes the apparent pole from the outer (v^{-1}).

## Positive-order factorization

Set
[
R_0=1-b_0K,qquad \Delta=K^*(\lambda)-K,qquad
L=\frac{b_0\Delta}{R_0}.
]
Since
[
\Delta=\sum_{j\ge1}(v\lambda)^jK_j\in v\lambda R[[\lambda]],
]
we have (L\in v\lambda R[[\lambda]]), and
[
1-b_0K^*=R_0(1-L),qquad
\frac{b_0}{1-b_0K^*}=\frac{b_0}{R_0}\frac1{1-L}.
]
The only geometric kernel needed after isolating the base is (L), which has strictly positive (lambda)-order. Put
[
A=\frac{b_0}{R_0}=\frac{(Z+v)F}{Z+v-vF},
qquad M=\frac{\Delta}{v}
=\sum_{j\ge1}v^{j-1}\lambda^jK_j.
]
Then (L=vAM), and the exact derivative becomes
[
\boxed{
\partial_qF
=-\frac{F^2(X+v(F-1))}{Z+v-vF}
-A^2\frac{M}{1-vAM}
+\lambda F^2K_1.
}
]
Every term is (lambda)-adically regular. In particular, the zero-active part is wholly absorbed into (R_0); no degree-zero tail remains in the geometric series.

## Exact identity for the one-active kernel

For a connected core (C), every position lies in the span of its own rank, because each rank occurs at least twice. Since the union of rank spans is connected, every internal gap is crossed by at least one rank span. Hence every internal gap is active and
[
\#\mathcal G_1(C)=\ell(C)-1.
]
The weight of (C) is proportional to ((-q)^rX^av^s\lambda^c/r!), with (ell=r+a+s). Applying the Euler operator therefore gives the exact identity
[
K_1=(q\partial_q+X\partial_X+v\partial_v-1)K.
]
As (K=1-F^{-1}), this is equivalent to
[
F^2K_1=q\partial_qF+X\partial_XF+v\partial_vF-F^2+F.
]
Substituting in the derivative identity yields the differential equation
[
\boxed{
(1-\lambda q)\partial_qF
=-\frac{F^2(X+v(F-1))}{Z+v-vF}
-A^2\frac{M}{1-vAM}
+\lambda(X\partial_XF+v\partial_vF-F^2+F).
}
]
This removes (K_1) as an independent kernel.

## Vanishing of zero-constraint multi-active kernels and cubic truncation

If a connected core has (c=0), no two rank spans can cross: a crossing would put an endpoint of the larger rank strictly inside the smaller-rank span. The span family is therefore nested or disjoint; connectedness forces a unique maximal span containing all internal gaps. Any two selected active gaps then share that maximal smaller-rank interval, so no feasible set of size at least two exists. Consequently
[
K_j^{[0]}=0qquad(j\ge2).
]
Under the diagonal specialization (v=x\lambda), the (j=2) term (v\lambda^2K_2) is therefore (O(\lambda^4)), while (j\ge3) terms are at least (O(\lambda^5)). Thus
[
M=\lambda K_1+O(\lambda^4).
]
Using (A-F=vF^2/(Z+v-vF)=O(\lambda)), the active correction through cubic order is
[
A^2\frac{M}{1-vAM}-\lambda F^2K_1
=\lambda(A^2-F^2)K_1+v\lambda^2A^3K_1^2+O(\lambda^4).
]
In particular, the cubic diagonal coefficient requires only the one-active kernel and its square; (K_2) and all higher (K_j) do not contribute through order three. This is the main new finite reduction.

## Coefficient indexing

Write (K_j(\lambda)=\sum_{d\ge0}K_j^{[d]}\lambda^d). The raw coefficients of (K^*) are
[
C_n=\sum_{j=0}^{n}v^jK_j^{[n-j]},qquad
K^*=\sum_{n\ge0}C_n\lambda^n.
]
The shifted (B_E) used in the Agent65 discussion is (C_{E+1}), so (K^*=C_0+\lambda\sum_{E\ge0}B_E\lambda^E). If only (C_0) is factored, the raw resolvent carries (D_0=1-b_0C_0) and an outer (lambda). The familiar formula with (D=1-b_0B_0) and (B_3,B_1B_2,B_1^3) uses the unshifted convention (B_n=C_n). The preferred factorization above absorbs the whole (K_0(\lambda)=K) into (R_0), leaving only (j\ge1) in (L).

An auxiliary span-count claim (e\ge m-1) from Agent59's working notes would force (e\ge1) for (j=0,m\ge2), but its identification with the exact insertion grading has not been independently checked here and is not used in the proof.

## Formal evidence and next step

`sims/Agent13ShiftedKernel.lean` checks the cross-multiplied base numerator identity, the resolvent denominator factorization, and the elementary degree implications using Lean 4.36.0-rc2. The interval arguments for (K_1) and (K_j^{[0]}=0) are written out above but are not yet formalized in Lean.

Next: use the differential equation and cubic truncation to compute the requested leading numerator, then obtain an independent review of the interval arguments. The original 1221 leading-numerator recurrence remains open.


## Finite reproducibility check

`sims/verify_zero_constraint_core.py` exhaustively enumerates restricted-growth words through length 10 (one representative per order-isomorphism class), filters the 1212/1221-avoiding connected cores, and checks that every internal gap is active and that (c=0) implies no crossing spans and no feasible pair of active gaps. This is finite supporting evidence only; the interval arguments above are the proof.


## First two diagonal coefficients

Let (v=x\lambda), (D=Z+qX), and expand (F=F_0+\lambda F_1+\lambda^2F_2+\cdots), with the empty-core initial condition (F(q=0)=1). At order zero the exact differential identity gives
[
\partial_qF_0=-\frac{X}{Z}F_0^2,qquad
F_0=\frac{Z}{D}.
]
The active correction cancels at order (lambda), because (A|_{\lambda=0}=F_0) and (M=\lambda K_1+O(\lambda^4)). Consequently (F_1) is determined solely by the first base-kernel variation:
[
\partial_qF_1+\frac{2X}{D}F_1=\frac{xqX}{D^3},qquad F_1(0)=0,
]
so
[
\boxed{
F_1=\frac{x}{D^2}\left(q-\frac{Z}{X}\log\frac{D}{Z}\right).
}
]
The logarithm is interpreted as its formal (q)-series; the apparent (X^{-1}) is removable at (X=0).

For the second coefficient, (K_1|_{\lambda=0}=-qX/Z^2), and the first active correction contributes (-2xqX/D^3) to the derivative equation. Writing (F_1) as above, (F_2) satisfies the linear ODE
[
\partial_qF_2+\frac{2X}{D}F_2
=-\frac{X}{Z}F_1^2
+\frac{x(2qX-Z)}{ZD^2}F_1
-\frac{x^2q^2X^2}{ZD^4}
+\frac{2xqX}{D^3},
\qquad F_2(0)=0.
]
Equivalently,
[
F_2(q)=\frac1{D^2}\int_0^q\left(
-\frac{XD(t)^2}{Z}F_1(t)^2
+\frac{x(2tX-Z)}{Z}F_1(t)
-\frac{x^2t^2X^2}{ZD(t)^2}
+\frac{2xtX}{D(t)}
\right)dt,
quad D(t)=Z+tX.
]
This is an explicit integral in known elementary functions and determines (F_2) without (K_2). The cubic coefficient (F_3) is then a linear ODE whose source is determined by (F_0,F_1,F_2), the cubic truncation above, and the base term; no (K_j) with (j\ge2) is needed through this order.
