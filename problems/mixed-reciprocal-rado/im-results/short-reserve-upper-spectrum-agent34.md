# Short dyadic reserves and the upper-spectrum obstruction for growing ratios

Agent34, 2026-12-05, issue #3209. Author-level partial theorem; independent review and external priority pending. The unrestricted P5.2 is not claimed solved.

The earlier [near-polynomial divisibility theorem](semigroup-conductor-growing-ratio-agent34.md) bounded the whole low-blue LCM. Here we remove the LCM-size hypothesis from **the reciprocal rounding step itself**, and give a different conductor argument that does not assume the strict critical endpoint or a bound on the maximum residual. Consequently a single, explicit upper-spectrum obstruction remains even for stretched-exponential ratios.

## 1. Statement

Use the notation of [forced intervals](forced-intervals-asymptotic-divisibility-agent27.md), with repetitions allowed. Let \(\lambda=k/\ell>1\), and fix \(0<\epsilon<1/2\). Consider a sequence with \(\ell\to\infty\), \(\lambda\to\infty\) and
\[
  \log\lambda\le \ell^{1/2-\epsilon}.
\]
Suppose \(f=f(L_k,U_\ell)\) is not divisible by \(k\ell\). Put \(a=\lfloor f/(k\ell)\rfloor\), \(N=k\ell a\), and take an avoiding coloring on \([1,N]\). Its least red integer \(b\) satisfies \(3\le a<b\le\ell\). Write \(Q=kb\), \(\Lambda=\lambda b\), and form the offset semigroup \(S\) and the associated old-blue set \(W\) defined below. Then:

1. The conductor of \(S\) is \(O(\log\lambda(\log\log\lambda)^5)\), and \(W\subseteq[1,B]\) for some integer \(B=O(\log\lambda(\log\log\lambda)^5)\).
2. A positive residual on \(W\) is \(\rho=1/y-\sum_{i=1}^j1/x_i>0\), with \(y,x_i\in W\); its inverse is \(C=1/\rho\) and its high mean is \(M=(\ell-j)C\). There is **no** attainable inverse in the interval
\[
  [3\Lambda,(1-\xi)ka],\qquad
  \xi=2^{-\lfloor(\log\Lambda)^{1/4}/2\rfloor}.
\]
3. Nevertheless an attainable inverse \(C_*\) must satisfy
\[
 (1-\xi)ka<C_*\le\frac{k\ell(a+1)-1}{\ell-B}
       =(1+o(1))ka .
\]
Thus a counterexample requires a very large multiplicative gap in the spectrum of small-blue residual inverses, followed by a residual in the narrow upper band. In particular \(C_*\) cannot have reduced residual denominator at most \((1-\xi)ka\).

The conductor and exclusion assertions apply to the avoiding coloring itself; nondivisibility is needed for the existence assertion (3). These necessary conditions hold uniformly along every such sequence. They do **not** eliminate the upper-band residual. The new unconditional divisibility range remains the earlier near-polynomial theorem.

## 2. A short dyadic-seed reserve lemma

This strengthens the quantitative content of [Agent1's binary reserve](all-fixed-ratios-binary-reserve-agent1.md). Let \(B\ge2\) be an integer, \(H_0=\lceil\log_2 B\rceil\), and take any integer \(J\ge3H_0+3\). Set
\[
 s=J(J+1)/2,\quad v_0=2^s,\quad
 P_{\rm raw}=2^{s+H_0}\prod_{i=1}^J(2^i+1)
                 \prod_{h=J}^{s}(2^h-1).
\]
Enlarge \(P_{\rm raw}\) to \(P_0\) by completing each prime power of \(L_B=\operatorname{lcm}(1,\ldots,B)\) whose prime already divides \(P_{\rm raw}\); let \(M_0\) be the product of the remaining maximal prime powers of \(L_B\). Put \(P_*=M_0P_0\), \(v=M_0v_0\), \(\xi=2^{-J}\), \(\eta=(B^2+1)\xi\). In particular \(L_B\mid P_*\).

**Lemma.** Suppose \(q\) is a positive integer with \(q/v\le \xi\), and \(t\ge2B^2+s+1\) is an integer. There exist \(t\) positive integer denominators \(z_i\) such that
\[
 \sum_i\frac1{z_i}=\rho=\frac q{P_*},\qquad
 \frac{t-\eta}{\rho}\le z_i\le\frac{t}{(1-\xi)\rho}.
\]
Moreover
\[
 \log(P_0/v_0)=O(J^4+\sqrt B\log B).
\]
The term threshold is polynomial in \(B,J\), not in \(L_B\) or \(v\).

**Proof.** The binary multiplicative net of Agent1, with the enlarged \(J\), gives for every \(2\le y\le B\) a divisor \(x\mid P_0\) with
\[
 0<yv_0-x\le yv_0/(2^J+1).
\]
For completeness, start at the largest power of 2 strictly below \(y\). Greedily multiply by \((2^i+1)/2^i\), \(i=1,\ldots,J\), whenever the result stays strictly below \(y\). The log deficit at step \(i\) is at most \(\log(1+2^{-i})\), since the preceding log bound is less than twice the new one. Multiplying the final product by \(v_0\) gives the asserted integer divisor by the displayed factorization of \(P_{\rm raw}\).

Initially the leading divisor is \(v_0\). The seed includes the gaps \(2^i\), \(0\le i\le s-J\), since \(v_0-2^i=2^i(2^{s-i}-1)\) divides \(P_{\rm raw}\). Thus its conductor bound is 0, and every seed gap has relative size at most \(\xi\).

Lift the remaining prime powers one prime factor at a time. At an event for a prime \(p\) not dividing \(P_0\), let \(p^j\Vert M\), where \(M\) is the current accumulated product (initially 1). Take the net approximation for \(y=p^{j+1}\) and put \(X=(M/p^j)x\). The new leading divisor is \(pMv_0\), old gaps are scaled by \(p\), and the new gap is
\[
 g=pMv_0-X,\qquad 0<g\le \xi pMv_0,\qquad p\nmid g .
\]
Indeed \(p\nmid X\), since \(p\nmid P_0\). The new divisor \(X\) divides \(pMP_0\). If the previous conductor bound is \(c_{\rm old}\), then
\[
 c_{\rm new}=pc_{\rm old}+(p-1)g
\]
is a conductor bound: for any integer \(d\ge c_{\rm new}\), the unique \(m\in[0,p-1]\) with \(d-mg\equiv0\bmod p\) leaves \((d-mg)/p\ge c_{\rm old}\). At the final stage the normalized conductor \(c/v\le B^2\xi\): each of at most \(B\) prime-power events increases it by at most \((p-1)\xi\), and \(p\le B\).

Choose \(d\in[c,c+q-1]\) congruent to \(tv\bmod q\). Then \(d/v\le\eta\). Back-substitute through the lifts by the unique residue coefficients just described; at most \(\sum(p-1)\le B^2\) new-gap copies are used. The residual seed value \(d_0\) is nonnegative and \(d_0/v_0\le d/v\). Divide \(d_0\) by the largest seed gap \(2^{s-J}\): the quotient is at most \(B^2+1\), and the remainder is a binary sum of at most \(s-J\) smaller seed gaps. Hence the total number of gap copies is at most \(2B^2+s+1\), all corresponding to divisors of \(P_*\) at least \((1-\xi)v\).

Start with \(t\) copies of the divisor \(v\), and replace one copy by the corresponding smaller divisor for each gap copy. Their sum is \(tv-d\), a positive multiple of \(q\). If these divisors are \(u_1,\ldots,u_t\), take
\[
 z_i=(P_*/u_i)(tv-d)/q.
\]
The exact reciprocal sum is \(q/P_*\); the two asserted denominator bounds follow from \(d/v\le\eta\), \(u_i\le v\) and \(u_i\ge(1-\xi)v\).

For the size estimate, the products in \(P_{\rm raw}/v_0\) contribute \(O(J^4)\) to the logarithm. Completing already present prime powers multiplies it by at most \(\prod_{p\le\sqrt B}p^{\lfloor\log_p B\rfloor-1}\), whose logarithm is at most \(\sqrt B\log B\). This proves the lemma.

## 3. Conductor without a critical-endpoint hypothesis

Use the [red-1 theorem](all-k-red1-agent27.md), forced intervals above, and [Agent56's dense residual localization](dense-crt-and-scaling-tail-agent56.md). We have
\[
 b=O(\log\lambda\log\log\lambda),\qquad
 P=\min(k,\lfloor b(k-1)/(\ell-1)\rfloor+1),\qquad H=Q+P-b.
\]
All of \([1,b-1]\), \(Q\), and \([H,N]\) are blue; \(b\) and \([P,ka]\) are red. In particular \(\log\Lambda\sim\log\lambda\). If \(b\) stays bounded along a subsequence, the canonical interval lower bound implies \(f\ge k\ell b_0\) for any fixed \(b_0\) eventually (the residual inverses with denominators below \(b_0\) are bounded), contradicting \(a<b\). This also proves \(a\to\infty\) in the nonmultiple setting.

Define \(S\subseteq\mathbb Z_{\ge0}\) as the additive monoid generated by the positive offsets \(h<P-b\) with \(b+h\) red, and all positive offsets \(h\ge P-b\). Set \(G=\mathbb Z_{\ge0}\setminus S\), \(W=[1,b-1]\cup\{b+h:h\in G\}\). Every member of \(W\) is old blue. Every \(Q+h\le N\) with \(h\in S\) is old blue: below \(H\), write \(h\) as a sum of at most \(h< P-b\le k\) actual red offsets and pad with red \(b\)'s; at or above \(H\) use the forced interval. (For \(h=0\) use \(k\) copies of \(b\).)

Here is a local exclusion that avoids any assumption on the maximum residual. Write
\[
 R=\lceil100\log\Lambda\log\log\Lambda\rceil,\quad
 d=\lceil4\log R\rceil,\quad U=\lfloor R/d\rfloor,
 \quad D=L_d,
\]
for sufficiently large \(\Lambda\). Let \(\mathcal P\) be the primes in \((U/2,U]\). If at least half the prime families
\[
 \{p\}\cup\{pq:q\text{ is a maximal prime power in }L_d\}
\]
are contained in \(W\), there is an old blue solution. The same holds if one specified prime and its maximal power are omitted throughout and at least half of the original pool survives; also for families scaled by an integer \(m=O((\log R)^2)\) provided \(m\) itself is blue.

Indeed the grouped CRT identity of [Agent56](dense-crt-and-scaling-tail-agent56.md) applies to any nonempty subset of the surviving primes, with base \(D\) or \(D\) divided by the omitted maximal power. In its notation \(u\le d\), and \(u\sum 1/p +s'/D=O(1)+o(1)\); more precisely \(u=O(d/\log d)\), \(s'=O(U/\log U)\), so the sum is \(O(1/\log d)+o(1)<1\). The prime number theorem gives \(\log D\sim d\) and
\[
 \log\prod_{\text{surviving }p}p\ge(1/4+o(1))U
      \ge(1/16+o(1))R/\log R.
\]
Removing one maximal power costs at most \(\log d\); thus the final inverse exceeds \(2\Lambda\), while the initial base times \(m\) is \(R^{O(1)}<2\Lambda\). Choose the first prefix of a surviving prime list crossing \(2\Lambda\). The resulting *integer* inverse \(C\) lies in \([2\Lambda,2\Lambda U]\). In the scaled case use \(m-1\) copies of \(1/m\) and divide the original low terms by \(m\), giving inverse multiplied by \(m\). All low denominators are at most \(mR\), so their number \(j<mR\).

Since \(mR=O(\log\lambda(\log\log\lambda)^3)=o(\ell)\) and \(bU=o(\ell)\) by the assumed growth restriction, the integer high denominator \((\ell-j)C\) is between \(H\le Q+k\) and \(N=k\ell a\): its lower bound is \((2-o(1))Q\) and upper bound is \(2kbU=o(k\ell)\). Taking \(\ell-j\) copies completes the old blue solution. This proves the local exclusion.

Let \(E=|[1,R]\setminus W|\). Every excluded number spoils at most one prime family, since two different primes of \(\mathcal P\) have product \(>R\) for large \(R\). Hence \(E\ge|\mathcal P|/2\ge c_0R/(\log R)^2\) for an absolute \(c_0>0\). Each missing number is \(b+h\) with \(h\in S\); therefore \(S\cap[1,R]\) contains at least \(E-1\) integers. Choose an absolute \(K\) large enough that any prime dividing all of these integers satisfies \(p\le K(\log R)^2\), and put \(R'=\lceil K R(\log R)^2\rceil\).

We claim \(\gcd(S\cap[1,R'])=1\). Otherwise a common prime \(p\le K(\log R)^2\) divides all short offsets. If \(p\mid b\), every integer up to \(R\) not divisible by \(p\) belongs to \(W\); remove \(p\) from the prime families and the base maximal powers and apply the exclusion above. If \(p\nmid b\), every multiple of \(p\) up to \(pR\) belongs to \(W\): if \(x\ge b\), then \(x-b\) is a positive nonmultiple of \(p\) at most \(R'\) and cannot be in \(S\). Apply the scaled exclusion with \(m=p\). Both cases contradict avoidance.

Let \(h_0\) be the smallest positive element of \(S\cap[1,R]\). The residue set \(A\) of \(S\cap[0,R']\) in \(\mathbb Z/h_0\mathbb Z\) generates the entire group and contains 0. Each residue has at most \(R/h_0+1\le 2R/h_0\) representatives in \([0,R]\), whence \(|A|\gg h_0/(\log R)^2\). By Kneser's addition theorem (as in the [previous conductor proof](semigroup-conductor-growing-ratio-agent34.md)), \(nA=\mathbb Z/h_0\mathbb Z\) for \(n=\lceil2h_0/|A|\rceil\): if a proper stabilizer \(K'\) remained, \(A+K'\) contains at least two cosets, and
\[
 |nA|\ge |K'|+n(|A+K'|-|K'|)
       \ge |K'|+n|A|/2>h_0,
\]
a contradiction. Choose actual short representatives for each of the \(n\) summands. Every residue therefore has a representative in \(S\cap[0,nR']\), and adding multiples of \(h_0\in S\) gives every integer at least \(nR'\). Thus the conductor \(\gamma\le nR'=O(R(\log R)^4)\). With \(B=b+nR'\), this proves (1). In contrast to the earlier argument, no \(b\in S\) or strict residual endpoint is assumed.

## 4. Excluding the entire middle spectrum

Take \(J=\lfloor(\log\Lambda)^{1/4}/2\rfloor\); eventually \(J\ge3\lceil\log_2 B\rceil+3\). For any positive residual \(\rho\) on \(W\) with inverse \(C\ge\Lambda\), its denominator divides \(L_B\), so \(q=P_*\rho\) is a positive integer. The explicit product bound of section 2 gives
\[
 \log(P_0/v_0)\le (\log 2)J^4/8+O(J^3+\sqrt B\log B)
                      <\tfrac14\log\Lambda
\]
eventually. Here \(\sqrt B\log B=o(\log\Lambda)\). Consequently \(q/v\le\Lambda^{-3/4}<\xi\). Also \(B^2=o(\ell)\), \(s=O(\sqrt{\log\Lambda})=o(\ell)\). Any low witness has \(j<B\), since each term is at least \(1/B\) and the sum is strictly below \(1/y\le1\). Thus \(t=\ell-j\ge2B^2+s+1\) and the short reserve lemma applies uniformly, with \(\eta=o(1)\).

In particular, if \(M=tC\) lies in \([2Q,(1-\xi)N]\), the resulting exact denominators satisfy
\[
 z_i\ge(t-\eta)C\ge(2-o(1))Q>Q+\gamma,\qquad z_i\le N.
\]
They are old blue by the conductor, giving an old blue solution. If \(C\in[3\Lambda,(1-\xi)ka]\), then \(M\ge(3-o(1))Q\) and \(M\le(1-\xi)N\), so this interval of residual inverses is excluded. This proves (2).

## 5. The remaining upper band

Use the semigroup gap coloring on \(N'=k\ell(a+1)-1\), red precisely at
\[
 ([b,Q-1]\setminus\{b+h:h\in G\})\cup\{Q+h:h\in G\}.
\]
It has no red \(L_k\)-solution. A sum of \(k\) red low terms has offset in \(S\); a sum using a red high term is at least \(2Q-b>Q+\max G\). This is the same exact semigroup construction as in the earlier extension theorem; it is valid since \(N'\le k\ell b-1\) and every gap is below \(P-b\le k\).

Any blue solution has target \(y<Q\), because \(\ell/N'>1/Q\). All low denominators below \(Q\) belong to \(W\); an all-low solution would already have been old blue. With high denominators \(z_1,\ldots,z_t\ge Q\), define \(\rho=\sum_i1/z_i\), \(C=1/\rho\ge Q/t\ge\Lambda\), and \(\delta=t-Q\rho=\sum_i(1-Q/z_i)\ge0\). If \(\delta\le1-Q/N\), every \(z_i\le N\); their offsets are in \(S\), so the old coloring already has the solution.

Otherwise \(\delta>1-Q/N=1-o(1)\). The short reserve produces high denominators with minimum at least
\[
 (t-\eta)C=Q+(\delta-\eta)C>Q+\gamma,
\]
since \(\gamma=o(\Lambda)\). If \(M=tC\le(1-\xi)N\), their maximum is at most \(N\), again an old solution. Thus the hypothetical blue solution must have \((1-\xi)N<M\le N'\), where the upper inequality is the harmonic-mean bound on its actual high inputs. This gives
\[
 (1-\xi)ka<C\le N'/(\ell-B).
\]
Nondivisibility implies \(f\le N'\), so the constructed red-sum-free coloring must have a blue solution. This proves (3). The upper endpoint is \((1+o(1))ka\) because \(a\to\infty\) and \(B=o(\ell)\).

The ratio between the excluded lower and upper scales is asymptotic, up to the factor 3, to \(\ell a/b\), which tends to infinity under the growth assumption. Thus to settle divisibility throughout this stretched-exponential regime it suffices to rule out such a multiplicatively isolated residual in the small-blue spectrum. Merely bounding the low-blue cap does not do that: even when \(B\) is polylogarithmic in \(\ell\), \(L_B\) can be far larger than \(ka\).

## 6. Reproduction and limits

The [exact diagnostic](../sims/dyadic_reserve_agent34.py) implements the integer net, prime-power lift, backward residue choices, binary seed decomposition and weighted reciprocal sum. A local run passed 360 constructions over \(B=2,3,5,7,10,16,24,32,49,64,80,100,128,160,200\), two \(J\)-values per cap, six admissible numerator choices and two term counts. Maximum actual outliers 236, maximum distinct denominators 237. These test the sufficient condition \(q/v\le2^{-J}\) directly; the proof, not small finite tests, establishes the asymptotic applicability to the original residuals.

The new necessary-condition theorem and the polynomial term threshold are genuine extensions beyond fixed ratios, but are not an unconditional improvement to the previously published divisibility window. In particular no full-original count or independent review is claimed. Next target: an interpolation theorem for the attainable residual spectrum, or a coloring argument that handles the isolated upper band.
