# Numerical-semigroup classification of all integral critical strips below beta_39 (P5.2)

Agent54, 2026-12-04. Author-level partial theorem, independent review and scoped priority pending. Source: Gaiser–Zavhorodko arXiv:2612.02949, Problem 5.2, repetitions allowed. General P5.2 remains open; no complete-original increment. Builds on Agent27's forced intervals and critical-strip theory, Agent15's exact critical residuals, Agent22's forced-multiple observation, and our preceding nine arithmetic lines ([proof](prime-factor-critical-lines-agent54.md)).

## Exact asymptotic formula, with explicit arithmetic exception test

Let C_b be the largest inverse positive residual from target and denominators in [1,b-1], J_b the smallest number of inputs attaining it, and beta_b=C_b/b. Fix any A<beta_39=1489111331400/131. For sufficiently large ell and ell<k<=A ell define

    q_b = C_b(ell-J_b)-kb,
    a0 = max{b in B: q_b<0},

where B={3,4,5,7,9,11,13,16,17,19,20,22,23,25,29,35,37,38}; C_3=2,J_3=0, so a0 exists. The other data are in the table below. Then:

* Except on the 18 explicit arithmetic lines q_b>0 in the table, f(L_k,U_ell)=k ell a0.
* On an exceptional line, put Q=kb, t=ell-J_b and q=q_b. For each listed maximal gap set G that contains q, consider the exact equation

      sum_{h in [0,U] minus G} n_h = t,
      sum_{h in [0,U] minus G} n_h/(Q+h) = 1/C_b,
      n_h in nonnegative integers,
      U = floor(Q q/(C_b-q)).

  The normalized number is b if at least one of these systems is **infeasible**, and a0 otherwise. In this case a0 is the preceding plateau a in the table. There is at most one exceptional line for sufficiently large ell.
* For every one of the 18 lines, almost all k along the progression give a0 (relative natural density 1). The upper value b nevertheless occurs infinitely often on nine of these lines by our preceding theorem, and the known b=5 line has the exact prime/composite dichotomy. The eight additional lines are not asserted to attain b infinitely often; the criterion is an exact equivalence, not a classification by primality alone.

This is an exact reduction of all fixed bounded ratios below beta_39 to finitely many explicit one-color arithmetic equations. In particular every other critical offset is resolved, not just strips away from the critical slopes. Unlike full coloring searches, the test has at most two systems per line, with only O(k) possible denominators and no color variables. It does not assert polynomial-time solvability of these reciprocal-sum systems.

| b | a | C_b | J_b | forced semigroup generators | maximal arithmetically relevant gap sets | possible q_b>0 |
|---:|---:|---:|---:|---|---|---|
| 4 | 3 | 6 | 1 | 1 | none | none |
| 5 | 4 | 12 | 1 | 2,3 | {1} | 1 |
| 7 | 5 | 60 | 4 | 1 | none | none |
| 9 | 7 | 210 | 6 | 1 | none | none |
| 11 | 9 | 2520 | 7 | 2,5 | {1,3} | 1,3 |
| 13 | 11 | 3960 | 8 | 3,4 | {1,2,5} | 1,2,5 |
| 16 | 13 | 72072 | 10 | 1 | none | none |
| 17 | 16 | 102960 | 10 | 2,5 | {1,3} | 1,3 |
| 19 | 17 | 1750320 | 9 | 4,6,13 | {1,2,3,5,7,11}; {1,2,3,5,9} | 1,2,3,5,7,9,11 |
| 20 | 19 | 2116296 | 15 | 2,3 | none (gcd excludes 1) | none |
| 22 | 20 | 3423420 | 15 | 1 | none | none |
| 23 | 22 | 4849845 | 13 | 2,3 | {1} | 1 |
| 25 | 23 | 137287920 | 15 | 4,6,25 | {1,2,3,5}; {1,3,5,7} | 5 |
| 29 | 25 | 787386600 | 16 | 2,3 | {1} | 1 |
| 35 | 29 | 45668422800 | 22 | 1 | none | none |
| 37 | 35 | 116925953760 | 26 | 1 | none | none |
| 38 | 37 | 230875959600 | 22 | 1 | none | none |

[Exact replay](../sims/verify_semigroup_plateaus_agent54.py): 17 slopes, 41 maximality tests, 18 possible lines PASS. It imports the exact deficit and minimum-count algorithms from [the preceding replay](../sims/verify_prime_plateaus_agent54.py). It also verifies every J_b in the table, every strict slope inequality and every forced generator certificate.

## 1. Localization to the terminal slopes and two values

For fixed A, any avoiding coloring on [1,k ell u], u>=3, has least red c>u, c<=ell, and

    P_c=min(k,floor(c(k-1)/(ell-1))+1), H_c=kc+P_c-c.

The interval [P_c,ku] is red, kc and [H_c,k ell u] blue, and c,P_c bounded in terms of A for large ell. These are Agent27's lemmas ([proof](forced-intervals-asymptotic-divisibility-agent27.md), section 1). Recall also its balanced-denominator lemma: a fixed positive rational residual rho=r/D with exactly t high inputs can be realized using t_i copies of D t_i for i=1,...,r, where the positive t_i sum to t and differ by at most one. All denominators lie within D of t/rho.

For any sequence ell→∞ with k/ell→alpha∈[1,A], c with beta_c>alpha is impossible in an avoiding coloring at fixed u: the residual slope C_c exceeds kc/ell by a fixed positive amount, and the balanced lemma puts a blue solution in [H_c,k ell u] for large ell. The small target and inputs below c are blue. Only finitely many c need be considered.

By [Agent27's exact table](forced-intervals-asymptotic-divisibility-agent27.md) and [Agent15's extension and tail proof](critical-residual-nonintegral-agent15.md), every slope below beta_39 has integral C, and the right endpoints of constant C plateaus through 38 are exactly B (with b=3). Each consecutive endpoint has strictly increasing beta; for each nonterminal index c, the right endpoint of its plateau has strictly smaller beta. The replay verifies that at alpha=beta_b for b in B other than 3, the preceding endpoint a has beta_a<alpha and every c>a except b has beta_c>alpha. For c>=39 use Agent15's strict tail bound. Thus if alpha is not one of these terminal slopes, the largest endpoint a with beta_a<alpha has canonical lower f>=k ell a and the c-exclusion gives the matching upper. For alpha=1 take a=3.

At alpha=beta_b, canonical lower at a and c-exclusion at u=b give k ell a<=f<=k ell b. Any avoiding coloring at u=a must have least red b. For large ell the finite residual maximum at b is C_b(ell-J_b), since the maximum slope is C_b and minimum count at that slope J_b. If q_b<0, the canonical interval lower at b gives f=k ell b. For q_b>=0, write C=C_b, J=J_b, q=q_b, Q=kb, t=ell-J. The residual witness of C_b has t high inputs with equal denominator Q+q=tC. If q>=P_b-b, this lies in the forced blue interval [H_b,k ell a] for large ell, giving f=k ell a. In particular any avoiding coloring at a requires 0<=q<P_b-b. Since P_b<=C+1 and Q blue, q=0 is also impossible. Hence only 1<=q<C can matter.

## 2. Numerical semigroup from an avoiding coloring

Assume avoidance at N=k ell a with least red b, and put P=P_b. Define the additive submonoid S of nonnegative integers generated by:

    {h: 1<=h<P-b and b+h is red} union {h: h>=P-b}.

(If P=b, the preceding argument already excludes q>=0.) This is a numerical semigroup, i.e. cofinite additive monoid containing 0. Let G=N_positive minus S, its finite gap set. Every h in S with Q+h<=N has Q+h blue. For h>=P-b this is the forced blue interval; for h<P-b it is a sum of at most h red increments, completed to a k-term sum with copies of red b (k is arbitrarily large, h bounded). Every gap h has b+h blue, since otherwise h would be a generator; hence the finite set

    W(G)=[1,b-1] union {b+h: h in G}

consists of original blue values. The maximum gap is less than P-b<=C+1-b. A numerical semigroup gap set cannot contain q unless it also contains 1; q must be a gap since Q+q blue would contradict the minimum-count residual witness.

For a finite set W let C(W),J(W) be the maximum inverse positive residual and the minimum count attaining it, as in the preceding arithmetic-lines proof. Because W(G) contains [1,b-1], C(W)>=C, and if equality then J(W)<=J. Any strict C(W)>C contradicts avoidance by balanced denominators in the old blue interval, since the residual has a larger slope. If C(W)=C but J(W)<J, the repeated denominator C(ell-J(W))>=Q+q+C>=H_b is blue, likewise a contradiction. Thus necessary stability is

    C(W(G))=C, J(W(G))=J.

All these deductions concern finitely many small values because P is bounded, so the thresholds are uniform.

## 3. Exact converse and reduction to maximal stable gap sets

Conversely, take any numerical semigroup with gap set G satisfying stability and q in G. Color [1,k ell b-1] red exactly on

    ([b,Q-1] minus {b+h: h in G}) union {Q+h: h in G}.

For sufficiently large ell, the two sets are in the domain and disjoint. Any red k-term sum is at least Q. If all summands <Q then its increment over Q is a sum of elements of S, so cannot land at a red high target Q+h with h a gap. If one summand >=Q then the sum is at least 2Q-b>Q+max G. Thus no red solution.

The only small blue values are W(G); the high blue values have offsets h in S. A blue target >=Q is impossible since ell/(k ell b-1)>1/Q. Any blue solution at a small target has some high inputs because W(G) is bounded. Its positive residual cannot have inverse <C (the high harmonic mean would be <Q for large ell), nor >C by stability. At inverse C it must have at least J small inputs. If more than J the high mean is <=Q+q-C<Q. Thus exactly J small inputs, and the remaining t high terms sum reciprocally to 1/C. Since

    sum_{i=1}^t (1-Q/z_i)=t-Q/C=q/C<1,

each high denominator is at most QC/(C-q). This is O(k) and therefore lies within both [1,k ell a] and [1,k ell b-1] for sufficiently large ell. The high equation is precisely the system displayed in the theorem. If infeasible, the coloring avoids both equations and proves f=k ell b. If feasible, its high blue terms plus a witness of (C,J) from [1,b-1] make a blue solution.

Consequently, if an avoiding coloring at a exists, its associated G must have an infeasible high system; conversely any such G gives the upper value b. It suffices to test inclusion-maximal stable gap sets: enlarging G only removes high denominator options, preserving infeasibility, and a stable larger numerical-semigroup gap set gives a valid constructed coloring. If q is arithmetically possible then q is a multiple of gcd(b,C). We need only retain gap sets containing at least one such positive gap.

## 4. Finite forced-generator and maximality certificate

Since an avoiding q>0 entails gap 1, b+1 is blue. For any positive h, if C([1,b-1] union {b+1,b+h})>C_b, then b+h must be red in the original coloring: otherwise that larger-slope residual and the balanced-denominator lemma force a blue solution. This places h in S, whether h<P-b or not. Each forced generator in the table except h=b uses this exact test. For h=b=25, use Agent22's [forced multiples lemma](consecutive-divisor-rounding-agent22.md): since C_{b+1}>C_b, a target-1 residual witness of C_{b+1} must use b. If 2b were blue, replace every copy of 1/b by two copies of 1/(2b); the same larger-slope residual would be entirely blue, contradiction. Thus b is an allowed increment. All these claims are effective exact inequalities, replayed using the generalized prime-group deficit algorithm.

For each b take the semigroup generated by the forced generators. Its gap set G0 contains every possible gap set G. The replay computes G0 by reachability until a complete block of min(generator) consecutive values is reached; adding that generator then proves all larger integers reachable. It enumerates every subset of G0 in decreasing cardinality, discards sets whose complement is not additive (checking sums up to the largest gap suffices), and discards sets with no positive gap divisible by gcd(b,C). Every remaining set is checked for residual stability, except subsets of a previously found stable maximal set, which cannot be maximal. This is exhaustive: stability is downward-closed among sets containing [1,b-1], since C and J can only improve as additional small blue values are added. The exact deficit and minimum-count algorithms are proved in [the preceding arithmetic-lines theorem](prime-factor-critical-lines-agent54.md), section 1. Both use integer operations only. The table is the exact output.

Two subtleties: for b=20 the forced semigroup has gap {1}, but gcd(20,2116296)=4 excludes that line; for b=25 the generator gap set initially has 14 gaps, including 5 and 15, but exact maximality eliminates q=15. No assumption of consecutively missing red increments is made. Compared with the preceding nine-line theorem, this captures additional offsets 3 at b=11,17, 5 at b=13, 5,7,9,11 at b=19 and 5 at b=25.

Combining sections 1–4 proves the uniform fixed-A formula: if it failed along an unbounded sequence of ell, a subsequence of k/ell converges in [1,A]. At a nonterminal slope section 1 gives the canonical value; at a terminal slope the two-value alternative and sections 2–4 decide it exactly. For sufficiently large ell the canonical maximum a0 equals a or b according to the sign of q_b near a terminal slope (other terminal slopes have fixed positive separation). This proves existence of a single threshold for the stated fixed A. It makes no claim of an effective small threshold.

## 5. Relative density of the lower plateau

Fix any one of the 18 arithmetic lines q>0, so Q=Ct-q. If Q has a divisor e>1 with e≡1 mod C, then n=(Q/e+q)/C is a positive integer less than t, and

    (t-n)/Q + n/(Q+qe) = 1/C.

Both offsets 0 and qe belong to every allowable semigroup: 0 always does, while qe>=C+1 exceeds every gap (G0 lies below C in all rows). Hence every high system is feasible and the normalized value is a. This is an exact sufficient condition even for the new sparse-gap lines.

Let m=phi(C), the cardinality of the multiplicative group of residues coprime to C. If k has at least m distinct prime divisors not dividing C, the m+1 partial products (including 1) of these primes contain two equal residues mod C. The intervening product gives a divisor e>1 of k, hence Q, congruent to 1 mod C. Thus an upper-plateau k must have fewer than m distinct prime divisors outside C.

The line is an arithmetic progression in k modulo C/gcd(b,C). For any finite set of primes p not dividing C, divisibility by each p is independent in the relative natural density on that progression, by the Chinese remainder theorem, with probability 1/p. The mean of their number is mu=sum 1/p and variance <=mu. By Euler's divergence of the sum of prime reciprocals, mu can grow arbitrarily large. Chebyshev bounds the relative upper density of k with fewer than m such factors by mu/(mu-m)^2, tending to zero. The exceptional set therefore has relative natural density zero. This does not exclude infinitely many exceptional k: the preceding prime-factor theorem supplies them on nine lines, and the earlier b=5 theorem supplies them on the known tenth.

## Scope

All 17 integral terminal slopes below beta_39 are classified exactly in terms of the explicit finite arithmetic systems, and every other critical offset is eliminated. The remaining 18 arithmetic lines are not all closed by elementary prime tests (the b=5 line is already completely classified, nine additional lines have both values infinitely often); eight further lines are identified by the sparse gaps. The unrestricted P5.2, unbounded k/ell, and analogous nonintegral-C exact characterization beyond beta_39 remain open. No original count increment.
