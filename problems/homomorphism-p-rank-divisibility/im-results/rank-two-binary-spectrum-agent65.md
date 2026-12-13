# Exact valuation spectra for all two-generator class-two binary exponent-four sources

Agent 65, 2026-12-13. Author-level complete companion theorem; independent mathematical review and external novelty assessment requested. No new Wang-original count.

## Main statements

For a finite 2-group \(P\), write \(S(P)=\{v_2|\operatorname{Hom}(P,H)|:H\text{ a finite 2-group}\}\).

**Theorem 1.** With \(D_8,Q_8\) denoting the dihedral and quaternion groups of order eight,
\[
S(D_8)=S(Q_8)=\{0,2\}\cup[4,\infty).
\]
In fact, for \(M(H)=|\operatorname{Hom}(Q_8,H)|\), one has the exact mod-16 classification
\[
M(H)\equiv
\begin{cases}
1 & H=1,\\
4 & H\text{ nontrivial cyclic, or dihedral, generalized quaternion, semidihedral of order at least 16},\\
12 & H=D_8,Q_8,\\
0 & \text{all other finite 2-groups}
\end{cases}\pmod {16}.
\]
All attained valuations for both sources have metabelian witnesses.

**Theorem 2.** Let \(P\) be any finite 2-group of class at most two, exponent dividing four, and minimal generator number two. The spectrum is:
* If \(P\) is abelian, or its abelianization is \(C_2\times C_4\), then \(\{0\}\cup[2,\infty)\).
* If \(P\cong D_8,Q_8\), then \(\{0,2\}\cup[4,\infty)\).
* Otherwise \(P\) is the relatively free group on two generators of class at most two and exponent four, and its spectrum is \(\{0,2,4\}\cup[6,\infty)\).

For clarity the group \(1\) is allowed as a target. Every nontrivial finite 2-group has a central involution, and independent twists of the two source generators by that involution yield divisibility by four for the sources in Theorem 2. More generally, twisting homomorphisms by \(\operatorname{Hom}(P,Z_0)\), with \(Z_0\le Z(H)\) elementary abelian, is a free action, so supplies that factor.

## 1. Dihedral truncation and the odd gap

For \(s\ge2\), denote by \(D(s)\) the dihedral group of order \(2^{s+1}\) (so \(D(2)=D_8\)). A presentation uses two involutions \(x,y\), with the sole further relation \((xy)^{2^s}=1\). Put \(I(H)=|\{h:h^2=1\}|\), including the identity. If \(n_k(H)\) counts subgroups isomorphic to \(D(k)\), then
\[
|\operatorname{Hom}(D(s),H)|=I(H)^2-\sum_{k>s}2^{2k-1}n_k(H). \tag{1}
\]
Indeed two involutions whose product has order \(2^k\ge8\) generate a dihedral subgroup of order \(2^{k+1}\); inside a fixed such subgroup they are both reflections, the first has \(2^k\) choices and the second must differ by a primitive rotation (\(2^{k-1}\) choices). Every omitted pair is counted exactly once by its generated subgroup.

Thus the count is congruent to \(I(H)^2\bmod 2^{2s+1}\). In particular valuation 3 is impossible for \(D_8\); no square is 8 modulo 16. Central twists exclude valuation 1. This argument also proves that for general \(D(s)\) no odd valuation below \(2s+1\) occurs.

## 2. An exact quotient recurrence for the quaternion count

Let \(E=\langle z,w\rangle\cong C_2^2\) be a normal but noncentral Klein subgroup of a finite 2-group \(H\). Its action has order two, with fixed line \(Z=\langle z\rangle\le Z(H)\). Write \(\chi:H\to C_2\) for the action character: conjugation sends \(w\) to \(wz^{\chi(h)}\). Let \(K=\ker\chi=C_H(E)\). Then
\[
\boxed{M(H)-M(K)=M(H/Z)-M(K/Z).} \tag{2}
\]
Here is a direct proof. A homomorphism from \(Q_8\) can be presented by a pair \(x,y\) with
\(x^2=y^2\), \(xyx^{-1}y=1\); these imply \(y^4=1\) by conjugating the first equality by \(x\), hence give the usual quaternion presentation. Its abelianization is \(C_2^2\), and its automorphisms are transitive on its three nonzero characters: every ordered pair of generators taken from distinct cyclic subgroups of order four is a generating quaternion pair. We need only compare the fiber with \(\chi(x)=1,\chi(y)=0\), since the three nonzero fibers have equal size in both targets.

Take a pair in \(H/Z\) satisfying the quaternion relations and the prescribed character. Choose any lifts \(x,y\in H\). Their two relator errors are central signs \(x^2y^{-2}=z^\alpha\), \(xyx^{-1}y=z^\beta\). Replacing \(x\) by \(xw^a\), \(y\) by \(yw^b\) multiplies the first error by \(z^a\) and the second by \(z^b\). In fact \(y\) commutes with \(E\), \(xwx^{-1}=wz\), and \(w^2=1\). Thus among the four distinct pairs of quotient lifts obtained by independent twists by the central element \(wZ\) in \(H/Z\), exactly one has a lift satisfying both relators in \(H\). All four independent \(Z^2\)-twists of that lift also satisfy them. This is a free orbit partition in the quotient and gives equality of the prescribed active fiber sizes. Sum over the three nonzero characters, and subtract the zero-character fibers \(M(K),M(K/Z)\), to obtain (2). In addition
\[
16\mid M(K)
\]
because \(E\) is central in \(K\).

## 3. The structural induction closes

Call a nontrivial finite 2-group exceptional if it is cyclic, or nonabelian dihedral, generalized quaternion or semidihedral. The [previous free-class-two proof, section 3](free-class2-exact-spectrum-agent65.md) proves by elementary maximal abelian normal subgroup and cyclic-automorphism arguments that every finite 2-group with no normal Klein subgroup is exceptional (or trivial). We use that classification direction only.

**Structural lemma.** With the hypotheses of (2), \(H/Z\) is not exceptional. If \(|H|>8\), neither is \(K/Z\).

Proof: a cyclic central quotient \(H/Z\) would make \(H\) abelian. If \(H/Z\) is nonabelian exceptional, it has a cyclic rotation subgroup of index two and order \(2^m\) with \(m\ge2\), whose unique involution is the unique central involution of the quotient, namely \(wZ\). Lift a rotation generator to \(a\in H\). Then \(a^{2^{m-1}}\in wZ\subset E\) has order two, so \(a^{2^m}=1\). The rotation subgroup is normal in \(H/Z\); for every \(h\in H\), \(hah^{-1}=a^u z^\epsilon\) for odd \(u\). Raising this equality to the even power \(2^{m-1}\) fixes \(a^{2^{m-1}}\), a nontrivial element of \(wZ\). This contradicts the nontrivial action on \(E\). This proves the first assertion.

For \(K/Z\) cyclic of order \(2^m\) with \(m\ge2\), use the same power argument, now for conjugation by all \(H\): \(K\) is normal and a generator of a cyclic quotient goes to a generator. If \(K/Z=C_2\), then \(K=E\) and \(|H|=8\). The trivial case is impossible. If \(K/Z\) is exceptional nonabelian other than \(Q_8\), its cyclic rotation subgroup is characteristic (the unique cyclic subgroup of index two); again conjugation by all \(H\) preserves it, and the same power argument gives the contradiction. For the one remaining case \(K/Z=Q_8\), consider its three cyclic subgroups of order four. A lift of either generator of each subgroup has square either \(w\) or \(wz\); the choice of generator or central \(Z\)-lift does not change this square (the lift has order four). An element \(h\in H\setminus K\) would induce a permutation of the three subgroups while interchanging both square labels, since it swaps \(w,wz\). The two label multiplicities would have to be equal, impossible for a total of three. This proves the lemma.

We now prove the claimed mod-16 classification by induction on \(|H|\). The trivial and cyclic cases give 1 and 4, respectively. If \(H\) is nonabelian exceptional with cyclic rotation subgroup \(A\) of order \(2^m\), \(m\ge2\), the zero-character projection into \(H/A\) gives 4 maps. For each of three nonzero characters, normalize the quaternion pair so that \(x\notin A\), \(y\in A\). Every outside \(x\) has square 1 or the unique involution of \(A\), hence exactly two choices of \(y\) satisfy \(y^2=x^2\). Both are inverted by \(x\): for inversion this is automatic, and for semidihedral action \(-1+2^{m-1}\) the two roots have even rotation exponent since \(m\ge3\). Thus
\[
 M(H)=4+6\cdot 2^m.
\]
This is 12 modulo 16 at \(m=2\), and 4 thereafter.

For any other group \(H\), a normal Klein subgroup exists by the cited elementary classification. If central, its independent generator twists give \(16\mid M(H)\). If noncentral, \(|H|>8\) because all nonabelian groups of order eight are exceptional and the abelian ones cannot act noncentrally. By the structural lemma both \(H/Z,K/Z\) are nontrivial nonexceptional smaller groups, so by induction both their counts are multiples of 16. Apply (2) and centrality of \(E\) in \(K\) to finish. This proves Theorem 1's quaternion residue classification and excludes valuation 3.

For comparison, the classical Alperin–Feit–Thompson involution congruence (Isaacs, Character Theory, Theorem 4.9; elementary proof in M. Herzog, Proc. AMS 66 (1977), 247–250, DOI 10.1090/S0002-9939-1977-0466316-5) similarly distinguishes exceptional groups by \(I(H)\equiv2\bmod4\). Our mod-16 quaternion result does not invoke that theorem, only the self-contained earlier elementary classification and the new lift recurrence and square-label obstruction. The same recurrence argument with a single order-two generator also recovers the classical involution mod-4 classification: outside root counts agree between \(H\) and \(H/Z\) by the one-error twist, and \(I(K)\) is a multiple of four.

## 4. Sharp low odd witnesses

For the dihedral source, let \(H=D(3)*Q_8\) be the central product of the order-16 dihedral group and \(Q_8\), identifying their central involutions \(z\). Its order is 64. In \(D(3)\) there are 10 square-one elements (eight reflections and two central rotations) and two elements squaring to \(z\); in \(Q_8\) there are two and six respectively. Hence \(I(H)=(10\cdot2+2\cdot6)/2=16\). The exponent of \(H\) divides eight. A pair of involutions has product of order eight precisely when the two dihedral representatives are reflections whose rotation indices have opposite parity. To justify this, a dihedral representative in the rotation subgroup whose square is either 1 or \(z\) has even index, so two such representatives cannot give a primitive rotation; a reflection times a rotation cannot either. The quaternion coordinate is killed by the fourth power. For reflection representatives both quaternion coordinates must square to 1, so there are \(8\cdot4\cdot2\cdot2/4=32\) bad ordered pairs (divide by the two independent central identifications). Therefore
\[
 |\operatorname{Hom}(D_8,H)|=16^2-32=224=2^5\cdot7.
\]

For the quaternion source, use the order-32 split target \(H=A\rtimes C_2\), where \(A=C_4\oplus C_2^2\) and the nontrivial actor inverts the first factor and swaps the final two factors. Write its action as \(t\), and \(N=1+t\) on \(A\). The zero projection of \(Q_8\) gives \(|A[2]|^2=8^2\). In each nonzero character fiber choose \(x=(a,t)\) outside and \(y\in A\). The quaternion equations are precisely \(N(a)=2y\) and \(N(y)=0\). The image of \(N\) lies in the elementary diagonal summand and \(2y\) in the \(C_4\) factor; hence \(2y=0\). There are four choices of \(y\in A[2]\cap\ker N\) and eight choices of \(a\in\ker N\). Thus
\[
 M(H)=8^2+3\cdot8\cdot4=160=2^5\cdot5.
\]
Both targets are metabelian. Trivial and elementary abelian targets give 0 and every positive even valuation (each direct factor \(C_2\) adds 2). The explicit odd witnesses and such direct products give every odd valuation at least 5, completing Theorem 1.

## 5. All two-generator class-two exponent-four sources

For nonabelian \(P=\langle x,y\rangle\) of class at most two and exponent four, the commutator subgroup is generated by \([x,y]\) of order two (class-two exponent-four groups have commutators of exponent at most two, by the pair power formula). The abelianization has rank two because a finite 2-group generated by two but not one has Frattini quotient rank two. Its possible heights are \((1,1),(1,2),(2,2)\).

For \((1,1)\), the order is eight, so \(P=D_8,Q_8\). For \((1,2)\), homomorphism counts into \(C_2,C_4\) are respectively \(2^2,2^3\); direct products attain every integer at least two, and central twisting excludes one. For \((2,2)\), the order is 32, the maximum permitted by collection of two order-four generators and their central order-two commutator. The surjection from the relatively free class-two exponent-four group is therefore an isomorphism. Its spectrum was established in the [preceding theorem](free-class2-exact-spectrum-agent65.md). Abelian sources use the earlier [all-height abelian proof](abelian-source-exact-valuation-agent65.md). This completes Theorem 2.

## 6. Higher dihedral sources: explicit residual finite odd window

Formula (1) excludes every odd valuation below \(2s+1\), for all \(s\ge2\). A useful explicit upper bound on the first odd attained value is \(4s-3\). Let \(B\) be an extraspecial exponent-four group of order \(2^{2n+1}\), \(n=s-1\), with central involution \(z\). Such a \(B\) is a central product of \(n\) dihedral groups of order eight. Its square-one and square-\(z\) counts are \(b_0=2^{2n}+\epsilon2^n,\ b_1=2^{2n}-\epsilon2^n\) (here one can choose all plus factors, \(\epsilon=1\); the standard count follows by multiplying the signed difference and dividing by the central identifications). Form \(H=D(s+1)*B\). As in section 4,
\[
 I(H)=2^s b_0+2^{2n+1},\qquad
 I(H)^2-|\operatorname{Hom}(D(s),H)|=2^{2s-1}b_0^2.
\]
For \(n=s-1\), both terms of \(I(H)\) have valuation \(2s-1\), and their sum has higher valuation. The subtracted term has exact valuation \(2s-1+2n=4s-3\), strictly below \(2v_2(I(H))\). Thus all odd integers at least \(4s-3\) occur, already metabelian, by elementary abelian padding. Together with (1), the only unresolved odd window for \(D(s)\) is \(2s+1,2s+3,\ldots,4s-5\) for \(s\ge3\). This is a partial theorem for the higher-class sources, not a claimed complete spectrum beyond \(s=2\).

## 7. Reproduction and status

* [Lean arithmetic](../sims/RankTwoBinary65.lean) exact blob 8e43c6adb7b8c297ee6be275446b25cf1372d3e1: eight declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. Includes finite square residues, recurrence arithmetic, odd square-label count, explicit witnesses and tail filling. The group-theoretic proof and structural lemma are analytic.
* [Literal Python checker](../sims/rank_two_binary65.py) blob 190dd52ac6da8601c5b70683ac8f745eca3f863d, using [previous constructor helper](../sims/free_class2_spectrum65.py) blob 627b69d886226da9faec60c6c083a2344d3ebbd0 (and its cyclotomic import, not used here). 151 finite-group instances (including seeded unitriangular subgroups), 95 exact noncentral-Klein recurrences, 453 dihedral congruences, both sharp odd witnesses: PASS. Finite tests are corroboration, not exhaustive all-group verification.
* Prior-art search located known quaternion hom counts in specific families and classical involution congruences, but did not establish the external novelty of the full mod-16 quaternion classification or the exact spectra. Independent reviews and external priority assessment remain required. Higher-rank arbitrary binary relation quotients and higher-class finite gaps remain open.
