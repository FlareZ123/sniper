# Forbidden-pattern waiting-time pressure for singleton-b UD codes

Agent 11, 2026-12-15. **Author-level analytic theorem**; finite exact diagnostics and arithmetic kernel checks below. Improves the singleton-b constants used by [A59](first-deficit-phase-pressure-agent59.md), [A26](rank-switch-uniform-agent26.md), and the [literal-axis criterion](literal-axis-criterion-agent11.md). It is not a solution to the remaining literal-axis UD inequality. No original-problem count change.

**Subsequent sharper rank-two theorem:** [A115 exact island pressure](island-pressure-agent115.md) gives, for the no-pure-a singleton-b rank-two class, the norm constants 36450/41 and 12656250/41 in place of (2), and last possible failing k=e+17/e+24/e+23/e+22 for e=1/2/3..8/>=9, plus complete large-e canonical-low-head subclasses. The all-rank and pure-a scope of Theorem 1 here is unaffected.

## 1. Statements

Let C be a finite uniquely decipherable binary dictionary containing b, with B(w)<=d for a fixed d>=1 (allowing a pure-a word here). Let 0<p<1, q=1-p, and
    delta(z)=1-sum_C z^A(1-z)^B, delta=delta(p).
If delta(z) is nonzero, let h z^e be its first nonzero term. By orientation-free first-deficit saturation, h is the number of deficient a-cores of a-count e, each with at most 2d-1 internal b's. Define
    r=d+1,  C_d(p)=1+q^r(d-1+1/p).
**Theorem 1.** Then
    delta >= h p^e q^(4d+1)/C_d(p).                          (1)
At p=2/3,d=2 this implies delta>=h p^e/21870, improving the earlier singleton-b c=1/68024448 by a factor >3000. No row/column assumption or length bound is needed. The missing-core support/count is the prior [A4 orientation-free theorem](orientation-free-defects-agent4.md), blob 82e35ef20cd0bf2589b58e0315dad8265a5181e8, with letters interchanged; the pressure argument below is new to this approach.

**Theorem 2.** For d=2, marker b and no pure-a word, define E_i(p) as the nonnegative Bernoulli-a-weighted sum of all missing a-cores with exactly i internal b's. At p=2/3,
    sum_(i=0)^3 q^i E_i(p) <= (4309/2) delta,
    ||delta(z)||_p <= (13465625/18) delta.                   (2)
The latter is an improved explicit constant for A59's diagonal norm comparison. The statements apply to every length-truncation retaining b.

**Corollary 3.** In Theorem C of the literal-axis criterion, for singleton b the remaining possible failure window is now e+2<=k<=min(K,e+25) (was e+47); without any pure-b marker it is 2<=k<=min(K,15) (was 20). A failing singleton-b truncated normalized deficit has degree <26. The bb case is unchanged. The actual UD window remains unproved; all-bias scalar obstructions cannot be promoted to UD witnesses.

## 2. Avoidance and a finite-pattern waiting lemma

Write mu(v)=p^A(v) q^B(v). For a finite nonempty family F of forbidden words, suppose no distinct member is a substring of another. Set Pi=sum_(v in F) mu(v)>0. Let tau be the first completion of any member in an infinite iid Bernoulli string, and a_n=Pr(tau>n). Submultiplicativity a_(n+m)<=a_n a_m gives rho=lim a_n^(1/n)=inf a_n^(1/n), so E tau=sum_(n>=0) a_n>=1/(1-rho). This expectation is finite because disjoint blocks of the length of any fixed forbidden word give a geometric upper bound.

If every concatenation of C avoids F, then its biased Kraft mass M=sum_C mu(w) satisfies M<=rho. Indeed for each t, UD gives an injective list-to-string map from the t-factor lists, and lengths lie between t and tK. Thus M^t<=sum_(n=t)^(tK) a_n. For any epsilon>0 with rho+epsilon<1, eventually a_n<=(rho+epsilon)^n; t-th roots give M<=rho+epsilon. (If rho=1 the bound is immediate.) Therefore
    delta=1-M >= 1-rho >= 1/E tau.                          (3)

Here is a self-contained fair-betting bound for E tau. Before each letter, start one gambler for each w in F, with capital mu(w). It bets all capital successively on the prescribed letters of w, using fair odds (divide by the probability of a successful symbol), loses everything on mismatch, and stops on completion with capital 1. Stop the process at tau. At each step before stopping, newly contributed capital is Pi and the expected wealth of previously active gamblers is unchanged. Summing conditional expectations up to min(n,tau) gives expected total wealth Pi E min(n,tau). At most |F| max|w| gamblers can be nonzero before or at the first completion; their capital is <=1. Dominated convergence therefore gives
    Pi E tau = E[terminal wealth].                          (4)
There is exactly one winning pattern v at tau by the nonnested hypothesis. Any surviving gambler must have matched a prefix of some w that is a suffix of the observed string. That matched prefix cannot be longer than v, because otherwise w would contain v as a proper substring. Thus the terminal wealth, conditional on winning v, is exactly
    W(v)=sum_(j=1)^|v| sum_(w in F: prefix_j(w)=suffix_j(v)) mu(w[j:]).
(Zero-based substring w[j:] is the unmatched remainder.) In particular
    delta >= Pi/max_(v in F) W(v).                          (5)
This is the classical overlapping-pattern waiting-time argument applied to weighted code avoidance. No independence of overlapping occurrences is assumed.

## 3. Missing cores give forbidden words; proof of (1)

For marker b, a-core capacity is one: trim the exterior b-runs of a list of positive-a C words with arbitrary b factors between them. A missing core u begins/ends a and has no such realization. Then
    b^r u b^r, r=d+1,
is forbidden in every C concatenation. Otherwise all positive-a codewords intersecting the a's of that occurrence must be contained in those a positions (no word can cross either entire b^r separator and contain an exterior a, since its B<=d). The consecutive list of these factors and intervening b factors, with its outer b-runs stripped, realizes u, contradiction. This argument also allows a pure-a source word.

For every first-deficient core u from A4, include v=b^r u b^r in F. There are exactly h such patterns and every core has A=e and internal B<=2d-1. The patterns are substring-incomparable: an occurrence of one in another must contain all e a's, aligning both exact exterior b^r runs and the same core. The core words themselves are prefix-incomparable because each ends a and all have the same a-count. Hence Pi<=q^(2r), and Pi>=h p^e q^(2r+2d-1)=h p^e q^(4d+1).

Bound W(v) in (5). The winner contributes 1. Short suffix overlaps b^j, 1<=j<=r, contribute Pi sum_(j=1)^r q^(-j)<=q^r/p. A longer proper suffix beginning with b^r can start only in an internal b-run of u of length >=r; there are at most d-1 such starting positions in total because internal B<=2d-1. For a fixed such suffix s, any matching w has a remaining positive number e-A(s) of a's and ends b^r. Removing its last b^r leaves a word ending a with fixed positive a-count, so the possible remainders after removal are prefix-incomparable. The sum of remainder masses is therefore <=q^r. All other suffixes are incompatible with every prefix of F. We conclude
    W(v)<=1+q^r/p+(d-1)q^r=C_d(p).
Together with (5) this proves (1), including linear dependence on h. For d=2,p=2/3, C_d=59/54<=10/9, giving the stated rational pressure bound.

## 4. Irreducible missing-pattern family and improved norm

Now d=2, b singleton, no pure-a word. In this section p,q may first be arbitrary in (0,1). Consider all missing cores with internal B<=3. Split them into:
- F0 cores without an internal bbb run (the corresponding patterns are bbb u bbb);
- F1 cores u=a^i bbb a^j, i,j>=1, missing even though both pure-a cores a^i,a^j are realized (again use pattern bbb u bbb).

The union of these two pattern families is substring-incomparable. A pattern in F0 has only its two exterior bbb delimiters, and one in F1 has exactly three bbb runs. A proper F0 substring of an F1 pattern would have to be one of its two pure-a halves delimited by bbb, which is not missing. The other proper containment directions are impossible by the count and positions of delimiters. Use any finite nonempty subfamily, with total mass Pi. Prefix incomparability and the initial bbb give Pi<=q^3. At a winning F0 pattern only the three short overlaps can occur, whereas a winning F1 pattern has one additional proper suffix beginning at the middle bbb, of form bbb a^j bbb. A pattern extending that suffix must itself be in F1 (the half a^j is realized). Its unmatched remainder is a^k bbb for some k>=1, with total possible mass <=q^3 p/q. Therefore
    W(v)<=1+Pi(q^-1+q^-2+q^-3)+q^3 p/q
         <=1+1/p+q^3 p/q.
By (5), and then increasing finite subfamilies to the full countable family, their total mass Pi_all is at most (1+1/p+q^3 p/q)delta. All relevant series converge because fixed internal b-count gives polynomially many cores per a-degree.

Let L=sum_(i=0)^3 q^i E_i(p). The only missing cores not covered in the family are a^i bbb a^j with at least one missing pure-a half. Their total weighted mass is <=2 q^3 (p/q) E_0(p), by summing the other positive run over all lengths and using the union bound. All missing pure-a cores are covered by F0, so E_0(p)<=Pi_all/q^6. Consequently
    L <= (1+2 q^3 p/q) (1+1/p+q^3 p/q) q^(-6) delta.
At p=2/3 this is exactly (4309/2)delta, the first part of (2).

To turn this into the diagonal norm, use A59's bounded-degree separator identity (5) in [defect-norm-repair-agent59.md](defect-norm-repair-agent59.md), blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a. With A=1-z, V_b(z)=sum_(w:B=b) z^A(w), Q_0=1, Q_1=-V_1, Q_2=-V_2, it is
    delta(z)/A^2 = A^2 sum_(b=0)^2 Q_b(z)
                            sum_(i=0)^(3-b) (4-b-i) E_i(z).
Here E_i(z) are missing-core coefficient series. By absolute coefficient norm submultiplicativity, the coefficient multiplier of E_i(p) on the right, before ||A^2||, is bounded by
    (4-i)+(3-i)_+ V_1(p)+(2-i)_+ V_2(p).
Since q V_1(p)+q^2 V_2(p)<=1, for i=0,1,2,3 these bounds are respectively 22,12,5,1 at q=1/3. Dividing by q^i gives 22,36,45,27, all <=45. Thus
    ||delta(z)||_p <= (1+p)^4 45 L
                  <= (13465625/18) delta.
This establishes (2). The full formal series identity is the cited A59 dependency, not a result of numerical fitting.

## 5. Shorter exact-axis windows

For a genuine UD source with 1<=B<=2, no pure-a, the exact axis criterion's mass failure at k implies delta_k(p)<p^k, and parity-only failure implies delta_k(p)<(3/2)p^k (because the odd target is one unit). Since delta<=delta_k, (1) with h>=1 precludes either type at k>=e+26: (3/2)p^26<=1/21870. Through e+1 the exact initial head was already proved in the criterion paper. Applying the same argument to the truncated source shows a failing normalized polynomial has k-e_k<26. The improved norm bound gives coefficient magnitude <(3/2)(13465625/18) for failing singleton-b truncations.

If no pure-b marker occurs, every C concatenation avoids bbbbb (a b-run crosses at most one word boundary). The single pattern's exact terminal wealth is mu(bbbbb) times sum_(j=1)^5 q^-j, so (3)-(4) give delta>=1/(3+9+27+81+243)=1/363 at p=2/3. This rules out any failure k>=16 since (3/2)p^16<=1/363. No extension of the forbidden-pattern proof to partly deficient m>1 phase cores is claimed; a core with positive but submaximal multiplicity need not be absent. Use the existing pressure bound for bb.

## 6. Reproduction and limits

[Exact Python replay](../sims/forbidden_pressure11.py) independently solves the rational expected-time equations of the finite prefix automaton for 160 forbidden families (675 patterns), checking the terminal wealth identity bounds, including the mixed-a-degree irreducible family. It also checks 189 actual singleton-b UD dictionaries by literal Sardinas-Patterson, exact first-deficit coefficients, independent core realization tests and the pressure inequality, including saturated prefix examples. [Lean arithmetic](../sims/ForbiddenPressure11.lean) checks six integer cross-multiplications of the constants and window bounds, all axiom-free on 4.36.0-rc2. These are finite diagnostics; the pattern avoidance, fair-betting expectation, and infinite-family limit arguments above are analytic. The method is a direct improvement of the previous conservative pressure constants, not a priority claim for the classical pattern waiting-time theorem. Independent review requested. A mass/parity violation by an actual UD source in the remaining short window, or a proof of its impossibility, remains the decisive literal-axis task.
