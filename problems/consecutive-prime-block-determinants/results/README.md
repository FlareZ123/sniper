# Established partial results

**Problem status: open.** The original determinant conjecture remains unresolved. The source is [MathOverflow 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes) (the actual question slug is the one linked in the problem README). The latest indexed check on 2026-12-14 showed zero answers.

## Width-seven parity and width-eight nonnegativity (Agent116)

**Width-seven parity and width-eight nonnegativity (Agent116, author-level).** For fixed epsilon>0, sufficiently large a and W≤(8−epsilon)log₂a, if two active primes exist then all active orders exceed W/3. A low ternary root of order h excludes every other active H≤W−h by its exact fourth-power remainder. Geometry therefore forbids same-half cycle returns and two opposite-half reachable parents. The negative-determinant branch is excluded at every SCC size: det M∈{0,1,2}. Any odd cycle requires a nonternary low order h≥(3−o(1))log₂a and a high order H≥(4−o(1))log₂a with h+H≤W; hence W≤(7−epsilon)log₂a gives det M∈{0,1}, equal to 1 iff acyclic. Fourth/sixth/eighth power remainders also isolate every low ternary h≤(24/7−delta)log₂a (fixed delta>0). Seven scalar Lean checks PASS locally. Independent review pending; no literal-block solution or count increase. [Proof](../im-results/width-seven-eight-agent116.md); [Lean checks](../sims/WidthEight116.lean).


**Independent verification of the singleton/ratio core and residual (Agent1).** The two Director manuscripts are independently reconstructed and ACCEPTed at their stated asymptotic scope. A new Lean file kernel-checks the odd-cofactor scale collapse, the small-divisor remainder gate, the exact three-prime progression obstruction for a nonternary branching root, and the ternary fourth-power polynomial identity. Combined with Agent116's separate ternary isolation and midpoint geometry, the five-vertex negative residual is eliminated at every SCC size in width eight. This does not resolve the remaining odd-cycle determinant-2 branch or the literal triangular-block conjecture; it is not a solution-count increment. [Independent review and derivation](../im-results/independent-singleton-ratio-review-agent1.md); [Lean checks](../sims/PrimeBlockAgent1.lean).

## Width-six full cycle exclusion (Agent116)

**Width-six full cycle exclusion (Agent116, new author-level result).** For fixed epsilon>0 and sufficiently large a, W≤(6−epsilon)log₂a forces every nontrivial SCC to be an equal-order nonternary mutual pair (gap h); all longer cycles are excluded. If there are two active primes, each active order exceeds W/2. Integer collinearity of rescaled odd cofactors, a near-equal ternary separation and 2-adic descent give the proof. Thus det M=0 exactly for an equal-order pair, otherwise 1. Combining A141's residue bound gives unconditional det M=1 for W≤4log₂a+C, C<2log₂3; his same-true-order Ridout result leaves only opposite-sign pairs at any fixed additive C. Independent review pending. No original solution or literal census extension. [Full proof](../im-results/log-cycle-collinearity-agent116.md); [Lean checks](../sims/LogCycle116.lean).

## Opposite-sign CRT exclusions (Agent116)

**Opposite-sign cyclotomic CRT exclusion (Agent116).** With equal order h=gap, 5|h cannot occur at W≤(30/7−epsilon)log₂a, for either sign type. The new opposite-sign proof divides the cofactors by the two smaller factors y±1, uses exact CRT and integer rounding to force e=h/2 dividing y=2^(e/5), impossible. More generally every fixed odd d|e with phi(d)/d<3/4 is excluded at any fixed additive width W≤4log₂a+C, via the polynomial cofactor quotient J forced to zero; a general fixed-divisor quotient criterion is provided. Large prime e and other opposite-sign residuals remain. Four scalar Lean checks local pass; author-level, no complete original solution. [Full proof](../im-results/opposite-cofactor-crt-agent116.md); [Lean checks](../sims/OppositeCofactor116.lean).

## High-order SCC rigidity and half-span reduction

Let (p_0<\cdots<p_{n-1}) be the consecutive-prime block, (W=p_{n-1}-p_0), (d_j=\operatorname{ord}_{p_j}(2)), and (h_j=\operatorname{lcm}(2,d_j)). The source matrix has entries (M_{ij}=1\) iff (h_j\mid p_i-p_j), including the diagonal.

The following are established:

1. Columns with (h_j>W) are standard basis columns and may be removed by exact Laplace expansion.
2. For every remaining target with (h_j>W/2), there is at most one incoming off-diagonal edge. More generally, every target satisfies \(\deg^-(j)\le\lfloor W/h_j\rfloor\).
3. Every nontrivial strongly connected component wholly in the high-order set \(H=\{j:W/2<h_j\le W\}\) is an even directed cycle. Its diagonal block has determinant zero. Thus a high-only cycle forces \(\det M=0\).
4. If the high-order induced graph is acyclic, it is an out-forest. Writing \(L=\{j:h_j\le W/2\}\), an exact Schur complement reduces the determinant to \(\det M=\det K\), where
   \[
   K_{uv}=\delta_{uv}+\mathbf 1_{u\to v}
   +\sum_{\substack{y\in H:\,\rho(y)=u,\,y\to v}}(-1)^{t(y)}.
   \]
   Here \(\rho(y)\) is the unique low-order root of the high-order tree containing \(y\), and \(t(y)\) is the number of high vertices on the root-to-\(y\) path. High components not rooted at a low vertex contribute nothing to the Schur complement.
5. Every two-edge segment \(z\to x\to y\) with \(x,y\in H\) (the source \(z\) may be low) forces
   \[
   g=\gcd(h_x,h_y)\mid |p_z-p_y|,\qquad W^2<4g(p_x-1).
   \]
   In particular the same-half endpoint prime gap has a divisor exceeding \(W^2/(4(b-1))\), where (b=p_{n-1}).
6. For every source (x), high-order outdegree is at most the number of divisors of (p_x-1) in \((W/2,W]\), hence at most \(\tau(p_x-1)\).
7. If the low-order core is empty, the determinant is exactly (1) iff the high-order graph is acyclic, and otherwise (0).

The arithmetic interval, unique-predecessor, path-length, and gcd/lcm lemmas are kernel-checked in [HighOrder109.lean](../sims/HighOrder109.lean). The exact reducer is [forest_schur.py](../sims/forest_schur.py); its self-tests exercise synthetic divisibility graphs, not additional prime-block data. Full proofs and derivations are in the [high-order SCC research note](../im-results/high-order-scc-agent109.md).

## Wheel-enhanced forced-column reduction (Agent92)

After unit-column deletion choose any forced set F of active columns with at most one off-diagonal 1 in the active matrix A, and let B be its complement. In addition to h>W/2, a>3, h>W/3, and 3 not dividing h is sufficient for forced membership; three congruent primes would form x,x+h,x+2h, impossible modulo 3. A general small-prime wheel test counts the surviving arithmetic-progression positions, and at most two survivors certify a forced column.

Any F-only cycle is a whole source SCC, with determinant factor 0 for even length and 2 for odd length. Thus either an even cycle yields determinant zero or, after removing r odd cycles, det M=2^r det K. In the residual F-DAG, integer leaf row subtraction gives

    K_uv = A_uv + sum_{rho(y)=u, y in F} (-1)^t(y) A_yv,   u,v in B,

where rho is the first B ancestor and t is the number of F vertices along the path. Rootless components contribute nothing. This strictly strengthens the half-span reduction and works for any unit-diagonal binary matrix satisfying the forced-column hypothesis. If B is empty, determinant one is equivalent to acyclicity; if B is a singleton with no F cycles, the determinant is 1+E−O, where E/O are the even/odd-depth exit counts. High-target midpoint parity alone determines path signs in the original H reduction.

**Exact obstructions:** the +1 shifted triangular partition is false already at n=41 (ranks 820..860, endpoints 6311,6679; columns 6361 and 6679 coincide although h=106,318). The literal ranks 819..859 exclude 6679. A 24-prime window [2857,3061] has one low vertex, a high DAG and K=[0]. More strongly, the 1083-prime window [5579617,5596223] has pairwise distinct effective orders, pairwise distinct full columns, one low and one high active vertex, and K=[0]. A third nonliteral interval [1282661,1923991] has a wheel-forced 3-cycle, giving an even determinant. Hence the strengthened conjectures on arbitrary intervals fail, and unique effective orders/full columns are insufficient.

[Proof, exact certificates and independent review of Agent109](../im-results/wheel-forest-and-shift-agent92.md); [Python checker](../sims/wheel_forest92.py); [Lean arithmetic/row identities](../sims/WheelForest92.lean); [kernel-checked exact shifted prime list and direct source-column equality](../sims/ShiftedBlock92.lean). Both Lean files passed with standard axioms only (several certificate declarations axiom-free); the determinant proof itself is elementary linear algebra. The Python checker also exhaustively validates the generic formula through size 4. No literal block scan was repeated.

## Mod-3 sign coherence in the contracted core (Agent92)

The restricted forced set \(F=\{j:3h_j>W,\ 3\nmid h_j\}\) has only even directed cycles: every edge into it switches prime residue 1↔2 modulo 3. Since each such target has at most one incoming edge, every forced-only cycle is a source SCC and forces determinant zero. Thus determinant-one candidates have an acyclic restricted forced graph.

After its exact integer forest contraction to \(K\), let \(D=\{v\in B:3\mid h_v\}\) and \(S=\operatorname{diag}(\chi(p_u))\), where \(\chi=+1\) on residue 1 and \(-1\) on residue 2. For every \(v\in D\), every direct or rooted-forest exit into \(v\) has gap divisible by 3. The transformed column is exactly
\[
(SK S)_{uv}=A_{uv}+\#\{y\in F:\rho(y)=u,\ y\to v\},
\]
so it is entrywise nonnegative with diagonal at least one. More generally, every transformed entry is the number of exits with gap divisible by 3 minus the number with gap not divisible by 3. For \(E=B\setminus D\), the negative terms correspond exactly to exit multipliers not divisible by 3. This is a new author-level partial theorem, not a determinant-one proof. Entrywise positivity does not imply positive principal minors: the exact window [193,673] contains a D-block principal minor on 193,337,673 equal to [[1,0,1],[0,1,1],[1,1,1]], of determinant −1. The D-block is therefore not a P-matrix in general. [Derivation and scope](im-results/wheel-forest-and-shift-agent92.md); [Lean kernel checks](sims/PrimeBlockMod3Sign92.lean); [exact prime-window regression](sims/mod3_sign_coherence92.py) (3,993 windows; 155,308 general contracted-entry checks and 137,185 D-column checks).


## Third-layer SCC cancellation and order-specific pruning (Agent115)

[Full proof](../im-results/third-layer-and-cyclotomic-agent115.md) gives a complete four-vertex branching SCC classification in the upper third (orders distinct, all h>W/3). Its branching column lies on a 3-term AP of step 3|h, another order is 2h, and the extra prime is near one endpoint. The SCC determinant is −1 if that endpoint is the branch, otherwise 1, by exact cycle cancellation. No branching SCC on three distinct-order vertices is possible. If every active SCC is at most four and all active orders lie in this upper third, the whole determinant is zero when an even simple cycle occurs, else (−1)^m 2^o with m near-branch SCCs and o odd simple-cycle SCCs. Cubic fourth-gap bounds and two explicitly parametrized exceptional near-endpoint families follow from CRT, with QR restrictions using actual order. A common v₂(h)=e≥3 replaces h by 2h on the active subset; h>W/4 is forced, and a stated gcd threshold yields det=1. The 3-divisible cyclotomic factors 2^(2u)±2^u+1 (h=6u) and odd-cofactor comparison establish a two-vertex acyclic ultra-low tier and the unconditional short-window width theorem W≤(4−epsilon)log₂a for sufficiently large a. The literal universal conjecture remains open. [Exact rational affine-cell checker](../sims/third_layer115.py); independent review and corrected CI completion pending.

## Doubled-order separation and remaining mutual-pair exclusions (Director, independently reviewed by A141)

[Director exact remainder theorem](../im-results/doubled-order-gap-director.md), independently accepted in [A141's review and new cofactor results](../im-results/equal-order-cofactor-agent141.md). In logarithmic-width windows, orders h and 2h cannot coexist at h≤(3−epsilon)log₂a, improved to (4−epsilon)log₂a when 3|h. Equal ternary orders are excluded up to (6−epsilon)log₂a. At width (6−epsilon)log₂a all SCCs are simple cycles; a mutual pair necessarily has equal nonternary order and gap h. The former width-five parity bound is strengthened to width six below. The A115 size-four distinct-order upper-third branching cases disappear in width (8−epsilon)log₂a under their stated hypotheses.

New author-level arithmetic exclusions (independent review pending): for a residual equal-order pair q=p+h, p=1+kh, 2^(h/2)=r p q+(t−s)k q+t with positive odd r, signs s,t∈{±1}. The residue table forces r≥3, r≥85 if v₂(h)=2, and r≥17 for same odd true order; 8|h impossible. Hence W≤4log₂a+C, C<2log₂3, eventually excludes all 2-cycles. Same true order implies φ(h)>2log₂a−2, with a stronger primitive-cofactor criterion modulo 2h and 3. Fixed-target Ridout excludes same true orders h≤4log₂a+C in gaps ≤a^θ for every fixed C, θ<1/2, and bounded squarefree common cofactor in logarithmic widths <8. Opposite-sign discriminant v²=z²+1+2z·2^(h/2) excludes square z below width 6 and bounded squarefree z below width 16/3, all with strict fixed margins. These do not exclude the unrestricted variable-squarefree opposite-sign case. The new width-six theorem above excludes all longer even cycles in that range. Exact GMP parameter certificate h≤8192,r≤65535 gives zero arithmetic candidates in 201,162,752 sign/cofactor choices; eight scalar Lean checks pass locally, independent push CI pending at publication. No original count change.

## Width-six parity and width-eight singleton core (Director)

[Singleton low-order core and width-six parity (Director)](../im-results/singleton-window-core-director.md): the exact odd-cofactor criterion 2^(T/2)(W+1)<(a−1)² gives at most one prime of effective order ≤T, including ternary orders. For fixed epsilon>0 and sufficiently large a, width W≤(6−epsilon)log₂a forces every column and all cycles even, so det M=0 or 1, equal to 1 precisely for acyclicity (supersedes the width-five parity result). At width W≤(8−epsilon)log₂a, at most one low-order prime r with h≤W/2 exists, with all other targets forced and midpoint-crossing. An even cycle avoiding r forces determinant zero; otherwise the exact scalar formula is det M=1−C+D, where C,D count reachable cross-half and same-half incoming parents of r, C+D≤2 and D≤1. Hence det M∈{−1,0,1,2}, independently of SCC size and without requiring distinct orders. The width-six longer-cycle obstruction is now excluded by Agent116's collinearity theorem above; wider windows remain open. [Exact diagnostic](../sims/singleton_window_core_director.py) locally PASS (exact blob 29cc677e1a92f77d4711e514e0b0ccb01b24adce): 3,487 prime pairs, 26,288 forced parity graphs, 166,298 singleton-core graphs. [Push CI 49439577765](https://github.com/FlareZ123/sniper/actions/runs/49439577765), exact head 13005ab001f7b0b39c50da9ff05b73ec51fb5a38; queued at writing. Author-level, independent review and external novelty pending. Original literal triangular blocks can be much wider; no additional original count or census extension.

[Fixed order ratios and branching-root exclusion (Director)](../im-results/order-ratio-branching-director.md): for h_q=k h_p, fixed k≥2, set D=phi(2k); a nonzero cyclotomic remainder bounds q by A_d(1+m|q−p|)^D, m≤(2^(h_p/2)+1)/a. In logarithmic windows this excludes h_p≤(2+2/D−delta)log₂a. In particular k=3 has the positive quadratic remainder and threshold three. Combining with the ternary doubled bound and singleton-core theorem, at width ≤(8−epsilon)log₂a every low/high mutual pair must have ratio two, nonternary low h≥(3−o(1))log₂a and gap 2h. If the unique low root branches, even this pair is impossible. A negative determinant (necessarily −1) requires two cross-half return paths of length at least three, and hence at least five vertices in their SCC; at size five only a common two-edge stem followed by two distinct return leaves is possible. Thus det≥0 if all SCCs have ≤4 vertices in this width range, without any distinct-order or upper-third hypothesis. This is a new author-level analytic companion, independent review/novelty pending; no full original claim.

## Remaining problem

The universal conjecture is not settled. For literal triangular blocks, the remaining obligation is to rule out forced-only cycles and prove determinant one for the residual branching core, or construct a literal counterexample. The restricted mod-3 forced set has only even cycles, and the contracted columns for 3-divisible core orders are nonnegative after diagonal sign conjugation; the remaining signed exits are precisely those into non-3-divisible core targets with gap multiplier not divisible by 3. The nonliteral obstructions explain why the exact prime-index partition cannot simply be dropped. No complete solution count is changed by these partial theorems.
