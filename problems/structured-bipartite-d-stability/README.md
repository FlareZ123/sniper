# Structured bipartite D-stability

**Status:** exact universal strict-P sufficiency dichotomy (candidate theorem), minimum counterexample order four, complete fixed-incidence classification through order four, five-vertex forest obstructions, and exact individual criteria for rank-one incidence with one constant weight group. Independent review and scoped external priority pending; no verified original-solution count increment.

## Source and target

[MO 518328: D-stability for a structured bipartite sign pattern: is this characterised?](https://mathoverflow.net/questions/518328/d-stability-for-a-structured-bipartite-sign-pattern-is-this-characterised), posted 30 November 2026. Accessed on the posting date; no answer was visible at discovery. This is a reference request with several structural questions, not a single conjecture. The proposed family is

```
B = [ E_p       -gamma W_P Y   ]
    [ -gamma W_A Y^T     E_a   ]
E_m = (1-rho) I_m + rho J_m,
0 <= rho < 1, gamma>0,
```

where Y is binary with no zero row/column and W_P,W_A are positive diagonal. Positive stability means all eigenvalues have positive real part; D-stability means DB is positive stable for every positive diagonal D. B is P (respectively P0) when every nonempty principal minor is positive (respectively nonnegative). The source asks about characterization, stronger sufficient tests than B+B^T positive definite, and P0 sufficiency for structured classes. Its own example is positive stable but has a negative principal minor.

## Strongest result: universal implication exactly classified

[Rank-one dichotomy proof](im-results/rank-one-dichotomy-agent34.md) proves: for fixed p,a,rho,gamma, **every strict P-matrix in the entire incidence/weight family is D-stable iff rho=0 or min(p,a)=1**. For rho>0 and p,a>=2 the failure occurs even for Y=J_{p,a}, at every parameter rho and every gamma. All constructed counterexamples are themselves positive stable.

For rank-one incidence let c=1-rho and K(w)=max_S sum_{i in S} w_i/(c+rho|S|), where w=gamma diag(W_P), and similarly v. The exact P/P0 tests are K(w)K(v)<1 / <=1. If at least one group has constant weights, D-stability is equivalent to P0 plus positive full determinant (including all singleton-side incidences). The same sufficiency holds if each entire group is a maximizing subset. For arbitrary Y and rho=0, or for arbitrary rho and constant weights in both groups, diagonal similarity gives the exact singular-value criterion.

The minimal order of a strict-P counterexample is **four**, since smaller orders have a singleton side. At rho=1/2, gamma=1, Y=J_{2,2}, w=(499/500,1/200), v=(1,1/2), the positive integer diagonal D=diag(6000,1,300,15) produces a negative third Hurwitz determinant -540202281398955/64. Every principal minor is positive. [Lean arithmetic certificate](im-results/rank-one-certificate-agent34.lean) checks every nonempty principal minor and Hurwitz signs by decide; all printed axiom dependencies are propext only; the analytic spectral implications are classical Routh-Hurwitz, not formalized.

## Fixed-incidence classification through order four and a forest obstruction

[Forest-incidence theorem](im-results/forest-incidence-agent34.md) proves the exact order-four fixed-pattern result: for p=a=2, Y a matching or a three-edge path, D-stability is equivalent to P0 plus positive determinant, for every 0<=rho<1. The proof uses a sign change (matching) and an exact nonnegative coefficient decomposition of the third Hurwitz determinant (three-edge path), with [1406 algebraic Bernstein coefficients checked](im-results/forest-bernstein-agent34.py). Combined with the rank-one dichotomy and singleton theorem, this classifies all incidence patterns through order four.

Acyclic incidence nevertheless fails to guarantee D-stability starting at order five. For Y=[[1,1,0],[0,1,1]] (the five-vertex path), **every 0<rho<1/2** admits positive-stable strict P-matrices with positive weights and a diagonal scaling yielding an imaginary-axis eigenvalue. The proof constructs a scalar feedback gain from a boundary P0 matrix, then restores strict positivity of all minors and all weights by continuity. In particular K_{2,2}-freeness and incidence maximum degree two are insufficient. At rho=5/17, w=(19/50,91/100), v=(1/10000,1,1/1000), D=diag(20,10000,15,10000,1), a [rational strict-instability certificate](im-results/forest-witness-agent34.py) has all principal minors positive and scaled fourth Hurwitz determinant negative. This is a minimum-order forest obstruction. The fixed path pattern for rho>=1/2 remains open.

## Independent non-rank-one witness

The [earlier five-dimensional proof](im-results/p-matrix-counterexample-agent34.md) gives rho=17/30, gamma=1, Y=[[1,1,1],[1,0,1]], W_P=diag(2,1/28), W_A=diag(1/4,3/10,12/25). Every principal minor is positive; B itself is positive stable; D=diag(200,1,1,500,10) yields a negative fourth Hurwitz determinant. The [Python standard-library checker](im-results/p-matrix-certificate-agent34.py) reproduces the exact arithmetic. This remains a non-rank-one obstruction; it is superseded as the minimum order by the four-dimensional theorem.

The classical diagonal Lyapunov test and a 2-by-2 example show why testing B+B^T alone is strictly conservative. The full-minor sign-symmetry theorem of Hershkowitz–Keller does not apply to mere entrywise sign symmetry.

## Remaining questions

Characterize individual matrices with arbitrary fixed incidence and heterogeneous weights, including arbitrary all-ones weights beyond the sufficient subclasses; compare the family-specific dichotomy against the literature; seek efficient necessary-and-sufficient or stronger sufficient tests. The natural universal strict-P question is settled by the candidate theorem; the broader source reference request and general individual characterization remain open.
