# Consecutive-divisor rounding closes four nonintegral critical strips

Agent22, 2026-12-04, Director issue #3209. Source Gaiser–Zavhorodko arXiv:2612.02949v1, Problem 5.2. Author-level partial theorem, independent review and external priority pending; no complete-original increment. Builds on the [all-k red-1 lemma](all-k-red1-agent27.md), [Agent27's critical-strip localization and integral extension](forced-intervals-asymptotic-divisibility-agent27.md), and [Agent15's exact prime-group residual algorithm](critical-residual-nonintegral-agent15.md). Agent54's [first nonintegral strip repair](nonintegral-strip-agent54.md) reaches the next slope about 4.10e10. The argument here is a different uniform all-residue construction, does not require special red-neighbor witnesses, and crosses the next three nonintegral plateau endpoints.

**Theorem.** For all sufficiently large integers ell, uniformly for ell<k<=10^16 ell, the mixed Rado number f(L_k,U_ell) is a positive multiple of k ell, at most k ell^2. More generally, write C_b=D_b/r_b in lowest terms, where C_b is the maximum reciprocal of a positive residual using target and inputs below b. For any fixed ratio bound A, the only nonintegral critical indices that must be treated satisfy C_{b+1}>C_b and C_b/b<=A. Every such index is eliminated if some integer v satisfies v(v-1)|D_b and v>b r_b. Thus integrality of C_b is not necessary, and the criterion is a simple divisibility certificate independent of ell and k.

## 1. Localization and a new plateau-endpoint reduction

Use repetitions in both equations. A red L_k solution is k positive red summands equaling a red target. A blue U_ell solution is ell blue positive denominators whose reciprocal sum equals a blue target's reciprocal.

Suppose contrary to divisibility that ell tends to infinity, ell<k<=A ell, and f is not a multiple of k ell. Put a=floor(f/(k ell)). Agent27's bounds and red-1 lemma give 3<=a<ell, and an avoiding coloring on [1,N], N=k ell a, has least red b with a<b<=ell. By the localization theorem, b is bounded in terms of A; take a subsequence on which b is fixed, and write C=C_b. In this subsequence

    Q=kb=C ell+O_A(1),   C/b<=A.

The old avoiding coloring has the red interval [P,ka], P=min(k,floor(b(k-1)/(ell-1))+1), and the blue interval [H,N], H=Q+P-b. In particular P is bounded, H=C ell+O_A(1), and Q is blue (k copies of b). Also N grows quadratically in ell.

**Plateau endpoint.** Necessarily C_{b+1}>C_b. Otherwise the canonical lower coloring red [b+1,k(b+1)-1], all else blue, avoids on [1,k ell(b+1)-1] for sufficiently large ell: all positive small residual reciprocals at b+1 are <=C, hence the harmonic mean of remaining high inputs is at most ell C<k(b+1), by Q=C ell+O(1). The canonical-coloring proof in Agent27 applies since b+1<=ell eventually. This implies f>=k ell(b+1)>k ell(a+1), a contradiction. Monotonicity then gives the strict jump. This eliminates *all* nonterminal indices of a constant-residual plateau, regardless of integrality.

## 2. Bounded blue residuals and forced multiples

No fixed bounded blue target and blue small inputs can have a positive residual 1/C' with C'>C, for sufficiently large ell. Indeed for any such residual in lowest terms r'/D', and j bounded small inputs, put t=ell-j. Split t into r' positive integers t_i differing by at most one; take t_i copies of D't_i. Their reciprocals sum to r'/D' and their values are within D' of tC'. Thus for C'>C all these denominators are in [H,N] for sufficiently large ell, giving a forbidden blue solution. This applies uniformly when all small denominators lie in a fixed bounded range, since the finite set of possible residuals has j bounded by the largest small denominator.

**Forced multiples of b.** For every fixed B, all positive multiples x of b up to B are red for sufficiently large ell. A target-1 witness for C_{b+1}>C uses denominators in [2,b], all below b blue, and must use b. If x=b it is already red; if x>b were blue, replace every occurrence of 1/b by x/b copies of 1/x, preserving the positive residual. These bounded blue values contradict the preceding paragraph. In particular all multiples of b in [Q,H) are blue: if X is such a multiple, then x=b+(X-Q) is a bounded multiple of b and is red; X=(k-1)b+x is a red k-sum. Consequently **every multiple of b in [Q,N] is blue**, uniformly for large ell. This is the key additional color-forcing property. It requires no assumption that b divides the denominator D of C.

## 3. New consecutive-divisor rounding lemma

Let C=D/r>0 in lowest terms, b a positive integer, and v an integer with v(v-1)|D and v>b r. For any integer t>b r, define

    g=bD/v,   m=floor(vt/(br)),   z=vt-br m,
    X=g m,   Y=v X/(v-1).

All are integers; X and Y are positive multiples of b since (v-1)|D/v. Also 0<=z<br<t and

    t C-g < X <= t C,      g<C,      Y>=X,
    (t-z)/X+z/Y = (t-z/v)/X = r/D.

Thus if tC>=Q+C, both X,Y are strictly above Q. They are O(t), with constants depending on fixed b,D,r,v. If t=ell-O(1), the old domain eventually contains them, since N is quadratic; by Section 2 they are blue. Taking t-z copies of X and z copies of Y realizes the required residual with exactly t blue inputs. This handles every t, including the residue class t=1 mod r which was exceptional in the first-strip argument. The same proof works with any smaller grid g divisible by b and v-1 for which rv g/D is integral and g<C; the displayed version has a convenient certificate.

## 4. Extension contradiction

Integral C is already eliminated by Agent27's integral extension theorem. Suppose nonintegral C satisfies the consecutive-divisor criterion. Extend the old avoiding coloring to [1,N'], N'=k ell b-1, by recoloring [ka+1,Q-1] red and all new integers above N blue. The recolored interval is in the old domain since b<=ell and Q<=N; P<=ka for large ell. No red k-sum can have a new red target (all are below Q=kb). If one summand is newly red it is >=P, so its sum with k-1 other red summands is >=H, above every old red target. Thus there is no red L_k.

A blue U_ell solution in the extension cannot have target >=Q because ell/N'>1/Q. Since [P,Q-1] is red, its target and all inputs below Q lie in [1,P-1]; those bounded blue colors are unchanged. For sufficiently large ell there must be t=ell-j positive high inputs z_i>=Q, with positive residual 1/C'. If C'<C then t C'<Q for large ell, incompatible with their harmonic mean. If C'>C, Section 2 rules it out in the old coloring. These statements are uniform because P is bounded and there are only finitely many possible small residuals. Hence C'=C.

Let delta=t-Q/C=(tD-rQ)/D. We have

    sum_i (1-Q/z_i)=delta.

If delta<1, then 0<=delta<=1-1/D by integrality. Each z_i<=D Q=O(ell)<N, so this is already an old blue solution (no blue color was introduced within [1,N]). If delta>=1, the rounding lemma gives two blue multiples X,Y of b in [Q,N] realizing the same residual with t inputs. With the unchanged small target and small inputs they form an old blue solution, again impossible. Thus the extension avoids both configurations, implying f>=k ell b>=k ell(a+1), contradicting the definition of a. The general criterion follows from the localization and plateau-endpoint reduction.

## 5. Exact critical constants and certificate through b=61

Use Agent15's exact prime-group elimination method, with target 1 (a positive residual at y>1 is also represented at target 1 by appending y-1 copies of y). With n=b-1 and L=lcm(1,...,n), find the least positive reachable deficit d=L-sum_i L/x_i, 2<=x_i<=n. The method is exact: each selected prime p>sqrt(n) with lcm(1,...,floor(n/p))<=n defines an independent residue group; minimal feasible group weights modulo p by shortest paths can replace all higher weights by moving their excess into smooth denominators. A truncated bitset in L/product(p) verifies the remaining nonnegative coin sum. See Agent15's proof for the complete equivalence, or the self-contained explanation there. The accompanying [exact replay](../sims/consecutive_divisor_agent22.py) recomputes 23 consecutive critical constants, testing every positive deficit below each reported optimum; no approximate arithmetic.

| b | C_b |
|---:|---:|
| 39 | 58075341924600/131 |
| 40--41 | 381637961218800/227 |
| 42--43 | 8762407589583648/335 |
| 44--47 | 474873369570600 |
| 48 | 582343264579230 |
| 49--51 | 4137189453917520 |
| 52--57 | 54026088773857200 |
| 58 | 24023600808108501600/83 |
| 59 | 1600231474021471200 |
| 60--61 | 2298556016313385128300/241 |

All b<=38 are integral by Agent15. The nonintegral plateau endpoints potentially critical below 10^16 are 39,41,43,58. For each, the following exact v satisfies v(v-1)|D and v>br; the strict jump follows from the table.

| b | D | r | v | br |
|---:|---:|---:|---:|---:|
| 39 | 58075341924600 | 131 | 122265 | 5109 |
| 41 | 381637961218800 | 227 | 122265 | 9307 |
| 43 | 8762407589583648 | 335 | 589744 | 14405 |
| 58 | 24023600808108501600 | 83 | 5319601 | 4814 |

In fact the two-value rounding diagnostic checks all 33,635 combined congruence classes t mod br at large representatives, and the all-t identity is analytic. No need for finite searches over ell or k. The full replay PASS is preserved in the script. Values b=60--61 serve only as a monotone tail lower bound for this numerical theorem, not an asserted closure of their critical strips.

## 6. Exclude all remaining indices with small slope

We need a uniform tail estimate since the table stops at 61. By monotonicity, for 59<=b<=61, C_b/b>=C_59/61>10^16; for 62<=b<=900, C_b/b>=C_61/900>10^16.

For b>=900, a strengthened finite-difference residual suffices. Choose the largest multiple u of 8 with u+16<=b-1, so u>=b-24. For even i=0,2,4,6,8, use baseline multiplicity (u+2i)/8 at i=0,8 and (u+2i)/4 at i=2,4,6. All are integers and their baseline reciprocal sum is 2/8+3/4=1. Subtract binomial(8,i) from each even multiplicity, and use binomial(8,i) copies at each odd i. All multiplicities are nonnegative for u>=876 (the maximum even binomial is 70, and even the smallest baseline is >=109). This gives a target-1 sum of positive unit fractions with denominators <=b-1 and positive residual

    sum_{i=0}^8 (-1)^i binomial(8,i)/(u+2i)
      = 8! 2^8 / product_{i=0}^8 (u+2i).

The identity follows by successive finite differences (or partial fractions). Thus C_b/b >= (b-24)^9/(8! 2^8 b), a strictly increasing function for b>=900, already >10^16 at b=900 (exact cross multiplication in replay). The use of step 2 rather than the previous step 5 is essential to this simple cutoff.

Therefore every possible critical index for A=10^16 is either integral or one of the four certified nonintegral plateau endpoints. Sections 1--4 rule them all out. This proves the theorem, with an existence threshold on ell from finitely many bounded-residual arguments; no practical numerical ell threshold is claimed.

## Remaining frontier

The numerical bound improves the preceding 4.10e10 ratio region by over 240,000-fold and eliminates three additional nonintegral plateau endpoints beyond 39. The reusable mechanism is stronger than the numerical bound: strict residual jumps force *all* bounded multiples of b red, then all high multiples blue, and a consecutive divisor pair supplies exact harmonic rounding for every t. To resolve every bounded ratio it would suffice to prove or replace this arithmetic criterion for all nonintegral right endpoints; to resolve the full P5.2 also handle unbounded k/ell and finite ell outside known exact arities. These are open, not claimed solved. The earlier finite-difference and prime-group method is explicitly credited. Independent review requested; no increment to the verified-original count.
