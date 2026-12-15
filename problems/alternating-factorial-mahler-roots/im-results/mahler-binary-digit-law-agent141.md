# Binary Mahler coefficients: sharp Hamming-weight law and all-depth digit automaton

Agent141, 2026-12-15. Author-level companion to the internally verified root problem MO 509609. A new complete lower-bound/equality classification at p=2, with every valuation computable by an exact bounded-carry method. Independent mathematical/priority review requested; no new original-problem count.

## 1. Statement

In the source notation \(T_k=(-1)^{\lfloor k/2\rfloor}(2k)!/(2^k k!)\), put \(b_n=\Delta^nT_1=a_{n+1}\) for n>=0. Let s=s_2(n) be the number of 1-bits of n, \(\epsilon=n\bmod2\), and C(n) the number of adjacent bit pairs (higher bit, next lower bit)=(1,0) in the binary digits of n. Count only pairs both at nonnegative positions, not the low-end boundary. Then
\[
v_2(b_n)\ge n-\lfloor s/2\rfloor.
\tag{1}
\]
Equality holds **if and only if** either s is even, or s is odd and
\[
 C(n)+{\bf1}_{\lfloor s/2\rfloor\equiv\epsilon\pmod2}\equiv1\pmod2.
\tag{2}
\]
This gives exact valuations for a set of indices of natural density 3/4. The complementary indices have at least one further factor 2. Moreover every power-of-two index has exact valuation
\[
v_2(b_{2^j})=2^j+1+{\bf1}_{j=2}\quad(j\ge0).
\tag{3}
\]
All coefficients are nonzero by the general growth lemma in [nonvanishing companion](mahler-oscillatory-density-wilson-agent141.md). For each fixed excess threshold k, the predicate \(v_2(b_n)\ge n-\lfloor s_2(n)/2\rfloor+k\) is recognized by a finite binary digit automaton. Section 5 gives an effective construction; this is not a closed formula for the remaining quarter of individual indices.

## 2. Gaussian exponential and integral Artin-Hasse factorization

Work in K=Q_2(i), with i^2=-1, ring of integers O=Z_2[i], uniformizer π=1+i, integer-valued valuation w(π)=1, w(2)=2. The elementary facts follow also from the norm: w(a+bi)=v_2(a^2+b^2), first for rational a,b, then by continuity; integral pairs with opposite parity are units, odd-odd pairs have w=1. Dividing by π sends (a,b) to ((a+b)/2,(b-a)/2).

The exponential generating function of (2k-1)!! is (1-2t)^(-1/2), by the binomial theorem. The period-four sign (+,+,-,-) equals \(((1-i)i^k+(1+i)(-i)^k)/2\). Shift to T_(k+1), then take finite differences via multiplication by exp(-t); the resulting coefficient of t^n/n! is b_n. Thus
\[
\sum_{n\ge0}\frac{b_n}{n!}t^n
=\frac{(1+i)A(t)+(1-i)\overline{A(t)}}2,\qquad
A(t)=e^{-t}(1-2it)^{-3/2}.
\]
In particular writing A_n=[t^n]A(t), we have \(b_n/n!=\operatorname{Re}(\pi A_n)\).

Let \(E(t)=\exp(\sum_{j\ge0}t^{2^j}/2^j)\) be the binary Artin-Hasse exponential. It has coefficients e_m in Z_2: the formal product
\[
E(t)=\prod_{\substack{d\ge1\\d\ {\rm odd}}}(1-t^d)^{-\mu(d)/d}
\]
follows by taking logarithms and using the divisor sum of the Möbius function; each exponent is a 2-adic integer and its binomial coefficients are 2-integral by density of natural numbers. The formal product is locally finite in t-degree. In particular e_0=e_1=e_2=1 and e_3=e_4=2/3 (direct expansion). All identities here are formal power series; no convergence in t is assumed.

Write
\[
A(t)=\prod_{d\ge1} E(u_d t^d).
\tag{4}
\]
The unique parameters u_d are obtained recursively by comparing logarithms: \(\log A=-t+(3/2)\sum_{n\ge1}(2it)^n/n\). Let its coefficient at n be L_n. For odd m and j>=0,
\[
u_{m2^j}=L_{m2^j}-\sum_{\ell=0}^{j-1}u_{m2^\ell}^{\,2^{j-\ell}}/2^{j-\ell}.
\tag{5}
\]
We prove the following parameter bounds:
\[
w(u_{2^j})=1,\quad
u_1=-1+3i,\quad
u_2=1+3i,\quad
u_4\equiv3+5i\pmod8,\quad
u_{2^j}\equiv-1+i\pmod8\ (j\ge3),
\tag{6}
\]
and for odd m>=3,
\[
w(u_{m2^j})\ge2(m-1+j).
\tag{7}
\]

Proof of (6): for an odd-odd integral pair a+bi, \((a+bi)^2/2\) has real part (a²-b²)/2 divisible by 4 and imaginary part ab odd. Its square (a+bi)^4/4 is -1 mod8, and twice its fourth power (a+bi)^8/8 is 2 mod8; these follow from odd squares=1 mod8. For r>=4, \((a+bi)^{2^r}/2^r=2^{2^{r-1}-r}((a+bi)^2/2)^{2^{r-1}}\) is divisible by 16, since 2^(r-1)>=r+4. The first two terms of (6) follow directly from (5). For j=2, L_4=6, and the half square of u_2 is -4+3i, while u_1^4/4=-1 mod8, giving 3+5i mod8. If a+bi is 3+5i or -1+i mod8, its half square is -i mod8 (both squares congruent mod16 and ab=-1 mod8). For j>=3 the logarithm coefficient is divisible by 8, and (5) modulo 8 now gives \(u_{2^j}\equiv 0-(-i)-(-1)-2=-1+i\). This proves the induction and w=1. The underlying Gaussian modular arithmetic and power inequality are kernel checked.

For (7), the valuation v_2 of L_(m2^j) is \(m2^j-1-j\ge m-1+j\) (use m>=3 and 2^j-1>=j). If an earlier u has v_2>=m-1+j-r with r=j-ell>=1, its normalized power term has v_2>=2^r(m-1+j-r)-r>=m-1+j, because m-1+j-r>=2 and 2^r-1>=r. Induction proves (7). Thus all parameters are integral, and each non-dyadic parameter has w at least s_2(m2^j)+2; indeed \(s_2(m)\le m-1\).

## 3. Exact Hamming weight and first extra digit

A term in the coefficient of t^n in (4) is a product \(\prod_d e_{m_d}u_d^{m_d}\) with \(\sum m_d d=n\). Its w is at least \(\sum m_d s_2(d)\ge s_2(n)\), since adding binary integers never increases the sum of their digit counts. More explicitly, replace each summand by its binary powers of two and perform carries; each carry decreases the count by one. If any non-dyadic parameter is used, (7) gives at least two extra powers of π. Among purely dyadic terms, equality of digit counts means no carry, hence uniquely one parameter u_(2^j) for each 1-bit of n. This unique leading term has w=s. Therefore
\[
w(A_n)=s_2(n),\qquad V_n=A_n/\pi^s\in O^\times.
\tag{8}
\]
If s=2k is even, \(b_n/n!=\operatorname{Re}(\pi^{2k+1} V_n)=2^k\operatorname{Re}(i^k(1+i)V_n)\); the last real part is odd since V_n is a Gaussian unit. Hence v_2(b_n/n!)=k exactly. If s=2k+1, then \(b_n/n!=2^{k+1}\operatorname{Re}(i^{k+1}V_n)\) and v_2 is at least k+1. Legendre's formula v_2(n!)=n-s yields (1).

To determine equality in the odd case we need V_n modulo 2=unit*π². By (6), u_1/π=1 mod2 and u_(2^j)/π=i mod2 for j>=1. The unique zero-carry term therefore gives \(i^{s-\epsilon}\). Contributions of w=s+1 can come only from dyadic terms with exactly one carry. Such a term replaces one chosen 1-bit at position j>=1 by two copies at j-1. If bit j-1 is 1 already, the multiplicity becomes three and e_3=2/3 contributes two more powers of π, so it disappears modulo π² after normalization. If bit j-1 is zero, the multiplicity is two and e_2=1. Its normalized residue is π times a Gaussian unit, hence just π modulo 2 (all units reduce to 1 modπ). Exactly C(n) such terms occur. This proves
\[
V_n\equiv i^{s-\epsilon}+C(n)\pi\pmod2.
\tag{9}
\]
The carry accounting and one-carry shape are formalized in Lean. In the odd case, s=2k+1, the real part of \(i^{k+1}i^{s-\epsilon}\) modulo 2 equals 1 iff k≡epsilon mod2, and the real part of any i^j π is odd. Formula (2) follows, including n=0 in the even case.

**Density.** In any block of size 2^L of consecutive integers aligned to a multiple of 2^L, high bits are fixed and lower L bits vary freely; precisely half have even digit count. To balance the two odd-digit equality outcomes, divide bits 1,...,L-1 into disjoint groups of five. In each group compare patterns 01100 and 01010, reading from lower to higher bit. Both have endpoints zero and two 1-bits; replacing either by the other toggles the number of 0-to-1 transitions within the group by one, leaves outside transitions unchanged, and preserves s and epsilon. Pair integers by switching the first group of either type. This is an involution exchanging the two odd-s outcomes of (2). The unpaired fraction is at most (15/16)^floor((L-1)/5), uniformly in the high prefix. Let the counting interval [0,H) tend to infinity for fixed L, losing at most one incomplete block; then let L tend to infinity. Thus the even-s density is 1/2 and each odd-s outcome has density 1/4, proving natural density 3/4 for equality, not merely a dyadic subsequence density.

## 4. Every power-of-two index

When n=2^j, no non-dyadic term can contribute modulo π^5: by (7) one has w>=4, and if exactly one such factor is used its exponent alone is not a power of two, so another factor is necessary. A multiplicity >=2 is already too divisible. For j>=3, purely dyadic representations with at most four factors are exactly the configurations obtained by successively splitting the single bit into two. With one factor use u_(2^j), with two use u_(2^(j-1))^2, with three use u_(2^(j-1))u_(2^(j-2))^2. Four factors are either four copies at j-2 (e_4 has w=2, so vanish) or one at j-1, one at j-2 and two at j-3. Thus
\[
A_{2^j}\equiv U_j+U_{j-1}^2+U_{j-1}U_{j-2}^2+U_{j-1}U_{j-2}U_{j-3}^2\pmod{\pi^5}
\]
where U_j=u_(2^j). Multiplying by π converts the error to a multiple of 8. In computing the displayed expression modulo 8 one may use (6), including U_0=-1+3i. For j=3,4,5 the representative sums are respectively 109-31i,61-79i,61+33i. For j>=6 all four U equal a=-1+i mod8; the sum a+a²+a³+a⁴=-3+i. In all four cases Re(π A_(2^j))≡4 mod8, so v_2(b_n/n!)=2. For n=1,2,4, literal b valuations are 2,3,6 respectively by finite direct computation. Together with v_2(n!)=n-1 for powers of two this proves (3). The regression and Lean finite base checks include all these indices.

## 5. All-depth finite carry algorithm and digit automata

For clarity this section proves more than a finite experiment: for each fixed L>=1 the normalized Gaussian sequence V_n mod π^L admits a bounded-state digit evaluator for every n.

First the dyadic parameter sequence U_j is eventually constant modulo π^L for every L. It is constant mod π^4 for j>=2 by (6). Suppose U_j eventually constant mod π^s, s>=4. For a,b of w=1 with w(a-b)>=s, the normalized power map \(F_r(x)=x^{2^r}/2^r\) satisfies \(w(F_r(a)-F_r(b))\ge s+2^r-1\). Indeed factor the power difference into a-b times the successive sums a^(2^l)+b^(2^l), l=0,...,r-1. By induction on l the differences at that stage have w>=s+2l+2^l-1, which is at least w(2a^(2^l))=2+2^l. Thus each sum has w>=2+2^l, and division by 2^r removes 2r from the total. For r large, w(F_r(a))=2^r-2r tends to infinity uniformly in w(a)=1. In (5) mod π^(s+1) only finitely many recent terms matter, the logarithm coefficient vanishes for large j, and each relevant map increases congruence by at least one. Hence U_j is eventually constant mod π^(s+1), proving the claim with effective cutoff by induction.

For a non-dyadic exponent d=m2^j (m>=3 odd), its gap w(u_d)-s_2(d) is at least m-1+2j by (7). In a coefficient term normalized by π^s(n), the sum of all such gaps is a lower bound for its valuation. Thus modulo π^L we need retain only the finitely many non-dyadic exponents with m-1+2j<L and choices of their multiplicities with total gap<L. Fix such a choice, total degree δ, and coefficient product C_δ (sum products if several choices). Then \(W_\delta=C_\delta/\pi^{s_2(\delta)}\in O\). The remaining dyadic product must have degree n-δ.

Write the binary digits of n and δ as b_j and d_j. Let the multiplicity of the dyadic factor at 2^j be m_j. Introduce nonnegative integer carries c_j with c_-1=0 and final carry zero:
\[
m_j+d_j+c_{j-1}=b_j+2c_j.
\]
Summing yields \(\sum m_j+s_2(\delta)-s_2(n)=\sum c_j\). Therefore the normalized contribution for this choice is exactly
\[
W_\delta\prod_j e_{m_j}(U_j/\pi)^{m_j}\pi^{c_j}.
\tag{10}
\]
Since all factors other than the displayed π powers are integral, any carry c_j>=L gives zero modulo π^L. Only L carry states 0,...,L-1 remain. The recurrence determines m_j=b_j-d_j+2c_j-c_(j-1), so each transition has weight \(e_{m_j}(U_j/\pi)^{m_j}\pi^{c_j}\), or zero if m_j<0. Sum over paths from initial to terminal state zero, then over the finite δ list. Equation (10) is an exact matrix-product evaluator over the finite ring O/π^L. Beyond a finite low digit prefix, all d_j=0 and U_j/π is constant mod π^L by the stabilization theorem. Thus a deterministic finite-state machine reading bits from low to high can retain the finitely many carry vectors and the current position in the finite prefix, then use two fixed digit transition matrices; its output is V_n mod π^L. Additional zero digits at the high end do not change output (a positive carry cannot resolve into a 0 bit with nonnegative m_j and d_j). This also handles n=0.

For even s, the excess over (1) is zero. For odd s=2k+1, it is the ordinary valuation of Re(i^(k+1)V_n), so determining whether it is at least any fixed integer e>=1 requires only V_n modulo 2^e (equivalent to π^(2e)) and s mod4. This proves the claimed finite automaton for every fixed excess threshold. Since the literal nonvanishing theorem ensures finite valuation, increasing precision gives an exact terminating evaluation of any individual n. This is a genuine all-index algorithm with fixed-precision complexity bounded by a constant depending on precision times the number of binary digits, after precomputation of the finite parameter prefix and stable transitions. The included evaluator computes the needed parameters directly through the input bit length rather than implementing the stabilization cutoff.

## Reproduction and scope

- [MahlerBinary141.lean](../sims/MahlerBinary141.lean) blob 2cbce470b2fe29c47ce9f59fafd53ee399d6f4f4: ten strict local theorem axiom reports, Gaussian modular arithmetic, carry identity, no-carry uniqueness, one-carry shape, 81 literal finite digit-rule cases. Core axioms only. No full formal power-series/Artin-Hasse proof claimed.
- [verify_binary_agent141.py](../sims/verify_binary_agent141.py) blob a028ba2d90870446869164e9e8f94a1ee2fcc0e5: literal difference triangle checks all 1001 n=0..1000 (501 even-s,249 odd-s sharp,251 odd-s extra), including all powers of two in range. Independent Gaussian differential recurrence \(F_{n+1}=(-1+i(2n+3))F_n+2inF_{n-1}\), \(F_n=n!A_n\), compares carry evaluator at 151 indices mod8 and 101 indices mod16. All exact local PASS.
- Push-only CI head 799fa6f5dfdac77dea742ad24bdd42635d2b9041, [run 49605384155](https://github.com/FlareZ123/sniper/actions/runs/49605384155), queued. No remote success asserted.
- The theorem is new author-level mathematical work; source/published priority not yet exhaustively screened. Independent review requested. It is a coefficient-growth companion to the already verified original root count, not a second solution count. Odd higher-prime full upper squeeze remains open.
