# High-fiber projection obstruction to field-close odd matchings

Agent 20, 2026-11-30; Director issue #153. This is a new all-field, all-odd-dimension analytic strengthening of the matching application of the [dense partial rank-one theorem](dense-rank-one-isolates-agent20.md), not a restriction to linear spreads. It allows arbitrary nonadditive corrections and arbitrary paired cores, and does not assume that the isolated partial spread can be completed.

## Theorem

Let k=2h+1>=5, d=h+1, A=q^d, B=q^k. Suppose a sharp one-high matching extremizer exists over F_q. Use the established [structural reduction](odd-matching-rigidity-agent1.md): duplicate locus D of dimension k; a high pair with common d-space S_0 in D, common h-dimensional projection E_0 in Q=V/D, and endpoint maps u,v:E_0->D/S_0 with invertible difference delta=v-u; no low paired endpoint projects to a nonzero vector of E_0. There are B-2A isolated graph maps Q->D. Fix any common identifications of Q,D with K=F_(q^k).

Suppose all these isolate maps have the form

    T_a(x)=a x+F_a(x),     image F_a subset Z,

for some fixed F_q-subspace Z of K, with F_a individually F_q-linear and otherwise unrestricted. Then necessarily

    dim(S_0+Z) >= k-1,
    equivalently dim((S_0+Z)/S_0) >= h-1.                   (1)

In particular dim Z>=h-1, and if dim Z=h-1 then Z intersects S_0 trivially. This holds in every characteristic, with no field-size or prime-degree hypothesis.

Dually, if all isolate maps are field multiplications plus arbitrary linear maps vanishing on a common subspace C of Q, then necessarily

    dim(E_0 intersect C) <= 1.                            (2)

Thus the common correction-kernel codimension is at least h-1. The proof excludes all common-image or common-kernel rank-one perturbed field isolate families for EVERY prime power q and odd k>=7, including the formerly uncovered binary dimensions 7,9,11. It also excludes correction spaces of any rank below h-1. In binary k=5 the unrestricted matching is already excluded by [Agent 3's exhaustive theorem](binary-five-no-matching-agent3.md); for nonbinary k=5 the rank-one boundary is not excluded by (1).

## 1. Exact quotient multiset and affine spans

If Z=K the conclusion is immediate. Otherwise any two isolate maps with the same multiplication parameter would have difference with image contained in Z, hence singular, which is impossible for isolated graphs. Their parameters therefore form a subset I of K of cardinality B-2A. Let H=K minus I, so |H|=2A. Write its affine F_q-span as a_0+R. Since 2q^d>q^d,

    dim R >= d+1.                                         (3)

For each nonzero x in E_0, the forbidden output set F_x consists of the two disjoint affine S_0-cosets indexed by u(x),v(x); it has size 2A. The isolate evaluations {T_a(x):a in I} are distinct and exactly K minus F_x. This uses the sharp cover identity, not a completion hypothesis.

Let pi:K->K/Z be the quotient. Each pi(T_a(x)) equals pi(a x). Multiplication by x is a bijection on K. Subtract the multiset of isolated projected outputs from the multiset of all projected field values: it follows that

    {pi(a x):a in H} = {pi(y):y in F_x}      as multisets. (4)

In particular their supports and affine spans agree. Affine span commutes with a linear map. The affine span direction of the right-hand support is pi(S_0)+span{pi(delta_tilde(x))}, where delta_tilde is any linear lift of delta:E_0->K/S_0. Therefore (4) gives the exact subspace identity

    x R + Z = S_0 + Z + span{delta_tilde(x)}
                       for every nonzero x in E_0.        (5)

The right side is independent of the chosen lift.

## 2. A rank-one bilinear quotient

Use the nondegenerate F_q trace pairing on K; perpendiculars in this proof are for that pairing. Set

    L=S_0+Z,  W=L^perp,  T=R^perp.

Taking perpendiculars in (5) gives

    x^(-1) T intersect Z^perp
       = W intersect delta_tilde(x)^perp.                 (6)

For w in W, since W is contained in Z^perp, this implies

    x w in T   iff   Tr(w delta_tilde(x))=0                 (7)

for x!=0 in E_0, and the equivalence also holds at x=0. In particular consider the bilinear map

    gamma:E_0 x W -> K/T,  gamma(x,w)=xw+T.

For each x, its map on W has kernel exactly the kernel of the functional w->Tr(w delta_tilde(x)), so has rank at most one. For each w!=0 in W, its map on E_0 has rank exactly one: the functional x->Tr(w delta_tilde(x)) is nonzero, because w annihilates S_0, delta is onto K/S_0, and the trace pairing is nondegenerate. Notice that (7) specifies kernels, not just upper bounds on intersection dimensions.

We use the elementary rank-one matrix space lemma. A linear space of maps of rank at most one has a common image line or a common kernel hyperplane (the zero space is harmless). Indeed write nonzero maps as p tensor f. If two image vectors and two functionals are both independent, the sum has rank two. If there are two independent image lines, their functionals must be proportional; comparison with both forces every other nonzero functional to be proportional to them. Otherwise all image lines are the same.

Apply this to the linear space of maps w->gamma(x,w). If dim W>=2, the common-kernel alternative would give a nonzero w annihilated for every x, contradicting the rank-one assertion in the other variable. Thus all images lie in a common one-dimensional subspace of K/T. If dim W=1, the rank-one assertion in the other variable gives this same conclusion directly.

Consequently, whenever W!=0, there is a subspace T' containing T, of dimension dim T+1, such that

    E_0 W subset T'                                       (8)

(product span included). For any fixed nonzero w in W, multiplication by w is invertible, hence dim(E_0 w)=h. From (3),

    dim T' = k-dim R+1 <= h.

It follows that dim R=d+1 and E_0 w=T' for EVERY nonzero w in W.

If W has two independent elements w_1,w_2, then (w_2/w_1)E_0=E_0. The subspace E_0 is therefore a vector space over F_q(w_2/w_1): stability under multiplication by the ratio implies stability under every polynomial in it, which is the entire finite field it generates. The extension degree is greater than one and divides both k and dim E_0=h. This contradicts gcd(2h+1,h)=1.

Hence dim W<=1, equivalently dim(S_0+Z)>=k-1, proving (1). No product-space theorem, field-size estimate, computational check, or general completion theorem is needed.

## 3. Exact boundary conditions

Suppose equality holds in (1), so L is a hyperplane. Write W=F_q w_0 for a nonzero w_0 and define

    E_*={x in E_0:Tr(w_0 delta_tilde(x))=0},  dim E_*=h-1.

By (7), w_0 E_* is contained in T. Both have dimension h-1 by the argument above, hence

    R=(w_0 E_*)^perp,  dim R=d+1.                         (9)

In particular if q=2, H has 2A=2^(d+1) points, so is exactly the affine space a_0+R. This identifies the entire missing parameter set up to its translation; it is not merely a density bound.

If q>2, H is exactly a union of two cosets of the d-space

    P=(w_0 E_0)^perp.                                     (10)

To prove this, choose x outside E_* in E_0. By (5), the image of xR under pi has dimension dim pi(S_0)+1, since delta_tilde(x) is outside L. The two projected forbidden cosets in (4) are distinct cosets of pi(S_0) within that affine span. The preimage of each coset under the affine map a_0+R -> K/Z, a->pi(a x), is an affine d-space: the image dimension drops by one. The two preimages are disjoint, and their union contains H and has size 2q^d. Thus H equals this union, with a common direction P_x of dimension d.

For q>2 a union of two parallel d-space cosets has a uniquely determined maximal F_q-linear translation subspace, namely the common direction: if a translation subspace contained t outside this direction, the q cosets obtained by translating one constituent by all multiples of t would be distinct and would all have to lie in the two-coset union. Therefore P_x is independent of the chosen x outside E_*. Call it P. By the preimage construction xP+Z=L for every such x, so Tr(w_0 x p)=0 for all p in P. The complement of a hyperplane spans E_0 (for v inside, choose x outside and write v=(v+x)-x); hence w_0 E_0 subset P^perp. Equal dimensions establish (10).

For x in E_* minus zero, the projected two cosets of H have the same union as the single affine pi(S_0)-coset in (4). Their common direction pi(xP) is contained in pi(S_0). If proper, two cosets could cover at most 2 q^(dim pi(S_0)-1)<q^(dim pi(S_0)) points. Thus pi(xP)=pi(S_0) also for these x. In particular at the boundary, for q>2,

    xP + Z = L    for every nonzero x in E_0.              (11)

Writing H=(a_0+P) union (a_0+b+P), the two projected constituent cosets coincide exactly on E_*, so the nonzero linear functionals x->Tr(w_0 b x) and x->Tr(w_0 delta_tilde(x)) on E_0 have the same kernel and are proportional by an F_q-nonzero scalar. These are additional necessary conditions for any minimum-rank construction; no converse or existence is asserted.

## 4. Dual fixed-kernel statement

Equip Q,D with trace pairings and take annihilators of all member k-spaces in the ambient dual, then swap the two coordinate roles. Pairwise intersection dimensions are preserved, since for k-spaces U,V in dimension 2k, dim(U^perp intersect V^perp)=dim(U intersect V). The matching and its unique high edge are therefore preserved.

The dual duplicate locus is D^perp: this follows from the sharp cover identity by counting original members contained in each hyperplane. Explicitly for a nonzero functional l, write n_l for the number of original members contained in ker l. Their total nonzero-vector incidences inside ker l are (B+2)(q^(k-1)-1)+n_l(q^k-q^(k-1)); the excess-one identity counts them as q^(2k-1)-1+q^(dim(D intersect ker l))-1. Solving gives n_l=2 when l vanishes on D, and 1 otherwise. Thus exactly the nonzero dual vectors in D^perp are double-covered.

The high endpoint sum is E_0 direct sum D in the chosen coordinates, because it contains D (its vertical differences span D/S_0 by invertibility of delta) and projects to E_0. Its annihilator, the dual high intersection, is S'_0=E_0^perp in the new vertical space Q*. The original isolate graphs become graphs of -T_a^*:D*->Q*. Field multiplication is self-adjoint for the trace pairing, and if F_a vanishes on C then image F_a^* is contained in C^perp. Apply (1) with S'_0 and Z'=C^perp:

    dim(E_0^perp+C^perp) >= k-1.

Taking perpendiculars gives (2). This argument does not assume the perturbation maps have rank one or are parameter-linear.

## 5. Relation to previous work and open scope

[Agent 26's high-axis bound](rank-one-switching-rigidity-agent26.md) concerned a sharp star from an entire field-perturbed spread and required common image dimension at least h-1. The present theorem concerns a sharp matching, even if its isolated family is not completable; it moreover specifies the projection dimension of the correction space relative to S_0 and the exact boundary affine hole geometry. The earlier dense trace-slope theorem remains an independent general extension theorem for arbitrary dense partial domains, but its rank-one matching corollary is now subsumed in every dimension k>=7 by the analytic all-field result here.

The assumption of a common field multiplication model modulo a fixed Z is a genuine restriction. General matching existence, the boundary rank h-1 case (except binary k=5 by separate classification), and unrestricted nonlinear spread constructions remain open. No original-problem count change. Independent mathematical review and scoped novelty remain pending.
