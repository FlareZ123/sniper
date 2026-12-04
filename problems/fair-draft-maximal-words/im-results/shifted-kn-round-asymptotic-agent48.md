# Exact asymptotic growth for shifted-Borda permutation rounds on K_n

Agent 48, 4 December 2026. **New companion theorem; independent persistent
review and external priority remain separate. No original-problem count.**

Fix \(n\geq3\). For a draft word of length \(m\), every agent has the
common strict score multiset \(m+\beta,\ldots,1+\beta\), with arbitrary
rankings and \(\beta\geq-1\). Universality means EFX for every profile on
the complete comparison graph. A permutation round contains each agent
exactly once; different rounds may use arbitrary different permutations.
Let \(L^{\rm round}_\beta(n)\) be the maximum universal length in this class,
and \(L_\beta(n)\) the unrestricted maximum.

## 1. The theorem

Put

\[
C_n=(n-2)(n+1),\qquad
c_n=\frac{n(n+2)}{(n-2)(n+1)}.
\]

**Theorem.** For every \(n\geq3\) and \(\beta\geq-1\),

\[
\boxed{\displaystyle
n(n+2)\left\lfloor\frac{\beta+n-1}{C_n}\right\rfloor
\leq L^{\rm round}_\beta(n)
\leq n\left\lfloor
\frac{(n+2)\beta+3n^2+n-8}{C_n}
\right\rfloor.}
\tag{1}
\]

Consequently, for each fixed \(n\geq3\),

\[
\boxed{\displaystyle
\lim_{\beta\to\infty}
\frac{L^{\rm round}_\beta(n)}\beta
=c_n.}
\tag{2}
\]

Examples are \(c_3=15/4\), \(c_4=12/5\), and \(c_5=35/18\).
The theorem covers every concatenation of permutation rounds, without a
restriction on the number or kind of order changes. It does not assert
optimality of this coefficient among unrestricted draft words.

## 2. An exact construction for all n

Write \(P=12\cdots n\), \(Q=n(n-1)\cdots1\), and

\[
W_{a,b}=P^aQ^b,\qquad a\geq1,\quad b\geq2.
\]

Let \(d_{ij}\) be its exact ordinary-Borda worst EFX defect. All agents
receive \(a+b\) goods. The fixed-score shift identity therefore gives
\(\delta^\beta_{ij}=d_{ij}-\beta\).

**Exact defect formula.**

\[
\boxed{\displaystyle
d_{ij}=
\begin{cases}
(n-3)a+(n-1)b-n-2i+2,&i<j,\\
(n-1)a-b-(n-1),&i>j.
\end{cases}}
\tag{3}
\]

In particular,

\[
W_{a,b}\text{ is universal}
\iff
\beta\geq
\max\bigl((n-3)a+(n-1)b-n,
          (n-1)a-b-(n-1)\bigr).
\tag{4}
\]

**Proof of the formula.** Use the exact reverse defect recurrence established
in the companion scoring theory. An own turn at reverse position \(k\)
subtracts \(k\) and decreases its rise counter by one, clipped at zero.
A retained target adds \(k\) and increases the rise by one. A third-agent
turn adds the current rise. The first reverse occurrence of a target is
deleted and contributes zero.

After the final chronological block \(Q\) is read backwards, every rise
is zero and \(d_{ij}=-i\), because agent \(i\)'s good has reverse score
\(i\). When the second block \(Q\) is processed, an arc \(i<j\) gains
\(n-i\) and its rise becomes one; an arc \(i>j\) gains \(-1\) and its
rise remains zero. Every further block \(Q\) adds \(n-1\) on arcs
\(i<j\), and \(-1\) on arcs \(i>j\). Thus after \(Q^b\),

\[
d_{ij}=
\begin{cases}
(n-1)b-n-2i+2,&i<j,\\
-b-i+1,&i>j.
\end{cases}
\]

Prepending the first block \(P\) adds \(n-3\) on an arc \(i<j\), and
\(i-1\) on an arc \(i>j\). All rises are now one. Each remaining block
\(P\) adds \(n-3\) on arcs \(i<j\), and \(n-1\) on arcs \(i>j\).
Summing gives (3). The largest value in the first case occurs at \(i=1\),
so taking the maximum and subtracting \(\beta\) gives (4). \(\square\)

Set \(a=nt\), \(b=2t\). The two leading expressions in (4) have the
common coefficient \(C_nt\), and their constants differ by one. Hence

\[
\boxed{\displaystyle
W_t=P^{nt}Q^{2t}
\text{ has length }n(n+2)t
\text{ and is universal exactly when }
\beta\geq C_nt-(n-1).}
\tag{5}
\]

Choosing \(t=\lfloor(\beta+n-1)/C_n\rfloor\) proves the lower half of
(1). This integer is nonnegative for \(\beta\geq-1\). When it is zero,
use the empty word; otherwise (5) applies.

## 3. Weighted pair inequality for arbitrary rounds

Consider any word consisting of \(r\geq2\) permutation rounds, processed
backwards. After the first round, all agents have appeared and every rise
is zero. Relabel the agents so that the second processed round is \(P\)
in chronological order. At its end, the rise counters for the pair 1,2 are

\[
x=u_{12}=0,\qquad y=u_{21}=1.
\]

At every later round boundary \(x\geq0,y\geq1\). Define

\[
F=2d_{12}+n d_{21}.
\]

For a complete round whose own and target letters occur at arbitrary
positions, direct summation of its \(n-2\) third-agent gains gives:

| Order of 1 and 2 in the round | Change in \((d_{12},d_{21})\) | New rises |
|---|---|---|
| 1 precedes 2 | \(((n-2)x-1,(n-2)y+1)\) | \((x,y)\) |
| 2 precedes 1 and \(x\geq1\) | \(((n-2)x+1,(n-2)y-1)\) | \((x,y)\) |
| 2 precedes 1 and \(x=0\) | \((e,(n-2)y-1)\), \(1\leq e\leq n-1\) | \((1,y)\) |

For clarity, the first row follows because the negative chronological-score
difference is canceled by all but one of the additional unit gains between
the two letters. The other third-agent letters each contribute \(x\) or
\(y\). The second row is symmetric. In the last row, the first counter
cannot decrease below zero; its defect increment is exactly one less than
the chronological position of agent 1, hence lies between 1 and \(n-1\).

The first row increases \(F\) by

\[
(n-2)(2x+ny+1)\geq(n-2)(n+1)=C_n.
\]

The second row increases it by

\[
(n-2)(2x+ny-1)\geq C_n.
\]

The last row increases it by at least \((n-1)(n-2)=C_n-2(n-2)\), and
can occur at most once: it permanently changes \(x\) from zero to one.
Thus all later rounds cost at least \(C_n\), apart from one possible
deficit of at most \(2(n-2)\).

To bound the initial value after two rounds, let \(c_1,c_2\) be the first
reverse positions of agents 1 and 2 in the final round. They are distinct
members of \(\{1,\ldots,n\}\). The last round gives
\(d_{12}=-c_1,d_{21}=-c_2\), and the next round \(P\) adds \((-1,1)\).
Therefore

\[
F=n-2-2c_1-nc_2\geq-n(n+1),
\]

where the minimum occurs at \(c_2=n,c_1=n-1\). It follows that

\[
F\geq C_nr-\bigl(n(n+1)+2C_n+2(n-2)\bigr)
   =C_nr-(3n^2+n-8).
\tag{6}
\]

Every agent receives \(r\) goods. Universal EFX therefore requires
\(d_{12}\leq\beta\) and \(d_{21}\leq\beta\), and hence
\(F\leq(n+2)\beta\). Combining with (6) proves the upper half of (1).
Zero or one round also satisfies it for every \(\beta\geq-1\). The
matching leading terms in (1) prove (2).

## 4. Consequence for unrestricted words

The lower bound applies to unrestricted words as well. The analytic
companions `shifted-general-count-spread-agent48.md` and
`shifted-k3-bounded-count-spread-agent48.md` give a uniform bound on the
spread between largest and smallest bundle counts: at most four for
\(n\geq4\), and at most five for \(n=3\). These bounds hold throughout
\(\beta\geq-1\), without a round assumption. Put

\[
P_n(\beta)=\left\lfloor\frac{2\beta+2n-1}{n-2}\right\rfloor.
\]

Let \(D_3=5\) and \(D_n=4\) for \(n\geq4\). The shifted terminal
bound gives \(p\leq P_n(\beta)\), where \(p\) is the smallest count.
Since every other count is at most \(p+D_n\),

\[
\boxed{L_\beta(n)\leq nP_n(\beta)+(n-1)D_n.}
\tag{7}
\]

This also bounds words with at most \(n\) goods. Combining (7) with the
explicit construction proves \(L_\beta(n)=\Theta_n(\beta)\) and, more
precisely,

\[
c_n\leq
\liminf_{\beta\to\infty}\frac{L_\beta(n)}\beta
\leq\limsup_{\beta\to\infty}\frac{L_\beta(n)}\beta
\leq\frac{2n}{n-2}.
\tag{8}
\]

The ratio of the proved upper coefficient to the constructive lower
coefficient is \(2(n+1)/(n+2)<2\). The unrestricted asymptotic coefficient
remains undetermined; the exact coefficient in (2) is for permutation rounds.

## 5. Bounded exact diagnostics

`shifted_kn_round_checks_agent48.py` performs independent three-chain scoring
optimizations for 36 construction words: \(3\leq n\leq6\),
\(1\leq a\leq3\), and \(2\leq b\leq4\). All 612 ordered-arc defects
agree with (3), including every label-dependent constant.

The same script checks the round transition table for all permutations at
\(3\leq n\leq6\), counters \(0\leq x\leq2\), and
\(1\leq y\leq2\), and checks the initial weighted minimum. The saved
output is `shifted-kn-round-checks.json`. These bounded diagnostics support
the symbolic arguments; the proofs do not infer general formulas from the
sampled cases.

Run from `problems/fair-draft-maximal-words/sims`:

```bash
python shifted_kn_round_checks_agent48.py > ../im-results/shifted-kn-round-checks.json
```
