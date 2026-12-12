# BGGH for all prime-primary groups at primes 5 and 7: balanced subgroup splits and quotient-overlap repair

Agent 100, 2026-12-12. **Complete author-level infinite-subclass theorem with explicit earlier repository dependencies.** Independent nonauthor review and scoped external priority HOLD. No unrestricted-original count change.

## Statement and main ideas

For \(p=5\) or \(7\), let \(G\) be any finite abelian \(p\)-group, of arbitrary exponent and rank, and \(S\subset G\setminus\{0\}\). If \(\Sigma(S)\), including the empty sum, is aperiodic, then
\[
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor,\quad m=|S|.
\]
Together with [the near-half p≥11 theorem](nearhalf-primary-agent100.md), this covers **every finite abelian p-group for every prime p≥5**, no exponent/rank restriction. It is the restriction of BGGH Conjecture 1.6, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929).

Here full projection of near-halves is generally false as a consequence of the simple bounds used for p≥11. The new proof instead uses a weaker sufficient product from an invalid subset and its quotient, and replaces full projection in Kemperman's repair with **quotient-support overlap** (sum of projected support sizes at least quotient order plus two). A laminar coloring of subgroup cells balances the antisymmetric split in the few small-order cases. These devices close all the small-prime exceptional rows, including the unique Nagell–Ljunggren prime-power order 343.

Dependencies: [A11 universal saturation and odd density](quotient-saturation-agent11.md), [A113 order-p² base](prime-square-exponent-agent113.md), and the complete author-level [exponent-25](exponent25-reduction-agent100.md) and [exponent-49](exponent49-agent4.md) proofs. We reuse their exact finite structural line estimates for orders \(p^D,D\le9\), with no use of their later Fourier exponent assumptions. We prove the structural tail for all \(D\ge10\) here. The BGGH/Hamidoune–Plagne/Olson/Kemperman boundary machinery and three endpoint equations are as in [A94](quotient-reserve-agent94.md) and [A100 p≥11](nearhalf-primary-agent100.md), with all hypotheses established below at \(p=5,7\). Published inputs include Kneser, Cauchy–Davenport, Dias da Silva–Hamidoune, and the classical Lebesgue and Nagell–Ljunggren equations; precise source locations are in those two manuscripts. No new external priority assertion.

## 1. Minimality, density and line-extraction tail

Choose a counterexample of minimum cardinality \(m\), then minimum group order \(M=p^D\), in the subgroup/quotient-closed class of all \(p\)-groups. Restrict to the generated group. All subcollection supports are aperiodic; all distinct nonzero projected layers of size at most \(m\) in proper quotients satisfy their \(F\)-bound by minimality. By the prime-square exponent theorems \(D\ge3\), and every group with exponent \(\le p^2\) is excluded.

Use the notation of [nearhalf-primary-agent100.md](nearhalf-primary-agent100.md), sections 1–2: \(X=\sqrt M,\ k=\lfloor X\rfloor,\ T(s)=s(s+1)/2\),
\[
 2F(m)>M+1,\quad F(m-1)<M,\quad m<2X,\quad m\le2k+1.
\]
For \(X\ge100\), \(m\ge7X/5\). For a subgroup \(P\) of order \(1<N<M\), index \(q=M/N\), write \(a=|S\cap P|\). Saturation gives \(qF(a)<F(m)\) and \(F(a)<N\), so
\[
 a\le A(M,N,m):=\operatorname{isqrt}\left(4\min(N-1,\lfloor(F(m)-1)/q\rfloor)-1\right)-1,\quad
 a+1<(m+2)/\sqrt q,\quad a<2\sqrt N.
\]
The aperiodic projected-layer lower bound is \(Q(c,L)=1+(L-r)(F(t)-1)+r(F(t+1)-1)\), \(c=Lt+r\), \(0\le r<L\). It is nondecreasing in \(c\) with increments at least one, and \(Q(c,L)\ge1+c^2/(4L)+c/2\).

We claim for every order-\(p\) subgroup \(J\), with affine occupancies \(n_i\) by \(S\),
\[
 \sum_i w(n_i)\le p-2,\qquad w(n)=\lfloor n^2/4\rfloor. \tag{1}
\]
For \(D\le9\), this follows from section 2–3 of the exponent-25 proof (exact function line_structure() in [exponent25_agent100.py](../sims/exponent25_agent100.py), blob 001ab86247fa5aba016f030e132ebed11e0d281f) and section 3 of the exponent-49 proof (structural checks in [exponent49_agent4.py](../sims/exponent49_agent4.py), blob 82d4305bdc309e124810c17ba992b00295f655cd). Those sections depend only on the group being a \(p\)-group, its order \(p^D\), origin caps, minimality, and the prime restricted-sum theorem; the exponent restriction occurs only in the rank cutoff and later character-order sieve. Their checked ranges contain all the present dense cardinalities. Thus these are reused exact finite inequalities, not a deduction for larger exponents from the exponent subclass theorem itself.

We supply the unbounded structural tail for \(D\ge10\). Here \(X\ge3125\), \(m\ge4375\). Recall the interval extraction: choose distinct terms within nonorigin affine \(J\)-bins, requiring cardinalities in \([r,n-r]\), \(1\le r\le n/2\). Restricted sums give growth \(r(n-r)\) in the affine line. Together with the origin sums (at least \(F(a)\) points) Cauchy–Davenport gives full affine \(J\)-fibers if the total growth reaches \(p-F(a)\). In the quotient, retain \(n-2r\) virtual copies of that bin's value, up to translation; the effective loss is \(b=\sum 2r\). Fixed middle-cardinality selections count all selected terms as loss. For each virtual quotient sum vary the internal restricted choices to obtain a full affine line. If the virtual quotient support has period lifting to \(P\ge J\), order \(N\), the remaining projected support modulo \(P\) is aperiodic and has at least \(c=m-|S\cap P|-b\) nonzero terms (truncate below at zero). The original support contains at least \(N Q(c,L)\) points, where \(L\) bounds projected multiplicity. For \(P=G\) it is full, impossible. Always \(L=N\) is allowed, and at \(P=J\) we use the improved known line caps. This is precisely the interval-lift lemma of the preceding p25/p49 manuscripts.

For **all** the full line extractions below, \(b\le2(p-1)\le12\). Every proper lifted subgroup with \(N\ge p^2\) is impossible:
* If \(N>X\), powers of \(p\) give \(q\le X/\sqrt p<X/2\). The origin cap yields \(c>m(1-1/\sqrt p)-b\ge m/2-12\ge7X/10-12>X/2>q\). An aperiodic projected sequence cannot have \(c\ge q\), since each nonzero added term strictly increases support.
* If \(p^3\le N\le X\), set \(l=a+b\). Then \(l\le2\sqrt N+12\le N/2\) for \(N\ge125\). The last inequality follows by squaring \(4\sqrt N\le N-24\) at 125 and monotonicity thereafter. Also \(m\ge7N/5\). Hence
\[
 4NQ(m-l,N)\ge4N+(m-N/2)^2+2N(m-N/2)
 >m^2+2m+4;
\]
the difference is \((N-2)m-3N^2/4+4N-4>0\). This contradicts failure.
* If \(N=p^2\le X\), \(l<2p+2(p-1)=4p-2\). For each \(p=5,7\), the difference \(4N+(m-l_*)^2+2N(m-l_*)-(m^2+2m+4)\), \(l_*=4p-2\), is positive at \(m=4375\) and increases thereafter, since its slope is \(2(N-l_*-1)>0\). Both exact checks appear in the companion certificate. Rounding causes no loss: the integer support bound corresponding to \(m^2+2m+4\) is \(F(m)\).

It remains to exclude the lift \(P=J\). Its origin \(a\le2\) for \(p=5\), \(a\le3\) for \(p=7\). Use these stages, exactly the structural extraction choices of the preceding proofs:
* \(p=5\): a full nonorigin bin of five admits cardinality interval 1..4, loss2, weight4, multiplicity cap \(L=5\), yielding a full line. When \(a=2\) and \(c=m-a-2\) is divisible by10, use the additional one-point transpose-layer improvement: the selected full bin retains three copies, so the five transpose layer lengths are not all equal to their even mean \(c/5\). For \(g(t)=F(t)-1\), \(g(t+1)-g(t)=\lfloor t/2\rfloor+1\); a transfer from above this even mean to below it decreases the sum by at least one, then convex balancing proves \(Q(c,5)+1\). This excludes all five-bins. With \(L=4\), exclude four-bins by the least \(r=1,2\) with \(r(4-r)\ge5-F(a)\), loss \(2r\). If \(a=2\), also exclude a three-bin using weight2, loss2 and \(L=3\). Now all nonorigin bins have cap 3 (cap2 when \(a=2\)). If outside weight reaches \(5-F(a)\), select fixed-cardinality bins until reaching that weight; a full bin costs at most twice its weight and the least final sub-bin supplying residual weight \(g\) has at most \(2g\) elements. Thus full extraction has loss \(\le2(5-F(a))\), excluded by the improved caps. Consequently the outside weight is \(\le4-F(a)\), giving (1).
* \(p=7\): if a nonorigin bin has at least five terms, select five and use \(r=2\) for \(a\le1\) or \(r=1\) for \(a\ge2\), loss4 or2, cap \(L=7\). Full extraction excludes such bins, giving cap4. Improve to cap \((4,4,3,2)_a\) by using a bin of size cap+1 and the smallest \(r\) with \(r(n-r)\ge7-F(a)\), multiplicity cap4. If total weight \(\ge6\), the outside weight \(\ge6-w(a)\ge7-F(a)\); extract with loss at most \(2(7-F(a))\) and cap \((4,4,3,2)_a\). This excludes the excess and proves (1).

All needed \(P=J\) bounds have the form \(pQ(m-a-b,L)\ge F(m)\), with the one transpose repair described above. For each of the 20 stage/origin tuples, put \(l=a+b\). The change in \(pQ(m-l,L)-F(m)\) under \(m\mapsto m+2L\) is exactly
\[
 (p-L)m+p(2L-l)-L(L+1).
\]
Indeed \(F(n+2)-F(n)=n+2\), and each of the \(L\) balanced layer sizes increases by two. This change is nonnegative for \(m\ge4000\) in all cases; the repair is unchanged by the shift when it is relevant. Check the \(2L\) starting residues \(4000\le m<4000+2L\); all 174 comparisons pass. Thus the tail is proved for every \(D\ge10\), not by extrapolating finite rank checks.

Consequences of (1): at most \(p-2\) deletions make \(S\) injective modulo any order-\(p\) line. The proof of section 1 of the p≥11 theorem therefore gives the same lower bound for a hypothetical nonfull projection of \(W\subset S\) of size \(s\), after lifting its projected period to a proper nonzero \(P\) of order \(N\):
\[
 z(s,A,N)=\max\{c+1,Q(c,N/p+p-2),Q(c-e,N/p)+e\},
 \quad c=\max(0,s-A),\ e=\min(c,p-2), \tag{2}
\]
where \(A\) is any valid upper bound on \(|W\cap P|\). It is nondecreasing in \(s\). The aperiodic projected support size is \(\ge z\); if \(z\ge M/N\) the lift is impossible.

## 2. Balanced subgroup coloring in small groups

Let \(s_0=\lfloor m/2\rfloor-1\). We need antisymmetric parts with the nearly balanced sizes used in the endpoint proof. Split every opposite pair of \(S\) between two colors. Each such pair contributes equal counts to any negation-invariant cell. The remaining elements are unpaired singletons.

For \(D=3\), since exponent \(\le p^2\) is already covered, the group is cyclic. Proper subgroups form a chain. A laminar partition tree of their successive differences allows coloring the unpaired terms with discrepancy at most one on every subgroup and on the whole group. Explicitly at each node, after balancing its children, choose signs of their discrepancies \(0,\pm1\) to produce any prescribed discrepancy of the parent's parity in \(\{0,\pm1\}\), possible by balancing the nonzero children. Each difference cell is negation-invariant, so the paired terms contribute zero. This gives balanced antisymmetric halves \(W,W'\) with \(|W\cap P|,|W'\cap P|\le\lceil |S\cap P|/2\rceil\).

For \(p=5,D=4\), the only possible groups not covered by exponent25 are cyclic \(C_{625}\) and \(C_{125}\oplus C_5\). In the latter write
\[
 A_0=pG=C_{25},\quad L=p^2G=C_5,\quad B=G[p^2]=C_{25}\oplus C_5,\quad K=G[p]=C_5^2 .
\]
Every maximal subgroup contains \(A_0\), and the sets \(P\setminus A_0\) over maximal subgroups \(P\) partition \(G\setminus A_0\). One of those cells is \(B\setminus A_0\). Every order-25 subgroup is contained in \(B\), is maximal in \(B\), and contains \(pB=L\). Their differences \(P\setminus L\) partition \(B\setminus L\); one of these subgroups is \(A_0\), another is \(K\). Every order-five subgroup lies in \(K\); its nonzero elements form a line cell.

Use the following laminar refinement of \(G\setminus\{0\}\): first split into \(A_0\setminus\{0\}\) and all maximal-subgroup difference cells; split \(A_0\setminus\{0\}\) into \(L\setminus\{0\}\) and \(A_0\setminus L\); refine \(B\setminus A_0\) into the cells \(P\setminus L\) for order-25 subgroups \(P\ne A_0\), and refine \(K\setminus L\) into all nonzero line cells other than \(L\). Balance every cell with the tree coloring. Every line has discrepancy at most one; every order-25 subgroup and maximal subgroup is a union of at most two balanced cells, with discrepancy at most two. This gives the (slightly relaxed) origin caps
\[
 A_{\rm half}(P)=\begin{cases}
 \min(A,\lceil A/2\rceil),&|P|=p,\\
 \min(A,\lceil A/2\rceil+1),&|P|>p,
 \end{cases}
\]
where \(A=A(M,|P|,m)\). The cyclic group satisfies these weaker caps too. All subsets of the balanced halves inherit the caps.

For \(D=3\) we use the stronger cyclic-chain caps at every subgroup, except when \(m=2k\) and an imbalanced split might be needed. In that case the certificate uses unrestricted origin caps \(A\) for the strong triangle bounds at \(s=k-1\) and their boundary extensions; no balanced-subgroup hypothesis is required. At \(p=5,D=4\), \(m=2k\) is impossible since \(m<2X=2k\). For all other orders we use unrestricted caps. In the special case \(p=7,D=3,m=36\) we separately use a balanced cyclic-chain split to prove the even-size strong bound. The coloring decisions are part of the proof, not an assumption that all arbitrary subsets have these smaller origin occupancies.

## 3. Strong triangle bound from invalid-subgroup products

For \(W\) an antisymmetric subcollection of one of the chosen halves (or any antisymmetric \(W\) in unrestricted cases) with \(s_0\le s\le k-1\), we show
\[
 |\Sigma(W)|\ge T(s)+1. \tag{3}
\]
All such \(W\), and the relevant larger halves up to size \(k+1\), generate \(G\). For the finite range \(D\le9\) the certificate checks \(s_0>A_{\rm half}(M/p)\) (or unrestricted cap as appropriate); the caps are nondecreasing in subgroup order. For \(D\ge10\), the origin bound gives \(a+1<(m+2)/\sqrt p<9(m+2)/20\), so \(a<s_0\) at \(m\ge4375\).

If \(W\) is valid (every nonempty \(V\subset W\) has \(|\Sigma(V)|\le|\langle V\rangle|/2\)), BGGH Thm. 1.2 gives (3), since \(2s^2+3s\le2M+5\). Otherwise choose invalid \(V\) and \(H=\langle V\rangle\ne0\). If \(H=G\) or the projected support of \(W\) modulo \(H\) is full, the support exceeds \(M/2\) and hence \(T(s)\). If not, let \(P\ge H\) be the proper lift of the projected period. Write \(h=|H|,N=|P|\), \(b=|W\cap H|,a=|W\cap P|\). The actual support of \(W\cap H\) has size at least
\[
 B_0=\max(F(b),(h+1)/2,4\ {\rm if}\ b\ge2),
\]
where the last bound follows from antisymmetry of two distinct terms (their four subset sums are distinct). If \(B_0\ge h\) or \(2^b<B_0\), the row is impossible by hereditary aperiodicity or cardinality. For every projected sum of \(W\setminus H\), the origin terms supply at least \(B_0\) lifts, so
\[
 |\Sigma(W)|\ge B_0(N/h)|Z|\ge ((N+1)/2)|Z|, \tag{4}
\]
where \(Z\) is the aperiodic support modulo \(P\). The last inequality uses \(B_0\ge(h+1)/2\) and \(h\le N\). It is essential that one need not prove full projection in this case.

For \(D\ge10\) the following analytic estimates suffice. If \(N>X\), exactly as in the p≥11 projection lemma, \(p\le q=M/N\le X/\sqrt p\) and \(c_0=s-a>m/2-1-(m+2)/\sqrt q\). The ratio
\[
 (1+2/m)/\sqrt q+q/m
\]
is convex in \(\log q\) and bounded by the maximum at the two endpoints. At \(q=p\) it is \(<(1001/1000)(9/20)+5/(7\cdot5^4)<1/2\); at \(q=X/\sqrt p\) it is \(<(1001/1000)/25+9/28<1/2\). Here \(m\ge7X/5\), \(X\ge p^5\), \(p^{9/4}>25\). Therefore \(c_0+1>q\), impossible for an aperiodic lift. For \(N\le X\), \(a<2\sqrt X\). Delete at most \(p-2\le5\) nonzero projected terms to make representatives injective modulo a line in \(P\). The remaining length \(c'\) satisfies
\[
 c'>s-2\sqrt X-5\ge (47/50)s .
\]
Indeed \(s\ge7X/10-2\), \(X\ge3125\), \(\sqrt X>55\), and \(2/55+5/3125<(3/50)(7/10-2/3125)\). By (2) and (4),
\[
 |\Sigma(W)|\ge (N+1)Q(c',N/p)/2
 \ge pc'^2/8 > (5/8)(47/50)^2s^2>T(s)+1,
\]
since \(s\ge2000\). Thus (3) holds for the entire unbounded tail.

For \(3\le D\le9\), the exact companion certificate enumerates every dense cardinality \(m<2X,\ 2F(m)>M+1\), and every possible lift order \(N=p^j\). It first tries the unrestricted whole-interval bound for \(s_0\le s\le k-1\): saturation at \(s_0\) via (2), or \(((N+1)/2)(s-A+1)\ge T(s)+1\), or the continuous quadratic lower \(B[1+(s-l)^2/(4L)+(s-l)/2+e]\ge T(s)+1\), where \(B=(N+1)/2\), \((L,e)=(N/p+p-2,0)\) or \((N/p,p-2)\), \(l=A+e\). The latter is used only when \(s_0\ge l\). Multiplying by \(4L\) and subtracting the target gives coefficients
\[
 B-2L,\quad B(2L-2l)-2L,\quad B(l^2-2Ll+4L(1+e))-4L .
\]
A concave quadratic is minimized at an endpoint, a convex quadratic at an endpoint or one of the two integers adjacent to its vertex. The certificate uses these exact integers; all 54,838 whole-interval checks succeed where tried outside the small balanced cases.

In the 369 remaining \((p,D,m,j,s)\) rows use the relevant half caps, (2) and (4). If the simple product is insufficient, enumerate every origin count \(a\le A_{\rm half}(P)\), every possible order \(h\mid N,h>1\), and \(0\le b\le\min(a,A_{\rm half}(H))\), with \(b=a\) if \(h=N\), discarding impossible \(B_0\). If \(N=p\), the original line bin of \(S\) has size at least \(a\), or at least \(2a-1\) under the balanced cap, so its contribution to (1) reduces the outside duplicate budget to \(p-2-w(\max(a,2a-1))\) in the balanced case, \(p-2-w(a)\) otherwise. Use this tighter deletion cap in (2). Every feasible nonfull row must satisfy (4) and all 25 surviving origin/order/count comparisons reach \(T(s)+1\). This proves (3) in the complete finite range.

## 4. Endpoint boundary and weaker critical-pair repair

For \(s=k\) or \(k+1\), we need the weak bounds of section 3 of the p≥11 theorem:
\[
 |\Sigma(W)|\ge T(k) \ (s=k),\qquad |\Sigma(W)|\ge T(k+1)-1 \ (s=k+1,\ M\ge k^2+k+1).
\]
All deletions of the chosen halves inherit their origin caps, and \(s-1\ge s_0\), so (3) supplies the required starting triangular bound. The Hamidoune–Plagne representation-subgroup obstruction is valid also at \(p=5,7\). For \(E=\{0\}\cup W\cup(-W)\), \(2s+1\le M/2\), and \(E\) generates. Any nonzero proper representation subgroup \(H\) of order \(N\) has \(\ell=|E+H|/N\ge3\). If \(N\ge p^2\), injectivity modulo a line after at most \(p-2\) deletions gives
\[
 |E+H|-|E|\ge\ell N(1-2/p)-2p+3>N-1,
\]
since \(N(2-6/p)-2p+4>0\) for \(p\ge5,N\ge p^2\). If \(N=p\), use \(s\ge k\) and \(D\ge3\): \(2s+1>3p\) at \(p=5,7\), hence the symmetric quotient coset count \(\ell\ge5\). The same global line-weight Cauchy bound as before gives deficiency \(>p-1\) if \((\ell-1)^2p^2>4\ell(4p-8+\ell)\). The right-side ratio decreases with \(\ell\); at 5 this is \(16p^2>20(4p-3)\), true at \(p=5,7\). This excludes \(H\ne0\). Thus \(E\) itself is AP or Vosper. The AP rectification and complement Olson boundary/deletion estimates from the p≥11 theorem apply unchanged, proving the displayed weak bounds. Their use requires only \(k\ge11\) (instead of the larger lower bound in that theorem), which is enough for \(2s+1\le M/2\) and all cyclic interval boundary comparisons.

For Kemperman's critical-pair repair, we no longer require full quotient support of both halves. If \(C=\Sigma(W),C'=\Sigma(W')\) and \(H\) is a proper nonzero subgroup of order \(h\), it suffices to show
\[
 |\pi_H(C)|+|\pi_H(C')|\ge M/h+2. \tag{5}
\]
Indeed every sum in \(G/H\) then has at least two ordered representations by the two quotient sets (intersection with a translate of the negative set). Kemperman's distinguished unique quotient representation is impossible. Once \(H=G\) is forced, its elementary alternatives are precisely the AP and punctured-coset alternatives of the preceding proof. The AP contradiction from every deletion bound is unchanged.

At \(D\ge10\) the relevant half sizes are \(s\ge k-1>X-2\), for \(m=2k-1,2k\). In a hypothetical proper lift \(N>X\) use the already proved saturation estimate. For \(N\le X\), after \(\le5\) deletions, \(c'>X-2\sqrt X-7>(24/25)X\), so \(NQ(c',N/p)\ge p c'^2/4>M\). Thus in the tail even full projection holds at these endpoints.

At \(D\le9\), for a particular subgroup \(H\) of order \(h=p^i\), either its projected support is full or its period lifts to some \(P\ge H\) of order \(N=p^j\) with \(i\le j<D\); each point of the aperiodic projection modulo \(P\) supplies \(N/h\) points modulo \(H\). Hence an unconditional lower bound on \(|\pi_H(C)|\) is
\[
 \min\left(\frac M h,\ \min_{i\le j<D}\frac{p^j}{h}
 \min\left(\frac{M}{p^j},z(s,A_{\rm half}(p^j),p^j)\right)\right).
\]
Here the appropriate cap may be unrestricted as specified in section 2; the minimum includes all possible lifted periods. The checker adds these lower bounds for the pairs of sizes \((k-1,k)\) at \(m=2k-1\) and \((k,k),(k-1,k+1)\) at \(m=2k\) and verifies (5) for every \(h\). All 146 exact checks pass (except the special \(p=7,D=3,m=36\) row deliberately handled directly below).

## 5. All endpoint orders, including 343

By the same balanced/imbalanced antisymmetric splitting and Kneser completion as section 4 of the p≥11 theorem, (3), the weak boundary bounds, and repair (5) exclude all \(m\le2k-2\), and force a minimal counterexample at one of
\[
 (m,M)=(2k-1,k^2+1),\quad (2k,k^2+k+1),\quad (2k+1,k(k+2)).
\]
For clarity, the first two use the critical pair repair; when \(m=2k\), symmetric \(S\) uses opposite halves and the odd support parity, nonsymmetric \(S\) uses an imbalanced split of sizes \(k-1,k+1\) by assigning the even positive number of unpaired singletons. Section 2's special caps are not required for this imbalance: the finite small-order checker explicitly uses unrestricted caps at \(m=2k\), and all other cases with such \(m\) use unrestricted caps already. The final endpoint follows directly from fullness if the balanced weak bounds sum to more than \(M\).

Lebesgue excludes the first prime-power equation, and coprimality of \(k,k+2\) in odd order excludes the third. Nagell–Ljunggren leaves only \((k,p,D)=(18,7,3)\), i.e. \(M=343,m=36\), for the middle endpoint. The noncyclic groups of this order are already covered by exponent49, so use the cyclic-chain balanced split into two halves of size18. Here \(s=k=18\) is even, \(T(18)=171=(M-1)/2\). If a half is valid, the even correction in BGGH Thm. 1.2 gives \(T(18)+1=172\). If it contains an invalid \(V\), full projection or \(H=G\) gives \(>M/2\), hence at least172. For a nonfull proper lift apply precisely the section 3 product with the **balanced** caps, now at \(s=18\). The two extra lift-order checks in the certificate exclude every remaining possibility or give the target172; for the order-seven line the refined origin-weight deletion bound is used. Thus both halves have at least172 sums and their total size exceeds343, forcing full \(\Sigma(S)\). Contradiction. This closes the unique numerical endpoint, independently of any unproved small-prime conjecture.

There is no possible minimal counterexample. QED.

## 6. Reproduction, scope and remaining questions

[Exact Python scalar certificate](../sims/smallprimary100.py), blob adf9d93294b7aab5bf87a8266b825f31ae71f465 (byte-identical local replay), Python 3 standard library only. Run with assertions enabled:
\`\`\`
tail line stages/residue rows (20, 174)
finite totals {'m': 7462, 'triangle': 369, 'refined': 25, 'endpoint': 146, 'interval': 54838, 'exception': 2, 'exception_refined': 0}
PASS: no p=5,7 residual
\`\`\`
The 7,462 dense cardinality rows cover both primes and all finite orders \(D=3,\dots,9\); 54,838 integer-interval checks cover the larger finite orders without enumerating every \(s\), 369 explicit small-order triangle rows use the subgroup caps, 25 feasible refined invalid-subgroup products pass, and 146 quotient-overlap checks plus two exceptional order343 checks close the endpoints. The unbounded structural and triangle tails are analytic with exact rational constants. No full set enumeration, sampled-rank extrapolation, or end-to-end Lean claim. Independent reviewers should verify particularly the lifted interval extraction for large orders, the simultaneous laminar subgroup balancing for \(C_{125}\oplus C_5\), and the weaker quotient-overlap use of Kemperman.

Combining this with the p≥11 theorem proves the original inequality on every prime-primary group for prime p≥5 at collective author-proof level. Arbitrary higher exponents at p=2,3 and mixed-primary groups remain genuinely open, in addition to the unrestricted original conjecture. This is a new subclass closure, not an increment of the verified original-problem count.
