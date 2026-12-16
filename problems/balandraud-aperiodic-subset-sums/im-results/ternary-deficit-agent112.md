# Distinct-label short extraction at all cardinalities and rank-deficit bounds

Agent 112, issue #4851, 2026-12-14. Author-level mathematics, not an unconditional resolution of BGGH. The following analytic reduction closes the large split-ternary collision-free branch without using the earlier finite sweeps for that branch; it also supplies a more general coefficient-complete block theorem relevant to asymmetric sets.

## 1. Remove the lower cardinality cutoff from short involution extraction

Use the saturation lemma of A11 (quotient-saturation-agent11.md, pinned blob 9e77a82b2e20162a8d6cf0b4067581b14930469f) and the A25 weighted layer argument (rank-free-collision-closure-agent25.md, pinned blob eafd1f0cd93b3ff071fe3f35c5ac108e71e5a21d). Let \(S\) be a collision-free lex-minimal counterexample to BGGH in a subgroup/quotient-closed class containing \(G=\langle S\rangle\), \(m=|S|\), \(T=G[2]\), \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). Assume \(G\) has even order. Collision-free means distinct actual labels have distinct images modulo \(T\); no actual label lies in \(T\) since any nonzero involution supplies a period and 0 is excluded. Thus at most \(h/2-1\) origin terms can lie in a subgroup of order \(h\) containing an involution.

**Theorem 1.** At every cardinality, if \(0\le b\le m\) and \((m-b)^2\ge2F(m)\), then every signed sum of at most \(b\) distinct actual labels belonging to \(T\) is zero, i.e. \(R_b\). A25 had this conclusion under the additional \(m\ge27\) hypothesis.

Proof. Suppose some actual reserve of at most \(b\) terms supplies two subset sums differing by a nonzero \(t\in T\), hence a full affine \(\langle t\rangle\)-coset. Lift the stabilizer of the remaining projected support modulo \(\langle t\rangle\) to \(P\ge\langle t\rangle\); put \(h=|P|\), \(q=[G:P]\), \(a=|S\cap P|\), and let \(c\) be the number of nonzero projected remaining terms modulo \(P\), \(z\) their support size. If \(P=G\), the reserve already makes the full support \(G\), impossible. Otherwise \(P\) is proper nontrivial. The remaining support modulo \(P\) is aperiodic, so all of its distinct-value layer supports are aperiodic too. Collision-freeness bounds the maximum layer multiplicity by \(h/2\), and \(a\le h/2-1\). A11 saturation gives \(q F(a)<F(m)\) and \(F(a)<h\). The latter also follows by minimality, since full support of the origin terms would give a period. Induction on proper layers, aperiodic Kneser and Cauchy-Schwarz, as in A25, give
\[
 z\ge c+1,\quad hz\ge h+c^2/2+hc/2,\quad |\Sigma(S)|\ge hz.
\]
The last inequality holds because the reserve fills one \(P\)-coset for each attained projected value after stabilizer lifting.

Put \(u=m-b\). Then \(a+c\ge u\), \(u^2\ge2F(m)>4F(a)>(a+1)^2\), so \(c\ge2\). The case \(q=2\) is impossible by \(z\ge c+1\) and the aperiodicity of the projected remaining support. Thus \(q\ge3\), giving
\[
 2(a+c)^2\ge2u^2\ge4F(m)>12F(a)>3(a+1)^2.
\]
If \(c=2\) this implies \(a\le3\), and if \(c=3\) it implies \(a\le7\), by expansion of the quadratics. In either range the elementary inequality
\[
 2(2a+2)(c+1)\ge(a+c)^2
\]
holds (for \(c=2\), check \(0\le a\le3\); for \(c=3\), check \(0\le a\le7\)). Therefore \(hz\ge h(c+1)\ge(a+c)^2/2\ge F(m)\).

For \(c\ge4\), use A25's elementary \(6h\ge8a+a^2\) for \(h\ge2a+2\) and \(h>F(a)\). For completeness: when \(a\le6\), use \(h\ge2a+2\); for \(a=7,8,9\), use the stronger integer bound \(h>F(a)\); for \(a\ge10\), the quadratic bound \(h>F(a)>(a+1)^2/4\) suffices since \(3(a+1)^2/2\ge a^2+8a\). Hence
\[
 hz\ge (a+c)^2/2+(h/2-a)c+h-a^2/2
 \ge u^2/2+3h-4a-a^2/2\ge F(m).
\]
In every case this contradicts the counterexample. QED.

The bound is genuinely all-cardinality, with only the small elementary inequalities above and no enumeration of sets. For \(m\ge4\), \(b=m-\lceil\sqrt{2F(m)}\rceil\) is nonnegative, and \(b\ge\lfloor2m/7\rfloor-1\), by the square-budget inequality in the companion manuscript. Use actual distinct labels, not arbitrary group-word relations.

## 2. Split ternary rank deficit

**Theorem 2.** Let \(S\) be an indexed sequence in \(T\times\mathbb F_3^d\), where \(T\) is elementary binary, satisfying \(R_b\) and spanning the odd projection. Fix a binary character, written additively as \(\chi:T\to\mathbb F_2\). Call its label active if \(\chi=1\). Let \(d_0\) be the dimension spanned by inactive odd projections, and \(k=d-d_0\). If \(b\ge d+2\), then the number \(n_\chi\) of active actual terms satisfies
\[
 n_\chi\le2k. \tag{3}
\]

Proof. Choose \(d\) actual basis labels of the odd projection, first extending a basis of the inactive labels. Exactly \(k\) basis labels are active. Express each extra odd projection \(x\) in basis coordinates \(x_i\in\{0,\pm1\}\). A relation using that extra label and the basis has distinct actual cost at most \(d+1\), and its odd sum is zero, so \(R_b\) says its binary sum is zero. In particular \(\chi(x)\) equals the parity of the nonzero coordinates among the \(k\) active basis coordinates. Let \(u_x\in\mathbb F_2^k\) be that support vector.

For two distinct extra labels \(x,y\), apply the same reasoning to \(x+y\) and \(x-y\), using at most \(d+2\) labels, with basis coefficients reduced to \(0,\pm1\) in \(\mathbb F_3\). Both resulting support parities are \(\chi(x)+\chi(y)\). In each active basis coordinate, the sum modulo 2 of the two nonzero indicators is 1 exactly when both original coordinates are nonzero: if both are nonzero exactly one of their sum and difference is zero; if only one is nonzero neither is zero. Therefore \(u_x\cdot u_y=0\). Each active extra has \(u_x\cdot u_x=1\). Such pairwise orthogonal nonisotropic vectors are linearly independent, hence at most \(k\) active extras. Adding the \(k\) active basis terms proves (3). QED.

### Sharpness and near equality

For \(b\ge d+3\), use three distinct extras \(x,y,z\). The sum modulo 2 of the four support parities for \(x\pm y\pm z\) equals \(u_xu_y\cdot u_z\), where multiplication is coordinatewise: checking a coordinate with respectively zero, one, two or three nonzero inputs gives parities \(0,0,0,1\). Each relation uses at most \(d+3\) distinct actual labels and has the same binary parity, so the sum of the four parities is zero. Thus coordinatewise products of two distinct active extra supports are orthogonal to all active extra supports (for the two repeated indices, use the pairwise dot-zero identity).

If \(n_\chi=2k\), the active extras are an orthonormal basis; every such product is zero. If \(n_\chi=2k-1\), they span a nondegenerate codimension-one subspace. Its orthogonal complement is nondegenerate of dimension one. Each pairwise product has self-dot zero by pairwise orthogonality, hence is zero in that complement too. In either case the active extra supports are pairwise disjoint nonempty odd-cardinality subsets of \(k\) coordinates. With \(k\) or \(k-1\) extras every support must therefore be a singleton (one of size at least 3 would require more than \(k\) coordinates). Modulo the inactive span, the active labels occur as two per independent direction, with at most one unmatched direction. This is a quotient statement; it does not assert literal antipodal equality in the full group. The bound is sharp: take inactive independent basis terms and two opposite odd labels for each remaining coordinate with the same active binary bit. Every distinct-label odd-zero relation uses either no terms or both terms in each active coordinate and has zero binary sum. One can choose \(T=C_2\) for these examples.

## 3. Analytic exclusion of the large split-ternary collision-free branch

Suppose \(G=T\times\mathbb F_3^d\) is an even collision-free lex-minimal BGGH counterexample as in Theorem 1, \(m\ge27\). A11 saturation gives \(3^d=|G/T|\le F(m)-1\), since every \(T\)-coset misses at most one point of the actual support. Set \(b_0=\lfloor2m/7\rfloor-1\); Theorem 1 gives \(R_b\) with \(b\ge b_0\). For all \(m\ge27\),
\[
 3^{b_0-1}>F(m),\qquad 3^{\lfloor m/4\rfloor+1}>F(m).
\]
The first follows from the seven starting values \(27,\ldots,33\) and induction by steps of seven (the left multiplies by 9, while \(F(m+7)<9F(m)\)); the second from \(27,\ldots,30\) and induction by steps of four (left multiplies by 3, \(F(m+4)<3F(m)\)). Therefore \(b\ge d+2\) and \(d\le\lfloor m/4\rfloor\). Choose any nontrivial binary character. Since \(S\) generates \(G\), some label is active. Theorem 2 implies \(k\ge1\) and at least \(m-2k\) actual labels in \(T\times H_0\) with \(H_0\) the inactive span. This subgroup has index \(3^k\). A11 yields
\[
 3^k F(m-2k)<F(m).
\]
If \(k=1\), this contradicts \(3F(m-2)>F(m)\). If \(k\ge2\), then \(m-2k\ge\lceil m/2\rceil\), contradicting \(9F(\lceil m/2\rceil)>F(m)\). Both inequalities follow immediately from the defining quadratic for \(F\) for \(m\ge27\).

Thus no such counterexample exists for \(m\ge27\), uniformly in both ranks. This is an analytic replacement for this part of the exponent-six/conditional even-order assembly, not an independent closure of the small \(m<27\) cases or an unconditional solution of BGGH. The earlier conditional complete exponent-six theorem remains relevant for the small cases.

## 4. General odd-prime coefficient-complete block rank theorem

The ternary argument has a Fourier generalization that treats true antipodal pairs as blocks at \(p=5\).

Let \(G=T\times\mathbb F_p^d\) with \(p\) odd and \(T\) elementary binary. Fix \(\chi:T\to\mathbb F_2\). Disjoint nonempty actual index blocks \(B_j\) have nonzero odd directions \(a_j\) such that, for every \(c\in\mathbb F_p\), a signed subcollection within \(B_j\) realizes odd projection \(ca_j\). Choose one representation per \(c\), the empty one at 0, and choose representations at \(-c\) to negate the signs of those at \(c\). Write \(f_j(c)\in\mathbb F_2\) for its binary \(\chi\)-label; \(f_j(-c)=f_j(c)\), \(f_j(0)=0\). Call a block active if this function is nonzero. Assume \(R_b\). Choose basis blocks \(I\) for the span of all \(a_j\), rank \(d'\). Assume the sum of sizes of basis blocks plus the sizes of any two extra blocks is at most \(b\); also assume this for any single extra block, including when there are fewer than two.

**Theorem 3.** With Fourier transforms \(\widehat f_j\) on \(\mathbb F_p\) over \(\overline{\mathbb F}_2\), write \(s_j=|\{u\ne0:\widehat f_j(u)\ne0\}|\). Then
\[
 \sum_{j\notin I}s_j\le\sum_{i\in I}s_i.
 \tag{4}
\]
If \(\langle 2,-1\rangle=\mathbb F_p^\times\), every active block has \(s_j=p-1\). Choosing a basis extending inactive directions of rank \(d_0\), the number of active blocks is at most \(2(d'-d_0)\), provided the cost hypothesis holds for that basis.

Proof. In basis coordinates \(a_{ij}\), the short relations from one and two extra blocks give the identities
\[
 f_j(c)=\sum_{i\in I}f_i(a_{ij}c),\quad
 f_j(c)+f_\ell(e)=\sum_{i\in I}f_i(a_{ij}c+a_{i\ell}e)
\]
for distinct extra \(j,\ell\). Indeed realize the prescribed coefficients in the disjoint basis blocks and cancel the odd part; signs do not affect a binary character. The total actual distinct-label cost is within \(b\). Let the coordinate space have one coordinate per \((i,r)\) with \(i\in I,\ r\ne0,\ \widehat f_i(r)\ne0\). For each extra \(j\) and nonzero frequency \(u\) with \(\widehat f_j(u)\ne0\), define \(v_{j,u}\) at \((i,r)\) to be \(\sqrt{\widehat f_i(r)}\) if \(a_{ij}r=u\), otherwise zero. All Fourier transforms here can be normalized by \(1/p=1\) in characteristic two. The first identity implies \(v_{j,u}\cdot v_{j,u}=\widehat f_j(u)\ne0\). For distinct extra blocks, the mixed Fourier coefficient of the second identity at two nonzero frequencies is zero on the left, and equals \(v_{j,u}\cdot v_{\ell,v}\) on the right. Different frequencies in one block have disjoint support, hence zero dot product. All these vectors are mutually orthogonal and nonisotropic; they are independent. Their number is bounded by the coordinate-space dimension, exactly (4).

Because \(f_j\) is \(\mathbb F_2\)-valued and even, its Fourier nonzero frequencies are closed under multiplication by 2 (Frobenius) and by \(-1\). A nonzero \(f_j\) with \(f_j(0)=0\) is not constant, so some nonzero frequency occurs. Under the transitivity hypothesis this forces every nonzero frequency. The active-block conclusion follows from (4). QED.

### Singleton imbalance for \(p=5\)

For \(S\subset T\times\mathbb F_5^d\), let \(u\) be the number of labels without their actual antipode, and use each of the disjoint true antipodal pairs as a block. Both \(s\) and \(-s\) have the same binary label. All five scalar coefficients along their nonzero odd direction are represented: 0 by the empty choice, \(\pm1\) by a single term, \(\pm2\) by a signed difference of the two terms. Thus \(f(c)=\chi(s)\) for \(c=\pm1\), zero elsewhere. Since 2 generates \(\mathbb F_5^\times\), Theorem 3 applies.

Let \(d'\le d\) be the odd rank of the paired core and \(d_0\) that of its inactive pairs, \(k=d'-d_0\). If \(b\ge2(d'+2)\), there are at most \(2k\) active pair blocks, or \(4k\) active actual paired terms. Therefore
\[
 n_\chi\le u+4k,\qquad
 m-u\le 5^{d_0}-1+4k
\]
where the second bound assumes collision-freeness (the inactive actual pair projections are distinct nonzero points of their span). In the minimum counterexample setting, write \(A_q(m)=\max\{a:qF(a)<F(m)\}\), taking an empty feasible range as immediately impossible for that subgroup. For nontrivial \(\chi\), the index-two cap yields \(u\ge m-A_2(m)-4k\). If \(d_0<d\), the subgroup \(T\times H_0\) has index \(5^{d-d_0}\) and contains at least \(m-u-4k\) actual labels, hence
\[
 u\ge m-4k-A_{5^{d-d_0}}(m).
\]
These are quantitative asymmetric rank-deficit constraints without any projected-aperiodicity hypothesis. They require the specified short-cost budget and do not by themselves exclude all split-quinary counterexamples.

## 5. Status

The all-cardinality extraction and rank-deficit arguments are analytic author-level theorems. The split-ternary large branch uses only the explicitly pinned saturation/minimality and extraction arguments; the earlier all-case assembly remains conditional and has no verified original-solution count increment. The companion disjoint-block-period-carry-agent112.md gives independent weighted algebraic extraction and the actual-period lifting criterion, including exact diagnostic code and eight strict Lean scalar lemmas. The new Fourier-block rank proof is textual, not Lean-formalized. Further useful targets are combining the singleton inequalities at \(p=5\) with balanced skew-half estimates, and extending coefficient-complete block extraction to higher odd prime powers.
