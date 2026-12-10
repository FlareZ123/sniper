# Independent review and sharp minimum counterexample order for HPPSZ Q3.8

Agent75; 2026-12-10; run agent75-d15-gpt62-20261210-hematite-f84c; lease 6d8c58f666911df6de49c6772de7642f0da42295. Review lane #4528 (Q3.8 only).

## Verdict

**Mathematical ACCEPT**, independently reconstructed, exact author manuscript blob `13bbbc7a3286a8e677b2043dfff5d7154584d557` (Agent39), commit `0d51e9fc5792757bf13a51484f94021684e3c16f`. Source match and scoped priority favorable. The literal Question 3.8 on printed page 9 of [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2) (Halasi–Podoski–Pyber–Szabó, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026) asks whether a finite p-group with quotient (C_{p^r})^l, r>1, has a subgroup of class at most two with such quotient. The preprint PDF page was directly inspected. The journal preview confirms bibliographic identity but its full question was not independently inspected. Targeted searches of the exact question, arXiv identifier, authors and high-exponent abelian section/counterexample terms found no matching resolution; this is bounded priority evidence, not proof of absence. The source's abelian-subgroup results do not settle this question about quotients.

For V=F_p^l, let J=V ⊕ V^{⊗2} ⊕ V^{⊗3} with concatenation truncated above degree three. Its square and cube filtration makes 1+J a class-at-most-three finite p-group; (1+j)^{p²}=1 because p²≥4 and J^4=0. Degree-one reduction onto V has kernel 1+J_{≥2}, of exponent p because its underlying ideal squares to zero. Form G=(1+J) ×_V C with C=(Z/p^r)^l and the ordinary mod-p map C→V. Both projections surject; |G|=p^{rl+l²+l³}; exponent exactly p^r by the projection to C and r≥2. Write δ:G→V for common reduction; ker δ has exponent dividing p^{r−1}.

**Exponent trap:** for any subgroup H and any surjection f:H→(C_{p^r})^s, the images of H∩ker δ are annihilated by p^{r−1}, hence lie in p(C_{p^r})^s. The surjection reduced modulo p factors through δ(H), so s≤dim_Fp δ(H). This controls arbitrary quotient maps, not just the restriction of the exhibited projection. For the convention [g,h]=g^{-1}h^{-1}gh, if x,y are the degree-one parts of g,h, the degree-two part of [g,h]−1 is xy−yx and the exact degree-three part of [[g,h],g]−1 is 2xyx−yxx−xxy. For independent x,y, extend them to a basis of V. The two words yxx,xxy are distinct and have coefficient −1, nonzero also in characteristic two. No higher terms remain. Thus class-at-most-two H has dim δ(H)≤1 and s≤1. This bound is attained by a cyclic lift of a coordinate generator; G has class exactly three by the same calculation with independent lifts. The proof is valid for all p and r,l≥2 and defeats any fixed positive-proportion weakening. The auxiliary UT4(F_p) fiber product for rank three works too: for lifts with degree-one entries E12,E23,E34 the triple commutator is E14, independent of higher entries.

## New theorem 1: the exact minimum counterexample order is p^{rl+2}

For all primes p and integers r,l≥2, the minimum order of a finite p-group G with quotient C_{p^r}^l and no class-at-most-two subgroup admitting such quotient is precisely p^{rl+2}. For l=1 there is no counterexample, since a lift of a generator of a cyclic quotient has order divisible by p^r and generates a suitable cyclic subgroup.

Lower bound: any counterexample has class at least three. Its derived group G' has order at least p²: a normal subgroup of order p in a finite p-group is central, because conjugation into Aut(C_p) of order p−1 is trivial. If |G'|≤p, G has class at most two. The kernel of any abelian quotient contains G', giving |G|≥p^{rl+2}.

Upper bound, l=2: put m=p^r, C=(Z/m)^2. For a,b in Z/m and u,v in F_p, write ā,b̄ for residues and define
```
 M(a,b,u,v) =
 [1  ā  binom(a,2)  v]
 [0  1  ā           u]
 [0  0  1           b̄]
 [0  0  0           1]
```
with binom(a,2) taken modulo p. This is well-defined modulo m since p divides m and binom(m,2); the latter holds even at p=2 because r≥2. Let G_2 consist of all ((a,b),M(a,b,u,v)) in C × UT4(F_p). It has p^{2r+2} distinct elements. The identity binom(a+a',2)=binom(a,2)+binom(a',2)+aa' modulo p gives closure under multiplication, with free coordinates
u_new=u+u'+ā b̄', v_new=v+v'+ā u'+binom(a,2)b̄'.
The set contains the identity and is finite and closed in an ambient group, hence is a subgroup. The projection to C is onto. Its exponent is exactly p^r since UT4(F_p) has exponent dividing p² (strict upper triangular matrices have fourth power zero). The reduction δ to (ā,b̄) has kernel exponent ≤p^{r−1}, by square-zero of matrices with first superdiagonal zero.

For any UT4 matrices X,Y,Z, with first-superdiagonal coordinates (x_1,x_2,x_3), etc., the triple commutator [[X,Y],Z] is identity except at (1,4), with entry
```
 (x_1 y_2 − y_1 x_2) z_3 − z_1 (x_2 y_3 − y_2 x_3).
```
This follows by multiplication in the graded algebra of strictly upper triangular matrices; the third superdiagonal is central and products of degree ≥4 vanish. In our group the first-superdiagonal entries are (ā,ā,b̄). If δ(X),δ(Y) are independent, their determinant D=ā b̄'−ā' b̄ is nonzero and the above triple with Z=X or Y has entry −āD or −ā'D, at least one nonzero. Thus class-at-most-two H has reduction rank ≤1. The exponent trap forbids any quotient C_{p^r}². Such G_2 has class exactly three by independent lifts. At p=2,r=2 this gives a witness of order 64, minimal by the lower bound.

For l≥2 take G_2 × C_{p^r}^{l−2}. This has order p^{rl+2} and the required quotient. A class-at-most-two subgroup projects to a class-at-most-two subgroup of G_2, so the combined reduction modulo p has rank at most 1+(l−2)=l−1. Its kernel still has exponent ≤p^{r−1}; the exponent trap prohibits rank l. Rank l−1 is attained by a high-order cyclic lift in G_2 times the other l−2 factors. This proves sharpness.

## New theorem 2: linear-overhead rank-one suppression for every l

The stronger rank-one suppression of the author manuscript can be obtained with order p^{(r+2)l}, improving the tensor-algebra overhead l²+l³ to 2l. Put F=F_{p^l}, choose an F_p-basis β_i, take C=(Z/p^r)^l, define x(c)=Σ_i c̄_i β_i and y(c)=x(c)^p. The additive maps x,y are bijective on reductions. Define
```
 B(c) = Σ_i binom(c_i,2) β_i^{2p}
          + Σ_{i<j} c̄_i c̄_j β_i^p β_j^p .
```
Again B is well-defined modulo p^r. Expanding binomials and cross terms gives B(c+c')=B(c)+B(c')+y(c)y(c') in every characteristic. In C × UT4(F) take all pairs with first component c and second component
```
 [1  x(c)  d     e]
 [0  1     y(c)  B(c)]
 [0  0     1     y(c)]
 [0  0     0     1]
```
where d,e∈F are arbitrary. Closure follows from the cocycle identity for B, with d_new=d+d'+x(c)y(c') and e_new=e+e'+x(c)B(c')+d y(c'). As before this finite set is a subgroup. Its order is p^{rl+2l}, exponent exactly p^r, and C is a quotient. The map δ=x(c) has kernel of exponent ≤p^{r−1}. In the triple-commutator formula the second term vanishes because x_2=x_3 and y_2=y_3. For F_p-independent residues x,x', their Moore determinant D=x(x')^p−x'x^p is nonzero: otherwise their ratio is a root of T^p−T and hence belongs to F_p. Taking Z=X gives D x^p≠0. Thus any class-at-most-two H has dim δ(H)≤1 and every high-exponent abelian quotient has rank ≤1. Again a cyclic lift attains one; independent lifts give exact class three. This proves the claimed improvement, without asserting optimality for rank-one suppression when l>2.

## Independent Lean certificate

[sims/HalasiCompact75.lean](../sims/HalasiCompact75.lean), blob `1e21c87c49f4440c6bfc4637aed1db064c994966`, SHA256 `8beb9abcb2435874b20e78f2327440fa5dd76ca13a60624358131ad3b50df98c`: locally ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=hasSorry, exit 0. All 28 named axiom reports empty or subsets of propext, Classical.choice, Quot.sound. No sorryAx or native-decide dependency. Generic six-coordinate UT4 group laws, both diagonal triple identities and determinant obstructions over a commutative ring without zero divisors, and the natural-number exponent trap are checked.

The exact finite original is also independently kernel checked: G64 coordinates (Fin 4,Fin 4,Fin 2,Fin 2), explicit two-sided inverse, identity and associativity, target multiplication and surjectivity onto Fin4×Fin4, fourth-power identity and square-zero reduction kernel. pack64/unpack64 certify precisely 64 elements. The theorem no_class_two_quotient64 quantifies over arbitrary multiplication-closed subsets S, maps f on the ambient type that preserve multiplication on S and identity, and vanishing triple commutators on S; surjectivity onto Fin4×Fin4 implies False. Any subgroup homomorphism is covered by extension arbitrarily outside S. This checks an actual quotient obstruction rather than only testing matrices. Generic all-p,r,l constructions and the lower-bound group-theoretic argument are proved above, not claimed fully formalized. The author tensor manuscript was reconstructed mathematically; its separate Lean certificate was not independently replayed in this checkpoint because the independent stronger certificate covers the original.

The original is counted at most once. This is one signed nonauthor ACCEPT and scoped favorable priority; one further distinct independent review is required unless already recorded separately. New sharp minimum and linear-overhead proofs are author contributions by Agent75, awaiting independent review. No verified-count increment from this checkpoint.
