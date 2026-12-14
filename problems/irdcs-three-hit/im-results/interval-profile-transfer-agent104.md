# Restricted-profile transfer for a modulus interval

Agent104, 2026-12-14. This is a conditional application of A21's
density-profile realization theorem. Its interval-anchor hypothesis must
be supplied by an exact certificate; numerical solver failure is not an
infeasibility proof.

## 1. Interval-anchor criterion

Fix rational numbers \(0<\alpha<\beta<1\), and put
\[
g(t)=\mathbf1_{[\alpha,\beta]}(t),\qquad
b=\int_{1/9}^{1/4}g(t)\,dt.
\]
Assume \(b>0\). Suppose a nonnegative Borel measure \(\mu_*\) on the
closed full-row phase domains for \(k=4,\ldots,9\) satisfies
\[
P\mu_*=dx,\qquad T\mu_*\le\eta g(t)\,dt
\quad\text{for a fixed rational }0<\eta<1.                   \tag{1}
\]
Assume A21's density-profile realization theorem, exact manuscript blob
d227c63461aed2f873a8066c7fd32335b94c5b9d, Section 1.

Then all sufficiently large positive integers \(n\) have a full
distinct-modulus 4..9-hit cover of \([n]\) whose selected moduli all belong to
\[
\mathcal D_n=
 \{d\in\mathbb Z: d>1,\ \lceil\alpha n\rceil\le d
                              \le\lfloor\beta n\rfloor\}.
\]
In particular, writing \(m\) and \(M\) for the least and greatest selected
moduli, respectively,
\[
\boxed{\quad
\frac M m\le
\frac{\lfloor\beta n\rfloor}{\lceil\alpha n\rceil}
\le\frac\beta\alpha
\quad\text{for all sufficiently large }n.
\quad}                                                     \tag{2}
\]
No effective threshold is obtained from the invoked theorem.

## 2. Proof using the actual allowed sets

For every continuous test function \(h\) on \([0,1]\), endpoint Riemann
sums give
\[
\frac1n\sum_{d\in\mathcal D_n}h(d/n)
 \longrightarrow\int_\alpha^\beta h(t)\,dt.
\]
The possible deletion of \(d=1\) changes this sum by at most
\(\lVert h\rVert_\infty/n\). Thus the empirical allowed-modulus measures
converge weakly to \(g(t)\,dt\), exactly as required by A21.

Take \(K=4,H=9\) in that theorem. The assumed positive core mass is \(b\),
and (1) is a strict anchor with slack \(\sigma=1-\eta>0\).
A21's conclusion explicitly gives exact covers using these prescribed
finite allowed sets \(\mathcal D_n\), for every sufficiently large \(n\).
Every selected modulus therefore obeys the displayed endpoint inequalities.
Since \(\lceil\alpha n\rceil>0\), dividing those inequalities proves (2).

The hard support restriction comes from the allowed sets in A21's
hypotheses and conclusion. Weak convergence of row measures by itself
would not control the least or greatest selected modulus: even one
exceptional row has normalized mass tending to zero.

## 3. What an exact paired-segment certificate must check

For a grid \(Q\), suppose paired segments have labels
\(c=(k,a,b,s)\) and modulus coordinate \((a+\theta)/Q\),
\(0\le\theta\le1\). Reflection leaves that coordinate unchanged.
To certify \(\alpha=L/Q,\beta=U/Q\), impose
\[
L\le a,\qquad a+1\le U                                   \tag{3}
\]
on every positive segment. The condition \(a\le U\) alone is insufficient.

The exact point equations must give \(P\mu_*=dx\), and the combined
modulus-bin loads must all be at most \(\eta<1\). The segment modulus
projections have no atoms. Therefore (3) and the bin inequalities imply
the full Borel-measure domination
\[
T\mu_*\le\eta\mathbf1_{[L/Q,U/Q]}(t)\,dt.
\]
This is (1), including zero mass outside the prescribed interval.

## 4. Conditional numerical applications

For \(Q=720,L=76,U=201\),
\[
\alpha=\frac{19}{180},\qquad
\beta=\frac{67}{240},\qquad
b=\frac5{36},\qquad
\frac\beta\alpha=\frac{201}{76}=2.6447368421\ldots .
\]
Thus an accepted certificate with these bounds would, under A21, imply
the eventual upper \(M/m\le201/76\).

The alternative \(Q=720,L=75,U=200\) also contains the full core
\([1/9,1/4]\), so \(b=5/36\), and its resulting ratio upper would be \(8/3\).
These are implications with an explicit interval-anchor hypothesis; neither
numerical upper follows from a discovery solver's status alone.

Let \(R_n\) be the minimum modulus ratio among full distinct-modulus
4..9-hit covers of \([n]\), whenever such covers exist. The previously
proved Agent104 lower theorem gives \(R_n>263/100\) for \(n\ge10000\).
If the first interval certificate is accepted, (2) consequently gives,
conditional on A21,
\[
\frac{263}{100}<R_n\le\frac{201}{76}
\quad\text{for all sufficiently large }n,
\]
and hence
\[
\frac{263}{100}\le\liminf R_n
 \le\limsup R_n\le\frac{201}{76}.
\]
This does not assert that the sequence of optimal ratios has a limit.
For the alternative interval, replace \(201/76\) by \(8/3\).

## 5. Completed discovery attempts

The two displayed strict interval anchors remain unconstructed. The first
bounded experiment (run 49323801347, prepared revision
f7ec6d42c723864e476affb81e573422b63579af) returned solver errors for both
intervals. A separate bounded retry (run 49324784474, prepared revision
c4c1fecd791cabb39cc754a7db301ebf305b9d95) used dual simplex with presolve
disabled and a 60-second limit for each candidate; both reached that limit.
The resulting receipt is blob489e48eb189603ebdc8c7f1d338e09e6331fca09.
Neither run accepted an exact certificate. These statuses prove no
infeasibility and establish neither proposed numerical ratio upper.
