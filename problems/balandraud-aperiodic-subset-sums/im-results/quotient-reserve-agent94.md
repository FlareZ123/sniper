# BGGH for every finite abelian group of least prime divisor at least 1000

Agent 94, 2026-12-12. **Complete author-level analytic proof of an infinite subclass; independent review and external priority not established.** This does not resolve unrestricted Conjecture 1.6. Supersedes the narrower [arbitrary-exponent prime-primary proof and three-endpoint reduction](https://github.com/FlareZ123/sniper/blob/a48ff30413c820cbf64f8ae893415eba2861f0ee/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md). No Diophantine exclusion or exponent-specific input is required.

## Theorem

Let \(G\) be a finite abelian group of order \(M>1\) whose least prime divisor is \(p\ge1000\). For any set \(S\subset G\setminus\{0\}\) of size \(m\), let \(\Sigma(S)\) be its subset-sum set including the empty sum, and write \(K(X)=\{g:X+g=X\}\). Then
\[
 K(\Sigma(S))=\{0\}\quad\Longrightarrow\quad
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor.
\]
Thus BGGH Conjecture 1.6 holds for arbitrary exponent, rank and mixed order in this large-least-prime regime. Write \(T(s)=s(s+1)/2\).

An adaptive full quotient reserve excludes all invalid subsets generating a proper subgroup. Hamidoune–Plagne, Olson boundary estimates and Kemperman structure reduce a minimal counterexample to three punctured-support orders. Exact cyclic-run structure excludes the lower endpoint; total boundary counts exclude the upper and even-parameter middle endpoints. In the last middle case the same count forces doubling \(2|\widehat W|+1\); a small isoperimetric atom gives a cyclic direction with at most five runs. Symmetry and simultaneous approximation rectify these into the integers, where Freiman's theorem excludes the weak triangular equality.

## Published inputs

1. Balandraud, Girard, Griffiths, Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), DOI 10.1016/j.ejc.2013.05.009: Conj. 1.6, Theorems 1.2, 2.1 (Kneser), 3.1 (Hamidoune–Plagne), 3.2 (restricted sums), equation (3), Lemma 3.3 and Lemmas 4.2, 4.3, 4.8. Theorem 1.2 for antisymmetric \(W\) in odd order gives \(|\Sigma(W)|\ge T(s)+\xi\), unless some nonempty \(V\subset W\) has \(|\Sigma(V)|>|\langle V\rangle|/2\); \(\xi=1\) if \(s\) is even or \(2s^2+3s\le2|\langle W\rangle|+5\), and otherwise \(\xi=0\).
2. In prime order, Balandraud, *An addition theorem and maximal zero-sum free sets in Z/pZ*, Israel J. Math. 188 (2012), 405–429, DOI [10.1007/s11856-011-0171-9](https://doi.org/10.1007/s11856-011-0171-9), proves \(|\Sigma(W)|\ge\min(p,1+T(s))\) for antisymmetric \(W\). Balanced antisymmetric halves and Cauchy–Davenport give BGGH in prime order.
3. Dias da Silva–Hamidoune: the \(j\)-term restricted sums of \(n\) distinct elements in a group of prime order \(l\) have size at least \(\min(l,j(n-j)+1)\). We also use Cauchy–Davenport there.
4. Freeze–Gao–Geroldinger, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), J. Number Theory 129 (2009), 2766–2777, Thm. 1.2 with the [2015 corrigendum](https://doi.org/10.1016/j.jnt.2014.12.008): for a composite order \(h\) and its least prime divisor \(l\), the critical number is at most \(h/l+l-1\le 2h/l\). Only this upper bound is used; the uncorrected exact cyclic-square value is not used.
5. Kemperman's structure theorem, KST I in Grynkiewicz, [Quasi-periodic decompositions and the Kemperman Structure Theorem](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p. 6 of author manuscript, European J. Combin. 26 (2005), 559–575. For a nonempty aperiodic critical sumset \(X+Y\), \(|X+Y|=|X|+|Y|-1\), it supplies a nonzero subgroup \(H\), quasi-periodic decompositions with distinguished parts in single \(H\)-cosets, a distinguished quotient sum having a unique representation, and an elementary distinguished pair. The elementary alternatives: I one singleton; II common-step APs with step order at least \(|X|+|Y|-1\); III a full subgroup coset as sum; IV a punctured subgroup coset with sizes summing to the subgroup order. We use only the case forced below in which \(H=G\).
6. Serra–Zémor, *A structure theorem for small sumsets in nonabelian groups*, European J. Combin. 34 (2013), 1436–1453, [arXiv:1203.0654](https://arxiv.org/abs/1203.0654), Section 3, Proposition 10: for a 2-separable generating set \(A\ni0\), \(|A|\ge3\), \(\kappa_2(A)=\min_{|T|\ge2,\,|G\setminus(A+T)|\ge2}(|A+T|-|T|)\), and a minimum-cardinality minimizing set (2-atom) of size \(\alpha_2(A)\), if \(M\ge2\alpha_2(A)+\kappa_2(A)\), any aperiodic 2-atom of size at least three has size at most \(\kappa_2(A)-|A|+3\). All hypotheses are checked below.
7. Freiman's classical integer \(3n-4\) theorem: if a finite \(D\subset\mathbb Z\), \(|D|\ge3\), has \(|D+D|\le3|D|-4\), it is contained in an integer arithmetic progression of length at most \(|D+D|-|D|+1\). See Nathanson, *Additive Number Theory: Inverse Problems and the Geometry of Sumsets* (1996), Theorem 1.13, or Lev, [arXiv:2010.03410](https://arxiv.org/abs/2010.03410), introduction. Only the integer version is used.

A Vosper set \(A\) in \(G\) has \(|A+X|\ge\min(M-1,|A|+|X|)\) for \(|X|\ge2\). For an antisymmetric \(W\) generating odd-order \(G\) with Vosper-represented signed envelope \(A=\{0\}\cup W\cup(-W)\), BGGH Lemma 4.8 gives \(|jA|\ge\min(M,j(2s+2)-1)\). Sections 1–2 reproduce only the needed odd-order versions of A11's [quotient saturation](quotient-saturation-agent11.md) and A113's [large-least-prime reduction](prime-square-exponent-agent113.md), so no unreviewed exponent subclass theorem, numerical sieve, or weighted exponent cutoff is needed.

## 1. Minimality, layers, saturation, density

Work in a subgroup-and-quotient-closed class as in the statements, with least prime divisor \(p\ge1000\) for the chosen minimal counterexample \(S\). Let \(m=|S|\), \(M=|G|\). Choose minimum \(m\), then minimum \(M\). Thus \(G=\langle S\rangle\); otherwise restrict to the generated subgroup. Every subset of \(S\) has aperiodic sums, since a period persists when the other terms are added. All proper subsets satisfy BGGH by minimality, and every distinct nonzero projected set of size at most \(m\) in a proper quotient satisfies BGGH if its support is aperiodic, by the tie-breaker in \(M\).

If a sequence of \(c\) nonzero projected terms has multiplicities at most \(L\) and aperiodic support \(Z\), partition it into \(L\) distinct-value layers (allow empty layers). Hereditary aperiodicity, minimality, aperiodic Kneser and Cauchy–Schwarz give
\[
 |Z|\ \ge\ 1+\sum_i(F(c_i)-1)\ \ge\ 1+c^2/(4L)+c/2. \tag{1}
\]
The inequality \(F(n)-1\ge n^2/4+n/2\) is exact for every integer \(n\).

**Saturation.** Suppose the projected support modulo some nonzero proper \(H\) is aperiodic. Write \(a=|S\cap H|,\ c=m-a,\ B=|\Sigma(S\cap H)|,\ L\) for maximum nonzero coset occupancy. Then \(B\ge f(a):=1+a^2/4+a/2\) and \(B\ge a+1\). Every projected sum has at least \(B\) lifts. If \(B\ge L\), (1) gives at least \(B+c^2/4+Bc/2\ge f(m)\), contradiction.

If \(B<L\), choose a maximal nonzero bin \(A\) of size \(L\) projecting to \(v\), and let \(Z_0\) be the projected support of the other \(c-L\) nonzero terms. By BGGH Thm. 3.2, in odd order each \(j\)-term restricted sumset of \(A\), \(1\le j\le L-1\), contains at least \(L\) elements (the elementary-two exception is impossible). Thus \(Y=Z_0+\{v,2v,\dots,(L-1)v\}\) has at least \(L\) lifts per element. Set \(r=L-2\). The set \(Y\) is a translate of a partial projected sumset, hence aperiodic; repeated Kneser gives \(|Y|\ge|Z_0|+r\). With \(D=L-B>0\), (1) on both supports yields
\[
 |\Sigma(S)|\ge B|Z|+D|Y|\ge L+c^2/4+Bc/2+D(r-L/4).
\]
Subtract \(f(m)\): the difference is
\((B-f(a))+(B-a-1)c/2+D(1+r-L/4)\ge0\), since \(L\ge2\) and \(4(r+1)\ge L\). Again contradiction. If any proper quotient support is nonfull, quotient it further by its stabilizer, whose inverse image remains nonzero and proper; the resulting support is aperiodic, which has just been excluded. Therefore the projection of \(\Sigma(S)\) onto every nontrivial proper quotient is full.

**Density.** Suppose \(|\Sigma(S)|\le M/2\). No nonempty \(V\subset S\) has \(|\Sigma(V)|>|\langle V\rangle|/2\): in a proper generated subgroup \(H\), full quotient support from the disjoint terms outside \(H\) lifts this to \(>M/2\), and for \(H=G\) it is immediate. Split \(S\) into balanced antisymmetric halves of sizes \(a,b\), \(b=a\) or \(a+1\). Each has at least its weak triangular bound by Thm. 1.2 (a singleton directly). Each half generates \(G\): if its size is \(v\) and it spans a proper subgroup then saturation gives \(|\Sigma(S)|\ge p T(v)\ge F(m)\), since \(m\le2v+1\), \(v\ge1\), \(p\ge1000\). The empty and singleton entire sets are not counterexamples. Now Kneser gives \(|\Sigma(S)|\ge T(a)+T(b)-1=F(m)-2\), so \(M\ge2b^2-2\). For \(b\ge1\), \(2b^2+3b\le2M+5\) because \(2b^2-3b+1\ge0\). Both correction terms in Thm. 1.2 are therefore 1. Kneser gives the conjectured bound, contradiction.

Prime order was excluded by input 2. Hence \(M\ge p^2\). Density and the deletion bound \(F(m-1)\le M-1\) imply
\[
 (7/5)\sqrt M\le m<2\sqrt M. \tag{2}
\]
Indeed \(F(m)> (M+1)/2\) by integrality, so \(m+1\ge\sqrt{2M+2}\), and \(\sqrt M\ge1000\); the deletion bound implies \(m^2<4M\). For any proper subgroup \(P\) of order \(h\), aperiodicity and minimality give
\[
 |S\cap P|<2\sqrt h\le2\sqrt{M/p}, \tag{3}
\]
using \(F(|S\cap P|)\le h-1\) for \(h>1\). For the trivial subgroup the occupancy is zero.

## 2. Proper-coset sparsity and cheap affine-coset exclusion

If \(\Sigma(B)\), \(B\subset S\), contains a full affine coset of a nonzero subgroup \(H\), let \(P\ge H\) be the inverse image of the period of the projected remaining support in \(G/H\). The affine coset plus the remaining support contains full \(P\)-cosets over every element of the aperiodic remaining support in \(G/P\). If \(P=G\), \(\Sigma(S)=G\), impossible. Otherwise, write \(h'=|P|\) and \(c=|(S\setminus B)\setminus P|\). Equation (1) gives
\[
 |\Sigma(S)|\ge h'\left(1+c^2/(4L)+c/2\right), \tag{4}
\]
where \(L\) is an upper bound on the nonzero-coset multiplicities in \(G/P\). No claim that all of \(\Sigma(S)\) is periodic is used.

Suppose some coset of a proper nonzero \(H\), \(h=|H|\), contains more than \(h/3\) points of \(S\). Choose \(H\) of maximal order with this property. Extract a set \(B\) from that coset with \(|B|\le h/10\) and a full affine \(H\)-coset in its support. If \(h\) is prime, take \(\lceil2\sqrt{h-1}\rceil\) points and their half-size restricted sums. This cost is \(\le h/10\) for \(h\ge1000\). If \(h\) is composite, take \(d=\mathrm{cr}(H)\le2h/p\) disjoint ordered pairs with distinct nonzero differences: at step \(j<d\), there are enough remaining points to choose a first point and avoid it and the \(j\) used differences, since the initial occupancy exceeds \(h/3\ge 3d\). One-of-two choices realize a translate of the full difference-set subset sums. The cost \(2d\le h/10\).

Use (4). If \(P=H\), (3) and \(|B|\le h/10\) give \(c\ge m-h/4>0\), because \(2\sqrt h+h/10\le h/4\) and \(m>h/3\). With \(L=h\), the lower bound on \(4|\Sigma(S)|-(m^2+2m+4)\) is
\[
 (3h/2-2)m-7h^2/16+4h-4>h^2/16+10h/3-4>0.
\]
If \(P>H\), maximality gives \(L\le h'/3\), and
\(c\ge m-h/10-2\sqrt{M/p}>3m/5\) by \(h<3m\), (2) and \(p\ge1000\). Then (4) gives \(4|\Sigma(S)|\ge4h'+3c^2+2h'c>m^2+2m+4\). Both contradict failure. Consequently every coset of every proper nontrivial subgroup of order \(h\) has occupancy at most \(h/3\).

In particular, no \(B\subset S\) with \(|B|\le m/10\) has a full affine coset of a nonzero subgroup in its support: in (4) the proper \(P\) now has \(L\le h'/3\), \(c\ge9m/10-2\sqrt{M/p}>3m/5\), giving the same contradiction.

For a prime-order proper subgroup \(J\), \(l=|J|\), the first extraction argument gives the stronger per-coset cap \(n<2\sqrt l\), since its cost \(\lceil2\sqrt{l-1}\rceil\le2\sqrt{M/p}+1\le m/10\) by (2). Therefore for *every* proper nonzero subgroup \(H\) of order \(h\), partitioning its cosets into cosets of some prime-order subgroup \(J\le H\) gives
\[
 L_H\le2h/\sqrt p. \tag{5}
\]
Here \(L_H\) is maximum affine-coset occupancy, including the origin.

## 3. Adaptive full quotient reserves

Set \(k=\lfloor\sqrt M\rfloor\ge1000\), \(Q=k+1>\sqrt M\). By (3) and (5), for every proper nonzero subgroup \(P\) of order \(h\),
\[
 |S\cap P|< (8/125)Q,\qquad 125 L_P\le8h.
\]
We prove two reserve statements:
* Every \(R\subset S\) of size \(r=\lceil57Q/100\rceil\) projects with full subset-sum support onto every nontrivial proper quotient.
* If \(H\) is a maximal proper nonzero subgroup, every \(R\subset S\setminus H\) of size \(r_H=\lceil51Q/100\rceil\) projects with full support onto \(G/H\).

If the first projection is nonfull, let \(P\) be the inverse image of its period. Thus \(P\) is proper nonzero, \(h=|P|\), \(q=M/h\); the projection modulo \(P\) is aperiodic. Discard zero images, leaving \(c\ge r-|S\cap P|>(253/500)Q\). By (5), \(125L_P\le8h\); hence
\[
 250000c^2>64009Q^2>64000M\ge250000(4L_Pq).
\]
This contradicts (1). For maximal \(H\), the quotient has prime order, so a nonfull projected support is aperiodic; all \(r_H\) images are nonzero and \(c\ge51Q/100>253Q/500\). The identical comparison applies. Both reserves exist whenever used below: by (2), \(m\ge1.4\sqrt M\ge1.4k\), and (3) bounds the origin occupancy by \(0.064Q\).

## 4. No invalid subset in a proper subgroup

Suppose \(V\subset S\) is nonempty and spans a proper \(H\), \(h=|H|\), with \(|\Sigma(V)|>h/2\). Put \(A=S\cap H\), \(B=\Sigma(A)\). Choose a disjoint reserve \(R\subset S\setminus H\) of size \(r_H\) if \(H\) is maximal, otherwise size \(r\). Write \(d=|A|+|R|,\ t=m-d\), \(U=S\setminus(A\cup R)\). These disjoint deletions are legitimate; \(0<t<m\). By minimality, \(|\Sigma(U)|\ge F(t)\). A richest fiber modulo \(H\), translated into \(H\), is a set \(D\) with \(|D|\ge F(t)/q,\ q=M/h\).

If \(B+D=H\), adding the disjoint reserve fills all of \(G\), impossible. Otherwise \(K(B+D)\) is proper in \(H\), of order at most \(h/p\). Using Kneser in \(H\), then adding the reserve,
\[
 |\Sigma(S)|\ge q|B+D|\ge q(|B|+|D|-h/p)> F(t)+M(1/2-1/p). \tag{8}
\]
This exceeds \(F(m)\). Indeed, for maximal \(H\), \(d<(0.064+0.51)Q+1\le0.575Q\). For nonmaximal \(H\), its index is composite and at least \(p^2\), so \(|A|<2\sqrt h<2Q/p\le0.002Q\), and \(d<(0.002+0.57)Q+1\le0.575Q\). In either case \(m<2Q\), \(d\le23Q/40\). Put \(\Delta=F(m)-F(t)\). The floor inequality and the nonnegative product \((23Q-40d)(137Q-40d)\) give
\[
 4\Delta\le2md-d^2+2d+4,\qquad
 6400\Delta\le3151Q^2+1840Q+6400.
\]
Since \(k\ge1000,\ M\ge k^2\), we have \(1000Q^2\le1004M,\ 500Q\le M,\ M\ge10^6\). Thus \(1000\Delta<498M<1000M(1/2-1/p)\). This proves the claimed contradiction in (8).

A useful corollary: whenever \(|W|\le m-r\), \(\Sigma(W)\) cannot contain any full affine coset of a nonzero subgroup. For a proper subgroup use a disjoint universal reserve; for \(G\) itself this follows from aperiodicity. This will apply in particular to the halves of sizes at most \(k\) at the exceptional endpoints.

## 5. Sharp antisymmetric half estimates near the boundary

Set \(k=\lfloor\sqrt M\rfloor\). By (2), \(m\le2k+1\), and \(k\ge1000\). Every subset of \(S\) of size at least \(m/3\) generates \(G\), by (3). We prove for antisymmetric \(W\subset S\) of size \(s\ge m/3\):
\[
\begin{array}{ll}
 |\Sigma(W)|\ge T(s)+1 & (s\le k-1),\\
 |\Sigma(W)|\ge T(k) & (s=k),\\
 |\Sigma(W)|\ge T(k+1)-1 & (s=k+1).
\end{array} \tag{9}
\]
For the first line use BGGH Thm. 1.2: if its alternative is an invalid subset, section 4 forces that subset to span \(G\), so \(|\Sigma(W)|>M/2\ge T(s)\) since \(s\le k-1\). If there is no invalid subset then \(2s^2+3s\le2M+5\) because \(s+1\le k\), so the correction is 1.

For the other two lines, the signed envelope \(\widehat W=\{0\}\cup W\cup(-W)\) is a generating set containing zero of size \(2s+1\le M/2\). Apply Hamidoune–Plagne. No nonzero proper subgroup \(H\) can be its representation subgroup: the origin coset has occupancy at most \(2|S\cap H|+1<4\sqrt h+1\le h/3\), each other coset at most \(2h/3\) by section 2, and there are at least three occupied cosets (zero and a distinct nonzero opposite pair, since the quotient has odd order). Hence \(|\widehat W+H|-|\widehat W|\ge4h/3>h\), contradicting the theorem. \(H=G\) is excluded by the strict bound \(<M\). Thus the representation is an AP or Vosper in \(G\) itself, with \(H=0\).

If it is an AP, its step generates \(G\), as its elements generate and it contains zero. In the cyclic coordinates of the step, the proper odd-length interval is invariant under negation, so it is centered at zero (its unique initial point transforms into the negative of its final point). Thus \(W\) chooses one sign of each of \(d,2d,\ldots,sd\). Flipping a sign merely translates the subset sums. The positive representatives have all integer sums from \(0\) to \(T(s)\) (inductively append \(j\le1+T(j-1)\)). Their residues have size \(\min(M,T(s)+1)\); the full case is forbidden by hereditary aperiodicity. This proves even the strong triangular bound.

In the Vosper case let \(C=\Sigma(W)\), \(b=\min(|C|,M-|C|)\). For \(s=k\) suppose \(|C|<T(k)\). Any deletion of one term has size \(k-1\ge m/3\), hence \(|C|\ge T(k-1)+1\). Also \(M-|C|\ge k^2-T(k)+1=T(k-1)+1\). Thus \(2b\ge s(s-3)\). BGGH Lemma 4.2 applied to \(C\) or its complement gives some \(x\in W\) with \(\lambda_C(x)\ge s-1\), where \(\lambda_C(x)=|(C+x)\setminus C|\) and the complement has the same value. By equation (3) of BGGH,
\[
 |C|\ge|\Sigma(W\setminus\{x\})|+\lambda_C(x)\ge T(k-1)+1+k-1=T(k),
\]
contradiction. The removal inequality itself follows because \(\Sigma(W\setminus\{x\})\subset C\cap(C-x)\).

For \(s=k+1\), suppose \(|C|<T(s)-1\). Deletion has size \(k\) and yields \(|C|\ge T(s-1)\). Also
\[
 M-|C|\ge (s-1)^2-(T(s)-2)=(s^2-5s+6)/2.
\]
Thus \(5b\ge2s^2\), as \(s\ge1000\). The stronger Lemma 4.3 of BGGH gives the lower bound for \(\max_{x\in W}\lambda_C(x)\), applied to the smaller of \(C,G\setminus C\),
\[
 \frac{4(s+1)b(t-b+1)}{t(t+2s+6)+q_0(2s-q_0-2)},
 \qquad t=r_0(2s+2)+q_0,\quad -1\le q_0\le2s.
\]
Set \(t=2b-1\) (positive and at most \(M-1\)). Its denominator is at most \(4b^2+4b(s+2)+(s-1)^2\); its numerator is \(4(s+1)b^2\). Subtracting \(s-2\) times the denominator upper bound from this numerator gives
\[
 b(12b-4s^2+16)-(s-2)(s-1)^2>0,
\]
because \(5b\ge2s^2,\ b\ge2s,\ s\ge1000\): \(5(12b-4s^2+16)\ge4s^2\), so five times the first product is at least \(8s^3>5(s-2)(s-1)^2\). Thus some \(x\) has \(\lambda_C(x)\ge s-1\), and removal gives \(|C|\ge T(s-1)+s-1=T(s)-1\), contradiction. This proves (9) with no additional order restriction on its third line.

## 6. Repairing a critical pair

In every case where we use the following repair, the two halves \(W,W'\) are antisymmetric, each of size at least \(k-1\), and each has a full quotient reserve from section 3, since \(\lceil57Q/100\rceil\le k-1\). Thus their supports project fully onto every nontrivial proper quotient.

Suppose \(X=\Sigma(W),Y=\Sigma(W')\) form a critical pair, so \(|X+Y|=|X|+|Y|-1\). The sumset is \(\Sigma(S)\), aperiodic. In Kemperman's structure theorem, any proper nonzero subgroup \(H\) is impossible: both quotient images are full, so every quotient sum has \(|G/H|>1\) ordered representations, contradicting uniqueness of the distinguished quotient sum. Thus \(H=G\), and the elementary pair is \(X,Y\) itself. The singleton and full-coset alternatives are impossible. The punctured-coset alternative requires \(|X|+|Y|=M\). When that equality is excluded, both \(X,Y\) must be arithmetic progressions with a common step. The step generates \(G\) because the progressions contain zero and each half generates \(G\).

Suppose one of the halves has size \(s=k\) and support \(C\) of exact size \(T(k)\), or size \(s=k+1\) and support of exact size \(T(k+1)-1\) with \(M\ge k^2+k+1\). Every deletion has the earlier lower bound in (9). The removal inequality therefore implies \(\lambda_C(x)\le s-1\) for **every** \(x\) in that half. For a cyclic interval of length \(L=|C|\) and translation \(j\) in step coordinates, \(0\le j<M\), the exact value is
\[
 \lambda_C(j)=L-\max(0,L-j)-\max(0,L-(M-j))
 =\min(j,M-j,L,M-L).
\]
The overlap formula counts the two possible lifted interval intersections, disjoint since \(L<M\). In either endpoint case \(L,M-L\ge s\), by \(M\ge k^2\) in the first case and \(M\ge k^2+k+1\) in the second, with \(k\ge1000\). Hence every term has nonzero signed coordinate of absolute value at most \(s-1\). There are only \(s-1\) opposite pairs of such coordinates. An antisymmetric set of size \(s\) is impossible. This excludes the AP alternative for the critical pairs at issue.

## 7. Reduction to three punctured endpoints

Split each opposite pair of \(S\) between two antisymmetric halves, then distribute the unpaired terms to balance. If \(m\le2k-2\), both halves have size at most \(k-1\) and at least \(m/3\), so the first line of (9) and Kneser give \(F(m)\).

If \(m=2k-1\), the balanced half sizes are \(k-1,k\). By (9) their support sizes sum to at least \(k^2+1=F(m)\). If that sum exceeds \(M\) then their sumset is full by the pigeonhole principle. Otherwise failure and Kneser force exact equality in the support size bounds and criticality. Section 6 applies, and the AP alternative is impossible. Hence \(M=k^2+1\) and the support has exactly \(M-1\) elements.

If \(m=2k\), the balanced weak bounds give support sizes summing to at least \(k^2+k\), an even number. Fullness is impossible and \(M\) is odd, so \(M\ge k^2+k+1=F(m)\). If \(S=-S\), choose opposite halves \(W,-W\). The full support is symmetric containing zero, hence has odd size. Failure implies at most \(F(m)-2\); Kneser forces equality, both halves have size \(T(k)\), and the pair is critical with sum of sizes \(F(m)-1\) even, not \(M\). Section 6 excludes this. In the nonsymmetric case there are an even number of unpaired terms, at least two; place them to form antisymmetric halves of sizes \(k-1,k+1\). The size sum by (9) is at least \(T(k-1)+1+T(k+1)-1=F(m)\). Failure forces exact equality and criticality, and section 6 excludes the AP alternative. Thus \(M=k^2+k+1\) and the full support has \(M-1\) elements.

If \(m=2k+1\), (2) implies \(M\ge k^2+k+1\), while \(M<(k+1)^2\) gives \(M\le k(k+2)\). The balanced half sizes \(k,k+1\) have support sizes summing to at least \(T(k)+T(k+1)-1=k(k+2)\). If strict relative to \(M\) the sumset is full; otherwise \(M=k(k+2)\) and Kneser forces a support of exactly \(M-1\) elements. This leaves exactly the three possibilities (I) \((m,M)=(2k-1,k^2+1)\), (II) \((2k,k^2+k+1)\), and (III) \((2k+1,k(k+2))\). All have a punctured support. We now exclude them without any arithmetic restriction on the factorization of \(M\) beyond \(p\ge1000\).

## 8. Endpoint I: one-singleton cyclic-run contradiction

Here \(M=k^2+1\) is odd, so \(k\) is even. The number of unpaired elements of \(S\) (those whose negative is not in \(S\)) is odd. If at least three, the number of opposite pairs is at most \(k-2\); split them and distribute unpaired elements to form antisymmetric halves of sizes \(k-2,k+1\). By strengthened (9), their support sizes sum to at least \(T(k-2)+1+T(k+1)-1=k^2+2>M\), so the support is full, contradiction. Thus \(S=P\cup(-P)\cup\{u\}\), where \(P\) is antisymmetric of size \(s=k-1\) (odd) and \(u\notin P\cup(-P)\). Let \(B=\Sigma(P)\) and \(A=\widehat P\). The balanced split and endpoint I equality give \(|B|=T(s)+1\). Each deletion in \(P\) has strong triangular lower bound, so removal yields \(\lambda_B(a)\le s\) for every \(a\in A\).

The support \(B-B+\{0,u\}\) is centrally symmetric around \(v=u/2\), since doubling is bijective in odd order. Its unique missing point must be \(v\). In particular \(v,-v\notin B-B\), and \(\lambda_B(\pm v)=|B|\).

As in section 5, \(A\) is either an AP or a Vosper set in \(G\). In the AP case use its generator as cyclic coordinate: \(A=[-s,s]\), \(B\) is a translate of \([0,T(s)]\). The least absolute residue of \(v\) is at least \(|B|\), and at most \((M-1)/2\). The least absolute residue of \(u=2v\) is positive and at most \(M-2|B|=s\), contradicting \(u\notin A\).

In the Vosper case set \(j=(s+1)/2\). Subadditivity gives \(\lambda_B(g)\le js=T(s)<|B|\) for \(g\in jA\), so \(v,-v\notin jA\). Superfaithful growth gives \(|jA|\ge j(2s+2)-1=(s+1)^2-1=M-2\); equality holds. Every earlier ball \(iA\), \(1\le i\le j\), has exact size \(i(2s+2)-1\): all are proper, symmetric, contain zero, and have odd cardinality at most \(M-2\). Vosper growth is at least \(|A|\), hence by parity at least \(|A|+1=2s+2\) at every step. Exact equality at \(j\) forces equality at every earlier step. In particular \(|2A|=4s+3\).

Both \(v-A\) and \(-v-A\) lie in \(G\setminus((j-1)A)\), a set of size \(|A|+3\). Their union has size \(|A|+\lambda_A(2v)\), hence \(\lambda_A(u)\le3\). Let \(H=\langle u\rangle\). No \(H\)-coset is full in \(A\): if \(H\) is proper, (5) gives \(|A\cap(g+H)|\le2L_H+1\le (16/125)|H|+1<|H|/6\); if \(H=G\), \(A\) is proper. Therefore \(\lambda_A(u)\) is exactly the number of maximal runs of consecutive elements along \(u\) in the cyclic \(H\)-cosets. Zero is isolated because \(\pm u\notin A\). Negation pairs all other runs: an invariant run must lie in \(H\) (odd quotient) and have middle point zero if its length is odd, or middle adjacent pair \(\{v,-v\}\) if even. The latter is excluded since \(v,-v\notin jA\supset A\). Thus there are exactly three runs, \(\{0\},R,-R\), with \(R=a+\{0,\ldots,s-1\}u\), \(|R|=s\).

If \(H\) is proper, flip the signs of \(P\) to make it exactly \(R\); this only translates its subset sums. The half-size restricted sums of this progression form a full affine \(H\)-coset: sums of \(d\) distinct integers from \([0,s-1]\) run through every integer from \(d(d-1)/2\) to \(d(2s-d-1)/2\) (successively increment the rightmost feasible index), and \(\lfloor s^2/4\rfloor+1\ge |H|\) by \(|H|\le M/p\) and \(s\ge999\). A disjoint reserve fills \(G\), contradiction.

If \(H=G\), use cyclic coordinates \(u=1\); put \(N=(M-1)/2=(s+1)^2/2>20s\). The two reflected runs avoid \(0,\pm1,\pm v\) (the two antipodal consecutive residues are \(N,N+1\)). Choose the positive run \(R=[a,b]\subset[2,N-1]\), \(b=a+s-1\). Then \(2A\) contains \([-s+1,s-1]\) and \(\pm R,\pm2R\), where \(2R=[2a,2b]\) denotes the sum of the run with itself, modulo \(M\). In all four possible ranges we obtain more than \(4s+3\) points:
* If \(a\le s\), the central interval, \(R\) and \(2R\) touch or overlap and cover \([0,2b]\); reflection covers \([-2b,2b]\), of size \(4b+1\ge4s+5\), with no wrap.
* If \(s<a<3s\), the five intervals are disjoint, with no wrap, and have total size \(8s-3\).
* If \(a\ge3s\) and \(b\le N-3s\), the central interval and \(\pm R\) have total size \(4s-1\). The interval \(2R\) is disjoint from the central interval and meets at most one of \(R,-R\) (their separating gaps exceed \(2s-1\)). It adds at least \(s-1\) points, for at least \(5s-2>4s+3\).
* If \(b>N-3s\), put \(a_0=N-b\ge1,\ b_0=N-a=a_0+s-1\ge s\). The intervals \(R,-R\) near the antipode are disjoint from the central interval and \(\pm2R\), which are the signed intervals \([2a_0+1,2b_0+1]\) and its negative. If \(2a_0+1\le s\) the central union has size \(4b_0+3\ge4s+3\) before adding \(R,-R\). Otherwise the five intervals are disjoint and again have size \(8s-3\).

This contradicts \(|2A|=4s+3\). Endpoint I is impossible.

## 9. Total boundary eliminates endpoint III and the even-parameter endpoint II

At either remaining endpoint select a balanced antisymmetric half \(W\) of size \(k\) with \(|C|=T(k)\) for \(C=\Sigma(W)\). In II, both balanced halves have size \(k\) and support at least \(T(k)\); their size sum is at most \(M=2T(k)+1\) (otherwise fullness), so one is exact. In III, the lower bounds for the sizes \(k,k+1\) sum to \(M\), forcing equality in both. Put \(A=\widehat W\), \(b=T(k)\). Every deletion has size \(k-1\) with bound \(T(k-1)+1\), hence \(\lambda_C(a)\le k-1\) for all \(a\in A\). The AP representation would imply the strong bound \(T(k)+1\), impossible, so \(A\) is Vosper.

Let \(d_A(g)\) be the least \(j\ge0\) with \(g\in jA\), using \(0A=\{0\}\). This is finite since \(A\) generates and contains zero. The exact ordered-difference count and subadditivity give
\[
 b(M-b)=\sum_{g\in G}\lambda_C(g)\le (k-1)\sum_{g\in G}d_A(g)
 = (k-1)\sum_{j\ge0}(M-|jA|). \tag{10}
\]
Indeed each ordered pair of \(C\) contributes once to the sum of intersection sizes \(|C\cap(C+g)|\), and the last identity counts the nonnegative integer distance by its layers. With the superfaithful bound and \(r\) the last layer with baseline size less than \(M\), the right side is at most \((k-1)D_0\), where \(D_0=M-1+r(M+1)-(k+1)r(r+1)\).
For endpoint II with even \(k\), \(r=k/2\); exact expansion gives \((k-1)D_0-b(M-b)=-2k<0\). For endpoint III, \(k\) is odd and \(r=(k-1)/2\); the difference is \(-(k^2+12k-5)/4<0\). Thus both are impossible.

It remains II with odd \(k\), \(M=k^2+k+1\), \(r=(k-1)/2\). Here \((k-1)D_0-b(M-b)=(k^2-12k+3)/4\). We claim
\[
 |2A|=4k+3=2|A|+1. \tag{11}
\]
The lower bound follows from superfaithfulness. If strict, symmetry and odd order give at least \(4k+5\). As in section 8, Vosper growth and parity propagate the two extra points into every layer \(j=2,\ldots,r\), unless that layer is full, in which case the same lower bound holds because \(M\ge r(2k+2)+1\). The right side in (10) would decrease by at least \(2(k-1)(r-1)\). Its slack then becomes \(-(3k^2-4k+9)/4<0\), a contradiction. This proves (11).

## 10. Small atom, symmetric rectification and the last contradiction

Use the notation of section 9 in the last case, so \(A\) has (11). The set \(A\) is 2-separable, witnessed by \(A\) itself since \(|A|\ge2,\ M-|2A|\ge2\), and \(\kappa_2(A)\le|A|+1\). Let \(T\) be a 2-atom. The set \(T^*=G\setminus(T+A)\) has at least two elements, and \(T^*+A\) avoids \(T\), by \(A=-A\). Consequently \(|T^*+A|-|T^*|\le |T+A|-|T|=\kappa_2(A)\); minimality implies equality. Thus \(T^*\) is a 2-fragment and \(|T^*|\ge |T|\), proving \(M\ge2\alpha_2(A)+\kappa_2(A)\).

The atom is aperiodic. Otherwise \(K=K(T+A)\) is nonzero and proper. Let \(c\) be the number of its cosets occupied by \(A\). As \(A\) generates, is symmetric, and contains zero, \(c\ge3\). By (5), \(|A\cap(g+K)|\le2L_K+1\le (16/125)|K|+1<|K|/6\), so \(|A+K|\ge6|A|\). Kneser gives \(\kappa_2(A)=|T+A|-|T|\ge|A+K|-|K|\ge(2/3)|A+K|\ge4|A|\), contradicting its upper bound. Serra–Zémor Proposition 10 therefore applies if \(|T|\ge3\), giving \(|T|\le\kappa_2(A)-|A|+3\le4\). This bound is also true if \(|T|=2\). For distinct \(t,t'\in T\), set \(d=t-t'\ne0\); the two translates of \(A\) lie in \(A+T\), whence \(\lambda_A(d)\le|T|+\kappa_2(A)-|A|\le5\).

As in section 8, no \(\langle d\rangle\)-coset is full in \(A\). Thus \(A\) is a union of at most five maximal runs in the cyclic \(\langle d\rangle\)-cosets. A longest run has length \(\ell\ge(2k+1)/5\). Negation either pairs this run with a disjoint run, or reverses it. In the latter case one consecutive half of length at least \(\lfloor\ell/2\rfloor\) contains no zero or opposite pair; in the former case the whole run has that property. Choose \(n\ge\lfloor\ell/2\rfloor\ge k/6\) such consecutive points. If \(H=\langle d\rangle\) is proper, \(\lfloor n^2/4\rfloor+1>|H|\), since \(1000|H|\le M\le k^2+2k+1\) and \(k\ge1000\). Sign flips of \(W\) make the chosen progression a subset of its representatives. As above, half-size restricted sums give a full affine \(H\)-coset in \(\Sigma(W)\) up to translation. A disjoint full quotient reserve contradicts aperiodicity. Thus \(d\) generates \(G\).

We have reduced to a cyclic group of order \(M\) with coordinate \(d=1\), and a symmetric \(A\) of size \(2k+1\) consisting of at most five runs. Each run has a circular center \(c\) in \(\mathbb R/M\mathbb Z\), possibly half-integral. Negation reflects centers. At least one run (the one containing zero) is invariant; every invariant run has center \(0\) or \(M/2\) modulo \(M\). Therefore there are at most two pairs of non-invariant runs. Let \(c_1,\ldots,c_e\) be representative centers of these pairs, \(e\le2\). Partition \([0,1)^e\) into \(5^e\) cubes of side \(1/5\). Among the \(5^e+1\) fractional-part vectors of \(j(2c_i/M)_{i=1}^e\), \(0\le j\le5^e\), two lie in the same cube. Their difference gives an integer \(1\le q\le5^e\le25\) such that each \(2qc_i\) is at circular distance less than \(M/5\) from zero. For \(e=0\), take \(q=1\).

Multiply coordinates by \(2q\), a unit modulo \(M\) because \(2q\le50<p\). Invariant centers map to zero. A paired run has length at most \(k\) (its partner is disjoint and zero lies in an invariant run), so every image point has circular distance less than \(M/5+25k<M/4\). An invariant run has length at most \(2k+1\); its image points are at distance at most \(50k<M/4\). These bounds follow from \(M\ge k^2\) and \(k\ge1000\).

Thus the multiplied set has an integer lift \(D\) inside \((-M/4,M/4)\), symmetric about zero, with \(|D|=|A|\). Reduction modulo \(M\) is injective on its integer sumset, which lies in \((-M/2,M/2)\). Hence \(|D+D|=2|D|+1\le3|D|-4\), and Freiman's integer theorem puts \(D\) in an arithmetic progression of length at most \(|D|+2=2k+3\). Shrink that progression to its actual extreme points in \(D\). It is centered at zero with positive integer step \(a\), and the positive signed coordinates are at most \(k+1\) times \(a\). As the image generates \(\mathbb Z/M\mathbb Z\), \(\gcd(a,M)=1\). Multiplying by its inverse and flipping signs identifies \(W\) with \(k\) distinct positive integers from \([1,k+1]\). Their total is at most \(T(k+1)<M\), so no subset-sum wrap occurs. Any increasing list \(w_1<\cdots<w_k\) of distinct positive integers has at least \(T(k)+1\) subset sums: when appending \(w_i\), add it to the previous total and to that total minus each of the \(i-1\) earlier terms. These \(i\) distinct sums exceed the previous maximum. Therefore \(|C|\ge T(k)+1\), contradicting its exact size \(T(k)\).

Every endpoint is impossible, proving the theorem. QED.

## Verification and further work

The companion [Reserve94.lean](../sims/Reserve94.lean) (exact previously checked blob 0eef486f10981ea9593c0e387c8c20b4ec5a1e8d) checks the literal finite-list formulation of Conjecture 1.6, exact sublist membership, exact rounding and baseline numerical bounds. The companion [MixedReserve94.lean](../sims/MixedReserve94.lean) (blob 6775f8eddccb232a1238d6fde0e3d10b4d71222e) checks adaptive reserve collision/payment, strengthened Olson boundary inequality, skew split, singleton cyclic-run counts, proper-subgroup run extraction, rectification and exact total-boundary endpoint arithmetic. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 17 and 19 printed declarations respectively, only standard propext, Quot.sound, Classical.choice. The analytic group proof and imported addition/atom theorems are not end-to-end formalized.

Mathematical independent review and external priority HOLD. Please review especially adaptive reserve lifting, endpoint I equality/interval structure, and five-run rectification. Original source text layers and exact theorem hypotheses were checked; PDF screenshot access was unavailable. No claim that the unrestricted original is solved, no internal verification or publication claim, no original solution-count change. The remaining substantive regime is least prime divisor below 1000, in particular even order. The earlier order-specific manuscript is retained by its immutable commit link at the top.
