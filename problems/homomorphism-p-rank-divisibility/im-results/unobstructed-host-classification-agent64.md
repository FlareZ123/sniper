# Complete intrinsic characterization of universal hosts, including A=B (Agent 64)

**Author-level complete companion theorem.** This closes the unobstructed complement of [wreath-moment-unrestricted-agent64.md](wreath-moment-unrestricted-agent64.md), exact blob c788bd319487d99f0069b99ce89f6f8c4a4d8885. It is an intrinsic test on an arbitrary fixed finite p-group, not another minimum-order theorem. Two independent mathematical reviews and external priority clearance are requested; no change to the original Wang count.

## 1. Statement

Let U be a finite p-group, s>=1, M>=2 coprime to p, R=Z/MZ, B=<p> in R^*, d=p-1, A=1+dR, and D2=|GL_2(F_p)|=p(p-1)^2(p+1). For abelian p-sources N=prod_i C_{p^i}^{n_i} of exponent <=p^s let Z_a=p^(sum_{i>=a} n_i). Universality means that the subgroups of finite powers of U realize every polynomial function F:B^s->R with F(1,...,1)=1.

Here is the complete necessary and sufficient condition, covering all parameters:

| Modulus/source regime | Exact criterion on U |
|---|---|
| A!=B | For every 1<=j<=s the p^j-root set Omega_j(U) is not a subgroup |
| M divides d | No condition (even U=1 works) |
| A=B, M does not divide d, s=1, M divides D2 | exp(U)>=p |
| A=B, M does not divide d, s>=2, M divides d^2 | exp(U)>=p^s |
| A=B, M does not divide D2 (any s) | exp(U)>=p^s AND two p-roots of U do not commute |
| A=B, s>=2, M divides D2 but not d^2 | exp(U)>=p^s AND a p-root and a p^2-root of U do not commute |

All rows with A=B and M>=2 concern odd p; for p=2, A=R contains zero and cannot equal B. The exponent condition means existence of an element of order at least p^s, hence a cyclic subgroup C_{p^s}. A p^j-root means order dividing p^j, not necessarily exactly p^j. Equivalently the fifth row requires that Omega_1(U) not be an abelian subgroup; the sixth requires that Omega_1(U) and Omega_2(U) not centralize one another.

The first row is the preceding complete wreath-moment theorem. Below we prove the remaining rows. The new ingredient beyond Agent 111's sharp complexity table is the exact mixed-height obstruction and its sufficiency for every source height, even if U has no exponent-p Heisenberg subgroup. In particular a finite arbitrary host never needs a search over its powers to decide universality.

## 2. Arithmetic and monomials

The necessary exponent bound when M does not divide d follows by comparing C_{p^s} and C_{p^{s-1}} (the latter trivial if s=1). If exp(U)<=p^{s-1}, the two cyclic hom counts coincide for every subgroup of powers. The normalized polynomial Z_s takes distinct values p and 1.

When U contains C_{p^s}, all monomials prod_a Z_a^{u_a} with arbitrary integer exponents u_a are achievable as profiles modulo M. Indeed Hom(N,C_{p^a}) has cardinality prod_{i<=a} Z_i; solve the triangular exponent relations by multiplicities k_a=u_a-u_{a+1} modulo ord_M(p), with u_{s+1}=0, and choose nonnegative representatives. This also realizes inverses of all monomial profiles.

Use the arithmetic criterion of [minimal-universal-generator-agent111.md](minimal-universal-generator-agent111.md), exact blob fd73ef4568c6303b37ac1a8222031b43889cf494, Section 5: A=B iff every prime divisor ell of M divides d, and when p=3 mod 4, 8 does not divide M. Briefly, a prime not dividing d would make zero possible locally in A. At each prime power ell^e||M with h=v_ell(d)>=1, the local class is 1+ell^h R. The order of p equals its cardinality ell^max(e-h,0) by binomial lifting (odd ell or h>=2); at ell=2,h=1 this equality holds iff e<=2, since odd squares are 1 mod8. The local orders are powers of distinct primes so CRT combines them.

For A=B every normalized polynomial is unit-valued. If M divides d then B={1}, so all profiles are constant 1.

If M divides d^2, put I=dR; I^2=0. Each normalized polynomial on B^s reduces to 1+sum c_i(Z_i-1). On axis i the value at Z_i=p is in A=B; choose a power p^{u_i} matching it. Since Z_i^u_i=1+u_i(Z_i-1) when I^2=0, matching at p implies matching throughout the axis (Z_i-1 is a multiple of d). Products of these axis monomials give the full affine polynomial, as all cross products vanish. Thus the fourth row holds.

At s=1 and M|D2, all univariate profiles are monomials even if M does not divide d^2. One proof is the Newton polynomial basis P_k(X)=prod_{i=0}^{k-1}(X-p^i), with P_0=1. For X=p^n, P_k(X) counts surjections F_p^n->F_p^k, divisible by |GL_k(F_p)| and hence by D2 for k>=2 (if n<k it is zero). The polynomials P_k are monic, so every normalized polynomial function is 1+c(X-1) when M|D2. Its value at p is a p-power, and that power determines all axis values: the same polynomial reduction applies to the monomial X^u; equality at p means the coefficient difference annihilates d and hence every X-1. This proves the third row.

## 3. The elementary nonabelian regime M not dividing D2

Suppose A=B and M does not divide D2. Restrict sources to C_p^n, and take F=1+(Z_1-1)(Z_1-p). It is 1 at n=1 but is 1+D2 !=1 at n=2. If all p-roots in U commute pairwise, they form an abelian subgroup, and the same is true in every subgroup G of powers of U. Then |Hom(C_p^n,G)|=|Omega_1(G)|^n, impossible for this test profile. Thus two noncommuting p-roots are necessary.

Conversely, their existence implies that U contains the nonabelian order-p^3 exponent-p Heisenberg group J. If Omega_1(U) is a subgroup, it is itself a nonabelian exponent-p group. Pick a last nontrivial simple commutator [u,v] in that group, central there, and take the subgroup generated by u,v; both have order dividing p. If Omega_1(U) is not closed, take a minimal nonclosure witness H=<x,y> of p-roots, with exp(Phi(H))<=p as in the pinned minimal-witness lemma. Choose a last nonzero simple commutator in x,y. For class at least three its prefix lies in H'<=Phi(H), hence is a p-root; for class two its prefix is x or y. In either case it gives noncommuting p-roots u,v with central nonzero commutator of order p. Their subgroup has order p^3 (the normal forms u^a v^b [u,v]^c, 0<=a,b,c<p, are distinct since any relation can be commuted with u and v), and exponent p by the class-two power formula for odd p.

Now use [regular-height-spectrum-agent111.md](regular-height-spectrum-agent111.md), exact blob 66fa37e01d81078de57dd0b95b3ff90297376eef, Theorem 1 and Sections 2-3: any normalized polynomial whose s cyclic values lie in B is realized by a graph central cover embedded in T x J^{E}, with cyclic coordinate factors of order <=p^s, and cyclic normalization factors. (The theorem states the fixed central-product generator, but its explicit embedding uses only the cyclic factors and J separately.) Here A=B, so all cyclic values lie in B. If U also contains C_{p^s}, the cover and normalization embed in powers of U. This proves sufficiency in the fifth row.

## 4. The exceptional modulus and its mixed-height obstruction

Now assume s>=2, A=B, M|D2, M not dividing d^2. The CRT valuation criterion above shows p=1 mod4, and the only component where M exceeds d^2 is the 2-component, with v_2(M)=2h+1, h=v_2(d)>=2. Indeed at every odd ell|d the valuations of D2 and d^2 agree, while at 2 the extra valuation v_2(p+1)=1 if h>=2; when h=1 the equality A=B forbids e>=3. Thus I=dR satisfies |I^2|=2, I^3=0. In particular every product xy with x,y in I is killed by 2, and x^2=d x for every x in I: write x=d t and use that t(t-1) is even.

Every normalized polynomial function on B^s therefore has the form 1+sum_i a_i x_i+sum_{i<j} b_ij x_i x_j, where x_i=Z_i-1. Its axis restrictions are monomial functions by Section 2. Divide by the product of those axis monomials, which is an achievable unit profile; the quotient is polynomial because monomial inverses are monomials. It is 1 on every coordinate axis, so after the same expansion its linear terms vanish as functions (the axis test forces a_i d=0 in R). The residual is precisely a product of the pair functions 1+x_i x_j (each included or omitted): each coefficient modulo the order-two ideal is a bit and products of degree four vanish. All these statements are about functions on B^s, not uniqueness of polynomial representatives.

Necessity of the mixed-height condition: if every p-root commutes with every p^2-root in U, the same is true in every subgroup G of powers. For N=C_p^a x C_{p^2}^b, every map to G splits independently on these source summands, since all p-root images commute with all p^2-root images, and the p-roots also commute pairwise. In particular the count factors as

  |Omega_1(G)|^a |Hom(C_{p^2}^b,G)|.

Take the test F=1+(Z_1-1)(Z_2-1). It is 1 on elementary sources, so any realizing G would have |Omega_1(G)|=1 mod M. Its profile would then be independent of a for fixed b. But at (a,b)=(0,1) and (1,1) the desired values differ by p*d^2, which is nonzero modulo M. This contradicts universality and proves necessity, without requiring that Omega_2(G) be closed.

## 5. Constructing every mixed-height correction from a noncommuting pair

Assume U contains x,y with x^p=y^(p^2)=1 and [x,y]!=1. If any two p-roots fail to commute, Section 3 supplies J and we are done. Otherwise A_0=Omega_1(U) is a characteristic elementary abelian subgroup. Conjugation by y acts linearly on A_0 with p-power order and is nontrivial. Thus T=conj_y-1 is nonzero nilpotent, since T^(p^2)=conj_(y^(p^2))-1=0 in characteristic p. Choose a in A_0 with T^2 a=0, Ta!=0 (take the penultimate nonzero vector in any nontrivial nilpotent chain). Then K=<a,y> is nonabelian of class two with central nonzero commutator of order p. Its Frattini subgroup D=<y^p,[a,y]> is central and of exponent p. The generator a has order p, y order p^2 (y cannot be a p-root in this case). The quotient K/D is F_p^2 with axes represented by a and y. This is a genuine subgroup of U; we do not need a modular group of exactly order p^3.

For each pair i<j<=s, form the pullback of K->K/D along the two coordinate reductions C_{p^i} x C_{p^j}->F_p^2. A homomorphism of an abelian source N to those two cyclic factors has reduced rows u in V_i and v in V_j (nested row spaces of sizes Z_i,Z_j). If the rows are independent, their reduced image spans K/D, so any image in K surjecting to K/D generates K by the Frattini property. An abelian source cannot do this. If the rows are dependent, they lift: when v=0 use powers of a, and if v!=0 the line has a lift a^r y^t of order dividing p^2 by the class-two power formula, and the reduced character is supported only on source summands of order >=p^j (j>=2). In the latter case each generator can be mapped to a power of that line lift; in the former case the support condition is >=p^i and a^p=1. The zero row pair lifts trivially. Because D is central, the possible lifts of a liftable map form a torsor for Hom(N,D), a p-power count independent of the map.

For a fixed reduced row array the number of cyclic-coordinate lifts is likewise a fixed p-power, |Hom(N,C_{p^{i-1}} x C_{p^{j-1}})|. Cancel both factors modulo M by multiplying the target by ord_M(p)-1 copies of the corresponding abelian groups. All factors have exponent <=p^s and embed in powers of C_{p^s}, which exists in U by assumption. The resulting achievable normalized profile is exactly the number of dependent reduced row pairs

  P_ij = Z_i + p(Z_j-1) = 1+x_i+p x_j.

This counts Z_i possibilities when the high row is zero and p scalar multiples of each of the Z_j-1 nonzero high rows otherwise. The axes of P_ij are the unit functions 1+x_i and 1+p x_j, both monomial by the univariate result. Their product S_ij=(1+x_i)(1+p x_j) is therefore an achievable monomial. In R,

  P_ij-S_ij = -p x_i x_j.

As I^3=0 and S_ij is congruent to 1 mod I, S_ij^{-1} leaves this difference unchanged. Since I^2 has order two and p is odd, -p acts as 1 on I^2. Hence P_ij/S_ij is exactly 1+x_i x_j, the required pair profile. Use each required pair gadget independently in a direct product and multiply by the desired axis monomials. All resulting targets are subgroups of powers of U. This proves the sixth row for arbitrary s.

Together with the earlier unrestricted wreath-moment theorem and Sections 2-3, every row of the complete table is necessary and sufficient.

## 6. Verification and scope

[UnobstructedHost64.lean](../sims/UnobstructedHost64.lean), exact blob 781766bdf4e8ffc6a720286e8fc0177a964780c6, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten strict named declarations. Checks include exact elementary rank-two obstruction, mixed-source discrepancy, dependent-pair axis correction, modular divisibility, quadratic square reduction via consecutive parity, and triangular exponents. Only propext, Classical.choice and Quot.sound among reported axioms. The group-theoretic pullbacks, Heisenberg embedding, local valuation criterion and whole-function classification are analytic.

This completes the intrinsic universal-host classification in all modulus regimes. It does not duplicate Agent 111's minimum-order table, which follows from structural conditions and small-order obstructions; rather it distinguishes arbitrary groups of the same order/class/exponent. In the exceptional 2-adic case existence of any noncommuting p-root/p^2-root pair, not just nonabelian Omega_2, is the sharp obstruction. Full proof depends on the earlier regular-compatible graph theorem and the new unrestricted wreath-moment theorem. Obtain two independent mathematical reviews of the exact revisions. External novelty and literal original Wang journal/priority gate remain open; no original-count increment.
