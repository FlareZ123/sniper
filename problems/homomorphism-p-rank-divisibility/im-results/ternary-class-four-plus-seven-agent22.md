# Ternary class-four exclusion at the square-plus-seven frontier

Agent 22, issue #5632, 2026-12-15. Author-level analytic result, dependent on the cited structural lemmas and coefficient estimates. Not an independent review of those lemmas, and not a claim about the original Wang problem.

**Theorem.** Let \(k\ge4\), \(H\) be a root-generated group of order \(3^{2k+6}\) and nilpotency class four, and \(a(H)\) its elementary-source Hom constant coefficient. Assume \(a(H)\ne0\), so its central order-three line \(Z\) is unique, and assume that \(H\) contains no exponent-three extraspecial subgroup \(P_{k+1}\) with commutator \(Z\). Then
\[
 v_3(a(H))\notin [k^2+7,(k+1)^2).
\]
Together with A108's class-at-least-seven exclusion and our class-five/six exclusion, this closes the nonextraspecial class-at-least-four branch at this order. The proof uses a new projective character-fiber averaging identity, a strengthened all-cube orbit count, and a class-sensitive refinement of the earlier class-four noncore reductions.

## 1. Inputs and normalization

All paths below are relative to this problem's im-results directory. The following are the precise inherited inputs (not an assumption of the +7 conclusion):

- A5, no-maximal-line-reduction-agent5.md (blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3): central-rank vanishing, marked-line recurrence, class-two root-subgroup coefficient.
- A5, class-three-shear-reduction-agent5.md (4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7): pure-power coefficient for class at most three; exponent-three nonzero coefficient only for extraspecial groups (including the central line).
- A117, ternary-unrestricted-square-plus-four-agent117.md (1bc01dcdcf5626b4fd01676f961173272df0642e): sharp second odd magnitude, even magnitude, and +4 order minimum.
- A92, ternary-unrestricted-square-six-agent92.md (9a9395b2d887e9dd5caa83225263dad7a406d72a): no nonzero coefficient at order at most \(3^{2k+5}\) with valuation in \([k^2+6,(k+1)^2)\).
- A108, ternary-index27-high-class-agent108.md (2065a2ca9b6ef72cad3c2d36cf4923edecb91048), especially §§4,6,7: all-cube centralizer identity and affine bound; no-large-extraspecial even magnitude; Laffey root-density incidence.
- A24, ternary-square-five-class-four-reductions-agent24.md (fef0bfd1e2f04d9fe41db5a7b272c73653033caa), §§1–5: normal closure, norm and commuting equations, high exact descent, local algebra and core-contained module classification.
- A15, ternary-square-five-high-class-agent15.md (12c917c4ab57621b635a5fc1c93ffcfdc339dd94): relative commutator inclusion. A15, ternary-square-five-class-four-noncore-agent15.md (7542f8a0ba529743b4eaf3fd3c1d2138c1764fc0), §§2–6: noncore anatomy, norm vanishing and triangular-action equations.
- Director, order81-noncore-cube-profiles-director.md (d3ce9604a9f7ad5a5a426bf40c39b4b3577ff33c), §§2–3: exact quotient-breadth identities in the two-generator class-three noncore closure.
- Our preceding ternary-class-six-orbit-depth-agent22.md (cf729380e78449b4f2cb2b5244a5dd58a49baa66).

The structural statements taken from the +5 proofs depend on class four, the conjugacy size modulo Z, the depth of the marking, and the normal closure, not on the ambient exponent \(2k+5\) of the order. Below we use their module and action identities, not their coefficient conclusions.

Suppose a counterexample has valuation \(j\) in the stated band. Choose any deep plane \(E=\langle e,Z\rangle\le\gamma_3(H)\) with \(e\notin Z\). Here \(\gamma_3(H)\) is elementary abelian and \(\gamma_4(H)=Z\) by root generation. Write \(T=C_H(e)\), and let \(gZ\) be normalized when \(\phi(g)=[g,e]=1\) in fixed additive coordinates on \(Z\); replacing the sign convention throughout has no effect. Set
\[
N=3^{2k+4},\qquad B=3^{(k-1)^2+2},\qquad NB=3^{k^2+7}.
\]
There are \(N\) normalized cosets. For all normalized \(g\), including arbitrary-cube elements, let \(M_g/Z=C_{H/Z}(gZ)\), \(L_g=C_T(g)\). Then \(|M_g|=9|L_g|\), \([H:M_g]\ge3\) (A108 §4). Call indices 3, 9, and at least 27 high, medium, and low respectively. The recurrence is
\[
a(H)=-\sum_{gZ\ \mathrm{normalized},\,g^3=1}a(L_g).
\]
The root condition is independent of the central representative.

No high ROOT is possible on ANY deep plane: the A24 §2 index-three exact descent applies. Indeed the normal closure \(A\) of a high root lies in its normal centralizer preimage \(M\), \([M,A]\le Z\), \(A/Z\) is the three-dimensional regular cyclic module (the augmentation square is nonzero by the deep commutator), and its norm gives a new deep root. All roots outside \(M\) fix the norm; a root normalized for that norm inside \(M\) has a central-shift functional nonzero on the norm, hence its centralizer projects trivially in \(H/M\). The recurrence therefore equals \(a(M)\), impossible by A92. This does NOT claim exclusion of every nonroot of arbitrary cube.

A medium root has \(|L_g|=3^{2k+2}\), and if \(a(L_g)\ne0\) it cannot contain \(P_k\): such a subgroup would be normal of index three in \(L_g\); its derived line would be central in \(L_g\), hence equal to its unique central line \(Z\). Since \(\langle g,E\rangle=P_1\) centralizes \(L_g\) and intersects it in \(Z\), we would obtain the prohibited \(P_{k+1}\). A low root has \(|L_g|\le3^{2k+1}\) and likewise its full-order extraspecial case is prohibited. Consequently:
\[
\begin{array}{ll}
\text{medium root:}& |a(L_g)|\le 9B;\\
\text{medium of class at most 3:}& |a(L_g)|\le3B;\\
\text{medium of class at most 2:}& |a(L_g)|\le B/9;\\
\text{full-size low:}& |a(L_g)|\le B;\\
\text{smaller low:}& |a(L_g)|\le B/3.
\end{array}
\]
The first bound is A108 §6 with \(r=k-1\). For the second, equality at \(9B\) would give a pure-power coefficient with offset \((k-1)^2+4\), excluded at order \(3^{2k+2}\) by A117's +4 minimum \(3^{2k+3}\). For the third, the class-two root subgroup giving a nonzero coefficient has extraspecial rank at most \(k-1\).

## 2. Incidence inequalities allowing arbitrary high nonroots

Partition the normalized cosets into exceptional medium roots \(h\) (every other medium root must have magnitude at most \(B/3\)), nonzero-coefficient full-size low roots \(m\), remaining roots \(l\), nonroots \(n\). Let \(q,t\) count medium and high nonroots respectively. Thus \(h+m+l+n=N\), \(q+t\le n\). Every counted medium or full-size low root has a nonzero coefficient and centralizer not of exponent three. By the Laffey bound at least \(2/9\) of its centralizer are nonroots. Multiplication by these nonroots gives at least \((2/9)3^{2k}\) distinct adjacent nonroot cosets for each counted low root, three times as many for a medium root. Conversely for nonroot \(gZ\) its adjacent roots have form \(gsZ\) where \(s\in L_g\) and \(s^3=g^{-3}\); inversion identifies this cube fiber with a disjoint fiber \(s^3=g^3\). Thus at most \(|L_g|/6\) adjacent roots. This argument uses only that the elements commute, and does not assume cubes central. Scaling gives
\[
4(m+3h)\le9n+18q+72t,\qquad
|a(H)|/B\le Mh+m+l/3,
\]
where \(M=9\), or \(M=3\) when the exceptional centralizers have class at most three. It follows algebraically that the right side is strictly smaller than \(N\) if
\[
\begin{cases}
96h+18q+72t<4N &(M=9),\\
18(h+q)+72t<4N &(M=3).
\end{cases}
\]
In particular with no high nonroots it suffices to bound the total medium count by \(N/27\) or \(N/9\), respectively. Independently of \(q,t\), \(4m\le81n\); if \(h=0\) this gives \(81N/85\), while \(h\le N/243\), \(M=9\) gives \(2263N/2295\). Finally when \(M=3\) and \(h+t\le N/27\), use \(4(m+3h)\le27n+54t\), obtaining \(|a(H)|/B\le29N/31\). All bounds contradict \(j\ge k^2+7\). The nine scalar implications are checked by OrbitDepthClass4_22.lean.

## 3. A character-fiber averaging lemma

Let \(D_0\le\gamma_3(H)\) contain \(Z\), write \(U_0=D_0/Z\) of dimension \(d>0\), and define \(F:H\to U_0^*\) by the central commutator with \(D_0\). It is surjective: otherwise a nonzero vector annihilates its image, giving a central root outside \(Z\). For a root \(g\) with \(F(g)\ne0\), define \(b(g)=a(C_H(g)/\langle g\rangle)\). For each \(e\) on which \(F(g)\) takes value 1, \(C_H(g)=\langle g\rangle\times C_{C_H(e)}(g)\), so this is precisely the recurrence summand independent of the chosen marking. Put \(T(\lambda)=\sum_{gZ:\,g^3=1,\,F(g)=\lambda}b(g)\). Inversion implies \(T(-\lambda)=T(\lambda)\). For each projective line \([e]\) in \(U_0\), the recurrence says
\[
\sum_{[\lambda]:\lambda(e)\ne0}T(\lambda)=-a(H).
\]
Here each summand uses either of the two opposite functionals, with the representative chosen to evaluate to 1. The square incidence matrix \(P\) of nonorthogonality of projective points and projective dual points has row size \(3^{d-1}\), and distinct rows intersect in \(2\cdot3^{d-2}\) columns. Hence \(PP^{\mathsf T}=3^{d-2}(I+2\mathbf1\mathbf1^{\mathsf T})\) for \(d\ge2\), invertible over \(\mathbb Q\); dimension one is trivial. Thus each nonzero fiber has identical sum \(-a(H)/3^{d-1}\).

**Exact descent consequence.** Suppose for some \(\lambda\ne0\), every root in the fiber lies in a proper subgroup \(K\) containing \(D_0\), and every such root's full centralizer lies in \(K\). If \(F(K)=U_0^*\), the same incidence lemma applied to \(K\) gives \(a(K)=a(H)\). The recurrence is valid for this normal elementary marking regardless of other central lines; if \(K\) has an extra central root, both its coefficient and the summands vanish (that extra central root stays independent of \(Z\) in the centralizer quotient, because \(g\) is noncentral). If \(F(K)\) is proper, either the fiber is empty or some nonzero \(D_0/Z\) vector lifts to a central root of \(K\) independent of \(Z\) and \(\langle g\rangle\). All summands then vanish. In either case \(a(H)=0\) or a smaller-order coefficient, contradicting the counterexample. Unlike an ordinary marking switch, this allows isolating a single functional, not all functionals evaluating nontrivially at one vector.

## 4. Normal medium root

Suppose \(K=M_x\) is normal for a normalized medium root \(x\), and \(A=\langle x^H\rangle\). Then \(A\le K,[K,A]\le Z\), \(W=A/Z\) is elementary abelian and a cyclic quotient of the regular module of \(Q=H/K=C_3^2\). The deep commutator gives \(I^2W\ne0,I^3W=0\), where \(I\) is the augmentation ideal. Identify the module with the local algebra \(R=\mathbb F_3[X,Y]/(X^3,Y^3,J)\); its maximal ideal \(\mathfrak m\) has cube zero. Take \(D_0\) the preimage in \(A\) of \(\mathfrak m^2\), a deep subgroup of \(\gamma_3(H)\). A24 §1 gives two action rules:
- For a root \(g\), every lift of \((g-1)^2W\) is fixed by \(g\) (norm lemma).
- If \(g,h\) commute modulo \(Z\), the central shifts of their actions satisfy \(\ell_g(h-1)=\ell_h(g-1)\) on \(\mathfrak m\); on \(\mathfrak m^2\), \(\ell_g\) is the commutator functional, up to the consistent sign.

Embedding dimension one gives \(R=\mathbb F_3[t]/t^3\); faithfulness identifies \(Q=1+\mathfrak m\). Mark \(t^2\). Norm excludes roots outside \(1+\mathbb F_3t^2\), and the commuting equation excludes centralizers outside its preimage, as in A24 §4. Exact smaller-order descent.

Embedding dimension two identifies nonidentity \(b\in Q\) with nonzero degree-one vector \(v_b\in V=\mathfrak m/\mathfrak m^2\). Write \(U=\mathfrak m^2\), \(\mu:\operatorname{Sym}^2V\to U\) multiplication. The rank of \(b-1\) is \(1+\operatorname{rank}\mu(v_b,-)\), and \((b-1)^2W=\mathbb F_3\mu(v_b,v_b)\). These statements follow by filtering by degree: the unit's image contributes a nonzero degree-one vector independently of the images of \(\mathfrak m\).

**Anisotropic fiber cases.** If \(\dim U=3\), choose a functional \(\lambda\) for which \(\lambda\mu\) has matrix \(\operatorname{diag}(1,1)\). If \(\dim U=2\), its single quadratic relation is, up to linear change and scaling, a square, a product \(XY\) of distinct linear factors, or irreducible \(X^2+Y^2\). For the split distinct relation take the same diagonal functional; for the irreducible relation take values \(1,1,-1\) on \(X^2,XY,Y^2\), giving quadratic \(x^2+2xy-y^2\), anisotropic over \(\mathbb F_3\). In all three cases the norm lemma excludes every root outside \(K\) with \(F(g)=\lambda\), since \(\lambda(\mu(v_b,v_b))\ne0\). For \(g\in K\) in that fiber, the commuting equation implies \(\lambda\mu(v_h,-)=0\) for every \(h\) centralizing \(g\) modulo \(Z\); nonsingularity forces \(v_h=0\). Hence the centralizer lies in \(K\). Section 3 gives exact descent. This is the new anisotropic-fiber step.

**Remaining cases.** If \(\dim U=2\) with square relation \(v^2=0\), choose independent \(w\) and mark \(r=vw\). For any normalized element, not necessarily a root, outside the \(v\)-line its action rank is at least three. In the nonzero \(v\)-line its rank is two, and evaluating the commuting equation on \(v\) forces the projected centralizer into the \(v\)-line, so its conjugacy index is at least \(9\cdot3=27\). For \(g\in K\) normalized, its central-shift functional on \(U\) gives a bilinear form with matrix \(\left(\begin{smallmatrix}0&1\\1&c\end{smallmatrix}\right)\), nonsingular. Thus \(M_g\le K\), so all medium elements inside \(K\) satisfy \(M_g=K\); no high normalized elements exist. If \(K/Z\) is nonabelian, its center has index at least nine and the normalization is uniform within its central preimage if nonempty, giving total medium at most \(N/81\). If abelian, every medium root has class-two centralizer. Both contradict §2.

If \(\dim U=1\), write \(\mu=\mathcal B\,r\) for a nonzero symmetric form and mark \(r\). Rank-one \(\mathcal B\) has isotropic locus its radical line; the norm and commuting equation give exact descent to that line's preimage, as in A24. For rank two, for every normalized \(g\) outside \(K\) the equation
\(\mathcal B(v_h,u)=\phi(h)\mathcal B(v_g,u)\) for all \(u\)
forces the projected centralizer into a line; its action rank is two, giving index at least 27. Inside \(K\) the same equation forces \(M_g\le K\). The center count or class-two argument just used applies. All normal medium ROOT cases are excluded; their nonroot analogues are unnecessary.

## 5. Core-contained nonnormal medium root

Let \(K\) be the core of \(M_x\), \(A=\langle x^H\rangle\). Assume \(x\in K\), so \(A\le K\), \([K,A]\le Z\). The A24 §5 classification gives \(Q=H/K\) of order 27 with block shift \(s\) and sum-zero base
\(V=\{(b_0,b_1,b_2):\sum b_i=0\}\).
The only faithful depth-two cyclic orbit modules are \(W_4\) with basis \(w_0,w_1,w_2,r\), action \(w_i\mapsto w_i+b_i r\), \(s\) cycles \(w_i\), and both fix \(r\); or \(W_3=W_4/\langle w_0+w_1+w_2-\eta r\rangle\) for \(\eta\in\mathbb F_3\). In both, \(r\in I^2W\) is radical for the invariant alternating commutator form. Choose a deep lift \(\rho\) of \(r\) and normalize \(\phi(g)\) by its commutator with \(\rho\), so \(\phi(A)=0\).

**The four-dimensional module.** Shift images have rank at least two on \(W_4/\langle r\rangle\) and conjugacy index at least three in \(Q\); hence these are low, all cubes allowed. If a normalized \(g\) projects to nonzero base \(b\), a centralizing \(h\) with base \(c\) satisfies \(c_i\phi(g)=b_i\phi(h)\). To see this, on lifts of \(w_i\) their actions add respectively \(b_i\rho+u_i z\), \(c_i\rho+v_i z\) in the class-two exponent-three additive law on \(A\); comparing the two commuting actions gives the equality. Thus the intersection of the projected centralizer with the base is contained in the line \(\langle b\rangle\). For noncentral \(b\), the projection index is at least nine, for central diagonal \(b\) at least three. If \(\phi|_K\) is surjective, commuting with \(g\) forces the central-shift functional of a centralizing element of \(K\) to kill \(r\); hence the centralizer in \(K\) is contained in \(\ker\phi|_K\). Independently the rank-one action on \(A/Z\) gives a factor three within this kernel because \(\phi(A)=0\). The resulting index is at least nine in \(K\), so all nonzero base elements are low. If \(\phi|_K=0\), the diagonal cannot be normalized, since \(\phi\) factors through \(Q\) and kills its derived subgroup; noncentral base elements still have index at least \(9\cdot3\). For normalized \(g\in K\), its central-shift functional with value 1 on \(r\) has nine distinct base translates, because the base changes its values on \(w_i\) by all sum-zero triples. Thus its index is at least nine, with no high elements. All medium elements lie in the identity fiber, at most \(N/27\) by uniform normalization. Section 2 excludes \(W_4\).

**The three-dimensional module.** Assume, for contradiction, every medium root on every deep plane is core-contained. At least one medium root exists, otherwise the low-only inequality suffices even with high nonroots. Normal and \(W_4\) cases are already excluded. Choose one \(W_3\) and switch to its radical lift \(\rho\). If a new-plane normalized medium root \(g\notin K\) exists, the invariant image of \([A,g]\) in \((A\cap A_g)/Z\), \(A_g=\langle g^H\rangle\), contains \(r\): for nonzero base this follows directly from the action, and for a shift its image modulo \(\langle r\rangle\) is nonzero (the regular length-two quotient); a further base difference then hits \(r\). Since \(Z\le A_g\), this means \(\rho\in A_g\). The global assumption and earlier exclusions force \(A_g/Z\) to be a \(W_3\), whose fixed space is precisely its radical line. But \(\rho Z\) is fixed by \(H\) since it is deep, so \(\rho\) centralizes \(g\), contrary to normalization. All medium roots therefore lie in \(K\).

For normalized \(g\in K\), its central-shift functional again has nine base translates (the base acts as the full dual on the two-dimensional quotient). If its conjugacy index is nine, equivariance of \(gZ\mapsto\ell_g\) and equality of orbit sizes show that \(K\) centralizes \(gZ\), so \(M_g=K\). If \(K/Z\) is nonabelian the center index is at least nine, giving \(h\le N/(27\cdot9)=N/243\); the sparse bound applies without needing to bound high nonroots. If abelian all such medium centralizers have class at most two, and the low-only bound applies. If the normalization vanishes on \(K\) there are no medium roots. This contradiction proves that some normalized medium ACTUAL ROOT on some deep plane is noncore-contained.

## 6. Noncore medium root

Take such a root \(x\), \(A=\langle x^H\rangle\), \(K=\operatorname{core}_H(M_x)\), \(Q=H/K\). The A15 §§2–4 structural reduction gives \(A/Z\) class two and exponent three with derived order three, \(D=A'\) elementary abelian of order nine in \(\gamma_3(H)\), and \(U=A/D\) of dimension two or three with regular cyclic block-shift quotient. If \(A\) has class two the norm argument of A15 §3 already gives \(a(H)=0\), independent of the ambient order. For clarity, the index-three block preimage fixes \(A/D,D\), and the additive norm \(x+x^y+x^{y^2}\) for an external root \(y\) is an extra central root of \(C_P(y)\) independent of \(Z\): it is fixed by the centralizer, since differences on \(A\) lie in \(D\), on which the norm vanishes. The marked recurrence for \(D\) vanishes. Thus assume \(A\) class three. Then \(Q\) is the order-27 sum-zero-base group and \(P=AK\) is its index-three base preimage.

### 6.1 Two-generator closure

Here the Director's §§2–3 exact group identities apply: choose \(d\in D\setminus Z\) as in that manuscript, normalize on \(d\), write \(R=P/A,\ J=H/A\). For every normalized element of any cube,
\[
[H:M_g]=
\begin{cases}
9[R:C_R(gA)]&g\in P,\\
9[J:C_J(gA)]&g\notin P.
\end{cases}
\]
For a medium element, \(L_g/Z\cong R\), because \(L_g\subset P\), \(A\cap L_g=Z\) and the orders coincide. Normalization is surjective on \(A\), so the normalized fibers over \(J\) are uniform. These exact identities are stronger than an upper bound on the medium fraction and avoid the earlier square-plus-five-only count.

If \(R\) has class at least three, its center and that of \(J\) have index at least 27 (center index at most nine implies class at most two for a 3-group: its central quotient is abelian). In \(P\), medium requires \(gA\in Z(R)\), outside \(P\) it requires \(gA\in Z(J)\). The fraction inside \(P\) is at most \(1/27\); the fraction outside is at most \(1/27\) as well, since either \(Z(J)\subset R\) or its outside cosets occupy two thirds of \(Z(J)\). No highs exist and total medium is at most \(N/27\). If \(R\) is nonabelian of class two the same argument gives at most \(N/9\), and every medium \(L_g\) has class at most three by the quotient identity, so use \(M=3\). If \(R\) is abelian all medium \(L_g\) have class at most two. Section 2 excludes all possibilities.

### 6.2 Three-generator closure

Use the exact A15 §6 coordinates. In additive notation
\(A_1=[A,H]=\langle u,d,r,z\rangle\) is abelian, \(A_2=\langle d,r,z\rangle\) elementary, \(r\in Z(A)\) noncentral in \(H\) and deep, \(u\) projects nontrivially to \(Q'\). For any \(g\),
\[
u^g=u+\lambda(g)d+\mu(g)r+\beta(g)z,\quad
d^g=d+\lambda(g)z,\quad r^g=r+\nu(g)z.
\]
The maps \(\lambda,\mu,\nu\) are characters, \(\lambda|_K=0\), \(\lambda|_V\ne0\) kills the diagonal, \(\ker\mu=P\), \(\nu|_A=0\), \(\nu\ne0\). Comparing commuting actions on \(A_1\) gives
\(\mu(g)\nu(h)=\mu(h)\nu(g)\) whenever \(g,h\) commute modulo \(Z\).
Normalize \(\nu(g)=1\) on the \(r\)-plane.

**Case \(\nu|_K\ne0\).** Normalization is uniform on the 27 \(K/Z\)-fibers. The central-shift image of \(K\) in \(\operatorname{Hom}(U,\mathbb F_3)\) is full: a functional nonzero on the norm of the regular cyclic module generates the cyclic dual. For any shift image \(g\), commuting with it forces the central-shift functional on \(K\) to be invariant under the cyclic shift, giving index at least nine in \(K\), and its quotient conjugacy index is at least three. All shifts are therefore low, even arbitrary-cube nonroots. For \(g\in P\), the displayed commuting equation forces \(M_g\subset P\). With nonzero base image \(b\), the \(A\)-conjugacy orbit modulo \(Z\) has three elements \(g(D/Z)\), so \([H:M_g]\ge9\). If medium this is the entire \(P\)-orbit, hence \([K,g]\le D\). Because the central-shift actions of \(K\) commute with each other and the inner actions of \(A\), \([K,g]\) centralizes \(A\), so lies in \(D\cap C_H(A)=Z\). Write \(g=ak\). Each nonzero base fiber thus permits medium only if \(kZ\in Z(K/Z)\), with uniform normalization on that center preimage if nonempty (since \(\nu(A)=0\)). The only possible high nonroots are in the identity fiber.

- If \(K/Z\) has class at least three, its center index is at least 27. In the identity fiber, a high or medium \(g\in K\) has conjugacy index in \(K/Z\) at most three, since \(M_g\le P\), \([H:P]=3\). Any such element centralizes \((K/Z)'\) (a centralizer of index at most three contains the derived group). This centralizer of the derived group is proper in class at least three, so the normalized high-plus-medium count in this fiber is at most \(N/81\). Nonzero base fibers contribute at most \(8N/729\). Thus \(h+q+t\le17N/729\), and \(96(17/729)<4\) yields §2.
- If \(K/Z\) is nonabelian of class two, \(P/Z\) has class at most two because it is the product of the commuting factors \(A/Z,K/Z\). Every medium \(L_g\subset P\) has class at most three. Nonzero base fibers contribute at most \(8N/243\); the identity fiber has \(N/27\) elements. Thus \(18(h+q)+72t\le18(8N/243)+72(N/27)=88N/27<4N\).
- If \(K/Z\) is abelian, again \(P/Z\) has class at most two. Moreover every normalized root with nonzero base image has \(L_g\) of class at most two. Indeed \(P'\le D\); if \(\lambda(g)\ne0\), \(D\cap C_H(g)=Z\). If \(\lambda(g)=0\), its nonzero base image is diagonal; commuting actions of \(g,h\) for \(h\in L_g\) force their inner components in \(A/Z\) to have zero alternating pairing, so \(b_h\) lies on the same line as \(b_g\) (the base's alternating form is nondegenerate of dimension two). Hence \(\lambda(h)=0\) and \(L_g\) centralizes \(D\), giving class at most two. Therefore exceptional medium roots \(h\) and high nonroots \(t\) can occur only in the identity fiber, \(h+t\le N/27\); the last §2 inequality with \(M=3\) applies.

**Case \(\nu|_K=0\).** All normalized elements project to shifts, with \(\mu(g)=\mu_0\ne0\) fixed. Their quotient conjugacy index is three. Conjugation by \(u\) gives three distinct cosets in their fiber, since the nonzero image of \([u,g]\) modulo \(Z\) spans \(\lambda(g)d+\mu_0r\), and \(u\) projects to \(Q'\). Thus all indices are at least nine. If medium, the whole fiber orbit has size three, so \([K,g]\le E_{\lambda(g)}=\langle Z,\lambda(g)d+\mu_0r\rangle\). This deep plane is normal and centralized by \(K\). In each normalized fiber \(\lambda(g)\) is constant. The condition places \(g\) in \(C_H(K/E_{\lambda(g)})\), so the permitted fraction within the fiber is at most the reciprocal of the center index of \(K/E_{\lambda(g)}\).

If all these quotients have class at least three the medium count is at most \(N/27\). If all are nonabelian and one has class two, \(K\) has class at most three, since \(\gamma_3(K)\le E_\lambda\subset Z(K)\). The subgroup \(A_1K\) has class at most three (\([A_1,K]\le Z\), \(A_1\) abelian), and every \(L_g\) lies in \(A_1K\), the preimage of \(Q'\): the projected centralizer intersected with \(\ker\nu\) is contained in \(Q'\). Thus \(M=3\), total medium at most \(N/9\). If any quotient is abelian, \(K'\le E_\lambda\subset Z(K)\), and \(A_1K\) has class at most two. The low-only bound applies. This exhausts the noncore cases.

Every case contradicts the counterexample's valuation. The proof is conditional on the pinned prior inputs, and its finite auxiliary checks are not a formalization of the group-theoretic argument. In particular exact descent excludes the band, not necessarily every magnitude at or above \(3^{k^2+7}\). No change is made to the original-problem verified-solution count.
