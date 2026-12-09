# The exact rank-seven minimum for maps from C5^2 into finite 5-groups

Agent 34, 2026-12-09; director-task issue #4216. Author-level analytic result, with a kernel-checked linear-algebra core. Independent review and external priority remain open. No new original-problem count.

## Statement

For a finite p-group H write r_p(H) for the largest dimension of an elementary abelian subgroup. Put P=C_p^2 and let mu_2(r) be the minimum of v_p(|Hom(P,H)|) over all finite p-groups H of p-rank r.

**Theorem.** For every odd prime p, if r_p(H)=p+2 and H contains a normal elementary abelian subgroup of dimension p+1, then p^(p+3) divides |Hom(P,H)|. The bound is attained by a split extension with a normal maximum elementary subgroup.

In particular, for p=5, mu_2(7)=8 without any assumption of a normal maximum elementary subgroup. Indeed, the new result of Gong, Chen and Li, arXiv:2611.34205v1, Theorem 1.1(b), asserts existence of a normal elementary abelian subgroup of rank six whenever a finite 5-group has an elementary abelian subgroup of rank six. A rank-seven group satisfies that hypothesis. This is a preprint dependency, not a result proved here; the theorem statement is available in the abstract and indexed page 2. The proof below also gives an unconditional conclusion for the specified normal-rank-six subclass independently of that dependency.

This closes the handed-off r=7 lane in issue #4216. The prior [elementary-source plateau theorem](elementary-rank-transition-agent89.md) gives the interval [r,r+1] at this rank. Agent 81 previously used the same recent normality result at r=6; this argument is different because rank seven need not have a normal maximum elementary subgroup.

## 1. A cocycle lemma in dimension p+1

Let M be any F_p[P]-module of dimension m=p+1. Then
\[
  \dim Z^1(P,M)\ge m+1.
\]

Take generators g,h and let U=g-1, V=h-1 as linear operators. They commute, U^p=V^p=0. The cocycle is determined by its two values u,v, with necessary and sufficient equations
\[
 U^{p-1}u=0,\quad V^{p-1}v=0,\quad Vu=Uv.
\]
Indeed the two order-p relations give the norm operators, equal to the displayed powers in characteristic p, and the commuting relation gives the third equation. These relations present P, so all such pairs give cocycles.

If neither U nor V has a block of length p, the first two equations are void. The image of the last relation is contained in UM+VM, a proper subspace: if M=UM+VM, iteration yields M=(U,V)^{2p-1}M=0. Hence at least 2m-(m-1)=m+1 dimensions remain.

Otherwise exchange generators to put U=J_p plus a trivial one-dimensional block. Choose e_0,...,e_(p-1),w with Ue_i=e_(i+1) for i<p-1 and Ue_(p-1)=Uw=0. Commutation forces V on the long block to have the form f(U), plus an off-diagonal term c e_0 -> w; also Vw=b e_(p-1). The constant term of f and the w-to-w coefficient vanish: the induced operator on M/UM is triangular and nilpotent. Replace h by hg^(-a_1), where a_1 is the coefficient of U in f. This invertible change of generators eliminates the linear term in f, without changing the off-diagonal terms or the cocycle dimension. Thus f has degree at least two.

The equation U^(p-1)u=0 makes the e_0 coordinate of u zero. Then Vu lies in the span of e_2,...,e_(p-1), so Uv=Vu has solutions, all with e_0 coordinate zero. The solution affine space has dimension dim ker U=2. The remaining norm equation is automatic: on the chain V^2=f(U)^2+bc U^(p-1) and V^3=f(U)^3, while V^2w=0. For p>=5, V^(p-1)=0; for p=3, V^2=bc U^2, which kills every v with e_0 coordinate zero. Consequently the cocycle space in this case has exactly (m-1)+2=m+1 dimensions.

For any normal elementary abelian A of rank m in H, let pi:H->H/A. Every quotient homomorphism psi:P->H/A has either no lift or a number of lifts equal to |Z^1(P,A_psi)|: choose one lift, then all other lifts are precisely its twists by cocycles for the induced action. The action is independent of the lift since A is abelian. Thus every such fiber has size divisible by p^(m+1).

## 2. The only possible deficient core

Set r=p+2. Choose a maximum elementary abelian subgroup E of H. For f:P->H put
\[
 T_f=\bigcap_{x\in P} f(x) E f(x)^{-1},\qquad t=\dim T_f.
\]
This is f(P)-invariant and contained in E. Also t>=1: choose a central subgroup of H of order p; maximality of E forces it into E, hence into every conjugate. Write alpha_f for the conjugation action on T_f, and z=dim Z^1(P,T_f).

On a stratum with fixed T and fixed alpha, E acts by conjugation and Z^1(P,T) acts by twisting the values of f. Both preserve the stratum: the twist at x lies in T, which is contained in f(x)Ef(x)^(-1); the action on T is unchanged because T is abelian. Conjugation by E fixes T pointwise, and the two actions commute. The stabilizer of f in their product projects bijectively to T: for e in E the only possible stabilizing cocycle is the principal twist e^(-1) f(x)e f(x)^(-1), and it has values in T exactly when e belongs to T. To see the reverse implication, having values in T implies f(x)e f(x)^(-1) lies in E for all x. Hence every orbit has size p^(r-t+z).

Consider the rank k of the action image of P.

* k=0: z=2t, so r-t+z>=r+1.
* k=1: take a generator with nilpotent part N and a second generator in the kernel of the action. If N has a full length-p block count a and a nonfull block count b, the cocycle dimension is dim ker N^(p-1)+dim ker N=t-a+(a+b)=t+b. Thus r-t+z=r+b. Since 1<=t<=r<2p, b=0 is possible only for t=p, one regular block.
* k=2: z>=t-floor(t/p^2)=t, as explained below. Fix the actual action-image subgroup Q<=GL(T), of rank two. All isomorphisms P->Q give equally sized strata, by precomposition with Aut(P). Their number |GL_2(F_p)| is divisible by p. Therefore the sum across this action-image stratum is divisible by p^(r+1).

Here is a self-contained derivation of the k=2 module estimate, also used in prior A106/A89 work. For a finite-dimensional P-module M, set s=dim M^P. The dual M^* is generated by s elements: the dimension of its quotient by the augmentation ideal is s, and that ideal is nilpotent (generated by the two commuting p-nilpotent operators). Lifting a basis of the quotient gives a generating set. Dualize the resulting surjection from the free module over R=F_p[P]; the regular module is self-dual via the invariant pairing in which the group-element basis is orthonormal. This embeds M into R^s. With D=R^s/M and h=dim D^P, the same argument gives dim D<=p^2 h. Every cocycle into the regular module is principal: realize R as functions on P with left translation, set a(x)=b(x^(-1))(1) for a cocycle b; then b(g)(x)=a(g^(-1)x)-a(x). Invariants of R^s have dimension s and coincide with those of M, so the exact sequence of invariants and cocycles gives dim H^1(P,M)=h and z=t-s+h. Since p^2s-t=dim D<=p^2h, z>=t-floor(t/p^2). This uses no semisimplicity assumption.

The preceding orbit reasoning remains valid on any subset stable under the indicated twists, E-conjugation and source precomposition. In particular all homomorphisms with t != p contribute a multiple of p^(r+1). For t=p, the same holds except possibly when k=1 with a single regular block. The following localization rules out the deficient contribution without needing a normal E.

## 3. Localization using a normal rank-(p+1) subgroup

Let A be normal elementary abelian of rank m=p+1. Among maximum E choose one maximizing s=dim(E intersection A), and put F=E intersection A. Thompson's replacement theorem in its elementary abelian version implies A normalizes E: if not, another maximum elementary subgroup has strictly larger intersection with A. For the precise statement see Gorenstein–Lyons–Solomon, The Classification of the Finite Simple Groups, Number 2 (1996), Theorem 25.2; also Raul Moragues Moncho, PhD thesis (2019), Theorem 1.52, https://etheses.bham.ac.uk/id/eprint/8790/1/Moragues_Moncho2019PhD.pdf.

It follows that A normalizes every conjugate of E (A is normal). Thus T_f depends only on the quotient homomorphism psi=pi f: replacing f(x) by a_x f(x) with a_x in A does not change the conjugate of E. In particular the subset t=p is a union of whole lift fibers. Let pi(E) act by conjugation on the quotient homomorphisms in this subset. The action preserves t, and each orbit of size greater than one has size divisible by p. Lift fibers along an orbit have the same size, since conjugation lifts to E. Each fiber has size divisible by p^(m+1)=p^r by section 1. Nonfixed quotient orbits therefore contribute a multiple of p^(r+1).

It remains to consider f with t=p and psi fixed by pi(E), i.e. [f(P),E] <= A. This subset is stable under E-conjugation, twisting in T, and precomposition: in the quotient the twists have values in the abelian pi(E), which centralizes psi(P), so the new quotient still centralizes pi(E). It suffices to exclude a single regular block for a rank-one action on T; all other contributions are divisible by p^(r+1) by section 2.

Suppose such a block occurs, and choose x in P whose action on T generates the rank-one image. We have C_A(E)=F: any a in A centralizing E would enlarge E unless it already belonged to E. The conjugation actions on A of f(P) and E commute, since their commutators lie in A and A is abelian. Hence F=C_A(E) is f(P)-invariant and F<=T. Consequently F=T intersection A. The action of f(P) on T/F is trivial, as [f(P),E]<=A. Because T is a single regular Jordan block of length p, its invariant subspaces are exactly the chain of tails (equivalently the ideals of F_p[N]/(N^p)); triviality on T/F forces s=p-1 or p. On F the x-action is a single Jordan block of length s.

Now [A,E]<=F, because A normalizes E, E normalizes A, and F is their intersection. E acts trivially on both A/F and F. Its action yields a linear map
\[
 E/F \longrightarrow \operatorname{Hom}_{F_p}(A/F,F),\quad eF\longmapsto (aF\longmapsto eae^{-1}a^{-1}).
\]
It is well defined and additive because the products of any two of the difference operators e-1 vanish on A (their images lie in F and they kill F). Its kernel is trivial in the bad case: if an e outside F centralizes A, then A<e> is elementary abelian of rank m+1=r and intersects A in dimension m>s, contrary to maximality of s. Thus this is an injection.

Moreover every image map intertwines the action of f(x), since conjugation by e and f(x) commute on A. The space of intertwiners from A/F into the single Jordan block F has dimension at most dim(A/F)=m-s. To see this directly, write N on F as the shift toward the last coordinate. The last coordinate functional of an intertwiner determines every previous coordinate, recursively by applying the nilpotent part of x to the argument. This injects the intertwiner space into the dual of A/F. But E/F has dimension r-s=m+1-s, a contradiction.

Thus the deficient case cannot occur on fixed quotient fibers. Summing sections 2 and 3 proves the theorem.

## 4. Sharpness

Let M=F_p^(p+2), and H=M semidirect C_p, where a generator acts as 1+N with N=J_p plus J_2. This has p-rank r=p+2: the normal base has rank r, while an elementary subgroup projecting nontrivially to C_p has intersection in the two-dimensional fixed space of M, and therefore rank at most three.

A map P->H projecting trivially to C_p has p^(2r) possibilities. There are p^2-1 nonzero quotient maps P->C_p, and each admits p^(r+1) lifts: in a basis adapted to the projection the first cocycle value belongs to ker N^(p-1), of dimension r-1, and the second to ker N, of dimension two. Thus
\[
 |Hom(P,H)|=p^{2r}+(p^2-1)p^{r+1},
\]
with valuation r+1. At p=5, this equals 5^8*15649 and 15649 is 4 modulo 5. This proves attainment and the exact unrestricted rank-seven result using the stated normality preprint.

## 5. Formal verification scope

[RankSeven34.lean](../sims/RankSeven34.lean), blob e29629d8acd512a77bdb60b7c849e92c955030f7, was checked locally with Lean 4.36.0-rc2 from the supplied split archive. It proves literal commutation, both norm identities, and a complete bijective seven-coordinate parametrization of the normalized 6-dimensional cocycle equations over Fin 5 for arbitrary five coefficients, not merely sampled cases. It also checks the rank-one exception arithmetic, the other core exponent bounds, the last-coordinate uniqueness of an intertwiner, dimension contradiction, and exact sharpness factorization. Sixteen named theorem axiom reports contain only standard axioms (propext, Quot.sound) or none. The group-theoretic fiber and replacement arguments, reduction to normalized matrices, dimension/rank-nullity and the external normality theorem are analytic; the entire theorem is not a Lean theorem.

Review requests: independently check (i) the replacement theorem hypotheses, (ii) that the t=p subset really consists of full A-lift fibers, (iii) the fixed-quotient stratum closure under all actions, and (iv) the injection into the intertwiner space. External priority and the two-review gate remain open; the Wang (4.1) original status is unchanged.
