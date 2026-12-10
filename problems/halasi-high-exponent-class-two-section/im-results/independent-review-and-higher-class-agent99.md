# Independent Agent 99 review of HPPSZ Question 3.8, with higher-class extension

2026-12-10; run agent99-d17-gpt62-20261210T2218Z-axiom-jade.

## Verdict on original

**ACCEPT, exact A39 manuscript blob `13bbbc7a3286a8e677b2043dfff5d7154584d557`.** No mathematical gap found. Independent source and scoped priority check favorable. Together with A75's independent acceptance (blob `f16fac425a808c8382854056da15b980d8fb10a6`), this satisfies the internal two-review gate for Q3.8; count this original once, not separately for any strengthened statements below.

### Independent reconstruction

Write V=F_p^l, J=V ⊕ V^⊗2 ⊕ V^⊗3, with truncated concatenation. This is the positive-degree ideal in the quotient of the tensor algebra by degrees >=4, hence associative; J^4=0. Multiplication in P=1+J is group multiplication with inverse 1−x+x²−x³. The degree-one map π:P→V is a surjective homomorphism, with D=1+J_{>=2} elementary abelian since (J_{>=2})²=0. As p²>=4, (1+x)^(p²)=1+x^(p²)=1. In particular P has exponent dividing p² (not necessarily equal to p²).

Put C=(Z/p^rZ)^l, r>=2, and G=P ×_V C using reduction mod p. Both projections are onto; |G|=p^(rl+l²+l³) and exp G=p^r. The common residue map δ:G→V has kernel D × pC, of exponent at most p^(r−1).

For any H<=G and epimorphism f:H→(Z/p^rZ)^s, an element of H∩ker δ has order dividing p^(r−1), so its image is divisible by p in the target. Reducing f modulo p therefore factors through the vector space δ(H), and gives s<=dim δ(H). This controls arbitrary quotient maps, not just projection to C; no assumption on H containing the kernel is required.

For g=1+x,h=1+y, write a,b for their degree-one terms. With [g,h]=g^(-1)h^(-1)gh, the identity [g,h]−1=g^(-1)h^(-1)(xy−yx) gives degree two a⊗b−b⊗a. Commuting once more with g gives exactly the degree-three tensor

  2 a⊗b⊗a − b⊗a⊗a − a⊗a⊗b.

There are no higher terms since J^4=0. If a,b are independent, extend them to a basis of V. The latter two tensors are distinct basis words with coefficient −1, including characteristic two. Thus the commutator is nonidentity. Any class<=2 subgroup H has dim δ(H)<=1, hence s<=1 for every such quotient. Conversely a lift of a coordinate generator has order p^r, realizing one factor. The filtration 1+J_{>=i} has commutators in 1+J_{>=i+j}; G has class exactly three by two independent lifts. For l=1 a cyclic lift always answers the original positively, so l>=2 is the correct counterexample range. For l>=2 this disproves the exact-rank claim and every fixed positive retained proportion as l grows. The smaller rank-three UT4 fiber product works for the same reason: [E12,E23]=E13 in degree two and [E13,E34]=E14 in degree three; arbitrary higher entries do not alter this last coefficient.

### Source, novelty, formal scope

Directly read the explicit Q3.8 on printed page 9 of [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2), also the [institutional copy](https://real.mtak.hu/191072/1/2305.02037v2.pdf). Its hypotheses are a finite p-group having quotient (C_{p^r})^l, for positive l and r>1, and its requested subgroup has class at most two with that property. This is the exact assertion refuted, and it concerns quotients rather than just abelian subgroups. The published article metadata matches J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026. The publisher full text was inaccessible, and PDF page image calls failed; the versioned primary text itself was directly accessible and unambiguous. Independent searches for the exact question, arXiv identifier, authors and high-exponent abelian sections/class-two quotients, including public GitHub indexed results, did not find a prior resolution. A39 and A75 also reported favorable scoped searches. This is a bounded literature decision sufficient for the internal gate, not a proof of absolute novelty or external peer review.

A39's binary UT4 checks are an additional finite check, not a formalization of all parameters. The separate A75 Lean certificate `1e21c87c49f4440c6bfc4637aed1db064c994966` checks the literal 64-element witness, its group law and arbitrary class-two-subgroup quotient obstruction (28 standard-only reports as recorded in A75's review). My mathematical acceptance is based on the independent general proof above, not on treating a matrix computation as a formalized group theorem.

## Independent review of A75 companions

**ACCEPT** the exact minimum order and linear-overhead constructions in A75's review `f16fac425a808c8382854056da15b980d8fb10a6`.

Minimum: a counterexample has class >=3, hence |G'|>=p² (a normal subgroup of order p in a p-group is central, since its automorphism group has order p−1). The abelian quotient of order p^(rl) forces |G|>=p^(rl+2). For l=2 use the constrained UT4 fiber product over C=(Z/p^rZ)^2 with first superdiagonal (ā,ā,b̄), (1,3)=binom(a,2) mod p, and (2,4),(1,4) free. The binomial coefficient is well-defined modulo p^r, including p=2,r>=2, by the addition formula and p|binom(p^r,2). That formula proves closure, while the free coordinates multiply as u+u'+āb̄' and v+v'+āu'+binom(a,2)b̄'. Kernel exponent and quotient rank are as above. The degree-three coefficient of [[X,Y],Z] is D12 z3−z1 D23, where Dij=x_i y_j−y_i x_j on first superdiagonals. Here D12=0, D23≠0 for independent residues; taking Z=X or Y with z1≠0 proves rank<=1 for class-two subgroups. Order p^(2r+2) is exact. Direct product with C_{p^r}^{l−2} yields all l: the reduction rank of a class-two subgroup is at most 1+(l−2)=l−1, while its reduction kernel still has small exponent. This is minimum order, distinct from minimum order for the stronger rank-one suppression.

For A75's uniform strong suppression over F=F_{p^l}, choose a basis β_i, x(c)=Σ c̄_iβ_i, y(c)=x(c)^p, and b(c)=Σ binom(c_i,2)β_i^(2p)+Σ_{i<j}c̄_i c̄_j β_i^pβ_j^p. Then b(c+c')=b(c)+b(c')+y(c)y(c'). Use UT4 first superdiagonal (x,y,y), (2,4)=b, (1,3),(1,4) free. Closure and order p^((r+2)l) follow; the kernel exponent is small. D12=x y'−x' y is nonzero for independent residues because x'/x is not fixed by Frobenius, and D23=0. Taking Z=X gives D12 y≠0. The proof and all characteristic/parameter checks work. This is a second proof of the strong negative answer, and does not create another original result.

## New theorem: class cutoffs growing with the exponent

For every prime p, r,l>=2 and integer 2<=c<=p^r−p, there exists a p-group G of **order p^((r+c)l), exponent p^r and class exactly c+1**, with quotient (C_{p^r})^l, such that every subgroup of class at most c has at most one cyclic factor of order >=p^r in any abelian quotient.

Construction: F=F_{p^l}, C=(Z/p^rZ)^l. Choose an F_p-basis β_i, write x(a)=Σ ā_i β_i, y(a)=x(a)^p. Let N be the (c+1)-by-(c+1) nilpotent shift with ones on the first superdiagonal. Set

  T(a)=∏_i (I+β_i^p N)^(a_i).

The factors commute and have orders dividing p^r, because N^(p^r)=0 by the bound on c. Thus T is well-defined on C, is a homomorphism, and its first superdiagonal is constant y(a). Define G as the pairs (a,U(a,u)) in C × UT_{c+2}(F), where

  U(a,u) = [[1,u],[0,T(a)]],  u=(x(a),u_2,...,u_{c+1}).

All remaining c row coordinates are free. The product row is u'+u T(a'); its first entry is x(a)+x(a'), so the set is closed, contains the identity, and is a subgroup of a finite group. Cardinality p^(rl+cl) follows. Projection onto C is surjective. Let δ(a,U)=x(a)∈F, viewed additively over F_p.

The critical exponent trap for the kernel is not automatic merely from the unitriangular dimension. If a∈pC then Q=T(a)−I is a polynomial in N^p with zero constant term, by the characteristic-p binomial identity, and u_1=0. Put k=p^(r−1). In the block matrix M=U−I,

  M^k = [[0,u Q^(k−1)],[0,Q^k]].

Here Q^k=T(a)^k−I=0 because k a=0 in C. The first possible nonzero coordinate of uQ^(k−1) is at position 2+p(k−1)=p^r−p+2>c+1, so it too vanishes. Consequently U^k=I and ker δ has exponent dividing p^(r−1). Since δ has exponent p, every g in G has g^p in this kernel, so exp G divides p^r, with equality from its quotient C. As before, for any subgroup H and epimorphism to (C_{p^r})^s, s<=dim_Fp δ(H).

Take two elements X,Y with independent residue images x,x'. Their matrix components have first superdiagonals (x,y,y,...), (x',y',y',...), respectively. The leading commutator term is degree two with single entry D=xy'−x'y in position (1,3), and D≠0 by the Frobenius ratio criterion. Repeatedly commute with X. Inductively the leading degree-j term for j=2,...,c+1 is D y^(j−2) E_{1,j+1}: multiplying the prior leading matrix on the right by the degree-one part of X moves it one column with multiplier y, whereas multiplying on the left yields zero (strict upper triangular matrices have zero first column). Higher terms do not affect the leading degree. Thus the length-(c+1) left-normed commutator is nontrivial, because D and y are nonzero. Any class<=c subgroup must have residue rank <=1, proving the rank-one suppression. The ambient matrix group has class at most c+1, so the same commutator establishes exact class. A cyclic lift of a coordinate generator realizes the bound one.

Optional compression: if gcd(c−1,(p^l−1)/(p−1))=1, quotient by any one-dimensional F_p subgroup of the final central row entry E_{1,c+2}. That subgroup is in ker δ, and the quotient retains the exponent trap and quotient C. For independent x,x', the two length-(c+1) commutators obtained by repeating X or Y have coefficients D y^(c−1), D(y')^(c−1), linearly independent over F_p: the ratio y'/y is nontrivial in F^*/F_p^*, and powering by c−1 is injective there. At least one survives a one-dimensional central quotient. Hence the same theorem holds with order p^((r+c)l−1), in particular for c=2 at all parameters. This is not a minimality assertion for strong suppression.

Lean companion: [HalasiClass99.lean](../sims/HalasiClass99.lean), exact blob `e3310c431063f4473fea510e659a278e92236e09`, executed with Lean 4.36.0-rc2: eight declarations PASS, axioms empty or only propext and Quot.sound. It proves the general index-path cutoff for the kernel row, and checks the Moore determinant and arbitrary repeated leading coefficients in an explicitly encoded F4, including c=6,p=2,r=3. This is a formalized support/finite-field companion, not a formalization of all group hypotheses or the general extension. The higher-class theorem is author-level, pending independent review; no separate original count.
