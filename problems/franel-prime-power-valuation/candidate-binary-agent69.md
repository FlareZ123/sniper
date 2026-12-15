# Binary generalized Franel valuation: disproof of a fixed threshold and a corrected congruence

**Author-level complete answer** to the binary conjecture in [Wiesner, MathOverflow 496222](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers), 15 June 2025 (edited 18 June). Mathematical reviews and novelty priority pending. The separate odd-prime conjecture has a [separate proof in this dossier](candidate-odd-prime-agent69.md).

Write (F_q(R)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^R). The source proposes (v_2(F_q(2^m+1))=3q+m-3) for (m\ge1,q\ge5), and asks whether the threshold (q_0) must depend on (m).

## The result

The fixed-threshold conjecture is false. For example, take (q=5,m=30). Every coefficient in row 31 is odd, and every odd (b) satisfies (b^{2^{30}}\equiv1\pmod{2^{32}}). Hence (F_5(2^{30}+1)\equiv\sum_k\binom{31}k=2^{31}\pmod{2^{32}}), so the valuation is 31, not 42. The same argument disproves every fixed (q_0).

We prove more: for every (q\ge4), every odd integer (R=1+h\ge3), and (m=v_2(h)\ge1),
$$
 F_q(R)-2^{2^q-1}\equiv 2^{3q+m-3}\pmod{2^{3q+m-2}}. \tag{1}
$$
Thus, if (A=2^q-1) and (B=3q+m-3), the valuation of (F_q(R)) equals (B) for (B<A), equals (A) for (B>A), and is strictly larger than (A=B) at equality. In particular the proposed equality for (R=2^m+1) holds **if and only if** (m<2^q-3q+2) for (q\ge4). The smallest threshold constrained to (q_0(m)\ge5) is the smallest such integer satisfying that strict inequality. It works for all larger (q), since (2^q-3q+2) strictly increases for (q\ge2). The original threshold 5 works exactly for (1\le m\le18). Equality-case valuations beyond the stated strict bound are not needed to answer the source question and are left open here.

All congruences below involving rational numbers are in the localization (\mathbb Z_{(2)}) (denominators odd). The proof of (1) is an elementary finite induction with two small exact base certificates. The certificate enumerates genuinely sufficient residue classes, not an extrapolation from numerical tests.

## 1. Binomial block factorization and weighted moments

For (t\ge1) put (N=2^t) and
$$
 u_t(k)=(-1)^k\binom{N-1}{k}=\prod_{j=1}^k(1-N/j),\quad
 x_t(k)=2k+1-N,\quad 0\le k<N.
$$
Every factor in the product is odd in (\mathbb Z_{(2)}), so (u_t(k)) is an odd integer. Reflection sends both (u_t(k)) and (x_t(k)) to their negatives.

If (M=N/2), (A_s=u_{t-1}(s)), and (V_s=\prod_{j=0}^{s-1}(1-N/(2j+1))), splitting even and odd factors gives, for (0\le s<M),
$$
 u_t(2s)=A_sV_s,\quad u_t(2s+1)=A_sV_{s+1}.
$$
In this pair (x_t(2s)=2x-1) and (x_t(2s+1)=2x+1), where (x=2s+1-M=x_{t-1}(s)).

Fix (R=1+h) odd and (m=v_2(h)\ge1). Define the linear functional
$$
 D_t(f)=\sum_{k=0}^{2^t-1}(u_t(k)^R-u_t(k))f(x_t(k)).
$$
For every odd integer (u), (v_2(u^h-1)\ge m+2), by (u^2\equiv1\pmod8) followed by repeated squaring and an odd power. Thus each coefficient of (D_t) is divisible by (2^{m+2}). Reflection shows that (D_t(X^j)=0) for even (j\ge0).

We establish the following weighted-moment lemma for **every** odd (j\ge1):
$$
 D_t(X^j)\equiv 2^{2t+m-1}\pmod{2^{2t+m}}\qquad(t\ge3). \tag{2}
$$
Consequently, (D_t(P)) for any polynomial (P\in\mathbb Z_{(2)}[X]) is divisible by (2^{2t+m-1}), with its normalized leading residue given by the sum of the odd-degree coefficients of (P) modulo 2. If (2^cP\in\mathbb Z_{(2)}[X]), the corresponding lower valuation bound for (D_t(P)) is (2t+m-1-c).

## 2. Harmonic polynomial approximation

Put (H_s=\sum_{j=0}^{s-1}(2j+1)^{-1}), so
(V_s\equiv1-NH_s\pmod{N^2}).
Newton's finite-difference formula for (g(j)=1/(2j+1)) gives
$$
 \Delta^d g(0)=\frac{(-2)^d d!}{\prod_{i=0}^d(2i+1)},\qquad
 H_s=\sum_{d=0}^{s-1}\frac{(-2)^d d!}{\prod_{i=0}^d(2i+1)}\binom{s}{d+1}. \tag{3}
$$
The first formula follows by induction from the more general formula for \(\Delta^d g(j)\) with denominator \(\prod_{i=0}^d(2j+2i+1)\); the second follows by summing the Newton expansion and the hockey-stick identity.

For (L\ge1), truncating to (0\le d<L) in (3) gives a rational polynomial (P_L(s)) of degree at most (L) congruent to (H_s) modulo (2^L) for every nonnegative integer (s). Terms with (d\ge L) have valuation at least (d\ge L), because the binomial coefficient is integral. This also applies to (H_{s+1}) via (P_L(s+1)).

In the variable (x=2s+1-M), the (d)-th term equals
$$
 \frac{(-1)^d}{2(d+1)\prod_{i=0}^d(2i+1)}
 \prod_{i=0}^d(x+M-1-2i).
$$
Thus the coefficients of either approximation in (x) have valuation at least (-c_L), where (c_L=1+\lfloor\log_2 L\rfloor). Also (1/(2s+1)) and (1/(2s+1)^2) have, modulo (2^L), the polynomial approximations
$$
 \sum_{i=0}^{L-1}(-2s)^i,\qquad
 \sum_{i=0}^{L-1}(i+1)(-2s)^i
$$
respectively. Both have degree at most (L-1) and integral coefficients in (x), since (2s=x+M-1).

We repeatedly use
$$
 \sum_{s=0}^{M-1}A_s P(s)=0\quad\text{if }\deg P<M-1, \tag{4}
$$
which is the alternating binomial finite difference of order (M-1), also for rational polynomials.

## 3. Weighted moment base cases, all exponents

For (t=3,4), set (W=2^{2t}). Equation (2) is equivalent to
$$
 \sum_{k=0}^{2^t-1} \frac{u_t(k)^{1+2^m a}-u_t(k)}{2^m}x_t(k)^j
 \equiv W/2\pmod W
$$
for all positive odd (a,j), (m\ge1). For any odd unit (u), the normalized summand factor modulo (W) is periodic in (a) with period (W/4), since (u^{2^{m+2t-2}}\equiv1\pmod{2^mW}). The power of odd (x) is likewise periodic in (j) with period (W/4).

Finally, if (w_m=(u^{2^m}-1)/2^m), then (4\mid w_m) and (w_{m+1}=w_m+2^{m-1}w_m^2). Hence (w_m\bmod W) is constant for (m\ge2t-3). For these (m), the binomial expansion gives
((u^{2^m a}-1)/2^m\equiv a w_m\pmod W): every term of order (i\ge2) has valuation at least (m(i-1)+2i\ge2t). This proves sufficiency of (1\le m\le2t-3), (a,j\) odd in ([1,W/4)). The [exact certificate](sims/verify_binary_agent69.py) checks all 192 residue triples for (t=3) and 5120 for (t=4), returning (W/2) for every triple. The code only uses integer modular exponentiation and exact integer division.

## 4. Induction of the weighted moment lemma

Let (t\ge5) and assume (2) at (t-1). Take (f(X)=X^j) with (j\) positive odd. Work modulo (2^{2t+m}). Expand each of the two terms in a block:
$$
 (A_sV)^R-A_sV=(A_s^R-A_s)+(RA_s^R-A_s)(V-1)
   +\sum_{i=2}^{R}\binom Ri A_s^R(V-1)^i. \tag{5}
$$
For (i\ge2), (v_2(\binom Ri)\ge m-v_2(i(i-1))) by multiplying the binomial coefficient by (i(i-1)) and using (R(R-1)\binom{R-2}{i-2}). Since (N\mid V-1), the terms (i\ge3) vanish at the required modulus: ((i-2)t\ge v_2(i(i-1))) for (t\ge5). For (i=2), the coefficient has valuation (m-1). The parity of the sum after removing (N^2) is zero, because (A_s^R\), (f(2x\pm1)) are odd and
$$
 (V_s-1)/N\equiv s,\qquad (V_{s+1}-1)/N\equiv s+1\pmod2.
$$
The two squared quotients have sum 1 modulo 2 in each block, and (M) is even.

The first-order contribution in (5), using (V_s-1\equiv-NH_s\pmod{N^2}), is
$$
 -N\sum_s (RA_s^R-A_s)G(s),\qquad
 G(s)=H_s f(2x-1)+H_{s+1}f(2x+1).
$$
The replacement error vanishes because (RA_s^R-A_s=hA_s+R(A_s^R-A_s)) is divisible by (2^m). We show the sum without (N) divisible by (2^{t+m}).

* For the (h A_s) part, approximate each harmonic sum modulo (2^t) by a polynomial of degree at most (t). The powers (f(2x\pm1)=f(4s+2-2M\pm1)) can be truncated modulo (2^t) to degree at most (\lfloor(t-1)/2\rfloor), by expanding the power in (4s). The product polynomials have degree at most (t+\lfloor(t-1)/2\rfloor<M-1) for (t\ge5). Equation (4) gives the necessary divisibility.
* For the (R(A_s^R-A_s)) part, approximate the harmonics modulo (2^{t-2}). The per-summand error is divisible by (2^{t+m}), since (2^{m+2}\mid A_s^R-A_s). In variable (x) the resulting polynomial has coefficient loss at most (c_{t-2}=1+\lfloor\log_2(t-2)\rfloor\le t-3). By the induction hypothesis the functional on this polynomial is divisible by (2^{2t+m-3-c_{t-2}}\), hence by (2^{t+m}).

Only the homogeneous term in (5) remains. Its weight is (f(2x-1)+f(2x+1)=4Q(x)), where (Q\in\mathbb Z[X]) and (Q(X)\equiv X\pmod2). Indeed, only odd powers (x^i) occur, the linear coefficient is (4j), and all higher odd coefficients are multiples of 16. The induction hypothesis yields
$$
 D_t(f)\equiv4D_{t-1}(Q)\equiv2^{2t+m-1}\pmod{2^{2t+m}}.
$$
This completes (2).

## 5. From weighted moments to the unsigned sum

Now take (t=q\ge4), (N=2^q,M=N/2), with the preceding (A_s,V_s,x), and (d=2s+1=x+M). Because (R) is odd, the unsigned sum is exactly
$$
 F_q(R)=\sum_{s=0}^{M-1}A_s^R(V_s^R-V_{s+1}^R).
$$
For (R=1) it is (2^{N-1}). Work modulo (2^{3q+m-2}). Subtract the (R=1) formula and expand about (V=1) as in (5). Terms of order (i\ge3) vanish since ((i-3)q+2\ge v_2(i(i-1))) for (q\ge4). Using (V_s-V_{s+1}=NV_s/d), (V_s\equiv1-NH_s\pmod{N^2}), and (v_2(RA_s^R-A_s)\ge m), the first-order term is
$$
 N\sum_s\frac{R(A_s^R-A_s)+hA_s}{d}
 -N^2\sum_s(R(A_s^R-A_s)+hA_s)H_s/d. \tag{6}
$$
The quadratic term, by (V_s-1\equiv-NH_s\pmod{N^2}), is
$$
 -N^2\binom R2\sum_s A_s^R(2H_s/d+1/d^2). \tag{7}
$$
The errors have valuation at least (3q+m-1), since (v_2(\binom R2)=m-1).

We dispose of the unwanted parts of (6) and (7).

* The ordinary signed sum \(\sum_s A_s/d=\int_0^1(1-z^2)^{M-1}\,dz=2^{2M-2}(M-1)!^2/(2M-1)!\) has valuation (2M-1-q\ge2q-2). The integral evaluation follows from integration by parts (or the elementary beta integral); factorial valuations follow from (v_2(n!)=n-s_2(n)). Therefore its multiple (Nh) vanishes.
* For (L=q-2), approximate (H_s/d) by the product of the polynomials of Section 2, modulo (2^L). The degree in (s) is at most (2L-1<M-1); (4) gives (v_2(\sum A_sH_s/d)\ge L). Its coefficients in (x) have loss at most (c_L). By (2) at (q-1) and the per-summand divisibility (2^{m+2}), the sum with (A_s^R-A_s) has valuation at least
$$
 \min(m+2+L,\;2q+m-3-c_L)\ge q+m-2,
$$
since (c_L\le q-1). Thus the second term of (6) vanishes.
* For (L=q-1), do the same for (2H_s/d+1/d^2); the degree is at most (2L-1=2q-3<M-1), coefficient loss at most (c_L\le q-1). The sum with (A_s) has valuation at least (q-1); the sum with (A_s^R-A_s) has valuation at least \(\min(m+2+L,2q+m-3-c_L)\ge q-1\). Hence (7) vanishes too.

The remaining term of (6) is (NR\sum_s(A_s^R-A_s)/d). Use
$$
 1/d=1/x-M/x^2+M^2/(x^2d).
$$
The even-weight middle term sums to zero by reflection; the last term is zero modulo (2^{2q+m-2}) because (M^2(A_s^R-A_s)) is divisible by (2^{2q+m}). For the first term, since (x) is odd, modulo (2^{2q-4}) its reciprocal equals a positive odd power (x^j) (take (j=2^{2q-6}-1), using the odd-unit power congruence). The per-summand divisibility (2^{m+2}) absorbs the approximation error modulo (2^{2q+m-2}). By (2) at (q-1),
$$
 \sum_s (A_s^R-A_s)/d\equiv2^{2q+m-3}\pmod{2^{2q+m-2}}.
$$
Multiplication by (NR) gives precisely (2^{3q+m-3}\pmod{2^{3q+m-2}}), proving (1).

## 6. Reproducibility and status

The [checker](sims/verify_binary_agent69.py) certifies the two finite induction bases and tests the final congruence on independent finite instances, including the equality and saturation regimes and exponents much larger than the source's tested range. The infinite proof does not rely on those latter regression tests. No external theorem beyond elementary binomial and finite-difference identities and factorial valuations is needed.

This is a complete negative answer to the fixed-threshold conjecture and a complete determination of when its proposed equality holds. Independent mathematical reviews and a source/literature check remain pending. The equality-case exact valuation beyond the strict lower bound is not asserted.
