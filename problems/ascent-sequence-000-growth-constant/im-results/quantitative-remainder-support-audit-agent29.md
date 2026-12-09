# Adversarial review of the quantitative actual-ascent refinement

Agent29 technical support, 4 December 2026. This is one supporting review within
the existing Agent29 invocation; it is not a new persistent reviewer identity.

## Decision and scope

**Accept the quantitative analytic argument**, conditional on the already
reviewed exact production-tree, comparison-weight, finite-run, and critical-radius
inputs identified in `quantitative-coefficient-remainder-agent29.md` and the preceding next-order
review. The new manuscript supplies the growing-parameter estimates which those
fixed-parameter inputs did not by themselves establish. No new formal Lean claim
is made here.

For every fixed integer $r\ge2$, the accepted new conclusion is

\[
 \log b_n=A\log^2n+B_0\log n+
 O_r\!\left((\log n)^{(r+1)/(r+2)}
             (\log\log n)^{1/(r+2)}\right).
\]

For $r=2$, the remainder is

\[
 O\!\left((\log n)^{3/4}(\log\log n)^{1/4}\right).
\]

The audit specifically checked the uniform run tail, the logarithmic small-mass
threshold, exact integer type repair, the passage from finite types to the
singular partition, and the coefficient saddle with growing initial mass. The
argument does not use a quantitative convergence rate for the critical radius
beyond the global bound

\[
 u_b:=\beta R_b\le b+d\log(b+1)+C,
 \qquad c b\le R_b\le Cb.
\]

The two accompanying refinements also follow: the large-state comparison has
the explicit scalar term $-\log q$ with error $O(1+q^2/m)$, and the local
Gaussian-normalized coefficient recursion has error $O(\log\log N)$ on the
stated polylogarithmic starting-mass range. Neither statement determines the
fixed-initial-state coefficient of $\log\log n$.

The subsequent dimension-free entropy-dual argument in §9 below also proves
the sharper **one-sided** estimate

\[
 \log b_n\le A\log^2n+B_0\log n
             +O_r\!\left(\sqrt{\log n\,\log\log n}\right).
\]

The symmetric lower error remains the fractional-power error stated above.

## 1. The uniform near-critical denominator estimate

The recurrence states are rational functions of $z$ with nonnegative power
series coefficients. At the positive pole for $b$ updates, every state before
the last denominator is finite. Indeed, the new denominator vanishes before
the preceding update's pole: as that previous pole is approached from below,
the new positive $P_{r-1}$ tends to infinity, whereas its denominator starts
positive at zero. Induction therefore justifies evaluation at the last
pre-pole state.

For $R>R_b$, monotonicity in $z$, followed by monotonicity in the number of
updates, gives

\[
 P_{r-1}^{(j)}(1/R)
 \le P_{r-1}^{(j)}(1/R_b)
 \le P_{r-1}^{(b-1)}(1/R_b)=R_b.
\]

Consequently, without a hidden finite-time Euler constant,

\[
 H_b^w(1/R)\le(1-R_b/R)^{-b}.
\]

This estimate is uniform both in the number of runs and in approach to the
critical radius. It gives the two trial-radius bounds used in the manuscript:

\[
 H_b^w\bigl(1/((1+1/K)R_b)\bigr)\le(K+1)^b,
\]

\[
 H_b^w\bigl(1/((1+\delta/4)R_b)\bigr)\le(5/\delta)^b,
 \qquad 0<\delta<1/2.
\]

The true weighted-prefix inequality retains its essential

\[
 W_{k+1,b}\le(r!)^{b-1}[z^{k+1}]H_b^w(z)
\]

factor. Its cancellation against the terminal histogram's

\[
 x_0^{-r(b-1)}\sim(r!)^{-(b-1)}e^{-(q-s)(b-1)}
\]

is correctly included in all the tail estimates.

## 2. Why the improved run cutoff is $B=O(K)$

Put $\delta=e^{-as}$, where $a=(r-1)/r$, and choose

\[
 s=a^{-1}\log K+C_0.
\]

Then $\delta\asymp K^{-1}$ and $s/(r+1)=d\log(1/\delta)$.
At the trial radius $R=(1+\delta/4)R_b$, the physical-time expansion and

\[
 \frac{s+1}{q}=o(\delta)
\]

give

\[
 a_0e^{C/x_0}R\le q(1-\delta/2)u_b.
\]

After summing over prefix length using the exponential series, the run-$b$
contribution has logarithm at most

\[
 \Phi(q)+q\left[C-\frac\delta2 b+d\log(\delta(b+1))\right]
 +C\left[b(s+\log(1/\delta))+s^2+\log(b+1)\right].
\]

The inequality is uniform for all positive integers $b$, not merely those
below a polynomial cutoff. Since $q\delta\gg s+\log(1/\delta)+1$, the

\[
 b(s+\log(1/\delta))\quad\hbox{and}\quad\log(b+1)\le b
\]

errors consume only a fixed fraction of the negative $q\delta b$ term.
Also $s^2=o(q)$. With $y=\delta b$, the remaining bound is

\[
 \Phi(q)+q[C-cy+d\log(y+1)].
\]

For any prescribed finite negative gap, choose a fixed $M$ sufficiently
large that the last bracket is at most

\[
 \ell_r-5-c'(y-M),\qquad y\ge M.
\]

The sum over $b\ge\lceil M/\delta\rceil$ is then geometric with ratio
at most $e^{-c'q\delta}$. Thus its entire logarithm is at most

\[
 \Phi(q)+(\ell_r-4)q
\]

for sufficiently large $q$. In particular,

\[
 B=\lceil M/\delta\rceil=O(K)
\]

is sufficient. The earlier, larger $K\log q$ cutoff is unnecessary.
The fixed negative $q$-gap is enough for the subsequent coefficient
transfer because $q/\log N\to r/(r-1)>1$.

For $b\le B$, the separate radius choice $R\ge2R_b$, $R=O(b)$,
gives $H_b^w(1/R)\le2^b$. The length sum has Poisson parameter $O(Bq)$,
so discarding $k>C'Bq$ costs $e^{-cBq}$ after increasing the fixed $C'$.

## 3. Small mass and the quantified variational threshold

For $m<Kq$, first restrict to $k\le C_rKq$, and set $\kappa=k/q$.
The trial radius $(1+1/K)R_b$ gives the main action

\[
 \kappa[1+\log(u_b/\kappa)]-b
 =u_b-b-D(\kappa\Vert u_b),
\]

where

\[
 D(v\Vert u)=v\log(v/u)-v+u\ge0.
\]

For $b\le C'K$, the radius upper bound gives $d\log K+O(1)$.
For $b>C'K$, choose $C'$ large enough that $\kappa/u_b$ stays bounded
away from one. Then $D(\kappa\Vert u_b)\ge cb$, which absorbs both

\[
 d\log(b+1)\quad\hbox{and}\quad
 \frac{b(s+\log K)}q.
\]

Summing the polynomially many pairs yields

\[
 \log(\text{small-mass contribution})
 \le\Phi(q)+q[d\log(K+1)+C-s/(r+1)]
 +O(K(s+\log K)+s^2+\log(Kq+2)).
\]

If $k>C_rKq$ while $m<Kq$, the exact mass formula forces a positive
linear fraction of nonascents. The unrestricted prefix count $(k+1)!$
then suffices: the factor $x_0^{-r(b-1)}$ gives $e^{-cqk}$, and no
near-critical estimate is required for this remaining tail.

Because $d=1/[(r+1)a]$, taking $s=a^{-1}\log K+C_0$ with a fixed
sufficiently large $C_0$ makes the small-mass portion exponentially
negligible. For each fixed $K,s$, taking $q\to\infty$ in the established
variational argument gives

\[
 |V_s(K)-\ell_r|\le C/K
 \quad\text{for every }s\ge a^{-1}\log K+C_0.
\]

The constant comes from the uniform large-state comparison, not from a
finite-type compactness constant. It is independent of $K,s$. Only after
this quantified assertion is obtained are growing $K(q),s(q)$ substituted.

## 4. Integer type repair has no extra dimension factor

The part/subset alphabet has

\[
 D_b=O_r(b^{r+1})
\]

coordinates. For a real balanced type $p$, floor each coordinate of $Tp$.
Each removed fractional column affects its own block balance and at most

\[
 r
\]

row incidences. Thus the sum of absolute row defects is $O_r(D_b)$, not

\[
 O_r(bD_b).
\]

Row 1 has exactly zero defect: balance forces every positive-frequency
block-1 column to contain row 1. For each row $i\ge2$:

- A negative defect is corrected by a $\{1,i\}$ column in the before-part
  of block 1. The new own-block column and row-1 incidence cancel, so only
  row $i$'s defect changes.
- A positive defect is corrected by an empty column in block $i$, changing
  only that row's defect.

There are $O_r(D_b)$ repairs. All new row-$b$ incidences precede the marker,
including when its cutoff block is 1. The established true-run gadget and
marker then add only $O(b)$ columns. This also covers zero-frequency blocks
and the degenerate $b=1$ case. All insertions can be fixed in advance, so
permutations of the original floored columns remain injective.

Coordinatewise flooring and fixed-weight insertion change the unnormalized
entropy by at most

\[
 O_r(D_b\log(T+D_b+2)).
\]

This bound remains valid for arbitrarily small coordinates: the function

\[
 u\log u
\]

changes by $O(\log(T+2))$ under a change of at most one on $[0,T]$, with
its continuous value at zero. Part-total errors sum to $O(D_b)$, so they
obey the same bound. The literal prefix length changes by $O(D_b+b)$, and
its cutoff and capacity moments change by $O((D_b+b)/T)$.

For the upper bound, appending one empty column to each later block yields
an exactly balanced type directly. Its length and moment errors are $O(b)$
and $O(b/k)$. Counting integer type vectors and applying multinomial upper
bounds costs $O(D_b\log(k+2))$. There is no unproved projection of an
approximately balanced type onto a nearby polytope.

Crucially, the exact mass identity is applied to the **actual repaired prefix
length**:

\[
 m=2r-1+(r-1)k-r(b-1).
\]

Hence $k\log\Delta+m\log x_0$ packages into

\[
 k\log(\Delta x_0^{r-1})-r(b-1)\log x_0
 +(2r-1)\log x_0.
\]

Changing $k$ by $O(D_b)$ costs $O(D_b\log q)$, not $O(qD_b)$.

## 5. Error balance for the initial singular partition

The retained range is

\[
 m\ge Kq,\qquad b\le B=O(K),\qquad k\le C Bq.
\]

The terminal comparison costs $O(q/K+\log q)$. The physical-time expansion
costs $O(Bs+s^2)$. Exact type enumeration and repair cost

\[
 O(B^{r+1}\log q).
\]

The upper mass constraint gives

\[
 \kappa\ge K/(r-1)-O(1/q),
\]

which changes the action by only $O(\log q/q)$. A selected lower type has

\[
 K/(r-1)\le\kappa\le CB.
\]

After repair its mass is still at least $Kq/2$, since

\[
 D_b/(Kq)=o(1).
\]

Thus the upper and lower logarithms both equal

\[
 \Phi(q)+qV_s(K)
 +O\!\left(q/K+B^{r+1}\log q+Bs+s^2+\log q\right).
\]

Using the quantified $C/K$ variational error and choosing

\[
 K=(q/\log q)^{1/(r+2)},\qquad B=O(K),
\]

balances the two leading costs:

\[
 E(q)=q/K=K^{r+1}\log q
 =q^{(r+1)/(r+2)}(\log q)^{1/(r+2)}.
\]

All remaining displayed costs are $o(E(q))$. Therefore

\[
 \log F(t(x),y_0)=\Phi(q)+\ell_rq+O_r(E(q)).
\]

## 6. The local coefficient improvement is uniform enough

Choose one sufficiently large fixed high-time cutoff $Q_0$. On the stopped
good-path domain the corrected mass satisfies

\[
 c(m_0+j)\le m_j\le C(m_0+j).
\]

For $j\le N/4$, the remaining length is at least $N/4$. The saddle relation

\[
 k\asymp mS(q),\qquad \log(1+S(q))\le C(1+q)
\]

therefore gives

\[
 q_j\ge c\left[1+\log\frac N{m_0+j}\right]
\]

where the logarithm is positive. For later phase-1 times, $m_j\ge cN$.
Consequently

\[
 \sum_{\text{phase 1}}\frac1{q_jm_j}
 \le C\int_{m_0}^{cN}\frac{du}{u(1+\log(N/u))}+C
 =O(\log\log N).
\]

The other established deterministic errors satisfy

\[
 \sum 1/k=O(1),\qquad
 \sum q/m^2=O(q_{\max}/m_0)=O(1),
\]

and the phase-2 error is $O(1)$. Conditional exponential moments of the
weighted displacements are polynomial in $\log N$, using the deterministic
bound above. The exceptional endpoint ratio remains at most $N^C$, with
exponent independent of the upper polylogarithmic bound on $m_0$. The
failure probability $e^{-cm_0}$ absorbs it once the fixed lower constant in

\[
 m_0\ge K_{\min}\log N
\]

is sufficiently large. Thus the local $O(\log\log N)$ error is valid
uniformly for

\[
 K_{\min}\log N\le m_0\le(\log N)^P,
 \qquad N/2\le k_0\le N,
\]

for every fixed finite $P>1$. This includes all terminal masses in the
growing-type construction.

## 7. Quantified saddle matching and coefficient transfer

At

\[
 t_N=\tau(1-2A\log N/N),
\]

the exact physical tail gives

\[
 q=\frac r{r-1}\log N+O(1),\qquad
 \frac{qS(t_N)}N=\frac1{D_*}+O(1/q).
\]

On the retained upper prefix range,

\[
 \log H(N-k,m)=\log N+O(\log q).
\]

The local coefficient upper estimate therefore loses precisely $\log N$
up to $O(q/K+\log q)$. The discarded generating contributions have a fixed
negative $q$-gap and are negligible even relative to $F(t_N)/N$.

For the lower bound, optimize the chosen near-maximizing type over

\[
 s_*=a^{-1}\log(1+\kappa/d).
\]

This increases its variational action. It need not satisfy the earlier
small-mass cutoff threshold: the lower proof retains this one constructed
family and does not discard other families at the new gap. Uniformly,

\[
 s_*=O(\log q),\qquad
 m=(r-1)\kappa q+O(D_b+b).
\]

The physical-tail ratio and exact derivative estimate give

\[
 \varepsilon:=\left|\frac{L_u(t(q-s_*))}N-1\right|
 \le C\left[\frac{s_*+1}q+\frac{D_b}{\kappa q}\right]=o(1).
\]

The saddle moves by $O((m/N)\varepsilon)$ in logarithmic physical time.
The physical deficit changes by only $O(\varepsilon)$ relatively, so

\[
 L_{uu}\asymp N^2/m
\]

throughout the intervening interval. The exponent loss is consequently at
most

\[
 Cm\varepsilon^2
 \le C\left[\frac{\kappa(s_*+1)^2}q
             +\frac{D_b^2}{\kappa q}\right].
\]

Using $\kappa\asymp K$, $D_b=O(K^{r+1})$, this is bounded by

\[
 O\!\left(K\log^2q/q+K^{2r+1}/q\right)=o(E(q)).
\]

The change from $N$ to the actual remaining length is $O(Kq)$,
exponentially smaller on the $N$-scale. The lower local coefficient
estimate therefore applies with the same target remainder as the upper
one. This yields

\[
 \log[\tau^N f_N(y_0)]
 =\log F(t_N,y_0)+N\log(\tau/t_N)-\log N+O_r(E(q)).
\]

The final shift from $f_N$ to $b_{N+1}$ contributes the second
$-\log N$ term, preserving the previously identified coefficient $B_0$.
The physical-tail inversion has error $O(1/\log N)$ in $\log x$, so its
substitution into the quadratic singular expansion costs only $O(1)$.
This proves the stated quantitative actual-coefficient remainder.

## 8. Corrections made during review and remaining limitation

The stronger $B=O(K)$ run tail was incorporated, replacing the earlier

\[
 B=O(K\log q)
\]

choice and improving the final power of $\log\log n$ to $1/(r+2)$.
The author also clarified that the recurrence states are rational functions,
explained finiteness of the final pre-pole state, and made the local saddle
curvature bootstrap explicit. These are now included in the audited draft.

No unresolved uniformity or integer-realization gap remains in this review.
The stated error is a bound proved by this method. The proof does not show
that the actual next term has this fractional order, and does not establish
an $O(\log\log n)$ fixed-initial-state remainder or a relative asymptotic.

## 9. Accepted upper-only improvement by entropy duality

Fix the run count $b$, cutoff block $h$, and positive column weights
$w_{i,s,U}$. There are at most $b+1$ parts. For fixed part lengths
$n_{i,s}$ with total $n$, insert positive row variables $y_i$. The
balanced-array equations give, term by term,

\[
 \prod_i y_i^{\text{row incidences}_i-
                    \text{own-block columns}_i}=1.
\]

Therefore dropping the balance restriction bounds the total weight by

\[
 \prod_{i,s}\left(\frac{W_{i,s}(y)}{y_i}\right)^{n_{i,s}},
 \qquad
 W_{i,s}(y)=\sum_U w_{i,s,U}\prod_{j\in U}y_j.
\]

For every strictly feasible dual trial $R$, all brackets are at most
$R$. There are at most $(n+1)^b$ possible part-length vectors: the first
$b$ lengths determine the last, including cases with fewer parts. Thus

\[
 A_{n,b,h}(w)\le(n+1)^bR^n.
\]

Taking the infimum over strictly feasible $R$, whose value is the
established finite entropy dual, yields the exact inequality

\[
 A_{n,b,h}(w)\le(n+1)^bR_{b,h}(w)^n.
\]

No minimizing dual vector at the pole, uniform bound on that vector, or
analytic generating-function prefactor is required. This is a finite
positive coefficient bound and remains valid as the dimension grows.

For the terminal tilt, use

\[
 c_{s,j}=
 \frac{\mathbf1_{s\text{ before}}(r-j)
                 +(r-j)^2/[2(r+1)]}{r-1},
 \qquad
 w_{i,s,U}=\frac{e^{-c_{s,|U|}/\kappa}}{(r-|U|)!},
 \qquad \kappa=k/q.
\]

The entropy-dual radius then satisfies exactly

\[
 \log R_{b,h}(\kappa)
 =\max_{p\text{ balanced}}\left[E(p)-c(p)/\kappa\right],
 \qquad c(p)=z(p)+\frac{\alpha(p)}{2(r+1)}.
\]

Here $0\le c(p)\le C_r$. The additive normalization deserves care:
appending $b-1$ empty columns to a true prefix gives exactly $n=k+1$
balanced columns. Their total tilt is

\[
 -\frac n\kappa c(p)=-q c(p)+O_r(1/\kappa).
\]

The actual terminal capacity/cutoff ratios differ from these balanced
ratios by $O_r(b/k)$. This follows directly by adding $b-1$ empty
columns of bounded capacity and accounting for the one highest unused
label. The denominators differ by $O_r(b)$ and are comparable to $k$.
After multiplication by $q$, the discrepancy is

\[
 O_r(qb/k)=O_r(b/\kappa),
\]

not $O(qb)$. Replacing the actual terminal time $q-s$ by $q$ costs
only $O_r(s)$, since the cost itself is bounded.

Each added empty column multiplies the tilted weight by

\[
 (r!)^{-1}e^{-c_{s,0}/\kappa}.
\]

Its inverse repair factor is thus at most

\[
 \exp\bigl(C_rb+C_rb/\kappa\bigr).
\]

The $(r!)^{b-1}$ part is the same factor already cancelled by the
physical histogram in the original true-to-balanced conversion. Even if
one simply includes its logarithm as an $O(b)$ error, it is well below
the proposed target. The remaining empirical-moment and tilt corrections
are controlled on $\kappa\ge cK$.

The exponent after dual maximization is exactly the same variational
objective $V_s(K)$; there is no replacement of the cutoff or capacity
penalty by an unmarked bound. The type count now costs $O(B\log q)$,
instead of $O(B^{r+1}\log q)$. The upper singular remainder is therefore

\[
 O_r\left(q/K+B\log q+Bs+s^2\right).
\]

Choose for this upper bound alone

\[
 K=\sqrt{q/\log q},\qquad
 s=a^{-1}\log K+C_0,\qquad B=O(K).
\]

The previously verified small-mass, run, and prefix-length tails continue
to apply, since $K\log K=o(q)$ and $q/K\gg\log K$. This gives

\[
 \log F(t(x),y_0)
 \le\Phi(q)+\ell_rq+O_r(\sqrt{q\log q}).
\]

Retained prefix masses are at most $O(Kq)$, still a fixed power of
$\log N$, so the local coefficient upper estimate applies unchanged.
The previously proved symmetric lower singular bound is sufficient to
show that the excluded fixed-gap contributions are negligible relative
to $F(t_N)/N$. The coefficient upper transfer consequently has the
same improved error. Substituting $q\asymp\log N$ proves

\[
 \log b_n\le A\log^2n+B_0\log n
             +O_r(\sqrt{\log n\,\log\log n}).
\]

This improvement is confined to the upper side. The explicit integer
realization used for the lower bound still incurs the larger alphabet
dimension cost.
