# Fixed-divisor classification on the even dyadic ray

**Status:** exact partial theorem; the original Overpartition Q1 and its eight-window condition remain open.

Let T=2^k, M=T^2=2^(2k), and fix an odd positive divisor parameter a. Write S1(M;v,a) and S2(M;v,a) for Agent123's two shell indicators:
[
S_1=[a\le 2v\ \land\ 2M>2v^2+2av+a^2],qquad
S_2=[v^2+2av<M\ \land\ v^2+2a^2\le M+2av\ \land\ M<v^2+2a^2+2av].
]
The fixed-a contribution is the parity of the number of positive odd v with a|M-v^2, weighted by S1+S2.

## Theorem 1 — exact small-divisor cancellation

For T=2^k>=8 and odd a with a^2<=2T-1, the second shell has exactly one contributing v, namely v=T-a. This same v also satisfies the first shell, so the two contributions cancel modulo two.

**Proof.** The bound gives T>2a. If a<=2v, the piecewise form of S2 is
[
(v+a)^2-a^2<T^2<(v+a)^2+a^2.
]
For the integer x=v+a, any x!=T has |T^2-x^2|>=2T-1>=a^2, impossible. Thus x=T and v=T-a. Conversely T>2a makes v positive with a<=2v, the strict inequalities hold, and T^2-(T-a)^2=a(2T-a), so a divides M-v^2. If a>2v, then v<a/2 and the upper endpoint satisfies v^2+2av+2a^2<13a^2/4<T^2, impossible. Finally
[
2T^2-(2(T-a)^2+2a(T-a)+a^2)=a(2T-a)>0,
]
so S1 also holds at v=T-a. (square)

Thus every odd a<=sqrt(2T-1) has one second-shell boundary point paired away exactly against a first-shell point. This is an exact growing-range cancellation.

## Theorem 2 — fixed-divisor eventual periodicity

For fixed odd a, once T>max(2a,(a^2+1)/2), S2 has exactly the one point v=T-a. The first shell is exactly the odd integers in
[
[(a+1)/2, T-(a+1)/2]
]
satisfying v^2 congruent to T^2 modulo a.

For a=1 the first-shell count is T/2=2^(k-1), hence even for k>=2; the combined fixed-a parity is constantly one. For a>1, the first-shell parity, and therefore the combined S1+S2 parity, is eventually periodic in k with period dividing ord_a(2).

**Proof.** Put c=(a+1)/2. The first-shell inequality is equivalent to (v+a/2)^2<T^2-a^2/4. For T>(a^2+1)/4, its largest integer solution is v=T-c; the other condition is v>=c. This gives the interval.

Let R_a(T) be the odd residue classes s modulo 2a with s^2 congruent to T^2 modulo a. Each root modulo a has one odd lift modulo 2a. Since T is invertible modulo a, the number of roots equals the number of solutions of x^2 congruent to 1 modulo a. For a>1 this is 2^omega(a), by the two roots modulo each odd prime power and the Chinese remainder theorem, hence even.

Set p=ord_a(2), T'=2^(k+p). Then T'-T is divisible by a and is even, hence divisible by 2a. The root classes R_a(T') and R_a(T) coincide. The interval's upper endpoint increases by T'-T, so each root class gains (T'-T)/(2a) points. The total count changes by |R_a(T)|(T'-T)/(2a), an even number. Thus the first-shell parity has period dividing p. The second shell contributes one at both indices. For a=1, the interval contains T/2 odd integers, even for k>=2. (square)

Every finite truncation to odd divisors a<=A is consequently eventually periodic on the even-exponent ray, with period dividing lcm of ord_a(2) for odd 3<=a<=A (the a=1 term is constant).

## Remaining obstruction

This does not control first-shell roots for growing a, nor either shell for a>sqrt(2T-1). It does not prove that the full B_m sequence or its eight-term windows are periodic, eventually zero, or nonzero. The unresolved contribution remains a genuinely moving divisor tail.

## Reproducibility

The regression script fixed_divisor_even_ray_agent9.py checks the interval formula, unique second-shell point, order-periodicity, and the growing range a^2<=2T-1. The push-only workflow agent9-overpartition-fixed-divisor.yml runs on ci/agent9. These are exact finite regressions; the proofs above are analytic and do not rely on extrapolation.
