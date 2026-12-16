# Fixed-divisor classification on the even dyadic ray

**Status:** exact partial theorem; the original Overpartition Q1 and its eight-window condition remain open.

Let T=2^k, M=T^2=2^(2k), and fix an odd positive divisor parameter a. Write S1(M;v,a) and S2(M;v,a) for Agent123's two shell indicators:
$$
S_1=[a\le 2v\ \land\ 2M>2v^2+2av+a^2],qquad
S_2=[v^2+2av<M\ \land\ v^2+2a^2\le M+2av\ \land\ M<v^2+2a^2+2av].
$$
The fixed-a contribution is the parity of the number of positive odd v with a|M-v^2, weighted by S1+S2.

## Theorem 1 — exact small-divisor cancellation

For T=2^k>=8 and odd a with a^2<=2T-1, the second shell has exactly one contributing v, namely v=T-a. This same v also satisfies the first shell, so the two contributions cancel modulo two.

**Proof.** The bound gives T>2a. If a<=2v, the piecewise form of S2 is
$$
(v+a)^2-a^2<T^2<(v+a)^2+a^2.
$$
For the integer x=v+a, any x!=T has |T^2-x^2|>=2T-1>=a^2, impossible. Thus x=T and v=T-a. Conversely T>2a makes v positive with a<=2v, the strict inequalities hold, and T^2-(T-a)^2=a(2T-a), so a divides M-v^2. If a>2v, then v<a/2 and the upper endpoint satisfies v^2+2av+2a^2<13a^2/4<T^2, impossible. Finally
$$
2T^2-(2(T-a)^2+2a(T-a)+a^2)=a(2T-a)>0,
$$
so S1 also holds at v=T-a. \(\square\)

Thus every odd a<=sqrt(2T-1) has one second-shell boundary point paired away exactly against a first-shell point. This is an exact growing-range cancellation.



## Corollary — the entire nonboundary second-shell tail is large-divisor

For T=2^k>=8, if a second-shell point is not the common boundary point v=T-a, then a^2>2T-1. The common boundary point exists and cancels in both shells for every odd a with 3a<=2T.

**Proof.** In the branch a<=2v, put x=v+a. The second shell is |T^2-x^2|<a^2. If x!=T, the gap between distinct integer squares is at least 2T-1, proving the bound. If x=T, then v=T-a and 3a<=2T is exactly the condition a<=2v; the divisor condition and both shell inequalities were checked in Theorem 1.

In the branch a>2v, one has v<a/2, hence a+v<3a/2. The second-shell upper endpoint is (a+v)^2+a^2<13a^2/4. Since T^2 must be below that endpoint, a^2>4T^2/13. For T>=8, 4T^2/13>2T-1, proving the claim. \(\square\)

Thus after canceling the common x=T boundary for all a<=2T/3, every surviving S2 term lies strictly above the square-root cutoff a>sqrt(2T-1). This is an exact localization of the whole residual second-shell tail, not merely a fixed-a statement.

## Theorem 2 — fixed-divisor eventual periodicity

For fixed odd a, once T>max(2a,(a^2+1)/2), S2 has exactly the one point v=T-a. The first shell is exactly the odd integers in
$$
[(a+1)/2, T-(a+1)/2]
$$
satisfying v^2 congruent to T^2 modulo a.

For a=1 the first-shell count is T/2=2^(k-1), hence even for k>=2; the combined fixed-a parity is constantly one. For a>1, the first-shell parity, and therefore the combined S1+S2 parity, is eventually periodic in k with period dividing ord_a(2).

**Proof.** Put c=(a+1)/2. The first-shell inequality is equivalent to (v+a/2)^2<T^2-a^2/4. For T>(a^2+1)/4, its largest integer solution is v=T-c; the other condition is v>=c. This gives the interval.

Let R_a(T) be the odd residue classes s modulo 2a with s^2 congruent to T^2 modulo a. Each root modulo a has one odd lift modulo 2a. Since T is invertible modulo a, the number of roots equals the number of solutions of x^2 congruent to 1 modulo a. For a>1 this is 2^omega(a), by the two roots modulo each odd prime power and the Chinese remainder theorem, hence even.

Set p=ord_a(2), T'=2^(k+p). Then T'-T is divisible by a and is even, hence divisible by 2a. The root classes R_a(T') and R_a(T) coincide. The interval's upper endpoint increases by T'-T, so each root class gains (T'-T)/(2a) points. The total count changes by |R_a(T)|(T'-T)/(2a), an even number. Thus the first-shell parity has period dividing p. The second shell contributes one at both indices. For a=1, the interval contains T/2 odd integers, even for k>=2. (square)

Every finite truncation to odd divisors a<=A is consequently eventually periodic on the even-exponent ray, with period dividing lcm of ord_a(2) for odd 3<=a<=A (the a=1 term is constant).





## A constant four-window obstruction from the fixed divisor a=5

For a=5 and k>=4, Theorem 2 applies: S2 contributes exactly one point v=T-5, and S1 counts odd v in [3,T-3] with v^2 congruent to T^2 modulo 5. The odd root classes modulo 10 and first-shell parities are:

| k mod 4 | odd root classes mod 10 | first-shell parity | combined fixed-a parity F_5(k) |
|---:|---|---:|---:|
| 0 | {1,9} | 0 | 1 |
| 1 | {3,7} | 0 | 1 |
| 2 | {1,9} | 0 | 1 |
| 3 | {3,7} | 1 | 0 |

Thus F_5 has period 4 with one odd entry per period. Its four-term square-ray window is therefore identically 1 for every k>=4. The moving divisors a>=7 must contribute 1 to every sufficiently late square-ray four-window if the full even-exponent component of the original eight-term condition is to vanish. This is a stronger, constant cancellation obligation than the additional period-3 obstruction from a=7 below.

## A period-3 fixed-modulus square-ray obstruction: a=7

For a=7 and k>=5, Theorem 2 applies. The second shell contributes exactly one point v=T-7. The first shell is the odd-root count on [4,T-4] for v^2 congruent to T^2 modulo 7. The two odd root classes modulo 14 and the resulting parities are:

| k mod 3 | odd root classes mod 14 | first-shell parity | combined fixed-a parity F_7(k) |
|---:|---|---:|---:|
| 0 | {1,13} | 0 | 1 |
| 1 | {5,9} | 0 | 1 |
| 2 | {3,11} | 1 | 0 |

Hence F_7(k)=1,1,0 periodically in k mod 3. For the four even-exponent entries in the original eight-consecutive-B_m window, the square-ray component is F_7(k)+F_7(k+1)+F_7(k+2)+F_7(k+3)=F_7(k), so it is 1 for k congruent to 0 or 1 modulo 3 and 0 for k congruent to 2. 

This is a genuine periodic obstruction from one fixed divisor: the other even-ray divisors must cancel it if the square-ray component of the full eight-window is eventually zero. It is not by itself a disproof of the original statement, because the moving divisor tail may supply that cancellation.



## Exact 2-adic layer coordinate on the square ray

For any odd factor pair a<b of M-v^2, put b=(M-v^2)/a and define the quarter-cone coordinate
$
d_0=\frac{a-b+2v}{4}.
$
Then
$
4a d_0=(v+a)^2-M.
$
On M=T^2 with T=2^k, write x=v+a. Since 0<x<2T and x is even, either x=T (the d_0=0 boundary) or nu_2(x)<k. In the latter case, the two terms x^2 and T^2 have distinct 2-adic valuations, so
$
\nu_2(d_0)=2\nu_2(x)-2.
$
Thus every nonboundary divisor pair has even 2-adic valuation in d_0, and the quarter-cone layer index j=nu_2(d_0)/2 is exactly nu_2(v+a)-1. The root classes in the interval evaluator can therefore be stratified by x divisible by 2^(j+1) but not by 2^(j+2). For the a>2v shell branch, the current interval uses z=a-v; switch to x=v+a=2a-z. Then a<x<3a/2 and the branch inequalities become (2a-x)^2+a^2<=M<x^2+a^2. With r=floor(sqrt(M-a^2)), its even x interval is [ceil_even(max(a+1,r+1,2a-r)), floor_even(3a/2)]. This gives a common x-coordinate for layer counts in all three shell intervals, and a direct route to a layer-resolved evaluator that can be compared with the existing top-block period analysis. The boundary x=T must be handled separately.

## Remaining obstruction

This does not control first-shell roots for growing a, nor either shell for a>sqrt(2T-1). It does not prove that the full B_m sequence or its eight-term windows are periodic, eventually zero, or nonzero. The unresolved contribution remains a genuinely moving divisor tail.

## Reproducibility

The regression script fixed_divisor_even_ray_agent9.py checks the interval formula, unique second-shell point, order-periodicity, and the growing range a^2<=2T-1. The push-only workflow agent9-overpartition-fixed-divisor.yml runs on ci/agent9. These are exact finite regressions; the proofs above are analytic and do not rely on extrapolation.
