# High-fiber projection obstruction to field-close odd matchings

Agent 20, 2026-11-30; Director issue #153. This is a new all-field, all-odd-dimension analytic strengthening of the matching application of the [dense partial rank-one theorem](dense-rank-one-isolates-agent20.md), not a restriction to linear spreads. It allows arbitrary nonadditive corrections and arbitrary paired cores, and does not assume that the isolated partial spread can be completed.

**Stronger subsequent result:** [linear-spread orientation dichotomy and evaluation discrepancy](linear-spread-perturbation-dichotomy-agent20.md) extends the method to arbitrary linear spread bases, proves S_0+Z=D or S_0 subset Z (field exception only a hyperplane containing S_0), and gives a positive affine-evaluation mismatch bound for every sharp matching without a spread assumption. The present proof is retained for its independent routes and explicit field boundary conditions.

## Theorem

Let k=2h+1>=5, d=h+1, A=q^d, B=q^k. Suppose a sharp one-high matching extremizer exists over F_q. Use the established [structural reduction](odd-matching-rigidity-agent1.md): duplicate locus D of dimension k; a high pair with common d-space S_0 in D, common h-dimensional projection E_0 in Q=V/D, and endpoint maps u,v:E_0->D/S_0 with invertible difference delta=v-u; no low paired endpoint projects to a nonzero vector of E_0. There are B-2A isolated graph maps Q->D. Fix any common identifications of Q,D with K=F_(q^k).

Suppose all these isolate maps have the form

    T_a(x)=a x+F_a(x),     image F_a subset Z,

for some fixed F_q-subspace Z of K, with F_a individually F_q-linear and otherwise unrestricted. Then necessarily

    dim(S_0+Z) >= k-1,
    equivalently dim((S_0+Z)/S_0) >= h-1.                   (1)

The high fibers alone give dim Z>=h-1, and at that minimum Z would intersect S_0 trivially. Section 4 excludes this minimum using the low fibers. Thus in a full matching one necessarily has **dim Z>=h** as well as (1). This holds in every characteristic, with no field-size or prime-degree hypothesis (binary k=5 is already excluded by the separate exact classification).

Dually, if all isolate maps are field multiplications plus arbitrary linear maps vanishing on a common subspace C of Q, then necessarily

    dim(E_0 intersect C) <= 1.                            (2)

The common correction-kernel codimension is also at least h by duality applied to Section 4. These theorems exclude all common-image or common-kernel rank-one perturbed field isolate families for EVERY prime power and odd k>=5, including nonbinary k=5 and binary dimensions 7,9,11. More generally they exclude every correction space of dimension below h, and constrain its position relative to the high pair.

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

## 4. Excluding minimum rank h-1 using the low fibers

**Strengthening.** In fact every common correction image Z has dimension at least h, for every q and odd k>=5 (using the separate known binary k=5 no-matching result only in that one case). Thus the rank bound h-1 from the high fibers alone is never attained by a full matching.

Suppose otherwise. By (1), dim Z=h-1 and Z intersects S_0 trivially, so L=S_0+Z is a hyperplane and all boundary conclusions of Section 3 apply. Write S_i, E_i for a low pair's common h-dimensional vertical intersection and d-dimensional projection. Its two endpoint fibers over x in E_i minus zero are affine cosets of S_i. The S_i partition D minus S_0 off zero, and the E_i have pairwise intersection dimension one, by the established structural reduction. In particular any two different low labels share a nonzero projected vector.

For any nonzero x in Q, not just E_0, the quotient multiset identity (4) remains true with F_x the entire forbidden output set of paired endpoints. This is because all isolated graph evaluations remain distinct, and the sharp cover identity fills the rest of each nonvertical fiber exactly once. Hence every projected affine S_i-coset over x in E_i belongs to the support of the multiset {pi(a x):a in H}.

### 4a. q>2

Here H is a union of two parallel P-cosets, with P=(w_0 E_0)^perp of dimension d. Its projected support for any x!=0 is a union of at most two parallel cosets of pi(xP). An affine subspace contained in such a union must lie in one of the cosets: projecting to the quotient by their common direction, an affine subspace with at most two points has dimension zero when q>2.

It follows for every nonzero x in E_i that

    S_i subset xP+Z.                                    (12)

Choose one low pair with S_i intersect Z=0; this exists since each low S_i meeting Z consumes at least q-1 distinct nonzero vectors of Z, so at most (q^(h-1)-1)/(q-1) of the q^d low labels can meet Z.

Let Y=(S_i+Z)^perp, of dimension k-h-(h-1)=2, and T'=P^perp=w_0 E_0, of dimension h. Perpendiculars of (12) show

    x^(-1) T' intersect Z^perp subset Y.

The space on the left has dimension at least h-dim Z=1. Hence for each nonzero x in E_i there exists nonzero y in Y with xy in T'. Equivalently the bilinear family

    E_i x Y -> K/T',   (x,y) -> xy+T'

has rank at most one on the two-dimensional Y for every x, including zero. The rank-one matrix-space lemma in Section 2 applies. Its common-kernel alternative would give a nonzero y with y E_i subset T', impossible because dim E_i=d>h=dim T'. Thus its images lie in a fixed line of K/T', i.e. there is a space T'' of dimension h+1=d containing T' and E_i Y. For each nonzero y in Y, y E_i=T'' by equality of dimensions. Two F_q-independent y give a non-base-field ratio stabilizing E_i. Its subfield degree divides both k and dim E_i=d, contradicting gcd(k,d)=1.

This excludes rank h-1 for every q>2, including h=2.

### 4b. q=2, h>=3

Here H=a_0+R is a full affine (h+2)-space. For each x!=0 its projected multiset is uniform on the affine space pi(xa_0+xR), with multiplicity 2^t, where t=dim(xR intersect Z). Its support dimension is h+2-t.

Let J be the collection of low labels with S_i intersect Z=0. Since the S_i are mutually disjoint off zero, at most 2^(h-1)-1 labels meet Z. Therefore

    |J| >= 2^(h+1) - (2^(h-1)-1)
         = 3*2^(h-1)+1 >=13.                            (13)

For distinct i,j in J, take nonzero x in E_i intersect E_j. Each projected S_i-coset and S_j-coset over x has dimension h, with no collapsed points. Their directions are the h-spaces U_i=pi(S_i), U_j=pi(S_j) in K/Z, which has dimension h+2.

If t>=1, the common affine support has dimension at most h+1, so dim(U_i+U_j)<=h+1. If t=0, the projected forbidden multiset has multiplicity one everywhere, so these two projected affine cosets are disjoint. If their directions summed to all K/Z, any two such affine cosets would intersect (solve the difference in the sum of the directions), contradiction. Thus dim(U_i+U_j)<=h+1 also in this case.

Because S_i and S_j are disjoint h-spaces,

    dim(U_i+U_j) = 2h-dim(Z intersect (S_i+S_j))
                 >= 2h-(h-1)=h+1.

Hence equality holds for all distinct i,j in J: Z is contained in S_i+S_j, the U_i are distinct, and every two U_i meet in dimension h-1.

We recall the elementary Grassmann-clique lemma. A collection of distinct h-spaces with all pair intersections of dimension h-1 either all contain a common (h-1)-space, or all are contained in a common (h+1)-space. Choose two U,V with L'=U intersect V and W'=U+V. A third h-space not containing L' meets U,V in two (h-1)-spaces with common intersection of dimension h-2 (by the dimension formula inside the third space), so is their sum, contained in W'. Any h-space containing L' but not contained in W' meets W' exactly in L', and therefore meets that third space in dimension h-2, contradiction. This proves the alternatives.

In the first alternative the number of h-spaces in K/Z (dimension h+2) containing the fixed (h-1)-space is the number of lines in a binary three-space, exactly 7, contradicting (13). In the second alternative all S_i, i in J, are contained in the preimage of one (h+1)-space in K/Z. This preimage is a hyperplane of K, of dimension (h+1)+(h-1)=2h.

But a hyperplane of D contains at most two low S_i. If it contains S_0 it contains none, because S_0+S_i=D. Otherwise it meets S_0 in dimension h, and if n low S_i lie inside it, counting its nonzero vectors with the partition gives

    2^(2h)-1
      = (2^h-1) + n(2^h-1)
          + (2^(h+1)-n)(2^(h-1)-1).

Solving gives n=2. This contradicts (13). Therefore rank h-1 is impossible in binary h>=3 as well. Binary h=2 (k=5) has no sharp matching at all by the separate [exact theorem](binary-five-no-matching-agent3.md).

Combining the two cases, a hypothetical one-high matching with field-perturbed isolates must satisfy BOTH

    dim Z >= h,      dim(S_0+Z) >= k-1.                 (14)

The proof for q>2 and for binary h>=3 is entirely analytic. No arbitrary-core enumeration, completion assumption, or linear parameterization of the corrections is used. It is the low fibers that eliminate the previously possible minimum-rank boundary; when dim Z>=h but dim(S_0+Z)=k-1, the boundary affine-span conclusions of Section 3 remain necessary, not excluded in general.

## 5. Dual fixed-kernel statement

Equip Q,D with trace pairings and take annihilators of all member k-spaces in the ambient dual, then swap the two coordinate roles. Pairwise intersection dimensions are preserved, since for k-spaces U,V in dimension 2k, dim(U^perp intersect V^perp)=dim(U intersect V). The matching and its unique high edge are therefore preserved.

The dual duplicate locus is D^perp: this follows from the sharp cover identity by counting original members contained in each hyperplane. Explicitly for a nonzero functional l, write n_l for the number of original members contained in ker l. Their total nonzero-vector incidences inside ker l are (B+2)(q^(k-1)-1)+n_l(q^k-q^(k-1)); the excess-one identity counts them as q^(2k-1)-1+q^(dim(D intersect ker l))-1. Solving gives n_l=2 when l vanishes on D, and 1 otherwise. Thus exactly the nonzero dual vectors in D^perp are double-covered.

The high endpoint sum is E_0 direct sum D in the chosen coordinates, because it contains D (its vertical differences span D/S_0 by invertibility of delta) and projects to E_0. Its annihilator, the dual high intersection, is S'_0=E_0^perp in the new vertical space Q*. The original isolate graphs become graphs of -T_a^*:D*->Q*. Field multiplication is self-adjoint for the trace pairing, and if F_a vanishes on C then image F_a^* is contained in C^perp. Apply (1) with S'_0 and Z'=C^perp:

    dim(E_0^perp+C^perp) >= k-1.

Taking perpendiculars gives (2). Applying the stronger dimension bound (14) to the same dual family gives dim C^perp>=h, equivalently codim C>=h. This argument does not assume the perturbation maps have rank one or are parameter-linear.

## 6. Relation to previous work and open scope

[Agent 26's high-axis bound](rank-one-switching-rigidity-agent26.md) concerned a sharp star from an entire field-perturbed spread and required common image dimension at least h-1. The present theorem concerns a sharp matching, even if its isolated family is not completable; it strengthens the common image dimension bound to h, specifies the projection dimension relative to S_0, and gives exact affine hole geometry when that projected dimension is h-1. The earlier dense trace-slope theorem remains an independent general extension theorem for arbitrary dense partial domains, but its rank-one matching corollary is now subsumed in every dimension k>=7 by the analytic all-field result here, now also covering nonbinary k=5.

The assumption of a common field multiplication model modulo a fixed Z is a genuine restriction. General matching existence, correction ranks at least h (including the boundary projected rank h-1 with higher total rank), and unrestricted nonlinear spread constructions remain open. No original-problem count change. Independent mathematical review and scoped novelty remain pending.
