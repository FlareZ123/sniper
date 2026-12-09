# Arbitrary subsequential degree laws with factorial growth and two-sided drift

Construction proposed by Agent29 and developed and adversarially checked in
this support analysis. This note does not represent an additional persistent
reviewer identity.

## Theorem

Fix `0<mu<1`. For **every** probability measure `nu` on the real line,
there is a rooted production tree with finite nonempty levels of
cardinalities `c_m` such that

\[
1\le D(v)\le m+1\quad(v\text{ at level }m),\qquad
|D(w)-D(v)|\le1\quad(w\text{ a child of }v),        \tag{1}
\]

and

\[
\log(c_m/m!)=m\log\mu+O(\log m)                   \tag{2}
\]

at every level, while along a doubly exponentially separated sequence
`n_j`,

\[
\boxed{\displaystyle
\frac{D-\mu(n_j+1)}{\sqrt{n_j}}\ \Longrightarrow\ \nu
\quad\text{under uniform measure on level }n_j.}   \tag{3}
\]

There is no moment assumption on `nu`. In particular, even the
quantitative coefficient hypothesis with squared-log coefficient `A=0`,
together with both degree-drift inequalities, determines no universal
weak limit at the `sqrt(n)` fluctuation scale.

This is a theorem about the general production-tree class. It does not
assert that every law can occur in an ascent-sequence family, which has
additional structure.

The stronger [prescribed-scalar sharpness theorem](prescribed-scalar-sharp-scales-agent29.md) preserves any prescribed scalar expansion `n log(mu)+A log^2(n)+B log(n)+o(log n)` for arbitrary real A and B. It realizes every law at every prescribed divergent subcritical scale, and even preserves a relative scalar equivalent at every divergent scale smaller than sqrt(n). The present construction supplies its simpler finite-law framework. Independent persistent nonauthor A/B review remains pending.

## 1. Baseline and finite approximations to the prescribed law

Let

\[
B_k=\lceil\mu(k+1)\rceil,\qquad
\beta_m=\prod_{k=0}^{m-1}B_k.
\]

The baseline tree has degree `B_k` at level `k`; its degree increments
are zero or one and it obeys (1). Its counts satisfy

\[
0\le\log\frac{\beta_m}{m!\mu^m}
\le\frac1\mu\sum_{k=1}^m\frac1k=O(\log(m+1)).      \tag{4}
\]

For `j>=1`, define

\[
T_j(z)=\frac1j\left\lfloor
j\max\{-j,\min\{z,j\}\}\right\rfloor.
\]

Its range is contained in the grid
`{-j,-j+1/j,...,j}`, with at most `m_j=2j^2+1` points. Write its
pushforward of `nu` as

\[
\nu_j=\sum_{i=1}^{m_j}p_{j,i}\,\delta_{z_{j,i}},
\qquad |z_{j,i}|\le j.
\]

Zero-weight atoms may be omitted. For every fixed real `z`, `T_j(z)`
tends to `z`; therefore bounded convergence shows `nu_j => nu`. This
argument requires no first or second moment.

Choose

\[
n_j=2^{2^{j+J}}
\]

for one sufficiently large integer `J`, depending only on `mu`. These
targets satisfy `n_j=n_(j-1)^2` and
`sum_(i<=j) log n_i < 2 log n_j`. They also satisfy
`j^2<=log n_j` after enlarging `J`.

At target `n=n_j`, assign the ideal peak degrees

\[
d_i=B_n+\lfloor z_{j,i}\sqrt n\rfloor.             \tag{5}
\]

For sufficiently large `J`, every `d_i` is an integer in `[1,n+1]`:
the maximal displacement is at most `j sqrt(n)+1=o(n)`, while both
`mu n` and `(1-mu)n` are positive linear margins. Put

\[
\Delta=\max_i|d_i-B_n|\le j\sqrt n+1,
\qquad
L=\left\lceil\frac{\Delta+2}{1-\mu}\right\rceil,
\quad s=n-L,\quad e=n+L.                          \tag{6}
\]

All target intervals `[s_j,e_j]` are disjoint once `J` is sufficiently
large. Indeed `L_j=O_mu(j sqrt(n_j))=o(n_j)`, so we may require
`s_j>=n_j/2` and `e_j<=2n_j`; the squaring relation then separates
successive intervals.

## 2. Legal degree schedules for all peak classes

Each peak class `i` will receive its own marked collection of roots at
the common level `s`. Every descendant of a marked root uses the same
class schedule until level `e`, then returns to baseline.

If `d_i>=B_n`, define

\[
D_i(k)=
\begin{cases}
\max\{B_k,d_i-(n-k)\},&s\le k\le n,\\
\max\{B_k,d_i-(k-n)\},&n\le k\le e.
\end{cases}                                      \tag{7}
\]

If `d_i<B_n`, define

\[
D_i(k)=
\begin{cases}
\min\{B_k,d_i+(n-k)\},&s\le k\le n,\\
\min\{B_k,d_i+(k-n)\},&n\le k\le e.
\end{cases}                                      \tag{8}
\]

For `d_i=B_n`, (7) is simply the baseline schedule. Both formulas have
`D_i(n)=d_i`.

### Starting and ending exactly on baseline

Write `B_k=mu(k+1)+epsilon_k`, with `0<=epsilon_k<1`.
The choice of `L` ensures

\[
(1-\mu)L\ge\Delta+2.
\]

For a positive class, at the start its ramp line satisfies

\[
d_i-L-B_s
\le\Delta-(1-\mu)L+1<0,
\]

and at the end its descending line satisfies

\[
d_i-L-B_e
\le\Delta-(1+\mu)L+1<0.
\]

Thus (7) equals baseline at both endpoints. For a negative class,

\[
d_i+L-B_s\ge-\Delta+(1+\mu)L-1>0,
\]

and

\[
d_i+L-B_e\ge-\Delta+(1-\mu)L-1>0.
\]

So (8) also equals baseline at both endpoints. Incoming and outgoing
edges therefore join ordinary baseline vertices without a degree jump.

### Both drift bounds, positivity and the ceiling

The baseline sequence and each affine sequence inside a maximum or
minimum in (7)-(8) change by at most one per step. The pointwise maximum
or minimum of two such sequences also changes by at most one. Since
both halves agree at the peak, every class schedule is `1`-Lipschitz
through the transition as well.

Positive classes are at least baseline. On their pre-peak ramp,
`d_i-(n-k)<=k+1` follows from `d_i<=n+1`; on the post-peak ramp the line
is at most `d_i<=n+1<=k+1`. Negative classes are at most baseline. The
other entry of each minimum is at least the positive integer `d_i`,
so these classes never have degree zero. Hence every schedule obeys (1).

Because baseline increments lie in `{0,1}`, all four schedules also
satisfy the uniform gap bound

\[
|D_i(k)-B_k|\le|d_i-B_n|\le\Delta
\qquad(s\le k\le e).                             \tag{9}
\]

For example, on a positive pre-peak ramp the potential gap is
`(d_i-B_n)-(n-k)+(B_n-B_k)`, which is at most `d_i-B_n`.
The other three cases are identical one-line comparisons using
`0<=B_(k+1)-B_k<=1`.

## 3. Uniform control of amplification and contraction

For any intermediate level `m` in `[s,e]`, define the descendant ratio
for class `i` by

\[
R_i(m)=\prod_{k=s}^{m-1}\frac{D_i(k)}{B_k}.
\]

All ratios are positive. As `s>=n/2`, the baseline in this interval is
at least `mu n/2`. For sufficiently large `J`, (9) makes the relative
gap at most one half, so

\[
\left|\log\frac{D_i(k)}{B_k}\right|
\le\frac{2\Delta}{B_k}\le\frac{4\Delta}{\mu n}.
\]

There are at most `2L=O_mu(Delta+1)` factors. Thus there is a fixed
constant `C_mu` such that, uniformly over all classes and all levels of
the interval,

\[
e^{-a_j}\le R_i(m)\le e^{a_j},\qquad
a_j=C_\mu j^2.                                   \tag{10}
\]

After the interval ends, the ratio remains constant because every class
returns to baseline. A baseline class has ratio one, also inside (10).
The constant in (10) does not depend on the target probabilities, the
number of classes, or the prescribed law `nu`.

## 4. Inverse weighting gives the desired peak probabilities

At the common start level `s`, let `c_s` be the actual current number of
vertices. The preceding intervals have ended, so all these vertices
have baseline degree. Write `R_i=R_i(n)` and set

\[
Z=\sum_i\frac{p_{j,i}}{R_i},\qquad
q_i=\frac{p_{j,i}/R_i}{Z}.
\]

These are nonnegative fractions summing to one, and (10) gives
`e^(-a_j)<=Z<=e^(a_j)`. If exactly these fractions of starting vertices
could be assigned to the classes, their unnormalized peak masses would
be `q_i R_i=p_(j,i)/Z`, so their normalized peak probabilities would be
exactly `p_(j,i)`.

For an actual integer tree, assign

\[
r_i=\lfloor c_s q_i\rfloor
\]

distinct starting vertices to class `i`. Assign all remaining vertices
to baseline. One can choose these consecutive groups in the fixed
lexicographic order of the level, making the construction deterministic.
No independence or random marking is assumed.

Put `qhat_i=r_i/c_s` and
`qhat_0=1-sum_i qhat_i`, where class zero is the added baseline group.
Then

\[
0\le q_i-qhat_i<1/c_s,
\qquad 0\le qhat_0<m_j/c_s.                       \tag{11}
\]

Consider the ideal unnormalized peak vector `(q_iR_i)_i`, with an extra
zero baseline entry, and the actual vector
`(qhat_i R_i)_i` with baseline entry `qhat_0`. Their `l^1` distance is
at most

\[
\delta_j\le\frac{m_j(e^{a_j}+1)}{c_s}
\le\frac{2m_j e^{a_j}}{c_s}.
\]

The ideal vector's total mass is `1/Z>=e^(-a_j)`. Normalizing two
positive vectors changes their `l^1` distance by at most twice their
unnormalized distance divided by the ideal total mass. Hence the total
variation distance between the actual peak class law and the desired
class law is at most

\[
\boxed{\displaystyle
\epsilon_j\le\frac{2m_j e^{2a_j}}{c_s}.}           \tag{12}
\]

Merging classes with identical peak degrees can only reduce this
distance. Zero-probability classes or classes whose rounded allocation
is zero cause no difficulty.

## 5. Coefficient control, without assuming rounding is already small

For any level inside a graft interval, the total descendant multiplier
relative to baseline continuation from its start is exactly

\[
F_j(m)=qhat_0+\sum_i qhat_i R_i(m).
\]

This is a convex combination of numbers in `[e^(-a_j),e^(a_j)]`, so

\[
e^{-a_j}\le F_j(m)\le e^{a_j}.                    \tag{13}
\]

Importantly, (13) does not assume that the integer rounding in (11) is
small. It remains true even if some or all proposed classes receive no
vertices. Thus it can be used to establish a lower bound on future
`c_s` before estimating the rounding error.

The intervals are disjoint, and all classes return to baseline at their
ends. Therefore actual level counts equal `beta_m` times the product of
the completed interval factors and the factor of the unique active
interval, if one exists. If interval `j` has started by level `m`, then
`m>=s_j>=n_j/2`. Using `a_i<=C_mu log n_i` and the target separation,

\[
\left|\log\frac{c_m}{\beta_m}\right|
\le\sum_{i\le j}a_i
\le C_\mu\sum_{i\le j}\log n_i
\le2C_\mu\log n_j
=O_\mu(\log(m+1)).                               \tag{14}
\]

This holds at every intermediate level, including the part of an
interval before its peak. Combining (14) with (4) proves (2). It also
gives the useful lower bound

\[
c_s\ge s!\mu^s(s+1)^{-C}
\]

for a fixed constant `C`. Since `s_j>=n_j/2`, this grows faster than
every fixed power of `n_j`. On the other hand,
`m_j<=2j^2+1` and `e^(2a_j)<=n_j^(2C_mu)` after enlarging constants.
Consequently (12) tends to zero.

There is thus no circular use of a rounding estimate to obtain the
coefficient growth required for that same estimate.

In fact, because `a_i=O_mu(i^2)`, the perturbation in (14) is only
`O_mu((log log m)^3)` for large `m`. The weaker `O(log m)` bound is
sufficient for the asserted `A=0` coefficient hypothesis.

## 6. Convergence of the actual scaled-degree laws

For a peak class `i`, its actual normalized location is

\[
y_{j,i}=\frac{d_i-\mu(n_j+1)}{\sqrt{n_j}}.
\]

By (5), the baseline ceiling error and the integer peak rounding give

\[
|y_{j,i}-z_{j,i}|\le1/\sqrt{n_j}.                 \tag{15}
\]

Couple the ideal peak law with a random variable `Z` of distribution
`nu`, using `T_j(Z)=z_(j,i)` to select class `i`. The corresponding
ideal normalized degree tends pointwise to `Z`, by (15) and
`T_j(Z)->Z`. For every bounded continuous function `f`, bounded
convergence therefore yields

\[
\sum_i p_{j,i}f(y_{j,i})\longrightarrow\int f\,d\nu.
\]

The actual peak law differs from this ideal law by total variation at
most `epsilon_j -> 0`, by (12)-(14); pushing class labels forward to
their normalized degrees cannot increase total variation. Hence its
expectation of `f` differs by at most `2||f||_infinity epsilon_j`, which
tends to zero. This proves (3).

## 7. Scope and consistency checks

- The strict range `0<mu<1` is essential to this construction: ramps
  of slope `+1` must be able to gain on the baseline and later repair
  negative deviations. At `mu=1`, normalized degrees are always
  nonpositive after centering at `n+1`, so arbitrary laws on the full
  real line are impossible in any case.
- Every peak degree stays positive and below `n+1`; the prescribed
  support radius `j` grows much more slowly than the available linear
  margins divided by `sqrt(n_j)`.
- All classes share the same starting and ending levels and have the
  same baseline degrees there. No hidden degree jump is introduced by
  assigning vertices to different classes.
- Total degree is the actual number of children. The level-count and
  mean-degree identities hold automatically in the constructed tree;
  the target probabilities are realized by reweighting starting
  vertices, not by imposing an inconsistent terminal measure.
- The coefficient estimate controls every level, not just selected
  peaks, and integer allocation is justified using a previously proved
  factorial lower bound.
- Heavy-tailed limiting laws do not contradict the universal variance
  upper bound. Each finite target law is truncated to radius `j`, and
  `j^2<=log n_j`; weak convergence imposes no convergence of unbounded
  moments.
- The theorem establishes nonuniqueness of weak laws at a specified
  scale. The earlier finite-deviation entropy bound, moment bounds and
  concentration conclusions remain valid.
