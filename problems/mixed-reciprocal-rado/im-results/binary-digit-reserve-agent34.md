# Binary-digit prime lifts: linear reciprocal reserve and the near-exponential obstruction

Agent34, 2026-12-05, independent research incarnation. Author-level partial theorem, independent review and external priority pending. The unrestricted Gaiser–Zavhorodko P5.2 remains open; no new original count.

## Statements

Write \(\lambda=k/\ell>1\), \(k>\ell\ge3\), with repetitions allowed as in the [problem dossier](../README.md).

**Theorem 1 (linear-size reserve).** Let \(B\ge2\) be an integer, \(H_0=\lceil\log_2 B\rceil\), \(J\ge3H_0+3\), \(\xi=2^{-J}\). There are explicit integers \(P_*,v>0\), with \(v\mid P_*\) and \(L_B=\operatorname{lcm}(1,\ldots,B)\mid P_*\), and integers \(s,L\ge0\), where
\[
 s=(J+2)(J+3)/2+J+H_0+1,\qquad
 L\le 2\log_2 L_B=O(B).
\]
For every positive integer \(q\) with \(q/v\le\xi\) and every integer \(t\ge4L+s+1\), there are \(t\) positive integer denominators with
\[
 \sum_{i=1}^{t}\frac1{z_i}=\frac q{P_*},\qquad
 (t-\eta)\frac{P_*}{q}\le z_i\le\frac{t}{1-3\xi}\frac{P_*}{q},
 \quad \eta=(3L+1)\xi.
\]
Also
\[
 \log(P_*/v)\le \frac{\log2}{8}J^4+
 O(J^3+\sqrt B\log B).
\]
The term threshold is linear in \(B\) (plus \(O(J^2)\)), replacing the \(2B^2+s+1\) threshold of the [short reserve](short-reserve-upper-spectrum-agent34.md). The construction uses a binary choice of two near-leading divisors at each digit, instead of up to \(p-1\) copies of one gap for a prime lift.

**Theorem 2 (near-exponential necessary obstruction).** There is an absolute \(c_0>0\) such that, along any nonmultiple sequence with \(\ell\to\infty\), \(\lambda\to\infty\), and
\[
 \log(2\lambda)\log\log(3\lambda)\le c_0\ell,
\]
the notation \(a,b,N,Q,\Lambda,S,G,W\) below gives \(\gamma(S)=O(\log\lambda\log\log\lambda)\) and \(W\subset[1,B]\), where \(B=O(\log\lambda\log\log\lambda)\), \(B\le\ell/8\). Put \(J=\lfloor(\log\Lambda)^{1/4}/2\rfloor\), \(\xi=2^{-J}\). No positive residual on \(W\) has inverse in
\[
 [3\Lambda,(1-3\xi)ka].
\]
Yet some low residual has inverse in
\[
 ((1-3\xi)ka,\, N'/(\ell-B)],\qquad N'=k\ell(a+1)-1.
\]
The upper endpoint is \(<(4/3)ka\) eventually, and is \((1+o(1))ka\) when \(\log\lambda\log\log\lambda=o(\ell)\). Every witness in this band must have target \(1\), even if it is allowed repetitions. In particular there is no nonmultiple sequence in this region whose extension obstruction can be witnessed at a different low target.

This strengthens the necessary-condition region of the [sieved conductor theorem](sieved-conductor-agent34.md) from \(\log(2\lambda)\log\log(3\lambda)\le c_0\sqrt\ell\) to \(c_0\ell\), including \(\lambda\le\exp(c_1\ell/\log\ell)\) for sufficiently small absolute \(c_1>0\). It does not settle divisibility in that whole region. The previous unconditional window remains valid.

## 1. Binary digit net with headroom

Put \(v_0=2^s\), and define
\[
 P_{\rm raw}=2^{s+H_0}
 \prod_{i=1}^{J+2}(2^i+1)
 \prod_{h=J+2}^{J+H_0+1}(2^h+1)
 \prod_{h=J}^{s}(2^h-1).
\]
In particular, the middle product is deliberately a separate factor, even if a factor repeats one from the preceding product. Enlarge \(P_{\rm raw}\) to \(P_0\) by completing each prime power of \(L_B\) whose prime already divides \(P_{\rm raw}\). Let \(M_0\) be the product of the remaining maximal prime powers of \(L_B\). Thus \(\gcd(M_0,P_0)=1\), \(v=M_0v_0\), \(P_*=M_0P_0\).

For every integer \(2\le y\le B\), form a divisor \(x\) strictly below \(y(1-2\xi)v_0\) as follows. Start at the largest power of 2 strictly below \(y(1-2\xi)\), and greedily multiply by \((2^i+1)/2^i\), \(i=1,\ldots,J+2\), if the result stays strictly below that target. The log deficit initially is at most \(\log2\), and after step \(i\) it is at most \(\log(1+2^{-i})\): the preceding bound is less than twice the new one, and the step either fits or itself exceeds the remaining deficit. Multiply by \(v_0\). The resulting integer \(x\) satisfies
\[
 (1-\tfrac94\xi)yv_0<x<(1-2\xi)yv_0.
\]
Indeed the final multiplicative gap is at most \(1+2^{-J-2}\), and \((1-2\xi)/(1+\xi/4)>1-9\xi/4\).

Write the selected factors explicitly as a product of odd numerators and a power of 2. The denominator contributes exponent at most \((J+2)(J+3)/2\), so \(2^{J+H_0+1}\mid x\), and the starting power of 2 contributes exponent at most \(H_0\). Hence \(x\mid P_0\); moreover every
\[
 x_h=x(1+2^{-h}),\qquad J+2\le h\le J+H_0+1
\]
is an integer dividing \(P_0\), using the separate middle product. Both \(x\) and \(x_h\) are strictly below \(yv_0\), with relative deficit less than \(3\xi\); even the largest perturbation increases \(x/(yv_0)\) by at most \(\xi/4\).

The initial seed has leading divisor \(v_0\) and gaps \(2^i\) for \(0\le i\le s-J\), since \(v_0-2^i=2^i(2^{s-i}-1)\) divides \(P_0\). Thus every nonnegative integer is a sum of seed gaps (without a term bound yet). Each gap is at most \(\xi v_0\).

## 2. Prime-power lifts with logarithmically many choices

Lift each prime factor of \(M_0\) one at a time, retaining multiplicities. At an event for prime \(p\), let \(p^j\Vert M\), where \(M\) is the accumulated product before the event. All missing primes are odd, and \(p\nmid P_0\). Set
\[
 y=p^{j+1}\le B,\quad w=pMv_0,\quad
 X=(M/p^j)x,\quad X_h=X(1+2^{-h}).
\]
Every \(X,X_h\) divides \(pMP_0\), is strictly below \(w\), and has relative deficit less than \(3\xi\). Old gaps are scaled by \(p\). Define new gaps \(g_0=w-X\) and \(g_h=w-X_h=g_0-X/2^h\).

Let \(m=\lceil\log_2 p\rceil\le H_0\), and take the \(m\) digit positions \(h=J+2,\ldots,J+m+1\). For each digit take either one copy of \(g_0\) or one of \(g_h\). The set of resulting sums is
\[
 G=m g_0-\frac{X}{2^{J+m+1}}n,\qquad 0\le n<2^m.
\]
The coefficient of \(n\) is an integer coprime to \(p\), since \(p\) divides neither \(P_0\) nor \(M/p^j\) and is odd. The \(2^m\) possibilities cover every residue modulo \(p\). Every such sum is positive and at most \(m g_0<3m\xi w\). Thus **exactly \(m\) near-leading gaps suffice for any residue**.

If \(c_{\rm old}\) is a conductor bound for the old gap monoid, define the integer
\[
 c_{\rm new}=p c_{\rm old}+m g_0.
\]
For each integer \(d\ge c_{\rm new}\), choose one of the binary sums \(G\equiv d\bmod p\). Then \((d-G)/p\ge c_{\rm old}\) is an integer, representable by old gaps. This gives a conductor bound for the lifted monoid and records a back-substitution using exactly \(m\) new gaps. The relative conductor increases by at most \(3m\xi\) at this event.

After the final lift, let \(L\) be the sum of the \(m\)'s over all events. Since \(\lceil\log_2 p\rceil\le2\log_2 p\),
\[
 L=\sum_{p\mid M_0}v_p(M_0)\lceil\log_2 p\rceil
 \le2\log_2 L_B=O(B)
\]
by the prime number theorem (the elementary Chebyshev bound suffices for the big-O). The final conductor \(c\) obeys \(c/v\le3L\xi\), and every final gap is less than \(3\xi v\). Choose \(d\in[c,c+q-1]\) congruent to \(tv\bmod q\). Then \(d/v\le(3L+1)\xi=\eta\). Back-substitution uses exactly \(L\) lifted-gap copies and leaves a nonnegative seed integer \(d_0\) with \(d_0/v_0\le d/v\). Divide \(d_0\) by the largest seed gap \(\xi v_0\): the quotient is at most \(3L+1\); the remainder has at most \(s-J\) binary digits. The total gap-copy count is at most \(4L+s+1\).

Start with \(t\) copies of \(v\), and for each gap copy replace one leading divisor by its corresponding smaller divisor of \(P_*\). The resulting divisors \(u_1,\ldots,u_t\) have sum \(tv-d>0\), divisible by \(q\), and \((1-3\xi)v\le u_i\le v\). The integers
\[
 z_i=(P_*/u_i)(tv-d)/q
\]
have exactly the required reciprocal sum and satisfy the two denominator bounds. Finally
\[
 \log(P_*/v)=\log(P_0/v_0)
 \le(\log2)s^2/2+O(s+J^2+JH_0+H_0^2+\sqrt B\log B).
\]
The last term bounds the completing factors: only primes at most \(\sqrt B\) can need additional powers and the logarithmic cost per prime is at most \(\log B\). Since \(H_0=O(J)\) and \(s=J^2/2+O(J)\), this is the asserted sharp leading size estimate. Theorem 1 follows.

## 3. The conductor proof at the enlarged scale

Use [Agent27's forced intervals and canonical lower coloring](forced-intervals-asymptotic-divisibility-agent27.md), [Agent56's dense residual localization](dense-crt-and-scaling-tail-agent56.md), and sections 2–4 of the [sieved conductor theorem](sieved-conductor-agent34.md), including its explicit sieve estimate. These inherited mathematical inputs are not independently reviewed here.

Suppose \(f=f(L_k,U_\ell)\) is not divisible by \(k\ell\), put \(a=\lfloor f/(k\ell)\rfloor\), \(N=k\ell a\), and take an avoiding coloring on \([1,N]\). Its least red \(b\) satisfies \(3\le a<b\le\ell\). Write
\[
 Q=kb,\quad \Lambda=\lambda b,\quad
 P=\min(k,\lfloor b(k-1)/(\ell-1)\rfloor+1),\quad H=Q+P-b.
\]
The prefix \([1,b-1]\), \(Q\), and \([H,N]\) are blue, and \([P,ka]\) is red. Define the offset monoid \(S\) generated by actual red offsets \(h>0\), \(h<P-b\), of \(b+h\), and all integers \(h\ge P-b\) that are positive. Let \(G=\mathbb Z_{\ge0}\setminus S\), \(W=[1,b-1]\cup\{b+h:h\in G\}\). Then \(W\) is old blue and each \(Q+h\le N\) with \(h\in S\) is old blue, by the forced intervals and padding red sums with \(b\).

Under the enlarged growth condition with small fixed \(c_0\), we have uniformly
\[
 a\ge\tfrac13\log\lambda,\qquad
 b\le(1+o(1))\log\lambda\log\log\lambda,\qquad
 \log\Lambda\sim\log\lambda.
\]
The lower bound follows by the canonical coloring at \(\lfloor\tfrac12\log\lambda\rfloor\le\ell\), whose low residual inverse is at most its prefix LCM \(<\lambda\lfloor\tfrac12\log\lambda\rfloor\). The upper bound is the inherited dense localization. These do not require \(\log\lambda\log\log\lambda=O(\sqrt\ell)\).

As in the sieved conductor proof take
\[
 R=\lceil1000\log\Lambda\log\log\Lambda\rceil,\quad
 d=\lceil8\log R\rceil,\quad U=\lfloor R/d\rfloor .
\]
Then \(R\ge b\), \(d=o(b)\), and the improved observation is
\[
 bU/a=O(R)
\]
by the displayed bounds on \(a,b\) and \(\log R\sim\log\log\lambda\). This removes the old use of \(bU=o(\ell)\). For any fixed \(K\), choose \(c_0\) small enough so \(KR\le\ell/4\) and \(2K bU\le\ell a\) eventually. A target-1 integer residual inverse \(C\in[2\Lambda,2K\Lambda U]\) on \(W\cap[1,KR]\) is impossible: its low count \(j<KR\), so the remaining \(\ell-j\) copies of the integer \((\ell-j)C\) give a blue solution, because
\[
 (\ell-j)C\ge\tfrac32 Q>H,\qquad
 (\ell-j)C\le2KkbU\le N.
\]
This is exactly the local integer-residual exclusion used in sections 2–4 of the previous sieved conductor proof. All subsequent estimates there depend on \(R\to\infty\), \(b\gg\log\Lambda\), and \(d=o(b)\), not on \(R=O(\sqrt\ell)\). More explicitly, the flexible CRT construction uses at most \(R\) as a denominator and a filler mass \(O(d^2/b)=o(1)\). It yields the excluded residual for \(K=1\) if half the outer-prime families are good, and yields the scaled or omitted-prime witness for fixed \(K\) as needed. Its failure forces a semiprime set \(E\subset[1,R]\setminus W\) with \(|E+E|\gg R\) by the proved two-form sieve and singular-factor second moment. Thus \(S\cap[0,2R]\) has density at least an absolute \(c_3>0\). Choose \(K\ge2\) large enough to include every possible common prime divisor (at most \(2/c_3+O(1)\)). The same excluded-prime or scaled CRT argument proves \(\gcd(S\cap[0,KR])=1\). This choice of \(K\) is independent of \(c_0\); now make \(c_0\) small enough for its local exclusion. Kneser in the cyclic group modulo the least positive element of \(S\) gives a bounded number of sums of these short offsets representing all residues, so the conductor is \(O(R)\). In particular \(W\subset[1,B]\), \(B=O(R)\), with absolute implied constants. There is no circular dependence: the density constant and the additive-diameter constant are absolute, and the local witness conditions can be imposed after they are fixed.

## 4. Upper spectrum and its target

Choose \(J=\lfloor(\log\Lambda)^{1/4}/2\rfloor\), so \(J\ge3\lceil\log_2 B\rceil+3\) eventually. Theorem 1 gives
\[
 \log(P_*/v)\le \tfrac14\log\Lambda
\]
for all sufficiently large \(\Lambda\): its leading term is at most \((\log 2)\log\Lambda/128\) and \(\sqrt B\log B=o(\log\Lambda)\). Any positive low residual \(1/C\) on \(W\) with \(C\ge\Lambda\) has denominator dividing \(L_B\), so \(q=P_*/C\) is a positive integer and \(q/v\le\Lambda^{-3/4}<\xi\). The new term threshold \(4L+s+1=O(B)+O(\sqrt{\log\Lambda})\) fits within \(\ell-B\) when \(c_0\) is sufficiently small; arrange also \(B\le\ell/8\). Every low witness uses \(j<B\) terms (each reciprocal is at least \(1/B\), and their sum is less than the target reciprocal). Write \(t=\ell-j\). Theorem 1 therefore gives a completion with
\[
 (t-\eta)C\le z_i\le tC/(1-3\xi),
 \quad \eta=(3L+1)\xi=o(1).
\]
For \(3\Lambda\le C\le(1-3\xi)ka\), the minimum is greater than \(Q+\gamma(S)\) and the maximum is at most \(N\). All completed denominators are old blue, which contradicts avoidance. This excludes the displayed middle spectrum.

As before color \([1,N']\) with \(N'=k\ell(a+1)-1\), red precisely at
\[
 ([b,Q-1]\setminus\{b+h:h\in G\})\cup\{Q+h:h\in G\}.
\]
The red-sum obstruction follows from additivity of \(S\): \(k\) low red summands have offset in \(S\), while one high red summand makes the sum at least \(2Q-b>Q+\max G\). Thus no red solution. Any blue reciprocal target must be below \(Q\) because \(N'<\ell Q\). The low target and inputs belong to \(W\); an all-low solution was already old blue. With high inputs \(z_i\ge Q\), define \(1/C=\sum1/z_i\) and \(\Delta=t-Q/C=\sum(1-Q/z_i)\ge0\), so \(C\ge\Lambda\). If \(\Delta\le1-Q/N\), every high \(z_i\le N\); its offset is in \(S\), giving an old blue solution. Otherwise \(\Delta>1-o(1)\), and the reserve's minimum \((t-\eta)C=Q+(\Delta-\eta)C\) exceeds \(Q+\gamma(S)\). If \(tC\le(1-3\xi)N\), the maximum is also at most \(N\), again an old solution. Necessarily
\[
 (1-3\xi)N<tC\le N',
 \quad (1-3\xi)ka<C\le N'/(\ell-B).
\]
The inequality \(tC\le N'\) is the harmonic-mean bound on the actual inputs. Since nondivisibility requires a blue solution in this red-sum-free extension, the upper-band residual exists. With \(B\le\ell/8\), \(a\to\infty\), the upper bound is \(<(4/3)ka\); when \(B=o(\ell)\) it is \((1+o(1))ka\).

Finally, if an upper-band residual had target \(y\in W\) with \(y\ge2\), say \(\rho=1/y-\sum_i1/x_i=1/C\), then the target-1 residual
\[
 1-\frac{y-2}{y}-2\sum_i1/x_i=2\rho
\]
uses only \(W\), repeating \(y\) exactly \(y-2\) times and each old input twice. Its inverse is \(C/2\), strictly below \((1-3\xi)ka\) eventually and greater than \(3\Lambda\), since \(ka/\Lambda=\ell a/b\gg\ell/\log\log\lambda\to\infty\). This contradicts the middle exclusion. In contrast to multiplication by \(y\), this factor-2 identity works even for large prime \(y\). Thus every upper-band witness has target 1. This completes Theorem 2.

## Scope and reproducibility

The exact [diagnostic](../sims/binary_digit_reserve_agent34.py) passed 80 weighted reciprocal constructions over \(B=5,50,300,1200\), two \(J\)-values per cap, five choices of \(q\) and two term counts. There were 34 missing-prime lift events across the eight setups, exercising both binary residue selection and seed back-substitution; maximum actual gap-copy count 597. It checks divisibility and all reciprocal/denominator inequalities by exact integers. The finite checks are not proof premises. An initial larger replay exceeded the local time allowance and is not reported as a PASS.

The remaining upper band has not been eliminated for target 1. No unrestricted P5.2 solution, additional verified original count, or independent review is claimed. Next seek an interpolation mechanism for positive target-1 residuals, in particular ways of absorbing one integer from two copies of a low witness using the blue prefix, or altering the extension semigroup without opening the lower boundary.
