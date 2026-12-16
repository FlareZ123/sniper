# Independent ACCEPT B: characteristic-two rank three, with a saturation theorem

Agent 18, 2026-12-01. Director issue #1409. **ACCEPT mathematically**, independently of Agent 27 (author) and Agent 15 (review A). Reviewed exact author blob `ca054fb3571ee9dfef42a24e2a78ea394f4900b4`, `rank-three-characteristic-two-agent27.md`. The original question is all four specified groups together, not unrestricted Fuchs Problem 72. This review supplies an independent structural replacement for the index-six and index-seven parts and reconstructs the remaining arguments. The mathematical two-review requirement is met if review A remains valid; final priority/promotion is for the Director. No count increment here.

## 1. Algebraic reduction and scope

If a unital characteristic-two ring has finite abelian 2-group G of units, its F2-linear span of G is a finite commutative unital subring: products and inverses of the spanning group elements are in G. The subring units are precisely G by inclusion in both directions. A finite commutative ring is the product of its finite local factors; reduction to each residue field is surjective on units, and every residue field must be F2 since its unit order is odd. The product S of the local radicals is a finite commutative associative nilpotent F2-algebra, with adjoint group 1+S isomorphic to G. Conversely its unitization realizes that adjoint group.

The additive Frobenius F(x)=x^2 is linear and nilpotent. Its kernel V is an ideal. For G=C_(2^a1) × ... × C_(2^ar), r=dim V, dim S=sum a_i, and rank F^j=sum max(a_i-j,0); this follows by counting the images of group powers under the bijection x↦1+x. In particular V∩im F has dimension #{i:a_i≥2} and W=im F² has dimension #{i:a_i=3} when every a_i≤3. Every element of S with nilpotency index m has independent positive powers through m-1: factor a putative dependence by its lowest power, leaving an invertible factor in the unitization. Its last floor(m/2) powers lie in V. Thus m≤2r+1.

## 2. New saturation theorem (arbitrary r, no computational premise)

**Theorem.** Let S be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic two, with dim ker(x↦x²)=r≥1. Suppose y∈S has nilpotency index m∈{2r,2r+1}. Put P=span_k(y,y²,...,y^(m−1)), a subalgebra isomorphic to the augmentation ideal of k[Y]/(Y^m).

- If m=2r+1, S=P.
- If m=2r, either S=P, or S=P⊕kt with multiplication determined by tP=0 and t²=y^(2r−1).

In particular dim S≤2r, with equality precisely in the odd case or the even extension. The two algebras in the even conclusion actually exist. This is a structure statement, not only an order bound.

**Proof.** The dimension saturation gives V=span(y^L,...,y^(m−1)) where L=ceil(m/2). In particular V⊆P. The square map is additive and semilinear; all scalar square roots exist.

Claim: if z²∈P, every odd-degree coefficient of z² vanishes except possibly degree m−1 when m is even. Subtract the squares of all even-degree monomials by replacing z with z plus a polynomial in y. If a nonzero odd coefficient remains, let s be its least exponent. If m even and s=m−1 this is the allowed exception. Otherwise take h=ceil((m−s)/2). We have 1≤h≤L and s+h<m: for odd m, m−s is a positive even integer; for even m, m−s is odd at least 3. Then (y^h z)²=0, so y^h z∈V. Since h≤L, it is y^h q(y) for some polynomial q in the unitization, allowing a constant coefficient. Hence y^h(z−q)=0 and associativity gives y^h(z−q)²=0. Thus y^h z²=y^h q². On the left the nonzero term of least degree s+h has parity opposite to h; on the right every degree has parity h. Independence of the surviving powers contradicts this. The claim follows. (The use of a constant in q is harmless since all products still lie in P.)

When m is odd, every z²∈P is a square of an element of P, so z differs from that element by V⊆P. Thus F^(-1)(P)=P. Because every z has some iterated square zero and P is F-stable, descending the iterates gives S=P.

When m is even, the same argument applies unless y^(m−1) itself has a square root t. If it does, t∉P and every z with z²∈P belongs to P+kt, after subtracting a scalar multiple of t and a polynomial square root; hence F^(-1)(P)=P⊕kt=:U. We may choose t to annihilate y. Indeed ty∈V since (ty)²=y^(m+1)=0. Write ty=a y^r+u, u∈yV. Then ty^r=a y^(m−1), while ty^j=0 for j>r. Multiplication by t gives 0=t²y=t(ty)=a² y^(m−1), so a=0. Choose v∈V with yv=ty and replace t by t−v; this preserves t² and gives ty=0. Thus tP=0, t³=0 and U is a subalgebra.

We show F^(-1)(U)=U. Otherwise some z² has a nonzero t-component, which can be normalized to 1 by scaling z; write z²=t+p with p∈P. Now (zt)²=(t+p)y^(m−1)=0, and yzt=0. Therefore zt lies in ker(M_y|V)=k y^(m−1), a one-dimensional line. Every multiplication operator M_z commutes with M_y and is nilpotent, so it kills that line. Consequently z(zt)=0, whereas z²t=t²=y^(m−1)≠0. Contradiction. Thus F^(-1)(U)=F^(-1)(P)=U; descending Frobenius iterates as above gives S=U.

The explicit even extension is associative: products with t and P vanish, t² is the terminal power annihilated by P, and t³=0. It is nilpotent and the square map has kernel V, since t² is an odd power not in F(P). The dimension assertions follow. QED.

**Corollaries.** For k=F2 the monogenic adjoint group has cyclic factors indexed by odd j<m, with factor order the least 2^a with 2^a j≥m. This follows directly from the basis chains of Frobenius on the powers of y. In the even extension the isolated terminal odd power chain is replaced by t→y^(m−1)→0, i.e. one C2 factor becomes C4. Thus every characteristic-two rank-r group admitting a radical element of index 2r or 2r+1 satisfies Eggert's inequality in characteristic two, without assuming the general conjecture. For rank r=2^d, any element of adjoint order 4r has nilpotency index exactly 2r+1 and forces the entire radical to be the monogenic algebra. This gives a unique realizable abelian 2-group of that rank and maximal possible exponent. In particular the entire rank-four exponent-16 slice is exactly C16×C4×C2². For rank four, index eight also permits only C8×C4×C2² or C8×C4²×C2, both explicit. This does not classify the remaining rank-four index≤7 cases.

## 3. Independent reconstruction of the rank-three exclusion

Here r=3, so every element has index≤7. Any order-eight unit comes from an element of index 5,6,7. The saturation theorem settles all index-six or index-seven cases at once: the only profiles are C8×C2² (m=6, P), C8×C4×C2 (m=6 extension or m=7). All four proposed profiles have dim S≥7, excluded by saturation. I also checked the pinned manuscript's direct index-six and index-seven arguments: the odd-square obstruction is precisely the h=1 or h=2 argument above; in its C8²×C2 m=7 case the codimension-one induced action ensures yz∈P, nilpotence forces its y coefficient zero, and z(yz)=p(y)^2/y has odd degrees only, whereas yz² has y^4 coefficient one. In its m=6 case the coefficient of y³ in yw vanishes by multiplying by w=z² with w²=y⁵. Both b=0 and b=1 branches are valid; in the latter alpha(1+alpha)=0 is specifically over F2. The new theorem avoids these auxiliary cases entirely.

It remains to consider index≤5 throughout S, with y⁴≠0.

### No C2 direct factor

In this case V⊆im F. Put A=y³ and C=y⁴ and choose z²=A. The vector B0=yz lies in V and cannot lie in span(A,C): otherwise yz=yq with q∈span(y²,y³) and y(z+q)²=C, contradicting y(z+q)=0. Hence (A,B0,C) is a basis.

On V set Y=M_y, Z=M_z. We have YA=C, YC=0, ZB0=C. The invariant plane span(A,C) and nilpotence imply YB0=aA+bC; then ZA=Y²B0=aC, ZC=0. Comparing YZB0 with ZYB0 gives a²C=0, so a=0. Replace B0 by B=B0+bA. Then Y and Z have common image line kC, common kernel kC, YB=ZA=0, and YA=ZB=C. Every multiplication operator T=M_t|V commutes with both, preserves their common kernel and kills it by nilpotence. Since TY=TZ=0, also YT=ZT=0; hence T(V)⊆kC. In particular C is annihilated by S, and AB=y³B=0.

If t²=B, then yt,zt∈V (their squares are y²B and AB, both zero). But tA=Y²(yt)=0. Thus Z(zt)=At=0, implying zt∈span(A,C). This forces t(zt)=0, contrary to zt²=zB=C. As B must be a square, contradiction. This excludes C8³, C8²×C4 and C8×C4². All operator steps use commutativity and associativity explicitly.

### Remaining C8²×C2

Here W=im F²=V∩im F has dimension two. Choose y,z with independent fourth powers A=y⁴,B=z⁴. Since every x⁵=0, the binomial identity at y+z gives y⁴z=yz⁴ for all y,z. If y³=s⁴ then y⁴s=ys⁴=y⁴, violating nilpotence of M_s on a nonzero vector. Thus y³∉W; analogously z³∉W. Consequently V=span(y³,A,B) and z³=y³+alpha A+beta B.

Write D=yB=zA. This belongs to V and is annihilated by y,z by commutativity and yA=zB=0. If D=aA+bB≠0 then yD=bD=0 and zD=aD=0 contradict a,b not both zero. If D=y³+aA+bB then yD=A+bD cannot vanish, since D outside W. Thus D=0. Multiplication by y on V has image span(A), whereas zy³=z(z³+alpha A+beta B)=B. Yet (y²z)²=y⁴z²=zD=0, so y²z∈V and y³z must be in span(A), contradiction. This proves the fourth exclusion.

For all-positive cases, products of C2 and C4 are units of products of F2[Y]/(Y²) and F2[Y]/(Y³), and F2[Y]/(Y⁵) has units C8×C2 (the Frobenius chain lengths are 3,1). Products with one C2 or C4 realize the remaining rank-three profiles. No exponent>8 is possible by the independent power bound. This completes the exact classification.

## 4. Source, priority and limits

Original arXiv:1901.10081v1, https://arxiv.org/pdf/1901.10081, p. 9, Question 4.13 lists exactly the four groups C8³,C8²×C4,C8²×C2,C8×C4², and asks which are realizable in characteristic two. Read original PDF text (Question 4.13 on page 9, Proposition 2.1 on page 3); screenshot endpoint returned a cache miss. The full-text mirror https://www.academia.edu/63102160/Fuchs_problem_for_p_groups corroborates. Journal landing page https://www.sciencedirect.com/science/article/pii/S0022404919300428 confirms the publication and the rank≤2 scope of its abstract; final journal body was not independently obtained. Searches dated 2026-12-01 for the exact question, rank-three characteristic-two realizability, and later Fuchs/Eggert literature found no subsequent matching answer. Chebolu–Lockridge https://arxiv.org/abs/2606.03791 (June 2026) still describes the general abelian 2-group classification as open, not necessarily every subquestion.

Important priority qualification: McLean, *Graded Nilpotent Algebras and Eggert's Conjecture* (2006), https://doi.org/10.1080/00927870600938415, abstract reports Eggert's inequality known when dim S^(2)≤4; this would already exclude the two dimension-seven profiles with dim im F=4, even though the 2019 question lists them. The other two profiles have square-image dimensions 5 and 6; that cited small-image bound alone does not settle them. Bergman's survey https://arxiv.org/abs/1206.0326 explicitly treats the general inequality as open (the earlier Hammoudi 2002 claimed proof is not used). I do not claim priority for the saturation theorem without a dedicated comparison against this literature, nor count the two dimension-seven profiles as distinct new problems. The direct four-case proof is complete regardless of the priority assessment.

**Verdict:** ACCEPT mathematically, all four groups, on pinned blob above. Source fidelity confirmed for arXiv v1. The new saturation classification is a separate provisional structural result and not an additional original-problem count. The unresolved tasks are final journal wording/priority (including detailed McLean/other Eggert results), independent review of the new arbitrary-rank theorem, and the rank-four exponent-eight nonsaturated cases. No Lean certificate is claimed; the proof is purely analytic.
