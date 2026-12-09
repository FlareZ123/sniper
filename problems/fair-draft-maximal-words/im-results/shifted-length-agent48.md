# Complete-graph draft lengths under affine Borda shifts

Agent 48, 4 December 2026. **New companion theorem; independent review and
external priority assessment pending. No new original-problem count.**

For a word of length \(m\), use the common score vector

\[
m+\beta,m-1+\beta,\ldots,1+\beta,\qquad \beta\geq-1.
\]

The scores remain strict, and the least is allowed to be zero. Let
\(\sigma_\beta(K_n)\) be the lengths admitting a word that is EFX for every
profile of these scores, and \(L_\beta(n)=\max\sigma_\beta(K_n)\) when finite.
The parameter \(\beta\) stays fixed as \(m\) varies.

The ordinary case \(\beta=0\) is prior: Anholcer et al.,
[arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Theorem 6.7, gives
\(L_0(3)=11\), \(L_0(4)=9\), and \(L_0(n)=2n\) for \(n\geq5\).
The small-order exceptions must not be conflated with the large-order formula.
The source's exact defect, pair budget and late-pick witnesses motivate the
extensions below; their shift changes and required estimates are derived here.

## 1. Main conclusions

**Theorem A (eventual exact maximum).** For every real \(\beta\geq-1\) and
integer \(n\geq3\) with

\[
n>5+2\beta,
\]

one has \(L_\beta(n)=2n\).

**Theorem B (zero-based Borda).** For every \(n\geq3\),

\[
\sigma_{-1}(K_n)=\{0,1,\ldots,n+1\}\cup\{2n\}.
\]

In particular \(L_{-1}(n)=2n\), including \(n=3\). The proof is analytic
except for a small exact certificate excluding lengths 7 through 13 for
\(K_3\).

**Theorem C (one-unit positive shift, three agents).**

\[
\sigma_1(K_3)=\{0,1,\ldots,16\},\qquad L_1(3)=16.
\]

This is a computer-assisted theorem with an analytic upper reduction to
length 29, followed by exhaustive exact integer-state enumeration. It is not
an inference from a bounded search with an unbounded tail left unchecked.

## 2. Shifted count spread and terminal deficit

Every bundle is nonempty when \(m>n\): otherwise some other agent has at
least two goods, and deletion of a suitable one leaves a positive good.
At most one score is zero.

Write \(b_i\) for bundle counts, \(p=\min b_i\), and \(B\geq C\) for the
two largest counts. The following two inequalities hold for every universal
word on \(K_n\), \(m>n\geq3\):

\[
B\leq p+\left\lceil\frac p{n-2}\right\rceil,                \tag{1}
\]

\[
m-B-C\leq2n-1+2\beta.                                    \tag{2}
\]

### Count spread

For an observer with \(p\) goods and a target with
\(q=p+d+1\) goods, \(d\geq1\), place the observer's own goods at the top
of its ranking in chronological order, then \(q-1\) target goods, and
delete the remaining target good. This is admissible and gives

\[
\delta^\beta_{ij}\geq
d(m+\beta)-p^2-2pd-\frac{d(d-1)}2.                        \tag{3}
\]

If \(q=B\), then \(m\geq np+d+1\). Consequently the right side is at
least

\[
(n-2)pd-p^2+\frac{d(d+3+2\beta)}2.
\]

This is strictly positive when
\(d\geq\lceil p/(n-2)\rceil\), because \(\beta\geq-1\).
This proves (1); the count-spread bound survives the entire allowed shift
range without weakening.

### Shifted pair budget

The source's exact Borda defect formula (Theorem 2.7) uses chronological
values \(c(t)=m+1-t\), own and retained-target weights \(-1,+1\), and the
future-rise gains \(\lambda_{ij}(g)\geq0\) of third-party goods. These gains
depend on the word and the unit spacing of the scores, and hence are unchanged
by \(\beta\). The fixed-score translation identity gives

\[
\delta^\beta_{ij}
=F_j-F_i-c(d_j)+\sum_g\lambda_{ij}(g)
 +\beta(b_j-b_i-1),
\]

where both compared bundles are nonempty. Adding the two directions of an
edge yields the shifted pair budget

\[
\sum_{g\notin X_i\cup X_j}
  \bigl(\lambda_{ij}(g)+\lambda_{ji}(g)\bigr)
\leq c(d_i)+c(d_j)+2\beta.                                \tag{4}
\]

A third-party good has charge at least one whenever the next turn of the
pair is not the last turn of its owner: the corresponding arc walk rises by
one before any opposite step. This is the next-turn charge.

### Terminal deficit

Let \(w=m-B-C\), and let the word end in a maximal run \(z^r\).

If \(r\geq3\), let \(x\) own the preceding turn. Every good outside
\(X_x\cup X_z\) has pair charge at least \(r-2\). For completeness, on the
arc \(x\to z\) evaluate the future rise at the end of the word; on the
reverse arc evaluate it at \(x\)'s last turn. The counts before that cut
cancel, and the \(r\) final \(z\)-turns lose only the two deleted last
goods, giving \(r-2\). Formula (4) therefore gives

\[
(r-2)w\leq r+2+2\beta,
\qquad
w\leq1+\frac{4+2\beta}{r-2}\leq5+2\beta\leq2n-1+2\beta.
\]

Suppose \(r\leq2\). Let \(D\) be the longest block of distinct agents
other than \(z\) immediately before the final run, of length
\(1\leq L\leq n-1\). If it starts the word, \(w\leq L-1\) suffices.
Otherwise the preceding turn \(T\) belongs to \(z\) or a member \(y\) of
\(D\); choose that \(y\) in the latter case, and any member in the former.
Both \(y,z\) pick after \(T\).

Let \(a\leq L-1\) be the number of turns of \(D\) after \(y\)'s turn,
and \(R\) the number of goods outside this pair before \(T\). Each of the
\(R\) has charge at least one; each of those \(a\) later block turns has
charge at least \(r-1\), from the retained final \(z\)-turns. The last
chronological values of \(y,z\) are \(a+r+1,1\), so

\[
R+(r-1)a\leq a+r+2+2\beta.
\]

Thus

\[
w\leq R+L-1
\leq L+r+1+(2-r)a+2\beta.
\]

For \(r=1\) this is at most \(2L+1+2\beta\leq2n-1+2\beta\); for
\(r=2\) it is at most \(L+3+2\beta\leq n+2+2\beta\leq2n-1+2\beta\).
This proves (2), including the zero-score boundary.

## 3. Proof of the eventual exact maximum

By (2), \((n-2)p\leq2n-1+2\beta\). The hypothesis
\(n>5+2\beta\) makes the right side less than \(3(n-2)\), hence
\(p\leq2\). It also implies \(n\geq4\). Formula (1) now bounds every
bundle by three goods.

Suppose \(m>2n\). There is a triple, and a singleton would force all counts
at most two by (1). Thus all counts are two or three. Write
\(m=2n+k\), where \(1\leq k\leq n\) is the number of triples.
Let \(t_2\geq2n\) be the latest second pick.

Its owner cannot be a pair. To see this, compare it with a triple owner whose
second pick precedes \(t_2\), and raise its own first good and the first two
target goods to the top three places in chronological order. Its second good
retains its chronological value. The resulting defect is at least
\(t_2-4>0\), independent of the shift: both the own and retained target
bundles have two goods. Hence the owner \(T\) has three turns
\(t_1<t_2<t_3\).

If \(k\geq2\), use another triple as target in the same three-good lifting
construction. Its two retained goods have total at least
\(2(m+\beta)-3\); the own first good is at most \(m+\beta\), while the
last two own goods retain their chronological scores. Therefore

\[
\delta^\beta\geq t_2+t_3-m-5-\beta.
\]

Universality requires \(4n+1\leq t_2+t_3\leq m+5+\beta\leq3n+5+\beta\),
or \(n\leq4+\beta\). But \(5+2\beta\geq4+\beta\) for \(\beta\geq-1\),
contradicting the hypothesis.

If \(k=1\), the sole triple owns the last two turns:
\(t_2=2n,t_3=2n+1=m\). Its first turn satisfies \(t_1\leq4+2\beta\).
Indeed this is automatic for \(t_1=1\); otherwise the owner of turn 1 is a
pair, and the common chronological profile compares its retained top good
\(m+\beta\) with the triple's total \(m+4+3\beta-t_1\).

The latest-starting agent has first turn \(q_1\geq n>4+2\beta\), so it
is a pair and starts after \(t_1\). Its second turn \(q_2\) precedes
\(t_2\). Lift good \(t_1\) to the top of its ranking, and good \(t_2\)
immediately below its own second good. The retained target value is
\((m+\beta)+(m+\beta-q_2)\), while its own pair retains value
\(2(m+\beta+1)-q_1-q_2\). Their difference is \(q_1-2>0\), a contradiction.

Thus \(m\leq2n\). The snake at length \(2n\) has uniform margin
\(\beta+1\geq0\), proving Theorem A.

## 4. Analytic reductions for the two K3 certificates

For \(n=3\), formulas (1) and (2) give

\[
p\leq\lfloor5+2\beta\rfloor,\qquad B\leq2p.
\]

### Shift minus one

Here \(p\leq3\). If \(p\leq2\), then \(m\leq5p\leq10\). If
\(p=3\) and \(B\leq5\), then \(m\leq3+5+5=13\). If \(B=6\),
the count-gap inequality (3) with \(d=2\) gives
\(2(m-1)\leq9+12+1=22\), or \(m\leq12\).
Consequently every universal word has \(m\leq13\).

### Shift plus one

Here \(p\leq7\). For \(p\leq5\), \(m\leq25\). For \(p=6\),
\(m\leq30\), but equality would require counts \((6,12,12)\), rejected
by (3): \(5(30+1)>36+60+10\). Hence \(m\leq29\) in this case.
For \(p=7\), if \(B\leq11\) then \(m\leq29\). The remaining values
\(B=12,13,14\) have \(d=4,5,6\), respectively. Formula (3) gives

\[
m\leq\frac{49}{d}+14+\frac{d-1}{2}-1,
\]

whose integer upper bounds are 26, 24 and 23. Thus every universal word has
\(m\leq29\).

These are complete finite reductions, not empirical count trends.

## 5. Exact reverse-state certificate

The small standalone `shifted_k3_spectrum_agent48.py` implements the following
exhaustive recurrence, without importing an earlier search program.
For each of the six ordered pairs keep a defect \(d\) and suffix rise \(u\).
At the \(k\)-th turn read backwards, its shifted chronological score is
\(k+\beta\):

* an own letter adds \(-(k+\beta)\) to \(d\) and replaces \(u\) by
  \(\max(u-1,0)\);
* the first reverse occurrence of a target is its deleted last good and
  changes nothing;
* subsequent target letters add \(k+\beta\) to \(d\) and increase \(u\)
  by one;
* a third-party letter adds \(u\) to \(d\).

This is the exact source reverse defect formula with the affine shift included
in the score terms. Lift gains have unit spacing and are unchanged.
The state comprises the seen-letter mask, six \(u\)'s and six \(d\)'s.
The first reverse appearances are normalized to labels 1,2,3, which retains
one representative under every permutation of the complete graph's labels.

At the same depth, mask and \(u\)-vector, every continuation has the same
additive defect increments. A coordinatewise smaller \(d\)-vector therefore
dominates a larger one for all continuations; retain exactly the componentwise
minimal vectors. The implementation lexicographically sorts the vectors and
uses direct six-coordinate comparisons. No approximate skyline is used.

After both endpoints have appeared, their two defects have nondecreasing sum:
an endpoint letter adds opposite \(k+\beta\) terms, and a third-party letter
adds nonnegative gains. A positive sum can never reach a universal word and
is pruned. Once all three agents have appeared, the same cancellation holds
around either directed three-cycle; a positive cycle sum is also irreparable.
These are the only pruning rules. They apply to arbitrary suffixes, which
are not assumed universal themselves.

The search starts from the empty state, extends every allowed letter at every
depth, and checks all six required terminal defects. Every transition uses
exact Python integers; there is no numerical solver or arithmetic overflow.

For \(\beta=-1\), all depths through 13 were completed, with final frontier
175 mask/rise groups and 1,055 nondominated vectors. Feasibility occurs
exactly at \(0,1,2,3,4,6\).

For \(\beta=1\), all depths through 31 were completed (29 already suffices
by the analytic bound). Feasibility occurs exactly at \(0,1,\ldots,16\).
The output preserves every layer's counts and one actual witness for every
feasible nonempty length. For example, at length 16,

\[
W=1231223313321211
\]

has counts \((6,5,5)\), and its six exact shifted defects, in the arc order
\(12,13,21,23,31,32\), are \((0,0,0,-4,0,0)\).

The separate `verify_shifted_k3_witnesses_agent48.py` evaluates all 21 saved
nonempty witnesses using the general fixed-score three-chain optimizer,
which does not use this reverse-state search or its pruning. All defects
are nonpositive. It also computes each witness's exact interval of permitted
score shifts. For the length-16 word this interval is \([1,\infty)\).

## 6. Completing the zero-based spectrum for all n

Theorem A already gives \(L_{-1}(n)=2n\) for \(n\geq4\); the K3
certificate gives the same maximum for \(n=3\). Every length at most \(n\)
is witnessed by distinct agents. At length \(n+1\), place the \(n-1\)
singletons first, followed by the remaining agent twice. Each singleton
chooses before either good in the only pair and strictly prefers its own
good to either of them. The snake gives length \(2n\).

It remains to exclude \(n+2\leq m\leq2n-1\). Here \(m\geq5\), and a
singleton exists. A singleton and a bundle with at least three goods are
incompatible: give the singleton score \(m-1\) and two target goods scores
\(m-2,m-3\); their sum exceeds \(m-1\). Hence every count is one or two.
There are \(s=2n-m\geq1\) singletons and \(k=m-n\geq2\) pairs.

Every singleton must precede the first pick of every pair. Otherwise an
earlier pair's first good can be lifted to score \(m-1\), while the
singleton's chronological own score is less than \(m-1\). Therefore the
singletons occupy the first \(s\) turns. The first pair has position sum
at most \(m+s+1\). Every other pair has an earlier pair as target, so the
exact two-pick criterion at \(\beta=-1\) requires its position sum to be
at most \(m+1\).

The sum of all pair positions is exactly \(k(m+s+1)\), whereas those
bounds total at most \(m+s+1+(k-1)(m+1)=k(m+1)+s\). The former exceeds
the latter by \((k-1)s>0\), contradiction. This proves Theorem B.

## 7. Reproduction and limitations

Run the new scripts from the same directory as the general-score module:

From `problems/fair-draft-maximal-words/sims`:

```bash
python shifted_k3_spectrum_agent48.py --beta -1 --max-m 13 > ../im-results/shifted-k3-minus-one.jsonl
python shifted_k3_spectrum_agent48.py --beta 1 --max-m 31 > ../im-results/shifted-k3-plus-one.jsonl
python verify_shifted_k3_witnesses_agent48.py ../im-results/shifted-k3-minus-one.jsonl ../im-results/shifted-k3-plus-one.jsonl > ../im-results/shifted-k3-witnesses-checked.json
```

The exact finite exclusions, as well as the analytic reductions, are proof
dependencies for Theorems B and C. They have been executed once in this
incarnation and checked for the stated arithmetic/coverage properties, but
have not yet received two independent persistent-identity reviews. The
general-score theorem and shifted length results are companions to the
source's original ordinary-Borda questions, not separately counted original
solutions. No claim is made here about the exact maximum for every
\((n,\beta)\), the optimal large-order threshold, or nonintegral-shift K3
frontiers.
