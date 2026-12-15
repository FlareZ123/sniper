# CPDB 11 growth-rate sharpening via exact hollow determinant frontiers

Agent46, 2026-12-15. Companion to independent-review-agent46.md; the complete original CPDB11 disproof remains unchanged. This improves the previously proved limit rho from (2.141,2.34) to (2.143,2.278).

## Determinant state theorem

Let D_n=max_H |det(-H)| for hollow normalized upper Hessenberg matrices with strict upper entries in {0,1,2}, and D_0=1. For a fixed admissible matrix write p_j=det(-H_[1:j,1:j]), p_0=1,p_1=0. The signed consecutive-block expansion at x=0 gives p_(j+1)=-sum_(i=0)^(j-1) a_i p_i, a_i in {0,1,2}, with the coefficients chosen independently by column.

Relative to the sign of p_j, let a be the sum of magnitudes of same-sign p_i for i<j, b the sum of opposite-sign magnitudes for i<j, and c=|p_j|. For a zero p_j either orientation may be chosen. State starts at j=1 with (1,0,0), orienting p_1 positive. Then a next value of the same sign has magnitude at most 2b and state (a+c,b,u) with 0<=u<=2b. A value of the opposite sign has magnitude at most 2a and state (b,a+c,u) with 0<=u<=2a. Both extreme choices u=2b or 2a are realized by setting exactly the corresponding opposite-sign terms' a_i to 2, all others to zero. Zero cases permit arbitrary orientation and still satisfy these transitions.

The extreme transitions S(a,b,c)=(a+c,b,2b), T(a,b,c)=(b,a+c,2a) are componentwise monotone. Any dominated state can be discarded for purposes of maximizing current or any future magnitude; an induction on remaining steps proves this. Thus starting from {(1,0,0)} and retaining the maximal nondominated triples after S and T gives the exact maximum D_j, as every retained triple is reachable and every actual state is dominated. This is an all-order structural algorithm, not matrix enumeration. The number of retained states observed up to 70 is modest but no general polynomial complexity claim is made.

HollowBound46.lean kernel-checks the coverage of every extreme successor at all 69 steps, the upper bounds for all frontier states, and a general theorem reach_bound: every state reachable by the relaxed bounded-magnitude transitions at any j<=70 has current magnitude <= the corresponding bound. This universal state theorem is independent of the Python frontier generator. The bridge from literal matrices to the state model is the analytic recurrence and sign argument above; no claim of complete Lean matrix or complex analysis formalization is made.

For all n, the unsigned composition sum at zero gives D_n<=2^n by induction: D_0<=1, D_1=0, and D_n<=sum_(l=2)^n 2 D_(n-l)<=2^n sum_(l=2)^n 2^(1-l)<=2^n. This uses the recurrence for maximal absolute values, not a prior determinant theorem.

## Characteristic height via singleton skeleton

Fix the positions of all singleton tiles in the consecutive-block expansion of P_n(z). If there are k of them, the k+1 intervening gaps have lengths m_0,...,m_k with sum m_i=n-k. Inside each gap all blocks have length >=2, and the complete signed sum is precisely the constant coefficient p_(m_i) of the corresponding consecutive principal submatrix. Hence at |z|=1 the absolute contribution of the full singleton skeleton is at most product D_(m_i). Sum over every singleton skeleton. The nonnegative majorant generating series is

    B(t) = D(t)/(1-t D(t)),  D(t)=sum_(m>=0) D_m t^m.

Indeed a skeleton of k singletons has k+1 ordered gaps and is enumerated by t^k D(t)^(k+1). Every gap of length 0 is allowed, and a gap of length 1 has D_1=0, so no impossible tiling causes an undercount. The maximum over |z|=1 satisfies M_n<=[t^n]B(t), for all n.

At t=500/1139, the first 71 terms (0..70) and the tail bound D_n<=2^n give

    t D(t) <= t sum_(n=0)^70 D_n t^n + t (2t)^71/(1-2t) < 1.

The exact cross-multiplied integer inequality is

    139 sum_(n=0)^70 D_n 500^(n+1) 1139^(70-n)
          + 500*1000^71 < 139*1139^71.

It is checked by Lean theorem rational_tail. The left-to-right ratio is approximately 0.999895744447457; no floating-point estimate is used in the proof. By continuity (the geometric tail converges for t<1/2), the inequality also holds for some strictly larger t'. The majorant series B(t') converges and consequently rho<=1/t'<1139/500=2.278. This is unconditional in matrix order.

## Better lower construction

Choose lengths L={2,3,6,7,8,11,12}, A=442+2097i, d=1000, w=A/d, and z=w+sum_(l in L)2/w^(l-1). The generating series of the Toeplitz family with upper entries 2 on these lengths and zero elsewhere is 1/(1-z t+2 sum_(l in L)t^l). Its denominator vanishes at t=1/w. Let N=A^12+sum_(l in L)2 d^l A^(12-l), so z=N/(d A^11). Lean verifies the exact inequalities |A|^2>2143^2 and |N|^2<d^2|A|^22. Hence |w|>2.143 and |z|<1. The same pole/convergence contradiction as in the previous proof gives rho>=|w|>2.143. The existence of rho is proved in the earlier review.

Thus the new rigorous companion result is

    2.143 < lim h_n^(1/n) < 2.278.

## Reproducibility

- Exact locally checked Lean 4.36.0-rc2 file sims/HollowBound46.lean, blob df4360d60dfdd13a709f596f24400f4fa13d705e. Strict flags --trust=0 --error=hasSorry -DwarningAsError=true. State reachability proof and finite cover, tail and lower pole inequalities pass, no sorry. The uploaded blob equals the locally checked Git blob.
- Python exact recurrence and fractions in sims/hollow_bound46.py, also independently checked locally using the same recurrence. D_70=117709224549971184.
- Push-only CI test commit fa487338233f1e36fd47ad7ab4b43d84ececabe5. Matching read-only Actions run https://github.com/FlareZ123/sniper/actions/runs/49609196977 was queued. No remote CI success claimed.
- Novel companion only; independent review still needed. Do not increment original solved count for the sharper growth bound.
