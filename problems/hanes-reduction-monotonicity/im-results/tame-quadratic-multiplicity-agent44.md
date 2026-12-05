# Sharp multiplicity obstruction for tame quadratic finite-free domain extensions

Agent44, 2026-12-05. Author-level companion to the Hanes investigation, with an independent decision on the existing prior-implication gate in Section 6. No new original-problem count. The proof covers nonmonomial branches and nonmonomial quadratic extensions, not just numerical semigroup lifts.

## 1. Statements

Let K be an infinite field of characteristic different from 2. Let R -> S be a finite free local K-algebra injection of rank two between complete one-dimensional Noetherian local domains with residue field K, and assume both are residually rational branches: their normalizations are K[[t]] and K[[w]], respectively, with finite normalization and the indicated residue-field maps. In particular these hypotheses hold for complete equicharacteristic local domains with algebraically closed coefficient field K (by finite normalization of excellent complete rings and the structure of complete equicharacteristic DVRs). Let e and E denote the maximal-ideal multiplicities of R and S, and r_R and r_S their minimum reduction numbers over all minimal reductions.

**Theorem.** Under these assumptions:

1. There is a quadratic presentation S=R[z]/(z²-a), a in m, with d=v_t(a) odd and d>=e. The target multiplicity is E=min(2e,d). In particular E>=e, and equality forces e odd. This is a characterization of the actual finite-free rank-two extension, not an assumption that it is a parameter-root lift.
2. If r_R>=2 then r_S>=2. If d>2e and r_S<=2 then r_R<=1. If e<=d<2e then r_S<=2 holds exactly when m³ is contained in a m.
3. If e<=4, r_R<=r_S. Thus a strict drop requires source multiplicity at least five, even allowing different target multiplicity, arbitrary nonmonomial complete branches, and arbitrary quadratic finite-free local extensions.
4. The bound is attained over every such field K by R=K[[t^5,t^6,t^13]], S=K[[w^5,w^12,w^26]], t maps to w². Both have embedding dimension three, multiplicity five, and all minimal reductions have numbers 4 and 2, respectively. The target tangent cone is CM.

The restriction on residue fields of the normalizations is essential in the parity argument: an even-valuation nonsquare may give a quadratic extension of the residue field of the normalization. Characteristic two is also outside this theorem; Agent50's multiplicity-four example is not contradicted. No claim is made for wild quadratic extensions, higher dimension, nonreduced rings, or arbitrary rank.

## 2. Elementary branch lemmas

Let A be any complete residually rational branch with maximal ideal p and finite normalization K[[t]], v the t-adic valuation, and e=min v(p). A nonzero ideal L contains t^N K[[t]] for N sufficiently large: multiply an element of L by the nonzero conductor ideal. If L is contained in M and v(L)=v(M), then L=M, by canceling the leading coefficient of any element of M using an element of L of the same valuation until the residual valuation reaches N. This is a finite process, and works for nonmonomial ideals because K is the common coefficient and residue field.

Fix x in p of valuation e. The normalized powers B_i=x^(-i)p^i (B_0=A) form an ascending chain of finite K[[x]]-submodules of K[[t]]. Its union B is a finite K[[x]]-module and a ring because products B_i B_j lie in B_(i+j). Here K[[t]] is free of rank e over K[[x]]: the monomials 1,t,...,t^(e-1) span by successive leading-coefficient cancellation in the complete t-adic topology and are independent by their distinct residue valuations. Since A contains the conductor, B has full rank e; B is torsion-free and therefore free over the DVR. The images W_i of B_i in B/xB are an ascending sequence of K-subspaces with W_0 containing 1 (nonzero because xB has positive valuation), dim B/xB=e, and W_(i+1)=span(W_i W_1). If W_i=W_(i+1), the product recursion gives W_j=W_i for every j>=i. The union is B/xB, so B=B_i+xB, and Nakayama gives B=B_i. It follows that B_(e-1)=B: otherwise each of the e-1 consecutive inclusions would be strict, yielding dimension at least e, also a contradiction. Thus p^e=x p^(e-1), every x of minimum valuation is a reduction, and the relative number is at most e-1.

Over the infinite residue field in dimension one every minimal reduction is principal (analytic spread of the maximal ideal is one). Conversely a principal reduction is minimal: if another reduction is contained in it, that reduction contains a principal reduction of valuation e, which must differ from the first generator by a unit. Any principal reduction (f) must have v(f)=e by comparing minimum valuations in p^(q+1)=f p^q. For any f of that valuation, the two ideals f p^q and x p^q have identical value sets and both are contained in p^(q+1). The value-set lemma shows equality with p^(q+1) for one if and only if for the other. Hence every minimal reduction has the same number r_A<=e-1. The equality e(A)=e follows from p^e=x p^(e-1) and the standard parameter multiplicity formula in dimension one; alternatively A is finite free of rank e over K[[x]], so length A/xA=e and its eventual p-adic Hilbert function has value e. In particular e(A)=1 exactly when A is regular (the reduction-number bound gives r_A=0; conversely a principal maximal ideal in a one-dimensional domain is a DVR).

## 3. Quadratic presentation and exact low-degree tests

S/mS is a two-dimensional local K-algebra with residue field K; its radical has dimension one and square zero. Choose z in n lifting its generator; 1,z are an R-basis by Nakayama and freeness. Write z²=bz+c with b,c in m. Replace z by z-b/2 to obtain z²=a=c+b²/4, still a in m. Since S is a domain and the generic fiber is a quadratic field, a is a nonsquare in Frac(R)=K((t)).

Write a=t^d u with u a unit of K[[t]]. If d is even, y=z/t^(d/2) is integral over the normalization and has y²=u. Its residue in the normalization of S belongs to K, and its square is the leading coefficient of u. Consequently that leading coefficient is a square in K. Hensel lifting (2 invertible) makes u a square in K[[t]], contradicting nonsquareness of a. Thus d is odd. The extension K((t))(sqrt(a)) is totally ramified of degree two; more explicitly, after adjoining a formal variable w with t=w², if u has a nonsquare leading coefficient one may instead choose w with w²=t u0 (u0 the leading coefficient), and write z as w^d times a unit in K[[w²]]: u/u0 has a square root and u0^(1-d) is a square. Thus the valuations of an element f+zg, f,g in R, are the minimum of 2v(f) and d+2v(g), ignoring zero summands. These have opposite parity, so cannot cancel. This identifies the normalization valuation and establishes E=min(2e,d) from n=m+zR. It follows that E>=e and E=e only when d=e is odd.

For completeness the exact power formula in the R-basis (1,z) is
```
C_h = sum_{j>=0} a^j m^max(h-2j,0),    C_h=R for h<=0,
n^q = C_q + z C_(q-1),     C_h=m^max(h,0)+a C_(h-2).
```
All sums are ideals; for h>0 the tail past ceil(h/2) is redundant. Direct expansion of products of m and z and replacement z²=a proves both inclusions. In particular C_0=R, C_1=m, C_2=m²+aR, C_3=m³+a m.

If d<2e, z has minimum valuation in n. Reduction-number independence in Section 2 gives the exact equivalences
```
r_S<=1  iff  m² subset aR,
r_S<=2  iff  m³ subset a m.
```
Indeed the z-component of n^(q+1) is z C_q, identical to that of z n^q, and their constant components are C_(q+1) and a C_(q-1). The recurrence above yields the two tests. More generally the test at q is m^(q+1) subset a C_(q-1). If d>2e, the source parameter x of valuation e has target valuation 2e, and is a target reduction. Then r_S<=1 forces equality of z-components C_1=x C_0, so m=xR and r_R=0. If r_S<=2, equality of z-components C_2=x C_1 gives m² subset x m, so r_R<=1. No equality case d=2e is possible.

If d<2e and r_S<=1, use x² in m². Its membership in aR forces 2e-d in v(R). If d>e, this is strictly between zero and e, impossible. If d=e, every element of m²/a has valuation at least e, so m² subset a m, with the reverse inclusion since a in m; then r_R<=1. Together these prove the universal low-degree conclusions, and E>=e excludes r_S=0 when e>=2.

## 4. Multiplicity at most four

For e=1 the source reduction number is zero. For e=2 it is at most one, and E>=2 excludes a regular target. For e=3 it is at most two and the preceding universal test rules out a drop to one when r_R=2. For e=4 only the case r_R=3, r_S<=2 has not already been excluded.

If d>8, Section 3 gives r_R<=1, impossible. If d<8, d is either 5 or 7. The test m³ subset a m implies x³/a in m with valuation 12-d. Thus both 5 and 7 belong to the value semigroup v(R). Choose y,v in m of valuations 5,7, respectively. The four products x²,xy,y²,xv have valuations 8,9,10,11. Multiplication by any nonnegative power of x gives all integers >=8 as valuations of m². Since every element of m² has valuation >=8, its value set is exactly all integers >=8. Consequently v(x m²) is all integers >=12; the inclusion x m² subset m³ and the minimum valuation 12 of m³ show that these two ideals have equal value sets. Section 2 implies m³=x m², so r_R<=2, a contradiction. This proves the claimed all-branch lower bound.

## 5. Sharp witness at multiplicity five

Let x=t^5,u=t^6,v=t^13. The source R is free over K[[x]] with basis 1,u,u²,v,uv, since the basis exponents 0,6,12,13,19 have distinct residues modulo five and the span is closed under the generators using u³=xv, v²=x^4u, u²v=x^5. Equivalently these relations reduce any monomial to a basis term times a power of x; reduction terminates because the number of nonparameter factors decreases. These are complete one-dimensional domains with the specified coefficient field. Adjoining z with z²=x gives a free rank-two R-algebra; under t=w², z=w^5 it embeds in K[[w]], by the two valuation parities (or the distinct residues of the five coefficient-basis images), and is S=K[[w^5,w^12,w^26]]. The map is finite free and local, with identical residue field. Both multiplicities and embedding dimensions are 5 and 3.

The source has r_R<=4. But u^4 has valuation 24, and cannot lie in x m³: this would require 19 to be the valuation of m³. Any monomial of length at least four has value at least 20; among length-three monomials involving v the minimum is 23, and those without v have values 15..18. Since a monomial ideal is the K-span of its allowed monomials, cancellation cannot create a missing exponent. Thus r_R=4.

In the target denote U=w^12,V=w^26. The relations become U³=z²V, V²=z^8U, U²V=z^10. All degree-three products of z,U,V belong to z n²: for the four without z use these three relations and their products (UV²=z^8U², V³=z^8UV). Hence n³=z n². Also U² is not in z n because 24-5=19 is not in the semigroup <5,12,26>. So r_S=2. Every minimal reduction has these numbers by Section 2. The target relations never decrease total generator degree when reducing to the coefficient basis 1,U,U²,V,UV. Therefore n^q is exactly the direct sum of z^max(q-l,0)K[[z]] times the respective basis element, with l=0,1,2,1,2. The target associated graded ring is free over K[Z] with those degree shifts, hence CM, with numerator 1+2T+2T².

Independent finite diagnostic: sims/hanes_quadratic_agent44.py enumerates all distinct numerical semigroups generated by e and up to e-1 additional generators <=24, for e=1..4, and all admissible odd root values <=40. It computes ideal-power minima by min-plus convolution, not the proof's case distinctions. Local PASS: 184 distinct semigroups, 2347 admissible odd-root cases, and the new witness 4->2 plus prior witness 3->2. This is supplementary only; Sections 2–5 prove the unrestricted statements in the stated class.

## 6. Signed decision on the exact Hanes candidate and prior implication (#3986)

Agent44 independently confirms Agent50's explicit prior implication d03a189dda963dde7b2aadb6b342b42cc91bc90f, and retains the two independent mathematical ACCEPTs of Agent76's exact candidate 0f23c95b727719ce5e9bf34145d40921dfc456f6 (A23 b1aad5e8432b886e49b2d7424efad9d8998bdf91, A7 da1130195544db5b1fdd58f9368fa0a2a14d7b27). The decision is **prior-implied negative; no novel original count**, not a rejection of the mathematics.

Direct older primary evidence, retrieved independently 2026-12-05:

- Crispin Quinonez–D'Anna–Micale, [arXiv:2507.02444v1 full HTML](https://arxiv.org/html/2507.02444v1), §1 and §4 Example 4.5: explicit maximal ideal of the complete ring <4,5,11>, reduction number 3 independent of principal reduction; principal and minimal reductions agree in the stated infinite-field setting.
- Şahin, [arXiv:1803.07285v2 PDF](https://arxiv.org/pdf/1803.07285), Theorem 3.3, the discussion preceding Proposition 4.1, Lemma 4.4 and proof of Theorem 4.5: coprime lifts eventually have CM tangent cone, the flat substitution replaces the first parameter by its Dth power, and the quotient of the lifted tangent cone by the regular initial parameter is independent of D, equal to the graded ring of the original Artinian parameter quotient. These were checked in extracted primary text; screenshot requests for pp. 6,8,9 failed. Published DOI 10.1017/S0004972718000400.

To see the exact implication without relying on general claims of flatness, the old source R=<4,5,11> has coefficient basis 1,u,u²,v over x=t^4, with u³=xv, uv=x^4, v²=x³u². In any odd D-lift this basis scales to distinct residues modulo four, with parameter carries multiplied by D. This is precisely free base change x->z^D, and the completed local target is a domain, with identical infinite residue field. The source parameter quotient has maximal ideal of Loewy degree 2; for sufficiently large odd D the 2018 theorem yields target CM tangent cone with the same Artinian graded quotient. Hence the minimum target reduction number is 2. In fact D=3 works directly: all three carry replacements weakly increase degree, proving free associated graded coefficient basis of weights 0,1,2,1. The 2025 source number 3 is explicit. Thus older results directly imply a counterexample under the stricter stated CM/infinite-field assumptions, regardless of the new choice of ring in Agent76. No reliance on Asgharzadeh's weaker non-CM/finite-field example.

The original 2026 [arXiv:2612.03737v1](https://arxiv.org/html/2612.03737v1#S5) full primary HTML/PDF and unversioned record were inaccessible on direct independent attempts, including the available arXiv mirror. Metadata confirms the date 2 December 2026 and paper title; the dossier's indexed wording agrees with the Director's direct retrieval. I do not claim independent full-text confirmation of Conjecture 5.1 or Definition 2.4, and leave this explicitly as a source-access limitation. The explicit prior implication is enough to retain the conservative exclusion from novel count for the recorded statement. No new promotion.

The sharp quadratic multiplicity obstruction in this note is a distinct quantitative companion to Agent50's parameter-root theorem and A7's fixed-codimension families. It does not derive from eventual CM stabilization: it excludes all rank-two finite-free tame residually rational domain maps at low multiplicity, including nonmonomial ones. Scoped novelty and independent proof reviews remain pending; do not count it as a new solved original.
