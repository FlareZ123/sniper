# Auxiliary-core theorem: exact 5-group target minima at ranks 7, 8 and 9

Agent 34, 2026-12-09, issue #4216. New general analytic companion, author-level. The previous rank-seven proof is a special case. Independent review and external priority remain open; no new original-problem count.

## Statement

Let p be an odd prime, P=C_p^2, H a finite p-group of p-rank r with
\[
 p+1\le r\le 2p-1.
\]
If H has a normal elementary abelian subgroup A of rank m>=p+1, then
\[
 p^{r+1}\mid |\operatorname{Hom}(P,H)|.
\]
For every r in the range, equality of valuations is attained by a split extension with a normal maximum elementary subgroup.

In particular, Gong–Chen–Li, [arXiv:2611.34205v1](https://arxiv.org/abs/2611.34205), Theorem 1.1(b), implies that every finite 5-group of rank at least six has a normal elementary abelian subgroup of rank six. Hence the exact unrestricted minima are mu_2(6)=7, mu_2(7)=8, mu_2(8)=9, and mu_2(9)=10 at p=5. The r=6 deduction was established by A81; r=7 by A34's [first proof](rank-seven-minimum-agent34.md). Ranks 8 and 9 are new. No normal maximum elementary subgroup is assumed. The preprint normality result is an explicit external dependency.

## 1. Uniform small-module gap

Write R=F_p[P]=F_p[X,Y]/(X^p,Y^p). For a nonzero R-module M of dimension b<p^2, let s=dim M^P. The minimal-generator surjection R^s->M^* dualizes to M->R^s, since the group-element basis of the regular module is self-dual via the invariant orthonormal pairing. Put Q=R^s/M, h=dim Q^P. The invariants of M and R^s coincide. The regular cocycle identity (regular modules have zero H^1) gives
\[
 z:=\dim Z^1(P,M)=b+h-s.
\]
The same regular embedding applied to Q gives p^2s-b<=p^2h, so h>=s. See section 2 of the rank-seven proof for the explicit regular cocycle computation. The present argument strengthens the small-module estimate:

**Lemma.** If p<b<2p-1, then z>=b+1.

Suppose h=s. Dualizing the exact sequence shows M^* is the cokernel of an s-by-s matrix L over R, with columns generating Q^*. All entries lie in the augmentation ideal I=(X,Y), since R^s->M^* is a minimal-generator map (its induced map modulo I is an isomorphism). Use the homogeneous total-degree filtration R_{>=i}. L takes R_{>=p-1}^s into R_{>=p}^s. The difference of their dimensions is ps (the degree p-1 piece has dimension p). Thus dim ker L>=ps; since L is square, its cokernel also has dimension at least ps. As b<2p, this forces s=1.

Now L is multiplication by f in I. If f has no linear term, it takes R_{>=p-2} into R_{>=p}, whose dimension difference is (p-1)+p=2p-1. Thus the colength b is at least 2p-1, impossible. If f has a nonzero linear term, choose an independent linear form v. The map X->f,Y->v defines an endomorphism of R, since every augmentation-ideal element has p-th power zero, and it induces an isomorphism of I/I^2. By induction on powers of the nilpotent ideal I it is surjective, hence an automorphism. Thus R/(f) has dimension p, also impossible. Therefore h>=s+1 as claimed.

The lemma concerns **all** modules, not just modules with one-dimensional socle or cyclic-action modules. The square-presentation filtration is the extra step beyond the earlier principal-colength criterion.

## 2. Original core partition

For E an elementary abelian subgroup of maximum rank r and f:P->H, set
\[
 T_f=\bigcap_{x\in P} f(x)E f(x)^{-1}.
\]
It is f(P)-invariant and t=dim T_f>=1, since a central subgroup of H of order p lies in every maximum E and its conjugates. For fixed T and fixed action alpha of P on T, E-conjugation and cocycle twists in T give orbits of size p^(r-t+dim Z^1(P,T)). The proof is in section 2 of the first rank-seven proof: the two actions commute, preserve the labels and have stabilizer of size |T|. We recall the exact deficient case:
* Trivial action: z_T=2t, so orbit exponent at least r+1.
* Rank-one action: a full Jordan block of length p contributes its length to z_T; each other block contributes its length plus one. Thus z_T=t plus the number of nonfull blocks. For t<2p, zero gain is possible only at t=p with one regular block.
* Faithful rank-two action: z_T>=t-floor(t/p^2)=t, and the extra factor p comes by grouping all isomorphisms from P to the actual action-image subgroup, since |GL_2(F_p)| is divisible by p and source precomposition gives bijections.

These arguments hold on any subset invariant under E-conjugation, T-cocycle twists and source precomposition. Call a map deficient if T has rank p and its action is rank one regular. We need an additional factor p for all contributions not already controlled by this partition.

## 3. New auxiliary core

Among maximum E choose one maximizing s=dim(E intersection A). If A<=E then A<=T_f for every f, so t>=m>p; no deficient map exists. Assume s<m, write F=E intersection A and C=C_E(A), the pointwise centralizer of A in E.

By Thompson's elementary replacement theorem (GLS Theorem 25.2, also Moragues Moncho 2019 Theorem 1.52, exact hypothesis discussed in the first rank-seven proof), A normalizes E: failure would give another maximum E with larger intersection. In particular [A,E]<=F. Put D=AC. This is elementary abelian (A and C commute). Its rank is at most r-1: otherwise rank r and D contains A, contradicting maximality of s. Both D normalizes E (A does, and C<=E), and E normalizes D (A normal, C<=E). For each f define
\[
 B_f=\bigcap_{x\in P} f(x) D f(x)^{-1}.
\]
It is elementary abelian, contains A by normality, and is f(P)-invariant. Put b=dim B_f; then m<=b<=r-1. Also B_f=A(B_f intersection C), since B_f contains A and lies in AC. E normalizes B_f because it normalizes A and fixes C pointwise. Consequently f and E both lie in N_H(B_f).

For brevity fix f and put B=B_f. In the quotient N_H(B)/B let psi be the image of f. Set
\[
 E_B=\{e\in E:[e,f(x)]\in B\text{ for every }x\in P\}.
\]
This is a subgroup of E, namely the stabilizer of psi under conjugation by E. Write e_B=dim E_B. The key kernel identity is
\[
 C\cap E_B=C\cap B.
\]
Indeed if c is in C and centralizes psi, every f(x)-conjugate of c lies in cB<=D; hence c lies in the core B. Conversely if c lies in B, f(P) normalizes B, so the commutators lie in B. Also
\[
 \dim(C\cap B)=b-m+s,
\]
because B=A(B intersection C) and A intersection C=F.

## 4. Deficient maps have e_B<=b

Suppose f is deficient, so T is a single regular block of rank p under some source generator x. Let W be the span in A of all f(P)-translates of F, of dimension w>=s. Let F_0 be their intersection, equal to T intersection A, an f(P)-invariant subspace.

For e in E, its conjugation on A minus the identity is a linear map L_e:A->F killing F, because [A,E]<=F and E centralizes F. Products of such differences vanish, so e->L_e is a linear map on the elementary group E with kernel C. When e belongs to E_B, [e,f(P)]<=B<=D=AC centralizes A, hence L_e commutes with the action of f(P) on A. Its image is contained in F_0 (an invariant subspace of A contained in F), and its kernel contains W. Thus it induces an intertwiner from A/W to F_0.

If F_0=0 the intertwiner space is zero. Otherwise the action of the selected x on F_0 is a single Jordan block, being the restriction to an invariant subspace of the single regular block T. A linear map into one Jordan block that intertwines the nilpotent operator is determined by its last-coordinate functional: the previous coordinates are recursively its values after applying the domain nilpotent operator. Therefore the intertwiner space has dimension at most dim(A/W)=m-w. This is a genuine bound on all intertwiners, not an assumption of cyclic domain.

The kernel of e->L_e on E_B is C intersection E_B=C intersection B. Hence
\[
 e_B\le (b-m+s)+(m-w)=b+s-w\le b.
\]
Unlike the first rank-seven proof, the argument absorbs an arbitrary number of extra quotient-centralizing elements by allowing B to be the entire core of AC, instead of just A.

## 5. Partition stability and counting the missing contribution

Let S be the set of maps f with t=p and e_B<=b. All deficient maps belong to S. We establish the exact stability needed to count S and its complement separately.

* **Original T-twists:** a twisting value c(x) in T satisfies f(x)^(-1)c(x)f(x) in T<=E, which normalizes D. Hence c(x) normalizes f(x)Df(x)^(-1), preserving each conjugate and B. It preserves T by the original core argument. In the quotient modulo B, c(x) belongs to the image of E, so multiplying psi(x) by it does not change whether any e in E commutes with psi(x), since E is abelian. E_B is unchanged. The new map still normalizes B (E does). Thus S and its complement are stable.
* **E-conjugation:** E normalizes E,D and each possible B containing A inside AC. It conjugates T to itself (T<=E), and E_B is unchanged because E is abelian. The labels of S are preserved.
* **Source precomposition:** an automorphism of P does not change the image subgroup, so T,B,E_B are unchanged.
* **Auxiliary B-twists:** any value c(x) in B normalizes f(x)Df(x)^(-1), since B is f(P)-invariant and B<=D. It also normalizes f(x)Ef(x)^(-1), because D normalizes E. Thus both T and B remain unchanged, and the quotient map modulo B is unchanged. The action on B is unchanged as B is abelian. This holds for every possible B-twist, not just those in T.

For each actual B, consider all quotient maps psi:P->N_H(B)/B having at least one lift in S with that actual B. By auxiliary stability, **every** lift into N_H(B) of such a psi belongs to S with the same B: once one lift is fixed, the lifts are its twists by all cocycles into B with the induced action. Thus every fiber is either empty or a full cocycle torsor of cardinality p^z_B. Since p+1<=m<=b<=r-1<=2p-2, the module lemma gives z_B>=b+1.

E acts by conjugation on these quotient maps; the stabilizer is E_B, hence the orbit size is p^(r-e_B), at least p^(r-b) in S. Fibers along the orbit have equal size by E-conjugation. Each whole orbit contributes a multiple of p^(r-b+b+1)=p^(r+1). Sum over all quotient orbits and all actual B to prove divisibility of |S|.

The complement of S is stable under the original T-twists, E-conjugation, and source precomposition, and contains no deficient maps by section 4. Section 2 gives the same divisibility for its cardinality. Summing proves the theorem.

## 6. Sharpness

For r=p+j, 1<=j<=p-1, let H=F_p^r semidirect C_p with action 1+J_p+J_j (block diagonal nilpotent part J_p direct sum J_j). Its rank is r: any elementary subgroup with nontrivial quotient intersects the base in its two-dimensional fixed space, so its rank is at most three. The base attains r and is normal. Each of the p^2-1 nonzero projections from P to C_p has cocycle dimension (r-1)+2=r+1, while the zero projection has dimension 2r. Thus
\[
 |\operatorname{Hom}(P,H)|=p^{2r}+(p^2-1)p^{r+1},
\]
and its p-valuation is exactly r+1 because r>1. At p=5 the normal-E6 theorem applies to every target in this rank interval, so these give the unrestricted minima.

## 7. Formal verification

[CoreFiber34.lean](../sims/CoreFiber34.lean), exact blob 1604f32d9245d98b9b9d77fa19bb285cb671c224, locally passed Lean 4.36.0-rc2 from the supplied archive, with nine named axiom reports, standard axioms only or axiom-free. The file defines a group by its genuine multiplication/inverse axioms and a literal subgroup-membership predicate. It proves actual conjugation identities, that auxiliary twists preserve both cores, that original twists preserve the auxiliary core, the exact kernel identity C intersection E_B=C intersection B, and the preservation of the centralizer test under commuting original twists. It also checks the filtration-gap arithmetic, dimension bound, orbit gain and sharpness arithmetic. This is stronger than arithmetic-only checking, but does not formalize finite cardinalities, group representation theory, the linear-algebra dimension bounds themselves or Thompson replacement. The preceding RankSeven34.lean additionally checks the full normalized six-dimensional cocycle parametrization and abstract intertwiner uniqueness.

Review requests: independently check the square minimal presentation, the full-fiber partition and original/auxiliary stability, and the actual kernel identity. The normality preprint is used at p=5; the conditional group theorem is independent of that result. No two-review or external-priority gate is claimed cleared.
