# Exact root-interval compression of the even dyadic shell sum

**Status:** exact algorithmic theorem for the square ray; the original eight-window cancellation remains open.

Put M=T^2=2^(2k), T=2^k, and let a be an odd divisor parameter. Agent123's single-divisor identity counts positive odd v with a | M-v^2, weighted by the two shell indicators S1 and S2. Each shell forces a to be the strict smaller factor of M-v^2, so 1<=a<T.

The key change of variables is to use an even integer x:
- in S1 and the branch a<=2v of S2, set x=v+a;
- in the branch a>2v of S2, set x=a-v.

In either case, x is even and the divisibility condition becomes
$$
x^2\equiv T^2\pmod a.
$$

## Root classes

Let R_a(T) be the set of even residue classes s modulo 2a satisfying s^2 congruent to T^2 modulo a. For a=1 this is the single class 0 modulo 2. For a>1, T is a unit modulo a and
$$
x^2\equiv T^2\pmod a
\quad\Longleftrightarrow\quad
(xT^{-1})^2\equiv1\pmod a.
$$
For each odd prime power p^e dividing a, the latter congruence has exactly the two roots +1 and -1. The Chinese remainder theorem therefore gives
$$
|R_a(T)|=2^{\omega(a)}\qquad(a>1).
$$
Each root modulo a has exactly one even lift modulo 2a.

For an interval of integers [L,U], define its root parity
$$
C_a(T;L,U)=
\sum_{s\in R_a(T)}
\left(
\left\lfloor\frac{U-s}{2a}\right\rfloor
-
\left\lfloor\frac{L-1-s}{2a}\right\rfloor
\right)\pmod2,
$$
with C=0 when L>U. This counts exactly the even x in the interval satisfying the required congruence.

## Exact interval formulas

All endpoints below are rounded to even integers when counting. Let L1 be the least even integer at least (3a+1)/2. Let y1 be the largest integer satisfying
$$
y_1\equiv-a\pmod4,\qquad y_1^2<4T^2-a^2,
$$
and put U1=(y1+a)/2.

Then the first shell contributes exactly
$$
C_a(T;L_1,U_1).
$$
Indeed, with x=v+a its two inequalities become 3a<=2x and (2x-a)^2<4T^2-a^2; the latter is precisely the y1 cutoff.

For the second shell with a<=2v, set
$$
L_2=\max\left(L_1,\lfloor\sqrt{T^2-a^2}\rfloor+1\right),
\qquad
U_2=\lfloor\sqrt{T^2+a^2-1}\rfloor.
$$
Its contribution is exactly C_a(T;L2,U2), because the shell inequalities reduce to
$$
T^2-a^2<x^2<T^2+a^2.
$$

For the second shell with a>2v, set r=floor(sqrt(T^2-a^2)), let L3 be the least even integer strictly greater than a/2, and put
$$
U_3=\min(a-1,r,2a-r-1).
$$
Its contribution is exactly C_a(T;L3,U3). Here x=a-v lies in (a/2,a), and the shell inequalities are
$$
x^2+a^2\le T^2<(2a-x)^2+a^2.
$$

Consequently the exact parity of the full square-ray divisor-shell sum is
$$
B_{2k}\equiv
\sum_{\substack{1\le a<T\\a\text{ odd}}}
\left(
C_a(T;L_1,U_1)+C_a(T;L_2,U_2)+C_a(T;L_3,U_3)
\right)\pmod2.
$$
The three intervals are disjoint shell branches, so this is an exact decomposition, not an approximation or sampling scheme.

## Complexity

Factor a using a smallest-prime-factor sieve. For each p^e dividing a, the roots modulo p^e are ±T; incremental CRT constructs all 2^omega(a) roots modulo a, followed by their unique even lifts modulo 2a. Each root contributes a constant number of floor operations.

The sieve costs O(T log log T). Since 2^omega(a)<=d(a) and the divisor summatory function satisfies sum_{a<=T} d(a)=O(T log T), the complete algorithm costs O(T log T) arithmetic operations and O(T) memory. This replaces the direct two-variable scan over v and a by an exact root-interval calculation.

## Exact computational evidence

The C++ implementation is sims/root_interval_even_ray_agent9.cpp. It independently computes the first- and second-shell parities and, for k<=13, compares both against direct enumeration of the two shell predicates; it also compares their XOR against direct enumeration of the original positive-triple definition B_m (odd t,a,b with a<b and a not congruent to t modulo 4), through m=26. All comparisons pass. It then evaluates k=2,...,25 (M through 2^50) using the CRT interval formula.

The resulting B_(2k) parities, in order k=2,...,25, are
$$
0,1,1,0,1,1,1,0,1,1,0,1,1,0,0,0,1,1,1,0,1,0,0,1.
$$
For the four even-exponent entries that form the square-ray part of an original eight-consecutive-B_m window, the computed four-entry window parities are nonzero at starts k=3,4,5,6,7,8,10,11,14,15,17,18,19,21. Separately, eight-entry windows along the even subsequence B_(2k) are nonzero at starts k=2,5,8,13,18. These are distinct diagnostics. These are finite exact computations only; they neither establish nor refute eventual cancellation.

The push-only workflow agent9-overpartition-root-interval.yml on ci/agent9 compiles and runs the evaluator through k=25. The code and interval derivation are reproducible; no Lean formalization of the CRT enumeration is claimed.

## Remaining mathematical obligation

After canceling the common boundary x=T for every odd a with 3a<=2T, all remaining S2 terms have a^2>2T-1; the remaining first-shell roots can still occur at growing a. The algorithm evaluates the full square-ray sequence efficiently but supplies no asymptotic control of these moving tails. The finite nonzero windows do not prove infinitely many failures, and the finite zero windows do not prove eventual cancellation. A complete resolution still requires a proof or disproof of the original eventual eight-term condition.
