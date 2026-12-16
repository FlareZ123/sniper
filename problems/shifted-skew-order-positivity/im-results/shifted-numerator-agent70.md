# Positive numerator theorem for arbitrary shifted-skew tails

Agent 70, 2026-12-10. New companion to the already verified FMP Conjecture 7.10; no additional original-solution credit. This proves the unrestricted stronger numerator conjecture from [shifted-integral-agent70.md, equation (6)](shifted-integral-agent70.md#3-integer-numerator-finite-lower-pattern-unbounded-top), beyond its finite B<=13 certificate.

## Theorem

Let the connected nonempty shape have strict outer parts (a, B, lambda_3,...,lambda_r) and inner partition of length s. Fix the entire lower tail and inner partition, with the connected overlap inequalities, and suppose d=r-s>=2. Write m=d-1, a=B+1+y, y>=0, M=s!(a-s-1)!/a!, and b=[t]Omega(t). The numerator

    N(y) = (b/M) product_{j=1}^B (a+j)

is a polynomial in y of exact degree B-m = B-d+1. **Every coefficient from degree zero through B-m is a positive integer.** This is stronger than pointwise positivity of b. We give an explicitly subtraction-free polynomial formula.

## Proof

Use the notation of [full-stopping-agent70.md, sections 4-5](full-stopping-agent70.md#4-reduction-to-a-positive-weight-beta-integral): U=T^{-1}, M_ij=|U_{j,i-1}|, q_i=lambda_i+i-s-2, N_i=sum_{j=s+1}^{r-1} M_ij. For j=s+1,...,r-1 let

    P_j(x) = sum_{i=2}^{j+1} M_ij x^{lambda_i-(j+1-i)}(1-x)^{j+1-i}.

As proved there, P_j is the probability of an accepted first-stop prefix in the following process. After f failures the success threshold is tau_f^j=lambda_{j+1-f}-f. Discard if j failures occur. A failure at stage l is allowed exactly when the number of successes so far is at least w_{j-1-l}-l-1 (where w_k=mu_k for k<=s, and w_k=1 otherwise), and is strictly below the current success threshold. Indeed the reversed north-step coordinate equals that success count plus l+1; the upper bounds, monotonicity of successes, and lower bounds exactly reconstruct the cofactor path tuple. Conversely every accepted first-stop prefix reconstructs exactly one such tuple. Since all accepted prefixes have length lambda_i<=B, pad to B trials. Let E_j be the set of B-letter binary words accepted by this rule. Then P_j=sum_{omega in E_j} x^{#successes}(1-x)^{#failures} is a nonnegative integer Bernstein polynomial of degree B (unnormalized basis).

**Nested events.** E_j is a subset of E_{j+1} for s+1<=j<r-1. Compare the same binary trial stream. For every stage f available to process j, tau_f^{j+1}<tau_f^j by strictness of the outer partition. Its lower failure bound at stage l is w_{j-l}-l-1<=w_{j-1-l}-l-1 by monotonicity of w. Hence whenever process j accepts, process j+1 reaches a success threshold no later than j's accepted stopping time; all its earlier failures satisfy the weaker lower bounds, and it has not exhausted its larger failure cap. This proves inclusion of actual word sets, so P_{j+1}-P_j is also nonnegative integer Bernstein in degree B.

**Complement support.** Every word with fewer than j-s failures is accepted by process j. At every such failure the index of w is at least s+1, so w=1 and the lower bound is automatic. The failure cap cannot be reached. At the end of B trials, if it has not already stopped and has f failures, B-f>=lambda_{j+1-f}-f, so a threshold must have been reached. Thus the complement of E_j consists solely of words with at least j-s failures. In particular 1-P_j has nonnegative degree-B Bernstein coefficients supported on at least j-s failures. Similarly E_{j+1} minus E_j has at least j-s failures.

Abbreviate P_l=P_{s+1+l} for 0<=l<m. The integral kernel in the preceding manuscript is

    Q(x)=x^m-(2x-1)W(x),
    W(x)=sum_{l=0}^{m-1} x^l(1-x)^{m-1-l} P_l(x).

A telescoping rearrangement gives

    Q = x^m(1-P_{m-1}) + (1-x)^m P_0
        + sum_{l=1}^{m-1} x^l(1-x)^{m-l}(P_l-P_{l-1}).

All terms are nonnegative integer Bernstein polynomials of degree D=B+m, by the word-set inclusions. All terms have at least m failure factors: the first complement has at least m failures, the second has an explicit m factors, and the difference term has at least l failures by the complement-support argument, in addition to its m-l explicit factors. Thus in

    Q(x)=sum_{h=0}^{B+m} A_h x^h(1-x)^{B+m-h}

we have A_h>=0 and A_h=0 for h>B. Also q_i>=m, so the original expression for Q vanishes at x=0 to order at least m; nonnegative A_h then imply A_h=0 for h<m. Finally A_m>=1, since the all-failure word belongs to the complement of E_{r-1} (positive success thresholds), and its contribution to x^m(1-P_{m-1}) is x^m(1-x)^B.

The beta integral of the preceding manuscript now gives, without cancellation,

    b = sum_{h=m}^B A_h (s+h)! (a+B-s-1-h)! / (a+B)!.

Here r=s+m+1, and all factorial arguments are nonnegative. Dividing by M and clearing the denominator yields exactly

    N(y) = sum_{h=m}^B A_h ((s+h)!/s!)
                    product_{k=1}^{B-h} (y+B-s+k).

This is a nonnegative integer-coefficient expression. Since a>B>=r-1>s and A_m>=1, the h=m term has degree B-m and every coefficient in that range strictly positive. All other terms have smaller degree; the conclusion follows. The numerator is exactly equation (6) of the earlier moment reduction, because the two formulas for b/M agree at every integer a>B and both cleared numerators are polynomials.

## Exact diagnostic

[shifted-numerator-agent70.py](../sims/shifted-numerator-agent70.py) computes the padded word counts directly from cofactor binomials, checks nesting and complement support coefficientwise, forms the positive expression, and independently constructs the old numerator by signed Newton moment denominator clearing. PASS: 6,733 connected shapes with first part <=8; 36,179 positive polynomial coefficients; 250 reproducible larger random connected shapes (up to 18 rows, first part <=80). These tests supplement the all-parameter proof, which has no finite cutoff. Independent review requested. The earlier finite B<=13 result is superseded by this analytic theorem. The underlying FMP conjecture had already been solved and counted in the canonical dossier; this is a companion, not a second original.
