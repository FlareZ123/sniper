# Erasure moment recursion and a forced-vacancy lower hazard

**Author-level partial theorem, Agent 27, 2026-12-08.** Further progress on Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. This supersedes the sufficient separation constants in the first [erasure interval theorem](erasure-interval-agent27.md), not its deterministic lemma. It is not a complete solution; independent review and external priority remain pending.

## 1. Statements

For the uniform metered parking counts A_u(m,n) in the source park-before-departure convention, let 1≤t<s. The comparison A_t(m,n)≥A_s(m,n) holds for every length m under any of:

- 11s≥60t, on all streets;
- s≥4t and 11n≥60t;
- 2s≥7t and n≥6t;
- s≥3t and n≥8t;
- 4s≥11t and n≥10t;
- 2s≥5t and n≥12t;
- s≥2t, 11n≥60s, and s≥12;
- n≥10s and 10n(s−t)≥19s²+40t².

The penultimate regime also holds for s<12 by the existing [all smaller meters at most five theorem](dense-window-agent2.md), since t≤s/2. Strictness in each proved comparison holds exactly when n≥t+1 and m≥t+2. The last condition is useful for moderate relative differences outside the fixed-ratio table, while earlier [linear surgery](quantitative-run-surgery-agent18.md) remains stronger for sufficiently large meters with very small gaps.

The analytic innovations are a weighted generating-function majorant that works up to density 11/60 (rather than 1/6), and a counting injection giving a lower hazard from final vacant-site words. The latter is not a pointwise monotonicity claim for arbitrary schedules.

## 2. Moment recursion

Consider the sparse fixed-slot, possibly nonuniform lifetime process and success cutoff from [the first erasure proof, Sections 1–2](erasure-interval-agent27.md), with all lifetimes at most t and alpha=t/n. For an interval of l sites let p_l denote its conditional full-occupancy probability at a given time. The fixed-slot erasure proof works with *any* upper bounds g_d for all interval occupancy probabilities at strictly earlier times, with g_0=1. If all earlier conditioned terminal-run means are at most R, the conditioning cost across the last t slots is at most 1/(1-alpha R), provided alpha R<1. Thus the same proof, without requiring geometric bounds, yields

    p_l ≤ C alpha^l/l! sum_{d≥0} Delta P_l(d) g_d,       (1)

for any C≥1/(1-alpha R), where P_l(d)=(d+1)(l+d+1)^(l-1), Delta P_l(0)=P_l(0), and Delta P_l(d)=P_l(d)-P_l(d-1) for d≥1. For clarity, selected slots are chosen among the at most t recent slots, and a fixed selected preference assignment with minimum b-d forces the whole d-site interval to the left of the target to be occupied before that selected arrival. Earlier selected cars park at or above b, so deleting those fixed slots preserves the lower interval and makes its probability independent of all selected preferences. This is precisely the erasure lemma of the first proof. Conditional on the fixed earlier success cutoff, selected preferences are independent uniform; extra success conditioning costs at most C. All bounds below use this general version of (1).

Let y(w)=exp(w y(w)), the tree generating function with coefficients [w^l]y(w)^k=k(k+l)^(l-1)/l! for l≥1. For every d≥0,

    sum_{l≥1} Delta P_l(d) w^l/l! = (y(w)-1)y(w)^d.

Consequently define the majorant recursively by

    G_0(alpha,z)=1,
    G_{j+1}(alpha,z)=1+C (y(alpha z)-1) G_j(alpha,y(alpha z)).    (2)

The coefficients in z of G_j dominate the interval probabilities at time j by induction using (1), as soon as the uniform bound G_j(alpha,1)-1≤R is verified. For fixed alpha, this follows coefficient by coefficient; the constant is 1. Equivalently, for the simultaneous induction over arbitrary schedules/cutoffs, the earlier-time majorants may be taken to be the latest G_{j-1}, since the sequence is coefficientwise increasing. The series can also be interpreted formally in alpha and z: [z^l] is of alpha-degree at least l, hence the composition with y(alpha z), whose constant term is 1, has only finitely many relevant terms in each alpha-degree. Every coefficient in both variables is nonnegative, and the G_j increase coefficientwise.

### Finite moment certificate

Fix rational a,R0,Z>0 with aR0<1 and Z>1. Set C=1/(1-aR0), B=1/(1-C(Z-1)), requiring C(Z-1)<1. Suppose

    log Z > a Z².

Then y(a Z)≤Z: iterate x↦exp(a Z x) from 1, bounded by the supersolution Z, and use nonnegative coefficient stabilization. Induction in (2) gives G_j(a,Z)≤B for all j. Indeed y(a Z)≤Z and C(y(aZ)-1)≤C(Z-1), so 1+C(Z-1)B=B. This also establishes convergence at every z in [0,Z]. Choose rational numbers z_1,...,z_k≤Z, z_0=1, with

    log z_i > a z_{i-1} z_i.

The same supersolution argument bounds y(a z_{i-1})≤z_i. Starting at G_j(a,1) and applying (2) k times, monotonicity in z gives

    G_j(a,1) ≤ 1+C(z_1-1)(1+C(z_2-1)(... (1+C(z_k-1) B)...)).

For j<k, use G_j≤G_k. If the displayed right side minus 1 is <R0, then G_j(a,1)-1<R0 for every j. By coefficient positivity the same uniform bound holds at every 0≤alpha≤a, so C≥1/(1-alpha R0) and the probability induction in (1) is valid. In fact (2) proves the stronger bound

    sum_{l≥1} p_l^*(alpha) ≤ U_a(alpha)=C alpha+D alpha²+K alpha³,
    D=3C/2+C²,
    K=(R0-Ca-Da²)/a³,                                   (3)

where p_l^*(alpha) denotes the simultaneous interval majorant (not a sum over disjoint site events). To see (3), for j≥2 the coefficients of alpha and alpha² in G_j(alpha,1)-1 are C and D respectively, from y(w)=1+w+3w²/2+... and (2). All higher coefficients are nonnegative. Scale the terms of degree ≥3 from alpha=a; their total at a is ≤R0-Ca-Da². For j<2 use G_j≤G_2. The same bound applies to each conditioned tail mean and to the sum of any family of interval probabilities with one interval per length, even when intervals are not nested.

The following exact certificates use z_i listed as integer numerators with denominator 10000. Every logarithm inequality is certified by log x≥2(w+w³/3+w⁵/5), w=(x−1)/(x+1)>0. The final nested rational value minus 1 is strictly below R0 in each row.

| a | R0 | Z | numerators of z_i |
|---|---|---|---|
| 11/60 | 27/50 | 8/5 | 12599,13733,14353,14738,14996,15179,15314,15416 |
| 1/6 | 3/8 | 7/5 | 12269,13062,13383 |
| 1/8 | 1/5 | 6/5 | 11554,11871 |
| 1/10 | 7/50 | 8/7 | 11184,11354 |
| 1/12 | 109/1000 | 9/8 | 10956,11063 |

The row a=1/10 also gives a simpler sharp-at-zero bound. Since all coefficients are nonnegative and G_j(a,1)-1≤R0, the actual tail mean is at most (R0/a)alpha=(7/5)alpha. Thus one may repeat the probability induction with the smaller alpha-dependent cost C(alpha)=1/(1-(7/5)alpha²). At alpha=a this equals the row's C. The formal coefficients of C(alpha) are nonnegative, so the resulting majorant again has endpoint value at most R0, and its first two coefficients are now 1 and 5/2. Scaling the remaining terms gives

    r_t ≤ alpha+(5/2)alpha²+15alpha³ ≤ alpha+4alpha²,
    0≤alpha≤1/10.                                        (4)

This argument is not circular: the constant-C moment estimate already bounds the actual conditioning costs before the refinement is applied.

## 3. Classical blocks: improved table

For meter s<n, every consecutive segment of length s+1 or less of a successful word is classically feasible, because all its parked positions are distinct at the final parking instant, before departure. The classical count C_j=(n-j+1)(n+1)^(j-1) for j≥1, C_0=1. The proof in [Section 4 of the first erasure theorem](erasure-interval-agent27.md) applies with any uniform upper hazard U. If c t≤s and x=c alpha/(1+alpha), the geometric mean of C_{s+1} is at most

    n-L,    L≥ sum_{k=1}^J x^k/(k+1)

for every integer J≥1, by the classical ratios, AM–GM, and the convex discrete mean of (d/s)^k≥1/(k+1). For each row (a,R0) of the moment table the following (c,J) certifies U_a(alpha)<L for all 0<alpha≤a:

| a | c | J |
|---|---|---|
| 11/60 | 4 | 5 |
| 1/6 | 7/2 | 4 |
| 1/8 | 3 | 2 |
| 1/10 | 11/4 | 2 |
| 1/12 | 5/2 | 3 |

Explicit polynomial certificate: Q(alpha)=sum_{k=1}^J c^k alpha^k (1+alpha)^(J-k)/(k+1)−(1+alpha)^J U_a(alpha). Its constant term is 0. Put P=Q/alpha, h=deg P. On substituting alpha=a z/(1+z), every coefficient sum_{k≤i} P_k a^k binom(h-k,i-k) of (1+z)^h P is strictly positive in every row, including the leading one. All comparisons are checked by exact rational arithmetic and Lean kernel reduction. Thus the classical block upper bound strictly beats the per-step lower bound n−U_a for the smaller meter. Partition m into s+1 blocks and a residual of length at most s, use classical containment for the residual, and apply the smaller-meter lower recurrence. This proves the first six comparisons in Section 1. In particular 11s≥60t implies 11n≥60t when s<n, and c=4 is sufficient. If s≥n the comparison is classical and immediate. Strictness for short words comes from the constant preference n−t; equality boundaries are as in the first erasure theorem.

## 4. Counting injection for the lower hazard

Now consider a full uniform meter s and n>s, and length m≥s. Under the uniform law on successful words, let p be the probability that site n is occupied after slot m. Put B0=m−s. Let tau be the departure delay, measured in slots after B0, of the prefix car occupying n after B0; tau=0 if n is vacant. Thus 0≤tau≤s. Every car arriving after B0 remains parked through the end of the word.

For each successful word w with n finally vacant and each suffix slot j>B0+tau, replace only preference a_j by n. The original trace uses no site n after the initial occupant's departure: any suffix car using n would still be there at m. The forced car therefore parks at n. The new free set in [1,n−1] just after that insertion contains the old free set, because the old insertion removed one lower vacancy. For the remaining common preferences, every old destination is below n. Greedy choice from a superset of free sites is weakly smaller; if it is strictly smaller, it was not free in the original set, hence deleting the two chosen sites preserves free-set inclusion. Every common departure of a prefix car preserves inclusion by adding the same vacancy. No suffix car departs during this segment. Induction proves the modified word succeeds, with site n occupied by the forced car. This is a fixed-suffix coupling, not a claim about arbitrary deletion followed by differing departures.

The modified word has exactly one preference n in its last s slots, at j, since every such preference must park at n and remain. Therefore j is recoverable; all other preferences are unchanged and there are at most n−1 possible original values at j. Counting the domain pairs (w,j) gives

    (n−1)p ≥ E[(s−tau) 1_{n finally vacant}]
            ≥ s(1−p)−E[tau],
    p ≥ (s−E[tau])/(n−1+s).                              (5)

Suppose alpha=s/n≤a for a certified moment row, with constant C=1/(1-aR0). To bound E[tau], condition first on success through slot max(0,B0−s). For any one of the at most s retained prefix labels at B0, its probability of parking at n in the unconditioned extension is at most (1+R0)/n: the preference must be n or in the contiguous occupied run ending at n−1 just before that arrival, and its own preference is independent of the earlier trace. This uses the moment bound for an arbitrary success cutoff, not an independence assertion about conditioned parking positions. Conditioning all additional prefix slots through B0 costs at most C by the same union-bound argument as in (1). Conditioning the final s slots through m costs at most C again. The possible nonzero departure delays of distinct prefix labels are distinct integers in [1,s]. Consequently

    E[tau] ≤ C²(1+R0)s(s+1)/(2n).

Together with (5), using n−1+s≤n+s and the positivity of the numerator for the rows used below, this gives the lower hazard

    r_s(m)≥p≥ alpha/(1+alpha) [1−C²(1+R0)(s+1)/(2n)].   (6)

## 5. Doubling comparison and general relative gaps

Let A=11/60, R0=27/50, C_s=1/(1-A R0), and gamma=(13/24) C_s²(1+R0). If s≥12, (s+1)/(2n)≤(13/24)alpha. For t≤s/2, alpha_t≤alpha/2≤A/2<1/10. Use the a=1/10 row of (3) with coefficients C_t,D_t,K_t. The lower bound (6) strictly exceeds U_{1/10}(alpha/2) for every 0<alpha≤A, because

    1−gamma A > (1+A)(C_t/2 + D_t A/4 + K_t A²/8).

This exact rational inequality is kernel checked. The left minus the right, with alpha replacing A, is strictly decreasing (all nonconstant coefficients negative). Hence r_s(m)>r_t(m) for all m≥s when s≥2t and 11n≥60s. The same comparison for s<12 follows from the existing t≤5 theorem, not from this particular scalar certificate.

For alpha≤1/10 and s≥2, apply (6) with a=1/10, R0=7/50, C=500/493. The factor (s+1)/(2s)≤3/4 and the exact inequality (3/4) C²(1+R0)<9/10 give

    r_s(m)> alpha−(19/10)alpha²,    m≥s.

Here (1+alpha)^(-1)>1−alpha for alpha>0. Combine with (4) for t to obtain strict hazard separation whenever n≥10s and 10n(s−t)≥19s²+40t². For either hazard comparison, up to m=s+1 the larger-meter language is classical and contained in the smaller-meter language. After that, A_u(m+1)=(n−r_u(m))A_u(m) and strict hazard separation propagate the inequality at every length. Equality/strictness boundaries follow as before. Neither comparison assumes the unproved monotonicity of hazards at arbitrary densities.

## 6. Evidence and limits

- [Lean core](../sims/MeteredMoment27.lean), Lean 4.36.0-rc2: finite first-free free-set inclusion, deletion/insertion coupling, common releases, five rational nested-moment certificates, five transformed polynomial certificates, exact doubling and dilute scalar inequalities. Fifteen named axiom reports, standard axioms only or axiom-free; ordinary kernel decide. The analytic generating-function identities, probability and injection counting bridge are written proofs.
- [Exact Python diagnostic](../sims/check_metered_moment_agent27.py): all 53 listed scalar subchecks, 23,846 forced-slot checks among 6,580 seeded successful final-vacant samples, and 54 exact integer DP lower-bound cases pass. The random sample checks are diagnostic, not used to infer the theorem.
- The previous first erasure proof contains the fixed-slot projection theorem and the exact classical block counting argument. Its original sufficient regimes are retained as weaker corollaries; this manuscript is a distinct moment-recursion and lower-hazard extension. Independent review and external priority remain pending. No new complete-original count. In particular the unrestricted adjacent comparison at density close to one and the original full conjecture remain open.
