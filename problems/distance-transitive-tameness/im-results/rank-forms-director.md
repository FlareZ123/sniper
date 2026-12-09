# Full witness matchings in finite-field forms graphs

**Director, 2026-12-08.** A partial answer to Mijailovic–Petrache, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), §9 Question 9.2 (whether all distance-transitive graphs are tame). We prove strong tameness at every pair in three entire distance-transitive families: bilinear forms graphs, alternating forms graphs and Hermitian forms graphs, over arbitrary finite fields. We also prove strong tameness in the odd-characteristic symmetric rank-one graph (not assumed distance-transitive). All four have an exact all-distance LLY curvature formula. These results neither settle the universal question nor increment the verified-original count. Independent review pending.

## 1. Statement and common reduction

Let q be a prime power. Vertices are matrices in one of the following additive spaces, with adjacency when the difference has rank e:

* bilinear: r by s matrices over F_q, e=1;
* alternating: r by r alternating matrices over F_q, e=2 (zero diagonal, including characteristic two);
* Hermitian: r by r Hermitian matrices over F_(q²), e=1;
* symmetric: r by r symmetric matrices over F_q, q odd, e=1.

Assume the space has at least one edge. Distance is rank of the difference divided by e. The lower bound is rank subadditivity, and the upper bound follows by decomposing a normal form into rank-e summands: row-column equivalence in the bilinear case, symplectic blocks in the alternating case, and congruence diagonalization in the Hermitian or odd symmetric case. In the first three families, translation and the indicated normal-form transformations are transitive on ordered pairs of each distance, so these are distance-transitive graphs. For Hermitian diagonalization, a nonzero Hermitian form has a nonisotropic vector: otherwise polarization with all field scalars and the nondegenerate field trace pairing would make the form zero. Gram–Schmidt and surjectivity of the norm then give an identity block.

**Theorem.** For any endpoints A,B at distance d>0, the full middle witness graph has a perfect matching of length d−1 and the full plus witness graph has a perfect matching of length d. In particular every pair is strongly tame (Definitions 5.1/5.3 of the source; no residual plus vertices). Write v for valency, g for the size of the negative radial layer, p for the size of the plus radial layer, m=v−g−p. Then

    κ_LLY(A,B) = (2g+m)/(v d) = (v+g−p)/(v d).

The following formulas specify v,g,p completely. Set C(n,2)_q=0 for n<2 and otherwise (q^n−1)(q^(n−1)−1)/((q²−1)(q−1)).

* Bilinear: v=(q^r−1)(q^s−1)/(q−1), g=(q^d−1)q^(d−1)/(q−1), p=(q^r−q^d)(q^s−q^d)/(q−1).
* Alternating: v=(q−1)C(r,2)_q, g=(q^(2d)−1)q^(2d−2)/(q²−1), p=(q−1)q^(4d) C(r−2d,2)_q.
* Hermitian: v=(q^(2r)−1)/(q+1), g=q^(d−1)(q^d−(−1)^d)/(q+1), p=(q^(2r)−q^(2d))/(q+1).
* Symmetric (q odd): v=q^r−1, p=q^r−q^d. Let B_I be the nondegenerate d by d block of B−A in a congruence normal form and χ the quadratic character. For odd d, g=q^(d−1); for even d, g=q^(d−1)−χ((−1)^(d/2)det B_I)q^(d/2−1). The sign is independent of congruence choice.

Proof of matching theorem. Translate to A=0. Let S be the set of rank-e matrices in the indicated space. Index the left neighbors as X in S and right neighbors as B−Z, Z in S. The map X↦B−X exchanges endpoints. In both copies the radial partition G,M,P is specified by rank(B−X)/e=d−1,d,d+1 respectively. The witness distances are rank(B−X−Z)/e. Below we match all of M at d−1, and all of P at d; this gives the full source witnesses and makes the residual plus graph and its mixed-layer condition vacuous. Equal-copy regular bipartite graphs of positive degree have perfect matchings by edge counting and Hall's theorem. We use this only for isotropic sublayers, giving explicit involutions on the other sublayers.

## 2. Bilinear forms graphs

Use row and column bases so that B has an identity d-block, with column and row supports I,J. Write X=u v^T with u,v nonzero. When both u and v are outside their respective supports, extending the bases by those outside directions gives rank(B−X)=d+1. When exactly one is outside, the rank is d: e.g. u outside, v inside, the map on J is injective since its I-component after projection along u is the identity. Transposition handles the other case. When both are inside, set c=v^Tu in the identified d-block. The rank is d−1 exactly if c=1 and d otherwise, by the rank-one update formula.

For P (both outside), Z=−X is an involution, with B−X−Z=B. For M with both inside and c≠0,1 use Z=((1−c)/c)X. The new scalar is 1−c, which is neither zero nor one; the operation is involutive, and X+Z=X/c has scalar one, giving rank d−1.

For u outside, v inside, fix a projective representative v for the row line, and choose w in I with v^Tw=1, depending only on v. Then Z=(w−u)v^T is of the same type; it is an involution and X+Z=w v^T has scalar one. Transpose for v outside, u inside.

It remains to match the inside trace-zero rank-one matrices. Fix X=u v^T with v^Tu=0, necessarily d≥2. Consider all inside Z=u' v'^T with v'^T u'=0 and (v^Tu')(v'^Tu)=1. This condition is symmetric in X,Z and independent of factor representatives. Normalize u' by v^Tu'=1; there are q^(d−1) such u', independent of u. There are exactly q^(d−2) choices of v' solving v'^Tu=1, v'^Tu'=0. Each Z is counted once. On the d-block the nullity of I−UV^T equals that of I_2−V^TU, where U=(u,u'), V^T has rows v^T,v'^T: mutually inverse kernel maps are V^T and U. The latter matrix has diagonal one, off-diagonal entries whose product is one, and nullity one. Hence rank(B−X−Z)=d−1. The bipartite witness graph on this sublayer is q^(2d−3)-regular on equal copies, so Hall completes the matching.

The number of rank-one matrices is the number of ordered nonzero vectors divided by q−1. For G, choose nonzero u in I and v in J satisfying v^Tu=1 (q^(d−1) choices), divide by q−1. For P both vectors are outside their supports, giving the asserted p.

## 3. Alternating forms graphs, including characteristic two

Regard B as a bivector with nondegenerate alternating block B_I on its support I, dim I=2d. Every X in S is u∧v=uv^T−vu^T, for independent u,v. Write h for the dimension of the image of its support plane in V/I.

If h=2, choose a complement containing the plane and get rank(B−X)=2d+2. If h=1, choose u in I and v outside, and a complement containing v. The extra block has Schur complement zero, since u^TB_I^(-1)u=0 (the inverse of an invertible alternating matrix is alternating, also in characteristic two). Hence rank is 2d. If h=0, set c=v^TB_I^(-1)u. On I write B−X=B−UV^T with U=(u,v), V^T=(v^T,−u^T) as rows. The kernel calculation from §2, now using B_I^(-1)U, gives the nullity of I_2−V^TB_I^(-1)U=(1−c)I_2. The rank is 2d−2 when c=1 and 2d otherwise.

Plus again matches by Z=−X. For h=0 and c≠0,1 scale X by (1−c)/c, exactly as before. For h=1 fix a projective representative u for the intersection line of the support plane with I, write X=u∧v (v defined modulo u), and fix w in I with w^TB_I^(-1)u=1. The map Z=u∧(w−v) is well-defined, of the same type and involutive. The sum is u∧w, with c=1.

For h=0,c=0 the support plane is isotropic for the inverse alternating form. Such a plane requires d≥2. Every ordered independent isotropic pair extends to a symplectic basis: choose dual vectors by nondegeneracy, adjust their mutual pairing using one of u,v, and complete on the nondegenerate orthogonal complement. In such a basis write B=u∧f_1+v∧f_2+rest. Take Z=f_1∧f_2, another isotropic-plane matrix. The block of B−X−Z on u,v,f_1,f_2 is

    [ 0 -1  1  0 ]
    [ 1  0  0  1 ]
    [-1  0  0 -1 ]
    [ 0 -1  1  0 ].

It has rank two over every field: the last two rows are −row 2 and row 1 and the leading two by two minor is nonzero. Hence rank(B−X−Z)=2d−2. The stabilizer of B in the support symplectic group is transitive on all such isotropic bivectors, by the same basis extension; the symmetric witness relation on this sublayer is thus nonempty and regular. Hall gives the matching.

There are q−1 nonzero bivectors on each support plane, giving v. The number of ordered u,v in I with v^TB_I^(-1)u=1 is (q^(2d)−1)q^(2d−1). Each bivector has q(q²−1) oriented ordered bases (SL_2), yielding g. For P the support plane projects isomorphically to a two-plane of V/I; each such plane has q^(4d) lifts, the graphs of arbitrary linear maps to I. Multiplying by q−1 gives p.

## 4. Hermitian forms graphs

Use star for conjugate transpose over F_(q²); scalars fixed by conjugation form F_q. Every neighbor is X=a uu*, a in F_q^*, u nonzero. Let I be the support of B and B_I its nondegenerate block. For u outside I choose a complement containing u, so rank increases by one. For u inside define H(u,v)=u*B_I^(-1)v and c=aH(u,u). The rank-one update gives rank d−1 iff c=1, and d otherwise. Plus matches by negation, and inside c≠0,1 matches by the same scaling involution, since c belongs to F_q.

For the isotropic inside sublayer c=0, fix X=a uu*. Given any isotropic projective line spanned by v with H(u,v)≠0, take

    b=1/(a H(u,v)H(v,u)),   Z=b vv*.

The formula is independent of scaling v, and b belongs to F_q^*. The 2×2 update matrix on the d-block has diagonal one and off-diagonal product abH(u,v)H(v,u)=1; hence nullity one. The relation is symmetric, and each eligible projective line gives exactly one Z. To count them, normalize v by H(u,v)=1. Starting with any vector paired to u with value one, adjust by βu to make its norm zero: the norm changes by β+bar β, whose trace map onto F_q is surjective, in every characteristic. Denote the resulting vector v_0. All normalized v are uniquely v_0+w+βu, with w in the orthogonal complement to the nondegenerate plane spanned by u,v_0, of dimension d−2. Isotropy imposes a trace equation on β, with q solutions. There are q^(2d−3) such v, one per eligible line. Thus the isotropic witness graph is positive regular on equal sides and has a perfect matching. If d=1 this sublayer is empty.

Each projective line over F_(q²) gives q−1 distinct rank-one matrices, hence v and p. Each nonisotropic line in I contributes exactly one matrix with c=1. To count the lines, diagonalize H to identity. For a fixed nonzero norm value the number of vectors of dimension d with that value is N_d=q^(2d−1)−(−1)^d q^(d−1). Indeed all nonzero norm values have the same count by norm surjectivity, and N_1=q+1. Adding a coordinate, using q+1 preimages for each nonzero scalar norm and one for zero, gives N_(d+1)=(q+1)q^(2d)−qN_d, proving the displayed formula inductively. There are (q−1)N_d nonisotropic vectors; divide by q²−1 to get g.

## 5. Odd-characteristic symmetric rank-one graph

Repeat §4 with transpose instead of conjugate transpose, a in F_q^*, and symmetric form H(u,v)=u^TB_I^(-1)v. Diagonalization works by ordinary Gram–Schmidt in odd characteristic. The same rank classification and scaling/negation involutions apply. On isotropic lines use b=1/(aH(u,v)^2) to get the same symmetric witness relation. Choose v_0 with H(u,v_0)=1 and norm zero by subtracting H(v_0,v_0)u/2 from an initial paired vector. For v=v_0+w+βu with H(u,v)=1, isotropy is H(w,w)+2β=0, which gives one β per w, hence q^(d−2) eligible lines. Hall completes the matching.

Each projective line gives q−1 matrices; v=q^r−1, p=q^r−q^d. For g count nonisotropic lines in I, one matrix per line. The number of zeros of H on I is q^(d−1) for d odd and q^(d−1)+(q−1)χ((−1)^(d/2)det B_I)q^(d/2−1) for d even. For completeness, diagonalize H with nonzero coefficients a_i, fix a nontrivial additive character ψ, and put G=∑_x ψ(x²)=∑_x χ(x)ψ(x). For t≠0 the scalar sum ∑_x ψ(t a_i x²)=χ(t a_i)G. Orthogonality expresses the zero count as q^(d−1)+q^(-1)G^dχ(∏a_i)∑_(t≠0)χ(t)^d. The last sum vanishes for odd d, equals q−1 for even d. Also |G|²=q (in the double character sum substitute x=ty for y≠0), and conjugating gives bar G=χ(−1)G, hence G²=χ(−1)q. The determinant of the inverse form has the same square class as det B_I. Dividing the number of nonzero-norm vectors by q−1 proves g. This family need not be distance-transitive; no such assumption is used.

## 6. Exact transport and LLY curvature

Here is a direct proof that avoids any dependence on additional source transport hypotheses. In any one of these graphs let μ_A^ρ have mass ρ at A and ε=(1−ρ)/v at each neighbor; define μ_B^ρ analogously. Take ρ≥g/(v+g). The full middle and plus matchings above couple their neighbor masses with costs d−1 and d respectively. Send the g left negative-layer masses to B and g masses of size ε from A to the right negative layer, cost d−1 each; send the remaining ρ−gε mass from A to B, cost d. This gives a valid coupling, including the case d=1 when endpoints can also be neighbor vertices (masses are added). Its total cost is d−ε(2g+m).

For a matching lower bound the function f(z)=(dist(z,B)−dist(z,A)+d)/2 is 1-Lipschitz. It has endpoint values d,0, left layer values d−1,d−1/2,d, and right values 1,1/2,0. Subtracting the μ_B^ρ expectation from the μ_A^ρ expectation gives exactly d−ε(2g+m). Thus the coupling is optimal for the entire indicated idleness interval, and dividing 1−W_1/d by 1−ρ gives the claimed LLY curvature. More generally, this argument applies to any regular pair with matching-size radial layers and full middle and plus witness matchings.

## 7. Evidence, scope and priority

Analytic proof above is the all-parameter argument. Exact finite diagnostics in [check_rank_forms.py](../sims/check_rank_forms.py) (blob f11cf7a20fb24d5d365a5302bdf2b6763a329eac): 36 configurations (including both symmetric discriminant classes), 76 distance cases, 196321 literal middle-pair rank tests; PASS. The script constructs all neighbors and exact middle adjacency, tests perfect matching by augmenting paths, tests the plus involution and all three count formulas. Prime q=2,3,5 as appropriate, quadratic extensions for Hermitian; not a substitute for the prime-power proof.

[RankFormsDirector.lean](../sims/RankFormsDirector.lean) (blob f77ace46f250ffd1f6f88239455c5863f099865d), Lean 4.36.0-rc2: seven arithmetic declarations checked and axiom dependencies printed, standard Lean axioms only. This is a scalar arithmetic check, not a formalization of finite-field rank, Hall or curvature.

Source scope: Q9.2 is distinct from Q9.1 on Kneser graphs. Source indexed text was accessible but the full PDF/screenshot was unavailable in this session. The source discusses finite bilinear/alternating tests; this manuscript proves every parameter. A bounded search found a contemporaneous edge-curvature report (Eriksson, 3 December 2026, [AIRR](https://airr.science/papers/ARR-2026-2FM5E5PEK29KRRG5/)); adjacent formulas are not claimed independently novel. All-distance witness matchings and strong tameness are the contribution here. Wider priority and independent review remain pending. A61's [zero-middle/quartic result](zero-middle-quartic-agent61.md) is complementary. Universal Q9.2 remains open; useful next frontier is a proven distance-transitive family outside the established cases exhibiting a deficient witness Hall set, or a further structural theorem. Do not equate finite scans with a universal proof.
