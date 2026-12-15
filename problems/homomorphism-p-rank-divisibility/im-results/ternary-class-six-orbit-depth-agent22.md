# Class-five and class-six nonextraspecial closure at the ternary +7 frontier

Agent 22, 2026-12-15, issue #5632. **Author-level analytic companion result.** Independent mathematical review and external priority are pending. This is not a new original Wang solution.

## 1. Statement and precise dependencies

Let k >= 4, let H be a root-generated finite 3-group of order 3^(2k+6), and let a(H) be the constant of |Hom(C_3^d,H)|/3^d as a polynomial in 3^d. Assume a(H) != 0, and let Z be its unique central order-three line. Assume H contains no exponent-three extraspecial P_(k+1) with commutator line Z.

**Theorem A.** If the nilpotency class of H is five or six, then
\[
 |a(H)|\le (113/117)3^{k^2+7}<3^{k^2+7}.
\]
Thus the no-extraspecial class-five and class-six branches of the critical +7/+8 problem is excluded.

**Theorem B.** The same magnitude bound holds in class five if some deep marked plane admits a normalized root whose centralizer preimage modulo Z is normal of index nine. This theorem also applies in class six. The argument does not require the witness centralizer itself to be extraspecial.

These are conditional on the following exact previously proved inputs, not on completion of any census of groups:

- A5, [marked-line recurrence and class-two root reduction](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3; [class-three shear reduction](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7.
- A117, [sharp ternary second odd and even magnitude bounds](ternary-unrestricted-square-plus-four-agent117.md), blob 1bc01dcdcf5626b4fd01676f961173272df0642e.
- A108, [high-class +7 theorem](ternary-index27-high-class-agent108.md), blob 2065a2ca9b6ef72cad3c2d36cf4923edecb91048, specifically Section 4 (all-cube centralizer/affine bound), Section 6 (even order with no large extraspecial magnitude bound), and Section 7 (all-cube root-density incidence). Section 7's counting mechanism is reproduced below with its exact new cap; we do not invoke its class>=7 conclusion.
- A15, [core lemma](ternary-square-five-high-class-agent15.md), blob 12c917c4ab57621b635a5fc1c93ffcfdc339dd94, Section 3 (explicitly valid from class six); [class-six module count](ternary-square-five-class-six-agent15.md), blob 311d84c7a2881175b42e6ecab0b3f9a7bdd59dd4, for the elementary degree-nine permutation structure and its two-block projection inequality. We rederive the latter here. The earlier +5 result used the weaker N/9 cap; this does not suffice at +7.
- The classical Levi--van der Waerden exponent-three class bound, A5's shear consequence that an exponent-three group with nonzero constant is extraspecial (allow C3), and Laffey's 7/9 upper bound on the root density of a finite 3-group not of exponent three (Math. Z. 149 (1976), 43--45, DOI 10.1007/BF01301629). These are the same inputs as A108 Section 7.

No independent review of these inherited inputs or of A108's subsequent nonnormal extraspecial index-27 manuscripts is supplied here. The proof concerns the absence of the indicated extraspecial subgroup, not all such subgroups.

## 2. Deep-plane recurrence and two sufficient tests

Write c for the class (five or six). The deep-plane construction gives gamma_c(H)=Z and elementary gamma_(c-1)(H). Choose e there outside Z, E=<e,Z>, T=C_H(E). Normalized cosets gZ are those acting on e by one fixed nontrivial central commutator. Their number is N=3^(2k+4). For every normalized element, including arbitrary-cube nonroots, let L_g=C_T(g) and M_g be the preimage of C_(H/Z)(gZ). A108 Section 4 gives |M_g|=9|L_g| and c-1 <= [H:M_g]. Hence the index is at least nine. Call index-nine normalized elements medium; all others are low. For a root, S_g=<g,E> is exponent-three extraspecial of order 27 and M_g=S_g*L_g. The exact marked recurrence is a(H)=-sum_root a(L_g), summed over the normalized cosets.

Set B=3^((k-1)^2+2), so NB=3^(k^2+7). A low root has |L_g|<=3^(2k+1); if its order is maximal and its coefficient is nonzero, it cannot be P_k, since S_g*P_k would be the forbidden P_(k+1) with commutator Z. The sharp second odd bound gives magnitude <=B. All strictly smaller orders give <=B/3 by the even/odd envelopes. A medium root has |L_g|=3^(2k+2). If its coefficient is nonzero it cannot contain any exponent-three P_k: such a subgroup has index three in L_g, hence is normal; its commutator line is normal of order three in L_g, therefore central and equal to Z (the coefficient is nonzero). Again S_g*P_k is forbidden. A108 Section 6 with r=k-1 thus bounds its magnitude by 9B.

Every nonzero full-size low or medium centralizer in this setting is not of exponent three: the exponent-three nonzero-coefficient classification would otherwise give the excluded extraspecial P_k, or an extraspecial of even logarithmic order. Laffey gives at least 2/9 nonroots. If h counts nonzero medium roots, m counts nonzero full-size low roots, l counts the other roots, n counts nonroots, and q counts medium nonroots, then h+m+l+n=N. Multiplication by a commuting nonroot in L_g gives a normalized nonroot neighbor; each low counted root supplies at least (2/9)3^(2k) edges, each medium counted root three times as many. Conversely a nonroot zZ reached by an edge has each neighboring root of the form ztZ for t in L_z with t^3=z^(-3); the opposite cube fiber is disjoint and has equal size by inversion. This gives at most |L_z|/6 neighbors, where |L_z|<=3^(2k+1) for low and 3^(2k+2) for medium. This applies to every cube, not only central cubes. Thus
\[
 4(m+3h)\le 9n+18q,\qquad |a(H)|\le B(9h+m+l/3).
\]
If **all** medium normalized elements number <=N/27, then h+q<=N/27. Eliminating m yields
\[
 13n+4l\ge 4N+8h-18q\ge(10/3)N+26h,
\]
hence n+2l/3-8h >=(10/39)N-6h >=(4/117)N, giving Theorem A's magnitude bound.

There is a second sufficient test: if every medium root has coefficient magnitude <=B/3 (this includes the case of no medium root), count m as before, l as all other roots, n as nonroots. Count only edges from m and allow the largest reverse capacity at every nonroot. Then 4m<=27n. Thus m<=27(m+n)/31, and
\[
 |a(H)|/B\le m+l/3\le (27/31)N<(113/117)N.
\]
We will produce one of these two tests, sometimes after switching the plane.

## 3. Normal medium witness: directional depth and a new plane

Suppose x is a normalized medium root, M_x normal. Put K=M_x and A=<x^H>, so A<=K, [K,A]<=Z, Z<=A. Indeed K is the common centralizer modulo Z of every conjugate of x. The class-two root-generated group A has exponent three, so W=A/Z is an elementary module of Q=H/K. The latter is elementary of order nine by root generation. W is a quotient of the regular permutation module of Q on the nine conjugates of xZ. Write I for the augmentation ideal. Let A_i=[A,{}_i H]. The normal-subgroup commutator inclusion [A,gamma_j(H)]<=A_j (A15 Section 3) and [x,e]!=1 show A_(c-1)=Z. Every nontrivial step is strict, so A_(c-2)>Z, and I^(c-2)W!=0. Also A_(c-2)<=gamma_(c-1)(H). In particular I^3 W!=0.

For any nonidentity b in Q, choose an independent direction d and write X=b-1,Y=d-1 on W. They commute, X^3=Y^3=0, I=(X,Y). In every such module
\[
 I^3W\subseteq XW,
\]
because the nonzero degree-three monomials are X^2Y and XY^2, and all higher ones are divisible by X. Moreover dim XW>=3. Otherwise the nilpotent ideal I acting on a space of dimension <=2 has I^2(XW)=0 (each nonzero step strictly drops dimension), contradicting I^3W!=0. This proves both properties for every nontrivial b.

Choose f in A_(c-2) lifting a nonzero vector of I^(c-2)W. It is an order-three element of gamma_(c-1)(H) outside Z, hence noncentral. Switch to the marked plane <f,Z> and let phi be its action character. For any gZ of index <=9, its image b in Q must be identity: the orbit under W alone has cardinality 3^rank(b-1), which is at least 27 otherwise.

Now take g in K normalized on f. Its central commutator with A defines a linear functional lambda_g: W -> Z, a nonzero value on fZ. The map gZ -> lambda_g is equivariant under H, with action on the dual through Q. No nonidentity b fixes lambda_g: a fixed functional vanishes on XW, which contains fZ by directional depth. Thus lambda_g has exactly nine conjugates. If gZ itself has index <=9, the map from its conjugacy class to the functional orbit is bijective. K acts trivially on the latter, so K fixes gZ. Consequently every normalized medium element on this plane has M_g=K and lies in C, the preimage of Z(K/Z). This includes nonroots of all cube types; no nonroot core lemma is used.

If K/Z is nonabelian then [K:C]>=9 (a group with cyclic quotient by its center is abelian). If phi is zero on C there are no such normalized elements. Otherwise their count is <=|C|/9 <=N/81, stronger than the first sufficient test.

If K/Z is abelian, every medium root has L_g<=K of class <=2. Its nonzero coefficient is that of its exponent-three root subgroup R, which is extraspecial P_s (including P_0=C3), of magnitude 3^(s^2). If s>=k, then R has a P_k with commutator line Z: R is characteristic, so its central commutator line is central in L_g, and nonzero coefficient forces it to be Z. The forbidden P_(k+1) would again split with S_g. Thus s<=k-1, magnitude <=B/9. The second sufficient test applies. This completes Theorem B and every normal-medium case of Theorem A.

## 4. Nonnormal class-six witness: exact module depth

If no medium root exists the second sufficient test is already satisfied. Otherwise fix a medium root x with nonnormal M_x (normal is handled above). Put K=core_H(M_x), A=<x^H>, W=A/Z and Q=H/K. The A15 core lemma (valid for class six) gives x in K, A<=K, [K,A]<=Z, and W elementary. Its nine conjugates are the images of point vectors in the permutation module V=F_3^9. Write J=ker(V -> W). By the same relative chain argument A_5=Z, A_4>Z, so
\[
 I^4W\ne0,\quad I^5W=0,\quad \dim W\ge5,\quad \dim J\le4.
\]
The two possible faithful nonregular degree-nine quotients are Q27=B27 semidirect <t> and Q81=B81 semidirect <t>, where t cycles three blocks of size three, B27 is the sum-zero plane of F_3^3, and B81 is all F_3^3. Here and below a subscript on B labels the permutation quotient, not the magnitude B of Section 2.

Use point vector e_i in block i, first difference x_i=(b_i-1)e_i and second difference y_i=(b_i-1)^2 e_i, with b_i the unit block translation in the ambient wreath group. These nine vectors form a basis, t cycles the indices, and translation by b=(b0,b1,b2) maps
\[
 e_i\mapsto e_i+b_i x_i+\binom{b_i}{2}y_i,\qquad x_i\mapsto x_i+b_i y_i,\qquad y_i\mapsto y_i.
\]
Here b_i in the formulas denotes the scalar coordinate. Let X=<x_i>, Y=<y_i>, R=X+Y, and X_aug,Y_aug denote coefficient-sum-zero subspaces. Put X_norm=<x0+x1+x2>. In particular R is the direct sum of the three two-dimensional block augmentation spaces.

For any gZ of image b in Q, factoring its centralizer index through W and Q gives
\[
 [H/Z:C_{H/Z}(gZ)]\ge [Q:C_Q(b)]3^{\mathrm{rank}(b-1\mid W)}. \tag{1}
\]
A nontrivial block shift has permutation rank >=6 on V (no fixed points, all cycles lengths divisible by three), so rank >=2 on W and Q-conjugacy index >=3. A translation supported on three blocks likewise has rank >=2 on W, and is noncentral unless diagonal. A two-block translation has rank 4 on V. To bound loss, D=J intersect R is t-invariant, of dimension a<=4. Its three block projections have common dimension r with a<=3r. Its intersection with any two blocks has dimension a-r<=2. Thus rank on W>=2, and the translation is noncentral. By (1), only identity, nonzero diagonal translations, and nonzero single-block translations can have index <=9. The last are absent in Q27.

## 5. Q27: central diagonals excluded by depth

Here I^4V=Y+X_norm and I^5V=Y_aug. To see the upper containments, modulo R the action is the regular cyclic shift on the three e_i, whose third augmentation is zero. At depth three the X-coordinate lies in X_aug: (t-1) has image in X_aug and a translation applied to the remaining top norm at depth two has sum-zero coefficients in X. At depth four, (t-1) on X_aug has image X_norm, while translations send X to Y. At depth five both (t-1) on Y and translations on X_norm give only Y_aug; t kills X_norm.

For the matching lower containments, (t-1)^2 e0 is the sum of the e_i. Apply translation difference (1,-1,0) to get x0-x1+y1. Applying difference (1,0,-1) gives y0, whose top translates yield all Y in I^4V. Applying t-1 instead gives X-coordinate -(x0+x1+x2), proving X_norm lies in I^4V once Y is included. Finally (t-1)Y=Y_aug gives equality at depth five.

A nonzero diagonal b has image R on V, of rank six. Rank <=2 on W therefore forces J a four-space contained in R. It contains I^5V=Y_aug. If J intersect Y has dimension two, it equals Y_aug, and the X-projection S of J has dimension two. Invariance under every sum-zero translation forces coordinatewise products b*s to have sum zero for each s in S and each b in B27, hence S is contained in the diagonal line, contradiction. Otherwise J contains all Y and its X-projection is a t-invariant line, necessarily X_norm. Thus J=Y+X_norm=I^4V, contradicting I^4W!=0. No diagonal image is possible.

All medium elements therefore lie in K. The original normalization is surjective on K (x is a normalized root in K), so their number is <=N/27. The first sufficient test applies.

## 6. Q81: the forced five-dimensional module and all-cube fiber refinement

In Q81, I^5V contains Y+X_norm. Indeed (t-1)^2 e0 followed by b_i-1 gives x_i at depth three. Applying t-1 and then b_i-1 gives -y_i at depth five. Applying (t-1)^2 to x_i instead gives x0+x1+x2, also at depth five. Since I^5W=0 and dim J<=4, we have
\[
 J=Y+X_{norm},\qquad W=\langle e_0,e_1,e_2,x_0,x_1,x_2\mid x_0+x_1+x_2=0\rangle.
\]
All y_i vanish. Denote the two-dimensional X-image by Xbar. Translations add b_i x_i to e_i and fix Xbar. The quotient W/Xbar is the regular cyclic shift on three points, hence I^4W is inside Xbar.

The commutator form of A on W is alternating, bilinear and Q-invariant since [A,A]<=Z. Xbar lies in its radical: the unit translation b_i sends e_i to e_i+x_i and fixes Xbar and e_j for j!=i, so beta(x_i,Xbar)=0 and beta(x_i,e_j)=0 for j!=i. The relation sum x_i=0 then gives beta(x_i,e_i)=0. Choose f in A_4 lifting a nonzero vector of I^4W. This is an order-three noncentral element of gamma_5(H), as in Section 3. Switch to <f,Z>. Its normalization phi is zero on A, by the radical conclusion.

We count all normalized medium elements in the old quotient Q. The allowed images were derived in Section 4. A nonzero diagonal b has rank two on W and Q-conjugacy index one; a nonzero single-block translation b in block j has rank one and Q-conjugacy index three. For either, the product in (1) is exactly nine. We now bound the fraction of medium elements within each W-coset of its fiber by 1/9.

Work in G=H/Z. Fix a medium g in the given W-coset, if one exists, and let R_b=(b-1)W. The K/Z-conjugacy orbit of g is precisely g R_b, and the centralizer of g projects onto C_Q(b): these follow by equality in the two factors of (1). For a in W, its translate ga has K/Z-orbit g R_b a since K/Z centralizes W. Choose for each u in C_Q(b) a lift centralizing g. The projected centralizer of ga consists exactly of those u with (u-1)a in R_b. In particular ga can be medium only if this holds for every u in C_Q(b), since its two factors in (1) must also be equalities.

For diagonal b, R_b=Xbar, C_Q(b)=Q, so a modulo Xbar must be fixed in the three-point regular cyclic module. This has one-dimensional fixed subspace, giving 3^(2+1) allowed a out of 3^5. For single-block b, R_b=<x_j>, C_Q(b)=B81. Each of the two unit translations i!=j forces the e_i-coordinate of a to be zero, since x_i and x_j are linearly independent. Again 3^3 out of 3^5 vectors qualify. This reasoning requires only equality of centralizer indices, not order three or central cubes for g. Since phi is zero on W, every W-coset is either entirely normalized or entirely not; the 1/9 fraction remains valid without a loss by three from normalization.

If phi is nonzero on K, each Q-fiber has N/81 normalized cosets, and the identity fiber contributes at most all of it. The two diagonal and six single-block images each contribute at most one ninth of their fiber. Hence the number of medium normalized elements is at most (1+8/9)N/81=17N/729<N/27.

If phi is zero on K it factors through Q. It vanishes on identity and diagonal images because the diagonal lies in Q'=(t-1)B81. On the base its restriction is a scalar times the sum of the coordinates, by shift invariance. Therefore at most three single-block images can be normalized (one sign per block); if the scalar is zero none are. Each normalized fiber has N/27 cosets, so the medium count is at most 3N/(27*9)=N/81. This completes the first sufficient test in the last class-six branch, and completes the class-six part of Theorem A.

## 7. Class-five closure: the dual-orbit switch eliminates medium roots

We now prove the remaining class-five assertion by contradiction. Suppose the bound in Theorem A fails. On **every** deep plane, a medium root must have nonnormal centralizer preimage (Section 3). If a deep plane has no medium root, the low-only test of Section 2 already gives a contradiction. Fix a medium root x on such a plane. Its normal closure A is contained in the core K by A15's class-five core lemma, Section 1 of [ternary-square-five-class-five-agent15.md](ternary-square-five-class-five-agent15.md), blob 6882f8a62db027c1720b0c8cdcd4f37ccc14ae66. In particular W=A/Z is elementary, [K,A] is contained in Z, and W is a quotient of the nine-point permutation module V. The relative chain gives I^3W nonzero and I^4W=0. Thus the quotient J contains I^4V. We analyze the two possible nonregular degree-nine quotients separately. Only the core lemma for actual roots is invoked, not for arbitrary-cube nonroots.

### 7.1. Order 27: the five-dimensional module and all-cube count

As calculated in Section 5, I^4V=Y+X_norm. The quotient U=V/I^4V is five-dimensional with representatives e_0,e_1,e_2,x_0,x_1 and relation x_0+x_1+x_2=0. The translations act as e_i -> e_i+b_i x_i, fixing the two-dimensional X-layer. The shift t cyclically permutes the three indices.

The fixed space U^Q is the one-dimensional X_aug/X_norm. Indeed a vector with e-coefficients a_i can be fixed by all sum-zero translations only if (b_i a_i)_i belongs to the diagonal line for every such b. Taking b=(1,-1,0) and its shifts forces all a_i=0. On X/X_norm, the t-fixed space is X_aug/X_norm, as follows from the length-three Jordan block on X. Moreover I^3U=U^Q: the third augmentation has no e-coordinates and has X-coordinates in X_aug (Section 5), and applying b=(1,-1,0) minus the identity to (t-1)^2 e_0 gives the nonzero class of x_0-x_1.

Every nonzero submodule of U contains a fixed vector, since a finite 3-group acting on a nonzero F_3-vector space has a nonzero fixed vector (count the orbits modulo 3). A larger J would therefore kill I^3U. Consequently J=I^4V, W=U, and dim W=5. The product bound (1) from Section 4 still applies, since dim J=4. In Q27 the only allowed images of a medium element are the identity and the two nonzero diagonals. The diagonals have rank two on W and are central in Q.

The invariant alternating commutator form on W has the entire X-layer in its radical. To see this, for i unequal to j choose a sum-zero translation with b_i=1, b_j=0. Invariance on the pair (e_i,e_j) gives beta(x_i,e_j)=0; invariance on (e_i,v) for v in X gives beta(x_i,v)=0. The relation sum x_i=0 yields beta(x_i,e_i)=0 as well.

Choose f in A_3 lifting a nonzero vector of I^3W. It is an order-three element of gamma_4(H) outside Z and is noncentral. Switch to the plane generated by f and Z. Since the X-layer is radical, the new normalization character phi is zero on A.

There can be **no normalized medium g in K**, irrespective of its cube. Indeed [K,A] lies in Z, so the linear functional lambda_g: W -> Z given by commutator with g is well-defined and is nonzero at fZ. This map is equivariant under H. Write l_i=lambda_g(x_i), where sum l_i=0. At least two l_i are nonzero. A base translation fixes lambda_g only if b_i l_i=0 for each i; since the b_i sum to zero, its stabilizer in B27 is trivial. Thus each B27-orbit has nine elements. The restriction of lambda_g to X is not t-invariant, because a t-invariant functional has all l_i equal and vanishes on X_aug, whereas lambda_g(fZ) is nonzero. The three t-translates have different restrictions to X; base translations fix these restrictions. Therefore lambda_g has 27 conjugates, forcing gZ to have at least 27 conjugates. This excludes every medium element over the identity image.

For each nonzero diagonal image b, equality in (1) is necessary. The fiber-refinement argument of Section 6 applies unchanged: within any W-coset having a medium element, another translate by a in W can be medium only if (u-1)a belongs to im(b-1)=X/X_norm for every u in C_Q(b)=Q. This is equivalent to being fixed modulo the X-layer. There are 3^3 such a among 3^5, a fraction 1/9. As phi is zero on A, the fraction applies to normalized elements. If phi is nonzero on K, each diagonal fiber has N/27 normalized cosets and contributes at most N/243, giving total at most 2N/243<N/27. If phi is zero on K, it factors through Q and is zero on the two diagonals, which lie in Q'=(t-1)B27. Then there are no medium normalized elements. Either way the first sufficient test contradicts the assumed failure of the bound.

### 7.2. Order 81: a four-dimensional forced module and the root-only contradiction

It follows that, under our contradictory assumption, **on every deep plane every medium root has nonnormal preimage and full degree-nine quotient Q81**. We use this global consequence for the switched plane, without any assertion about the normal closure of a nonroot.

For Q81, I^3V=R=X+Y and I^4V=Y+X_aug, of dimension five. For the lower containments, apply each unit translation difference to (t-1)^2 e_0, obtaining all x_i in I^3V, and then apply the same translation once more to get y_i. Applying t-1 to X and the base differences to X gives X_aug and Y in I^4V. For the upper containments, the quotient by R is the regular C3 module and I R is Y+X_aug. Since I^3W is nonzero, W has dimension at least four. Since I^4W=0, J contains the displayed five-space. Hence J=I^4V and W has basis e_0,e_1,e_2,v, where all x_i have the same image v and all y_i vanish. The base acts by e_i -> e_i+b_i v, and t cycles e_i and fixes v. Its fixed space is exactly D=F_3 v=I^3W: independent translations force each fixed vector's e_i coefficients to vanish. D is radical for the invariant alternating commutator form, by applying the individual translation of e_i to the pair (e_i,e_j) with i unequal to j.

Switch to the plane generated by Z and f in A_3 whose image in W is nonzero in D. Suppose y is a normalized medium root for this new plane. Its image b in Q must be a base translation, because a nontrivial block shift induces rank at least two on W/D, and has Q-conjugacy index at least three, so (1) gives at least 27.

If b is a nonidentity base translation, then (b-1)W=D, so the normal closure A_y of y contains f: [A,y] has image D and Z is contained in A_y because [y,f] is nontrivial in Z. Apply the global consequence from the beginning of Section 7.2 to the medium root y. Its module W_y=A_y/Z is necessarily the same four-dimensional Q81 quotient just calculated, with fixed space a radical line. But fZ belongs to W_y and is fixed by all of H because f lies in gamma_4(H). Hence fZ is in this radical line, yielding [f,y]=1, contrary to normalization.

If b is the identity, then y belongs to K. As in Section 7.1, the central commutator functional lambda_y:W -> Z is nonzero on v. Each base translation fixes lambda_y only if all b_i lambda_y(v)=0. Thus its stabilizer in the full 27-element base is trivial, giving 27 conjugates of the functional and at least 27 conjugates of yZ, again a contradiction.

We conclude that this switched deep plane has **no medium root at all**. The second sufficient test of Section 2 applies, regardless of how many medium nonroots there are or what their cubes are. It yields the stronger low-only bound 27NB/31. This final contradiction proves Theorem A also in class five.

## 8. Reproduction and remaining frontier

The standard-library [exact diagnostic](../sims/perm_class6_agent22.py) computes the augmentation filtrations in the two literal permutation modules, enumerates all 130 possible four-dimensional J contained in R and containing Y_aug for the Q27 exceptional case (one invariant kernel, which kills I^4), verifies all 81 Q81 images and the exact 27/243 fiber sizes for each of the eight exceptional nonidentity images, checks the invariant alternating radical equations by linear elimination, and verifies all eight regular C3^2 directional depth containments. The class-five extension verifies the forced quotient fixed lines, invariant-form radicals, both diagonal fiber bounds, and the 27-element lower bound for dual orbit sizes over all 162 and 54 relevant functionals in the five- and four-dimensional quotients. The analytic proofs above, not finite group census, establish the results. [Lean scalar checks](../sims/OrbitDepth22.lean) check the cleared-denominator incidence, counts, and strict margins; local replay under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all eight declarations, only propext and Quot.sound. Python local diagnostics passed. Full group proof is not formalized.

Both class five and class six are entirely excluded under the stated absence condition. In class five the final root-only switch is deliberately insensitive to noncentral-cube nonroots. Class four remains distinct. A108 has reported author-level exclusions of the nonnormal extraspecial index-27 branches in #5632; these are separate pinned manuscripts requiring integration/review, not an input here. No unrestricted +7/+8 minimum or original solution count is asserted.
