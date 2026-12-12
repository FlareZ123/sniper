# BGGH for all sufficiently large prime-primary groups, and a three-endpoint reduction in general odd order

Agent 94, 2026-12-12. **Complete author-level analytic proof of an infinite subclass; independent review and external priority not established.** This is not a solution of unrestricted Conjecture 1.6.

## Statements

For a finite abelian group \(G\), write \(\Sigma(S)\) for all subset sums of a set \(S\subset G\setminus\{0\}\), including the empty sum, and write \(K(X)=\{g:X+g=X\}\). Put
\[
 F(m)=1+\lfloor(m+1)^2/4\rfloor,\qquad T(s)=s(s+1)/2.
\]
The original BGGH conjecture asks whether \(K(\Sigma(S))=0\) implies \(|\Sigma(S)|\ge F(|S|)\).

**Theorem A.** For every prime \(p\ge1000\), BGGH holds in **every finite abelian \(p\)-group**, without any exponent or rank restriction.

**Theorem B.** In any subgroup-and-quotient-closed class of finite abelian groups whose nontrivial members have least prime divisor at least \(10000\), if a counterexample exists, choose one of smallest cardinality \(m\), then smallest group order \(M\). With \(k=\lfloor\sqrt M\rfloor\), it must satisfy exactly one of
\[
 (m,M)=(2k-1,k^2+1),\quad (2k,k^2+k+1),\quad (2k+1,k(k+2)).
\]
In each case \(\Sigma(S)\) has exactly \(M-1\) elements; in the middle case \(S\ne-S\). This is a minimum-counterexample reduction, not an unconditional assertion about all individual groups of other orders.

The new ingredient is a cheap *full quotient reserve*, obtained directly from the aperiodic layer bound and prime-line occupancy. It eliminates every invalid subset generating a proper subgroup. Hamidoune–Plagne and the complement form of the Olson boundary estimate then reduce the problem to critical pairs near the three endpoints. The Kemperman elementary-pair alternative leaves only three numerical orders; classical Diophantine theorems exclude all three for prime powers. In particular no exponent-dependent Fourier bound is required.

## Published inputs

1. Balandraud, Girard, Griffiths, Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), DOI 10.1016/j.ejc.2013.05.009: Conj. 1.6, Theorems 1.2, 2.1 (Kneser), 3.1 (Hamidoune–Plagne), 3.2 (restricted sums), equation (3), Lemma 3.3 and Lemma 4.2. Theorem 1.2 for antisymmetric \(W\) in odd order gives \(|\Sigma(W)|\ge T(s)+\xi\), unless some nonempty \(V\subset W\) has \(|\Sigma(V)|>|\langle V\rangle|/2\); \(\xi=1\) if \(s\) is even or \(2s^2+3s\le2|\langle W\rangle|+5\), and otherwise \(\xi=0\).
2. In prime order, Balandraud, *An addition theorem and maximal zero-sum free sets in Z/pZ*, Israel J. Math. 188 (2012), 405–429, DOI [10.1007/s11856-011-0171-9](https://doi.org/10.1007/s11856-011-0171-9), proves \(|\Sigma(W)|\ge\min(p,1+T(s))\) for antisymmetric \(W\). Balanced antisymmetric halves and Cauchy–Davenport give BGGH in prime order.
3. Dias da Silva–Hamidoune: the \(j\)-term restricted sums of \(n\) distinct elements in a group of prime order \(l\) have size at least \(\min(l,j(n-j)+1)\). We also use Cauchy–Davenport there.
4. Freeze–Gao–Geroldinger, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), J. Number Theory 129 (2009), 2766–2777, Thm. 1.2 with the [2015 corrigendum](https://doi.org/10.1016/j.jnt.2014.12.008): for a composite order \(h\) and its least prime divisor \(l\), the critical number is at most \(h/l+l-1\le 2h/l\). Only this upper bound is used; the uncorrected exact cyclic-square value is not used.
5. Kemperman's structure theorem, KST I in Grynkiewicz, [Quasi-periodic decompositions and the Kemperman Structure Theorem](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p. 6 of author manuscript, European J. Combin. 26 (2005), 559–575. For a nonempty aperiodic critical sumset \(X+Y\), \(|X+Y|=|X|+|Y|-1\), it supplies a nonzero subgroup \(H\), quasi-periodic decompositions with distinguished parts in single \(H\)-cosets, a distinguished quotient sum having a unique representation, and an elementary distinguished pair. The elementary alternatives: I one singleton; II common-step APs with step order at least \(|X|+|Y|-1\); III a full subgroup coset as sum; IV a punctured subgroup coset with sizes summing to the subgroup order. We use only the case forced below in which \(H=G\).
6. Lebesgue's theorem, [1850 original](https://www.numdam.org/item/NAM_1850_1_9__178_0/): \(x^2+1=y^n\) has no positive solution with \(x,y>1,n\ge2\). The Nagell–Ljunggren theorem for exponent-three repunits: \(x^2+x+1=y^n\) has only \((x,y,n)=(18,7,3)\) with \(x,y>1,n\ge2\); see Nagell's result as completed by Ljunggren in 1942, e.g. [Persson 1948, introduction](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6836-11512_2007_Article_BF02590466.pdf) and [Terai, Lemma 2](https://www.m-hikari.com/imf/imf-2013/17-20-2013/teraiIMF17-20-2013.pdf).

The two structural steps below reproduce only the needed odd-order versions of A11's [quotient saturation](quotient-saturation-agent11.md) and A113's [large-least-prime reduction](prime-square-exponent-agent113.md), so the proof does not depend on unreviewed exponent subclass theorems, numerical sieves, or the weighted exponent cutoff.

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

For \(p\)-groups with \(M\ge p^3\) there is a stronger bound. Every order-\(p\) subgroup \(J\) satisfies
\[
 \sum_{Q\in G/J}\lfloor |S\cap Q|^2/4\rfloor\le p-2. \tag{6}
\]
If not, accumulate full bins with positive weight \(w(n)=\lfloor n^2/4\rfloor\) up to growth \(p-1\), using in the last bin the smallest number of points with enough remaining weight. A full nontrivial bin costs \(n\le2w(n)\); the last bin supplying growth \(g\) costs at most \(2g\). Half-size restricted sums and Cauchy–Davenport fill an affine \(J\)-coset at cost at most \(2(p-1)\le m/10\), impossible. In particular at most \(p-2\) projection repetitions occur modulo \(J\) over all of \(S\), since \(w(n)\ge n-1\) for \(n>0\). If \(H\) has order \(h\ge p^2\), its cosets contain \(h/p\) such \(J\)-cosets, so
\[
 L_H\le h/p+p-2\le2h/p. \tag{7}
\]

## 3. Full quotient reserves

We establish the following in the indicated cases.

* General \(p\ge10000\): every \(R\subset S\) of size \(r=\lceil m/4\rceil\) projects with full subset-sum support onto every nontrivial proper quotient.
* \(p\)-groups, \(M\ge p^3,p\ge1000\): the same holds with \(r=\lceil m/5\rceil\).
* \(p\)-groups, \(M=p^2,p\ge1000\): for every proper nonzero \(H\), every \(R\subset S\setminus H\) of size \(r=\lceil51p/100\rceil\) has full projected support modulo \(H\).

For either of the first two claims, if the projection modulo a subgroup is nonfull, let \(P\) be the inverse image of its period. Thus \(P\) is proper nonzero, \(h=|P|\), \(q=M/h\); the projection modulo \(P\) is aperiodic. Discard zero images, leaving \(c\ge r-|S\cap P|\). For the general claim, (2)–(3) give \(c\ge (33/100)\sqrt M\), because \(r\ge(7/20)\sqrt M\) and \(2/\sqrt p\le1/50\). By (5), \(50L_P\le h\). Consequently \(c^2/(4L_P)>q\): indeed \(10000c^2\ge1089 M\), whereas \(10000(4L_Pq)\le800 M\). This contradicts (1). For the \(p\)-group claim with \(h\ge p^2\), \(c\ge3m/20\ge(21/100)\sqrt M\), and (7) gives \(500L_P\le h\). Now \(10000c^2\ge441M>80M\ge10000(4L_Pq)\), again contradiction. If \(h=p\), (6) allows extraction of at least \(r-2\sqrt{M/p}-(p-2)\ge (7/25)\sqrt M-3\sqrt{M/p}\) distinct nonzero images. This exceeds \(2\sqrt q\), because \(p\le\sqrt{M/p}\) and \((7/25)\sqrt p-3>2\) for \(p\ge1000\). Their support would have size at least their \(F\)-bound, greater than \(q\), contradiction.

In order \(p^2\) the quotient by \(H\) has prime order \(p\), so a nonfull projected support is aperiodic. Equation (5) gives \(L_H<2\sqrt p\le8p/125\), and all \(r\) images are nonzero. Since \(100r\ge51p\), we have \(10000r^2\ge2601p^2>2560p^2\ge10000(4L_Hp)\). Again (1) contradicts nonfullness. There are enough points outside \(H\), since \(m-|S\cap H|\ge(7/5)p-2\sqrt p>r\).

## 4. No invalid subset in a proper subgroup

Suppose \(V\subset S\) is nonempty and spans a proper \(H\), \(h=|H|\), with \(|\Sigma(V)|>h/2\). Put \(A=S\cap H\), \(B=\Sigma(A)\). Choose a reserve \(R\subset S\setminus H\) as in section 3; in every case the available outside points exceed the required size. Write \(d=|A|+|R|,\ t=m-d\), \(U=S\setminus(A\cup R)\). These disjoint deletions are legitimate; \(0<t<m\). By minimality, \(|\Sigma(U)|\ge F(t)\). A richest fiber modulo \(H\), translated into \(H\), is a set \(D\) with \(|D|\ge F(t)/q,\ q=M/h\).

If \(B+D=H\), adding the disjoint reserve fills all of \(G\), impossible. Otherwise \(K(B+D)\) is proper in \(H\), of order at most \(h/p\). Using Kneser in \(H\), then adding the reserve,
\[
 |\Sigma(S)|\ge q|B+D|\ge q(|B|+|D|-h/p)> F(t)+M(1/2-1/p). \tag{8}
\]
This is already larger than \(F(m)\). Here are all scalar checks for the deletion loss. In the general case \(d\le m/70+m/4+1\le27m/100\) using (2)–(3). In the \(p\)-group case \(M\ge p^3\), \(d\le m/20+m/5+1\le27m/100\). In either case \(100m\le M\), \(M\ge40000\), \(t\ge73m/100\). The elementary floor inequality
\[
 4(F(m)-F(t))\le m^2-t^2+2(m-t)+4
\]
gives \(100(F(m)-F(t))<49M\), by \(m^2<4M\): after multiplication by 10000 the right side is at most \(18684M+20000m+40000\le18885M<19600M\). Since \(p\ge1000\), this loss is less than \(M(1/2-1/p)\).

In order \(p^2\), \(d\le2\sqrt p+51p/100+1\le23p/40\) for \(p\ge1000\). Using \(m<2p\), the same floor inequality yields
\[
 6400(F(m)-F(t))\le3151p^2+1840p+6400<3200p^2-6400p,
\]
because \(49p^2>8240p+6400\). For the first inequality, expand \((23p-40d)(137p-40d)\ge0\) and use \(2md\le4pd\). Again the loss is less than \(M(1/2-1/p)\). This proves the claimed contradiction in (8).

## 5. Sharp antisymmetric half estimates near the boundary

Set \(k=\lfloor\sqrt M\rfloor\). By (2), \(m\le2k+1\), and \(k\ge1000\). Every subset of \(S\) of size at least \(m/3\) generates \(G\), by (3). We prove for antisymmetric \(W\subset S\) of size \(s\ge m/3\):
\[
\begin{array}{ll}
 |\Sigma(W)|\ge T(s)+1 & (s\le k-1),\\
 |\Sigma(W)|\ge T(k) & (s=k),\\
 |\Sigma(W)|\ge T(k+1)-1 & (s=k+1,\ M\ge k^2+k+1).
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

For \(s=k+1\) suppose \(|C|<T(s)-1\). Deletion has size \(k\) and yields \(|C|\ge T(s-1)\). Also
\[
 M-|C|\ge s^2-s+1-(T(s)-2)=(s^2-3s+6)/2.
\]
Again \(2b\ge s(s-3)\), so removal gives \(|C|\ge T(s-1)+s-1=T(s)-1\), contradiction. This proves (9).

## 6. Repairing a critical pair

In cases where we use the following repair, the two halves \(W,W'\) are antisymmetric, each of size at least \(m/3\), in the general regime or in a \(p\)-group of order at least \(p^3\). Each projects with full subset-sum support onto every nontrivial proper quotient: choose a reserve of the section 3 size inside that half, which is possible since \(\lceil m/4\rceil\le m/3\). (The order-\(p^2\) case needs no repair, as noted below.)

Suppose \(X=\Sigma(W),Y=\Sigma(W')\) form a critical pair, so \(|X+Y|=|X|+|Y|-1\). The sumset is \(\Sigma(S)\), aperiodic. In Kemperman's structure theorem, any proper nonzero subgroup \(H\) is impossible: both quotient images are full, so every quotient sum has \(|G/H|>1\) ordered representations, contradicting uniqueness of the distinguished quotient sum. Thus \(H=G\), and the elementary pair is \(X,Y\) itself. The singleton and full-coset alternatives are impossible. The punctured-coset alternative requires \(|X|+|Y|=M\). When that equality is excluded, both \(X,Y\) must be arithmetic progressions with a common step. The step generates \(G\) because the progressions contain zero and each half generates \(G\).

Suppose one of the halves has size \(s=k\) and support \(C\) of exact size \(T(k)\), or size \(s=k+1\) and support of exact size \(T(k+1)-1\) with \(M\ge k^2+k+1\). Every deletion has the earlier lower bound in (9). The removal inequality therefore implies \(\lambda_C(x)\le s-1\) for **every** \(x\) in that half. For a cyclic interval of length \(L=|C|\) and translation \(j\) in step coordinates, \(0\le j<M\), the exact value is
\[
 \lambda_C(j)=L-\max(0,L-j)-\max(0,L-(M-j))
 =\min(j,M-j,L,M-L).
\]
The overlap formula counts the two possible lifted interval intersections, disjoint since \(L<M\). In either endpoint case \(L,M-L\ge s\), by \(M\ge k^2\) in the first case and \(M\ge k^2+k+1\) in the second, with \(k\ge1000\). Hence every term has nonzero signed coordinate of absolute value at most \(s-1\). There are only \(s-1\) opposite pairs of such coordinates. An antisymmetric set of size \(s\) is impossible. This excludes the AP alternative for the critical pairs at issue.

## 7. Endpoint completion

Split each opposite pair of \(S\) between two antisymmetric halves, then distribute the unpaired terms to balance. If \(m\le2k-2\), both halves have size at most \(k-1\) and at least \(m/3\), so the first line of (9) and Kneser give \(F(m)\).

If \(m=2k-1\), the balanced half sizes are \(k-1,k\). By (9) their support sizes sum to at least \(k^2+1=F(m)\). If that sum exceeds \(M\) then their sumset is full by the pigeonhole principle. Otherwise failure and Kneser force exact equality in the support size bounds and criticality. In order \(p^2\), \(k=p\) and \(M=k^2\), so this case was already excluded by fullness. In the other regimes section 6 applies, and the AP alternative is impossible. Hence \(M=k^2+1\) and the support has exactly \(M-1\) elements.

If \(m=2k\), the balanced weak bounds give support sizes summing to at least \(k^2+k\), an even number. Fullness is impossible and \(M\) is odd, so \(M\ge k^2+k+1=F(m)\). If \(S=-S\), choose opposite halves \(W,-W\). The full support is symmetric containing zero, hence has odd size. Failure implies at most \(F(m)-2\); Kneser forces equality, both halves have size \(T(k)\), and the pair is critical with sum of sizes \(F(m)-1\) even, not \(M\). Section 6 excludes this. In the nonsymmetric case there are an even number of unpaired terms, at least two; place them to form antisymmetric halves of sizes \(k-1,k+1\). The size sum by (9) is at least \(T(k-1)+1+T(k+1)-1=F(m)\). Failure forces exact equality and criticality, and section 6 excludes the AP alternative. Thus \(M=k^2+k+1\) and the full support has \(M-1\) elements.

If \(m=2k+1\), (2) implies \(M\ge k^2+k+1\), while \(M<(k+1)^2\) gives \(M\le k(k+2)\). The balanced half sizes \(k,k+1\) have support sizes summing to at least \(T(k)+T(k+1)-1=k(k+2)\). If strict relative to \(M\) the sumset is full; otherwise \(M=k(k+2)\) and Kneser forces a support of exactly \(M-1\) elements. This proves Theorem B. For \(M=p^2\), (2) excludes \(m=2k,2k+1\), so the first two cases above finish order \(p^2\) without any prior order-square theorem.

For Theorem A the same proof at \(p\ge1000\) applies to \(p\)-groups by the improved reserves in section 3. Prime order is covered by input 2; order \(p^2\) by the preceding argument. For \(M=p^D\), \(D\ge3\), all three exceptional orders are impossible: Lebesgue excludes \(p^D=k^2+1\); Nagell–Ljunggren excludes \(p^D=k^2+k+1\) (the unique positive exceptional base is 7, not \(p\ge1000\)); and if \(p^D=k(k+2)\) is odd then \(k\) is odd and \(\gcd(k,k+2)=1\) with both factors exceeding 1. Contradiction. The entire prime-primary class is proved. QED.

## Verification and further work

The companion [Reserve94.lean](../sims/Reserve94.lean) checks the literal finite-list formulation of Conjecture 1.6, including exact equivalence with the rounded target and a proof that the recursively generated sums are exactly all sublist sums; the three reserve collision inequalities, both loss inequalities, all boundary estimates and repair arithmetic. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 17 printed declarations, with only propext, Quot.sound and (where used by tactics) Classical.choice. The analytic group proof, classical addition theorems and Diophantine inputs are not end-to-end formalized.

Mathematical review is requested, especially the reserve deletion/lifting step and the KST endpoint repair. Source text layers were checked; PDF screenshot access was unavailable. Priority HOLD: no claim that the unrestricted original is solved, no claim of external publication or of internal verification. This independently covers the previously outstanding large-prime higher-exponent regime without using a prior exponent cutoff. The p-group threshold can likely be improved by adapting the sharper small-prime affine extraction budgets; the three punctured-order endpoints, and arbitrary mixed orders below the threshold, remain genuine obstacles.

