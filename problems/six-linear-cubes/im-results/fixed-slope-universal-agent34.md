# A single fixed slope direction is locally universal at every prime

Agent 34, 1 December 2026. **Stronger fixed-slope local/global-density theorem, not exact fixed-integer universality.** Original problem: [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). The previous [profinite theorem](profinite-six-agent34.md) varied the slopes with local targets and the modulus. Here one primitive slope direction suffices for every local target and every composite congruence class.

## Theorem

Fix the six slopes (1,-1,6,-6,9,-9). For every prime p and every N in Z_p there exist six p-adic integral intercepts such that their linear cubes sum identically to N. Moreover for every positive integer M and integer residue r, there exist six **integer** intercepts with these same six slopes whose exact cube sum is a constant N' congruent to r mod M. Thus the original global representable set is profinitely dense even on this one fixed slope direction. By the existing [binary-cubic abundance proof](quantitative-abundance-agent34.md), the same fixed slopes yield Omega(X^(2/3)) distinct represented constants in each fixed progression and each sufficiently large signed dyadic interval (constant depending on progression).

## 1. Exact fixed-slope seeds for the bad primes

Use paired notation A=(1,6,9), pair sums C, differences B, with intercepts (C_i+B_i)/2 and (C_i-B_i)/2. The cancellation conditions are

    sum A_i^2 C_i=0,   sum A_i C_i B_i=0,
    N=sum C_i(C_i^2+3 B_i^2)/4.

The following ten integer identities have exactly those fixed slopes, all C_i nonzero, and C_i=B_i mod 2.

| N | C | B |
|---:|---|---|
| 2009 | (9,-7,3) | (1,105,163) |
| -190 | (-9,-2,1) | (1,0,1) |
| -1484 | (-18,-4,2) | (0,-6,-8) |
| -184 | (-9,-2,1) | (1,6,9) |
| -22785 | (-45,-1,1) | (1,3,7) |
| -22875 | (-45,-1,1) | (1,-9,-1) |
| -22965 | (-45,-1,1) | (1,27,23) |
| -5256 | (-27,-6,3) | (1,-18,-23) |
| -5040 | (-27,-6,3) | (1,-6,-7) |
| -4986 | (-27,-6,3) | (1,0,1) |

The first three rows have 2-adic valuation 0,1,2. Every odd 2-adic unit is a cube, and scaling all intercepts by 2^e times an odd unit cube root scales the target by its cube and preserves the slopes and cancellations. Hence every nonzero N over Z_2 is covered.

At p=3 the rows 2009,-190,-184 give valuation zero and the three sign-pairs of unit residues +/-2,+/-1,+/-4 modulo 9. Rows -22785,-22875,-22965 have valuation one with normalized sign-pairs +/-1,+/-2,+/-4. Rows -5256,-5040,-4986 have valuation two with the same three normalized sign-pairs. Every 3-adic unit congruent to +/-1 modulo 9 is a cube: for +1 use (1+3z)^3=1+9(z+3z^2+3z^3) and Hensel; negate for -1. Scaling the corresponding seed by 3^e times a unit cube root realizes every nonzero N in Z_3. Zero has the trivial opposite-pair intercept cancellation. The [exact checker](../sims/fixed-slope-universal-seeds-agent34.py) verifies the ten identities and all scaling classes.

## 2. Every other prime

For p>=5 all six slopes are units. The exceptional mod-13 profile in the [good-prime theorem](fixed-slope-good-primes-agent34.md) cannot occur because the weights occur in opposite pairs (in fact at most three of any given nonzero weight). Thus every unit target lifts. For N=0 mod p, choose b_i=a_i x_i with pairwise equal x within each slope pair and the three pair values 0,1,2. All L,Q,F vanish exactly at N=0 by cancellation of opposite weights. The three distinct values give an invertible three-row Vandermonde minor modulo p, so the same residue point lifts by multivariable Hensel to any prescribed N divisible by p. This proves full local universality at every prime.

## 3. Composite congruences with slopes unchanged

It is important that clearing denominators below affects only intercepts. For local CRT gluing first ensure C_3 nonzero, while preserving the target residue and integral intercepts. The open chart C_3!=0 is dense in the paired cancellation variety over each Q_p:

- If C_3=0 but C is nonzero, then C_1,C_2 both nonzero. Perturb C_3 to epsilon, hold C_1,B_1,B_3 fixed, solve C_2 from the linear relation and B_2 from the mixed relation. As epsilon tends to zero these converge to the original values.
- If C=0, perturb B arbitrarily slightly to ensure B_1/A_1!=B_2/A_2. The two linear equations for C then have a solution with C_3=1 (solve the invertible two-by-two system for C_1,C_2). Scale C by arbitrarily small nonzero epsilon.

In both cases choose the perturbation sufficiently small that all six intercepts stay integral over Z_p and the exact constant stays congruent to the target modulo p^k. This is only an approximation of the local target, sufficient for CRT.

Fix M>=2. At every p^k exactly dividing M choose such local C,B with C_3!=0. The independent coordinates of the rational chart are C_1,C_2,B_1,B_2, and

    C_3=-(A_1^2 C_1+A_2^2 C_2)/A_3^2,
    B_3=-(A_1 C_1 B_1+A_2 C_2 B_2)/(A_3 C_3).

All A_i are the fixed integers above. For each p choose K sufficiently large (e.g. k+3 v_p(A_3)+v_p(C_3)+v_p(2)+1 suffices by subtracting the fractions). Choose the four free coordinates as ordinary integers by CRT, congruent to their local values modulo p^K. The dependent coordinates are rational, p-integral and sufficiently close to the local values that the six rational intercepts are p-integral and correct modulo p^k. This follows directly by continuity at the nonzero denominators, or the preceding explicit precision bound. In particular C_3 remains nonzero. If necessary choose free representatives ensuring all C_i nonzero by avoiding the finitely many forbidden linear equalities. This preserves congruences.

Let d be the positive least common denominator of the six rational intercepts; it is coprime to M. Choose a positive integer e with de=1 mod M. **Multiply only the six intercepts by de, not the slopes.** The linear and quadratic mixed equations are homogeneous in intercepts, hence still vanish, and the constant is multiplied by (de)^3, so its residue is unchanged. The intercepts are now integers, the slopes remain precisely (1,-1,6,-6,9,-9), and the exact constant lies in the desired class. M=1 is immediate. The quantitative abundance proof applies to this seed, with no change in slopes, producing the stated dyadic-interval corollary.

This is strictly stronger than allowing the slopes to depend on prime, target, or progression. It does not show that N'=N as an integer, and a global integral obstruction can still exist. Review/priority pending; no verified original-solution count increment.
