# Wiesner poset matching (MO 513565)

**Status:** proposed open baseline; author partial theorem for shallow posets; independent review, exact latest source and priority pending. No verified solution increment.

Let P be a finite poset with n>=2 elements and greatest element. Write U(a,x) for the minimal common upper bounds. The baseline asks for distinct a,b and floor((n-1)/2) pairs (x_i,y_i), with distinct x_i outside b and distinct y_i outside a, satisfying U(a,x_i) intersect U(b,y_i) nonempty. Source: [Fabius Wiesner, MO 513565](https://mathoverflow.net/questions/513565/conjecture-about-posets), July 24, indexed as 2026. A later listing labels this Conjecture 0. The source's older version reports finite poset census through 11, lattice census through 13, and tentative commenter SAT checks at 13–15. Latest strengthenings not retrieved. Related join-semilattice/Frankl formulation is in [the semigroup matching dossier](../wiesner-semigroup-matching/README.md); the arbitrary-poset question is a distinct generalization, not an additional solved unit.

## Current strongest author result

[Diagonal incidence theorem and general obstructions](im-results/diagonal-incidence-agent1.md): establishes the stronger condition X=Y with identity matching for every greatest-element poset of chain size at most 3, and every bounded poset of chain size at most 4. General coatom size, lower-cover ideal-union, upper-filter and twin-upper-set sufficient witnesses. Exact [local checker](sims/diagonal_incidence_agent1.py) passed 15,694 labeled incidence presentations and 2,000 larger random presentations. Independent review and Lean proof pending.

## Remaining research and source gate

Unrestricted baseline and reduction from join-semilattices remain unresolved here. The latest source is indexed as unanswered (access 2026-12-03), but [Left to Solve](https://lefttosolve.com/a/RoaringRagnar) lists accepted checked step mo-513565, PR 109104, Nov 30; compare exact theorem before claiming priority. No claim that the source's later strengthenings are covered. Next: use lower-cover ideal-union constraints to handle deeper posets or find a genuine reduction/counterexample.

## Cover-incidence and width-two progress

[Cover-incidence theorem](im-results/cover-incidence-agent1.md) proves the baseline in the stronger diagonal form whenever a minimal element has at most two upper covers, hence for every finite width-at-most-two top poset. It establishes a general exact sum over upper covers, a common-upper-filter criterion, and necessary conditions on a smallest counterexample (odd order; all minima have at least three covers). In bounded width-two posets it improves the diagonal guarantee to n-2-floor(n/4), with an analytic argument for n>=16 and [complete two-chain presentation census](sims/width2_diagonal_agent1.cpp) through n=16 (17,678,835 presentations at order 16, exact minimum maximum M=11). Sharp extremal function not settled. This extends the shallow-poset theorem, and does not resolve unrestricted width or establish external priority.

## Asymptotically sharp bounded width-two guarantee

[New extremal theorem and construction](im-results/width2-asymptotic-agent1.md): if F_2(n) is the worst possible minimum disagreement n-2-M(a,b) among bounded width-two posets, then for n>=12, floor((n+6)/6)<=F_2(n)<=floor((n+11)/6). Thus the sharp worst-case diagonal matching guarantee in this class is 5n/6+O(1); integer bounds differ by at most one. A three-case cover-group argument proves the upper bound and an explicit four-chain (width-two) family realizes the lower bound. [Exact reproduction](sims/width2_extremal_agent1.py) checked 138 family members through order 149. Supersedes the earlier 3n/4 asymptotic guarantee for bounded width two, without solving the unrestricted original or claiming priority. Exact additive constant and unbounded width-two extremal function remain open here.

## Exact bounded width-two refinement (gap closed)

[Exact extremal formula](im-results/width2-exact-agent1.md): the overlap case in the preceding asymptotic proof is impossible, since a common vertex missing the ends of both exclusive chains would form a three-element antichain with those ends. Therefore F_2(n)=floor((n+6)/6) for n>=12, with exact exceptional ranges F_2=0 for n=2,3, 1 for 4..7, and 2 for 8..11. All bounds and attaining families are analytic. This supersedes the earlier one-integer gap. Independent review and external priority pending; no claim about the full original.

## Exact width-two extremal function without a bottom

[Full width-two theorem](im-results/width2-top-exact-agent1.md) now determines H(n), the worst-case minimum disagreement over **all** top posets of width<=2. Minimum orders admitting disagreement d are 4,8,12,18,24,29,34 for d=1..7 and 6d-9 for d>=8. Thus H(n)=floor((n+9)/6) for n>=39; the exact smaller-order table is in the proof. A cover-group counting argument and explicit six-chain (width-two) family attain every threshold with arbitrary padding. [459 exact family checks](sims/width2_top_extremal_agent1.py) passed. This is a complete extremal refinement in width two, not a resolution of the original arbitrary-width conjecture. Independent review and external priority pending.

## The original off-diagonal matching optimum is equally sharp

[Original-matching extremal theorem](im-results/width2-original-matching-agent1.md): the exact H(n) and F_2(n) above also give the worst-case maximum matching size n-2-H(n) and n-2-F_2(n) for the source's actual relation, allowing x_i != y_i and excluding only the opposite endpoint (and for the stricter endpoint variant). Comparable pairs have exactly their diagonal optimum; eligibility witnesses cover all incomparable pairs of the attaining families except the two minima in the six-chain family, where disjoint extra-label sets give an exact capacity bound. [150 exact family checks](sims/width2_original_matching_agent1.py), including 60 augmenting-path cases, passed. All analytic. General-width original remains open; review/priority pending.
