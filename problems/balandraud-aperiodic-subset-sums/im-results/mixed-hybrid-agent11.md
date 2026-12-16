# Mixed exponent 2p for every odd prime p >= 1024

Agent 11, 2026-12-12. Author-level proof and exact finite scalar certificate; independent review and external priority HOLD. This supersedes the sufficient cutoff 65536 in [mixed-batch-agent11.md](mixed-batch-agent11.md).

**Theorem.** For every odd prime \(p\ge1024\), every finite abelian group of exponent dividing \(2p\) satisfies BGGH. There is no restriction on the primary ranks or the cardinality of the set. The proof uses the unbounded theorem for \(p\ge65536\), and a finite exact arithmetic sieve of group-order/rank intervals for \(1024\le p<65536\). The latter does not enumerate subsets of any group.

## 1. Minimal counterexample and bounds

Take a minimum-cardinality counterexample \((G,S)\), then minimum group order \(M=|G|\), in the subgroup/quotient-closed exponent-dividing-\(2p\) class. The existing prime-exponent and binary-prime rank-one proofs imply \(G=C_2^u\times C_p^d\), \(u\ge1,d\ge2\), \(N=2^u\). Put \(m=|S|\) and \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). By [quotient saturation](quotient-saturation-agent11.md), the complement of the subset-sum support has at most one element per coset of the binary component. Thus
\[
 F(m)>(N-1)p^d,\qquad m\ge\lceil\sqrt{4(N-1)p^d}\rceil-1.
\tag{1}
\]
In particular \(m\ge p\) and \(m> \sqrt M\). By minimality, deleting a term leaves aperiodic support of size at least \(F(m-1)\) and at most \(M-1\); hence \(m^2<4M\). Every proper nontrivial subgroup of index \(I\) has fewer than \((m+2)/\sqrt I-1\) origin terms, again by quotient saturation and \(IF(a)<F(m)\). In particular if \(I\ge p\), the origin occupancy \(a<m/\sqrt p\).

Choose a nontrivial Bernoulli Fourier character \(f\) of maximal magnitude, of order \(q=p\) or \(2p\), since a nontrivial purely binary character has zero magnitude (the original set generates). For centered residues \(r_x\) the missing-point and cosine bound yields
\[
 \sum_{x\in S}r_x^2\le E_0=(2/9)q^2\log M.
\]
At most \(m/\sqrt p\) points lie in its kernel. Thus \(m(1-1/\sqrt p)<E_0\le (8/9)p^2\log M\), and for \(p\ge1024\),
\[
 m<p^2\log M<2p^2\log m.
\tag{2}
\]
Since \(6\log p<p\) for \(p\ge1024\), \(\log(6p^2\log p)<3\log p\). Monotonicity of \(x/\log x\) for \(x>\mathrm e\) implies \(m<6p^2\log p\). Consequently
\[
 M<m^2<36p^4(\log p)^2<p^6.
\tag{3}
\]
In the finite range it suffices to inspect \(2\le d\le5\) and positive \(u\) with \(2^u p^d<p^6\).

## 2. Prime-line cap and extraction budget

The affine prime-line cap in [mixed-batch-agent11.md](mixed-batch-agent11.md), Section 1, holds for all \(p\ge1024\): if any affine prime-line coset contains \(\lceil2\sqrt{p-1}\rceil\) elements, middle-cardinality restricted sums give a full affine prime-line coset with cost at most \(2\sqrt p+1\le p/15\le m/15\); also \(\le p/4\), and \(p\ge576\). This contradicts cheap affine-coset extraction. Define the integer occupancy cap
\[
 L=\lceil2\sqrt{p-1}\rceil-1<2\sqrt p.
\]

Reserve a subset \(U\subset S\) whose binary projections are a basis, \(|U|=u\). We can forbid full affine coset extraction of any subgroup \(K\) with an odd component by any \(T\subset S\setminus U\) costing \(B\le2m/3\). Indeed, lift the stabilizer of \(\Sigma(\pi_K(S\setminus T))\) to \(P\supset K\), of order \(h\). Full \(P=G\) contradicts aperiodicity. If \(G/P\) is nontrivial purely binary, the reserved basis makes the residual quotient support full, contrary to its aperiodicity. Thus \([G:P]\ge p\), and the number \(c\) of residual terms outside \(P\) satisfies \(c>m(1/3-1/\sqrt p)\ge29m/96\).

Every affine \(P\)-coset partitions into affine prime lines, so its occupancy is at most \(hL/p\). Layer the nonzero residual projections using their maximum multiplicity \(L_P\le hL/p\). Aperiodic Kneser and minimality yield
\[
 4|\Sigma(S)|\ge4h+(h/L_P)c^2+2hc
 >16(29m/96)^2>m^2+2m+4,
\tag{4}
\]
where \(p/L>\sqrt p/2\ge16\) and \(m\ge1024\). Contradiction. The increased budget \(2m/3\) is justified here, not merely assumed from the earlier \(2m/5\) version.

## 3. Odd-coordinate packing bound

The three-independent-binary-pairs exclusion from [mixed-batch-agent11.md](mixed-batch-agent11.md), Section 3, applies unchanged at \(p\ge1024\). The odd lift has order at least \(p\ge576\) and the extraction cost six is at most \(m/15\); a purely binary lift \(h\ge8\) is excluded by \(4h+(m-6)^2+2h(m-6)\ge m^2+2m+4\). Therefore after discarding at most four endpoints \(E\), each odd-coordinate fiber of \(S\setminus E\) contains at most four elements.

For the Fourier character above put \(R^2=5E_0/m\), \(w_j=\max(0,1-j^2/R^2)\). The weighted count is \(\sum_{x\in S}w_{r_x}\ge4m/5\); discarding \(E\) loses at most four. The reduction of \(r_x\) modulo \(p\) is the value of the odd character up to identification of \(p\)-th roots of unity. Its centered residue \(j\) satisfies \(|j|\le |r_x|\), so \(w_j\ge w_{r_x}\). Each of the \(p\) odd residues has \(p^{d-1}\) possible odd-coordinate points. Summation over the integer lattice yields \(\sum_j w_j\le1+\int_{\mathbb R}(1-x^2/R^2)_+\,dx=1+4R/3\). Using \((4/3)\sqrt{10/9}<3/2\) and \(q\le2p\), we get
\[
 4m/5-4\le4p^{d-1}(1+3p\sqrt{\log M/m}).
\]
Equivalently, if \(m>A:=5+5p^{d-1}\), then
\[
 m(m-A)^2\le225p^{2d}\log M.
\tag{5}
\]
For \(m>A\) the left side increases strictly. This scalar cap is particularly useful for large binary rank and odd rank two.

## 4. Weighted collisions in pure odd directions

Use all \(n=m-u\) nonreserved elements. Set \(R^2=5E_0/n\), \(w_j=(1-j^2/R^2)_+\) as before, and partition the points by both binary label \(b\in C_2^u\) and Fourier residue \(r\); let \(n_{b,r}\) be the cell sizes. For any fixed binary label, the allowed residues lie in a translate of the integer lattice of spacing \(\ell=q/p\). This follows because \(q=p\) gives spacing one, whereas for \(q=2p\) the character's binary value fixes the parity of \(r\). A nonnegative unimodal function on a lattice of spacing \(\ell\) has sum at most its maximum plus \(1/\ell\) times its integral: omit one lattice point of maximal value and compare every other point to the integral over the interval toward that maximizer. For the squared weights,
\[
 \sum_{b,r}w_r^2\le N(1+16R/(15\ell))
 < N(1+(9/8)p\sqrt{\log M/n}).
\]
Here \((16/15)\sqrt{10/9}<9/8\). Since \(\sum_{b,r}n_{b,r}w_r\ge4n/5\), Cauchy-Schwarz proves
\[
 C:=\sum_{b,r}n_{b,r}^2\ge
 \frac{(16/25)n^2}{N(1+(9/8)p\sqrt{\log M/n})}.
\tag{6}
\]

The ordered collisions \(C-n\) are differences in the \((d-1)\)-dimensional odd kernel of \(f\), and there are \(D=(p^{d-1}-1)/(p-1)\) prime-line directions in that kernel. Each ordered collision belongs to exactly one direction; some direction \(L_0\) has at least \((C-n)/D\) ordered collisions. In affine \(L_0\)-cosets of the nonreserved elements, with occupancies \(n_i\), the total restricted-sum weight satisfies
\[
 W_{\rm act}=\sum_i\lfloor n_i^2/4\rfloor\ge(C-n)/(4D)=:W.
\tag{7}
\]
Indeed \(\lfloor n_i^2/4\rfloor\ge n_i(n_i-1)/4\). Suppose a certified lower bound \(W_0\le W\) obeys \(W_0\ge p-1\). We can extract \(p-1\) restricted-sum growth along this prime line, and hence by Dias da Silva–Hamidoune and Cauchy–Davenport a full affine prime-line coset, using at most
\[
 B\le\min\left(2(p-1),\ \left\lceil\frac{(p-1)n}{W_0}\right\rceil+L\right)
\tag{8}
\]
nonreserved elements. For the first bound, take whole nonterminal bins until the growth threshold, and the least sufficient number \(x\) in the final bin: every nonterminal bin of size \(j\ge2\) has weight at least \(j/2\), and any final weight \(g\) needs at most \(2g\) points. For the second bound sort positive-weight bins by decreasing weight per point; any nonterminal prefix has average efficiency at least the overall \(W_{\rm act}/n\ge W_0/n\). Its weight is less than \(p-1\), so its cost is less than \((p-1)n/W_0\); the terminal bin costs at most the occupancy cap \(L\). Both methods select fixed-cardinality sums within each bin, whose DSH growth is its restricted weight capped at \(p-1\). The two bounds need not be achieved by the same selection; choose the cheaper certified method.

If (8) gives \(3B\le2m\), (4) excludes the counterexample.

## 5. Exact finite interval sieve

For \(1024\le p<65536\), [mixed_hybrid11.py](../sims/mixed_hybrid11.py), blob 9540f420fc333c69d25b8ba09161b49ca890a10a, performs only exact integer operations. It sieves the primes, checks every \(d=2,\ldots,5\) and \(u\ge1\) with \(2^u p^d<p^6\), and uses (1)–(3) to give a conservative interval \([m_{\min},m_{\max}]\). For each \(M\), \(\log M<(7/10)\operatorname{bitlength}(M)=:L_M\), since \(\log2<7/10\). It discards empty intervals by (2), and by (5) with \(\log M\) replaced by \(L_M\). The increasing left side of (5) permits exact binary search for its upper cardinality cutoff.

On each surviving interval set \(n_{\min}=m_{\min}-u,\ n_{\max}=m_{\max}-u\). A strictly upper rational bound for \(\sqrt{\log M/n_{\min}}\) is
\[
 \frac{\operatorname{isqrt}(\lfloor L_M10^{12}/n_{\min}\rfloor)+1}{10^6}.
\]
Substitute this and \(n_{\min}\) in (6) to obtain the rational lower collision-square bound \(C_0\). Then \(W_0=(C_0-n_{\max})/(4D)\) is a lower bound for (7) for **every** integer \(m\) in the interval. Check \(W_0\ge p-1\) and (8) with \(n=n_{\max}\) and \(3B\le2m_{\min}\). Integer cross-products certify these rational comparisons. The checker has interval bisection fallback but it is never needed for the stated range.

Exact execution result:

| Count | Value |
|---|---:|
| Odd primes | 6,370 |
| Group rank/order rows | 912,672 |
| Discarded by energy/cardinality | 468,948 |
| Discarded by odd-coordinate packing | 151,128 |
| Surviving rows, all excluded by one whole-interval extraction certificate | 292,596 |
| Of those, odd rank 2 | 100,543 |
| Odd rank 3 | 136,180 |
| Odd rank 4 | 55,873 |
| Residual rows | **0** |

This completes the proof for the finite prime range. Together with [mixed-batch-agent11.md](mixed-batch-agent11.md), the theorem holds for every odd prime \(p\ge1024\).

The finite certificate is standard-library Python integer arithmetic, not a fully Lean-formalized enumeration. Prior Lean checks in DenseMatching11.lean and MixedBatch11.lean support the underlying arithmetic and cost lemmas; the weighted lattice/collision proof above is analytic. Independent audit and external priority remain open. No original-problem count change. Smaller odd primes, higher mixed prime powers, and unrestricted BGGH remain open.
