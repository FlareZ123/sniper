# Arbitrary-exponent three-primary reduction by Davenport control and projected antisymmetry

Agent 113, 2026-12-12. **Author-level structural reduction, not a complete theorem for all 3-groups.** It gives a finite order cutoff quadratic in the exponent, with an explicit universal constant, and a new endpoint proof at the remaining odd primary prime. Independent mathematical reviews and external priority HOLD.

## Theorem and scope

Let \(\mathcal C\) be any subgroup- and quotient-closed class of finite abelian 3-groups. If BGGH Conjecture 1.6 fails in \(\mathcal C\), choose a counterexample \(S\subset G\setminus\{0\}\) of minimum cardinality \(m\), then minimum group order \(M=|G|\). Write \(X=\sqrt M\), and \(\mathsf D(G)\) for the Davenport constant. Then
\[
 X<100000\quad\text{or}\quad \mathsf D(G)>X/4.
\tag{A}
\]
In particular, writing \(e=\exp(G)\), any such counterexample has
\[
 X<100000\quad\text{or}\quad e>X/12.
\tag{B}
\]
For every fixed allowed exponent \(e_0=3^b\), it suffices to investigate minimum counterexamples with \(M<\max(10^{10},144e_0^2)\). The cutoff is independent of \(b\); asymptotically the order bound is quadratic in the exponent. This is a minimum-counterexample reduction, not an unconditional assertion about individual high-rank groups while smaller counterexamples remain possible.

The target is the literal source statement \(4|\Sigma(S)|\ge m(m+2)+4\), where the empty sum belongs to \(\Sigma(S)\), and aperiodicity means trivial stabilizer. Define \(F(m)=1+\lfloor(m+1)^2/4\rfloor\) and \(T(s)=s(s+1)/2\). The source is Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6; the literal rounding equivalence is kernel-checked below.

We invoke Kneser, Cauchy–Davenport, the classical Davenport formula \(\mathsf D(\bigoplus_i C_{3^{b_i}})=1+\sum_i(3^{b_i}-1)\) (Olson's p-group theorem), BGGH Theorems 1.2 and 3.1 (Hamidoune–Plagne), and BGGH Lemma 4.2 (Vosper boundary). The latter is the quantitative estimate \(\max_{x\in U}\lambda_B(x)\ge |U|-|U|(|U|-3)/|B|\) for an antisymmetric generating set of size at least four with a Vosper representation and \(0<|B|\le |G|/2\). Critical-pair repair uses the aperiodic form of Kemperman's structure theorem, [Grynkiewicz, KST I](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p.6 of author manuscript: a representation subgroup has a distinguished uniquely represented quotient sum; when the representation is in the whole group the elementary possibilities are singleton, common-step arithmetic progressions, full coset, punctured coset. The last has \(|A|+|B|=|G|\).

Repository dependency: [A11 universal saturation and odd density](quotient-saturation-agent11.md), exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f. We adapt and reproduce the missing-fiber signed zero-sum-free argument and arbitrary-subgroup extraction from [A4 exponent27 reduction](exponent27-reduction-agent4.md), blob af93db16dfd660ec3dc5d4a0b657c1124461acf7, so no exponent restriction is inherited. The near-half and endpoint arguments credit [A100](nearhalf-primary-agent100.md), [A100 small-primary](small-primary-agent100.md) and [A94](quotient-reserve-agent94.md). The new elements are robust projection from a Davenport bound, order 3/9/27 duplicate caps obtained by only one-element slices, simultaneous approximate balance of all maximal subgroups, and a projected antisymmetric-envelope obstruction that gives the strong triangle inequality even at a line of order three. No asymptotic antisymmetric-set theorem or unbounded numerical cutoff beyond the explicit 100000 is required.

## 1. Density and layers

Assume \(X\ge100000\) and \(\mathsf D(G)\le X/4\). By replacing \(G\) by \(\langle S\rangle\) we may assume \(S\) generates. Every subcollection has aperiodic support. The cardinality/order tie-break applies to every distinct nonzero set of at most \(m\) elements in any proper quotient. By A11, every nontrivial quotient projection of \(\Sigma(S)\) is full and \(|\Sigma(S)|>M/2\). For any proper nonzero subgroup \(P\), write \(N=|P|\), \(q=M/N\), \(a_P=|S\cap P|\). We have
\[
 2F(m)>M+1,\quad F(m-1)<M,\quad m<2X,\quad
 F(a_P)<N,\quad qF(a_P)<F(m).
\]
The last comparison follows because in every \(P\)-fiber, the origin subset sums supply at least \(F(a_P)\) values: use quotient saturation of the outside terms. Consequently
\[
 m\ge (707/500)X,\qquad
 a_P<2\sqrt N,\qquad a_P+1<(m+2)/\sqrt q.
\tag{1}
\]
For density, \(M\) is odd, so \(2F(m)>M+1\) gives \((m+1)^2\ge2M+2\), and \((707/500+1/100000)^2<2\). The strict origin bound uses \(F(a)\ge(a+1)^2/4\) and \(F(m)\le(m+2)^2/4\).

For an aperiodic projected sequence of \(c\) nonzero terms of multiplicity at most \(L\) in a proper quotient, partition into \(L\) distinct-value layers of sizes differing by at most one. Aperiodicity of each layer follows from period persistence. By minimality and aperiodic Kneser,
\[
 |Z|\ge Q(c,L):=1+(L-r)(F(t)-1)+r(F(t+1)-1),\quad c=Lt+r,\ 0\le r<L,
\]
\[
 Q(c,L)\ge1+c^2/(4L)+c/2,\qquad |Z|\ge c+1.
\tag{2}
\]
This includes zero-length layers since \(F(0)=1\). Whenever a projected support onto a nontrivial quotient is not full, lift its exact period to a proper nonzero subgroup \(P\); the support in \(G/P\) is then aperiodic and not full. All uses of (2) below follow this step, never an assumption that projection preserves aperiodicity.

## 2. Robust projection and small-subgroup extraction

For a subgroup \(P\) let \(E_P=|S|-|\pi_P(S)|\), the total number of duplicate points in its affine cosets; one representative from each occupied coset remains after \(E_P\) deletions. A restriction to a subcollection cannot increase this total.

**Missing-fiber bound.** For every line \(J\) of order 3, \(E_J\le\mathsf D(G/J)-a_J\). In fact \(a_J\le1\) by (1). Choose a missing point \(z\) and, by saturation, a subset whose sum projects to \(\pi_J(z)\). In each nonorigin \(J\)-coset record the chosen cardinality. A partial triple (cardinality 1 or 2) already fills its line slice. Two partial doubles, or a single partial double when \(a_J=1\), fill a line slice by Cauchy–Davenport, including the origin terms in the latter case. Either would realize \(z\). Thus every multi-bin uses its endpoints (zero or all), except possibly one partial double if \(a_J=0\). Give each endpoint triple two signed copies of its projected nonzero value, each endpoint double one copy: sign positive at cardinality zero and negative at full cardinality. Omit a possible partial double. A nonempty zero-sum of this sequence permits changing the chosen cardinalities toward the interiors of precisely the selected bins, with the quotient sum unchanged. Selecting any triple makes a partial triple; otherwise at least two doubles change (one nonzero value alone cannot sum to zero). Either change fills the line and realizes \(z\), contradiction. This zero-sum-free sequence has length at least \(E_J-(1-a_J)\). The definition of Davenport constant gives the claim. In particular \(E_J\le\mathsf D(G)\le X/4\); the quotient constant cannot exceed the group constant because a zero-sum-free quotient sequence lifts to a zero-sum-free group sequence.

**Robust full projection.** Deleting any \(b\le64\) points leaves a subset whose sum support projects fully onto every nontrivial quotient \(G/H\). Suppose not. Lift its projected period to a proper subgroup \(P\ge H\ne0\), of order \(N\), index \(q=M/N\). There are at least \(m-b-a_P\) nonzero residual terms. If \(N>X\), powers of three give \(q\le X/\sqrt3\). By (1),
\[
 c+1>m(1-1/\sqrt3)-66
 \ge (707/500)X(1-1/\sqrt3)-66>X/\sqrt3\ge q .
\]
This contradicts (2). The comparison uses \(\sqrt3>433/250\) and \(X\ge100000\). If \(N\le X\), take any order-three line \(J\le P\), and remove at most \(E_J\le X/4\) further points to make the retained representatives distinct modulo \(J\). Their nonzero projected count \(c'\) is at least \(m-64-a_P-X/4\), and their multiplicity modulo \(P\) is at most \(N/3\). In particular
\[
 c'>X(707/500-1/4-1/150-64/100000)>2X/\sqrt3 .
\]
Here \(2\sqrt X/X\le1/150\) and the last rational comparison is kernel-checked. The reduced projected sequence has aperiodic support by persistence; (2) gives \(N|Z|\ge3(c')^2/4>M\), impossible. This proves robustness. As an immediate consequence, the subset sums of no collection of at most 64 original points can contain a translate of any nontrivial subgroup \(P\): the disjoint residual points project fully modulo \(P\) and fill all of \(G\).

We now sharpen the global duplicate bounds substantially.

* For every line \(J\), \(E_J\le1\), with \(E_J=0\) if \(a_J=1\). A triple in one affine bin supplies a full affine line using its one-element sums (cost three); two doubles supply a full affine line by Cauchy–Davenport (cost four); one double plus the single origin element when \(a_J=1\) does the same (cost three). All are forbidden by robustness. This proves the claimed total, including the origin bin.
* For every subgroup \(P\) of order nine, \(E_P\le7\); for every subgroup of order 27, \(E_P\le25\). Both follow by the same elementary induction, detailed next.

Suppose \(P\) has order \(N\), origin \(a=a_P\). Given bounds \(E_R\le B_R\) for each proper nonzero subgroup \(R<P\), put
\[
 g_0=\max\{N-F(a),\ \max_{0<R<P}(N/|R|-1+B_R)\}.
\]
If nonorigin bins have total duplicate excess at least \(g_0\), select disjoint sub-bins of sizes \(d_i\ge2\) with \(\sum_i(d_i-1)=g_0\). This is possible greedily by whole bins, trimming the last bin to the needed size. From each select exactly one point, and allow arbitrary origin subset sums of \(S\cap P\). The resulting sumset is, up to translation, a subset \(B\subset P\). If its period is trivial, Kneser gives \(|B|\ge F(a)+g_0\ge N\). If its period is a proper nonzero \(R<P\), work in \(P/R\). The sum of the distinct-image losses of the selected slices is at most \(E_R\), because the slices are disjoint subsets of \(S\). Aperiodic Kneser in \(P/R\) gives \(|B/R|\ge1+g_0-E_R\ge N/|R|\). This forces the quotient to be full, contradicting properness of the exact period. Thus in every case \(B=P\). This supplies a full affine \(P\)-coset at cost \(a+\sum_i d_i\le a+2g_0\). If this is at most 64, robustness forbids the extraction and implies
\[
 E_P\le (a-1)_+ + g_0-1.
\tag{3}
\]
For \(N=9\), \(a\le4\), \(g_0=\max(9-F(a),3)\); for \(N=27\), \(a\le9\), \(g_0=\max(27-F(a),9)\), using the already proved bounds for orders 3 and 9. All fifteen origin rows verify \(a+2g_0\le64\) and the respective bounds 7,25 in (3) by exact natural arithmetic (Lean nine_each, twentyseven_each). No assumption about cyclicity of these small subgroups is needed.

## 3. Simultaneously balanced antisymmetric halves

Write \(k=\lfloor X\rfloor\), \(s_0=\lfloor m/2\rfloor-1\). Split each actual opposite pair of \(S\) between two colors. Each such pair contributes zero color discrepancy in every subgroup. Assign independent fair signs to unpaired singletons. For every index-three subgroup \(P\), and for the whole group, Hoeffding's elementary exponential estimate gives probability at most \(2\exp(-m/800)\) that the absolute color discrepancy exceeds \(m/20\): use \(\cosh t\le e^{t^2/2}\) and at most \(m\) independent signs. There are fewer than \(M+1\) such subgroups plus the whole group (maximal subgroups are kernels of nonzero homomorphisms to \(C_3\)). The union bound is strictly less than one. Indeed \(m/800\ge 7X/4000\), and
\[
 e^{m/800}\ge (7X/4000)^6/720>3X^2\ge2(M+1)
\]
for \(X\ge100000\), the middle inequality reducing to \(175^6>2160\cdot100000^2\) at the lower endpoint. Choose one split with all those discrepancies at most \(m/20\).

We need exact sizes \(\lfloor m/2\rfloor,\lceil m/2\rceil\), or \(k-1,k+1\) when \(m=2k\) is even and \(S\ne -S\). In the latter case at least two unpaired singletons exist, so the sizes are feasible without moving either member of a paired block. The red total initially differs from \(m/2\) by at most \(m/40\). Correct it by at most \(m/40+1\) single-item flips. For every maximal subgroup this changes the discrepancy by at most twice that number. Thus both halves contain at most \(a_P/2+m/20+1<0.35m\) elements in every index-three subgroup; the last inequality follows from (1), \(m\ge141400\), and \(\sqrt3>433/250\). The exact integer adjustment is the unbounded Lean theorem balance_correction. In the symmetric case the split already consists of opposite halves and no flips are needed. All subcollections inherit the same origin caps.

Every antisymmetric subcollection \(W\) of either chosen half, of size \(s\ge s_0\), generates \(G\): if contained in a proper subgroup, extend it to an index-three subgroup, whose cap \(0.35m<s_0\) contradicts containment. In all subsequent arguments \(W\) denotes one of these subcollections, including both actual halves and their deletions. We may choose a new split for a different admissible target size.

## 4. Strong triangle payment for every near-half

We claim for \(s_0\le s\le k-1\) that
\[
 |\Sigma(W)|\ge T(s)+1 .
\tag{4}
\]
If \(W\) is valid (every nonempty \(V\subset W\) has \(|\Sigma(V)|\le|\langle V\rangle|/2\)), BGGH Theorem 1.2 gives (4), since \(W\) generates, \(G\) is odd and \(2s^2+3s\le2M+5\). Otherwise choose an invalid \(V\subset W\) spanning \(H\ne0\). If \(H=G\), or \(W\)'s support projects fully modulo \(H\), the support exceeds \(M/2\), giving (4). In the remaining case let \(P\ge H\) be the proper lift of the projected period, \(N=|P|\), \(h=|H|\). The origin support \(B=\Sigma(W\cap H)\) has at least \((h+1)/2\) points. Writing \(Z\) for the aperiodic projected support modulo \(P\), the full \(P/H\) fibers of the projection of \(W\setminus H\) supply at least \(|B|\) distinct values for each quotient point. Hence
\[
 |\Sigma(W)|\ge (N/h)|B|\,|Z|\ge ((N+1)/2)|Z|.
\tag{5}
\]

First exclude \(N>X\). If \(q=M/N=3\), the balanced origin cap gives more than \(0.15m-2\) nonzero terms, more than \(q\). If \(q\ge9\), then \(9\le q\le X/\sqrt3\). From (1) and \(s\ge m/2-3/2\), the nonzero term count \(c\) satisfies \(c+1>m/2+1/2-(m+2)/\sqrt q\). The function
\[
 (1+2/m)/\sqrt q+q/m
\]
is convex as a function of \(\log q\) and attains its maximum on this interval at an endpoint. At \(q=9\) it is at most \((1+2/141400)/3+9/141400<1/2\). At \(q=X/\sqrt3\), use \(m\ge7X/5\), \(\sqrt{X/\sqrt3}>200\) to bound it by \((1+2/141400)/200+5/(7\sqrt3)<1/2\). Thus \(c+1>q\) and (2) is impossible. These two exclusions work for all \(s\ge s_0\), without an upper bound on \(s\).

If \(9\le N\le X\), choose any order-nine subgroup of \(P\), make the residual representatives injective modulo it at cost at most seven, and retain \(c'\ge s-a_P-7>0.9s\) nonzero projected terms, since \(s\ge0.7X-2\), \(a_P<2\sqrt X\). Their multiplicity modulo \(P\) is at most \(N/9\); (2),(5) give
\[
 |\Sigma(W)|\ge 9(c')^2/8>(9/8)(9/10)^2s^2>T(s)+1.
\]
Only the lift \(P=H=J\) of order three remains.

### The new projected antisymmetric-half obstruction

In this line case \(W\cap J\) is exactly one element \(x\), since \(V\) is nonempty and \(a_J\le1\). Therefore \(S\cap J=\{x\}\) and \(E_J=0\). Let \(U=\pi_J(W\setminus\{x\})\), a distinct nonzero set of \(c=s-1\) elements in \(G/J\). It generates \(G/J\) because \(W\) generates \(G\). It is antisymmetric: if two representatives \(u,v\) from \(W\setminus\{x\}\) have opposite projected values, then \(u+v\in J\). Equality to zero contradicts antisymmetry of \(W\). Equality to \(x\) or \(-x\) gives all three elements of \(J\) among the subset sums of \(\{u,v,x\}\) (take \(0,x,u+v,u+v+x\)), contradicting robust projection. No nonzero projected value is self-opposite in odd order.

Let \(q=M/3\), \(Z=\Sigma(U)\), \(z=|Z|\). The lifted period is \(J\), so \(Z\) is aperiodic and nonfull. The claim follows from (5) with \(|B|=2\) if \(2z\ge T(s)+1\). Suppose instead \(4z<(c+1)(c+2)+2\). By minimality \(z\ge F(c)\). Also \((c+1)^2=s^2\le M=3q\), and \(c\ge55\). The unbounded Lean theorem quotient_boundary_gap proves
\[
 c^2\le13\min(z,q-z),\qquad z-F(c-1)<c-13.
\tag{6}
\]
In particular every \(u\in U\) has \(\lambda_Z(u)\le z-F(c-1)<c-13\), since \(\Sigma(U\setminus\{u\})\subset Z\cap(Z-u)\). The projected deletion support is aperiodic by period persistence, so its lower bound \(F(c-1)\) is legitimate.

Apply Hamidoune–Plagne to \(A=\{0\}\cup U\cup(-U)\), size \(2c+1\le q/2\), in \(G/J\). We show its representation subgroup must be zero. A proper nonzero subgroup \(R\) of the quotient has order \(r\), and \(A\) occupies \(\ell\ge3\) of its cosets (symmetry, odd order and generation). Its lift has order \(3r\).
* If \(r=3\), the lift has order nine. After deleting at most seven original representatives \(U\) becomes injective modulo the lift, so \(c\le\ell+7\) and \(|A+R|-|A|\ge c-22>r-1\).
* If \(r\ge9\), the lift contains a subgroup of order 27. Removing at most 25 representatives makes them distinct modulo that subgroup, hence \(c\le\ell r/9+25\). For \(r\ge81\), \(|A+R|-|A|\ge7\ell r/9-51\ge7r/3-51>r-1\). For \(r=9,27\), the same inequality \(c\le\ell r/9+25\) gives \(\ell r\ge9(c-25)\), and deficiency at least \(7c-226>r-1\).

All contradict the strict representation deficiency \(<r\); the whole group is excluded by the required strict inequality \(|A+R|<q\). Thus \(A\) itself is AP or Vosper. If AP, its step generates \(G/J\) since \(A\) contains zero and generates; symmetry and odd proper interval length center it at zero in step coordinates. The set \(U\) chooses one sign of each of the first \(c\) positive multiples of the step. Flipping signs translates the subset-sum support, and the positive integers \(1,\ldots,c\) realize the entire interval \(0,\ldots,T(c)\). Therefore \(z=\min(q,T(c)+1)\). Fullness is excluded; otherwise \(2(T(c)+1)\ge T(c+1)+1\) for \(c\ge2\), contradiction.

If Vosper, use \(B=Z\) or its complement, whichever has size \(b=\min(z,q-z)\). Boundary is invariant under complementation. BGGH Lemma 4.2 and (6) supply \(u\in U\) with \(\lambda_Z(u)\ge c-c(c-3)/b\ge c-13\), contradicting (6). Thus \(2z\ge T(s)+1\) even at the order-three line, proving (4) in every case.

## 5. Endpoints: envelope obstruction and quotient-overlap repair

For \(s=k,k+1\) we need the weak bounds
\[
 |\Sigma(W)|\ge T(k)\quad(s=k),\qquad
 |\Sigma(W)|\ge T(k+1)-1\quad(s=k+1,\ M\ge k^2+k+1).
\tag{7}
\]
Here \(A=\{0\}\cup W\cup(-W)\), size \(2s+1\le M/2\), generates \(G\). For a hypothetical proper nonzero Hamidoune–Plagne representation subgroup \(P\), order \(N\), let \(\ell\ge3\) be the occupied coset count. At \(N=3\), the line bound gives \(s\le\ell+1\) and deficiency at least \(s-4>N-1\). At \(N\ge9\), using any order-nine subgroup yields \(s\le\ell N/9+7\), hence deficiency at least \(7\ell N/9-15>N-1\) for \(N\ge27\). At \(N=9\), \(\ell N\ge9(s-7)\) gives deficiency at least \(7s-64>N-1\). As above the whole group is impossible by strictness. Thus the representation is AP or Vosper in \(G\) itself. The AP case gives the full triangular interval and proves (7).

In the Vosper case let \(C=\Sigma(W)\). Its deletion support lies in \(C\cap(C-x)\), so \(|C|\ge|\Sigma(W\setminus\{x\})|+\lambda_C(x)\). At \(s=k\) suppose \(|C|<T(k)\). The deletion bound (4) implies \(|C|\ge T(k-1)+1\), and \(M-|C|\ge k^2-T(k)+1=T(k-1)+1\). For \(b=\min(|C|,M-|C|)\) we have \(2b\ge s(s-3)\). BGGH Lemma 4.2 (applied to \(C\) or its complement) gives \(\lambda_C(x)\ge s-1\) for some \(x\in W\). The deletion bound then gives \(T(k-1)+1+k-1=T(k)\), a contradiction. At \(s=k+1\) assume \(M\ge k^2+k+1\) and \(|C|<T(s)-1\). The already proved \(k\) bound gives \(|C|\ge T(s-1)\); the complement is at least \((s^2-3s+6)/2\). Again \(2b\ge s(s-3)\), and the boundary gives \(T(s-1)+s-1=T(s)-1\), contradiction. Every deletion here remains a subcollection of the same chosen half and has size at least \(s_0\). This proves (7).

The critical-pair repair needs only overlapping quotient supports, not full projections onto order-three kernels. For either chosen half \(W\) of size \(s\ge k-1>X-2\), consider a nonfull projected support modulo any proper nonzero \(H\), and lift the period to \(P\ge H\). The large-lift exclusion in section 4 rules out \(N>X\). For \(9\le N\le X\), distinct representatives modulo an order-nine subgroup give \(c'>X-2-2\sqrt X-7>0.9X\). Then \(N|Z|\ge9(c')^2/4>M\) by (2), contradiction. The only possible proper lift is \(P=H\) of order 3. At most one origin and one duplicate representative need be removed, giving
\[
 |\pi_H(\Sigma(W))|\ge F(s-2)\ge(s-1)^2/4>(X-3)^2/4>M/6+1.
\]
The strict final scalar comparison holds at \(X\ge100000\) and is kernel-checked. Thus for two chosen critical halves \(W,W'\), both of size at least \(k-1\), their quotient support sizes sum to at least \(|G/H|+2\) for every proper nonzero \(H\): for \(|H|\ge9\) both are full, and at \(|H|=3\) both exceed \(M/6+1\). In the full line case the same lower estimate holds trivially. Every quotient sum then has at least two ordered representations (pigeonhole on the two quotient sets and a translate of the negative set). Kemperman's distinguished unique quotient representation is impossible with a proper nonzero representation subgroup. A critical aperiodic pair \(C=\Sigma(W),C'=\Sigma(W')\) must therefore be elementary in the whole group. Its sizes exclude singleton and its aperiodic nonfull sum excludes the full-coset case. The punctured case requires \(|C|+|C'|=M\); the remaining case has both arithmetic progressions of common step, generating the group since their supports contain zero and each half generates.

In every critical application below some half has size \(s=k\), support \(T(k)\), or size \(s=k+1\), support \(T(s)-1\) with \(M\ge k^2+k+1\). For every \(x\) in that half the deletion bounds imply \(\lambda_C(x)\le s-1\). A cyclic interval of length \(l\) in common-step coordinates has boundary at shift \(j\) exactly
\[
 \min(j,M-j,l,M-l).
\]
This follows by counting the two overlapping lifted intervals. Here both \(l\) and \(M-l\) are at least \(s\). Thus all \(s\) terms would have to belong to the \(s-1\) nonzero opposite classes whose least absolute residue is at most \(s-1\), contradicting antisymmetry. Therefore the AP alternative is impossible.

## 6. Completion and exponent corollary

The possible cardinalities satisfy \(m\le2k+1\). Choose the antisymmetric splits of section 3.
* For \(m\le2k-2\), both balanced halves have sizes at most \(k-1\) and at least \(s_0\). Their strong triangular bounds and aperiodic Kneser give \(F(m)\), contradicting failure.
* For \(m=2k-1\), the support-size sum is at least \(T(k-1)+1+T(k)=k^2+1=F(m)\). If greater than \(M\), their sumset is full. Otherwise failure and Kneser force exact equality and criticality. The repair forces \(M=k^2+1\).
* For \(m=2k\), weak balanced bounds give size sum at least \(k^2+k\). This number is even while \(M\) is odd; fullness is impossible, so \(M\ge k^2+k+1\). If \(S=-S\), choose opposite halves. The full support is symmetric containing zero, thus has odd cardinality, and failure forces at most \(F(m)-2=k^2+k-1\). The weak bounds are exact and the pair critical with size sum \(k^2+k\ne M\), impossible by AP repair. If \(S\ne-S\), choose the imbalanced split \(k-1,k+1\), with simultaneous origin caps as proved. Its strong/weak size sum is at least \(T(k-1)+1+T(k+1)-1=k^2+k+1=F(m)\). Failure forces equality and criticality, hence \(M=k^2+k+1\).
* For \(m=2k+1\), \(m<2X\) gives \(M\ge k^2+k+1\), so (7) applies to \(k+1\). The balanced weak size sum is at least \(k^2+2k\); since \(M<(k+1)^2\), fullness is avoided only at \(M=k(k+2)\).

No endpoint is a power of three of order \(M\ge10^{10}\). The first is never divisible by 3 (check \(k\bmod3\)); the second is never divisible by 9 (if \(k\equiv1\bmod3\), its value is 3 modulo 9, otherwise not divisible by 3). The last, with odd \(M\), is a product of two coprime integers \(k,k+2>1\), so not a prime power. The first two modular statements are unbounded Lean theorems, not applications of a difficult exponential Diophantine conjecture. This contradiction proves (A).

Write \(G=\bigoplus_i C_{3^{b_i}}\), \(D=\sum_i b_i\), \(b=\max_i b_i\), \(e=3^b\), \(X=3^{D/2}\). Convexity of \(3^t\) gives \(3^t-1\le(t/u)(3^u-1)\) for \(0\le t\le u\). If \(b\le D/3\), apply this at \(u=D/3\) and sum to obtain \(\mathsf D(G)\le3X^{2/3}-2\le X/4\) for \(X\ge100000\). If \(b>D/3\), apply it at \(u=b\) to obtain \(\mathsf D(G)\le1+(D/b)(e-1)<3e-2\). Thus \(e\le X/12\) implies \(\mathsf D(G)\le X/4\) in both cases, contradicting (A) at large order. This proves (B) and the fixed-exponent cutoff. QED.

## 7. Exact evidence and residual research

[PrimaryThree113.lean](../sims/PrimaryThree113.lean), exact Git blob 468f16c10863adeb8814d05c88f5d2c4936f0344, checked locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Twelve printed declarations: four axiom-free (two finite cap tables, rational constants, exponential concentration constant), eight using only the ordinary standard axioms as needed. They include the unbounded literal threshold, uniform lift payment, all fifteen order-nine/order-27 origin cases with arbitrary input instantiations, the key quantitative projected-boundary gap for arbitrary naturals, unbounded modular exclusions and split-correction arithmetic. No native_decide, external numerical oracle, floating arithmetic, or custom axiom. The group-theoretic proof and inherited saturation/classical theorems remain analytic, not end-to-end Lean-formalized. The original source's arXiv text was checked, but page-image retrieval was unavailable.

The remaining primary-three minimum-counterexample search is now confined to \(M<10^{10}\) or very large Davenport constant / exponent relative to \(\sqrt M\). In particular, arbitrary exponent is handled in the large-order low-Davenport region without a Fourier character-order sieve. The missing-fiber argument is not new (A4), but combining it with a small deletion reserve bootstraps the tiny duplicate caps uniformly, and the projected antisymmetry argument pays the exact prime-three triangle obstruction. Future work: replace the Davenport bound by an unconditional line-excess estimate, or directly handle the high-exponent near-cyclic region (where the remaining groups have a large cyclic factor), and reduce the explicit finite-order frontier using more economical constants. The unrestricted original BGGH conjecture remains open. No original-solution count increment.
