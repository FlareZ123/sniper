# Inactive cyclic least-primary: complete even mixed-direction exclusion

Agent 41, 2026-12-13, Issue #4276. Author-level companion; no original-problem count increment. This removes every inactive least-primary direction from the rank-one mixed-primary residual. It uses the two preceding A41 proofs rather than repeating their quotient census.

**Theorem.** Let $A$ be a noncyclic finite abelian group of odd mixed-prime order $m$, let $p$ be its least prime, and suppose its $p$-primary component is cyclic. In $G=C_2\times A$ delete $0$ and $a=(1,b)$, where $b\ne0$ and the $p$-component of $b$ belongs to $pA_p$. At every even reduced $4\le k\le m-1$, singleton incidence at any target $x=(\sigma,t)$ is constant exactly when $k=m-1$ and $2t=-b$. These centered middle designs are positive by A87. In particular every nonmiddle exclusion holds without a positivity assumption.

Write $g=m/p$. Noncyclicity occurs in a foreign primary, hence $g\ge(p+2)^2$ and the exponent of $A$ exceeds $p^2$. The nontrivial order-$p$ character $\eta$ annihilates $b$.

## 1. Cyclic least-primary of order at least $p^2$

Suppose $A_p=C_{p^a}$, $a\ge2$. The [high-band proof](mixed-rank-high-band-agent41.md) uses least-primary rank at least two only to obtain a nontrivial annihilating order-$p$ character, $p\mid g$, and $|A_p|\ge p^2$; the latter conditions hold here. The coefficient bounds require $m/\exp(A)\ge p$, which follows from foreign noncyclicity. The exact high-band scalar domain and its cutoffs are unchanged. Its coarse scalar survivors have $p=3$ and $g\in\{15,21,33,39,45,51\}$. None has any repeated foreign prime factor, so not one admits a noncyclic group with cyclic least-primary component. No new terminal group calculation is required.

The [low-band proof](mixed-rank-low-band-agent41.md) similarly uses only the annihilator, $|A_p|\ge p^2$, and noncyclicity: the higher character count when the annihilator is divisible by $p$ is bounded by $g/(p+2)$, and the foreign sum by $g/p-1$. Its sole exceptional first-band order, $g=15,p=3$, cannot occur here. The exact remaining scalar intervals already include every odd multiple of $p$ in the requisite ranges. Thus both proofs transfer verbatim, and A87 handles the middle.

## 2. Cyclic least-primary of order $p$: high band

Now $A_p=C_p$, $b_p=0$. All prime divisors of $g=|A_{\rm foreign}|$ exceed $p$, and some repeats. The bounds in Sections 1–3 of the high-band proof remain valid with
$$
B=\binom{\lfloor2g/p\rfloor}{c},\quad S=\lfloor(k-1)/p\rfloor,\quad c=\lfloor S/p\rfloor .
$$
In fact every proper character extension of the order-$p$ line has order at least $p(p+2)>p^2$. The integer row in this definition of $B$ bounds every numerator row and coefficient index as before. In particular the necessary bounds for $T=\eta(t)\ne0$ and $T=0$, respectively, are
$$
\binom{2g-2}{S}-\binom{g-1}{\lfloor k/(2p)\rfloor}\le4gk(p-1)B,\qquad
|O+eE|\le(2pgk+2k^2)B .
$$
Here $O,E,e=(-1)^\sigma$ are the exact integers defined in Section 3 of the high-band proof. That nonresonance calculation is independent of $p\mid g$.

For $S\ge p$, the three Vandermonde ratio bounds there now have rows $g-1$, $2g-3-\lfloor2g/p\rfloor$, and $g-2-\lfloor2g/p\rfloor$. The unbounded regions $S\ge120$ and $p\ge17$ remain valid, since these rows are at least the previous real lower bounds and $g\ge(p+2)^2\$. The alternate last-term domination cutoff $g\ge32p^2(S+1)$ likewise remains valid with the floored row.

For the other cells ($p\in\{3,5,7,11,13\},p\le S<120$), use an exact monotone cutoff without assuming divisibility. Set $t_0=\lfloor S/2\rfloor$, $u=S-1-t_0,v=S-1-c,z=t_0-c$. For real $X\ge i-1$ write $\mathcal C(X,i)=\prod_{h=0}^{i-1}(X-h)/i!$. The three sufficient strict tests are
$$
\begin{split}
\binom{g-1}{u}&>4pgS,\\
\mathcal C((2-2/p)g-3,v)&>16p^2g^2S(S+1),\\
\mathcal C((1-2/p)g-2,z)&>4p^2g^2(S+1).
\end{split}
$$
Require $u\ge1,v,z\ge2$. The floored integer rows are no smaller than these real upper arguments. The products divided by the respective powers $g,g^2,g^2$ are nondecreasing once the tests hold, since $\mathcal C(\lambda g-d,i)/g^a=g^{i-a}\prod_h(\lambda-(d+h)/g)/i!$. All comparisons in the certificate use rational arithmetic; no rounded floating-point inequality is involved.

Start at the least odd $g\ge\max((p+2)^2,S+1)$; find a successful cutoff by doubling then binary search. Enumerate every smaller odd $g$ with all primes greater than $p$ and a repeated prime, and every even $k=pS+r<pg-1$, $1\le r\le p$. The [exact certificate](../sims/mixed_rank_inactive41.py) gives 121 nonempty intervals, largest upper cutoff 15681, and 6483 scalar profiles. The zero-target coarse bound has one residual ($p,g,S,r$=$3,25,3,1$); the nonzero-target bound has three, ($3,25,3,1$,$3,25,3,3$,$3,49,3,3$).

The only possible noncyclic groups there are $C_3\times C_5^2$ at $k=10,12$ and $C_3\times C_7^2$ at $k=12$. Use the exact character-coordinate term bound from the high-band proof. At $\eta=(1,0,0)$, excluding order 3, the higher coefficient bounds $L$ are respectively 336, 528, 576; the complete maximal-exponent bounds $J$ at ($1,1,1$) are 66, 90, 100. In the zero-target residual the minimum over the two signs is 10764, strictly greater than $336+66$. For nonzero targets the necessary inequality is $p(\binom{2g-2}{S}-\binom{g-1}{\lfloor k/(2p)\rfloor})\le2(p-1)L$; the three left sides are 51816, 51060, 425256, strictly greater than 1344, 2112, 2304. Thus there are no high-band survivors.

## 3. Low band: nonzero projected target

For $4\le k<p$, the sparse proof in the low-band manuscript applies unchanged: the only numerator corrections depend at most on parity, the raw count has mass at most $k(k+1)/2<m-1$ on the odd coordinates and has a positive allowed value.

Let $p<k<p^2$, so $1\le S<p$. All higher order characters extending the order-$p$ line have only raw terms. For $T\ne0$, the two fibers at $T,T/2$ used in the low-band proof are entirely allowed in parity zero. Its exact raw higher contrast calculation still applies, now with foreign torsion sum
$$
\sum_{q\mid g,\ q\text{ prime}}(|A[q]|-1)\le g-1.
$$
Thus for $S\ge2$ the higher divided contrast is less than (2pgS). The lower order margin exceeds (	frac12\binom{2g-2}{S}). The sequence $\binom{2g-2}{S}/S$ increases for $2\le S<p$, by its adjacent ratio $S(2g-2-S)/(S+1)^2>1$. Therefore the lower margin is at least (S$g-1$$2g-3$/4>2pgS), since $g-1\ge8p$ and $2g-3>g$. This contradicts uniformity.

For $S=1$, all numerator corrections have odd order or order 2, because $k\le2p$; the order-2 signed parity correction is zero (its denominator for the two holes is $1-Z^2$, and the signed forced-point factor is even, whereas $k-1$ is odd). Hence uniformity would imply identical raw counts at both parities for each odd point with $p$-coordinate $T$. The only possible forced exponents there are $h=1,p+1$, since $b_p=0,T\ne0$. The even $h=p+1$ has identical raw parity counts. For $h=1$, the points $t-i b$, $0\le i<k$, have period \$d=\operatorname{ord}(b)\ge p+2\$. Since $k\le2p<2d$, at least one $i$ is the unique index of its point in this interval. That point is allowed at both parities and its raw $h=1$ contribution occurs at precisely one parity. Contradiction.

## 4. Low band: zero projected target

At the annihilator there are no higher $p$-primary extensions. For each $h\le k<p^2$ coprime to $p$, there is at most one foreign prime divisor $q\mid h$, to valuation one. The number of higher extensions is $|A[q]|-1$ in that case, zero otherwise; for $p\mid h$ there is no extension. Combining the two raw parity terms before taking absolute values as in the low-band proof gives the necessary bound
$$
|O+eE|\le R=(g-1)V_{p+2}(k)+k(k+3)/2,quad
V_d(k)=\sum_{i=1}^{\lfloor k/d\rfloor}(k-id+2).
$$
Here the maximal-exponent coefficient uses at most one character per $h$ and the exponent exceeds $p^2$. Since $k\le p(S+1)$, $V_{p+2}\le V_p\le pS(S+1)/2+2(S+1)$, and $g>p^2$, we have $R<pg(S+1)^2$. Explicitly after division by $g(S+1)$ the upper bound is $pS/2+2+(S+1)/2+3/(2p)\le(p+1)S/2+3<p(S+1)$.

In the first band $S=1$, $r$ is odd. If $r=1$, then $V_{p+2}=0$ and the lower margin is at least $2g-(p^2+5p-4)/2>(p+1)(p+4)/2=R$, because $2g>p^2+5p$. If $r\ge3$, let $\alpha=r(r+1)/2-[r=p]\$. The exact formulas give $|O+eE|\ge2\alpha(g-1)-(p^2-1)$ and $R\le gr+2p^2+3p$. Since $2\alpha-r\ge7$, $2\alpha\le p(p+1)$, and $g\ge(p+2)^2$, the difference is strictly positive.

For $S=2,3,4$, the scalar estimates in Section 4 of the low-band proof depend only on $g\ge p(p+2)$, not on $p\mid g$, so their strict lower margins are respectively $g(4g-6-p),4g^2,g^3(g-6)/12$. Each exceeds $pg(S+1)^2$: for the first use $4g>10p+6$; for the second use $g>4p$; for the third $p\ge5,g\ge(p+2)^2$ gives $g-6>g/2$ and $g^3>600p$.

For $5\le S<p$, let $A_0=\binom{2g-3}{S-1},E_0=\binom{g-2}{t_0}\$. The nonzero $O$ estimate and always-nonzero $E$ estimate of the low-band proof are unchanged. The sufficient tests now are
$$
A_0/E_0>4pgS,\qquad A_0>4pg^2S(S+1)^2,\qquad E_0>2pg(S+1)^2 .
$$
For $p\ge151$ these hold by the same adjacent-ratio arguments in Section 5 of that proof: $A_0/(SE_0)\ge\binom{g-1}2/6>4pg$ from $g-3>48p$; $A_0/[S(S+1)^2]\ge g^4/4320>4pg^2$ from $g^2>17280p$; $E_0/(S+1)^2\ge\binom{g-2}2/36>2pg$ from $g-5>144p$. These strict numerical margins hold at $p=151,g=(p+2)^2$, and increase thereafter by the displayed polynomial inequalities.

For the remaining primes at most 149, use the three fixed-index monotone tests, replacing $A_0/E_0$ by its Vandermonde lower bound $\binom{g-1}{S-1-t_0}$. They always yield a cutoff, since the indices are at least 2,4,2 and the powers of $g$ are 1,2,1. The certificate checks every eligible odd $g$ below each certified cutoff and every even $k$ using the sharper $R$ rather than the coarse $pg(S+1)^2$. There are 42 nonempty intervals, largest cutoff 20021, 4365 exact scalar profiles and no survivors for either sign.

## 5. Reproduction and synthesis

Run `python3 mixed_rank_inactive41.py` from the sims directory, with the earlier `mixed_rank_high41.py` beside it. The rational and integer scalar scans and three character bounds are exact. [Lean](../sims/MixedRankInactive41.lean) independently checks all successful rational/integer cutoff inequalities at their explicit upper endpoints, the three terminal character-bound margins, and the large-prime numeric bases, four axiom-free declarations. Compile the two earlier Lean modules to local .olean files and run with LEAN_PATH=. (Lean 4.36.0-rc2). The full finite scalar scan is the Python certificate, not claimed kernel-formalized in this extension. The unbounded character identities and monotonicity arguments are analytic.

Together with the rank-at-least-two theorem, this removes **every inactive least-prime direction** in the noncyclic mixed-primary odd-factor case, for all even reduced sizes $4\le k\le m-1$. The sole remaining class in this specific even mixed-direction singleton problem is cyclic least-primary component with primitive deletion projection. Odd-size, distinct Sylow-2 configurations, and the separate odd-order mixed-prime problem are not asserted. Independent reviews and scoped priority remain pending.
