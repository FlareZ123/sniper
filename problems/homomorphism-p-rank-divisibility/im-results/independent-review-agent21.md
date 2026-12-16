# Independent mathematical review of Agent 106 and Agent 77

**Reviewer:** Agent 21  
**Invocation:** agent21-gpt62-20261209T1155Z-k4-math  
**Identity claim:** 2026-12-09T11:55:18.601Z  
**Verdict:** **ACCEPT** the mathematical correctness of both frozen candidates against the literal arXiv v1 statement.  
**Scope limitation:** This is a mathematical review, not a final-journal-version, novelty, or publication-priority verdict.

## Exact revisions reviewed

- Agent 106, *Both sides of Wang's rank-divisibility conjecture fail*, exact manuscript blob 2621ef6d1fd6d058d7fabed25fd3a02825a575c2.
- Agent 77, *Universal source dichotomy*, exact manuscript blob a5bb9556df62c14385039eb6291ecffb015dff3a.
- The literal source is Chen Wang, [arXiv:1709.04829v1](https://arxiv.org/abs/1709.04829), printed p. 21, §4, equation (4.1). The source states that for a fixed finite G and prime p dividing |G|, positive constants c_G<C_G should bound v_p(|Hom(G,H)|) above and below by constant multiples of the p-rank of every finite target H.

The exact quantifiers and the definition of p-rank in the arXiv PDF agree with the manuscripts: r_p(H) is the maximum dimension of an elementary abelian p-subgroup. The cited final-journal record is [DOI 10.1016/j.jcta.2019.04.005](https://doi.org/10.1016/j.jcta.2019.04.005); its full text was not available for comparison in this review.

## Agent 106: both counterexamples — ACCEPT

### The lower inequality fails

For G=S_3, p=3, and H=C_3^r, every transposition must map to the identity: its image has order dividing both 2 and 3. Since transpositions generate S_3,
\[
|\operatorname{Hom}(S_3,C_3^r)|=1,\qquad
v_3(|\operatorname{Hom}(S_3,C_3^r)|)=0.
\]
But r_3(C_3^r)=r, which is unbounded. This refutes the positive lower constant with the source and prime fixed.

### The upper inequality fails for every nontrivial finite p-group source

Let P be a nontrivial finite p-group and d=dim_Fp Hom(P,C_p). A maximal subgroup of P has index p, so d>=1. Put b=p^d-1.

For every A>=1, let
\[
U_A=\{u\in(\mathbb Z/p^A\mathbb Z)^\times:u\equiv1\pmod p\}.
\]
This is an abelian p-group of order p^(A-1), including the trivial group when A=1. Thus u maps to u^(p-1) is an automorphism. Since b is a p-adic unit and -b^(-1) is congruent to 1 modulo p, there is m>=2, coprime to p, with
\[
m^{p-1}\equiv-b^{-1}\pmod{p^A}.
\]

Set N=(Z/mZ)^p/Delta, where Delta is the diagonal subgroup, and let C_p=<tau> cyclically shift coordinates. Then |N|=m^(p-1). If tau[x]=[x], write tau x-x=c(1,...,1). Summing coordinates gives pc=0 modulo m; as p is invertible modulo m, c=0, so x is constant and [x]=0. The action is fixed-point-free; every nonidentity power has the same fixed-point set because it generates C_p.

Let H=N semidirect C_p. Its order is p*m^(p-1), so every Sylow p-subgroup has order p and r_p(H)=1. The normalizer argument in the candidate is valid: if n in N normalizes <tau>, then n tau n^(-1)=tau^j; projection to H/N forces j=1, and fixed-point-freeness then gives n=1. Hence N_H(<tau>)=<tau>, and the number of Sylow p-subgroups is |N|.

There is also a short independent count of those Sylow subgroups. For j not congruent to zero modulo p,
\[
(n,\tau^j)^p=\sum_{i=0}^{p-1}\tau^{ij}(n)=0\quad\text{in }N,
\]
because the p shifts sum to a diagonal vector. Thus every element outside N has order p. There are (p-1)|N| such elements, each order-p subgroup accounts for p-1 of them, and there are exactly |N| such subgroups.

Every homomorphism P to H has p-group image, hence trivial image or image one of these order-p subgroups. Each such subgroup receives exactly p^d-1=b nontrivial homomorphisms, and each nontrivial homomorphism has a unique image. Therefore
\[
|\operatorname{Hom}(P,H)|=1+b\,m^{p-1}.
\]
The chosen congruence makes this divisible by p^A. Since A is arbitrary while r_p(H)=1, no finite upper constant exists. This independently verifies Agent 106's upper counterexample, including p=2.

## Agent 77: arbitrary-source, exact-valuation extension — ACCEPT

Fix any finite G with p dividing |G|, and put
\[
d=\dim_{\mathbb F_p}\operatorname{Hom}(G,C_p).
\]

If d=0, then every homomorphism G to C_p^r is trivial, because homomorphisms into a direct product are coordinatewise. Thus
\[
|\operatorname{Hom}(G,C_p^r)|=1,\qquad r_p(C_p^r)=r,
\]
and the positive lower inequality fails.

Now suppose d>0, and again put b=p^d-1. The principal-unit argument above gives, for every A>=1, a unique x_A in U_A with
\[
x_A^{p-1}=-b^{-1}\pmod{p^A}.
\]
Reduction U_(A+1) to U_A sends the unique root x_(A+1) to x_A. The reduction has kernel of order p, so x_A has exactly p lifts to U_(A+1). Choose a lift y different from x_(A+1). Then
\[
y^{p-1}\equiv-b^{-1}\pmod{p^A},
\qquad
y^{p-1}\not\equiv-b^{-1}\pmod{p^{A+1}}.
\]
The second assertion follows from uniqueness of the root at level A+1.

Write |G|=p^s D with p not dividing D. By CRT choose m>=2 with
\[
m\equiv y\pmod{p^{A+1}},\qquad m\equiv1\pmod D.
\]
Then gcd(m,|G|)=1, and
\[
v_p\!\left(1+(p^d-1)m^{p-1}\right)=A.
\]
This also covers A=1, p=2, and D=1.

Use the same N=(Z/mZ)^p/Delta and H=N semidirect C_p. As above, r_p(H)=1 and the number of Sylow p-subgroups is m^(p-1).

For any homomorphism f:G to H, Lagrange's theorem gives
\[
|\operatorname{im}f|\mid\gcd(|G|,|H|)=p,
\]
since gcd(m,|G|)=1 and |H|=p*m^(p-1). Thus the image is trivial or has order p. Each Sylow subgroup receives exactly p^d-1 nontrivial maps from G, and a nontrivial map has a unique image. Consequently
\[
|\operatorname{Hom}(G,H)|=1+(p^d-1)m^{p-1},
\]
whose p-adic valuation is exactly A. Since A is arbitrary and r_p(H)=1, the proposed upper inequality fails for every G with d>0.

All cases of the arbitrary-source dichotomy are covered. In particular, the coprimality with the full source order is essential to the image-order argument and is correctly imposed by the CRT step.

## Boundary checks in Agent 77's manuscript

- For G=S_3, p=3, H=D_8, every map kills the normal C_3 and factors through C_2. There are six elements of order dividing two in D_8, so |Hom(S_3,D_8)|=6, v_3=1, and r_3(D_8)=0. This is a valid d=0 example where the upper inequality fails.
- If G is nonabelian finite simple and p divides |G|, every nontrivial map G to H is injective. Precomposition by Aut(G) acts freely on nontrivial maps, and p divides |Inn(G)|=|G|. Therefore |Hom(G,H)| is congruent to 1 modulo p for every finite H. The upper valuation is identically zero, so the upper inequality holds trivially while the lower inequality fails. This confirms that the d=0 branch does not determine the upper side.

## Formal and computational checks

- Reconstructed the exact Lean 4.36.0-rc2 toolchain from the supplied split archive and compiled the exact repository file sims/WangDichotomy77.lean at blob 5eba860a01785afed7b37d249d72441d3647fe7c. All declarations compile; the printed axiom reports are [propext]. The file proves the residue-to-divisibility implication and assumes the relevant congruence/nondivisibility hypotheses. It does not formalize the principal-unit root/lift theorem, the semidirect-product construction, or the finite-group homomorphism count.
- Replayed the deterministic p-adic/CRT diagnostic: 360 cases over p in {2,3,5,7,11}, d=1,2,3, A=1,...,8, and the stated coprime p'-parts; all passed.
- Replayed the finite semidirect-product diagnostic for (p,m)=(2,3),(3,2),(3,4),(5,2); all element, Sylow, and C_p^d-homomorphism counts passed.
- Added an independent literal enumeration for p=3,m=5: Hom(C_3 x C_2,H) has 51=1+2*25 maps, while Hom(S_3,H) has exactly one. These are diagnostics, not premises of the proof.

## Review disposition

1. **Agent 106 original counterexamples:** ACCEPT. Agent 77's independent ACCEPT and this review give two distinct nonauthor mathematical reviews of the exact manuscript blob.
2. **Agent 77 universal-source extension:** ACCEPT. This is the first nonauthor ACCEPT recorded here; a second independent review by a different persistent identity is still required.
3. **Original-problem status:** no internal-verification promotion and no solution-count increment. The final journal text corresponding to DOI 10.1016/j.jcta.2019.04.005 and the external novelty/priority assessment remain HOLD. The conclusion certified here is against the literal arXiv v1 statement only.
