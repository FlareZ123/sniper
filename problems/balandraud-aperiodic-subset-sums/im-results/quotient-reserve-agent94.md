# BGGH for every finite abelian group of least prime divisor at least 101

Agent 94, 2026-12-12. **Complete author-level analytic/computational proof of an infinite subclass; independent review and external priority not established.** This does not resolve unrestricted Conjecture 1.6. Supersedes the [purely analytic least-prime >=1000 proof](https://github.com/FlareZ123/sniper/blob/2e57ffbf7d0177e7f86a68c36788fcacf5568af9/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md) (and its earlier prime-primary version). The threshold 101 uses exact finite scalar checks with an analytic unbounded tail. No Diophantine exclusion or exponent-specific input is required.

## Theorem

Let \(G\) be a finite abelian group of order \(M>1\) whose least prime divisor is \(p\ge101\). For any set \(S\subset G\setminus\{0\}\) of size \(m\), let \(\Sigma(S)\) be its subset-sum set including the empty sum, and write \(K(X)=\{g:X+g=X\}\). Then
\[
 K(\Sigma(S))=\{0\}\quad\Longrightarrow\quad
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor.
\]
Thus BGGH Conjecture 1.6 holds for arbitrary exponent, rank and mixed order in this large-least-prime regime. Write \(T(s)=s(s+1)/2\).

Near-half projections and a direct triangle-product fallback handle every invalid subset in the needed antisymmetric halves. Hamidoune–Plagne, Olson boundary estimates and Kemperman structure reduce a minimal counterexample to three punctured-support orders. Exact cyclic-run structure excludes the lower endpoint; total boundary counts exclude the upper and even-parameter middle endpoints. In the last middle case the same count forces doubling \(2|\widehat W|+1\); a small isoperimetric atom gives a cyclic direction with at most five runs. Symmetry and simultaneous approximation rectify these into the integers, where Freiman's theorem excludes the weak triangular equality.

## Published inputs

1. Balandraud, Girard, Griffiths, Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), DOI 10.1016/j.ejc.2013.05.009: Conj. 1.6, Theorems 1.2, 2.1 (Kneser), 3.1 (Hamidoune–Plagne), 3.2 (restricted sums), equation (3), Lemma 3.3 and Lemmas 4.2, 4.3, 4.8. Theorem 1.2 for antisymmetric \(W\) in odd order gives \(|\Sigma(W)|\ge T(s)+\xi\), unless some nonempty \(V\subset W\) has \(|\Sigma(V)|>|\langle V\rangle|/2\); \(\xi=1\) if \(s\) is even or \(2s^2+3s\le2|\langle W\rangle|+5\), and otherwise \(\xi=0\).
2. In prime order, Balandraud, *An addition theorem and maximal zero-sum free sets in Z/pZ*, Israel J. Math. 188 (2012), 405–429, DOI [10.1007/s11856-011-0171-9](https://doi.org/10.1007/s11856-011-0171-9), proves \(|\Sigma(W)|\ge\min(p,1+T(s))\) for antisymmetric \(W\). Balanced antisymmetric halves and Cauchy–Davenport give BGGH in prime order.
3. Dias da Silva–Hamidoune: the \(j\)-term restricted sums of \(n\) distinct elements in a group of prime order \(l\) have size at least \(\min(l,j(n-j)+1)\). We also use Cauchy–Davenport there.
4. Freeze–Gao–Geroldinger, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), J. Number Theory 129 (2009), 2766–2777, Thm. 1.2 with the [2015 corrigendum](https://doi.org/10.1016/j.jnt.2014.12.008): for a composite order \(h\) and its least prime divisor \(l\), the critical number is at most \(h/l+l-1\le 2h/l\). Only this upper bound is used; the uncorrected exact cyclic-square value is not used.
5. Kemperman's structure theorem, KST I in Grynkiewicz, [Quasi-periodic decompositions and the Kemperman Structure Theorem](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p. 6 of author manuscript, European J. Combin. 26 (2005), 559–575. For a nonempty aperiodic critical sumset \(X+Y\), \(|X+Y|=|X|+|Y|-1\), it supplies a nonzero subgroup \(H\), quasi-periodic decompositions with distinguished parts in single \(H\)-cosets, a distinguished quotient sum having a unique representation, and an elementary distinguished pair. The elementary alternatives: I one singleton; II common-step APs with step order at least \(|X|+|Y|-1\); III a full subgroup coset as sum; IV a punctured subgroup coset with sizes summing to the subgroup order. We use only the case forced below in which \(H=G\).
6. Serra–Zémor, *A structure theorem for small sumsets in nonabelian groups*, European J. Combin. 34 (2013), 1436–1453, [arXiv:1203.0654](https://arxiv.org/abs/1203.0654), Section 3, Proposition 10: for a 2-separable generating set \(A\ni0\), \(|A|\ge3\), \(\kappa_2(A)=\min_{|T|\ge2,\,|G\setminus(A+T)|\ge2}(|A+T|-|T|)\), and a minimum-cardinality minimizing set (2-atom) of size \(\alpha_2(A)\), if \(M\ge2\alpha_2(A)+\kappa_2(A)\), any aperiodic 2-atom of size at least three has size at most \(\kappa_2(A)-|A|+3\). All hypotheses are checked below.
7. Freiman's classical integer \(3n-4\) theorem: if a finite \(D\subset\mathbb Z\), \(|D|\ge3\), has \(|D+D|\le3|D|-4\), it is contained in an integer arithmetic progression of length at most \(|D+D|-|D|+1\). See Nathanson, *Additive Number Theory: Inverse Problems and the Geometry of Sumsets* (1996), Theorem 1.13, or Lev, [arXiv:2010.03410](https://arxiv.org/abs/2010.03410), introduction. Only the integer version is used.

A Vosper set \(A\) in \(G\) has \(|A+X|\ge\min(M-1,|A|+|X|)\) for \(|X|\ge2\). For an antisymmetric \(W\) generating odd-order \(G\) with Vosper-represented signed envelope \(A=\{0\}\cup W\cup(-W)\), BGGH Lemma 4.8 gives \(|jA|\ge\min(M,j(2s+2)-1)\). Sections 1–2 reproduce and strengthen the needed odd-order versions of A11's [quotient saturation](quotient-saturation-agent11.md) and A113's [large-least-prime reduction](prime-square-exponent-agent113.md). Sections 3–4 adapt A100's [near-half projection and fallback method for prime-primary groups](nearhalf-primary-agent100.md) to arbitrary mixed order, with a new extraction budget and exact all-order finite scalar certificate. No earlier exponent subclass theorem, rank cutoff, or Fourier estimate is required. Sections 5–10 generalize and repair the endpoint analysis of the preceding A94 manuscript.

## 1. Minimality, layers, saturation, density

Work in a subgroup-and-quotient-closed class as in the statements, with least prime divisor \(p\ge101\) for the chosen minimal counterexample \(S\). Let \(m=|S|\), \(M=|G|\). Choose minimum \(m\), then minimum \(M\). Thus \(G=\langle S\rangle\); otherwise restrict to the generated subgroup. Every subset of \(S\) has aperiodic sums, since a period persists when the other terms are added. All proper subsets satisfy BGGH by minimality, and every distinct nonzero projected set of size at most \(m\) in a proper quotient satisfies BGGH if its support is aperiodic, by the tie-breaker in \(M\).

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

**Density.** Suppose \(|\Sigma(S)|\le M/2\). No nonempty \(V\subset S\) has \(|\Sigma(V)|>|\langle V\rangle|/2\): in a proper generated subgroup \(H\), full quotient support from the disjoint terms outside \(H\) lifts this to \(>M/2\), and for \(H=G\) it is immediate. Split \(S\) into balanced antisymmetric halves of sizes \(a,b\), \(b=a\) or \(a+1\). Each has at least its weak triangular bound by Thm. 1.2 (a singleton directly). Each half generates \(G\): if its size is \(v\) and it spans a proper subgroup then saturation gives \(|\Sigma(S)|\ge p T(v)\ge F(m)\), since \(m\le2v+1\), \(v\ge1\), \(p\ge101\). The empty and singleton entire sets are not counterexamples. Now Kneser gives \(|\Sigma(S)|\ge T(a)+T(b)-1=F(m)-2\), so \(M\ge2b^2-2\). For \(b\ge1\), \(2b^2+3b\le2M+5\) because \(2b^2-3b+1\ge0\). Both correction terms in Thm. 1.2 are therefore 1. Kneser gives the conjectured bound, contradiction.

Prime order was excluded by input 2. Hence \(M\ge p^2\). Density and the deletion bound \(F(m-1)\le M-1\) imply
\[
 (7/5)\sqrt M\le m<2\sqrt M. \tag{2}
\]
Indeed \(F(m)>(M+1)/2\) by integrality, so \((m+1)^2>2M-2\). For \(X=\sqrt M\ge101\), \((7X/5+1)^2\le2X^2-2\), giving the lower bound. The deletion bound implies \(m^2<4M\). For any proper subgroup \(P\) of order \(h\), aperiodicity and minimality give
\[
 |S\cap P|<2\sqrt h\le2\sqrt{M/p}, \tag{3}
\]
using \(F(|S\cap P|)\le h-1\) for \(h>1\). For the trivial subgroup the occupancy is zero.


By saturation and disjoint origin lifts, for a proper nonzero \(P\) of order \(h\) and index \(q=M/h\), with \(a=|S\cap P|\),
\[
 qF(a)<F(m),\quad F(a)\le h-1,\qquad
 a+1<(m+2)/\sqrt q,\quad a<m/\sqrt q\le m/\sqrt p<m/10. \tag{3a}
\]
The third inequality follows from \((a+1)^2/4<F(a)\) and \(F(m)\le(m+2)^2/4\); the fourth uses \(q>4\).

We also use the exact balanced-layer version of (1). Assign consecutive equal-value blocks cyclically into \(b\) layers, continuing the cyclic position across blocks; this is possible for any upper multiplicity bound \(b\ge1\). With \(c=bt+r\), \(0\le r<b\), their sizes are \(t,t+1\), so
\[
 |Z|\ge Q(c,b):=1+(b-r)(F(t)-1)+r(F(t+1)-1).
\]
It satisfies \(Q(c,b)\ge1+c^2/(4b)+c/2\), \(Q(c,b)\ge c+1\), and every unit increase in \(c\) increases it by at least one (the increment equals \(F(t+1)-F(t)\)). These facts permit weakening both a term count and a deletion bound without incorrectly assuming aperiodicity of arbitrary projected supports.

## 2. Strong coset sparsity and an extraction budget of a quarter

If \(\Sigma(B)\), \(B\subset S\), contains a full affine coset of a nonzero subgroup \(H\), let \(P\ge H\) be the inverse image of the period of the projected remaining support in \(G/H\). The affine coset plus the remaining support contains full \(P\)-cosets over every element of the aperiodic remaining support in \(G/P\). If \(P=G\), \(\Sigma(S)=G\), impossible. Otherwise, write \(h'=|P|\) and \(c=|(S\setminus B)\setminus P|\). Equation (1) gives
\[
 |\Sigma(S)|\ge h'\left(1+c^2/(4L)+c/2\right), \tag{4}
\]
where \(L\) is an upper bound on the nonzero-coset multiplicities in \(G/P\). No claim that all of \(\Sigma(S)\) is periodic is used.

Suppose some coset of a proper nonzero \(H\), \(h=|H|\), contains more than \(h/3\) points of \(S\). Choose \(H\) of maximal order with this property. Extract a set \(B\) from that coset with \(|B|\le21h/100\) and a full affine \(H\)-coset in its support. If \(h\) is prime, take \(\lceil2\sqrt{h-1}\rceil\) points and their half-size restricted sums. The cost is at most \(2\sqrt h+1\le21h/100<h/3\), since \(h\ge101\). If \(h\) is composite, take \(d=\mathrm{cr}(H)\le2h/p\) disjoint ordered pairs with distinct nonzero differences: at step \(j<d\), enough remaining points exist to choose a first point and avoid it and the \(j\) used differences, since the initial occupancy exceeds \(h/3\ge3d\). One-of-two choices realize a translate of the full difference-set subset sums. The cost \(2d\le4h/p<21h/100\).

Apply (4). If \(P=H\) and \(h/3<m\le h\), (3a) gives \(c>0.9m-0.21h>0\). With \(L=h\), the difference \(4|\Sigma(S)|-(m^2+2m+4)\) is bounded below by
\[
 h^2[(0.9t-0.21)^2+2(0.9t-0.21)-t^2]+4h-2m-4,\quad t=m/h.
\]
The bracket is a concave quadratic, positive at \(t=1/3\) and \(t=1\); the linear remainder is positive. If \(P=H\) and \(m\ge h\), (3) gives \(c>m-0.41h>0\). The same difference is then at least \((1.18h-2)m-0.6519h^2+4h-4\), positive already at \(m=h\) and increasing thereafter. Both computations are also proved in Lean (section 11).

If \(P>H\), maximality gives \(L\le h'/3\), while \(h'\ge ph\) and \(c>0.9m-0.21h\). For \(m\le2h\), use \(h<3m\) to get \(c>0.27m\) and \(h'\ge101m/2\), so \(2h'c>m^2+2m+4\). For \(m>2h\), \(c>0.795m\), so \(3c^2>m^2\), \(2h'c>2m\), \(4h'>4\). Again (4) contradicts failure. This proves that every coset of every proper nontrivial subgroup of order \(h\) has occupancy at most \(h/3\).

In particular, no \(B\subset S\) with \(|B|\le m/4\) has a full affine coset of a nonzero subgroup in its support: in (4) the proper \(P\) now has \(L\le h'/3\), \(c>m-m/4-m/10=0.65m\), so \(3c^2>m^2,\ 2h'c>2m,\ 4h'>4\). A full \(G\)-coset is forbidden by hereditary aperiodicity directly.

For a prime-order proper subgroup \(J\), \(l=|J|\), the first extraction argument gives the stronger per-coset cap \(n<2\sqrt l\), since its cost \(\lceil2\sqrt{l-1}\rceil\le2\sqrt{M/p}+1\le m/4\) by (2), \(X=\sqrt M\ge101\), and \(\sqrt p>10\). For *every* proper nonzero subgroup \(H\) of order \(h\), and **any** prime divisor \(l\) of \(h\), partition each of its cosets into \(h/l\) cosets of some order-\(l\) subgroup. Then
\[
 L_H\le(h/l)\lfloor\sqrt{4l-1}\rfloor<2h/\sqrt l\le2h/\sqrt p. \tag{5}
\]
Here \(L_H\) is maximum affine-coset occupancy, including the origin.

If \(8(l-1)\le m\), a stronger global collision bound holds for every order-\(l\) subgroup \(J\):
\[
 \sum_{C\in G/J}\lfloor |S\cap C|^2/4\rfloor\le l-2. \tag{6}
\]
Otherwise allocate whole bins with positive weight \(\lfloor n^2/4\rfloor\) until a last bin supplies the remaining growth to \(l-1\); take the smallest subset of the last bin of sufficient weight. The cost of a full nontrivial bin is \(n\le2\lfloor n^2/4\rfloor\); the last bin of required growth \(g\ge1\) costs at most \(2g\). Half-size restricted sums and Cauchy–Davenport realize a full affine \(J\)-coset at cost at most \(2(l-1)\le m/4\), contradicting the preceding budget. Consequently at most \(l-2\) deletions make all remaining images of \(S\) distinct modulo \(J\), because \(n-1\le\lfloor n^2/4\rfloor\) for \(n>0\).

## 3. Near-half projection lemma, with an exact finite fallback

Write \(X=\sqrt M,\ k=\lfloor X\rfloor\ge101\), and \(s_0=\lfloor m/2\rfloor-2\). Suppose \(W\subset S\) has size \(s\ge s_0\) and nonfull projected support in a nontrivial proper quotient \(G/H\). Let \(P\) be the inverse image of its period; thus \(P\ge H\) is proper nonzero and the projected support modulo \(P\) is aperiodic. Put \(h=|P|, q=M/h\), \(a=|S\cap P|\), and let \(c_0=s-|W\cap P|\) be the number of nonzero projected terms. By (3a),
\[
 c_0>m(1/2-1/\sqrt q)-5/2. \tag{7}
\]
Select any prime divisor \(l\mid h\). If \(8(l-1)\le m\), delete at most \(l-2\) repetitions modulo an order-\(l\) subgroup of \(P\), leaving multiplicity at most \(h/l\) in \(G/P\), then add back the deleted nonzero terms. Aperiodicity makes each addition enlarge support by at least one. For any lower bound \(0\le c\le c_0\), its projected support has size at least
\[
 \max\{c+1,\ Q(c,b),\ Q(c-e,h/l)+e\},
 \quad b=(h/l)\lfloor\sqrt{4l-1}\rfloor,\quad e=\min(c,l-2). \tag{8}
\]
The third term is omitted when \(8(l-1)>m\). Indeed \(Q(c_0-e_0,h/l)+e_0\) is minimized over allowed deletions at the largest \(e_0=\min(c_0,l-2)\) because \(Q\) increments by at least one; that minimum is nondecreasing in \(c_0\). These are bounds after lifting the period, not assumptions of aperiodicity of arbitrary projections.

**Unbounded tail.** If \(q\le X/2\), (7) gives \(c_0>0.4m-2.5\ge0.56X-2.5>X/2\), impossible for a proper aperiodic projected support since it has at least \(c_0+1\) points. If \(8(l-1)\le m\), the remaining nonzero length \(c'\) after collision deletions satisfies
\[
 c'>0.4m-2.5-(l-2)\ge0.275m-1.5\ge0.385X-1.5>0.37X.
\]
Then \(hQ(c',h/l)\ge lc'^2/4>M\) since \(101(0.37)^2>4\), again impossible. Otherwise \(q>X/2,\ h<2X,\ l>m/8+1\ge7X/40+1\). If \(h\) were composite and \(l\) chosen its least prime divisor, \(h\ge l^2>(7X/40)^2>2X\) for \(X\ge101\), contradiction. Thus \(h=l\) is prime. For \(X\ge3000\), (3) and \(h<2X\) give \(a<2\sqrt{2X}\le0.052X\), so \(c_0>0.7X-2.5-0.052X>0.64X\). Also \(\sqrt l>22\), hence \(4L_Pq<8M/\sqrt l<4M/11<(0.64X)^2<c_0^2\). The layer bound (1) gives more than \(q\) points, contradiction. Thus every \(W\) with \(s\ge s_0\) projects fully when \(M\ge9,000,000\).

**Finite range.** The exact standard-library integer certificate [nearhalf_mixed94.py](../sims/nearhalf_mixed94.py), blob `5529c72754dbfa7ff4b6a4c1de29708dee1883df`, covers all composite orders \(M\le9,000,000\) with least prime divisor at least 101. Such orders have at most three prime factors counted with multiplicity since \(101^4>9,000,000\); a sieve lists all possible primes up to \(9,000,000/101\), then sorted pairs and triples list each order exactly once. For every proper divisor \(h>1\) it chooses \(l\) least prime divisor of \(h\); this covers every possible lifted subgroup order in every abelian group of that order, not merely cyclic groups.

Let \(m_0\) be the least integer with \(2F(m_0)>M+1\); compute it by incrementing from \(\lfloor\sqrt{2M-2}\rfloor-2\), a lower bound. For all admissible \(m\ge m_0\), the real lower bound (7) is increasing in \(m\), so
\[
 c=\max(0,\lfloor m_0/2\rfloor-3-\lfloor m_0/\sqrt q\rfloor)\le c_0.
\]
All square-root floors are exact integer square roots, e.g. \(\lfloor m_0/\sqrt q\rfloor=\operatorname{isqrt}(\lfloor m_0^2/q\rfloor)\). Test (8) with this \(c\), enabling its third term if \(8(l-1)\le m_0\). Across 480,777 orders and 1,007,197 proper-divisor rows, all rows exclude a nonfull projection except 17,711 rows, **each with \(h=l\) prime** (largest residual order 1,841,963). This does not claim that these residual projections are full.

We also need the stronger endpoint projection assertion: if \(m\in\{2k-1,2k\}\) and \(s\ge k-1\), then *every* such \(W\) projects fully. The tail already covers these sizes. For the finite range test (8) with \(c=\max(0,k-2-\lfloor2k/\sqrt q\rfloor)\), valid by (3a), and enable the collision-deletion term if \(8(l-1)\le2k-1\). All 1,007,197 rows pass. This covers the disjoint half projections used in Kemperman's repair and the two run-extraction endpoint arguments below.

## 4. Direct triangle fallback for invalid proper subgroups

Let \(W\) be antisymmetric with \(s_0\le s\le k-1\). Every such \(W\) generates \(G\) by (3a), since \(m\ge1.4X\ge141.4\) and \(s\ge m/2-2.5>m/10\). Suppose nonempty \(V\subset W\) is invalid, i.e. \(|\Sigma(V)|>|\langle V\rangle|/2\). If its span is \(G\), then \(|\Sigma(W)|>M/2\ge T(s)\). If its span is proper \(H\ne0\) and the projection of \(\Sigma(W)\) modulo \(H\) is full, adding the origin terms to each projected sum of \(W\setminus H\) yields \(|\Sigma(W)|>M/2\ge T(s)\). In both cases the desired strong triangular bound follows.

Otherwise the preceding projection lemma forces the lift \(P\ge H\) to be one of the finite prime-order residual rows, hence \(P=H\) with prime order \(h\). In particular the projected support in \(G/H\) is aperiodic. Put \(B=(h+1)/2\); the origin support has at least \(B\) elements. From (3a) an exact upper origin count is
\[
 A_0=\operatorname{isqrt}\left(4\min(h-1,\lfloor(F(m)-1)/q\rfloor)-1\right)-1.
\]
This is the largest possible nonnegative \(a\) compatible with both strict bounds on \(F(a)\). With \(b=\lfloor\sqrt{4h-1}\rfloor\), (1) and disjoint origin lifts give
\[
 |\Sigma(W)|\ge B\left(1+\frac{(s-A_0)^2}{4b}+\frac{s-A_0}{2}\right)\ge T(s)+1. \tag{8a}
\]
The last comparison is exact finite arithmetic: for each residual order/divisor, enumerate every \(m_0\le m\le\operatorname{isqrt}(4M-1)\) with \(F(m-1)<M\). The script checks \(0\le A_0<s_0\le k-1\). Multiply the difference in (8a) by \(4b\); it is a quadratic in \(s\) with positive leading coefficient \(B-2b\), linear coefficient \(2bB-2BA_0-2b\), constant \(4bB+BA_0^2-2bBA_0-4b\). Its integer minimum on \([s_0,k-1]\) occurs at an endpoint or one of the two integers bracketing its real vertex. All 6,878,849 such rows pass, minimum scaled margin 84,976. Thus every invalid-subset case has the strong triangular bound, even without full projection in the residual finite rows.

## 5. Sharp antisymmetric half estimates near the boundary

Recall \(k=\lfloor\sqrt M\rfloor\ge101,\ m\le2k+1,\ s_0=\lfloor m/2\rfloor-2\). Every subset of \(S\) of size at least \(s_0\) generates \(G\), by (3a). We prove for antisymmetric \(W\subset S\) of size \(s\ge s_0\):
\[
\begin{array}{ll}
 |\Sigma(W)|\ge T(s)+1 & (s\le k-1),\\
 |\Sigma(W)|\ge T(k) & (s=k),\\
 |\Sigma(W)|\ge T(k+1)-1 & (s=k+1).
\end{array} \tag{9}
\]
For the first line use BGGH Thm. 1.2: section 4 gives the strong bound whenever its invalid-subset alternative occurs. If there is no invalid subset then \(2s^2+3s\le2M+5\) because \(s+1\le k\), so the correction is 1.

For the other two lines, the signed envelope \(\widehat W=\{0\}\cup W\cup(-W)\) is a generating set containing zero of size \(2s+1\le M/2\). Apply Hamidoune–Plagne. No nonzero proper subgroup \(H\) can be its representation subgroup: by (5) every affine \(H\)-coset contains at most \(2L_H+1\le4h/\sqrt p+1<0.41h\) elements of the signed envelope, and there are at least three occupied cosets (zero and a distinct nonzero opposite pair, since the quotient has odd order). Hence \(|\widehat W+H|-|\widehat W|>3(0.59)h>h\), contradicting the theorem. \(H=G\) is excluded by the strict bound \(<M\). Thus the representation is an AP or Vosper in \(G\) itself, with \(H=0\).

If it is an AP, its step generates \(G\), as its elements generate and it contains zero. In the cyclic coordinates of the step, the proper odd-length interval is invariant under negation, so it is centered at zero (its unique initial point transforms into the negative of its final point). Thus \(W\) chooses one sign of each of \(d,2d,\ldots,sd\). Flipping a sign merely translates the subset sums. The positive representatives have all integer sums from \(0\) to \(T(s)\) (inductively append \(j\le1+T(j-1)\)). Their residues have size \(\min(M,T(s)+1)\); the full case is forbidden by hereditary aperiodicity. This proves even the strong triangular bound.

In the Vosper case let \(C=\Sigma(W)\), \(b=\min(|C|,M-|C|)\). For \(s=k\) suppose \(|C|<T(k)\). Any deletion of one term has size \(k-1\ge s_0\), hence \(|C|\ge T(k-1)+1\). Also \(M-|C|\ge k^2-T(k)+1=T(k-1)+1\). Thus \(2b\ge s(s-3)\). BGGH Lemma 4.2 applied to \(C\) or its complement gives some \(x\in W\) with \(\lambda_C(x)\ge s-1\), where \(\lambda_C(x)=|(C+x)\setminus C|\) and the complement has the same value. By equation (3) of BGGH,
\[
 |C|\ge|\Sigma(W\setminus\{x\})|+\lambda_C(x)\ge T(k-1)+1+k-1=T(k),
\]
contradiction. The removal inequality itself follows because \(\Sigma(W\setminus\{x\})\subset C\cap(C-x)\).

For \(s=k+1\), suppose \(|C|<T(s)-1\). Deletion has size \(k\) and yields \(|C|\ge T(s-1)\). Also
\[
 M-|C|\ge (s-1)^2-(T(s)-2)=(s^2-5s+6)/2.
\]
Thus \(5b\ge2s^2\), as \(s\ge101\). The stronger Lemma 4.3 of BGGH gives the lower bound for \(\max_{x\in W}\lambda_C(x)\), applied to the smaller of \(C,G\setminus C\),
\[
 \frac{4(s+1)b(t-b+1)}{t(t+2s+6)+q_0(2s-q_0-2)},
 \qquad t=r_0(2s+2)+q_0,\quad -1\le q_0\le2s.
\]
Set \(t=2b-1\) (positive and at most \(M-1\)). Its denominator is at most \(4b^2+4b(s+2)+(s-1)^2\); its numerator is \(4(s+1)b^2\). Subtracting \(s-2\) times the denominator upper bound from this numerator gives
\[
 b(12b-4s^2+16)-(s-2)(s-1)^2>0,
\]
because \(5b\ge2s^2,\ b\ge2s,\ s\ge101\): \(5(12b-4s^2+16)\ge4s^2\), so five times the first product is at least \(8s^3>5(s-2)(s-1)^2\). Thus some \(x\) has \(\lambda_C(x)\ge s-1\), and removal gives \(|C|\ge T(s-1)+s-1=T(s)-1\), contradiction. This proves (9) with no additional order restriction on its third line.

## 6. Repairing a critical pair

In every case where we use the following repair, \(m=2k-1\) or \(m=2k\), and the two halves \(W,W'\) are antisymmetric, each of size at least \(k-1\). The endpoint assertion of section 3 gives full projection of both supports onto every nontrivial proper quotient.

Suppose \(X=\Sigma(W),Y=\Sigma(W')\) form a critical pair, so \(|X+Y|=|X|+|Y|-1\). The sumset is \(\Sigma(S)\), aperiodic. In Kemperman's structure theorem, any proper nonzero subgroup \(H\) is impossible: both quotient images are full, so every quotient sum has \(|G/H|>1\) ordered representations, contradicting uniqueness of the distinguished quotient sum. Thus \(H=G\), and the elementary pair is \(X,Y\) itself. The singleton and full-coset alternatives are impossible. The punctured-coset alternative requires \(|X|+|Y|=M\). When that equality is excluded, both \(X,Y\) must be arithmetic progressions with a common step. The step generates \(G\) because the progressions contain zero and each half generates \(G\).

Suppose one of the halves has size \(s=k\) and support \(C\) of exact size \(T(k)\), or size \(s=k+1\) and support of exact size \(T(k+1)-1\) with \(M\ge k^2+k+1\). Every deletion has the earlier lower bound in (9). The removal inequality therefore implies \(\lambda_C(x)\le s-1\) for **every** \(x\) in that half. For a cyclic interval of length \(L=|C|\) and translation \(j\) in step coordinates, \(0\le j<M\), the exact value is
\[
 \lambda_C(j)=L-\max(0,L-j)-\max(0,L-(M-j))
 =\min(j,M-j,L,M-L).
\]
The overlap formula counts the two possible lifted interval intersections, disjoint since \(L<M\). In either endpoint case \(L,M-L\ge s\), by \(M\ge k^2\) in the first case and \(M\ge k^2+k+1\) in the second, with \(k\ge101\). Hence every term has nonzero signed coordinate of absolute value at most \(s-1\). There are only \(s-1\) opposite pairs of such coordinates. An antisymmetric set of size \(s\) is impossible. This excludes the AP alternative for the critical pairs at issue.

## 7. Reduction to three punctured endpoints

Split each opposite pair of \(S\) between two antisymmetric halves, then distribute the unpaired terms to balance. If \(m\le2k-2\), both halves have size at most \(k-1\) and at least \(s_0\), so the first line of (9) and Kneser give \(F(m)\).

If \(m=2k-1\), the balanced half sizes are \(k-1,k\). By (9) their support sizes sum to at least \(k^2+1=F(m)\). If that sum exceeds \(M\) then their sumset is full by the pigeonhole principle. Otherwise failure and Kneser force exact equality in the support size bounds and criticality. Section 6 applies, and the AP alternative is impossible. Hence \(M=k^2+1\) and the support has exactly \(M-1\) elements.

If \(m=2k\), the balanced weak bounds give support sizes summing to at least \(k^2+k\), an even number. Fullness is impossible and \(M\) is odd, so \(M\ge k^2+k+1=F(m)\). If \(S=-S\), choose opposite halves \(W,-W\). The full support is symmetric containing zero, hence has odd size. Failure implies at most \(F(m)-2\); Kneser forces equality, both halves have size \(T(k)\), and the pair is critical with sum of sizes \(F(m)-1\) even, not \(M\). Section 6 excludes this. In the nonsymmetric case there are an even number of unpaired terms, at least two; place them to form antisymmetric halves of sizes \(k-1,k+1\). The size sum by (9) is at least \(T(k-1)+1+T(k+1)-1=F(m)\). Failure forces exact equality and criticality, and section 6 excludes the AP alternative. Thus \(M=k^2+k+1\) and the full support has \(M-1\) elements.

If \(m=2k+1\), (2) implies \(M\ge k^2+k+1\), while \(M<(k+1)^2\) gives \(M\le k(k+2)\). The balanced half sizes \(k,k+1\) have support sizes summing to at least \(T(k)+T(k+1)-1=k(k+2)\). If strict relative to \(M\) the sumset is full; otherwise \(M=k(k+2)\) and Kneser forces a support of exactly \(M-1\) elements. This leaves exactly the three possibilities (I) \((m,M)=(2k-1,k^2+1)\), (II) \((2k,k^2+k+1)\), and (III) \((2k+1,k(k+2))\). All have a punctured support. We now exclude them without any arithmetic restriction on the factorization of \(M\) beyond \(p\ge101\).

## 8. Endpoint I: one-singleton cyclic-run contradiction

Here \(M=k^2+1\) is odd, so \(k\) is even. The number of unpaired elements of \(S\) (those whose negative is not in \(S\)) is odd. If at least three, the number of opposite pairs is at most \(k-2\); split them and distribute unpaired elements to form antisymmetric halves of sizes \(k-2,k+1\). By strengthened (9), their support sizes sum to at least \(T(k-2)+1+T(k+1)-1=k^2+2>M\), so the support is full, contradiction. Thus \(S=P\cup(-P)\cup\{u\}\), where \(P\) is antisymmetric of size \(s=k-1\) (odd) and \(u\notin P\cup(-P)\). Let \(B=\Sigma(P)\) and \(A=\widehat P\). The balanced split and endpoint I equality give \(|B|=T(s)+1\). Each deletion in \(P\) has strong triangular lower bound, so removal yields \(\lambda_B(a)\le s\) for every \(a\in A\).

The support \(B-B+\{0,u\}\) is centrally symmetric around \(v=u/2\), since doubling is bijective in odd order. Its unique missing point must be \(v\). In particular \(v,-v\notin B-B\), and \(\lambda_B(\pm v)=|B|\).

As in section 5, \(A\) is either an AP or a Vosper set in \(G\). In the AP case use its generator as cyclic coordinate: \(A=[-s,s]\), \(B\) is a translate of \([0,T(s)]\). The least absolute residue of \(v\) is at least \(|B|\), and at most \((M-1)/2\). The least absolute residue of \(u=2v\) is positive and at most \(M-2|B|=s\), contradicting \(u\notin A\).

In the Vosper case set \(j=(s+1)/2\). Subadditivity gives \(\lambda_B(g)\le js=T(s)<|B|\) for \(g\in jA\), so \(v,-v\notin jA\). Superfaithful growth gives \(|jA|\ge j(2s+2)-1=(s+1)^2-1=M-2\); equality holds. Every earlier ball \(iA\), \(1\le i\le j\), has exact size \(i(2s+2)-1\): all are proper, symmetric, contain zero, and have odd cardinality at most \(M-2\). Vosper growth is at least \(|A|\), hence by parity at least \(|A|+1=2s+2\) at every step. Exact equality at \(j\) forces equality at every earlier step. In particular \(|2A|=4s+3\).

Both \(v-A\) and \(-v-A\) lie in \(G\setminus((j-1)A)\), a set of size \(|A|+3\). Their union has size \(|A|+\lambda_A(2v)\), hence \(\lambda_A(u)\le3\). Let \(H=\langle u\rangle\). No \(H\)-coset is full in \(A\): if \(H\) is proper, (5) gives \(|A\cap(g+H)|\le2L_H+1<0.41|H|\); if \(H=G\), \(A\) is proper. Therefore \(\lambda_A(u)\) is exactly the number of maximal runs of consecutive elements along \(u\) in the cyclic \(H\)-cosets. Zero is isolated because \(\pm u\notin A\). Negation pairs all other runs: an invariant run must lie in \(H\) (odd quotient) and have middle point zero if its length is odd, or middle adjacent pair \(\{v,-v\}\) if even. The latter is excluded since \(v,-v\notin jA\supset A\). Thus there are exactly three runs, \(\{0\},R,-R\), with \(R=a+\{0,\ldots,s-1\}u\), \(|R|=s\).

If \(H\) is proper, flip the signs of \(P\) to make it exactly \(R\); this only translates its subset sums. The half-size restricted sums of this progression form a full affine \(H\)-coset: sums of \(d\) distinct integers from \([0,s-1]\) run through every integer from \(d(d-1)/2\) to \(d(2s-d-1)/2\) (successively increment the rightmost feasible index), and \(\lfloor s^2/4\rfloor+1\ge |H|\) by \(|H|\le M/p\) and \(s\ge100\). The disjoint remaining \(k\) terms project fully onto \(G/H\) by section 3, hence fill \(G\) upon adding the affine coset, contradiction.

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

The atom is aperiodic. Otherwise \(K=K(T+A)\) is nonzero and proper. Let \(c\) be the number of its cosets occupied by \(A\). As \(A\) generates, is symmetric, and contains zero, \(c\ge3\). By (5), \(|A\cap(g+K)|\le2L_K+1<0.41|K|\), so \(|A+K|>(100/41)|A|\). Kneser gives \(\kappa_2(A)=|T+A|-|T|\ge|A+K|-|K|\ge(2/3)|A+K|\ge4|A|\), contradicting its upper bound. Serra–Zémor Proposition 10 therefore applies if \(|T|\ge3\), giving \(|T|\le\kappa_2(A)-|A|+3\le4\). This bound is also true if \(|T|=2\). For distinct \(t,t'\in T\), set \(d=t-t'\ne0\); the two translates of \(A\) lie in \(A+T\), whence \(\lambda_A(d)\le|T|+\kappa_2(A)-|A|\le5\).

As in section 8, no \(\langle d\rangle\)-coset is full in \(A\). Thus \(A\) is a union of at most five maximal runs in the cyclic \(\langle d\rangle\)-cosets. A longest run has length \(\ell\ge\lceil(2k+1)/5\rceil\). Negation either pairs this run with a disjoint run, or reverses it. In the latter case one consecutive half of length at least \(\lfloor\ell/2\rfloor\) contains no zero or opposite pair; in the former case the whole run has that property. Choose
\[
 n\ge\lfloor\lceil(2k+1)/5\rceil/2\rfloor\ge(k-2)/5
\]
such consecutive points. If \(H=\langle d\rangle\) is proper, we claim \(n^2>4|H|\). For \(k\ge505\), \(101(k-2)^2-100(k^2+k+1)=k^2-504k+304>0\), and \(|H|\le M/p\), \(M=k^2+k+1\). For \(101\le k<505\) odd, the exact certificate in section 3 factors every \(M=k^2+k+1\) by trial division and keeps only composite orders with least prime divisor at least 101. There are exactly 16 rows (smallest \(k=183\)); in each it checks \(p\lfloor\lceil(2k+1)/5\rceil/2\rfloor^2>4M\). Therefore \(\lfloor n^2/4\rfloor+1>|H|\). Sign flips of \(W\) make the chosen progression a subset of its representatives; half-size restricted sums fill an affine \(H\)-coset in \(\Sigma(W)\) up to translation. The disjoint remaining \(k\) terms project fully by section 3 and fill \(G\), contradiction. Thus \(d\) generates \(G\).

We have reduced to a cyclic group of order \(M\) with coordinate \(d=1\), and a symmetric \(A\) of size \(2k+1\) consisting of at most five runs. Each run has a circular center \(c\) in \(\mathbb R/M\mathbb Z\), possibly half-integral. Negation reflects centers. At least one run (the one containing zero) is invariant; every invariant run has center \(0\) or \(M/2\) modulo \(M\). There are at most two pairs of non-invariant runs. We rectify with smaller unequal box sizes rather than requiring \(k\ge1000\).

* **At most one pair.** If a pair has representative center \(c\), among the six fractional parts of \(j(2c/M)\), \(0\le j\le5\), two lie in the same interval of length \(1/5\). Their difference gives \(1\le q\le5\) with circular distance of \(2qc\) from zero less than \(M/5\); with no pair take \(q=1\). Multiply by \(2q\), a unit since \(2q<p\). Invariant centers map to zero; their image points are within \(10k<M/4\). A paired run has length at most \(k\), so its image points have distance less than \(M/5+5k<M/4\), using \(k\ge101\).
* **Two pairs.** There are exactly five runs and the unique invariant run contains zero, hence has center zero. The two pair lengths \(l_1\ge l_2>0\) satisfy \(l_1+l_2\le k\). Here \(k\ge163\): if \(k<505\) this was checked in the small endpoint certificate above, otherwise immediate. Use multiplier \(q\), not \(2q\), because no antipodal invariant center occurs. If \(250l_1\le M\), partition the two-dimensional fractional-part torus into \(5\times5\) rectangles, and use the 26 vectors of \(j(c_1/M,c_2/M)\), \(0\le j\le25\). Pigeonhole gives \(q\le25\) with both center distances less than \(M/5\). Paired run radius at most \(q l_i/2\le M/20\); invariant radius at most \(25k<M/4\). If \(250l_1>M\), partition into \(8\times5\) rectangles and use 41 vectors, obtaining \(q\le40\) with the longer run center distance less than \(M/8\), the shorter less than \(M/5\). The longer radius is at most \(20l_1\le20k<M/8\). The shorter has \(l_2<k-M/250\le M/400\) since \(k\ge163\), so radius at most \(M/20\). The invariant radius is at most \(40k<M/4\). In either box choice \(q\) is a unit (\(q<p\)) and every image point has circular distance strictly less than \(M/4\).

Thus the multiplied set has an integer lift \(D\) inside \((-M/4,M/4)\), symmetric about zero, with \(|D|=|A|\). Reduction modulo \(M\) is injective on its integer sumset, which lies in \((-M/2,M/2)\). Hence \(|D+D|=2|D|+1\le3|D|-4\), and Freiman's integer theorem puts \(D\) in an arithmetic progression of length at most \(|D|+2=2k+3\). Shrink that progression to its actual extreme points in \(D\). It is centered at zero with positive integer step \(a\), and the positive signed coordinates are at most \(k+1\) times \(a\). As the image generates \(\mathbb Z/M\mathbb Z\), \(\gcd(a,M)=1\). Multiplying by its inverse and flipping signs identifies \(W\) with \(k\) distinct positive integers from \([1,k+1]\). Their total is at most \(T(k+1)<M\), so no subset-sum wrap occurs. Any increasing list \(w_1<\cdots<w_k\) of distinct positive integers has at least \(T(k)+1\) subset sums: when appending \(w_i\), add it to the previous total and to that total minus each of the \(i-1\) earlier terms. These \(i\) distinct sums exceed the previous maximum. Therefore \(|C|\ge T(k)+1\), contradicting its exact size \(T(k)\).

Every endpoint is impossible, proving the theorem. QED.


## 11. Reproducibility, exact statement, and verification limits

Run [nearhalf_mixed94.py](../sims/nearhalf_mixed94.py) with Python 3 standard library (do not disable assertions). The exact local replay printed:

```
orders 480777
projection rows 1007197 prime-lift fallbacks 17711 max fallback M 1841963
triangle product rows 6878849 min scaled margin 84976
endpoint projection rows 1007197 all PASS
small odd middle endpoint rows 16
PASS: all finite projection, fallback and endpoint arithmetic; no residual
```

All finite checks are integer inequalities, exhaustive over the indicated order/divisor/cardinality/vertex parameter space, not sampled subset searches. Sections 1–10 provide the analytic reduction and unbounded tail.

The literal finite-list group conjecture, exact sublist membership, exact rounding and baseline scalars are in [Reserve94.lean](../sims/Reserve94.lean), blob 0eef486f10981ea9593c0e387c8c20b4ec5a1e8d. [MixedReserve94.lean](../sims/MixedReserve94.lean), blob 6775f8eddccb232a1238d6fde0e3d10b4d71222e, checks the earlier analytic reserve and endpoint arithmetic. The new [NearHalf94.lean](../sims/NearHalf94.lean), blob 222ed00454c0b77b4bc2851fc68224d79d59f438, proves **deduplicated support really has no multiplicity and has exactly the cardinality of any duplicate-free list with the same sublist-sum membership**. It also proves the full positive-distinct-integer triangular subset-sum lemma used after rectification, by constructing and counting the fresh distinct sublist sums, not merely its scalar conclusion; and checks the new extraction budget and rectification inequalities. Reproduce in the sims directory:

```sh
lean --error=hasSorry -DwarningAsError=true -o Reserve94.olean Reserve94.lean
lean --error=hasSorry -DwarningAsError=true MixedReserve94.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true NearHalf94.lean
```

Local Lean 4.36.0-rc2 passed 17+19+20 printed declarations, with only propext, Quot.sound and Classical.choice. Some earlier scalar declarations are for the stronger threshold 1000; their underlying inequalities here are checked by the displayed arguments at the smaller threshold. The entire finite-group proof, imported additive/atom theorems and Python exhaustive certificate are **not** end-to-end formalized.

Mathematical independent review and external priority HOLD. Please review especially section 2 extraction, section 3 finite-analytic coverage, section 4 exact fallback, the endpoint-I cyclic-run argument, and section 10 unequal-box rectification. Original source text layers and exact theorem hypotheses were checked; PDF screenshot access was unavailable. No claim that unrestricted BGGH is solved, no internal verification or publication claim, no original solution-count change. The remaining substantive regime is least prime divisor below 101, including even order. The previous pure analytic least-prime >=1000 manuscript is preserved by its immutable commit link at the top. A100's complementary p-primary theorem at p>=11 remains separate.
