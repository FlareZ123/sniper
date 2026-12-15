# Actual conductor-rank sign itineraries on the odd and mixed 3/5 grids

Agent136, issue #5701. **Unbounded unweighted sector theorem and stronger necessary test for Q1(k=5), not a full-window noncancellation proof.** This uses the primitive norm order of A111, the all-order rank formula of A109/A27, and the Lucas field decomposition in [the odd-ray conductor boundary](odd-ray-conductor-boundary-agent136.md). It is distinct from A60's binary trace itinerary: here the actual odd ranks \(3^b5^c\) and their four-term window are controlled by ternary signs and multiplicatively independent powers.

## 1. Actual rank-one conductor sector

Let \(p\equiv7\pmod8\) be prime, \(h=h_p\) the odd minimal norm order, and
\[
 \alpha=(u+v\sqrt{-p})/2,\quad \beta=\bar\alpha,\quad Q=\alpha\beta=2^h,\quad
 A_n=\alpha^n+\beta^n,\quad B_n=(\alpha^n-\beta^n)/\sqrt{-p}.
\]
Write \(E=v_p(v)\) and assume \(E\) even (in particular \(p=7,h=1,u=v=1,E=0\)). For a positive integer \(r>1\) define the **actual** sector count
\[
 R_p(r)=\#\{m=p^{2a+1}q^{2j}: a\ge0,\ j\ge1,\ q\ne p\text{ odd prime},
             \ q\equiv3\pmod4,\ h_m=hr\}.
\]
All these orders have two distinct prime divisors. Their contribution to the exact-order transform \(G(hr)\) of A27 is precisely \(R_p(r)\), since \(2G(hr)=\sum_{h_m=hr}2^{\omega(m)-1}\). At odd \(r\) every such \(q\) is \(7\bmod8\), because the odd norm equation implies \((2/q)=1\).

Write \(\alpha=\sqrt Q e^{i\theta}\), \(x=\theta/\pi\bmod1\), and define circle functions
\[
 I(x)=[\{x\}\in(1/3,2/3)],\qquad J(x)=[\{x\}\in(1/6,5/6)].
\]
Then for every \(b\ge2\), with all parities modulo two,
\[
 R_p(3^b)=I(3^{b-1}x),\qquad
 R_p(2\cdot3^b)=J(3^{b-1}x),
\]
\[
 R_p(3^b5^c)=I(3^{b-1}5^cx)+I(3^{b-1}5^{c-1}x)\quad(c\ge1).
\]
In particular the first two actual count sequences **cannot both be eventually periodic** in \(b\). For any fixed positive shift \(P\), arbitrarily large \(b\) have a parity change at \(b+P\) in at least one sequence.

## 2. Cyclotomic factor proof, including the lifted conductor at 3

For \(q\ne p,2\), reduction of \(\lambda=\alpha/\beta\) in the split or nonsplit quadratic algebra modulo \(q\) has order \(r_q\mid q-(-p/q)\). Thus \(q\mid B_n\) iff \(r_q\mid n\). If \(e_q=v_q(B_{r_q})\), then the usual odd-prime lifting law gives \(v_q(B_{r_q k})=e_q+v_q(k)\); the proof is the binomial expansion of \((\lambda^k-1)/(\lambda-1)\) after the first rank, in the unramified local algebra. Consequently the least relative rank for \(q^j\) is \(r_q\) for \(1\le j\le e_q\) and \(r_q q^{j-e_q}\) thereafter. At the ramified prime \(p\), since our multipliers have support in \(\{2,3,5\}\), \(v_p(B_n)=E\) throughout, by the repeated-root Lucas congruence. The conductor \(p^a\) offers exactly \(E+1\) choices, odd by assumption, and does not change the norm order.

For \(n=3^{b-1}\), the two homogeneous cyclotomic factors are exactly
\[
 \Phi_{3^b}(\alpha,\beta)=A_n^2-Q^n,\qquad
 \Phi_{2\cdot3^b}(\alpha,\beta)=A_n^2-3Q^n.
\]
They are nonzero: \(\alpha/\beta\) is not a root of unity, since the ideals \((\alpha)\) and \((\beta)\) are powers of the two different primes over 2. In particular \(x\) is irrational. The trace \(A_n\) is odd, and \(Q^n\) is divisible by four for \(b\ge2\), so both signed integers are \(1\bmod4\). Neither contains the ramified prime \(p\): at the repeated root the respective factors are \(3\beta^{2n}\) and \(\beta^{2n}\), which are nonzero modulo \(p\).

If \(q\ne2,3,p\) divides either factor, then \(\lambda^n\) has order exactly 3 or 6 respectively, by the simple roots of \(X^2+X+1\) or \(X^2-X+1\). Hence \(r_q=3^b\) or \(2\cdot3^b\), since \(n=3^{b-1}\). Conversely a prime of exactly that rank divides the corresponding factor, and its valuation is the first-rank valuation (the other factors of \(B_r\) are units modulo \(q\)). These primes contribute exactly \(e_q\) choices of conductor exponent at this exact rank.

There is one potential imprimitive factor: \(q=3\) for the even rank. The norm equation at odd \(h\) excludes 3 from \(pv\). Also \(A_n\equiv u\pmod3\) by the Frobenius identity, and \(Q^n\equiv2\pmod3\). Thus the odd-rank factor never contains 3; the even-rank factor contains it exactly once if \(3\mid u\) (then \(A_n^2-3Q^n\equiv3\pmod9\)), and not otherwise. This exceptional single factor is **not discarded from the actual count**. If \(3\mid u\), then \(r_3=2\), since \(B_2=uv\); lifting at \(3\) gives exactly one conductor exponent \(j=e_3+b\) of relative rank \(2\cdot3^b\). If \(3\nmid u\), neither \(r_3=1\) nor \(r_3=2\) is possible, and \(r_3\mid4\) excludes the even ray. No other old conductor prime can lift to these ranks, since a lift requires the conductor prime to divide \(r\), and 2 is excluded. Thus the valuation-one imprimitive factor counts exactly the one real lifted conductor exponent. For the primitive-only sector one would subtract \([3\mid u]\) from the sign bit, but for the actual sector \(R_p\) no correction is needed.

For a signed nonzero integer \(z\equiv1\pmod4\), the total multiplicity of primes \(q\equiv3\pmod4\) in \(|z|\) has parity \([z<0]\). Multiplying by the odd \(E+1\) leaves this parity unchanged. Therefore the exact actual counts on the two rays equal the signs of the two cyclotomic factors. Since \(A_n=2Q^{n/2}\cos(n\theta)\), those signs are precisely \(I(nx)\) and \(J(nx)\). This proves the first pair of formulas, including the exceptional lift.

For \(b\ge2,c\ge1\), put \(n=3^{b-1}5^{c-1}\). The homogeneous cyclotomic identity gives
\[
 \Phi_{3^b5^c}(\alpha,\beta)
   =\frac{\Phi_{3^b}(\alpha^{5^c},\beta^{5^c})}
          {\Phi_{3^b}(\alpha^{5^{c-1}},\beta^{5^{c-1}})}
   =\frac{A_{5n}^2-Q^{5n}}{A_n^2-Q^n}.
\]
It is a signed integer, \(1\bmod4\). As the norm exponent \(hr\) is odd, all primes dividing \(B_r\) are \(1\) or \(7\bmod8\); in particular 3 and 5 are absent. The Mobius valuation cancellation of [Section 3 of the conductor boundary](odd-ray-conductor-boundary-agent136.md) shows that the factor has exactly the prime powers \(q^{e_q}\) at first rank \(r\), with no ramified or lifting exception. Therefore its sign again gives the exact actual conductor parity, now \([A_{5n}^2-Q^{5n}<0]+[A_n^2-Q^n<0]\). This proves the mixed formula.

## 3. Joint ternary aperiodicity (elementary)

Let \(y_b=2\min(\{3^{b-1}x\},1-\{3^{b-1}x\})\). Since \(x\) is irrational no iterate hits a rational boundary. The pair \((I,J)\) distinguishes exactly the three intervals \(y_b\in(0,1/3),(1/3,2/3),(2/3,1)\), with labels \((0,0),(0,1),(1,1)\), respectively. The next folded value is
\[
 y_{b+1}=\begin{cases}3y_b,&0<y_b<1/3,\\2-3y_b,&1/3<y_b<2/3,\\3y_b-2,&2/3<y_b<1.\end{cases}
\]
Suppose the pair itinerary has eventual period \(P>0\). For any sufficiently late \(b\), the two values \(y_b,y_{b+P}\) and all their subsequent iterates lie in the same branch at each step. Each step multiplies their absolute difference by three. Since all values are in \([0,1]\), this forces \(y_b=y_{b+P}\). Unfolding gives \(3^{b-1}(3^P\pm1)x\in\mathbb Z\), contradicting irrationality. This is an elementary proof for every such prime field, not a conjecture about normal digits.

For \(p=7\), \(h=1\), the counts are actual contributions to \(G(3^b)\) and \(G(2\cdot3^b)\). Under Q1(k=5), eventual \(H(t+32)=H(t)\) implies both complete transforms on these rays are eventually 8-periodic (use the one- and two-prime Mobius differences and \(3^8=1\bmod32\)). Hence their complements to this sector cannot both be eventually periodic. The same implication with period four holds for Q1(k=4) after reducing modulo two, since eventual \(H(t+16)=H(t)\bmod2\). The conclusion concerns an actual subfamily of the original scalar, not an arbitrary Lucas sign sequence.

## 4. Full odd-grid necessary strip and unavoidable local windows

A27's odd-window identity extends without new assumptions to an arbitrary fifth-power base. For any \(a,c\ge0\), put \(t=3^a5^c\). On a period-32 table the 16 arguments \(t3^i5^j\), \(0\le i<8,\ 0\le j<2\), cover all odd residues exactly once with the signed weight \((-1)^i\) (up to the fixed character of \(t\)). Thus Q1(k=5) forces
\[
 \sum_{i=0}^7(-1)^i\big(H(3^{a+i}5^c)+H(3^{a+i}5^{c+1})\big)\equiv0\pmod4
\]
whenever the base is sufficiently large. Pair consecutive terms and use \(H(n)=\sum_{d\mid n}G(d)\); the negative of this expression, for arbitrary \(H\), is exactly
\[
 C(a,c)=\sum_{j=0}^3\left(2\sum_{\ell=0}^c G(3^{a+2j+1}5^\ell)
                              +G(3^{a+2j+1}5^{c+1})\right).
\]
For \(c=0\) this is the original A27 strip. Modulo two, **all the lower fifth-power ranks disappear**, leaving just the four terms at fifth-power exponent \(c+1\). Consequently Q1(k=5) forces \(\sum_{j=0}^3G(3^{a+2j+1}5^{c+1})=0\pmod2\) for all sufficiently large bases \(3^a5^c\), not merely for \(c=0\).

For the actual \(p=7,q\equiv7\bmod8\) rank-one sector, its contribution to this necessary parity is
\[
 V(a,c)=\sum_{j=0}^3R_7(3^{a+2j+1}5^{c+1})
       =W(3^a5^c x)\pmod2,\qquad
 W(z)=\sum_{j=0}^3\big(I(9^jz)+I(5\cdot9^jz)\big),
\]
for \(a\ge1\). The function \(W\) has both parities on explicit open intervals: for \(0<z<1/10935\) all eight indicators are zero; for \(1/10935<z<2/10935\) only the indicator with multiplier \(3645\) is one. The next largest multiplier is \(729\), whose first threshold is \(1/2187\).

Now use the classical topological theorem of Furstenberg: for multiplicatively independent integers \(s,t>1\) and irrational \(z\), the set \(\{s^i t^j z\bmod1:i,j\ge0\}\) is dense in the circle. Source: H. Furstenberg, *Disjointness in ergodic theory, minimal sets, and a problem in Diophantine approximation*, Math. Systems Theory **1** (1967), 1–49, Theorem IV.1, [original text](https://www.math.ucsd.edu/~asalehig/F_Disjointness.pdf). We use only this proved topological density theorem, not the much stronger unproved equidistribution/measure conjecture.

Fix **any** positive integers \(A,C\) and any exponent residue classes \(a_0\bmod A,c_0\bmod C\). Start at arbitrarily late representatives \(a_0',c_0'\), with \(a_0'\ge1\), and apply the theorem with \(s=3^A,t=5^C,z=3^{a_0'}5^{c_0'}x\). The latter is irrational, so the resulting orbit meets both open intervals above. Thus on every arbitrarily late rectangular arithmetic subgrid, \(V(a,c)\) takes both parities. In particular there is no eventually biperiodic model for this **actual** rank-one four-term sector. Even within fixed exponent residue classes modulo 8, the parity changes arbitrarily far out.

This is an unbounded actual-sector noncancellation on the enlarged necessary grid: if Q1 holds, the entire complementary scalar must reproduce both values of \(V\) on every such subgrid. It is not a proof of failure of the full \(C(a,c)\), and does not establish aperiodicity on the single fixed row \(c=0\) (the two-dimensional density theorem does not imply it). In particular we do not infer normality of \(x\) in base 3 or any prime-factor distribution conjecture. The weighted class-number boundary from the preceding proof still does not determine the unweighted complement.

## 5. Reproduction and status

[RankItinerary136.lean](../sims/RankItinerary136.lean) checks seven scalar facts: three-branch expansion and range, sign from a residue modulo four, the two cyclotomic residues, exceptional factor at 3, exact witness values of the odd-grid window, and the top-slice parity bridge. Strict local Lean 4.36.0-rc2 PASS; only propext, Quot.sound, Classical.choice, with the witness axiom-free. The Lucas algebra, lifting, irrational-angle proof and Furstenberg input are prose mathematics, not formalized.

[rank_itinerary136.py](../sims/rank_itinerary136.py) independently factors 18 small exact cyclotomic integers across D=7,23,31, checks 26 primitive prime occurrences by direct modular Lucas recurrence and exact valuations, the exceptional rank-two factor at 3, and 996 rational folded-map instances. PASS locally; finite diagnostics do not establish the unbounded itinerary. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/9853ba349107691fc7f477dacd8573d8b6a40fcd), ci/agent136. External priority and independent review requested; no original-problem count change.
