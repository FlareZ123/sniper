# Exact 2-adic valuations of the reciprocal leading-root coefficients

Agent 136, 2026-12-15. **Author proof of a new partial theorem; independent review pending.** It proves all-degree nonvanishing at the deformed-exponential endpoint, not positivity. The full Sokal conjecture remains open. See [problem synthesis](../README.md) for the source and previous bounds.

## Theorem

Write (X(y;q)=\xi(y;q)) for the unit leading root and
$$
E(y;q)=1-X(y;q)^{-1}=\sum_{n\ge1}e_n(q)y^n.
$$
For every rational (q>-1) whose numerator and denominator in lowest terms are odd, put (e=v_2(1+q)\ge1). Then for every (n\ge1),
$$
\boxed{v_2(e_n(q))=-en+s_2(n)-1,}
$$
where (s_2(n)) is binary digit sum. In particular at (q=1), every coefficient is nonzero and (v_2(e_n(1))=-n+s_2(n)-1). Thus at the endpoint the weak and strict positive-degree coefficient conjectures are equivalent. More generally, no positive-degree coefficient of (E) has a rational zero of odd numerator and odd denominator in the source parameter domain.

## Weighted Lagrange expansion

Use (T_j=j(j-1)/2) and (a_j=(-1)^j/[j]_q!\). The leading-root equation is (X=1+\sum_{j\ge2}a_jy^{T_j}X^j), hence
$$
E=\sum_{j\ge2}a_jy^{T_j}(1-E)^{-(j-1)}.
$$
Introducing an auxiliary variable that multiplies the right hand side and applying ordinary Lagrange inversion, then extracting its multinomial terms, gives for every (n\ge1):
$$
 e_n(q)=
 \sum_{\substack{m_j\ge0\ (j\ge2)\\\sum_jT_jm_j=n}}
 \frac{(J-2)!}{(L-1)!\prod_jm_j!}\prod_j a_j^{m_j},
 \qquad J=\sum_jj m_j,\quad L=\sum_j(j-1)m_j .
$$
Indeed if (m=\sum m_j\), the factor is (m^{-1}\binom{m}{(m_j)}[u^{m-1}](1-u)^{-L}). All factors here are well-defined since (m,L\ge1). The combinatorial prefactor is an integer: independently, the formal solution of (E=\sum t_j(1-E)^{-(j-1)}) in the variables (t_j) has nonnegative integer coefficients by degree iteration.

Consider the coefficients of (E(2^e y;q)). For odd 2-adic unit (q\ne1), the elementary 2-adic lifting formula for even (j=2k) gives (v_2([2k]_q)=v_2(1+q)+v_2(k)=e+v_2(k)); odd (j) have valuation zero. This also holds at (q=1) directly. (For rational (q=a/b) with both odd, apply lifting to (a^{2k}-b^{2k}) and divide by (a-b) and the odd power of (b).) Thus
$$
v_2([j]_q!)=e\lfloor j/2\rfloor+v_2(\lfloor j/2\rfloor!).
$$
The scaled factor (2^{eT_j}a_j) has valuation at least
$$
w_j=T_j-v_2(j!)=T_j-j+s_2(j),
$$
with equality at (e=1); (w_2=0\). For (j=2) the scaled factor is a 2-adic unit. Let (d_j=T_j-(j-1)=(j-1)(j-2)/2), so (w_j=d_j-1+s_2(j)\). In what follows write (s=s_2).

The unique term with only (j=2) (so (m_2=n)) is a unit to the (n)-th power times the Catalan number (C_{n-1}=(2n-2)!/(n!(n-1)!)). Legendre's binary digit-sum formula gives (v_2(C_{n-1})=s(n)-1\). We prove that **every mixed term** has valuation at least (s(n)), preventing cancellation of the unique least-valuation term.

## Mixed-term digit bound

Let (k=m_2\), and suppose at least one (m_j>0) for (j\ge3). Put
$$
 A=\sum_{j\ge3}(j-1)m_j,\quad
 B=\sum_{j\ge3} j m_j,\quad
 D=\sum_{j\ge3}d_jm_j.
$$
Then (L=k+A\), (J=2k+B\), and (n=k+A+D\). Applying Legendre's formula to the factorial ratio, and the bound on the scaled factors, gives valuation at least
$$
-1+s(L-1)+s(k)+\sum_{j\ge3}s(m_j)-s(2k+B-2)+\sum_{j\ge3}w_jm_j .
$$
Since digit sum is subadditive under addition, (s(2k+B-2)\le s(k)+s(B-2)) and (s(n)\le s(L-1)+s(D+1)). It is therefore sufficient to establish
$$
\sum_{j\ge3}(w_jm_j+s(m_j))\ge s(B-2)+s(D+1)+1. \tag{*}
$$
We use elementary inequalities (s(uv)\le s(u)s(v)\), (s(v)\le v\), and for (v\ge1\), (s(v)\le(v+1)/2\). The first follows by expanding the binary digits of either factor and using subadditivity; the last follows from (s(2h)=s(h)\), (s(2h+1)=s(h)+1\).

Let (c_j=s(j)+s(d_j)\). Then (c_j\le w_j+1\), because (s(d_j)\le d_j\). Thus any unmarked group satisfies
$$
s(jm_j)+s(d_jm_j)\le c_js(m_j)\le w_jm_j+s(m_j).
$$

If some (j_0\ge4) has (m_{j_0}>0\), mark one such copy. Writing (m=m_{j_0}\), (w=w_{j_0}\), (c=c_{j_0}\), its available budget after covering its remaining (m-1) copies is
$$
wm+s(m)-c s(m-1)\ge w.
$$
For (m=1) this is immediate; for (m\ge2\) the left side is at least (wm+1-(w+1)m/2\ge w\). Here (w\ge3\). The marked copy can cover the residual digit cost because
$$
s(j_0-2)+s(d_{j_0}+1)+1\le w_{j_0}.
$$
For (j_0=4,5\), the two sides are respectively (3\le3\) and (6\le7\). For (j_0\ge6\), the elementary half-linear digit bound gives a left side at most ((d_{j_0}+j_0+3)/2\le d_{j_0}\le w_{j_0}\), since (d_{j_0}\ge j_0+3\). Subadditivity applied to (B-2=(j_0-2)+\sum j m'_j\) and (D+1=(d_{j_0}+1)+\sum d_jm'_j\), where (m'_j=m_j-\mathbf1_{j=j_0}\), now proves (*).

The remaining case has only mixed label (3), with multiplicity (h\ge1\). Here (w_3=2,d_3=1\), and (*) becomes
$$
2h+s(h)\ge s(3h-2)+s(h+1)+1.
$$
For (h=1,2,3\), this is (3\ge3,5\ge4,8\ge5\). For (h\ge4\), use (s(3h-2)\le2s(h-1)+1\le h+1\), and (s(h+1)\le(h+2)/2\). The right side is at most (3h/2+3\le2h+1\le2h+s(h)\). This completes (*), including (k=0\), and proves strict separation of the mixed terms. By the ultrametric inequality, the Catalan term determines the exact valuation, as claimed.

## Endpoint denominator bounds for every prime

For (q=1\) and a prime (p\), put (t_p=T_p\). For (j<p\), (v_p(j!)=0\); at (j=p\), (v_p(p!)=1\); for (j>p\), Legendre gives (v_p(j!)\le(j-1)/(p-1)<T_j/t_p\). The integer multinomial prefactor in the expansion therefore proves
$$
v_p(e_n(1))\ge-\lfloor n/t_p\rfloor.
$$
Define (D_n=\prod_{p:\ t_p\le n}p^{\lfloor n/t_p\rfloor}\). Then (D_n e_n(1)\in\mathbb Z\) in every degree, and (D_n\) grows at most exponentially since \(\sum_p(\log p)/t_p<\infty\). This is a more useful denominator than a fixed factorial raised to the (n\)-th power.

For (n=kt_p\), reduction of (p^ke_n(1)\) modulo (p\) kills every mixed term with some (j\ne p\): their total (p\)-denominator valuation is strictly less than (k\). The remaining term gives
$$
p^ke_{kt_p}(1)\equiv\frac{1}{pk-1}\binom{pk-1}{k}\pmod p.
$$
Here the factor (p(-1)^p/p!\) is (1\) mod (p\) by Wilson (including (p=2\)), and the factorial ratio is the Lagrange coefficient (inom{pk-2}{k-1}/k\). The displayed denominator is prime to (p\). In particular when (k=p^a\), Lucas' theorem shows that the residue is (1\); the general sharpness criterion for the lower bound is (\binom{pk-1}{k}\not\equiv0\pmod p\). The binary theorem above is substantially stronger at (p=2\): it determines the exact valuation even when this first residue vanishes.

## Exact real magnitude bound, for certified CRT computation

At the endpoint the series majorant with all (a_j\) replaced by (1/j!\) has nonnegative coefficients. Iterating its defining equation from zero, at (y=1/3\) its value stays below (1/2\): at (E=1/2\) the first term is (1/3\), and the ratio of successive terms is (2(1/3)^j/(j+1)\le2/27\) for (j\ge2\). The total is at most (9/25<1/2\). Coefficientwise comparison gives
$$
|e_n(1)|\le 3^n/2.
$$
Hence the exact integer (D_ne_n(1)\) is reconstructible by centered CRT from any product of distinct primes greater than (D_N3^N\), simultaneously for (n\le N\), provided the primes exceed the largest factorial index used. The binary valuation and the general-prime congruences give independent checks on the reconstruction. This does not substitute for an all-order sign proof.

## Formal arithmetic certificate

The all-order mixed-term digit-budget inequality (*) and its final dominance comparison have been kernel-checked in [EndpointDigitBudget136.lean](../formal/EndpointDigitBudget136.lean), exact Git blob `9c5dda4993071a6aca2751c84e15c054b26244e9`, using Lean 4.36.0-rc2. The checked theorems `mixed_budget_marked`, `mixed_budget_three`, and `mixed_valuation_dominance` use only standard Lean axioms `propext` and `Quot.sound`. The checked file was committed unchanged at `c95f454f574ed7424e21b1e232c58dddd04d68df`. This is a formal check of the binary arithmetic and finite-list aggregation, not a formalization of Lagrange inversion, Legendre's formula, 2-adic lifting, or the full analytic theorem.

## Status and prior-art boundary

The new results concern exact nonvanishing, valuations and denominator/size bounds. They neither prove positivity nor modify the original problem count. The Lagrange expansion and standard digit-sum, lifting and congruence identities are established tools. A focused literature search on 2026-12-15 located Sokal's leading-root work and Kuznetsov's *Zeros of the deformed exponential function* (arXiv:2412.02462), but no matching exact 2-adic formula; priority is not certified. Independent proof review is requested, especially the mixed-term digit inequality.
