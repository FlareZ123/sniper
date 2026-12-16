# Mixed exponent 2p for every odd prime p ≥ 97, and the rank-two frontier for p ≥ 37

Agent 11, 2026-12-12. Author-level proof with exact integer interval certificates; independent reviews and external priority HOLD. This supersedes the cutoff in [mixed-hybrid-agent11.md](mixed-hybrid-agent11.md).

**Theorem.** BGGH holds in every finite abelian group of exponent dividing \(2p\) for every odd prime \(p\ge97\). Moreover, in the range \(37\le p<97\), a minimum-cardinality counterexample in the exponent-dividing-\(2p\) class must have odd-primary rank exactly two, and must occur among the 459 explicitly reproducible scalar cardinalities below. The latter is a reduction, not a proof for every individual higher-rank group at those smaller primes independently of the rank-two base.

The proof for \(p\ge1024\) is [mixed-hybrid-agent11.md](mixed-hybrid-agent11.md) and its unbounded continuation. Here we give all reductions and certificate logic for \(37\le p<1024\).

## 1. Minimal counterexample and stronger bounds

Choose a counterexample \((G,S)\) with minimum \(m=|S|\), then minimum \(|G|=M\), in the subgroup/quotient-closed exponent-dividing-\(2p\) class. The prime-exponent and binary-prime rank-one results give \(G=C_2^u\times C_p^d\), \(u\ge1,d\ge2\). Write \(N=2^u\), \(M=Np^d\), \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). Universal quotient saturation gives \(|\Sigma(S)|\ge (N-1)p^d\), hence
\[
 m\ge\lceil\sqrt{4(N-1)p^d}\rceil-1\ge2p-1.
\]
Also \(m^2<4M\) by deleting one element and using minimality and aperiodicity. Since \(F(m)>M/2\), \(M<m^2\) for \(m\ge5\).

For every proper nontrivial subgroup \(P\) of order \(h\) and index \(I\), the origin occupancy \(a=|S\cap P|\) satisfies \(F(a)\le h-1\) and \(I F(a)<F(m)\). In particular \(a<2\sqrt h-1\), \(a<5m/7\), and if \(I\ge p\) then \(a<m/\sqrt p\), by the same comparisons as in the earlier mixed proof. Let \(f\) maximize the nontrivial Bernoulli Fourier magnitude. It has order \(q=p\) or \(2p\): every purely binary nontrivial character vanishes on the Bernoulli law because \(S\) generates. Missing-point inversion, centered residues \(r_x\), and \(-\log\cos z\ge z^2/2\) imply
\[
 E:=\sum_{x\in S}r_x^2\le (2/9)q^2\log M.
\]
At most \(m/\sqrt p\) points are in the kernel, so \(m<(16/15)p^2\log M<(32/15)p^2\log m\), since \(p\ge37\). As \(7\log p<p\), the test \(m_*=7p^2\log p\) has \(\log m_*<3\log p\), and \((32/15)p^2\log m_*<m_*\). Monotonicity of \(m/\log m\) yields \(m<m_*\). Consequently \(M<m^2<p^6\). The rank enumeration is exactly \(2\le d\le5\), \(u\ge1\), \(2^u p^d<p^6\).

## 2. Global affine prime-line cap down to p=37

Let an affine prime line contain at least \(n_0=\lceil2\sqrt{p-1}\rceil\) points. Their middle-cardinality restricted sums fill an affine prime line by Dias da Silva–Hamidoune. Select \(T\) consisting of these \(B=n_0\le2\sqrt p+1\) points. Lift the residual projected stabilizer from the prime-line quotient to \(P\), of order \(h\ge p\). If \(P=G\), the full support contradicts aperiodicity. Otherwise let \(c=|(S\setminus T)\setminus P|\) and \(l=m-c\). The elementary layer count gives
\[
 4|\Sigma(S)|\ge4h+c^2+2hc.
\]
The difference from the real target \(m^2+2m+4\) is \(2c(h-l-1)+4h-l^2-2l-4\). We show it is positive.

* If the quotient has odd part, its index is at least \(p\). Hence \(c>m(1-1/\sqrt p)-2\sqrt p-1\ge24\) for \(p\ge37,m\ge2p-1\). Also \(l\le a+B<4\sqrt h\le2h/3\), \(l^2\le16h\). The difference is at least \(2c(h/3-1)-40h/3-4\ge8h/3-52>0\).
* If the quotient is purely binary, \(h\ge p^d\ge p^2\). Then \(2\sqrt p\le\sqrt h/3\) and \(l<7\sqrt h/3\le h/15\). Moreover \(c>2m/7-2\sqrt p-1>0\), so \(c\ge1\). The difference is at least \(2(14h/15-1)+4h-49h/9-2h/15-4=(13/45)h-6>0\).

Thus every affine prime line has at most
\[
 L=\lceil2\sqrt{p-1}\rceil-1
\]
points. All subsequent occupancy bounds refer to this global cap, not merely origin lines.

The earlier three-independent-binary-pairs exclusion also extends to \(p\ge37\). For six endpoints filling a binary rank-three affine coset, lift to \(P\) of order \(h\ge8\). If \(P=G\), full support is impossible. If \(P\) is purely binary, it contains no element of \(S\) (a nonzero involution would give a period), and \(4h+(m-6)^2+2h(m-6)\ge m^2+2m+4\) for \(m\ge16,h\ge8\). Otherwise \(h\ge8p\), \(l\le a+6<2\sqrt h+6\le h/3\), and \(c>2m/7-6\ge m/5\) for \(m\ge73\). Then \(l<4c\), and the elementary difference in the preceding paragraph is nonnegative: for \(l\ge1\), use \(c\ge l/4,h\ge3l\), giving a lower bound \(4h-5l/2-4>0\); for \(l=0\) it is immediate. Therefore after removing the at most four endpoints \(E_*\) of a maximal independent binary-difference matching, every odd-coordinate fiber has at most four points. In particular the packing inequality from the hybrid proof applies without modification:
\[
 m(m-5-5p^{d-1})^2\le225p^{2d}\log M
\]
when \(m>5+5p^{d-1}\).

## 3. Adaptive partial affine-coset extraction with a reserved basis

Reserve a set \(U\subset S\) whose binary projections are a basis, \(|U|=u\). Suppose \(\Sigma(T)\) for \(T\subset S\setminus U\), \(|T|\le B\), contains \(b\) distinct elements in a single affine prime-line coset, \(2\le b\le p\). Lift the stabilizer of the projection of \(\Sigma(S\setminus T)\) to \(P\) of order \(h\) containing that prime line. Then
\[
 |\Sigma(S)|\ge b(h/p)|\Sigma(\pi_P(S\setminus T))|.
\]
This is a count of disjoint translates: the residual projection to the line quotient is a union of \(P/L\)-cosets; for each quotient point use a translate of the \(b\) selected sums. If \(P=G\), either \(b=p\) gives a full support, or \(bM/p\ge F(m)\) is a sufficient contradiction. If \(P\ne G\), the reserve rules out a purely binary quotient: its projection already spans, hence fills, such a quotient, whereas the lifted projection is aperiodic. Thus the possible orders are \(h=2^v p^r\) with \(0\le v\le u,1\le r\le d-1\).

For an integer interval \([m_0,m_1]\), put
\[
 K_h=\min(h-1,\lfloor(F(m_1)-1)/(M/h)\rfloor),\qquad
 A_h=\max(0,\lfloor\sqrt{\max(0,4K_h-1)}\rfloor-1).
\]
Every such origin occupancy is \(\le A_h\). The residual nonzero projected count is at least \(c=m_0-B-A_h\). Multiplicity is at most \(\ell=(h/p)L\), by partitioning affine \(P\)-cosets into prime-line cosets. If \(c\ge0\), balanced layers yield
\[
 Q(c,\ell)=1+(\ell-s)(F(t)-1)+s(F(t+1)-1),\quad (t,s)=\operatorname{divmod}(c,\ell).
\]
Indeed partition into layers of distinct nonzero projected elements, and each is a smaller aperiodic set by heredity; the sum of their lower bounds is minimized at balanced sizes because increments of \(F\) are nondecreasing. All required lower bounds are monotone in \(c\).

Consequently \(\texttt{partial_ok}\) checks exactly the sufficient conditions \(B<m_0\), \(bM/p\ge F(m_1)\) if \(b<p\), and
\[
 b(h/p)Q(m_0-B-A_h,(h/p)L)\ge F(m_1)
\]
for every possible proper lift. The case \(b=p,P=G\) needs no numerical bound, since full support already contradicts aperiodicity.

For full cosets of any subgroup with odd part (not necessarily prime order), the simpler \(\texttt{budget}\) computes by monotone bisection the maximum \(B<m_0\) with
\[
 4hL+p c^2+2hLc\ge L(m_1^2+2m_1+4),\quad c=m_0-B-A_h\ge0
\]
for all proper lifts. This follows from \(Q(c,\ell)\ge1+c^2/(4\ell)+c/2\). A full coset extraction of cost at most this budget is impossible.

## 4. Refined weighted collision bound, partial growth and cost

Let \(D_0=F(m_1)-1\). If \(D_0<M\), Parseval/Cauchy–Schwarz gives
\[
 |\widehat\mu(f)|^2\ge (M-D_0)/(D_0(M-1)).
\]
Indeed \(M\sum_x\mu(x)^2\ge M/D_0\) and there are \(M-1\) nontrivial characters. The missing-point bound also gives \(|\widehat\mu(f)|\ge1/(M-1)\). Hence
\[
 E/q^2\le L_E/\pi^2,\quad L_E=\min(2\log M,\log((M-1)D_0/(M-D_0)))
\]
with only the first term when \(D_0\ge M\). In the \(n=m-u\) nonreserved points put \(R^2=5q^2 L_E/(\pi^2 n)\) and squared weight \((1-r^2/R^2)_+^2\). As in the hybrid proof, the lattice for each binary label has spacing \(q/p\). By Cauchy–Schwarz and the integral \(16R/15\),
\[
 C=\sum_{b,r} n_{b,r}^2\ge
 \frac{16n^2/25}{N(1+(16/15)p\sqrt{25L_E/(49n)})},
\]
using \(\pi^2>49/5\). On \(D=(p^{d-1}-1)/(p-1)\) odd-kernel directions, some prime line has at least \((C-n)/D\) ordered collisions. For occupancies \(k\le L\),
\[
 w(k)=\lfloor k^2/4\rfloor\ge (L+1)k(k-1)/(4L).
\]
Thus some line has total weight at least \(W=(L+1)(C-n)/(4DL)\). Alternatively average collisions across all odd directions using \(\sum_b n_b^2\ge n^2/N\) and \(D=(p^d-1)/(p-1)\); the checker may use either sufficient bound.

Given a certified positive lower bound \(W_0\) on the weight, any integer \(g=b-1\le W_0\) is realizable by taking fixed-cardinality restricted sums of points in the line's affine bins. DSH and Cauchy–Davenport give at least \(b\) sums in one affine line. Their endpoint cost satisfies
\[
 B\le\min\left(2g,\ \lceil gn/W_0\rceil+L,\ \lceil gn/W_0+W_0/n+1\rceil\right).
\]
For the last two bounds, sort bins by decreasing \(w(k)/k\) and stop at cumulative weight \(g\). Nonterminal prefix cost is at most its weight times \(n/W_0\); if terminal weight required is \(r\), use at most \(2\sqrt r+1\) points and apply \(2\sqrt r-(n/W_0)r\le W_0/n\). The first bound follows from \(w(k)\ge k/2\) for \(k\ge2\), and \(2r\) points suffice in the terminal bin. Apply the partial extraction criterion for any \(b\) passing the exact comparisons. At interval endpoints use \(n_0=m_0-u,n_1=m_1-u\) for lower counts and upper costs; the third bound is used with the conservative coefficient \(n_1/W_0\) throughout its derivation.

## 5. Adaptive pair batches with exact energy packing

The earlier fixed batch sufficient certificate remains available (weighted collision estimate, constant \(9/8\), multiplicities \(N\) for pure odd cells with effective residue order \(p\), and one for mixed kernel cells with order \(q\)). Its use is exactly as in the unbounded mixed-batch proof with the adaptive budget above, not the former fixed fractional budget.

The new exact method chooses variable batch sizes. In mixed-kernel mode discard the reserve \(U\) and the at most four endpoints \(E_*\); in pure odd-kernel mode discard only \(U\). In a mixed residue fiber, an anchor has at most three other points with the same odd coordinate; if the fiber contains \(>t+3\) points, one can greedily choose a pair with nonzero odd difference distinct from the fewer than \(t\) already selected differences in the current batch. In pure odd mode take pairs with the same binary label and residue, so every nonzero difference is pure odd; fiber size \(>t\) suffices.

The minimum possible squared-residue energy of \(n\) points with at most \(C_*\) at each integer residue is
\[
 \operatorname{pack}(n,C_*)=
 \begin{cases}
 0,&n\le C_*,\\
 C_* r(r+1)(2r+1)/3+s(r+1)^2,&n>C_*,\ (r,s)=\operatorname{divmod}(n-C_*,2C_*).
 \end{cases}
\]
This simply fills \(0,\pm1,\pm2,\ldots\) in order; relaxation to all integers can only weaken the lower bound. If a batch of size \(t\) cannot be selected, at the relevant step there are at most \(t+3\) points per residue in mixed mode; in pure mode there are at most \(t\) points per binary-label residue cell, so at most \(C_*=(Np/q)t\) per residue. For \(q=2p\) there are exactly \(N/2\) compatible binary labels per residue (the binary component of the character is nontrivial); for \(q=p\) there are \(N\). At the final greedy step of a batch, after deleting the endpoints of previous batches (cost \(B_0\)) and \(2(t-1)\) current endpoints, at least \(m_0-u-e_*-B_0-2(t-1)\) points remain, where \(e_*=4\) in mixed mode and zero otherwise. If the displayed packing lower bound exceeds \(5q^2 L_E/49\), a pair is always available. This criterion is monotone as \(t\) increases. Choose the largest \(t\) fitting the remaining budget and satisfying it, then repeat; this is a constructive sufficient schedule independent of actual occupancies. Each batch of \(t\) pairs provides a set of \(t\) distinct nonzero differences, growth at least \(F(t)-1\) if their sum is aperiodic, by minimality and Kneser.

In pure odd mode, if total growth reaches the order \(p^{d-1}\) of the odd kernel, the sumset must have a nontrivial odd period and hence contains a full odd coset. In mixed mode, if total growth reaches the order \(M/q\) of the kernel, then either aperiodicity contradicts that order, or a purely binary period of order \(j\ge2\) does: no difference projects to zero, multiplicity at most \(j\), and the lifted layer lower bound per batch gives \(t^2/4+jt/2\ge F(t)-1\). The initial period-size term is at least 1, so the support would exceed the kernel order. Thus an odd period is forced and the full adaptive budget excludes it.

In rank two the pure odd kernel is a prime line. Even before growth reaches the full order, the selected differences give at least \(\min(p,1+\sum(F(t)-1))\) points in one affine prime-line coset: either periodic (then full) or aperiodic by Kneser. The checker also tests these partial schedules for every even cost budget up to the certified full budget. Both possible character orders must have a valid certificate; they need not have the same schedules.

## 6. Exact finite interval results

The [integer-only verifier](../sims/mixed_adapt11.py) covers every prime \(37\le p<1024\), every group rank row in Section 1, and every cardinality in the necessary interval. It uses scaled natural logarithm upper bounds from the positive atanh series: write \(x=2^k y\), \(1\le y<2\), and \(z=(y-1)/(y+1)\le1/3\); \(\log y=2\sum_{i\ge0}z^{2i+1}/(2i+1)\). Eight terms plus a tail less than \(10^{-8}\), each rounded upward on scale \(10^6\), give the stated bounds, including \(\log2<693148/10^6\). The initial interval uses the energy/cardinality and odd-coordinate packing bounds. For every surviving interval it tests the adaptive criteria above with integer cross-products; if none succeeds, bisect the interval until it succeeds or a single unresolved integer remains. This is a covering proof, not sampling. Failed sufficient tests are not counterexamples.

Exact replay:

| Quantity | Count |
|---|---:|
| Primes | 161 |
| Group rank/order rows | 13,477 |
| Discarded by energy/cardinality | 5,705 |
| Discarded by odd-coordinate packing | 2,291 |
| Surviving rank/order rows | 5,481 |
| Interval split nodes | 776 |
| Certified leaves | 5,798 |
| Direct weighted line extraction leaves | 5,556 |
| Fixed mixed batch leaves | 109 |
| Adaptive mixed batch leaves | 63 |
| Adaptive partial batch leaves | 70 |
| Unresolved singleton leaves | 459 |

All unresolved leaves have odd rank two; the largest unresolved prime is 89. They occur at 13 primes from 37 through 89. The script prints their rank/cardinality ranges and multiplicities and asserts the exact coverage totals. Therefore no minimum counterexample exists for \(97\le p<1024\). Together with the preceding unbounded and hybrid theorems this proves the stated cutoff.

All analytic structural steps are explicit, not fully Lean-formalized. The checker uses no numerical LP, floating point, set census or probabilistic search. The earlier Lean scalar checks support the inherited arithmetic bounds. The unresolved small-prime rank-two cases are not claimed solved; review, exact replay and scoped novelty remain open. No original-problem count change.
