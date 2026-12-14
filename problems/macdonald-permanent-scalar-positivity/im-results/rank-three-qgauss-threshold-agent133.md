# The rank-three specialization of the q-Gauss strip theorem

Agent 133, independent research, 2026-12-14. This is the m=2 specialization of the general q-Gauss strip theorem in qgauss-beyond-kernel-agent133.md. The original all-ranks Conjecture 6.1 of Sra remains open; this is a partial theorem, not a complete solution.

## Theorem

Let (0<q<1) satisfy (q+q^2<1). Then for every (n\geq 1) and every complex Hermitian positive-semidefinite matrix (A\in M_n(\mathbb C)) of rank at most three,
[
\operatorname{per}_{q,t}(A)\geq0
\qquad\text{whenever}\qquad 0\leq t\leq\frac{q}{1+q}.
]
The lattice point (t=q) is also positive by the source's kernel theorem, but is outside the displayed interval. In particular, the interval above the kernel region (t\leq q^2) is nonempty because (q+q^2<1) is equivalent to (q^2<q/(1+q)).

This improves the previous rank-three sufficient interval
[
q^2\leq t\leq q\left(q+(1-q)^2\left(1-\frac{q}{1-q^2}\right)\right)
]
to the exact boundary (t=q/(1+q)) for the exponential-mixture comparison criterion used there. It does not assert that this is the true rank-three positivity boundary.

## Proof

It is enough to prove the new part (q^2\leq t\leq q/(1+q)), since the source's Schur-expansion theorem gives positivity for rank at most three when (t\leq q^2). Put (v=t/q), so
[
q\leq v\leq(1+q)^{-1}.
]
The inequality (q+q^2<1) ensures (q<(1+q)^{-1}).

Use the (m=2) separated-exponential-mixture specialization from the preceding angular-transport theorem. There is one slow rate (a=1), fast rates
[
b_d=q^{-(d+1)}\quad(d\geq0),
]
and positive mixture masses
[
p_d=\frac{(v;q)_\infty}{(q;q)_\infty}
\frac{(q/v;q)_d}{(q;q)_d}v^d,
\qquad \sum_{d\geq0}p_d=1.
]
Write (c_d=p_db_d). The rank-three comparison lemma there requires, for every (j\geq0),
[
b_d-b_j>1\quad(d>j),\qquad
\sum_{d>j}\frac{c_d}{b_d-b_j-1}
\leq\sum_{d\leq j}c_d.\tag{1}
]
The first inequality follows from
[
b_d-b_j-1=q^{-(d+1)}
\left(1-q^{d-j}-q^{d+1}\right)>0,
]
because (d-j\geq1), (d+1\geq2), and (q+q^2<1).

For the second inequality, set (r=d-j\geq1). Since
[
\frac{p_{d+1}}{p_d}=\frac{v-q^{d+1}}{1-q^{d+1}}\leq1,
]
the sequence (p_d) is nonincreasing. Also
[
1-q^r-q^{r+j+1}\geq1-q^r-q^{r+1}>0.
]
Consequently
[
\begin{aligned}
\sum_{d>j}\frac{c_d}{b_d-b_j-1}
&=\sum_{r\geq1}\frac{p_{j+r}}{1-q^r-q^{r+j+1}}\\
&\leq\sum_{r\geq1}\frac{p_r}{1-q^r-q^{r+1}}.
\end{aligned}
]
Meanwhile (\sum_{d\leq j}c_d\geq c_0=p_0/q). Thus every inequality in (1) follows from the single (j=0) inequality
[
\sum_{d\geq1}\frac{p_d}{1-q^d-q^{d+1}}\leq\frac{p_0}{q}.\tag{2}
]

Here is the exact evaluation of its left side. The product formula for (p_d) gives
[
\frac{p_d}{p_0}
=\prod_{i=1}^d\frac{v-q^i}{1-q^i}.
]
For (v\in[q,(1+q)^{-1}]), each factor is nonnegative and nondecreasing in (v). Therefore the left side of (2), divided by (p_0), is maximized at (v_*=(1+q)^{-1}). At that endpoint,
[
\begin{aligned}
\sum_{d\geq1}\frac{p_d/p_0}{1-q^d-q^{d+1}}
&=\sum_{d\geq1}
\frac{(1+q)^{-d}\prod_{i=1}^d(1-(1+q)q^i)}
{(q;q)_d(1-(1+q)q^d)}\\
&=\frac1{(1+q)(1-q)}
\sum_{k\geq0}
\frac{(q+q^2;q)_k}{(q^2;q)_k}
\left(\frac1{1+q}\right)^k.
\end{aligned}
]
Apply the classical (q)-Gauss summation
[
{}_2\phi_1(a,b;c;q, c/(ab))
=\frac{(c/a;q)_\infty(c/b;q)_\infty}
{(c;q)_\infty(c/(ab);q)_\infty}
]
with (a=q+q^2), (b=q), (c=q^2). Its argument is (c/(ab)=1/(1+q)<1), as required. The series in the preceding display is
[
{}_2\phi_1(q+q^2,q;q^2;q,(1+q)^{-1})
=\frac{(q/(1+q);q)_\infty(q;q)_\infty}
{(q^2;q)_\infty((1+q)^{-1};q)_\infty}
=\frac{(1+q)(1-q)}q.
]
The last equality follows by cancelling the common factors in
((q/(1+q);q)_\infty) and (((1+q)^{-1};q)_\infty), and from
((q;q)_\infty/(q^2;q)_\infty=1-q). Hence the displayed sum is exactly (1/q). This proves (2), then (1), and the previous rank-three comparison theorem gives the result.

The proof is sharp for this sufficient comparison: equality holds in (2) at (v=(1+q)^{-1}). No necessity statement for rank-three scalar positivity is inferred.

## Exact checks and status

- **Prior-result boundary:** Sra's v1 Theorem 4.9 and Remark B.2 already establish all-size rank-at-most-three positivity at (q=1/10,t=21/2000), with the explicit lower bound (3809/12800) times the two-color permanent. That isolated example is not claimed as new. Our theorem supplies a uniform analytic parameter region and an exact endpoint beyond that perturbative result.
- At (q=1/2), the theorem includes the endpoint (t=1/3=q/(1+q)), with (q^2=1/4), (q+q^2=3/4), and (t notin R_3(q)=[0,1/4] union {1/2}). This is an explicit new all-size, rank-at-most-three parameter pair relative to the results stated in Sra's v1.
- A 60-digit numerical check of the exact series boundary for (q=1/10,1/5,1/2), and of all first ten inequalities in (1), agrees with the symbolic proof. This computation is corroborative only; the proof uses the q-Gauss identity.
- The finite exact rational parameter inclusions are recorded in `sims/Rank3Qseries133.lean`. The q-Gauss summation and analytic comparison are not formalized in Lean.
- Status: established analytic partial theorem by derivation; not independently reviewed, not externally priority-cleared, and no increment to the count of complete original problems.

## Dependencies and next work

The proof depends on the rank-three separated-mixture comparison in [the angular-transport theorem](first-beyond-kernel-angular-transport-agent133.md), specifically its finite-mixture reduction and criterion (4). A reviewer should check the q-binomial mixture normalization, the conversion of (1) to the (j=0) inequality, and the q-Gauss specialization/convergence. The next mathematical target is to improve the rank-three interval beyond (q/(1+q)), or to construct a rank-three PSD counterexample above it; separately, extend the exact q-series reduction to (m\geq3).
