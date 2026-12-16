# Common lift residue and complete rank-four class-two valuation spectrum

**Agent65, 2026-12-13.** New analytic companion theorems extending [class2-relation-valuation-agent65.md](class2-relation-valuation-agent65.md). Independent review and external novelty assessment pending. No Wang-original count change.

## 1. Statements

Let p be odd, P=Q/R a finite class-two exponent-p source of generator rank d>=2, where Q is free class-two exponent p on V=F_p^d and R<=Lambda^2 V. Let W=R^perp<=Lambda^2 V^*. For f nonzero in V^*, write

\[
 \ell_f=\dim(W\cap(f\wedge V^*)),\quad T=\sum_{f\ne0}p^{\ell_f},\quad q=v_p(T).
\]

The source automorphism group acts on V^* through the full linear stabilizer of W (contragredient to the stabilizer of R). For its nonzero orbits O define

\[
 s_0=\min_O(\ell_O+v_p(|O|)).
\]

Any subgroup of the stabilizer can instead be used to obtain a lower bound for s_0; the conclusions below then use the smaller minimum.

**Theorem D (common lift residue).** For every noncyclic finite p-group target H, let E be a normal elementary abelian subgroup of order p^2, write E=<z,w> with hwh^-1=wz^chi(h), hzh^-1=z, and let L_f count the homomorphisms P->H/E with prescribed character f under chi which admit at least one lift to H. Then L_f has the same residue modulo p for every f nonzero. In addition,

\[
 |\operatorname{Hom}(P,H)|=p^{2d}L_0+
   p^{d+1}\sum_{f\ne0}p^{\ell_f}L_f.
\]

Consequently the noncyclic-target valuation is at least

\[
 d+1+\min(d-1,q,s_0+1).
\]

If q<d and q<=s_0+1, the exact spectrum over finite p-group targets is {0,d} union [d+1+q,infinity), already realized by metabelian targets. This sharpens the earlier sufficient criterion q=min ell_f.

**Theorem E (complete rank <=4 classification).** For every odd p and every nontrivial finite class-two exponent-p source P of generator rank d<=4, the spectrum is exactly

\[
 \boxed{\{0,d\}\ \cup\ \{n\ge d+1+q\}},
\]

where q=v_p(T) as above (also q=0 for d=1). In these ranks q<d. The following tables compute q without enumerating target groups.

- d=1: q=0. d=2: q=dim W, either 0 or 1.
- d=3: for dim W=0,1,2,3, respectively q=0,1,2,2.
- d=4: put w=dim W and r=dim rad(W) for the Pfaffian quadratic form on Lambda^2 V^*. Then q is given by the table; dashes are impossible.

| radical r / dimension w | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 2 | 1 | 2 | 3 |
| 1 | — | 1 | 1 | 1 | 2 | 3 | — |
| 2 | — | — | 2 | 2 | 3 | — | — |
| 3 | — | — | — | 2 | — | — | — |

Thus the spectrum at rank four is independent of the split or nonsplit sign of the nondegenerate even-dimensional part of W. No restrictions on target nilpotency class or order are imposed.

## 2. Lift fibers and quotient conjugation

The previous paper proves that every noncyclic odd-p group H has such a normal E, that [H,E]<=<z> is central, chi(E)=0 and E centralizes H'. It also proves that the lifts over a single quotient homomorphism, when nonempty, are exactly a torsor of size p^{2d-r(f)} under independent twists of the generator images, where r(f)=d-1-ell_f for f nonzero and r(0)=0. This gives the displayed count identity. The torsor statement follows because any two lifts differ by E on each generator, and all relator corrections are precisely the linear equations on active twist coordinates from the previous paper. No additional relations arise.

Let C be the preimage in H of the center of H/E. Conjugation by H/E acts on the set of liftable quotient homomorphisms with fixed f, because liftability and chi are invariant under conjugation. Nonfixed orbits have size divisible by p, so modulo p it suffices to count liftable quotient homomorphisms with image in C/E.

We have [C,C]<=E and [C,E]<=<z>, so C has class at most three. Set U=(C/E)[p], an F_p-vector space. The restriction of chi to U is well-defined. If it is zero, all nonzero-f fixed counts vanish. Otherwise write chi for this nonzero linear functional. The commutator modulo <z> defines an alternating bilinear form B on U valued in E/<z>=F_p, since C/<z> has central E/<z> and changing a representative by E does not affect that commutator.

The identity chi wedge B=0 holds. Indeed, put c_xy=[x,y] using [x,y]=xyx^-1y^-1. Comparing the two ways of collecting xyz into zyx using ab=[a,b]ba, and using that all c's lie in the abelian E and all triple commutators lie in the central <z>, gives

\[
 [y,c_{xz}]=[x,c_{yz}][z,c_{xy}].
\]

For clarity, the first route contributes c_xy [y,c_xz] c_xz c_yz before zyx; the second contributes [x,c_yz] c_yz c_xz [z,c_xy] c_xy. Cancelling commuting c factors gives the equality. In E coordinates this reads chi(y)B(x,z)=chi(x)B(y,z)+chi(z)B(x,y), exactly the claimed exterior identity. Choosing u with chi(u)=1 now gives B=chi wedge lambda for some linear lambda on U (take lambda(v)=B(u,v)).

Put U_0=ker chi cap ker lambda. Its preimage centralizes E, and has pair commutators in <z>. It has class at most two. The pth power of a representative of v in U_0 belongs to E and is independent of representative; this is a linear map U_0->E, since E is central in the preimage and p is odd, with commutators of exponent p. Thus the rootable subspace U_1, consisting of cosets with a representative of order dividing p, is its kernel. Pair commutators on U_1 define a well-defined alternating form beta valued in <z>=F_p.

Let A be the number of rootable u in U with chi(u)=1. Rootability is well-defined even outside U_0, since twisting by E leaves pth powers unchanged (central commutator of exponent p and odd p). We do not assume these rootable actor cosets are a linear or affine space; this is important at p=3.

## 3. Fixed liftability reduces to a symplectic count

For any f nonzero, choose a source basis with first generator character 1 and others character 0. Denote D=ker f. This is a presentation basis change, transporting R. A quotient homomorphism into C/E is a linear map g:V->U. Its first coset must be rootable and have chi=1, giving A choices. The remaining cosets have chi=0. Since the first generator acts nontrivially on E, a class-two lift must have each pair commutator in <z>, the fixed line in E. By B=chi wedge lambda, this condition is equivalent to the remaining cosets lying in U_0, independently of the first coset. Rootability then means they lie in U_1. Conversely all these choices have p-element representatives whose pair commutators lie in <z>, hence form a class-two exponent-p tuple before imposing R.

The central commutator form on the source D for this tuple is g|_D^* beta; it is independent of all lifts and of the chosen first coset. All changes to the full central commutator form under independent E twists range over f wedge V^*. This is exactly the kernel of restriction Lambda^2 V^* -> Lambda^2 D^*. The source relations can therefore be satisfied by some twist if and only if

\[
 (g|_D)^*\beta\in W|_{\Lambda^2 D}.
\]

Accordingly the fixed quotient count equals A M_f, where M_f is the number of linear maps D->U_1 satisfying this last condition.

Here is the crucial elementary congruence: for any finite-dimensional space X with alternating form beta and any positive-dimensional D, the number of linear maps D->X whose pullback lies in a fixed linear subspace of alternating forms is 1 mod p if X=0, and 0 mod p otherwise. If the radical of beta is nonzero, translations by maps into the radical give a free p-group action. If beta is nondegenerate on X of dimension 2m>0, take a symplectic decomposition X=L+L^*, and the unipotent p-group (x,y)->(x+S y,y) for every symmetric m x m matrix S. This preserves beta. Its common fixed vectors are exactly L, since the identity matrix is among the choices of S. Fixed maps all land in L and hence have zero pullback; there are p^{m dim D} of them, divisible by p. Counting p-group orbits modulo p proves the claim. The zero space has exactly one map.

Since d>=2, D has positive dimension. Thus M_f mod p is independent of f: it is 1 if U_1=0 and 0 otherwise. Therefore L_f mod p is a common residue c, either A mod p or zero (including the case chi|_U=0). This proves the first assertion of Theorem D for every odd p, without a regularity assumption on H.

## 4. Weighted automorphism orbits and exact attainment

For any source automorphism, precomposition is a bijection of lifts and of quotient homomorphisms, so L_f is constant on character orbits. The full linear stabilizer of R lifts to automorphisms by the explicit class-two group model (v,c) with product (v+v',c+c'+(1/2)v wedge v' mod R). Its contragredient action is the stabilizer of W.

Write L_f=c+pM_f' with c in {0,...,p-1}. Then

\[
 \sum_{f\ne0}p^{\ell_f}L_f=cT+
 p\sum_O p^{\ell_O}|O|M_O'.
\]

The first term is divisible by p^q and the second by p^{s_0+1}. Combining with the zero-character term p^{2d}L_0 proves the bound in Theorem D. The upper construction from the preceding paper realizes every n>=d+1+q when q<d, with metabelian targets. When q<=s_0+1 the lower bound is exactly that threshold for noncyclic targets. Cyclic targets have count p^d for every nontrivial cyclic p-target, and trivial target gives 1. This proves the exact-spectrum criterion.

We will use explicit subgroups of the W stabilizer below. If a p-subgroup has orbits of size p^a on certain characters, it suffices to group their terms by these orbits, giving the same weighted divisibility. This avoids needing the full stabilizer or its classification.

## 5. Ranks at most three

For d=2 every W is zero or the whole exterior square, giving q=ell_*=dim W. For d=3 all two-forms are decomposable, so if w=dim W then T=p^3-p^2+(p^2-1)p^w, by the decomposable-form count in the preceding paper. Its valuations for w=0,1,2,3 are 0,1,2,2 (p odd). When w=0 or3, ell is constant. When w=1, W=Lambda^2 A for a plane A. Characters in A have ell=1; those outside have ell=0. The stabilizer of A has a single orbit outside A, size p^3-p^2 with valuation 2; thus s_0>=1. When w=2, W=L wedge V^* for a line L (the supports of two independent wedges meet in L), ell=2 on L and1 elsewhere. The stabilizer of L has outside orbit size p^3-p with valuation1, so s_0>=2. Hence q<=s_0+1 in all cases. Rank one is cyclic and immediate.

## 6. Rank four: calculation of q

Write U=V^* of dimension4. The Pfaffian quadratic form on Lambda^2 U is defined by omega wedge omega=2 Pf(omega) vol. In the wedge basis (12,13,14,23,24,34) it is x12 x34 - x13 x24 + x14 x23, a split nondegenerate six-dimensional form. Its zero vectors are precisely the decomposable forms and zero (an alternating four-by-four form has rank 0,2,4, with determinant Pf^2). Let Z_W be the number of zeros in W. The earlier formula gives

\[
 T=(p^2-1)(p^2+Z_W),\qquad q=v_p(p^2+Z_W).
\]

For completeness, the zero counts follow by removing the r-dimensional radical and counting a nonsingular quadratic space. A hyperbolic plane xy adjoining an n-dimensional form with Z zeros gives p Z+(p-1)p^n zeros, because xy=t has p-1 solutions for t nonzero and 2p-1 for t=0. An anisotropic line or plane has just one zero. Every nonsingular dimension >=3 is isotropic: diagonalize and use a ternary diagonal subform ax^2+by^2+cz^2; the sets ax^2 and -c-by^2 each have (p+1)/2 elements, hence intersect, giving a zero with z=1. Extract a hyperbolic plane by pairing an isotropic vector with a vector of nonzero pairing and adjusting the latter to be isotropic. This yields the usual zero formula p^(m-1) for odd nonsingular dimension m, or p^(m-1)+epsilon(p-1)p^(m/2-1) for positive even m, with epsilon=+1 split and -1 nonsplit. For m=0 use one zero. Multiply by p^r for the radical.

Here r<=min(w,6-w) and r<=3. At r=1,w=5 or r=2,w=4, W=S^perp where S=rad W; the quotient S^perp/S is split (the explicit bases in the next section show this). The full six-space is split. Substitution gives precisely the table in Section 1. In particular every q<=3. The only r=0,w=3 case has Z_W=p^2 and q=2, using p odd.

## 7. Rank four: orbit bounds for all radical cases

Let F_f=f wedge U, a maximal totally singular three-space, and ell_f(W)=dim(F_f cap W). Since F_f=F_f^perp,

\[
 \ell_f(W)=w-3+\ell_f(W^\perp).\tag{2}
\]

Let S=rad W. We have S<=W<=S^perp. All nonzero elements of S are decomposable.

**r=1.** Choose a basis with S=<e1 wedge e2>, A=<e1,e2>, B=<e3,e4>. The shears fixing A pointwise and adding arbitrary A vectors to e3,e4 preserve every W between S and S^perp: they act trivially on S^perp/S, whose basis consists of the four cross wedges A wedge B. On f outside A their orbits have size p^2, and on A they are fixed. On A, ell_f(W)>=1. For w<=3 this gives s_0>=1 as required. For w=4 and f in A, F_f lies in S^perp and has dimension3; intersecting W of dimension4 in S^perp of dimension5 gives ell>=2, so s_0>=2. For w=5, W=S^perp, and (2) gives ell=2+ell_f(S), namely 3 on A and2 outside. Hence s_0>=3. The cross-wedge quotient has split four-dimensional pairing (two hyperbolic pairs), as used in the zero count.

**r=2.** Two independent decomposable forms spanning S have mutually intersecting supports because their wedge is zero. Their common line L and span B have dimensions1 and3, and a basis can be chosen with S=<e1 wedge e2,e1 wedge e3>, L=<e1>, B=<e1,e2,e3>. Consider the p-group of shears e1 fixed, e2->e2+u e1, e3->e3+v e1, e4->e4+b for b in B. It preserves S and acts trivially on S^perp/S, whose basis is e1 wedge e4,e2 wedge e3, a hyperbolic pair. On nonzero f in L, in B outside L, or outside B, orbit sizes are respectively 1,p,p^3. The intersection dimensions ell_f(S) on those three sets are respectively 2,1,0. For w=2,3 this gives s_0>=2. For w=4, W=S^perp and (2) adds 1 to ell_f(S), giving s_0>=3.

**r=3.** Here W=S is maximal totally singular. Any two distinct wedge supports meet in a line L and span a three-space B. Every other support either contains L or lies in B: if it does not contain L, its intersections with the first two planes are distinct lines, spanning it inside B. If one such support exists, no support containing L can lie outside B, since it would meet B only at L and be disjoint from that support. Thus either W=L wedge U or W=Lambda^2 B. In the first case ell=3 on L,1 outside, and the line stabilizer outside orbit has size p^4-p (valuation1). In the second ell=2 on B,0 outside, and the hyperplane stabilizer outside orbit has size p^4-p^3 (valuation3). Both give s_0>=2.

These arguments handle all positive radical dimensions, with s_0>=q, so even the older orbit bound suffices.

## 8. Rank four: the nonsingular cases and the one extra cancellation

If r=0 and w<=2, q=0. If w=4,5,6, equation (2) yields ell>=w-3=1,2,3, respectively, already equal to q. Only r=0,w=3 remains.

The nonsingular ternary space W has p+1 projective isotropic lines, no pair orthogonal (its Witt index is one). Pick two, with complementary supports A,B in U. Their wedges span a hyperbolic plane in W. Its one-dimensional orthogonal complement in W is anisotropic, lying in A wedge B; its cross coefficient matrix is invertible. Changing bases in A,B therefore puts W in the form

\[
 W=\langle a_1\wedge a_2,\ b_1\wedge b_2,\ 
                 a_1\wedge b_2-a_2\wedge b_1\rangle .
\]

Identify U=L tensor M with dim L=dim M=2, where a_i=l1 tensor m_i, b_i=l2 tensor m_i. The space W is spanned by wedges of the planes u tensor M for nonzero u in L. Indeed (l1+t l2) gives the displayed quadratic expression in t and the second pure plane gives the endpoint; their span is W. These p+1 planes account for all p+1 isotropic lines in W, and the group GL(L) x GL(M) stabilizes W. It is transitive on nonzero tensors of rank1 and on tensors of rank2. Each rank1 vector belongs to exactly one plane u tensor M, hence ell=1; rank2 belongs to none, hence ell=0. The orbit sizes are

\[
 N_1=(p+1)(p^2-1),\qquad N_2=|GL_2(F_p)|=p(p-1)^2(p+1).
\]

Thus s_0>=1, while q=2 (indeed pN_1+N_2=2p^2(p^2-1)). The raw orbit bound falls one unit short. The common lift residue from Theorem D supplies precisely that unit: q<=s_0+1. Therefore no valuation below d+1+q=7 occurs for noncyclic H, even in this final case.

Together with the explicit all-prime metabelian attainment from the preceding paper, this finishes Theorem E.

## 9. Reproducibility and boundaries

[rank4_valuation65.py](../sims/rank4_valuation65.py) enumerates **all 56,632 subspaces** of Lambda^2(F_3^4) via unique RREF, independently counts decomposable forms, intersection dimensions and radical dimensions, and checks the full table and orbit-lower inequalities including the nonsingular ternary case. All passed. It also checks eight exact extraspecial quotient-lift fibers for p=3,5 and symplectic ranks 2,4, using literal linear-equation solvability rather than the common residue assertion. The two character types genuinely have unequal counts for rank4 targets (2673 versus 6561 at p=3, 90625 versus 390625 at p=5), but the residues agree as predicted. [LiftingCongruence65.lean](../sims/LiftingCongruence65.lean) checks five arithmetic declarations proving the common-residue weighted divisibility and zero-character truncation, standard axioms only, Lean 4.36.0-rc2. These checks do not replace the analytic group, linear algebra and geometric arguments.

This completes all class-two exponent-p source ranks <=4 for odd p, unrestricted p-group targets. The rank-general exact criterion q<d, q<=s_0+1 is sufficient; for higher ranks where it fails, or q>=d, no completeness is claimed. Binary nonabelian sources, higher-exponent and larger-class sources, simultaneous spectra and minimal target orders remain separate. Independent mathematical reviews and external priority are pending; no new Wang-original count.
