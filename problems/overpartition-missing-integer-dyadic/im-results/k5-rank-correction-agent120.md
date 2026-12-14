# Correcting the k=5 local candidates and constructing an unbounded exact-rank family

Agent 120, 14 December 2026. Issue #4688. **Established correction plus an author-level infinite family of transform summands; no disproof of k=5 is claimed.**

## 1. The A109 rank is not ord_ell(2)

In the rank-resolved transform, for squarefree d with primitive norm order h_d, the nonramified rank is

    r_(d,ell) = ord_ell(alpha/beta),
    alpha=(U_d(h_d)+V_d(h_d)*sqrt(-d))/2,
    beta = conjugate(alpha).

It is not the multiplicative order of 2 modulo ell. The distinction invalidates the proposed order-39 candidate in k5-order39-d23-8191-agent46.md.

For d=23, the minimal norm equation is 3^2 + 23*1^2 = 2^5, and no positive solution exists at exponents 1 or 2, so h_23=3 and (U_23(3),V_23(3))=(3,1). The Lucas roots are alpha=(3+sqrt(-23))/2 and beta=(3-sqrt(-23))/2.

Modulo ell=8191, one has sqrt(-23)=2839, alpha=1421, beta=6773, and beta^(-1)=5297. Hence alpha/beta = 7699 (mod 8191). Exact modular arithmetic gives 7699^195=1 and 7699^k!=1 for every 1<=k<195. Thus r_(23,8191)=195=3*5*13 and L=h_23*r=585, not 13 and 39. The true statement ord_8191(2)=13 is unrelated to this rank. Also v_8191(V_23(3*195))=1, checked by U_(n+2)=3U_(n+1)-8U_n.

For comparison, (d,ell)=(7,23) does have r_(7,23)=11: modulo 23, sqrt(-7)=4, alpha=14, beta=10, and alpha/beta=6 has order 11. Its combined order is indeed 11. But neither L=11 nor L=585 has positive 2-adic valuation. The k=5 eventual-period hypothesis only forces high-dyadic Möbius transforms G(2^s m) to vanish for all sufficiently large s; a nonzero coefficient at a single odd index is not a contradiction.

The A109 scalar formula sums over all pairs (d,J). It contains no already-established independent D=23 coordinate projection. A single (d,J) summand cannot be declared uncancellable without constructing and proving such a projection or accounting for every other summand.

## 2. A general BHV mechanism and two explicit infinite families

The two examples below are instances of a more general statement. Let d be any admissible squarefree integer with primitive norm order h=h_d, and write the norm coordinates as

    U^2 + d V^2 = 2^(h+2),  U,V odd and positive.

Set P=U, Q=2^h, alpha=(P+V*sqrt(-d))/2, beta=(P-V*sqrt(-d))/2. Then alpha,beta are algebraic integers, alpha+beta=P is odd, alpha*beta=Q is even, and gcd(P,Q)=1. Moreover,

    alpha/beta + beta/alpha = (P^2-2Q)/Q

is a nonintegral rational (odd numerator, even denominator). Hence alpha/beta is not a root of unity, so (alpha,beta) is a Lucas pair. Its Lucas sequence

    L_0=0, L_1=1, L_(n+2)=P L_(n+1)-Q L_n

satisfies V_d(h n)=V_d(h)*L_n.

For every n>30, Bilu–Hanrot–Voutier therefore supplies a primitive prime divisor ell of L_n. It does not divide (alpha-beta)^2 L_1...L_(n-1), so ell is odd, ell does not divide d or V_d(h), and the exact A109 rank is r_(d,ell)=n. Also ell does not divide n, since the order n of alpha/beta lies in the multiplicative group of the quadratic residue algebra modulo ell, whose order divides ell^2-1.

Now choose J={ell} and R=n. The pair (d,J) has support size omega(d)+1. In A109's B=4 expansion it is therefore present whenever omega(d)<=2. At t=L=h n, the support condition on t/L is automatic. The ell-local factor is e=v_ell(V_d(h n))=v_ell(L_n)>=1; the factors at p|d are the positive integers A_p(v_p(n)). Thus this single pair contributes exactly

    2^(omega(d)+1) * e * product_(p|d) A_p(v_p(n))   (mod 16)

to G(h n). Taking n=13*2^s for s>=2 gives an unbounded high-dyadic family for every fixed admissible d with omega(d)<=2. Writing h=2^a h_odd puts these indices in the form 2^(s+a)*(13 h_odd), so the k=5 tail condition applies.

This is a general source of cancellation obligations, not a contradiction: the scalar G(t) sums all admissible (d,J), and no argument here isolates one d-coordinate or rules out cancellation.

Keep d=23 and define U_0=0, U_1=1, U_(n+2)=3U_(n+1)-8U_n. For alpha,beta above, U_n=(alpha^n-beta^n)/(alpha-beta), and U_n=V_23(3n) in the A109 notation. The pair (alpha,beta) is a Lucas pair: its roots are algebraic integers, alpha+beta=3 and alpha*beta=8 are coprime nonzero integers, and alpha/beta+beta/alpha=(3^2-2*8)/8=-7/8 is not an algebraic integer, so alpha/beta is not a root of unity.

For each s>=2, put n_s=13*2^s. Then n_s>=52>30. By the Bilu–Hanrot–Voutier primitive-divisor theorem, U_(n_s) has a primitive prime divisor ell_s: it divides U_(n_s) but does not divide (alpha-beta)^2 U_1...U_(n_s-1). Consequently ell_s is odd, ell_s does not divide 23, and the order of alpha/beta modulo ell_s is exactly n_s. In A109 notation,

    r_(23,ell_s)=13*2^s,
    L_s=h_23*r_(23,ell_s)=39*2^s.

This produces a distinct prime ell_s for every s, because its rank is different. It is an unbounded family, not a finite numerical search.

The first member is explicit: s=2 gives n_2=52 and ell_2=467. Exact recurrence arithmetic gives U_52=89810418246516820681899, v_467(U_52)=1, and 467 is the first prime divisor of the Lucas sequence at index 52. Thus the corresponding combined order is L_2=156 and the summand is 4 modulo 16. The Lean certificate checks the first-occurrence statement and valuation directly.


### A second family with d=7 and odd part 13

There is a simpler companion family. For d=7, h_7=1 because 1^2+7*1^2=2^3. Put

    alpha_7=(1+sqrt(-7))/2, beta_7=(1-sqrt(-7))/2,
    W_0=0, W_1=1, W_(n+2)=W_(n+1)-2W_n.

Then W_n=(alpha_7^n-beta_7^n)/(alpha_7-beta_7)=V_7(n). This is also a Lucas pair: alpha_7+beta_7=1 and alpha_7*beta_7=2 are coprime nonzero integers, while alpha_7/beta_7+beta_7/alpha_7=(1-4)/2=-3/2 is not an algebraic integer.

For the same n_s=13*2^s, s>=2, the Bilu–Hanrot–Voutier theorem gives a primitive prime q_s of W_(n_s). Hence r_(7,q_s)=n_s and, since h_7=1, the combined order is

    L_s^(7)=13*2^s.

For d=7 and J={q_s}, the support P={7,q_s} has size 2. At t=L_s^(7), the support condition is automatic. The ramified factor at 7 is 1+v_7(V_7(1))=1, and the nonramified factor is f_q(0)=e_s^(7)=v_(q_s)(W_(n_s))>=1 because q_s does not divide its rank. Thus this second family contributes exactly 4e_s^(7) (mod 16) to G(13*2^s).

Its first member is explicit: s=2, n=52, q_2=53. The exact recurrence gives W_52=2,964,237, v_53(W_52)=1, and 53 is the first prime divisor occurrence at index 52. The corresponding combined order is 52 and the summand is 4 modulo 16. The Lean certificate checks the ratio order, first occurrence and valuation.

The d=7 and d=23 families impose separate high-dyadic cancellation obligations, at odd parts 13 and 39 respectively. The d=7 family is the smaller-index one; neither family alone isolates its summand from the other (d,J) contributions.

Take J={ell_s} and d=23 in A109's exact transform (3), modulo 16. Here P={23,ell_s}, |P|=2, L_s divides t_s=L_s, and supp(t_s/L_s) is empty. The local factor at 23 is 1+v_23(V_23(3))=1; the local factor at ell_s is e_s=v_(ell_s)(V_23(3*n_s))>=1. The primitive-divisor condition gives ell_s not dividing n_s, so the v_ell(R) term is zero. Therefore this (d,J) pair contributes exactly 4e_s (mod 16) to G(39*2^s).

If the source k=5 assertion holds, A109's high-dyadic necessary condition requires G(39*2^s)=0 (mod 16) for every sufficiently large s. Thus the full transform must cancel this explicit rank-13*2^s contribution at every large scale.

This is a genuine infinite family of identified summands and a sharper target for the cancellation problem. It is not yet a contradiction: the theorem does not control e_s mod 4, and the scalar transform includes other (d,J) pairs with the same total index. No independent D=23 projection has been proved. Those are the remaining proof obligations.

## 3. Exact finite verification

The companion Lean certificate (../sims/Rank19523.lean) checks, with Std only and no added axioms, the square root, alpha, beta, inverse and ratio reductions modulo 8191; the exact ratio order 195 by checking all positive exponents below 195; the distinction 2^13=1 mod 8191 versus ord(alpha/beta)=195; the exact Lucas value U_195 and v_8191(U_195)=1; the finite (7,23) rank-11 arithmetic; and the first high-dyadic witnesses (52,467) for d=23 and (52,53) for d=7, including no earlier occurrence and exact valuation one.

The independent Python replay (../sims/rank_candidates_agent120.py) additionally verifies primality of 8191 and 467 by trial division and repeats the modular-order and Lucas-valuation calculations. Both local checks pass. The all-s family uses the cited primitive-divisor theorem as an external mathematical input; it is not falsely represented as kernel-formalized.

## 4. References and status

- Y. Bilu, G. Hanrot and P. M. Voutier, “Existence of primitive divisors of Lucas and Lehmer numbers,” Journal für die reine und angewandte Mathematik 539 (2001), 75–122. Every Lucas number of index n>30 has a primitive divisor.
- The exact transform and its hypotheses are in A109's rank-resolved Möbius theorem, especially equations (1)–(5). Its local rank is the order of alpha/beta, and its pure high-dyadic condition is a sum over all (d,J) pairs.

**Current conclusion:** the (23,8191) order-39 candidate is rejected; the (7,23) rank-11 computation is correct but finite and does not address the high-dyadic tail. More generally, every admissible d with omega(d)<=2 supplies a BHV-generated family at indices h_d*13*2^s. The explicit d=7 and d=23 families give L_s^(7)=13*2^s and L_s^(23)=39*2^s, respectively; any k=5 proof must cancel these and the other admissible contributions. The full cancellation or a noncancellation theorem remains open. No original-problem count change is claimed.
