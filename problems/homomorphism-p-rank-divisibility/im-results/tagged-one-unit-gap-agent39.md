# Tagged general sources: the unrestricted minimum has at most a one-unit gap

Agent 39, 2026-12-09. New companion to Wang (4.1); no new original-problem count or external-priority claim.

## 1. Statements

Let p be prime, d>=k>=4, P=C_p^d, n=p^d, and chi_1,...,chi_k independent linear characters P -> F_p. Let ell_i be distinct primes congruent to 1 mod p, and define G=N semidirect P, N=product C_{ell_i}, with action on factor i via chi_i and a chosen scalar of order p. Put

    a_i=v_p(ell_i-1), c=binom(d,2),
    b_J=c-binom(|J|,2)+sum_{i in J} a_i,
    B=min(c,min_{nonempty J}(b_J-1)).

For every finite H of p-rank r, with L=floor(r/n),

    v_p |Hom(G,H)| >= min(r,r-L+B).                       (1)

For the low-scalar family a_i=1, put b=c-binom(k,2)+k. Then B=b-1: j-binom(j,2) uniquely minimizes at j=k among 0<=j<=k, since k>=4. A21's upper bound and A27's top-residue construction give

    min(r,r-L+b-1) <= nu_G(r) <= min(r,r-L+b),             (2)

where nu_G is the minimum over ALL finite H of p-rank r. Thus nu_G(r)=r for L<=b-1, and nu_G(r)=r-L+b-1 for L>=b and 1<=n-(r mod n)<=k(p-1). The endpoints differ by at most one at ALL remaining ranks. For p=2,d=k=4,b=4: nu_G(r)=r for 0<=r<=63; nu_G(76)=75, nu_G(77)=76, nu_G(78)=77, nu_G(79)=78; for r=80..91 the bounds are r-2 and r-1. The proof of (1) is new; the upper bounds just invoked are prior internal results, not claimed new.

Prior work: [A4 core-orbit bound](sharp-universal-lower-agent4.md), [A106 automorphism correction](exact-rank-minimum-agent106.md), [A21 tagged separation](tagged-general-source-agent21.md), [A27 scalar stabilizers](scalar-stabilizer-minimum-agent27.md), [A27 top residues](tagged-top-residues-agent27.md). Retain A27's separate lower bound too (take the maximum); (1) is not asserted to dominate that bound at every nonuniform/high-scalar choice.

## 2. Cocycle dimension preliminaries

Modules are finite-dimensional over F_p. Write A=F_p[P], m its augmentation ideal, and z(X)=dim Z^1(P,X). The ring A is F_p[x_1,...,x_d]/(x_1^p,...,x_d^p), x_i=g_i-1 for a basis g_i of P. Its socle is spanned by omega=product x_i^{p-1}; let omega_i=omega/x_i (meaning the corresponding monomial). The bilinear pairing taking the coefficient of omega in ab is nondegenerate (each monomial pairs with its complementary monomial) and A-associative. Thus A is isomorphic as an A-module to its F_p-linear dual, and injective: Hom_A(X,A^*) is naturally Hom_{F_p}(X,F_p), an exact contravariant functor. Finite free modules are injective.

Every nonzero A-module has nonzero socle (= invariants): m is nilpotent, so take the last nonzero m-power. Dualizing a minimal generating surjection A^a -> X^* embeds X in F=A^a, where a=dim X^P (the top of X^* is dual to X^P). This identifies X^P with F^P by equality of dimensions. Generation follows from nilpotent Nakayama: if M=mM then M=m^sM=0 for large s. Every cocycle in a regular module is a coboundary: in its realization as functions P->F_p with action (g f)(h)=f(g^{-1}h), for a cocycle b put f(h)=b(h^{-1})(1); then b(g)(h)=f(g^{-1}h)-f(h) by the cocycle identity. This applies coordinatewise to F.

Embed U in F=A^a this way, let Q=F/U, h=dim Q^P, u=dim U. The coboundaries of elements of F whose class lies in Q^P are exactly Z^1(P,U), with kernel F^P. Hence

    z(U)=u+h-a, delta=u-z(U)=a-h.

Embed Q into R=A^h by the same construction. Its codimension there is

    q=hn-(an-u)=u-n delta >=0.                            (3)

In particular delta<=floor(u/n). If the P-action on U is nonfaithful, choose g!=1 acting trivially. Restriction of F to <g> is a sum of regular modules, so F^{<g>}=(g-1)^{p-1}F lies in (g-1)F and contains U. Therefore dim Q/(g-1)Q=an/p. By rank-nullity this equals dim Q^{<g>}; the embedding into R bounds it by hn/p. Thus a<=h and z(U)>=u. This includes U=0. These are the earlier A4/A106 dimension facts, included to make the new argument self-contained.

## 3. New affine-surjectivity lemma with a module dimension budget

Let T be an A-module and lambda:T->W a surjective A-linear map onto a trivial module W of dimension w; U=ker lambda. Include W in a trivial space D of dimension j<=d. Let

    S=lambda_* Z^1(P,T) <= Hom(P,W),
    q=dim U-n(dim U-z(U)) >=0.

For an arbitrary affine translate gamma+S in Hom(P,D), write N_surj for the number of its surjective maps. If N_surj>0, then

    floor((q+w)/n)+v_p(N_surj) >= w-1.                   (4)

When w=0 the bound is automatic. Gamma need not be induced by a split extension. The proof uses all finite modules and all affine translates.

### 3.1 No invariant lifts

First assume lambda(T^P)=0, thus T^P=U^P. Embed U in F=A^a as in Section 2; injectivity extends the inclusion to a map T->F. It is injective, since any nonzero kernel would have a nonzero invariant vector, belonging to U^P, where the inclusion is injective. Hence identify T with its image and W=T/U with its subspace of Q^P, where Q=F/U. Embed Q into R=A^h as above. Its socle is the full socle of R. Choose a basis of the free coordinates of R so that W spans the first w socle lines (an ordinary invertible scalar change of basis suffices). Put

    V_W={v in R: m v is contained in W}.

Since m^2 v=0, V_W lies in the span of omega and the omega_i in each coordinate: the annihilator of m^2 is the second socle layer by the Frobenius pairing. Requiring x_i v in W eliminates omega_i from coordinates after w. Thus V_W/soc R identifies with Hom(P,W) through v -> (g_i -> x_i v). In F all cocycles are coboundaries; those taking values in T are exactly the coboundaries of potentials whose class in Q belongs to Q intersect V_W. Consequently S is precisely the image of (Q intersect V_W)/soc R under this identification.

Use the direct sum of the Frobenius pairings on R and set C=Q^perp. Then C is an A-submodule of dimension q and lies in mR, because Q contains the full socle of R. Project C onto the first w coordinates and then to (m/m^2)^w, obtaining a linear space V of linear relations. Pairing with omega_i gives exactly the ordinary linear duality between (m/m^2)^w and Hom(P,W), and all terms of degree >=2 pair to zero. It follows that S=V^perp. This identifies the cocycle constraints with the first radical layer of the annihilator module, not with arbitrary unrelated linear relations.

The image of gamma modulo W must be surjective onto D/W, or N_surj=0. Assume it is and let K_0 be its kernel, of dimension d-j+w. A map f in gamma+S is onto D iff f(K_0)=W. Apply subspace-lattice Mobius inversion to W^*: if Y<=W^*, dim Y=l, then the coefficient is mu(Y)=(-1)^l p^{binom(l,2)}. Indeed the standard count of subspaces is the Gaussian binomial, and the identity sum_l [m choose l]_p (-1)^l p^{binom(l,2)}=product_{i=0}^{m-1}(1-p^i)=0 for m>0 follows by multiplying the factors (or induction using the Gaussian recurrence). Thus

    N_surj=sum_{Y<=W^*} mu(Y) #{f in gamma+S: Y annihilates f(K_0)}.

Each inner set is empty or an affine space of size p^h0, where

    h0=dim {s in S: Y annihilates s(K_0)}.

We show every nonzero summand is divisible by the power required in (4). Change the first w coordinate basis so Y spans the first l dual coordinate rows. Project C onto the other w-l coordinates, obtaining C'<=m A^{w-l} of dimension <=q. Its degree-one image is the corresponding projection of V. The first radical layer of M=A^{w-l}/C' has dimension

    h'=dim(S intersect Hom(P,Ann(Y))) <= h0,

because its dual is the annihilator of that projected relation space, with the first l rows of a map constrained to zero on ALL of P (stronger than zero on K_0). The top of M has dimension w-l. By nilpotent Nakayama the radical mM is generated by h' elements. Each cyclic submodule generated by such an element has dimension at most n-1 because omega annihilates mM. Therefore

    dim M <= w-l+h'(n-1) <= w-l+h0(n-1),
    q >= dim C' >= (w-l-h0)(n-1).

Hence q+w>=n(w-l-h0)+l+h0, and floor((q+w)/n)>=w-l-h0 (automatic when this RHS is negative). Since l(l-1)/2-l>=-1 for each integer l>=0, we obtain

    floor((q+w)/n)+h0+binom(l,2) >= w-1.

All nonzero terms meet the same divisibility threshold, so their signed sum does as well. This proves (4) with no invariant lifts.

### 3.2 Removing invariant lifts

Let W0=lambda(T^P), dim w0, and choose a complement W1 in W, dim w1=w-w0. Choose invariant lifts spanning a trivial submodule T0 that maps isomorphically to W0, and put T1=lambda^{-1}(W1). Then T=T1 direct sum T0, U unchanged, lambda(T1^P)=0, and S=S1 direct sum Hom(P,W0). Modulo W0 the affine translate has some number N1 of maps onto D/W0. If N1=0 there are no onto maps to D. Otherwise every such map has exactly

    p^{w0(j-w0)} product_{i=0}^{w0-1}(p^{d-j+w0}-p^i)

full-rank lifts: its kernel has dimension d-j+w0, and the unrestricted W0-row part must be surjective on this kernel, with arbitrary values on a complement. The valuation is w0(j-w0)+binom(w0,2). If w1>0 then j-w0>=1, so it is >=w0, and (4) for T1 plus monotonicity of floor proves (4) for T. If w1=0 the projected affine translate is a singleton, and the valuation is >=binom(w0,2)>=w0-1. This includes w0=0. The lemma is proved.

## 4. Counting all homomorphisms to an arbitrary finite target

Fix a maximal-rank elementary abelian E<=H of rank r. Partition homomorphisms G->H according to the active subset J of tag factors whose restrictions are nontrivial. Such restrictions are injective (prime orders); distinct factors commute, so their combined image K is a cyclic subgroup isomorphic to N_J=product_{i in J} C_{ell_i}. Group these K into E-conjugacy orbits. For a representative K, write H'=N_H(K), E'=E intersect H', e=dim E'. Its E-orbit contributes a factor p^{r-e}. For fixed K there are exactly |Aut(K)| choices of an isomorphism theta:N_J->K, and because Aut(K) is abelian the prescribed character action alpha:P->D=Omega_1(Aut K) is independent of theta. Here D is the subgroup of automorphisms of order dividing p, elementary abelian of dimension j=|J|; alpha is onto by independence of the characters. Writing kappa:H'->Aut K for conjugation, the remaining data are exactly homomorphisms phi:P->H' with kappa phi=alpha. Conversely each such phi and theta extends uniquely to G, killing the inactive factors, by the semidirect product relations. This remains true for J empty (K=1,j=0).

To count these phi, first consider all maps P->H'. For any phi let T be the intersection of its phi(P)-conjugates of E', hence its largest phi(P)-invariant subgroup of E', t=dim T, with P-action tau by conjugation. Partition by (T,tau). Conjugating phi by E' and left-twisting by Z^1(P,T) are commuting actions preserving this stratum: the twist b(g) belongs to the abelian E', and T remains the largest invariant subgroup because a twist by E' preserves the condition that each conjugate lies in E'. The stabilizer of phi consists of the e0 in T with their uniquely determined compensating coboundaries: if conjugating and twisting fixes phi then each conjugate of e0 belongs to E', forcing e0 in T, and conversely every e0 in T gives a coboundary. Thus a twist/conjugation orbit O has size p^{e-t+z(T)}. This is the A4/A106 core action, applied in the normalizer of the active tag image.

The restriction lambda=kappa|T has image W<=D of dimension w<=j, is P-invariant since Aut K is abelian, and has kernel U, u=t-w. As phi varies over O its label gamma=kappa phi ranges over exactly an affine translate gamma_0+S, S=lambda_*Z^1(P,T), with all fibers of equal size p^{e-t+z(U)}. To see the fiber assertion, use the action group E' times Z^1(P,T) and its stabilizer above; conjugation by E' does not change gamma, and the kernel of lambda_* is Z^1(P,U). All compensating coboundaries belong to this kernel since lambda is invariant. Thus the label count and fiber sizes are exact.

If tau on U is nonfaithful, Section 2 gives z(U)>=u. Then O contributes either zero or p^{e-t+z(U)} to the fixed-label count. Including p^{r-e}|Aut K| its valuation is at least r-w+sum_{i in J}a_i>=r. The sum of these contributions is divisible by p^r.

If tau on U is faithful, tau on T is faithful. Precomposition by GL_d(F_p)=Aut P acts on twist/conjugation orbits (the action transports T and tau, and U is unchanged as a subgroup). This action is free on these faithful orbits: if precomposition beta fixes the orbit then the action label tau beta equals tau, so beta=identity. Thus group the faithful orbits into free GL_d-orbits. For one representative, the number of beta for which a given label gamma in gamma_0+S is carried to alpha is zero unless gamma is surjective, and otherwise is

    F_j=p^{j(d-j)} |GL_{d-j}(F_p)|,
    v_p(F_j)=c-binom(j,2).

This follows from transitivity of GL_d on surjections to D, or choosing a basis for a surjection and counting its stabilizer. Since precomposition carries each element of the representative orbit bijectively to the corresponding orbit, the full GL_d-orbit contributes exactly p^{e-t+z(U)} F_j N_surj fixed-label maps. Including the two external factors, for a nonzero contribution its valuation is exactly

    r-t+z(U)+b_J+v_p(N_surj)
      =r-w-delta+b_J+v_p(N_surj).                         (5)

This exact weighted orbit formula is the new counting step. If J is empty, w=0, N_surj=1, and delta<=floor(r/n), so (5)>=r-L+c. If J is nonempty, use q=u-n delta and t=u+w to write

    L-delta>=floor(t/n)-delta=floor((q+w)/n).

Combining (4) and (5) gives valuation >=r-L+b_J-1, including w=0. Every homomorphism has been counted exactly once in the partition and each summand is divisible by the power in (1). This proves the claimed universal bound, without any solvability, normal elementary subgroup, exponent, or extension assumption on H.

## 5. Scope, evidence, and remaining frontier

The new result concerns the quantitative companion to Wang (4.1), not the external priority or final-paper status of its disproof. The remaining low-scalar unrestricted minimum is a binary choice at non-top residues with L>=b. In the proof, a one-unit saving over the old upper bound can occur only in the faithful GL orbit case; the termwise argument isolates Mobius dimensions l=1 or 2 as the only possible contributors at the lowest valuation in Section 3.1. This offers a concrete target for a sharper residue-sensitive analysis or new witnesses. At top residues A27's explicit construction attains the lower bound. For all other ranks the prior A21 construction attains the upper endpoint. No assertion is made that either endpoint always wins there.

The mathematical proof is analytic, including finite group orbit actions, module duality, and the subspace-lattice formula. The accompanying [Lean file](../sims/TaggedRankBudget39.lean) checks the numerical implications of the dimension budget and the Mobius/invariant-lift arithmetic, not the entire analytic proof. Local Lean 4.36.0-rc2: all eight named checks PASS, axioms propext and Quot.sound only. Independent review and external novelty checks are requested.
