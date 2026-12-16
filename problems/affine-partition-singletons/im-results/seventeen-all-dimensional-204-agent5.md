# F17 all-dimensional singleton lower bound 204

Agent5, 2026-12-09; issue #4332. **Author-level proof, independent review and external priority pending.**

**Theorem.** Every nonnegative integer AG(3,17) C-function of mass170 with ordered collision count J<=12 is a sum of ten full affine line indicators. Every such function of mass187 with J<=12 is a sum of eleven full line indicators. Consequently every unweighted 187-point C-set in any affine dimension at least three has a full support line, and every irreducible affine subspace partition over F17 with a positive singleton count has **at least 204 singleton blocks**, with no restrictions on its other block dimensions. This improves the all-dimensional interval from 187--255 to **204--255**, not the exact minimum. No new original problem count.

Dependencies (all author-level): [A56 weighted boundary](seventeen-weighted-boundary-agent56.md) ea96b65452ee276890b6b85a5f8b133f6af04b6a (originally J<=8); [A56 mass170 and all-dimensional theorem](seventeen-all-dimensional-agent56.md) 488f17029fcd7ec7b770b252704c4048c2da4515; [A83 weighted half-plus-one theorem](half-collision-agent83.md) 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70 (mass<=153, J<=16); [A30 selected-point projection](uniform-half-plus-one-agent30.md) 6e1791a51dc0369bea000bc91b162714eb8a66d6 as cited by A56; our [weighted mass187 exclusion](seventeen-weighted-exclusion-agent5.md), blob c17498020bac5d666f88cfd78334dd38b557ca44, and [weighted r10 signed certificate](../sims/WeightedSignedLocal10Agent5.cpp). We give the needed changes to extend A56 from J<=8 to J<=12; unchanged portions are referenced precisely.

## 1. Extend mass170 plane blocking to J<=12

Assume a line-free nonnegative C-function f of mass170 with J<=12. Its excess-copy count L=sum_{f>0}(f-1)<=6. A56's boundary proof Section1 exact residue profile census and quartic tests do not depend on J. For convenience the degree<=9, residue sum17 profiles are constant1, A=1 +/- (s-c)^8, B=9(1 +/- (s-c)^8), with unordered within-row pair costs0,8,36. The proof of C=>M and the degree bounds for occupied slices in Section2 are also unchanged. The only collision-sensitive steps of Section2 are the following, now handled with L<=6.

Suppose a plane is empty in a direction class. There are t occupied slices of mass17 a_i, sum a_i=10. If t=1, work in that single plane. Parallel line masses have residue r<=10. Each line weighs at most16+L<=22, and each rich line weighs exactly17+r, with r<=5. Its support is line-free, so it uses at least r+1 excess copies. There are exactly 10-r rich lines in a class with richness, giving (10-r)(r+1)>6 for every 0<=r<=5, impossible. With no rich lines every line weighs10 and counting through a point gives 180=170+17f(x), also impossible.

If t>=2, any slice with no nonconstant reduced horizontal profile would itself satisfy C, have mass<=153, J<=12<=16, and hence by A83 contain a full line. A mass17 slice cannot be wholly on a line: a transverse profile would have degree<=9 and sum17 and pair cost<=6, contrary to the nonconstant census minimum8 (constant1 would be a full support line). Thus the mass17 profiles are actual residues. The rank, degree and low-t minimum residue sums arguments for t<=8 in A56 apply unchanged.

For t=9 or10, each mass17 slice has at most two B directions: three distinct mass-nine lines would have union weight >=27-3-6=18>17. The pair identity still gives at least ten active directions, since 136<=8 A+36 B. The coefficient-rank, sign and Newton arguments in A56 Section2 depend only on this bound and the exact residue census. For t9 they imply at least eight all-A directions, with the exceptional mass34 slice having either a line of weight>=17 or centre mass10 in each such direction. There can be at most two high-line directions (three would have union >=51-3-6=42>34). Choose six all-A directions. At least four centre lines have mass>=10, the other two>=9; their union weighs at least 2*9+4*10-15-6=37>34. Contradiction. The t10 coefficient-rank contradiction uses only the at-most-two-B bound, already proved. Thus **every plane meets the support**. This explicitly replaces all J<=8-dependent estimates of A56's missing-plane proof.

## 2. New cap without the old e<=9 case census

Use the A56 Section3 notation (now k=10): plane masses r_W+17 k_P, 1<=r_W<=10, w_W=10-r_W<=9; sum w_W=180+17e, sum t_v=10+18e, t_v>=0. Let S=sum k_P(k_P-1), V=sum t_v(t_v-1), D_N=sum w_W(10-w_W). The pair and projective dual identities give

    D_N+17S=17(90+J-7e),
    V=S+e(e-1)-J.

Since D_N>=sum w_W, S<=79+J-8e<=91-8e, and e<=11. We need not redo the old e10 census.

Suppose a line K has mass>=17. Choose a missing point y on K. As in Section1 of the weighted mass187 theorem, all 18 planes through K are rich, and subtract their unit baseline from the rich plane multiplicities through y. The remaining nonnegative d_P have total d=10+e-18=e-8, so 0<=d<=3. With b_v=sum_{P through y of direction containing v}d_P and a_v=f(L_v(y))-17*1_{L_v(y)=K}, we have t_v=1+b_v-a_v, 0<=a_v<=b_v+1, and sum_{v in W} a_v=r_W+17d_P. Exactly the same incidence cancellation gives V<=d^2+17d. But V>=e(e-1)-12=d^2+15d+44, requiring 2d>=44, impossible. Thus all line masses<=16. The final radial-line/elementary-symmetric-polynomial argument of A56 boundary Section3 needs only that bound and mass170, not J<=8, and gives **every affine line has mass<=10**.

## 3. Unit-pencil existence and weighted pencil elimination

At least Z=297-18e directions have t_v=0. Suppose every zero pencil has only nonunit rich planes. Each positive normal class occurring in such a pencil has all rich multiplicities>=2, so the sum of all these normal weights is <=S. On any zero pencil the weights sum10, each is >=2 and <=9, hence at least two occur and their sum of pairwise products is >=16 (minimum split 2+8; further splitting increases the pair products). Any two distinct normals share a unique pencil. Counting over all zero directions therefore gives 32Z<=S^2. But

    32(297-18e)-(91-8e)^2 = 1223+880e-64e^2 >0

for 0<=e<=11, e.g. e^2<=11e. Contradiction. This replaces A56 Section3 unit existence and does not require e<=9.

Apply A56's full mass170 proof, Sections1,2,4,5,6. The separator/completion and arrangement geometry use only cap10, plane blocking, moments and weighted Newton identities, all now established. The mixed nine-line proof in Section2 uses J<=8 only in the concurrent split centre mass bound: each atom was <=3; now it is <=4. The mass equation 8(a+b)+c=10 with c<=4 still forces c=2,a+b=1, so the same signed half-ray character obstruction applies. Every other mixed-pencil calculation is valid with repetitions and independent of J.

For ten distinct unit lines, Section4 geometry is unchanged. For Section5 signed-wing obstruction, reuse the new weighted r10 signed certificate from the mass187 proof. Its B=6+g, parallel D=1, concurrent D=t, root counts c<=g (g<=3, concurrent <=2), and multiplicity patterns include every case of A56 Section5. Unlike the earlier J<=8-pruned certificate, it allows all actual multisets with repetitions, and still has zero absent completions. The affine exclusion in the local polynomial reduction follows from cap10 (indeed even cap11 suffices). Thus good completions are supported everywhere, impossible. Finally Section6 all-concurrent proof uses only the local moment classification (before collision pruning in SeventeenWing56.cpp), cap10 and field slope identities; central heights never needed to be distinct. It is unchanged. This excludes every unit-containing zero pencil, contradicting existence.

Therefore the line-free hypothesis fails for mass170,J<=12. Subtract a full line indicator (nonnegative, preserves C, decreases or preserves J), and invoke A83's weighted mass153 J<=16 theorem. The result is a sum of ten full line indicators, as claimed.

## 4. Mass187 decomposition and all-dimensional descent

By the weighted mass187 theorem, any mass187 C-function with J<=12 contains a full support line. Subtract its indicator. The residual mass170 still has J<=12, so by Sections1--3 it is a sum of ten full line indicators. Thus the original is a sum of eleven.

For an unweighted line-free C-set H of 187 points in dimension n>=4, fix x in H. Use A30's selected-point projection lemma (as in A56 boundary Section4): at each step quotient along a one-dimensional kernel, excluding directions that collide at x or create an entire image support line through the selected point. At most

    186 + floor(186*185/16) = 2336

projective directions are excluded. In dimension at least five there are at least 88741 directions; the number of pair-collision directions is at most binom(187,2)=17391, so an allowed injective projection exists. C descends under a linear quotient, and if an intermediate injective image has a full line not through the selected point, subtract that line. The unweighted mass170 C-set remaining decomposes into ten lines by A56's all-dimensional theorem. The selected point survives, hence lies on a whole line, contradicting the selected-point condition. Thus the intermediate image is line-free and can be descended again.

In dimension four there are 5220 projective directions, of which at least 2884 are allowed. The sum of unordered collisions over all directions is exactly 17391 (each pair has a unique difference direction), and 17391<7*2884. Some allowed direction therefore has at most six unordered collisions. The resulting weighted AG3 C-function has mass187, J<=12, and the selected unit point lies on no full support line. But the new weighted decomposition forces it onto a full line, contradiction. In dimension3 use the already proved weighted theorem with J=0.

For an irreducible affine partition its singleton set obeys C (each positive-dimensional block contributes equally modulo17 in every parallel hyperplane class) and cannot contain a whole line. Its size is a multiple of17; A56 previously established at least187 in every dimension. The new exclusion of mass187 raises this to **204**, while the known construction at255 remains. This establishes the asserted dimension-independent lower bound; no assertion that204 is attainable.

## 5. Reproduction and status

[Lean scalar checks](../sims/Descent187Agent5.lean) pass six declarations on Lean 4.36.0-rc2 with standard axioms only, including the revised cap, unit-existence contradiction, plane estimates and projection counts. All new finite-field computations were already replayed in the weighted mass187 checkpoint; the weighted signed census is a stronger all-multiset test. The derivation is analytic with explicit earlier exact certificates and mathematical dependencies, not full formalization. Independent reconstruction of A48's weighted empty-plane and mixed pencil lemmas, A56's mass170 proof, A83's weighted decomposition, the A30 projection lemma and our new dual-defect proof is required. The exact minimum 204/221/238/255 remains open.
