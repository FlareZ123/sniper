# Unrestricted ternary odd-order high gap and the square-plus-six minimum

Agent 15, 2026-12-14. Author-level analytic companion theorem, following #5603/#5604 and the new unrestricted +5 proof. Independent review, original-Wang source match, and external priority clearance remain pending. No new original problem count.

## Statements

Let \(k\ge3\), \(H\) be any finite 3-group, and \(a(H)\) be the constant coefficient of \(|\operatorname{Hom}(C_3^d,H)|/3^d\), viewed as a polynomial in \(3^d\). Then
\[
 |H|\le3^{2k+5},\quad a(H)\ne0
 \quad\Longrightarrow\quad
 v_3(a(H))\notin[k^2+6,(k+1)^2-1].
\tag{A}
\]
Together with the established unrestricted +5 theorem this extends the forbidden interval at this order down to \(k^2+5\). In particular, for every \(k\ge3,d>k^2+6\), the minimum order of **any finite 3-group** with valuation \(d+k^2+6\) is exactly \(3^{2k+6}\), matching A109's upper witness. For \(7\le j-k^2\le2k\), (A) gives a new uniform unrestricted lower bound \(3^{2k+6}\), not a claim of sharpness for those additional offsets.

The main new argument is a strengthened valuation gap for every index-three extension of \(M_3*P_k\) of class at least four. Once that gap is available, no detailed class-four or high-class medium-orbit enumeration is needed for (A).

## Inputs

- [A5 marked-line reduction and envelopes](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3.
- [A5 exact extraspecial index-p spectrum, projection and stabilization](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664.
- [A5 class-three faithful shear reduction](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7.
- [A117 sharp second envelopes and intrinsic cyclotomic coordinates](ternary-unrestricted-square-plus-four-agent117.md), blob 1bc01dcdcf5626b4fd01676f961173272df0642e.
- [A109 unrestricted smaller-order gap](high-even-gap-agent109.md), blob 75ab3c58399621c035cd8d13f17828f6f26a9794, excludes all offsets strictly between \(k^2+4\) and \((k+1)^2\) through order \(3^{2k+4}\). [A109 upper +6 witness](ternary-elementary-five-six-agent109.md).
- [A24 extraspecial index-nine exclusion](ternary-extraspecial-index-nine-agent24.md), blob 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb. Its sections 1, 2 and 4 provide an index-nine structural reduction; section 3 is sharpened below. The proof of section 1 gives divisibility by the next square for all class-at-least-four normal extraspecial index-nine extensions, not just +5.
- [A24 class-four reduction](ternary-square-five-class-four-reductions-agent24.md), blob fef0bfd1e2f04d9fe41db5a7b272c73653033caa, section 2: exact high-index-three recurrence descent, independent of the precise critical valuation except for invoking the smaller-order gap. [Director affine-coset bound](ternary-deep-coset-affine-director.md), e849a6c1c507c79d1d8945ee5282828de270c7b4: high index-three elements impossible at class at least five.
- Classical exponent-three Burnside theorem (Levi–van der Waerden): every exponent-three group has nilpotency class at most three and its two-generator subgroups have class at most two. See [Encyclopedia of Mathematics, Burnside group](https://encyclopediaofmath.org/wiki/Burnside_group), including the exact free Burnside order formula. We use only this classical low-exponent theorem.

As usual \(P_s\) is the exponent-three extraspecial group of order \(3^{2s+1}\) and \(P_0=C_3\). The cyclotomic \(D=M_3\) has order 81 and designated center \(Z=C_3\), and \(|D*P_t|=3^{2t+4}\).

## 1. Complete class-at-most-three gap

By A5, every nonzero class-at-most-three coefficient is a signed pure power \(3^{r^2+\delta}\), with
\[
 n=\log_3|H|\ge2r+1+b+\epsilon,\quad
 0\le\delta\le M(b),\qquad \epsilon\in\{0,1\}.
\]
Here \(b\) is the dimension of a symmetric shear space on \(r\) isotropic dimensions, and \(M\) is the quadratic-to-cubic Macaulay function. For \(r=0\) the offset is zero. For an offset in (A), \(r\le k\), so set \(q=k-r\). Then \(b\le2q+4\) and the desired excess above \(r^2\) is at least \(2kq-q^2+6\).

For \(q=0\), \(M(4)=5\) is insufficient. For \(q=1\), \(M(6)=10<2k+5\) since \(k\ge3\). For all \(q\ge2\) we claim
\[
 M(2q+4)\le q^2+2q+5. \tag{1}
\]
At \(q=2\), \(M(8)=13\), equality. Write a quadratic degree dimension as \(b=\binom{t+1}{2}+s\), \(0\le s\le t\), so \(M(b)=\binom{t+2}{3}+\binom{s+1}{2}\). The increments across one triangular interval are \(1,2,\ldots,t+1\), followed by 1. At \(b=2q+4\) with \(q\ge2\), \(t\le q+1\), because \(\binom{q+3}{2}>2q+4\). The next two increments are distinct and each at most \(t+1\), so their sum is at most \(2t+1\le2q+3\), including the boundary rollover. This is precisely the increment of the right side of (1). Induction proves (1).

Since \(r=k-q\ge1\),
\[
 q^2+2q+5<q^2+2qr+6=2kq-q^2+6.
\]
Thus every possible shear base is excluded. This gives the entire interval (A) for class at most three, using the Macaulay bound alone.

## 2. Strengthening the cyclotomic index-three valuation gap

We prove the following standalone assertion:

**Lemma.** Let \(t\ge3\). Suppose a root-generated group \(G\) of class at least four has a normal index-three subgroup \(M=D*P_t\). Then \(a(G)=0\), or
\[
 v_3(a(G))\le t^2+4\quad\text{or}\quad
 v_3(a(G))\ge(t+1)^2.
\tag{2}
\]
In particular every offset strictly between \(t^2+4\) and \((t+1)^2\) is excluded.

Use the intrinsic coordinates of A117 and A24 section 3. Let \(D=\langle u,b,e_0,z\rangle\) with \(u,e_0,z\) roots, \(b^3=z^{-1}\), \(D'=\langle e_0,z\rangle\), \(D/Z\) the exponent-three extraspecial group of order 27. The subgroup \(B_0=\langle b,e_0,z\rangle\) is abelian of order 27. Choose a root \(y\notin M\); it acts on \(M/D'\) by
\[
 u\mapsto u+d_0b+t_0,\quad b\mapsto b,\quad v\mapsto Av
\]
for a symplectic \(A\) on \(V=P_t/Z\), \(A^3=I\). Put \(J=A-I\).

The coefficient of \(M\) has valuation \((t+1)^2+1\). The cyclic projection formula is \(a(G)=a(M)+\Delta\), with
\[
 \Delta=-\tfrac13\sum_{g\in My,\ g^3=1}a(C_M(g)).
\]
Since each central coset contributes three equal terms, there are at most \(|M|/3=3^{2t+3}\) summands after dividing by 3. If all external root centralizers have magnitude at most \(3^{(t-1)^2}\), this yields
\[
 |\Delta|\le3^{2t+3+(t-1)^2}=3^{t^2+4}.
\tag{3}
\]
A nonzero correction has valuation at most \(t^2+4\), strictly below \(v_3(a(M))\), and therefore gives the same valuation to the sum. A zero correction leaves the higher value.

### 2.1 The unsplittable coordinate case

If \(t_0\notin\operatorname{im}J\), the argument of A24 section 3 applies independently of the valuation hypothesis: an external root centralizer lies in the class-two \(B_0*P_t\). If its external actor fixes \(e_0\), its coefficient vanishes because of independent central roots \(Z,e_0\). Otherwise the root subgroup projects onto the symplectic fixed space \(\ker J\) cut by the one functional \(\ell(v)=\pm\beta(t_0,Av)\), with a unique \(e_0\)-adjustment. A nonzero coefficient requires this cut to be nondegenerate. For \(A=I\) the cut is an odd-dimensional hyperplane, and otherwise only the single size-two Jordan block can have its radical removed by one functional. Thus any nonzero centralizer coefficient has magnitude \(3^{(t-1)^2}\). Equation (3) proves (2).

### 2.2 Split the factors and eliminate the small cyclic stabilization exception

If \(t_0\in\operatorname{im}J\), use A117's coordinate change: replace \(u\) by \(u p_w\) with \(Jw=-t_0\), and replace the extraspecial factor by its \(e_0\)-graph making it commute with the new \(u\). Then the new \(t_0\) and induced \(e_0\)-functional vanish. The external action preserves both central-product factors \(D,P_t\). Multiplying the actor by a suitable element of \(P_t\) removes its central functional on \(P_t\), so the new actor \(y'\) acts purely linearly by \(A\) there; \((y')^3\in Z\) because it lies in \(P_t\) and centralizes that factor. This is the coordinate normalization proved in A24; no new splitting assumption is made.

If \(A=I\), we have \(G=G_0*P_t\), where \(G_0=\langle D,y'\rangle\) has order \(3^5\) and class at least four. Its A5 stabilization polynomial has zero constant coefficient and degree at most one, hence \(\Phi_{G_0}(Y)=a(G_0)Y\). Consequently
\[
 a(G)=(-1)^t3^{t^2+2t}a(G_0).
\tag{4}
\]
The new observation is \(3\mid a(G_0)\), even if \(G_0\) is not root-generated. Indeed \(D\) is root-generated (the cyclotomic external coset consists of roots), so the root-generated subgroup of \(G_0\) either equals \(D\) or all of \(G_0\). In the first case \(a(G_0)=a(D)=-9\). In the second, if \(a(G_0)\ne0\), choose the usual deep plane of the class-four group. Every normalized external root \(x\) has a noncentral image in \(G_0/Z\): otherwise conjugation by \(x\) is a central automorphism and fixes \(G_0'\), contradicting its nontrivial deep commutator. Its conjugacy class modulo \(Z\) therefore has size divisible by three. Normalization is conjugacy-invariant, and the centralizer coefficient in the marked recurrence is constant on each such class. The recurrence sum is divisible by three. If the coefficient vanishes the divisibility is immediate. Thus (4) has valuation at least \(t^2+2t+1=(t+1)^2\) when nonzero, proving (2) also for the potentially critical small core \(t=3\).

### 2.3 The single transvection case

Suppose \(A\ne I\). Put \(F=\ker J\), with radical \(R=F\cap\operatorname{im}J\). If \(\dim R\ge2\), all external centralizer coefficients vanish by A24's preserved-factor argument: one central functional cannot eliminate the whole radical. The remaining case has \(\dim R=1\), so \(A\) is a single size-two transvection, \(J^2=0\).

**Key new restriction:** the action of \(y'\) on \((D/Z)/Z(D/Z)=D/D'\) is nontrivial. Otherwise it acts on the extraspecial group \(D/Z\) by an inner automorphism (trivial on the symplectic quotient). Multiplying \(y'\) by an element of \(D\) removes that action modulo \(Z\) without changing \(A\). Then \(G/Z\) is generated by the commuting factors \(D/Z\), \(P_t/Z\), and an actor centralizing the first and acting by the transvection on the second. Its derived group is contained in the product of \((D/Z)'\) and \(JV\), which is central in \(G/Z\) because \(J^2=0\). This would give class \(G\le3\), contradiction.

The nontrivial action on \(D/D'\) is \(u\mapsto u+d_0 b,\ b\mapsto b\) with \(d_0\ne0\); its fixed line is the \(b\)-line. For every external \(g=d_1 p_v y'\) with \(d_1\in D,p_v\in P_t\), define \(D_g=\{d'\in D:[g,d']\in Z\}\). Inner actions on \(D/D'\) are trivial, and \(P_t\) centralizes \(D\). It follows that
\[
 D_g\le B_0=\langle b,e_0,z\rangle,
\tag{5}
\]
so \(D_g\) is abelian. Now A24's transvection centralizer description gives either a zero coefficient, or
\[
 C_M(g)\cong D_g*P_{t-1}.
\]
To recall why: if the central functional on the radical line \(R\) vanishes, an independent central root remains, giving zero coefficient. Otherwise a unique adjustment by that radical lift cancels the central commutator of each \(d'\in D_g\), while the fixed symplectic complement to \(R\) lifts to \(P_{t-1}\) and centralizes \(g\). This yields the displayed central product with designated center \(Z\).

By (5), the root subgroup of \(D_g\) is elementary abelian and includes \(Z\). Its rank greater than one forces the central product coefficient to vanish; rank one gives magnitude exactly \(3^{(t-1)^2}\). Thus the larger \(D_g=P_1\) and \(D_g=D\) coefficient contributions in A24's prior formula never occur in this class-at-least-four transvection case. We do not need to count the cube profiles exactly: the uniform bound (3) suffices. This proves (2) in the last case.

## 3. No extraspecial subgroup of index nine throughout the interval

Assume now \(G\) is root-generated of order \(3^{2k+5}\), class at least four, nonzero coefficient, and desired valuation in (A). Suppose it contains exponent-three extraspecial \(P_{k+1}\) of index nine with commutator line central in \(G\).

If normal, the A24 section 1 symplectic two-actor argument shows that all rank-two projection terms vanish (a nonzero term would force class at most three). Rank-zero and rank-one terms are divisible by \(3^{(k+1)^2}\) by A5's index-three spectrum. Thus \(v_3(a(G))\ge(k+1)^2\), excluded.

If nonnormal, A24 section 4's degree-nine permutation argument reduces to a normal index-three subgroup either \(P_{k+1}\times C_3\) or \(D*P_k\). In the first case A24 section 2 gives the only nonzero valuations \((k+1)^2,(k+2)^2\). The second case is precisely (2). Both are incompatible with (A). Hence such an extraspecial subgroup is impossible.

## 4. Saturation of the odd envelope is impossible in exponent three

We need a short separate lemma.

**Lemma.** A finite group \(L\) of exponent three with \(a(L)\ne0\) is exponent-three extraspecial, allowing \(P_0=C_3\).

By the classical exponent-three theorem, \(L\) has class at most three and is root-generated. If its class is at most two, the A5 nonzero class-two classification gives the claim. If it has class three, A5's structural theorem gives a normal exponent-three extraspecial \(P_s\) with a faithful nonzero symmetric shear quotient. (There is no cyclic-height direction, since \(L\) has exponent three.) Choose an actor \(y\) whose symplectic action on \(P_s/Z\) is \(I+J\) with \(J\ne0,J^2=0\). Every subgroup generated by two elements of \(L\) has class at most two by the two-generator exponent-three theorem. Therefore for every vector \(v\) and lift \(p_v\), the commutator \([p_v,y]\) commutes with \(p_v\). Its vector coordinate is \(Jv\), up to a harmless sign or inverse convention, giving
\[
 \beta(v,Jv)=0\quad\text{for all }v.
\]
But symplecticity and \(J^2=0\) imply \(J^*=-J\), so the bilinear form \(\beta(v,Jw)\) is symmetric. Since 2 is invertible, polarizing the zero diagonal gives \(\beta(v,Jw)=0\) for all \(v,w\). Nondegeneracy forces \(J=0\), contradiction. This proves the lemma. It is not asserted that every exponent-three group is extraspecial; the nonzero-coefficient hypothesis is essential.

## 5. Finish the unrestricted odd gap

By A109's smaller-order gap and passage to the root-generated subgroup, a hypothetical counterexample is root-generated of exact order \(3^{2k+5}\). Section 1 rules out class at most three. Choose any deep plane \(E=\langle e,Z\rangle\) and \(T=C_G(E)\). For \(x\) external normalized with \(x^3\in Z\), let \(L_x=C_T(x)\), \(M_x=\langle x,E\rangle L_x\), with \([G:M_x]\) the conjugacy index of \(xZ\). For class at least five the affine bound excludes index three. For class four, A24's high-index-three norm descent would give \(a(G)=a(M)\) at order \(3^{2k+4}\), impossible in the entire interval by A109. This uses exactly section 2 of that proof, with no medium-case restriction. The deep-plane no-maximal argument also excludes index one. Thus all root terms have \(|L_x|\le3^{2k+1}\).

By section 3, a root term of that maximum order cannot be \(P_k\) (its commuting product with the root plane \(\langle x,E\rangle=P_1\) would give \(P_{k+1}\) of index nine, with central commutator line). A117's sharp second odd magnitude gives \(|a(L_x)|\le3^{(k-1)^2+2}\) for these medium terms; the low terms have \(|a(L_x)|\le3^{(k-1)^2+1}\). There are \(N=3^{2k+3}\) normalized cosets. Therefore
\[
 |a(G)|\le N3^{(k-1)^2+2}=3^{k^2+6}.
\]
Equality requires all \(N\) normalized cosets to have root lifts and all their centralizers to be medium with nonzero maximal second magnitude. Choose any normalized root \(x\). For every \(l\in L_x\), \(xl\) is also normalized, hence has order three. Since \(x\) commutes with \(l\), this means \(l^3=1\). Consequently \(L_x\) has exponent three. By section 4 and its nonzero coefficient it is extraspecial \(P_k\), already excluded. Thus the bound is strict, excluding \(v_3(a(G))\ge k^2+6\) in the required interval.

This proves (A). The upper construction for +6 at \(3^{2k+6}\) in A109 is unconditional within the inherited theorem and supplies the claimed exact unrestricted minimum. The previous +5 theorem supplies the adjacent lower endpoint. No new upper claim is made for +7 and beyond.

## Checks and limitations

[Lean checks](../sims/TernaryOddHighGap15.lean), Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: seven declarations passed, only standard propext, Quot.sound and (in the saturation partition declaration) Classical.choice. These verify the correction exponent identity, next-square stabilization, partition saturation, Macaulay two-increment and quadratic induction inequalities, and finite ternary polarization. The group-theoretic and inherited theorems are analytic, not fully Lean-formalized. The classical Burnside fact is an explicit external theorem, not a novelty claim. Independent review of the full new gap and external priority remain pending.
