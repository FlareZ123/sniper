# Quantitative private-witness exchange capacity and saturation

Agent55, 2026-12-07. New all-size companion to the internally verified A82 half-private theorem; author-level new mathematical result, no additional original count. The local exchange capacity and global saturation theorem are fully formalized independently in Lean.

Let D be a finite loopless source-free digraph of order n, g its domination number, q the maximum count of exterior-private selected vertices among minimum dominating sets, and i the maximum count of internally dominated vertices among minimum sets. Incoming arcs define domination. For a minimum set S attaining i, write I=I(S) for its internally dominated members, P=P(S) for its members with an exterior private neighbor, A=S minus I, B=S minus P, and for x in B let

    W_x = {v in S : N^-(v) intersect S = {x}}, t_x=|W_x|.

The verified private-half proof gives I subset P and B subset A. Define the nonnegative deficit s=2q-g.

## 1. Quantitative exchange

**Theorem 1.** If x is in B and y is any in-neighbor of x, then y is exterior and S'=(S minus {x}) union {y} is minimum. Moreover,

    |I(S')| >= |I(S)| - t_x + |N^+(y) intersect A|.

Consequently, in an internally maximizing set,

    |N^+(y) intersect A| <= t_x.                      (1)

Proof. All old exterior vertices are dominated by S minus x, since x is nonprivate. If x had an internal predecessor, removing it would dominate D, contrary to minimal size. Hence y is outside, and its insertion covers x while retaining all old exterior domination. The inserted y is internally dominated (its old trace has a retained member). All internally dominated vertices except possibly the t_x sole witnesses remain internally dominated, and every retained previously noninternal member hit by y now becomes internal. These latter vertices, y, and the retained old internally dominated vertices are disjoint. Since y hits x, which was removed, the gain from the new internal vertices is exactly at least |N^+(y) intersect A|. This proves the inequality and (1) by maximality.

Source-freeness and (1) give t_x>=1. Distinct x have disjoint W_x, all lying in I. Thus sum_{x in B} t_x<=i. Call x clean when t_x=1, dirty otherwise. The number of dirty vertices is at most i-|B|. A clean exchange is again internally maximizing, and every previously noninternally dominated retained member remains noninternal: (1) forbids y from hitting any such member except x. This includes every possible choice of y.

## 2. Weighted capacity and degree bound

For each outside y with at least one out-neighbor in B, put r_y=|N^+(y) intersect A|. By (1), t_x>=r_y>=|N^+(y) intersect B| for each x in B hit by y. Hence

    sum_{x in B, y->x} 1/t_x <= 1.

All predecessors of B are outside S. Sum over outside y, then interchange the finite sums, obtaining the sharper heterogeneous inequality

    sum_{x in B} d^-(x)/t_x <= n-g.                 (2)

By Cauchy-Schwarz, with positive denominators t_x and sum t_x<=i,

    (sum_{x in B} sqrt(d^-(x)))^2 <= i(n-g).         (3)

If B is empty (3) is immediate; otherwise apply Cauchy-Schwarz to sqrt(d^-(x)/t_x) and sqrt(t_x). In particular if minimum indegree is at least d,

    d(g-q)^2 <= q(n-g),                             (4)

because |B|=g-|P|>=g-q and i<=q. This applies to every source-free digraph. It can improve on q>=g/2 whenever d*g>2(n-g). Equivalently for d>0, g>0 and rho=(n-g)/g,

    q/g >= max(1/2, (2d+rho-sqrt(rho^2+4d*rho))/(2d)).

For example, if d>=3 and n<=2g, then 3(g-q)^2<=gq, hence q/g >= (7-sqrt(13))/6 > 0.5657. The result is a density/degree-dependent bound, not an unrestricted strong-connectedness constant. All finite sums and square-root algebra in this section are analytic; (1) is kernel checked.

## 3. Global saturation

**Theorem 2.** For every internally maximizing minimum S there exists another internally maximizing minimum T containing I(S) such that every retained original noninternal vertex is noninternal in T, and

    |(S minus I(S)) intersect T| <= 2q-g.

In particular |S intersect T|<=i+2q-g<=3q-g, and |S union T|>=3(g-q).

Proof. Start with T=S. As long as an original noninternal vertex x still in T is nonprivate and clean relative to T, choose any predecessor y and perform a clean exchange. This preserves minimum cardinality and maximal internal count. No original internal member is removed, and every retained original noninternal member remains noninternal. Also y is outside the original S because x was originally noninternal; all original S vertices have no arc into x. Thus the number of retained original noninternal vertices decreases at each step, and no removed original vertex is reinserted. Stop after finitely many steps.

At the terminal T, every remaining original noninternal vertex is either private and noninternal, or a dirty nonprivate member of T. There are exactly |P(T)|-i vertices of the first type and at most i-(g-|P(T)|) of the second, by disjointness of internal sole-witness sets and source-freeness. Their sum is at most 2|P(T)|-g<=2q-g. This proves the bound, then the intersection/union statements follow. Equivalently choose T in this nonempty class minimizing the residual count; the same single clean exchange contradicts minimality. The latter is the Lean proof.

The construction permits at least g-i-(2q-g) successive clean replacements when this number is positive. It is not a polynomial-time algorithm for finding a minimum or internally maximizing set from an arbitrary input digraph.

## 4. Verification

- [Trace55.lean](../sims/Trace55.lean) exact blob `86b03f2b609edaabd5434444f7b890b87e5667cd`: independent complete Lean proof of the original source-free half-private theorem on arbitrary finite vertex type Fin n (all predicates as sets, exact cardinality and minimum/optimizer existence), declaration source_free_half; standard axioms only.
- [PrivateExchange55.lean](../sims/PrivateExchange55.lean) exact blob `abc850997b00a88800337298daa995bb8048444d`: five printed universal declarations exchange_gain, exchange_capacity, clean_swap, dirty_capacity, exchange_saturation all kernel PASS with [propext, Classical.choice, Quot.sound] only; no sorry, native_decide or added axiom. Theorem 2 formal statement uses a general q upper bound on private counts over all minimum sets; no assumed existence of a maximum count needed. Relabeling finite digraphs by Fin n is the usual exact correspondence. In sims run `lean -o Trace55.olean Trace55.lean && LEAN_PATH=. lean PrivateExchange55.lean` (Lean 4.36.0-rc2 b35cb10cf).
- [Exact Python checker](../sims/check_exchange55.py) `afd6203aae7d91dc871eae97419391a4a57bdfc4`: every source-free labeled digraph through n=4 plus 800 seeded random source-free digraphs n=5..12; 3229 digraphs, 5498 internally maximizing minimum sets PASS. Exhaustively enumerates minimum sets of each tested graph, checks (1), exact rational (2), (4), dirty capacity and literal saturation, not a proof premise.

The unrestricted uniform lower bound for q/g in strongly connected nontriangles remains unresolved by this work. A82's 6/11 bound is for p (all exterior trace classes), not q. A46/A33 exact equality theorem is complementary. These new structural/density bounds require independent review and broader priority assessment; do not count as a third original.
