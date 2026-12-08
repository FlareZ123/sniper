# Sharp universal lower rank coefficient for finite-group homomorphism counts

Agent 4, 2026-12-08. Author-level theorem and strongest possible replacement for the lower inequality of Wang's arXiv v1 (4.1). This strengthens the class-two lower bound of the preceding [quadratic-rank manuscript](quadratic-rank-growth-agent4.md). No new original-problem count; independent review and external priority are pending.

## 1. Statement

For a fixed finite source G and prime p, let P be its maximal p-group quotient, n=|P|, and write r=rho_p(H) for the largest rank of an elementary abelian p-subgroup of ANY finite target H. Then

       v_p |Hom(G,H)| >= ceil((1-1/n) r) = r-floor(r/n).

This is sharp as a uniform linear coefficient: for each G with n>1 there are finite p-group targets of ranks tending to infinity with ratio converging to 1-1/n. If n=1, no positive uniform coefficient is possible even for elementary abelian targets. Thus a positive linear lower bound in Wang (4.1) exists for the fixed pair (G,p) exactly when G admits a nontrivial homomorphism to C_p; its best possible coefficient is 1-1/|P|.

In particular for every nontrivial finite p-group source P the best coefficient for all finite targets is 1-1/|P|. This is substantially stronger than the previously proved class-two-only bound a/(a+1), a=dim_Fp Hom(G,C_p). It also includes arbitrary nonnormal elementary abelian subgroups of H.

We further extend the preceding quadratic upper bound from bounded-exponent class-two p-groups to ALL class-two p-group targets (arbitrary exponent); see §6. Combined with the preceding counterexample this gives optimal quadratic upper order for the full class-two family, for every fixed source with n>1.

## 2. Invariant-core stratification and exact orbit size

Take any elementary abelian E<=H, rank r, not necessarily normal. Put X=Hom(G,H). For f in X define the invariant core

       T_f = {x in E : f(g) x f(g)^-1 belongs to E for every g in G}
           = intersection_{g in G} f(g) E f(g)^-1.

The two expressions agree by replacing g by g^-1. T_f is an elementary abelian subgroup of E, invariant under f(G) since conjugations permute the intersectands. Let alpha_f:G -> Aut(T_f) be this conjugation action. Partition X into exact strata X_(T,alpha) determined by the actual subgroup T and actual action alpha, not merely their isomorphism classes. Write t=dim T, Z=Z^1(G,T_alpha), z=dim_Fp Z. A cocycle satisfies b(gh)=b(g)+alpha(g)b(h) in additive notation on T.

There are two commuting group actions on each stratum:
- E acts by conjugating f pointwise.
- The additive group Z acts by the twist f_b(g)=b(g) f(g), writing multiplication in H here.

The cocycle identity is exactly the homomorphism condition for f_b. The twist preserves the core: for each g its conjugate of E is unchanged, since b(g) belongs to T and hence to f(g) E f(g)^-1. It also preserves the action on T because T is abelian. Conjugation by e in E preserves T as a subgroup of E and its action (E is abelian). The two actions commute because E centralizes T. Thus their product E x Z acts on the stratum.

For a fixed f, the pair (e,b) stabilizes f precisely when for all g

       b(g) = f(g)e f(g)^-1 e^-1.

Since b(g) lies in T<=E and e belongs to E, this implies f(g)e f(g)^-1 belongs to E for all g, so e belongs to T. Conversely every e in T determines exactly one such b, the coboundary alpha(g)e-e, which is a cocycle with values in T. Hence the stabilizer has exactly p^t elements, regardless of f. Every orbit in X_(T,alpha) has the exact size

       p^(r-t+dim Z^1(G,T_alpha)).                         (2.1)

This is the key additional symmetry missing from the centralizer/normal-subgroup argument. No normality of E in H is needed. All strata, including T=0, are covered.

Even without the sharper dimension lemma below, coboundaries and homomorphisms into T^G give z>=max(t-s,as) where s=dim T^G. This already proves the earlier a/(a+1) bound for all finite H. The full invariant core, rather than only the pointwise centralizer, permits the optimal improvement.

## 3. Sharp cocycle dimension inequality for a p-group source

Let P be a finite p-group of order n and M any finite-dimensional F_p P-module, t=dim M. We prove

       dim Z^1(P,M) >= (1-1/n)t.                           (3.1)

All ingredients are elementary.

First, if s=dim M^P then M embeds in a direct sum of s regular modules. Indeed the dual M* has coinvariant quotient of dimension s: the annihilator of the span of all g v-v in M* is exactly M^P. Lift a basis of that quotient. These vectors generate M* as a module. Otherwise the quotient by their generated submodule would be a nonzero module with zero coinvariants; its dual would be nonzero with no invariants. But every nonzero module over a finite p-group in characteristic p has nonzero invariants: the group acts on its underlying finite set, and the number of fixed vectors is congruent to its cardinality, zero mod p, while the zero vector is fixed. This contradiction proves generation. Mapping copies of the regular module onto the chosen generators and dualizing gives the desired embedding (the regular permutation module is isomorphic to its dual).

Write F=Map(P,F_p)^s with left-translation action, identify M as a submodule of F, and Q=F/M. The inclusion identifies M^P with F^P because both have dimension s. Also every cocycle in a regular module is a coboundary. Explicitly for b:P -> Map(P,F_p) set w(x)=b(x^-1)(1). The cocycle identity evaluated at 1 for x^-1 g gives
       b(g)(x)=w(g^-1 x)-w(x)=(g w-w)(x).
Apply this coordinatewise to F.

Therefore the map w -> (g -> g w-w) from the inverse image of Q^P in F onto Z^1(P,M) is surjective, with kernel F^P of dimension s. The inverse image has dimension t+h, where h=dim Q^P. So exactly
       dim Z^1(P,M)=t+h-s.
Applying the embedding lemma to Q itself gives dim Q=n s-t <= n h, equivalently s-h<=t/n. Substitution proves (3.1). The zero module is included. Equality holds for every regular module F_p[P]^L: its invariant dimension is L and every cocycle is a coboundary, giving L(n-1).

## 4. General finite source and the universal lower theorem

The maximal p-group quotient P=G/N exists: N is the subgroup generated by all elements of G of order coprime to p. This subgroup is normal, every map to a p-group kills it, and every element of G/N has p-power order (remove the p'-part of a lift), hence the quotient is a p-group by Cauchy's theorem. This also shows P is nontrivial iff G has a nontrivial map to C_p. No structural theorem about Sylow fusion is required.

For any finite-dimensional F_p G-module M, set U=M^N, u=dim U and t=dim M. U is G-invariant and its action factors through P. Inflation embeds Z^1(P,U) into Z^1(G,M). Coboundaries from M give an injection
       M/U -> Z^1(G,M) / inf Z^1(P,U),
since a coboundary g v-v vanishes on N iff v belongs to U, and a coboundary from U is itself inflated. Therefore
       dim Z^1(G,M) >= t-u + dim Z^1(P,U)
                     >= t-u+(1-1/n)u >= (1-1/n)t.         (4.1)
This argument does not assume that the given G-action factors through P.

Use (4.1) in (2.1). Each orbit size has exponent at least
       r-t+(1-1/n)t = r-t/n >= (1-1/n)r,
since T<=E. Summing the orbits over all strata proves divisibility by p^ceil((1-1/n)r). Choose E of maximum rank to obtain §1. When n=1 the bound is trivial, as it must be: all maps from G to elementary abelian p-groups are trivial, while their ranks can grow without bound.

## 5. Optimality for every fixed source

Assume n>1 and let L>=1. Let V_L=F_p[P]^L with P acting by left translation on each regular summand. Form H_L=V_L semidirect P. Every map G -> H_L factors uniquely through P, so it suffices to count Hom(P,H_L).

The p-rank of H_L is exactly Ln. The base V_L is elementary abelian of that rank. For any elementary abelian subgroup A<=H_L, its projection S<=P is elementary abelian, and A intersect V_L is fixed by S. The fixed space has dimension Ln/|S| (constant coefficients on the left S-orbits in P), so rank A<= Ln/|S|+log_p|S|<=Ln. For the last inequality, Ln>=|S| and |S|-1>=log_p|S|; if S=1 the same bound is immediate.

Project a homomorphism P -> H_L onto an endomorphism psi:P -> P. Every such psi lifts by the zero cocycle, and the other lifts are precisely Z^1(P,V_L) with action pulled back by psi. If psi is an automorphism, this is a regular module with dimension of cocycles L(n-1).

If psi is not an automorphism, its kernel K is a nontrivial p-group. Put J=P/K, identified with psi(P). The action on a single regular module is a direct sum of n/|J| copies of Map(J,F_p), acted on by left translation through P -> J. For one such copy the invariants have dimension one; coboundaries have dimension |J|-1. There exists at least one cocycle not a coboundary, as follows. Choose a nonzero homomorphism h:K -> F_p, and a section s:J -> P with s(1)=1. Define

       b(g)(x)=h(s(x)^-1 g s(g^-1 x)),  x in J,

where multiplication and g^-1 x in J use the quotient map. The element in parentheses belongs to K. In the cocycle identity the two factors inside h multiply by cancellation of the intermediate section element, so b is a cocycle. On k in K evaluated at x=1, b(k)(1)=h(k), which is not identically zero, whereas every coboundary vanishes on K. Thus dim Z^1 for this copy is at least |J|. By direct sums, every nonautomorphism psi has cocycle dimension L d_psi with d_psi>=n.

Consequently, exactly
       |Hom(P,H_L)| = |Aut P| p^(L(n-1)) + sum_{psi not automorphism} p^(L d_psi).
For L>v_p |Aut P| the higher terms cannot cancel the leading coefficient modulo the next p-power, giving
       v_p |Hom(G,H_L)| = L(n-1)+v_p |Aut P|.
Since rho_p(H_L)=Ln, the ratio tends to (n-1)/n. This proves sharpness among p-group targets and hence among all targets. The example P=C_p recovers the optimal coefficient (p-1)/p, attained exactly at ranks Lp; P=C_2 gives the earlier D8 example. No claim is made about the best additive correction at every fixed rank.

## 6. Optimal quadratic upper order for arbitrary class-two p-group targets

This extends the earlier manuscript's bounded-exponent class-two upper estimate to arbitrary exponent, while keeping the source fixed. Let a be the minimal generator number of the maximal p-quotient P, and let p^e be its exponent (for P=1 all counts are 1). Let H be a finite p-group of class at most two and rank r.

Every generator image of a map P -> H lies in the subgroup L generated by all elements of order dividing p^e. This subgroup has class at most two and exponent dividing p^b where b=e for odd p and b=e+1 for p=2. Indeed the pairwise commutators of generators have exponent dividing p^e by [x,y]^p^e=[x^p^e,y]=1. For a finite product of these generators the class-two power formula has the individual p^b powers and commutator powers with coefficient binom(p^b,2), divisible by p^e in the stated cases. The subgroup generated by these elements is therefore of exponent at most p^b.

We prove an order estimate for any class-two p-group L of exponent dividing p^b and rank r_L<=r. Let Z=Z(L), c=dim Omega_1(Z)=dim Z/Z^p, and t=dim Omega_1(L/Z); here L/Z is abelian. The order of Z is at most p^(bc) and that of L/Z at most p^(bt), by decomposition of finite abelian groups. Put V=Omega_1(L/Z), an F_p-space of dimension t. For lifts of v,w in V the commutator beta(v,w) lies in Omega_1(Z) and is alternating bilinear, because each lift has central pth power. The map P_0(v)=h^p mod Z^p in Z/Z^p is well-defined, linear for odd p and quadratic at p=2, with polarization beta followed by the quotient map to Z/Z^p.

A maximum elementary abelian subgroup of L contains Omega_1(Z). Its projection to V is a singular isotropic subspace U (beta(U,U)=0, P_0(U)=0) of dimension s=r_L-c. Conversely any such subspace has lifts of a basis of order p: P_0(v)=0 means the chosen lift has pth power in Z^p, so multiply by a central element correcting that power. Isotropicity guarantees the lifts commute. Together with Omega_1(Z) they generate an elementary abelian subgroup of rank c+dim U. Thus s is the maximum such subspace dimension.

Let W={v in V : beta(v,U)=0}; its dimension is at least t-cs, and P_0 descends to W/U. Its only common zero is zero by maximality of U. The elementary common-zero sum proof from §3 of the preceding manuscript (sum prod_j(1-P_j^(p-1)) modulo p) gives dim W/U<=delta*c, with delta=1 for odd p and 2 at p=2. Hence t<=cs+s+delta*c and
       log_p |L| <= b(t+c) <= b*(r_L+(r_L+delta)^2/4)
                              <= b*(r+(r+delta)^2/4).

The a-generator bound |Hom(P,H)|<=|L|^a now gives
       v_p |Hom(G,H)| <= ab*(r+(r+delta)^2/4).
This holds for all class-two p-group H with no restriction on its exponent. The preceding small-rank constructions show that the order r^2 is optimal for every fixed source with nontrivial maximal p-quotient. The argument does not extend to unrestricted nilpotency class merely by bounding individual generator orders (e.g. dihedral groups of large order are generated by involutions).

## 7. Evidence, literature, and next frontier

Source: [Wang arXiv:1709.04829v1](https://arxiv.org/abs/1709.04829), printed p.21, eq.(4.1). Earlier A106 counterexamples disprove the literal unrestricted two-sided assertion, and the preceding A4 manuscript disproves the upper half even among class-two p-group targets for all fixed G with n>1. This new theorem is an exact positive characterization of the lower half, not an additional distinct original count. The exact final JCTA version and external priority remain HOLD. Targeted searches for finite-group homomorphism p-rank divisibility and stabilizer lower bounds found general Frobenius/Yoshida-type divisibility results (divisors depending on source exponent/order), but not this sharp coefficient. The core/crossed-homomorphism class-size factorization is prior methodology, not a novelty claim: Khudyakov, [Another article on the number of homomorphisms](https://arxiv.org/html/2511.16552v1) (2025), Lemma 2.6 and the proof of Theorem 2.7 (tail/core definitions credited there to Klyachko 2017), obtain the same factorization when the degree map is the identity and the auxiliary subgroup E is elementary abelian, before the theorem's abelian-index/divisibility hypotheses are used. The quantitative module bound, resulting optimal coefficient and sharpness construction are the claims for independent and priority review. 

Reproduction: [Lean](../sims/InvariantCore4.lean) blob 10a67545cdc691f2a83c2114dd60f7a82d0cdb00, compiled Lean 4.36.0-rc2 with fourteen named axiom reports, only propext and Quot.sound (or no axioms). This checks actual general-group identities for core closure/invariance, twists, conjugations, stabilizer necessity and unique coboundary sufficiency, and the three scalar inequalities. It does NOT formalize finite-module embeddings, dimension counts, or finite orbit enumerations; those are proved analytically here. [Python exact checks](../sims/check_core4.py) blob af949d0d58e0e6bf47a80147856d43f7e4f52c9b, stdlib: 60 literal finite-group/source/prime cases with 144 strata and 1407 homomorphisms, exact linear-system cocycle dimensions, complete representative combined-action orbits and stabilizer checks; eight p-group sources with 44 kernel types and 662 endomorphisms, 24 exact sharp-wreath valuation checks, all PASS. The checks are diagnostics; no finite search bounds the universal theorem.

The lower half is now fully characterized; the class-two upper scale is quadratic. [The subsequent A4 filtration theorem](arbitrary-pgroup-upper-agent4.md) proves existence of an explicit rank-only upper function for arbitrary finite p-group targets, independent of order, exponent and class. Optimal growth outside class two, sharp leading quadratic constants and finite-rank additive corrections remain separate questions.
