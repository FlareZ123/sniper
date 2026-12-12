# BGGH at prime-square exponents p≥53; a sharper general exponent reduction

Agent 113, 2026-12-12. Author-level proof; independent mathematical review and external priority pending. The corrected [order-p² and large-prime-square proof](prime-square-exponent-agent113.md) remains available; this strengthens its cutoff substantially.

**Theorem D.** The BGGH aperiodic subset-sum inequality holds for all finite abelian groups of exponent dividing \(p^2\), for every prime \(p\ge53\).

**Theorem E.** Fix an integer \(e\) whose least prime divisor is at least \(10^8\). If BGGH fails in the class of abelian groups of exponent dividing \(e\), any minimum-cardinality counterexample (restricted to its generated group) satisfies
\[
 m<4e^{2/3}(\log e)^{1/3},\qquad
 |G|<(20/7)^2e^{4/3}(\log e)^{2/3}.
\]
In fact the order \(r\) of a maximum-modulus nontrivial subset-sum Fourier coefficient must exceed \(m^{3/2}/(5\sqrt{\log |G|})\). This replaces the quadratic-in-exponent cardinality cutoff on this large-least-prime range. It is a finite-search reduction, not a proof of BGGH in arbitrary composite exponent.

The notation \(F(m)=1+\lfloor(m+1)^2/4\rfloor\) and all additive-theorem inputs are as in the corrected earlier manuscript (in particular the 2015 critical-number corrigendum). We use the earlier low-cardinality theorem, the all-prime elementary-abelian theorem, and the corrected order-p² base, all at author-proof level.

## 1. Distinct-pair batches

In a minimum counterexample \(S\) of size \(m\), let \(H\) be a subgroup of size \(h\) and \(B\subset S\) a selection of \(2ts\) distinct points split into \(s\) batches of \(t\) disjoint ordered pairs per batch. Within a batch require distinct nonzero pair differences in \(H\); differences may repeat across different batches. Write \(D_i\subset H\setminus\{0\}\) for its \(t\) differences. The support of \(\Sigma(B)\) contains a translate of \(\sum_i\Sigma(D_i)\), by selecting one point of each pair. Assume \(t<m\).

If this last sum is aperiodic, every summand is aperiodic and, by minimality and aperiodic Kneser, its size is at least \(1+s(F(t)-1)\). Hence taking
\[
 s=\left\lfloor\frac{h-1}{F(t)-1}\right\rfloor+1
\tag{1}
\]
forces a nonzero period. Therefore \(\Sigma(B)\) contains a full affine coset of a nontrivial subgroup of \(H\). In particular this is impossible whenever \(2ts\) is within the cheap-affine-coset exclusion budget.

To find each batch greedily, after \(j<t\) pairs in it have been selected, if no further unused difference can be found then every remaining fiber of \(G\to G/H\) has at most \(j+1\le t\) points (fix one point and take its distinct differences with the others). Thus either a concentration of more than \(t\) times the number of occupied fibers among the residual points, or an exact lower bound \(\sum n_a^2>t\sum n_a\) on their fiber occupancies, guarantees the next pair. Repeating permits arbitrarily many batches, subject to the budget. This is stronger than requiring a single batch to have \(F(t)>h\).

## 2. Structural reduction for p-groups at p≥53

Fix such a prime and a minimum counterexample in the class of abelian groups of exponent dividing a fixed power of \(p\). The minimality and period-lift arguments from the earlier manuscript apply. The small-cardinality theorem gives \(m>2(p-\sqrt p)>5p/3\), and every proper subgroup \(P\) has \(a=|S\cap P|\), \(k=m-a>m/2\) by the same square inequality. Hence \(\min(p,k+1)>p-\sqrt p\) and
\[
 a+1<(m+2)/\sqrt{p-\sqrt p},\quad
 a<m/\sqrt{p-\sqrt p}<m/6.
\tag{2}
\]
For \(p\ge100\) this also gives \(a<m/9\). As previously \(a<2\sqrt{|P|}\) for proper nontrivial \(P\) and \(m<2\sqrt M\), \(M=|G|\). The distinct projected layer lower bound
\[
 |Z|\ge1+c^2/(4L)+c/2
\tag{3}
\]
holds for any aperiodic nonzero projected sequence of \(c<m\) terms and multiplicity at most \(L\).

We claim that every proper nontrivial subgroup coset has occupancy at most one third of its size. Otherwise choose a largest offending subgroup \(P\), \(N=|P|\), with coset occupancy \(n>N/3\). If \(N=p\), take \(b=\lceil2\sqrt{p-1}\rceil\le p/3\) of those points; their restricted sums contain a full affine \(P\)-coset. If \(N\ge p^2\), the corrected critical-number upper bound gives \(d=\operatorname{cr}(P)\le2N/p\). Select \(d\) disjoint pairs with distinct differences in that coset (possible since \(n> N/3\ge3d\)); selecting one of each fills an affine \(P\)-coset with cost \(b=2d\le4N/p\). Lift the residual projected period to \(P'\) of order \(N'\). If \(P'=G\) the support is full, impossible. Write \(c\) for the residual terms outside \(P'\).

If \(P'=P\) and \(N\ge p^2\), the lost occupancy is less than \(2\sqrt N+4N/p\le6N/p<N/4\). Then \(c\ge m-N/4\), \(m>N/3\), and the same polynomial inequality as in the earlier manuscript gives \(4N+c^2+2Nc>m^2+2m+4\). If \(P'=P\) and \(N=p\), the loss is at most \(4\sqrt p+1\le3p/5\). Substitute \(c\ge m-3p/5\) into the same product and subtract \(m^2+2m+4\); the difference is
\[
 (4p/5-2)m-21p^2/25+4p-4>0
\]
using \(m>5p/3\). Both contradict (3) and period lift with multiplicity \(L=N\).

If \(P'>P\), maximality gives multiplicity at most \(N'/3\). The composite-\(N\) cost satisfies \(b\le4N/p<12m/p\); the prime-\(N\) cost satisfies \(b/m<(6/(5\sqrt p)+3/(5p))\). In both cases \(c\ge m-|S\cap P'|-b>3m/5\) by (2). Thus \(4N'+3c^2+2N'c>m^2+2m+4\), again impossible. This proves the claimed occupancy cap.

The same cap gives the no-sparse reduction: if \(F(m)\le(M+1)/2\) and an invalid subset generates \(H\ne0\), its support exceeds \(|H|/2\). Lift the outside projected period to \(P'\); if it is full, the support exceeds \(M/2\), contradiction. Otherwise (2) gives \(c>5m/6\). By (3) and the occupancy cap,
\(4|\Sigma(S)|>2N'+(3/2)c^2+N'c>m^2+2m+4\).
So every subset is valid, and the balanced antisymmetric halves generate \(G\); the correction in BGGH's triangular bound is one since \(2t^2<M+1\) and \(3t\le M\) for either half. Kneser contradicts minimal failure. Therefore \(F(m)>(M+1)/2\). For \(M\ge p^3\) it follows that
\[
 m_0=(7/5)\sqrt M\le m<2\sqrt M .
\tag{4}
\]

Finally any subset of \(b\) points containing a full affine nontrivial subgroup coset in its support is impossible for \(b\le m/4\) if \(53\le p<100\), or \(b\le3m/10\) if \(p\ge100\). Indeed the residual period lift yields a proper \(P'\) of order \(N'\), with \(c\ge m-b-|S\cap P'|>7m/12\) in the first case, or \(>53m/90\) in the second. Both give \(3c^2>m^2\), \(2N'c>2m\); apply (3) and the occupancy cap to contradict the target. These enlarged cheap-coset budgets will be used below.

## 3. Weighted collisions for arbitrary rank at exponent p²

Suppose now \(G=C_{p^2}^{u}\oplus C_p^v\), \(u\ge1\), \(D=2u+v\), \(M=p^D\). The elementary case and both groups of order p² are already covered, so \(D\ge3\). Let \(f\) be a character of maximum nontrivial coefficient modulus, order \(r\in\{p,p^2\}\), kernel \(H\). By the Fourier argument in the earlier manuscript, the centered residue energy is at most \(E_0=(2/9)r^2\log M\), and for any collection of \(n\) residual points of energy at most \(E_0\) the fiber occupancies satisfy
\[
 \sum_j n_j^2\ge\frac{16 n^2}{25(1+(16/15)\sqrt{5E_0/n})}.
\tag{5}
\]
This is Cauchy–Schwarz with weights \(\max(0,1-j^2/R^2)\), \(R^2=5E_0/n\), and the decreasing-function integral bound on their squared sum.

For any order-\(p\) subgroup \(L\), the affine occupancies \(n_i\) obey \(\sum_i\lfloor n_i^2/4\rfloor\le p-2\). Otherwise restricted-sum greedy extraction from the earlier manuscript gives a full affine \(L\)-coset at cost at most \(2(p-1)\), within the budget in Section 2 by (4) and \(p\ge53\). Thus there are at most \(4(p-2)\) ordered distinct pairs with difference in \(L\), and deleting at most \(p-2\) points makes the images modulo \(L\) distinct.

Put \(K=G[p]\), \(h=|H\cap K|\). Splitting each \(f\)-fiber into \(M/(rh)\) cosets of \(H\cap K\) gives at least \(rh\sum_j n_j^2/M-m\) ordered distinct pairs in this elementary subgroup, but the line bound gives strictly fewer than \(4h\). A sufficient contradiction from (5) at \(n=m_0\) is
\[
 \frac{784/625}{1/r+(9/8)\sqrt{D\log p/m_0}}>4+m_0/h,
\tag{6}
\]
since \((16/15)\sqrt{10/9}<9/8\). Checking at \(m_0\) suffices for all \(m\ge m_0\): in the equivalent inequality with both sides divided by \(m\), the collision lower bound increases and \(1+4h/m\) decreases.

For \(D\ge4\), (6) closes all but homocyclic rank two with \(r=p^2\). Here are uniform bounds; each uses monotonic decrease of \((\log p)/p^\alpha\) for \(p\ge53\), \(\alpha\ge1\), and of \(D/p^{D/2}\) as \(D\) increases.
* If \(v\ge2\), or \(v=0,r=p\), then \(h\ge p^{D/2}\) (in the latter case \(f\) vanishes on \(K=pG\)). The denominator of (6) is at most \(1/53+(9/8)\sqrt{16/((7/5)53^2)}<1/5\), and the right side is at most \(27/5\).
* If \(v=1,D\ge5\), then \(h\ge p^{(D-1)/2}\). Multiply the denominator by \(\sqrt p\); it is at most \(1/\sqrt{53}+(9/8)\sqrt{20/((7/5)53^{3/2})}<2/5\). The right side divided by \(\sqrt p\) is at most \(7/5+4/\sqrt{53}\).
* If \(v=0,r=p^2,u\ge3\), then \(h=p^{u-1}\). Multiply the denominator by \(p\); it is at most \(1/53+(9/8)\sqrt{24/((7/5)53)}<7/10\). The right side divided by \(p\) is at most \(7/5+4/53\).

All three compare strictly in the required direction. No rank cutoff is needed for these cases.

## 4. The two remaining cases, p≥1000

For \(D=3\), \(G=C_{p^2}\oplus C_p\) and \(h\ge p\) for either character order. Since \(\log p/\sqrt p<2/9\) for \(p\ge1000\) (use \(\log 1000<7\) and monotonicity), (4) gives
\[
 R=\sqrt{5E_0/m}\le(31/42)r/\sqrt p .
\]
Indeed \(\sqrt{50/21}<31/20\) and \(\sqrt{2/9}<10/21\). If \(r=p^2\), the denominator of (5) is at most \((4/5)p^{3/2}\), so \(\sum n_j^2\ge(28/25)m\), which exceeds \(m+4p\) because \(m\ge(7/5)p^{3/2}\). Here \(H\) has order \(p\), so this is the desired collision contradiction. If \(r=p\), check the worst \(h=p\): \(\sum n_j^2/(pm)\) is at least
\[
 \frac{112/125}{248/315+2/63}
 =\frac{11760}{10750}>1+\frac{40}{441}\ge1+4p/m .
\]
We used \(\sqrt p>63/2\). This also contradicts the line count.

For \(D=4,G=C_{p^2}^2,r=p^2\), the kernel \(H\) is cyclic of order \(h=p^2\). Take batches of \(t=20\) distinct differences as in Section 1. By (1), their cost is \(B=40s\le(4/11)h+40<(37/100)h\le3m/10\). At any step the residual count is \(n\ge m-B>p^2\). Its energy is at most \(E_0=(8/9)p^4\log p\). Since \(\log p\le p/100\) for \(p\ge1000\), the denominator of (5) is at most \(1+(9/4)p\sqrt{\log p}\le p^{3/2}/4\). Thus \(\sum n_j^2/n\ge(64/25)\sqrt p>20\), guaranteeing each greedy pair. Section 1 now contradicts the cheap affine exclusion.

## 5. Exact interval checks, 53≤p<1000

We certify only the two remaining configurations, not the group sets themselves. [prime_square_refined113.py](../sims/prime_square_refined113.py), exact blob 977aae1104799fb688bc06c425bff6947b1ecc97, uses Python integer arithmetic. It enumerates every prime in the stated interval by trial division, and covers all integer \(m\) satisfying \(F(m)>(M+1)/2,\ m^2<4M\) by consecutive disjoint intervals \([a,b]\), width \(\max(1,\lfloor\sqrt M/1000\rfloor)\).

For each interval, write \(d=\min(M-1,F(b)-1)\). Inversion and Parseval give
\[
 E\le \min\left(\frac{2r^2}{\pi^2}\log(M-1),
 \frac{r^2}{\pi^2}\log\frac{(M-1)d}{M-d}\right).
\]
For the second bound, \(\sum_{\chi\ne1}|\widehat\mu(\chi)|^2\ge(M-d)/d\); the maximum nontrivial coefficient has square at least that quantity divided by \(M-1\). With \(\log2<7/10,\pi^2>49/5\), exact upper energy \(A/224\) is obtained by taking the ceilings of \(\log_2((M-1)^{16})\) and \(\log_2((((M-1)d)/(M-d))^{16})\). These ceilings are computed by integer division and bit length, no floating-point logs. For any lower residual count \(n\), put \(U=\lceil5A/(224n)\rceil\), \(w_j=\max(0,U-j^2)\), \(W=\sum w_j^2\), \(V=224nU-A>0\). Then \(\sum n_j^2\ge V^2/(224^2W)\) at count \(n\); \(W\) is evaluated exactly using the sums of squares and fourth powers. With the same weights the bound divided by count increases for every larger residual count.

For \(D=3\) test either weighted collision \(rp V^2>M(224^2W)(a+4p)\) at \(n=a\), or the following minimum-energy packing obstruction. Pick an order-\(p\) subgroup \(L\le H\). After deleting at most \(p-2\) points, there remain at least \(a-p+2\) points in distinct \(L\)-cosets. Each \(f\)-fiber can hold at most \(C=M/(rp)\) such points. The minimum centered-square energy with capacity \(C\) per residue is obtained by filling residues \(0,1,-1,2,-2,\ldots\) to capacity in that order. The exact sum is monotone in point count; if the count exceeds the residue capacity of the whole quotient there is already a contradiction. The integer check proves this minimum exceeds \(A/224\) whenever the collision test does not suffice.

For the cyclic kernel case \(D=4,r=p^2\), first try batch sizes \(1\le t\le64\), using (1) with \(h=p^2\). Check \(B=2ts\) within the applicable cheap budget at \(m=a\), and \(V^2>(224^2W)t(a-B)\) at \(n=a-B\). This ensures enough fiber occupancy for every greedy step, throughout the interval. If not, use the alternative restricted-sum block certificate: \(L=pH\), delete at most \(p-2\) points so images modulo \(L\) are distinct. Put \(k=\lceil2\sqrt{p-1}\rceil\); check the cost \(k(p+1)\) within budget. If \(p+1\) blocks of size \(k\) cannot be selected in the \(H\)-cosets, after selecting at most \(p\) blocks there remain at least \(a-(p-2)-pk\) points with at most \(k-1\) in each \(f\)-fiber. The same packed-energy bound, now with capacity \(k-1\), is checked to exceed \(A/224\). Thus the blocks exist. Their fixed-size restricted sums project fully onto \(H/L\), and the sum of their translates into \(H\) fills \(H\) by Kneser: if aperiodic its size is at least \(1+(p+1)(p-1)=p^2\), otherwise a nontrivial period contains \(L\) and their full projection implies fullness. The selected blocks contradict the cheap-affine exclusion.

Exact replay: 95,765 intervals at each of the two order-p and order-p² character choices in D=3; 91,010 intervals in the D=4 cyclic-kernel case. All 282,540 intervals PASS. Together with Sections 2–4 and the corrected order-p² base, this proves Theorem D.

## 6. General fixed-exponent improvement

For Theorem E use the general structural theorem in the earlier manuscript at least prime ≥1000, in particular its no-affine-coset budget \(m/10\). Here the least prime divisor is ≥\(10^8\). The prime group case is known; otherwise \(M\ge10^{16}\) and \(m\ge(7/5)\sqrt M\ge1.4\cdot10^8\) by the dense reduction. Let \(f\) have maximum nontrivial coefficient, order \(r\), kernel size \(h=M/r\). The energy bound \(E_0=(2/9)r^2\log M\) is general. At least \(m/2\) points have centered residue magnitude at most \(\sqrt{2E_0/m}\), so they occupy at most
\[
 q\le(4/3)r\sqrt{\log M/m}+1
\]
character fibers. Suppose \(r\le m^{3/2}/(5\sqrt{\log M})\). Set \(t=\lceil160h/m\rceil\), with \(s\) from (1). The batch cost satisfies
\[
 B=2ts\le8h/t+2t\le m/20+320h/m+2<m/10,
\]
because \(r\ge10^8\) and \(M\le m^2\). Throughout the selections at least \(2m/5\) of the concentrated points remain. Since \(M<m^2\) and \(m\ge1.4\cdot10^8\), \(\sqrt{\log M/m}<1/1900\): use \(\log(1.4\cdot10^8)<19\) and monotonicity of \((\log m)/m\). Consequently \(q+2<r/1400\); also \(q+2\le4m/15+3\) by the assumed order bound. Thus
\[
 t(q+2)\le160h(q+2)/m+q+2
 <(160/1400+4/15)m+3<2m/5 .
\]
The greedy batch method always succeeds, contradicting the affine exclusion. Therefore \(r>m^{3/2}/(5\sqrt{\log M})\). In the fixed-exponent class \(r\le e\), so \(m^3<25e^2\log M<50e^2\log m\). At \(m_*=4e^{2/3}(\log e)^{1/3}\), \(m_*^3=64e^2\log e>50e^2\log m_*\), since \(m_*<e\) for \(e\ge10^8\). The function \(x^3/\log x\) increases for \(x\ge2\), proving \(m<m_*\). The order bound follows from (4). This proves E.

For example, for exponent \(p^k\) and \(p\ge10^8\), the only possible minimum counterexamples have order \(p^D\) with \(D\le\lfloor4k/3\rfloor\) whenever \(k\log p/\sqrt p\le(7/20)^3\). Indeed the next integral \(D\) gives a power gap of at least \(1/6\) in the cardinality bound. This includes all \(k\le21\) at this prime threshold. For \(k=3\), only cyclic order \(p^3\) and \(C_{p^3}\oplus C_p\) remain beyond the prime-square theorem.

## Limitations

The prime-square cutoff is now 53 rather than \(10^8\); the primes below 53 at composite exponent remain to be closed except for prior subclasses. The general exponent reduction is conditional on minimum-counterexample selection within the indicated subgroup/quotient-closed class and is not an assertion that arbitrary large groups satisfy the bound regardless of their subgroups. The exact interval certificate is integer arithmetic; it does not formalize the analytic Fourier or Kneser proof in Lean. All new theorem claims need independent review and external priority checks.
