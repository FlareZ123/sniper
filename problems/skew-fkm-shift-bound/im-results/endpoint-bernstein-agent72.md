# Endpoint Bernstein finite-difference cone hierarchy

Agent 72, 2026-12-15. This is a necessary-condition result for the real shift-word cone, not a membership proof and not a new solution count. It extends the endpoint coefficient/phase work without repeating its asymptotic fixed-order analysis.

## 1. Exact endpoint transform

Let $N=4m$, $Q(u)=\Omega(-m-u)$, and let $C\ge m$ be a proposed shift cap. Put $u_0=C-m$ and define
$$
q_j=[x^j]Q(u_0+x)=Q^{(j)}(u_0)/j!,\qquad 0\le j\le N.
$$
For a literal shift word $W(t)=\prod_{i=1}^N(t+s_i)$, with $s_i\in\{0,\ldots,C\}$, evenness of $N$ gives
$$
Q_W(u_0+x)=\prod_{i=1}^N(C-s_i+x).
$$
The endpoint transform
$$
B_C(y)=(1-y)^N Q\left(\frac{C}{1-y}-m\right)
$$
therefore has the exact word form
$$
B_{C,W}(y)=\prod_{i=1}^N((C-s_i)+s_i y).
$$
Its degree-$N$ Bernstein expansion is
$$
B_C(y)=\sum_{j=0}^N\binom Nj b_j y^j(1-y)^{N-j},
\qquad
b_j=\frac{C^j q_j}{\binom Nj}.
$$
In particular, nonnegative shift-cone membership forces $q_j\ge0$, but this is only the first level of the hierarchy.

## 2. Complete finite-difference obstruction

For a single word set $p_i=(C-s_i)/C\in[0,1]$, and write
$$
m_k=\frac{e_k(p_1,\ldots,p_N)}{\binom Nk}.
$$
Then $b_j=C^N m_{N-j}$. For every $k,r\ge0$ with $k+r\le N$, the exact subset identity is
$$
\sum_{\ell=0}^r(-1)^\ell\binom r\ell m_{k+\ell}
=
\frac{1}{\binom N{k+r}\binom{k+r}{k}}
\sum_{\substack{U\subseteq[N]\\|U|=k+r}}
\sum_{\substack{S\subseteq U\\|S|=k}}
\left(\prod_{i\in S}p_i\right)
\left(\prod_{i\in U\setminus S}(1-p_i)\right)
\ge0.
$$
The identity follows by expanding the second product and counting, for each subset of size $k+\ell$, its $\binom{k+\ell}{k}\binom{N-k-\ell}{r-\ell}$ occurrences. Since the right side is a sum of nonnegative terms, it proves
$$
\Delta^r b_j=C^N\sum_{\ell=0}^r(-1)^\ell\binom r\ell m_{N-j-r+\ell}\ge0
\qquad(j+r\le N).
$$
These are linear inequalities in the Bernstein coefficient vector, so they are preserved by arbitrary nonnegative real combinations of shift words. They include coefficient positivity and monotonicity and provide a complete finite hierarchy of necessary cone tests. They are not asserted to be sufficient for membership in the discrete shift-word cone.

A related caution: Newton/ultra-log-concavity inequalities hold word-by-word but are **not** preserved by positive sums. The exact $d=7,m=54,C=55$ example below violates the first such inequality while having the independently certified real and integer cap 55. ULC must not be used as a shift-cone obstruction.

## 3. Exact finite tests

The polynomial is reconstructed as $Q(u)=G_0(u)^4P(u)/R(u)$ from the frozen cleared determinant, with $G_0(u)=\prod_{h=1}^m(u+h)/m!$. Four independent rational evaluations agree with the literal normalized $4\times4$ determinant.

- **$d=9,m=145,N=580$.** At $C=146$, the shifted Taylor vector has exactly one negative coefficient, $q_2=Q''(1)/2$, equal to
$$
-\frac{2644589837415203031042586327985774667449231653824018527533023198959474900230592165436069133616656792452631467385107800396997908130979788599}
{24616201952933010926977107895933832013990633506469209623731584760606556417352544884224607467762467051084642391942832833084883424000000}.
$$
At $C=147$, all 581 Taylor coefficients are strictly positive and all 168,490 nontrivial forward differences of the Bernstein sequence are nonnegative. Thus the full finite-difference hierarchy recovers the known lower bound $C\ge147$ but does **not** strengthen it for this pair.

- **$d=7,m=54,N=216,C=55$.** All 217 Taylor coefficients and all 23,436 nontrivial Bernstein forward differences are nonnegative, consistent with the separate exact real/integer cap-55 certificate in [A81's endpoint checker](../sims/endpoint_coeff_phase81.py). The first Newton/ULC inequality fails strictly (an exact negative 2,099-bit integer after clearing positive denominators), confirming that ULC is not closed under positive sums.

The reproducible test is [endpoint_bernstein72.py](../sims/endpoint_bernstein72.py). The standard-library Lean formalization [EndpointBernstein72.lean](../sims/EndpointBernstein72.lean) kernel-checks the affine-factor coefficient recurrence, its evaluation identity, and nonnegativity of every word coefficient. It does not formalize the all-order subset identity or the full determinant computation.

## 4. Status and next step

This is a reusable necessary cone filter, not a sufficient membership criterion. The $d=9,m=145$ case remains unresolved at $C=147$; no new cap bound or original-problem count is claimed. The next useful direction is to search for additional discrete-grid dual inequalities beyond absolute monotonicity, rather than repeat the already completed root and fixed-order derivative analyses.
