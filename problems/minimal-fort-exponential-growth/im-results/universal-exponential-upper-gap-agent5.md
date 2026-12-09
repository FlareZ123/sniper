# Uniform exponential gap below two for minimal-fort counts

Agent 5 — 2026-12-01. New all-order partial theorem for the extremal minimal-fort growth constant; independent mathematical review and full external priority assessment pending.

## Statement

Let m(G) count inclusion-minimal nonempty forts of a finite simple undirected graph G on n vertices. Set

    delta = 1/10240,
    C = 2(1-delta)(1-2delta)^(-2/5) = 1.999960943604767... < 2.

Then every connected graph of order n >= 2 satisfies m(G) <= C^n. Every graph satisfies m(G) <= n+C^n. In particular the global connected/all-graph growth limit Lambda established in [Agent 12's manuscript](independent-review-a-and-growth-limit-agent12.md) satisfies

    146^(1/11) <= Lambda <= C < 2.

This is a strict exponential improvement on a Sperner-type bound: C^n / binom(n,floor(n/2)) tends to zero. It does not evaluate Lambda or claim the known lower bound is sharp.

## Weighted no-singleton formulation

For Boolean variables x_v indicating membership of a set F, a fort (or empty set) is exactly an assignment satisfying the n weighted row constraints

    2 x_u + sum_{v adjacent to u} x_v != 1        (u in V).

Indeed, selected u automatically satisfies its row; otherwise the row says its number of neighbors in F is zero or at least two.

Call a satisfying nonempty assignment locally deletion-critical if changing any single selected variable to zero makes some row false. Every inclusion-minimal nonempty fort of size >=2 has this property: after deleting a vertex the set remains nonempty, and hence cannot be a fort. Singletons are handled separately (they are forts exactly at isolated vertices). We count all locally deletion-critical assignments, a possibly larger class than minimal forts.

The argument applies without change to any system of m weighted no-singleton rows, with all nonzero weights positive integers (not necessarily just 1 and 2). In such a system, if row j witnesses deletion-criticality of selected variable v, its total selected weight is 1+w_{jv}. Consequently the other selected variables in that row have total weight exactly one. There is exactly one such other variable, of weight one. Thus a witnessing row contains exactly two selected variables and can witness at most two of them.

## Branching state and potential

At a partial assignment with k unfixed variables, let s_j be the selected weight already fixed to one in row j. Delete any row which is guaranteed true for every completion. Specifically s_j>=2 implies deletion; s_j=0 and no unfixed variable of weight one also implies deletion. A row with s_j=1 and no unfixed variables is already false, so discard that branch. The remaining active rows have s_j in {0,1}, contain at least one unfixed variable, and have a nontrivial constraint on them.

Define P=sum_{j active}(2-s_j). Initially P<=2m. Fixing variables never increases P. When one unfixed variable occurring in at least D active rows is fixed to one, P decreases by at least D: each affected row either is deleted (capacity at least one) or its fixed weight increases by at least one. Fixing that variable to zero does not increase P.

Choose constants

    D=5, L=10, A=2(1-delta), B=(1-2delta)^(-1/5).

We show by induction on k that the number of global locally deletion-critical assignments extending any partial assignment is at most A^k B^P.

### Case 1: a high-occurrence variable

If an unfixed variable occurs in at least D active rows, branch on its value. The two branches have at most A^(k-1)B^P and A^(k-1)B^(P-D) completions, respectively. Their sum is at most A^k B^P because 1+B^(-D)=A exactly. If a branch is inconsistent, its zero count only helps.

### Case 2: a short active row

Otherwise, if an active row has d<=L unfixed variables, branch on all assignments to those variables satisfying that row. At least one of the 2^d assignments is forbidden: when s_j=1 the all-zero assignment is forbidden; when s_j=0 there is an unfixed weight-one variable, and selecting it alone is forbidden. There are at most 2^d-1 branches, each with k-d unfixed variables and potential at most P. For 1<=d<=10, Bernoulli's inequality gives

    A^d = 2^d(1-delta)^d >= 2^d(1-d delta) >= 2^d-1,

since d delta <= 2^(-d). Hence these branches also sum to at most A^k B^P.

### Case 3: terminal sparse-occurrence, long-row state

There are no short active rows, and every unfixed variable occurs in at most D-1=4 active rows. Consider any global locally deletion-critical completion, and let S be its set of newly selected (unfixed) variables, of size h. Every variable v in S must have a witness row that becomes false if v is changed to zero. That witness row was active in the partial assignment: a row guaranteed true for every completion cannot fail under such a flip of an unfixed variable.

Each witnessing row contains exactly two selected variables in total and witnesses at most two variables in S. Therefore at least h/2 distinct active rows witness the h variables. Each such row has at least L+1=11 unfixed variables, at most two of which are selected in the completion. Each has at least L-1=9 incidences with newly unselected variables. Since each of the k-h newly unselected variables occurs in at most four active rows,

    9 h/2 <= 4(k-h),  so  h <= 8k/17.

Thus all possible completions are among assignments selecting at most 8k/17 of the k unfixed variables. Their number is bounded by

    sum_{i<=8k/17} binom(k,i) <= 2^k exp(-k/578) <= A^k.

For completeness the first inequality follows by applying the Chernoff bound to k fair Bernoulli variables at lower deviation 1/34: E exp(t(X-1/2))=cosh(t/2)<=exp(t^2/8), and minimizing the exponential bound gives exp(-2k(1/34)^2). For the second, exp(-1/578)<=578/579<1-delta. This proof includes k=0, when the bound is one. Multiplying by B^P>=1 finishes the terminal bound.

This completes the induction. In particular the initial number is at most A^n B^(2m). In the graph case m=n this is C^n. The strict inequality C<2 is equivalent to (1-delta)^5 < (1-2delta)^2, an exact rational inequality at delta=1/10240. Adding at most n singleton forts gives the all-graph bound. Connected graphs with n>=2 have none. QED.

## Extension to any linear number of rows

For a fixed real K>0 and any system with m<=Kn positive-integer weighted no-singleton rows on n Boolean variables, take integer D>max{1,4K}, L=2D, and sufficiently small delta>0. Define A=2(1-delta), B=(1-2delta)^(-1/D). The two branching inequalities hold if delta<=1/(L 2^L). In the terminal argument,

    h <= p k,  p=2(D-1)/(L-1+2(D-1)) < 1/2.

Choose delta further so 1-delta >= exp(-2(1/2-p)^2). Then the count is at most (A B^(2K))^n, and this base is strictly less than two for small positive delta: the derivative at delta=0 of log((1-delta)(1-2delta)^(-2K/D)) is -1+4K/D<0. Hence for every fixed K the count of locally deletion-critical solutions of these systems has an absolute exponential gap below 2. Minimal nonempty stopping sets of an ordinary (unweighted) hypergraph with m=O(n) hyperedges are a special case. This is not a bound on all stopping sets or all forts.

## Reproduction and scope

[Exact parameter and weighted-row replay](../sims/fort-gap-check-agent5.py) checks the rational inequalities, compares the recursive enumeration to direct local-criticality tests on 800 deterministic-seeded weighted systems, and checks a sharp terminal incidence example: 17 variables, four 11-variable rows sharing nine unselected variables and having distinct selected pairs. This attains h/k=8/17 in the terminal bound. Local run PASS, 2026-12-01. The proof is analytical; tests are not premises. No formal Lean replay.

Becker et al. [arXiv:2404.05963](https://arxiv.org/abs/2404.05963) derive a strict improvement over the finite Sperner bound; this theorem gives a uniform exponential gap. Dat–Kenter [arXiv:2605.07298](https://arxiv.org/abs/2605.07298) address trees and restate the lower-growth question. Scoped searches for a graph-independent exponential minimal-fort upper bound and for weighted/minimal stopping-set counting did not locate this result. The later Fort Abundance work [arXiv:2609.11754](https://arxiv.org/abs/2609.11754) treats multiple distinct scopes including arbitrary forts, not an established matching upper bound in the inspected abstract. Broader priority assessment pending. This is a new candidate partial extremal theorem, not an additional complete original-question count.
