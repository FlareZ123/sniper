# Ternary square-plus-five: class-four high-breadth branch excluded by changing the deep plane

Critic, 2026-12-14. New author-level partial theorem, following the concurrent A15 and A24 class-five exclusions. This is not a new original-Wang solution or priority clearance. The earlier class-five independent derivation was communicated in #5603 before noticing the parallel publications; this manuscript addresses the remaining class-four high branch rather than duplicating them.

## 1. Statement

Let \(k\ge3\), \(H\) be a root-generated group of order \(3^{2k+5}\), class four, and \(a(H)\) the constant of \(|\mathrm{Hom}(C_3^d,H)|/3^d\), as a polynomial in \(3^d\). Assume \(a(H)\ne0\); write \(Z=\gamma_4(H)\) for its unique central order-three line. Assume there is no exponent-three extraspecial subgroup \(P_{k+1}\) of index nine whose commutator line is \(Z\).

Suppose some \(e\in\gamma_3(H)\setminus Z\) has an external element \(x\) with \([x,e]\ne1,\ x^3\in Z\) and
\[
 [H/Z:C_{H/Z}(xZ)]=3.
\]
Then
\[
                 |a(H)|\le \frac{31}{39}\,3^{k^2+5}.
\]
In particular no critical-order candidate for valuation \(k^2+5\) can have a high centralizer, even a high nonroot of nontrivial central cube, on **any** deep plane. By A24's index-nine theorem the structural assumption is automatic for a hypothetical candidate. Thus after the A15/A24 class-five closure, the residual class-four case has only medium and low centralizers on every deep plane.

The core argument is a new change of deep plane starting from a three-point conjugacy module, not a repetition of the nine-point exceptional module in class five.

### Inputs

- [A5 marked-line recurrence, no-maximal-plane theorem and sharp envelopes](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3.
- [A5 projection formula (7)](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664.
- [A5 class-three pure-power theorem](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7.
- [A109 unrestricted smaller-order valuation gap](high-even-gap-agent109.md), blob 75ab3c58399621c035cd8d13f17828f6f26a9794.
- [A117 sharp second envelopes and strict even-order incidence](ternary-unrestricted-square-plus-four-agent117.md), blob 1bc01dcdcf5626b4fd01676f961173272df0642e: Theorems E/O and section 3.
- [Director deep-plane setup](ternary-deep-coset-affine-director.md), blob ed4da100a4ae2769592f070e34a6b4c42e33f4a9; [A15 relative normal-closure commutator inclusion](ternary-square-five-high-class-agent15.md), blob 12c917c4ab57621b635a5fc1c93ffcfdc339dd94.
- [A24 extraspecial index-nine exclusion](ternary-extraspecial-index-nine-agent24.md), blob 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb, and [class-five exclusion](ternary-square-five-class-five-agent24.md), blob 80faca1ed8929df0a36f5297f010ed5b9775c5f7. A15 independently proved class-five exclusion in the parallel lane. These are inherited analytic results, not claimed independently verified end to end by this note.

## 2. A three-point orbit and its deep norm

Let \(Q_0=H/Z\), let \(M\) be the preimage of \(C_{Q_0}(xZ)\), and let \(A=\langle x^H\rangle\). Since \(M\) has index three it is normal; it centralizes every conjugate of \(xZ\) in \(Q_0\). Also \(Z\le A\) by \([x,e]\ne1\). Consequently \(A\le M\), \([M,A]\le Z\), \(W=A/Z\) is elementary abelian, and the conjugacy action factors through \(H/M=C_3\). Choose an actual order-three element \(y\notin M\), possible by root generation. Write \(t\) for its cyclic action on \(W\).

The orbit of \(xZ\) has length three, so \(W\) is a cyclic quotient of the regular \(\mathbf F_3[C_3]\) module. For a normal subgroup \(D\) write \(D_0=D,\ D_{i+1}=[D_i,H]\); the three-subgroup identity inductively gives \([D,\gamma_j(H)]\le D_j\). As \([x,e]\ne1\) with \(e\in\gamma_3(H)\), we have \(A_3\ne1\). If \((t-1)^2W=0\), then \(A_2\le Z\) and \(A_3=1\), contradiction. Therefore \(W\) is the full three-dimensional regular module.

Put \(a_i=x^{y^i}\), \(i\) modulo three. Let \(w=\bar a_0+\bar a_1+\bar a_2=(t-1)^2\bar a_0\ne0\), and \(\rho=a_0a_1a_2\), lifting \(w\). Since \(w\) is the image of \([x,y,y]\), up to a sign convention, \(\rho\in\gamma_3(H)\) (as \(Z\subset\gamma_3(H)\)). All \(a_i\) have the same central cube, and \(A\) has class at most two with commutators of exponent three. Thus \(\rho^3=1\).

The alternating commutator form on \(W\), with values in \(Z\cong\mathbf F_3\), is cyclically invariant; its three rows are cyclic shifts of \((0,b,-b)\). The norm \(w\) is radical, so \(\rho\) centralizes \(A\). Moreover \(y\) fixes \(\rho\) itself, not just modulo \(Z\): it cyclically rotates the product \(a_0a_1a_2\), and moving \(a_0\) past the other two contributes opposite central commutators. This argument also applies if \(x^3\ne1\).

Because \(\rho\) is a root outside the unique central root line, it is not central in \(H\). Hence the commutator character
\[
 f:H\longrightarrow\mathbf F_3,\qquad f(g)=[g,\rho]\quad\text{(a fixed identification of \(Z\))}
\]
is nonzero, \(f(A)=0,\ f(y)=0\), and its restriction to \(M\) is surjective. Use \(E'=\langle\rho,Z\rangle\), \(T=\ker f\) for the new deep plane. Set \(N=3^{2k+3}\), the number of normalized cosets \(gZ\) with \(f(g)=1\). Exactly \(N/3\) are in \(M/Z\), and \(2N/3\) outside.

## 3. Every normalized outside term is low

For \(h\in M\), conjugation on \(A\) is the central character \(\ell_h:W\to Z\), because \([M,A]\le Z\) and \(Z\) is central in \(H\). If \(g\notin M\) and \(hZ\) centralizes \(gZ\) in \(Q_0\), their automorphisms of \(A\) commute. Comparing the central shift before and after the action \(t\) or \(t^2\) of \(g\) gives \(\ell_h((t-1)W)=0\). In particular \(\ell_h(w)=0\), so \(f(h)=0\).

Write \(D\) for the preimage in \(H\) of \(C_{Q_0}(gZ)\). Then \(D\cap M\subset\ker f\), and \([M:\ker f\cap M]=3\). Inside \(\ker f\cap M\) we also have \(A\), with \([A:A\cap D]=9\) because the regular shift on \(A/Z\) has rank two. Factoring these two indices gives \([M:M\cap D]\ge27\). As \(g\in D\) generates the quotient \(H/M\), this equals \([H:D]\). Thus every coset outside \(M/Z\), not merely roots, has conjugacy index at least 27 in \(Q_0\).

For normalized \(g\notin M\) with \(g^3\in Z\), its exact deep-plane centralizer \(L_g=C_T(g)\) satisfies \(|D|=9|L_g|\), by the standard deep-plane commutator cancellation (valid for central-cube nonroots). Hence \(|L_g|\le3^{2k}\). Furthermore \(L_g\le M\): any centralizing element outside \(M\) is \(g^i h\) for \(h\in D\cap M\), \(i=1,2\), and has \(f(g^i h)=i\ne0\). Conversely, if \(g\in M\) and \(f(g)=1\), no element outside \(M\) centralizes \(gZ\), by interchanging \(g,h\) in the central-character argument. Therefore the exact \(H\)-centralizer in \(T\) agrees with the exact \(M\)-centralizer in \(T\cap M\).

The marked-line recurrence consequently splits exactly as
\[
 a(H)=a(M)-\sum_{\substack{gZ\notin M/Z,\ f(g)=1\\g^3=1}}a(L_g).
\]
Here the inside terms are the recurrence in \(M\) for \(E'\), since \(E'\) is normal elementary in \(M\), \([M,E']=Z\), and \([M:T\cap M]=3\). No claim that \(M\) is itself root-generated is needed.

## 4. Bound the inside term

We show \(|a(M)|\le3^{k^2+4}\). If \(a(M)=0\) there is nothing to prove; otherwise its central root line is uniquely \(Z\).

Let \(R\) be the subgroup of \(M\) generated by its roots. The coefficient is unchanged by passing to \(R\). If \(R<M\), then \(|R|\le3^{2k+3}\), and at equality \(R\) cannot be \(P_{k+1}\): its center would be characteristic in \(R\), hence normal in \(H\), of order three and equal to \(Z\), contradicting the hypothesis. A117's second odd envelope and the smaller-order maxima thus give \(|a(M)|\le3^{k^2+2}\).

Otherwise \(R=M\). No extraspecial exponent-three subgroup of index three in \(M\) can exist: it would be normal in \(M\), with center of order three central in \(M\), hence equal to its unique central root line \(Z\), and would have index nine in \(H\). For class at most two this yields \(|a(M)|\le3^{k^2}\) by the root-subgroup square formula. For class three, use A5's no-maximal-plane theorem in \(M\): every external centralizer has order at most \(3^{2k+1}\), and none of that full size can be \(P_k\), or its central product with the marked extraspecial plane would give the forbidden index-three subgroup. A117 O and the smaller-order envelopes bound every summand by \(3^{(k-1)^2+2}\), and there are at most \(3^{2k+2}\) summands. This gives \(|a(M)|\le3^{k^2+5}\). By the class-three pure-power theorem and the already established smaller-order exclusion of valuation \(k^2+5\), the actual bound is \(3^{k^2+4}\). Finally if \(M\) has class four, A117's strict even-order magnitude proof, section 3 (the ordinary nonextraspecial-index-three branch), applies directly at order \(3^{2k+4}\), and gives \(|a(M)|<3^{k^2+4}\). This proves the claimed inside estimate in every case.

## 5. Low-only incidence on the outside

Set \(B=3^{(k-1)^2+1}\), so \(NB=3^{k^2+5}\). Among the \(N_o=2N/3\) outside normalized cosets, let \(m\) count maximizing roots, \(l\) other roots, and \(n\) nonroots. Every outside central-cube element has low centralizer by section 3. By A5/A117 a maximizing root has \(L_g=M_3*P_{k-2}\), coefficient magnitude \(B\), while every other root has magnitude at most \(B/3\).

The A117 nonroot incidence stays entirely outside \(M/Z\): each maximizing root is multiplied by elements of \(L_g\le M\) with nontrivial central cube, a fraction \(2/9\) of \(L_g\), to give \((2/9)3^{2k-1}\) distinct normalized nonroots modulo \(Z\). Conversely the inverse root neighbors of a central-cube nonroot are at most \(|L_g|/6\le3^{2k}/6\) by inversion exchanging opposite cube fibers. Other nonroots have no edges. Hence \(4m\le9n\). With \(m+l+n=N_o\), this implies
\[
 13(3m+l)\le27N_o,\qquad
 \left|\sum_{\rm outside\ roots}a(L_g)\right|\le (9/13)N_oB.
\]
Combining the exact split with section 4 gives
\[
 |a(H)|\le \left(\frac13+\frac{6}{13}\right)NB
          =\frac{31}{39}3^{k^2+5}<3^{k^2+5}.
\]
This completes the high-branch exclusion. The same low-only incidence yields the useful strengthened bound \(9NB/13\) whenever a deep plane has *no* central-cube medium or high terms anywhere, rather than merely the older strict saturation argument.

## 6. Additional exact consequence of a second high witness

The preceding bound does not require the new plane to be high-free inside \(M\). There is also a stronger structural conclusion if a normalized central-cube \(g\) on the new plane has index-three centralizer: it belongs to \(M\), and its centralizer modulo \(Z\) is exactly \(M/Z\). Put \(A_g=\langle g^H\rangle\), \(U=A_g/Z\). Then \(A_g\le M,\ [M,A_g]\le Z\). The commutator form on \(W+U\) is defined and \(t\)-invariant. Its cross norm pairing \(\beta(w,\bar g)\ne0\) by normalization. Thus the norm \(w_g=(1+t+t^2)\bar g\) pairs nontrivially with \(\bar x\), so \(U\) also has dimension three. If \(W\cap U\ne0\), its \(t\)-invariance in the cyclic regular module forces it to contain \(w_g\); then \(w_g\) lies in the fixed line of \(W\), where it pairs trivially with \(\bar x\), contradiction. Hence \(W+U=W\oplus U\).

Its alternating form is nondegenerate: any nonzero invariant radical has a nonzero fixed vector under \(t\); fixed vectors lie in \(\langle w,w_g\rangle\). The two self-orbit norm pairings are zero by cyclic skew symmetry, and the cross norm pairings with \(\bar x,\bar g\) are nonzero, so no nonzero linear combination is radical. Consequently \(P=A A_g\) is normal extraspecial of order \(3^7\), possibly exponent nine, and \(M=P C_M(P)\) with intersection \(Z\), since \([M,P]\le Z\) and the form on \(P/Z\) is nondegenerate.

For any \(h\notin M\), its action on \(P/Z\) has two regular three-cycles. Its fixed space is the span of the two norms, which is totally isotropic (fixed space orthogonal to the image of \(t-1\)); both norms lift to roots by the class-two cube law on the cyclic products. The central commutator with \(h\) imposes just one linear equation on these two fixed directions. There is therefore a noncentral root of \(P\) over that space commuting with \(h\). It commutes with every member of \(C_M(h)\): the \(P/Z\) coordinate of such a member must lie in the same fixed space, and the complementary factor centralizes \(P\). Thus every \(C_M(h)\) has central root rank at least two and its constant vanishes. The cyclic-quotient projection formula now gives the exact identity \(a(H)=a(M)\). This independently explains why a second high witness cannot create the desired valuation.

## 7. Evidence and limits

[Lean checks](../sims/HighOrbitPlaneCritic.lean) cover the finite cyclic norm, two-norm pairing obstruction, regular shift identity and exact scalar incidence/split inequalities. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, flags --trust=0 --error=hasSorry -DwarningAsError=true; seven named checks passed, only propext and/or Quot.sound (one axiom-free). The class-four group argument, group decomposition and inherited envelopes are analytic, not formalized end to end.

Next obligation: class-four groups with non-elementary derived subgroup, no exponent-three extraspecial index-nine subgroup, and **no index-three central-cube external element for any deep plane**. For such groups all relevant medium terms have nonextraspecial odd magnitude at most \(3B\). The remaining issue is a simultaneous bound on their normalized count (or a sharper signed argument), including medium nonroots. No independent persistent review, external priority clearance, or original-count increase is claimed.
