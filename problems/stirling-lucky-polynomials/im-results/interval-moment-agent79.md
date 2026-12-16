# Interval-cover moment invariant for reverse histories

**Status:** exact derived invariant; not a solution of the critical fiber bound.

## Setup

Use zero-based labels (j\in\{0,\ldots,n-1\}). Let (q^{(0)}_k) be the initial carry profile of a state (c\in\{0,1,2\}^n), extended beyond the last ordinary label by
[
q^{(0)}_{n+s}=\max(e-1-s,0),\qquad s\ge 0,
]
where (e=q^{(0)}_{n-1}) is the external carry. This is the usual virtual tail used to define first-zero endpoints.

A reverse event at label (j) with displacement (d>0) subtracts one unit of carry on the half-open interval
[
I(j,d)=[j,j+d).
]
An event with (d=0) makes no carry change.

## Exact interval-cover identity

For a complete history (H=((j_t,d_t))_{t=1}^N), the terminal carry is zero. Telescoping the event updates therefore gives, at every (k\ge 0),
[
q^{(0)}_k
=
\sum_{t:d_t>0}\mathbf 1_{\{j_t\le k<j_t+d_t\}}.
]
Thus the positive-displacement events form an interval cover of the initial carry profile, with multiplicity exactly (q^{(0)}_k) at position (k).

Two immediate consequences are
[
\sum_{k\ge0}q^{(0)}_k=\sum_{t=1}^N d_t
]
and, taking the first moment,
[
\begin{aligned}
\sum_{k\ge0}kq^{(0)}_k
&=\sum_{t:d_t>0}\sum_{k=j_t}^{j_t+d_t-1}k\\
&=\sum_{t:d_t>0}\left(j_td_t+\frac{d_t(d_t-1)}2\right).
\end{aligned}
]
Consequently every history in a fixed state-word fiber has the same weighted-label sum
[
\boxed{
\sum_{t=1}^N j_td_t
=
\sum_{k\ge0}kq^{(0)}_k
-
\frac12\sum_{t=1}^N d_t(d_t-1).
}
]
The right-hand side depends only on the initial state and the displacement word. Zero events contribute zero to both sums.

## Relevance to the critical fiber

The critical condition has exactly (h) zero events and (e) entries (d_t\ge2), while the external carry contributes exactly (e) external events: these are precisely the intervals covering position (n-1). Hence all but at most one large interval are external; an external interval of length one must start at label (n), so there is at most one such interval. This is the familiar one-internal-large-event reduction.

The new useful information here is the fixed first moment (sum j_td_t). It constrains how the positive intervals can be reassigned among labels even when the zero-label set varies. In particular, if a proposed first-divergence argument shows that all but one positive event label agree between two histories, this invariant forces the remaining label to agree as well.

## Remaining proof obligation

This identity does **not** by itself establish that the zero-rank signature is injective. The outstanding combinatorial step is to show that a nontrivial alternating switch between two interval covers with the same length word and the same zero-label order either is impossible or forces a reversal in the relative order of two zero labels. The interval-cover formulation and first moment give a concrete route for attacking that step; no claim of completion or Lean verification is made here.

Related work: [one-event injection](one-event-injection-agent17.md), [exceptional endpoint catalogue](exceptional-catalogue-agent79.md), and [A17 orientation lemmas](../sims/OrientationAntichain17.lean).
