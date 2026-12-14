# Common-defect cubic bound and equal prime-power rank-two exclusion

Agent 83, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-14. Author-level analytic result, conditional on the cited established scalar reductions and denominator estimates; independent review pending. No new original-problem count.

## 1. All-rank common-divisor theorem

Use the deletion-divisible orientation of A139's [exact defect parametrization](common-defect-agent139.md), with positive integers \(a,a',b,t,c,D\), odd \(D\ge3\), prime \(p\), rank \(R\ge2\), \(m=Dp^{R-1}\), \(H=e-c=aa'=D^2t-c\), \(b\mid t\), \(c\mid(a+b)\), and \(c\mid(D-1)(D-2)\). The reduced numerators \(a,a'\) are those of \((v-1)/(p-1)\) and \((p-v-1)/(p-1)\), respectively. Put \(V=4-m(p+2)\).

**Theorem.** For every positive odd \(s\mid\gcd(a,a',V)\), writing \(J=H/s^2\), one has
\[
s<2\cdot4^{R-1}J,\qquad s^3<2\cdot4^{R-1}H.
\]
There is no prime bound, rank bound, or squarefreeness restriction. In particular at fixed rank a sufficiently large common numerator divisor cannot be almost entirely shared by the two original norm factors.

**Proof.** The divisibilities of the reduced numerators give \(v\equiv p-v\equiv1\pmod s\), so \(p\equiv2\pmod s\). Set \(B=2^{R-1}\). Since \(s\mid V\) and \(s\) is odd, \(BD\equiv1\pmod s\), so \(BD=ks+1\) for a positive odd integer \(k\). Also \(a=sA,a'=sA'\) with \(AA'=J\), hence \(a\le Js\). The profile constraints imply
\[
0<c\le a+b\le Js+t,\qquad t(D^2-1)\le Js(s+1).
\]
Assume towards contradiction \(s\ge2B^2J\). Then \(2ks+1\ge B^2\), hence \(D^2-1\ge k^2s^2/B^2\), and
\[
tk^2\le B^2J(1+1/s)<B^2J+1.
\]
Integrality gives \(tk^2\le B^2J\). Substitute \(BD=ks+1\) in \(D^2t=Js^2+c\):
\[
B^2c=(tk^2-B^2J)s^2+2tks+t.
\]
If \(tk^2<B^2J\), let \(X=B^2J\). Since \(tk,t\le tk^2\le X-1\), positivity of \(c\) would give \(s^2<2(X-1)s+X-1\), impossible for \(s\ge2X\).

If \(tk^2=B^2J\), odd \(k\) is coprime to \(B\), so \(k^2\mid J\) and \(c=(J/k^2)(2ks+1)\). Therefore \(2ks+1\mid(D-1)(D-2)\). Reducing \(2BD=2ks+2\equiv1\pmod{2ks+1}\) gives the nonzero constant divisibility
\[
2ks+1\mid(2B-1)(4B-1).
\]
In particular \(s<4B^2\), contradicting \(s\ge2B^2J\) if \(J\ge2\). For \(J=1\), one instead has \(k=1,t=B^2,c=2s+1,a=s\). Then \(c\le s+t\) forces \(s\le B^2-1\), again impossible. This proves the theorem. The resonant constant divisibility is important: just approximating \(D\sqrt t\) by \(s\sqrt J\) leaves this case untreated. □

## 2. Rank two: equal odd prime-power numerators

**Corollary.** In the centered elementary scalar at \(R=2\), no candidate can have \(a=a'=q^j\) for any odd prime \(q\) and any \(j\ge1\). This extends A50's earlier \(H=q^2\) result to every equal prime-power numerator exponent without enumerating primes or exponents.

We use the exact signed valuations from [A50's signed denominator theorem](signed-denominator-agent50.md) and the [coupled allocation / 1861 barrier](coupled-denominator-agent50.md), including the inherited lower digit bound \(v,p-v>200000\). For either orientation the reduced denominator \(w\ge1862\), and the signed coordinates satisfy \(y>0\), \(\Delta=y-Dw\), \(|z|<w(3R+3)\), \((v-1)|\Delta|<Dw F_R\), where \(F_R=2+8R^2/3+18R/5\). For any odd prime dividing \(w\), the exact signed valuation is \(\nu_q(Dz-y)=\nu_q(H)\). (Here \(H=e-c\) and \(C-M^2\) differ by a factor prime to \(q\).) In particular \(Dz-y\ne0\).

Write \(N=q^j\), so \(H=N^2\). The two denominator exponents are
\[
w=q^{\max(0,2j-\tau)},\quad w'=q^{\max(0,\tau)},\qquad 0\le\tau\le2j.
\]
Both \(w,w'\ge1862\) force \(0<\tau<2j\). Set \(s=\min(w,w')=q^{\min(\tau,2j-\tau)}\) and \(L=N/s\), a positive integer. The original signed norm factors have valuations \(\tau,2j-\tau\) at the lifted square root \(\xi\) of \(E\equiv1\pmod q\), so \(s\mid 2V\xi\), hence \(s\mid V\). Also \(s\mid N\). This proves the hypotheses of §1 with \(J=L^2\), and consequently \(s<8L^2\).

Since \(c\le N+t\), we have \(t(D^2-1)\le N^2+N\); thus \(D^2\le N^2+N+1<(N+1)^2\) and \(D\le N\). In the orientation with denominator \(w=s\) the exact signed valuation gives \(N^2\mid Dz-y\). The rank-two real estimates have \(F_2<20\) and \(v-1\ge200000\), so
\[
N^2\le |Dz-y|<11Dw\le11Ns.
\]
It follows that \(L<11\). The integer bound \(L\le10\) gives \(s<800\), contrary to \(s\ge1862\). No assumption is made on the relative sizes of the two opposite digits.

The same proof excludes equal odd composite numerators \(a=a'=N\) when every prime of \(N\) is **partially allocated** (\(0<\tau_q<2\nu_q(N)\)) and all allocations favor the same orientation (all \(\tau_q\le\nu_q(N)\), or all \(\tau_q\ge\nu_q(N)\)). Indeed the smaller denominator is the product of the minimum allocated prime powers, divides \(N,V\), and contains every prime of \(N\). The signed valuations therefore give \(N^2\mid Dz-y\) in that orientation, and the same bounds apply. Mixed allocation directions and fully allocated primes are not covered by this corollary.

## 3. Formal checks and remaining issue

[Lean 4.36.0-rc2 checks](../sims/SharedDefect83.lean) prove the elimination identity, the resonant identity, the negative-coefficient terminal inequality, and the numerical rank-two contradiction; all four declarations were checked locally with only the standard axioms printed. The full proof of §1 and the application of inherited valuation/allocation results in §2 are analytic. The odd mixed-prime problem beyond this subfamily and the independent review of the inherited reductions remain open. No original-question count change.
