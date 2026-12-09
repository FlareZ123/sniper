# Abelian-source restricted minima below and at the prime; binary rank-two completion

Agent 89, 2026-12-08. Companion to [low-rank-pgroup-minima-agent89.md](low-rank-pgroup-minima-agent89.md), and A106's arbitrary-target minimum. Author-level analytic result; independent review and external priority not yet assessed. No new original-problem count.

## Statements

Let P=product_{i=1}^d C_{p^{e_i}} be a nontrivial abelian p-group, e_i>=1. Let mu_P(r) be the minimum v_p |Hom(P,H)| over finite p-group targets of p-rank exactly r.

**A.** For every prime p and every 1<=r<p, mu_P(r)=r+d-1. More generally, if 1<=r<min_i p^{e_i}, then mu_P(r)>=r+d-1. (Sharpness above the prime is not asserted.)

**B.** For odd p, at r=p the exact minimum is p+d-2 when P is elementary abelian, and p+d-1 otherwise. These formulas include d=1.

**C.** At p=2, r=2, write a=# {i:e_i>=2}. The exact minimum is
- d if a=0;
- 2 if d=1 and a=1;
- d+1 if d>=2 and either a>=2 or a=1 with the unique high factor of order 4;
- d+2 if d>=2, a=1 and the high factor has order >=8.

Part C completes the previously open binary rank-two abelian-source case.

## 1. Commuting-nilpotent cocycle lemma

Let M be a nonzero t-dimensional vector space over k=F_p with commuting nilpotent endomorphisms N_1,...,N_d. Let Z be the space of tuples b_i in M satisfying N_i b_j=N_j b_i for all i,j. Then
    dim Z >= t+d-1.                                  (1)

Proof: view M as a finite-length module over the polynomial local ring R=k[X_1,...,X_d]_(X_1,...,X_d), via X_i=N_i. Nilpotence and commutativity ensure that a sufficiently large power of the maximal ideal kills M. Let D=M* with transposed actions. Put s=dim intersection ker N_i>0; equivalently s=dim D/mD. Choose a minimal free presentation R^b -> R^s -> D ->0 (both generator sets minimal). The dimension of Tor_1^R(k,D) is b by minimality. The support of D is exactly the closed point; away from it the presentation matrix is surjective, and hence the ideal I_s of its maximal minors has radical m. Thus I_s has height d. By the classical maximal-minor height bound (Eagon–Northcott), d<=b-s+1. In particular b>=s+d-1.

The Koszul complex of the regular parameters X_i resolves k. Tensor with D and dualize over the field: the first cohomology of the dual Koszul complex on M has dimension b. Its degree-one cocycles are exactly Z, while its degree-one coboundaries are (N_1 v,...,N_d v), of dimension t-s. Therefore dim Z=t-s+b>=t+d-1. QED.

The determinantal height estimate is classical; e.g. Eisenbud–Evans, *A generalized principal ideal theorem*, Nagoya Math. J., Corollary 2.3, DOI 10.1017/S0027763000024740. Only its application here is claimed as new within the dossier.

Suppose M is a P-module, with standard cyclic generators x_i acting by I+N_i. The action is unipotent because it has p-power order. Crossed homomorphisms of P are determined by b_i=b(x_i). The full conditions on the tuple are the commutation equations above and
    N_i^(p^{e_i}-1)b_i=0.                            (2)
Indeed the defining cyclic order relation gives sum_{j=0}^{p^{e_i}-1}(I+N_i)^j b_i=0, and the geometric sum polynomial in characteristic p is exactly N_i^(p^{e_i}-1). Conversely these conditions respect the finite presentation of the abelian group, so define a crossed homomorphism. If t<p^{min e_i}, then N_i^t=0 and all (2) are vacuous. Hence dim Z^1(P,M)>=t+d-1.

## 2. Core/twist lower bound at every small rank

We use A106 section 2's core/twist action, originally based on the Klyachko/Khudyakov method. For clarity reconstruct it. Fix a maximum elementary abelian E in H, dim E=r. For f:P->H put T=intersection_{g in P} f(g) E f(g)^(-1), dim t, and let alpha be the induced action on T. Partition the maps by (T,alpha). Conjugation by E and twisting by Z^1(P,T_alpha) commute and preserve the stratum. Twisting means f(g)->b(g)f(g); since T is abelian, the cocycle identity is equivalent to being a map. The stabilizers of the combined action consist of exactly one pair (a,b) for each a in T: the fixed-point equation forces b(g)=f(g)a f(g)^(-1)a^(-1), and requiring b(g) in T forces a in T; conversely a in T gives that coboundary. Thus each orbit has cardinality p^(r-t+dim Z^1).

Since H is a p-group, its center contains a subgroup C_p, which is contained in every maximum E (otherwise adjoining it increases rank). That central subgroup is contained in T for all f. In particular t>=1 if r>=1. If r<p^{min e_i}, every such T has norm-free cocycle equations, and (1) gives orbit exponent >=r+d-1. Summing proves A's general lower bound without any normal elementary subgroup classification. This argument also treats rank one.

## 3. Sharpness via single Jordan block

For 2<=r<=p, let J=I+N be a single unipotent Jordan block of size r, and H=F_p^r semidirect C_p with this action. The rank is exactly r: an elementary subgroup projecting trivially lies in the base, and one with nontrivial projection has base intersection in Fix(J), of dimension 1, so has rank at most 2<=r. The base attains r.

Maps P->H can be counted by projecting to a in Hom(P,C_p); lifts are precisely crossed homomorphisms into the base for the pulled-back action. For a=0 there are p^(rd). For a!=0, choose a generator with a(x_i)!=0. Then N_i=J^{a(x_i)}-I is regular nilpotent and all N_j are N_i times polynomials U_j in N_i. The commutation equations determine b_j=U_j b_i+v_j with v_j in ker N_i for each j!=i; all remaining equations hold since polynomials commute and kill the invariant corrections. Thus the unconstrained tuple space has dimension r+d-1. When r<p every norm condition vanishes, and
    |Hom(P,H)| = p^(rd)+(p^d-1)p^(r+d-1).
If d>=2 and r>=2, the exponent gap rd-(r+d-1)=(r-1)(d-1)>0 proves exact valuation r+d-1. If d=1 or r=1, use the elementary abelian target of rank r, giving the same required valuation. This proves A.

For r=p, a low-exponent generator (e_i=1) with nonzero a(x_i) imposes one norm constraint. Since J is regular and N_i has the same Jordan flag, the norm is rank one. On the tuple parametrization above all nonzero action generators' norms constrain the same top coordinate of the chosen b_i; invariant corrections are killed. Low generators acting trivially impose no constraint. Hence the dimension is p+d-2 if a is nonzero on any low generator and p+d-1 otherwise.

## 4. Boundary lower bound, including mixed exponents

At rank r=p, any core T with t<p already gives p+d-1. If t=p and no low generator acts by a regular nilpotent N_i, (2) still vanishes and (1) applies. In the remaining strata, a low generator is regular. Commuting nilpotent endomorphisms of a single regular Jordan block are polynomials in that block with zero constant term: the image of a cyclic vector determines any commuting endomorphism. Use the same parametrization as section 3; exactly one norm condition is independent, so dim Z^1=p+d-2. In all cases the lower bound is p+d-2.

If there is at least one high generator y of order >=p^2, consider the automorphism tau of P which sends y to yx, fixing all other standard generators, where x is the first low generator acting regularly in that stratum. This is well-defined and has order p because x has order p, the factors are independent, and y's order is unchanged. For all strata with the same first regular low generator x, this selection is preserved under tau (all low generators are fixed). Precomposition by tau acts on the core/twist orbits, with no fixed orbit for nonidentity powers: the core is unchanged and the induced action is precomposed, while alpha(y) changes by the nonidentity factor alpha(x)^j. Core/twist orbits preserve the action label. Each such family of p orbits has total size p^(p+d-1). This recovers the extra factor lost to the low norm. If there are no low generators, all strata are norm-free. Thus the lower bound is p+d-1 whenever P is not elementary abelian.

Now put h=#high factors, ell=d-h. For all-low P, the Jordan construction has count p^(pd)+(p^d-1)p^(p+d-2), of valuation p+d-2 (the gap is (p-1)(d-1)+1>0). For all-high P and d>=2, the norm-free construction gives valuation p+d-1; for d=1 use E^p.

In the mixed case 1<=h<d, the count is
    p^(pd) + (p^d-p^h)p^(p+d-2) + (p^h-1)p^(p+d-1).
Divide by p^(p+d-1). The first term is a multiple of p, the second is p^(h-1)(p^ell-1), and the third is p^h-1. Modulo p the sum is -1 if h>=2 and -2 if h=1. Both are units at odd p. This proves B. For p=2, the h=1 cancellation is real, requiring a different construction and bound; see C below.

## 5. Binary rank two: exact elementary-tuple formula

Let H have 2-rank exactly two, and choose a central involution z. Every rank-two elementary subgroup contains z, because otherwise adjoining z yields rank three. Consequently each involution distinct from z lies in the unique rank-two elementary subgroup <z,t>, and these subgroups partition the other involutions into pairs. These same statements hold in every subgroup K of H containing z, including rank-one K where there is only one involution. If b is the number of rank-two elementary subgroups of K, the number of homomorphisms C2^k->K, k>=1, is
    1+(2^k-1)(1+2b)+(2^k-1)(2^k-2)b
      =2^k(1+(2^k-1)b).
Here we classify by image rank; a fixed rank-two elementary subgroup is the target of (2^k-1)(2^k-2) epimorphisms.

For P=C_(2^e) x C2^k with e>=1, count first the image x of the high generator, then the low tuple in C_H(x). Put
    A= #{x in H : x^(2^e)=1},
    B= sum_{E<=H, E elementary rank 2} #{x in C_H(E): x^(2^e)=1}.
The preceding formula and exchanging the two finite summations give the exact identity
    |Hom(P,H)|=2^k(A+(2^k-1)B).                       (3)

If e>=3 and |H|>=8, Frobenius's root-count theorem (the number of solutions x^n=1 is divisible by gcd(n,|H|)) gives 8|A. For each rank-two E, its centralizer contains E, and the summand in B is divisible by 8 unless C_H(E)=E, in which case it equals 4. We claim the number of self-centralizing rank-two E is even. When |H|>8, any normal such E would give H/E embedded in GL(2,2), whose 2-subgroups have order at most 2, forcing |H|<=8. Thus conjugation by H has only even-size orbits on these E. When |H|=8 and rank two, H is either C4 x C2 or D8 by the elementary order-eight classification. The first has no such E, the second exactly two. This proves the claim and therefore 8|B. When |H|=4 it is elementary abelian of rank two and |Hom(P,H)|=2^(2k+2), divisible by 2^(k+3) for k>=1. In every case (3) yields v_2>=k+3=d+2.

The semidihedral order-16 target used in the previous manuscript attains d+2 for e>=3, k>=1. The proof there already gives all the other cases of C, so this closes the remaining binary abelian rank-two case. The Frobenius theorem is classical (1895); see e.g. Brusyanskaya–Klyachko–Vasil'ev, Pacific J. Math. 302 (2019), introduction, DOI 10.2140/pjm.2019.302.437.

## Status

Six elementary algebraic lemmas pass Lean 4.36.0-rc2 with standard axioms only: [RankLowAbelian89.lean](../sims/RankLowAbelian89.lean). These cover orbit-exponent arithmetic, the determinantal-to-dimension implication, unit cofactors and the rank-two elementary tuple identity. The core action, Koszul/determinantal facts, group automorphism and Frobenius arguments remain analytic. The results are author-level, not a second answer to the original unrestricted conjecture.
