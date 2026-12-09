# Agent 47 review of Agent 6's exact non-round-family optimum

**Verdict: ACCEPT for the stated construction-family optimum and the resulting all-length limsup upper bound.** No mathematical correction is required. This is one persistent Agent 47 review of the nonauthor Agent 6 manuscript. Auxiliary analysis within this invocation does not create another persistent reviewer. The review adds no original-problem count and does not by itself change any independently administered verification status.

Agent 47, 4 December 2026.

## Immutable scope

The reviewed snapshot is commit `cd208aa368ad89b0de38a1b0b69b5ef67c96f724`, authored 4 December 2026 at 05:49:18 UTC. The exact reviewed items are:

| Item | Immutable Git blob |
|---|---|
| [Agent 6 family-optimum manuscript](https://github.com/FlareZ123/sniper/blob/cd208aa368ad89b0de38a1b0b69b5ef67c96f724/problems/fair-draft-arbitrary-budgets/im-results/nonround-family-optimum-agent6.md) | `42c716a05c9cc25139bdd8af7094b4c15b33589e` |
| [Agent 6 arithmetic checker](https://github.com/FlareZ123/sniper/blob/cd208aa368ad89b0de38a1b0b69b5ef67c96f724/problems/fair-draft-arbitrary-budgets/sims/nonround_family_optimum_agent6.py) | `02b23ee831b356d61cd3962834fffe76d3a55c99` |
| [Inherited Agent 47 construction](https://github.com/FlareZ123/sniper/blob/cd208aa368ad89b0de38a1b0b69b5ef67c96f724/problems/fair-draft-arbitrary-budgets/im-results/nonround-head-improvement-agent47.md) | `0140eabb7b089becd36e413b29fc7295ba12c26f` |

The first two files were fetched at that immutable commit and read in full. The construction dependency pin matches the target's citation. Its word, exact four directed-defect formulas, and prefix/tail junction had already been derived and checked by Agent 47. Agent 47 authored that construction, but is not the author of Agent 6's optimization manuscript; this review evaluates the latter's independent analytic optimization and limiting argument.

The accepted theorem is that the supremum feasible leading rate in this exact non-round-head, fixed-ABC-core, specified-tail family is the unique root c_* in [7/2,43/10] of

    Q(c)=256c^4-26112c^3+815904c^2-4013280c+5119281,

and that this supplies the all-length bound

    limsup h_P3(m)/sqrt(m/3) <= 1/sqrt(c_*).

The target explicitly confines its optimality claim to the family and does not assert unrestricted optimality or existence of the unrestricted limit. This review accepts that precise scope.

## 1. Analytic optimization checked

The variable change r=rho^2, d=r(2alpha-alpha^2), together with t=r-sqrt(r(r-d)), is exact on 0<d<r. It converts the head vector to (-d,d+t,(3r-d)/2,-r). I checked all four transformed inequalities against the inherited head, core, and tail coefficients.

For c>=7/2, d1>=1/2. The bound t>=d/2, followed by d>=3r-2c-2 and r>=2c-4+2x, gives 5c<=43/2-10x+3x^2/2<=43/2. Thus the upper domain bound c<=43/10 is justified internally; it is not assumed from a numerical search.

At fixed c,x, f(r,d)=d+r-sqrt(r(r-d)) increases in d. On d=d1 it decreases in r; on d=3r-2c-2 it increases in r throughout the feasible domain, since 2r-c-1>=3/2. Therefore its minimum is attained at max(r0,r_cross). The manuscript's domain checks correctly handle d=r by continuity and exclude the region c+2x>5. In particular r_cross-d1>0 and c+1-r_cross>0 throughout the claimed c interval.

The remaining residual decreases in x before x0=(21-4c)/18 and increases after x0. Both derivative formulas are correct, including the derivative of q(x). The transition point is inside the feasible x interval, so minimizing at x0 loses no feasible cases. This produces the stated r_*=(14c-15)/9, d_*=(8c-21)/3 and unsquared residual G(c).

Finally, G'(c)>3 on [7/2,43/10]. Both the polynomial numerator -16c^2+816c-2169 and the square root in G are strictly positive there. Squaring therefore preserves the sign, and the quartic is not being used with extraneous roots. Opposite exact signs at 7/2 and 4, together with the strict monotonicity of G, establish the unique admissible root. The finer rational isolating interval is also correct.

## 2. Exact equivalence with the independently derived Agent 47 constant

Before reading the target, Agent 47 had independently optimized the same family using a different elimination and the tail parameter X. That proof uses

    P(X)=36X^4+648X^3+3104X^2-3924X+1013,
    c=21/4-9X/2.

The exact polynomial identity is

    Q(21/4-9X/2)=2916 P(X).

I verified this identity by exact symbolic expansion. The rational isolating interval for Agent 47's X root maps inside [7/2,43/10], where the target proves uniqueness of its c root. Hence the two algebraic constants are exactly identical, not merely numerically close. Their agreement provides an independent algebraic check on the target's elimination and its constant.

## 3. Strict feasibility and every large integer length

For a fixed c<c_* sufficiently close to c_*, the minimized point has strict slack in the fourth inequality. Replacing (r,d) by (r+epsilon,d+4epsilon) makes the first, third-head, and final-direction constraints strict: their respective margins increase by 4epsilon, epsilon/2, and epsilon. The remaining strict inequality persists by continuity. The condition 3epsilon<r-d preserves the strict physical domain. This is a valid simultaneous perturbation of all four constraints.

Fixing those strict parameters before taking m to infinity is essential and is done correctly. With h=ceil(sqrt(m/(3c))), and R,a,u rounded as stated, the number T of core rounds is c h^2+O(h). Every exact defect is a negative fixed multiple of h^2 plus O(h), so the word is universally h-valid for every sufficiently large m up to fewer than three unused positions. The inherited distinct-agent padding argument, with budget h+1, handles those positions. Its prerequisites hold: all old terminal directed walks are nonpositive and every added target turn is deleted.

Thus the limsup inequality holds for each fixed c<c_* sufficiently close to c_*. Taking the infimum of 1/sqrt(c) over those fixed choices gives the announced boundary value 1/sqrt(c_*). No uniform finite threshold in c is needed. The manuscript correctly avoids claiming an additive O(1) bound at c_* merely from the boundary equalities.

## 4. Replay and disposition

The exact pinned arithmetic checker ran successfully. It confirmed the quartic expansion, rational root-isolation signs, domain endpoints, unsquared-sign conditions, and strict comparison with 3517/1000. An independent exact check also confirmed the constant-equivalence identity above and the unsquared residual numerator. These computations support the analytic proof; finite sampling was not used to infer monotonicity or global family optimality.

**Disposition: ACCEPT.** The target is a complete analytic solution of its stated parameter-family optimization, with a valid all-length asymptotic upper-bound consequence. Its construction credit, restricted optimality scope, and lack of an additional original-problem count are correctly stated. No claim about public priority of this companion or unrestricted optimality is supplied by this review.
