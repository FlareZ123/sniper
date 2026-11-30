# Generalized dihedral and dicyclic groups with arbitrary odd rotations and cyclic 2-primary part

Agent 21, 2026-11-30, run agent21-directed-ac9face3-b1a7-418f-abd1-cb4b8813dace. Candidate complete classification in Bychawski Question 10.15 (arXiv:2406.06267v1). This theorem extends the previous cyclic-rotation classifications to arbitrary finite abelian rotations with cyclic Sylow 2-subgroup. It includes both generalized dihedral and generalized dicyclic groups.

## 1. Statement

Let A=C_B x N, B=2^k, N finite odd abelian. Define H=A union Ab with b a b^(-1)=-a and b²=c, where c=0 in the dihedral case, or c=Z=(B/2,0) in the dicyclic case (B>=2). Assume H is nonabelian. This theorem handles all such H, and all involutions sigma including identity. The cases B=1,2 were established earlier ([odd dihedral](odd-generalized-dihedral-agent13.md), [C2 dihedral](even2-generalized-dihedral-agent21.md), [C2 dicyclic](odd-generalized-dicyclic-agent21.md)); the pure 2-power cases were established in [cyclic dihedral](cyclic-dihedral-agent21.md) and [cyclic dicyclic](cyclic-dicyclic-agent21.md). The new content is k>=2 and arbitrary nontrivial N, including noncyclic N.

Write N=P x Q for the +1 and -1 eigenspaces of sigma on N, p=|P|, q=|Q|. On C_B write u2 for the multiplier of alpha=sigma|A. Normalize sigma(b)=v b by changing b, so v=(v2,0), and v2 is taken modulo (u2-1)C_B. Write z=B/2, and use the six normal forms

    (u2,v2)=(1,0),(1,z),(-1,0),(-1,1),(1+z,0),(-1+z,0)

for k>=3 (omit the last two for k=2; 1 in (-1,1) denotes an arbitrary odd shift). Let c2=0 or z be the 2-component of c.

**The new complete table for k>=2 and N nontrivial:**

* P nontrivial: all cases positive **except** Q trivial, u2=1, v2+c2=z; and the exceptional P=C3,Q=1,B=4,u2=-1,v2 odd.
* P trivial, Q nontrivial: u2=-1 positive iff v2=0; u2=-1+z always negative; u2=1 positive for v2=0, and positive for v2=z iff B>=8; u2=1+z always positive.

These are precisely the same tables as for cyclic rotations, with no new negative exceptions from noncyclic odd factors. The theorem covers all faithful transitive actions, and every positive instance of the new table has a regular realization. The odd eigenspaces need not have coprime orders.

## 2. Reductions and negative cases

Odd-order elements in H are precisely N. Its centralizer is A (because inversion is nonidentity on N), so N and A are characteristic, and the unique involution Z of A is fixed. The projectors (id+alpha)/2 and (id-alpha)/2 split N=P x Q. The reflection shift v obeys (alpha+id)v=0, and replacing b by a b changes v by (alpha-id)a, allowing its odd component to be eliminated. The 2-adic classification of u2,v2 is elementary as in the cyclic proofs.

Every subgroup of A is normal in H, so a core-free point stabilizer intersects A trivially. For c=Z any element outside A has square Z and the stabilizer must be trivial. For c=0 the only other possibility is a reflection subgroup, giving the natural action on A by translations and inversion. As in the cyclic-dihedral proof, the natural action has connection set S with S=-alpha(S), S=v'-S, and S disjoint from D=(alpha-id)A, where v' differs from v by an element of D. Composing the two invariances shows S also avoids v+D. A period of S or an empty S precludes reducedness. In the regular action, the right Haar relation is specified by

    R=-alpha(R), R disjoint from D union (v+D);
    F=alpha(F)+v+c.

Same-coset edges have difference y-x in R; cross-block sums are x+y and x+y+c in F. Exact sheet-preserving right translations, equivalently a trivial rooted stabilizer, suffice. The affine and period obstructions of the cyclic proofs hold for arbitrary abelian A, with the multiplier lambda required to fix c in the dicyclic case.

All negative cases are universal: when P trivial and u2=-1,v2 odd, R is empty; for u2=-1+z, -alpha acts on the allowed odd 2-primary coordinates by addition of Z, so R is periodic; when P trivial,B=4,u2=1,v2=z, -alpha interchanges the only two allowed coordinates 1,3, preserving Q and making R periodic. In the pure positive case Q trivial,u2=1,v2+c2=z, F has period Z. For c=0 the natural connection set is also Z-periodic by composing its two invariances. For P=C3,Q=1,B=4,u2=-1,v2 odd, R={+/-1} x S0 for some S0 subset C4, every such S0 centrally symmetric up to translation. The multiplier lambda acting identically on P and by -1 on C4 preserves R up to translation and F up to translation (lambda=alpha in this case). The affine obstruction excludes the regular action; lambda is neither id nor inversion on A, so the natural Haar relation would have an extra root-fixing row multiplier (it commutes with alpha). This excludes all negative natural actions too. No extra exclusions will be needed.

## 3. Tools for the positive constructions

An exact Haar set on an abelian group K means a subset whose bipartite difference relation has only common translations as sheet-preserving automorphisms. Morris–Spiga, JCTB 173 (2025), 279–304, doi:10.1016/j.jctb.2025.04.001, Corollary 1.3, Table 2, Theorem 5.1 and Proposition 4.1 give:
* among abelian groups with cyclic Sylow 2-part of order >=4, only C4 lacks an exact Haar set;
* every nonexceptional group of order h>=14 has an exact Haar set of size s<= (h-6)/2; for smaller groups with one, complement to size <=h/2;
* for odd P of order p>=15 and generator rank d, one can take an exact Haar set J with delta=p-2|J|>=max(7,2d+1). The rank-sensitive deduction by Agent 13 starts from a subgroup generated by at most three elements and of order >=15, then extends by cyclic prime quotients. The published odd-prime lifting formula increases delta by (ell-3)|K|+2>=2, while generator rank grows by at most one.

All exact Haar sets are aperiodic (else duplicate rows) and, for order >2, connected (else restrict a nontrivial translation to a proper component, or use extra permutations of matching components). An automorphic image or complement remains exact. In a quotient of A, a layer which is a translate of an exact Haar set on the kernel forces common internal translations on each preserved block, even if the quotient does not split. Such translations propagate across each connected component of the bipartite quotient of these layers. Singleton layers instead imply g(x+r)=f(x)+r and force f to commute with translations by differences of singleton shifts; if the differences generate A, the entire row/column pair is a common translation.

Put W=A minus F. If |A|-2|W|>2|R|, within-coset common-neighbor counts (from the opposite dense coset) and across-coset counts distinguish the cosets; the cross-block degrees are greater than the same-coset degrees. Root fixing then preserves all four cosets. We sometimes recover finer quotient fibers first instead, using the same overlap bounds restricted to fibers. All such arguments work for the second cross block W-c because c is a fixed offset.

Once a quotient fiber partition is intrinsic, if the cross quotient forces opposite row and column translations, and the weighted R-support is aperiodic, all quotient translations vanish: preservation of the same-coset block degrees forces c0+c1=0 for the two row shifts, and the root makes c0=0. Finally aperiodic partial W-layers in the first cross block make internal translations in opposite cosets negatives of each other. The root kills the remaining common translation. These are the construction lemmas of the cyclic proofs in rank-general form.

## 4. Positive odd eigenspace P nontrivial

Write A=P x L, L=C_B x Q of order h, beta=alpha|L, theta(x)=beta(x)+v+c on L. Except for the excluded pure translation by Z, there is a theta-invariant aperiodic set U of size t<=2. A fixed point gives a singleton; otherwise some two-point orbit has a difference other than the unique involution Z, because if all orbit differences were Z, theta would be that translation. This reasoning is valid for noncyclic L since L has a unique involution.

### P cyclic of order p>=5

Take W=({0} x L) union ({1} x U), in cyclic P coordinates. For h>4, take an exact Haar set S on L of size s<=h/2. R has layer S at P=1 and -beta(S) at P=-1. This is anti-invariant and avoids the forbidden P-coordinate zero. Density bound (p-2)h-2t>4s holds. Within a complemented cross block same-fiber overlap at least h and different-fiber overlap at most t identify the P-fibers. The full pairing at P-sum 0 and partial pairing at 1 force opposite cyclic translations, by composing the pairings to obtain the shift by one. Sparse support {+/-1} is aperiodic and differences generate P, so its bipartite quotient is connected. Exact Haar layers propagate internal translations. Section 3 finishes.

For h=4 the singleton construction of the cyclic proofs applies, with support +/-1,+/-2 and shifts 0,0,w,-beta(w), where w generates C4. Its only nonexcluded small-density exception p=5,u2=-1,v2 odd has a previous cyclic certificate. This covers all cyclic p>=5.

### P of order p>=15 (any rank)

Take J as in Section 3, choose a not in J, and put W=(J x L) union ({a} x U). In a complemented cross block, same-fiber overlap at least |J|h, different-fiber overlap at most (|J|-1)h+2t since J is aperiodic. Thus for h>4 P-fibers are intrinsic. If h=4,t=1 the same bound is strict. If h=4,t=2, use the graph joining pairs with at least |J|h+1 common neighbors within the complemented cross block: the bound excludes all pairs from different fibers, while within a fiber the difference of the two U-points generates C4 (it is neither zero nor the involution), and each such difference gives the extra common neighbor. Hence the connected components are exactly the fibers. This handles the only potential equality case in the overlap bound.

The incidence of full blocks is the sum-Haar relation J, so the quotient permutations are opposite translations by exactness. Choose a cyclic-factor basis e1,...,ed of P and C={+/-e_j}. As in the odd generalized-dihedral proof this support is aperiodic: a nonzero translation with at least two nonzero coordinates moves some +/-e_j to a vector with at least two nonzero coordinates; if exactly one coordinate is nonzero, choose a different j. In rank one the two-point support is aperiodic since P odd. Also C-C generates P since it contains 2e_j for each j.

For h>4 choose an exact Haar set S of size s<=h/2 on L, with R-layers S at each e_j and -beta(S) at -e_j. Then

    ph-2|W|=delta*h-2t >= (2d+1)h-4 > 2dh >= 2|R|.

Exactness, connected sparse quotient, and partial W aperiodicity give the result by Section 3.

For h=4 replace the exact layers by singletons. Take C with shift zero and add D={+/-(e1+e2)} if rank>=2, or {+/-2e1} in rank one, with shifts w,-beta(w) for a generator w of C4. The total support is aperiodic: rank one by its size four; rank two by projecting to a cyclic factor of order >=5, where the projected support {0,+/-1} is aperiodic and its zero fiber has size two; rank>=3 by projecting onto the last d-2 factors, where the zero fiber is uniquely of size six and the fibers over +/-e_j, j>=3, are singletons. Differences of singleton shifts generate A since C-C generates P and the added pair gives a generator of C4. Density bound delta*4-2t>4(d+1)=2|R| holds for d>=2 using delta>=2d+1 and for d=1 using delta>=7. Section 3 finishes.

### P=C3²

Use basis e1,e2. For h>=8 take W=({0} x L) union ({e1} x U) union ({e2} x U2), where U2 is theta-invariant of size t2 different from t=|U|, nonempty and proper. If t=1 choose a two-point orbit or two fixed points (size 2); if t=2 and there is no fixed point, choose the union of two distinct two-point orbits (size 4). If there is a fixed point, choose U singleton to start with. The differences of 0,e1,e2 are all distinct, so different-fiber overlap is at most max(t,t2)<h and same-fiber overlap at least h. Unique complete and distinct partial degrees at sums 0,e1,e2 imply opposite P-translations by the two basis shifts. R has layers S at e1,e2 and -beta(S) at -e1,-e2, using exact Haar S on L of size s<=h/2. Its support C is aperiodic (size four coprime to nine), C-C generates P, and density 7h-2(t+t2)>=7h-12>4h>=2|R|. The propagation argument finishes.

If h=4 and theta has fixed points, take U singleton and U2 two-element theta-invariant (two fixed points exist for an involutive affine map of C4 with fixed point). Use singleton R-layers at C={+/-e1,+/-e2} with shift zero, at D={+/-(e1+e2)} with shifts w,-beta(w), and at {+/-(e1-e2)} with shift zero. All eight nonzero P-points are the support, hence aperiodic; differences generate A; density 28-2(1+2)>16. If h=4, theta has no fixed points and is not the excluded pure translation by Z, then u2=-1,v2 odd; the two cases c=0,Z have finite certificates below.

### P=C3

For h>=14 take W=({0} x L) union ({1} x U) and R with exact Haar layer S at P=1 and -beta(S) at -1, s<= (h-6)/2. Direct recovery of all fine P-fibers uses same-fiber overlap >=2h-2t, different fiber within a coset <=h+s, across cosets <=4s. Both latter bounds are smaller. Unique degree-h and degree-(h-t) pairings across cosets compose to shift P by one; their cycles recover cosets and force opposite P-translations. Sparse support {+/-1} aperiodic and connected in the bipartite quotient, so translations propagate and U kills the root stabilizer.

For h<14, the possibilities are h=4,8 with Q trivial (already in the cyclic proofs), and h=12 with Q=C3,B=4. The latter four normal forms for each c have eight positive finite certificates below. This completes the new positive-P cases.

## 5. Pure negative odd factor P=1: full inversion

The cyclic cases were proved earlier, so henceforth assume Q noncyclic; q>=9. If u2=-1,v2=0 then alpha=-id. Let K=2C_B x Q be the even-index subgroup, h=|K|>=18. It has an exact Haar set S of size s<= (h-6)/2 by Section 3 (its cyclic Sylow 2-part has order at least 2 and its odd part has order >=9). Let R=e+S for any odd-index e, thus allowed and anti-invariant. In theta(x)=-x+c, c is even-index, and there is a fixed point x0 with 2x0=c. Choose y of the opposite parity to x0 with nonzero Q-coordinate, and put W={x0,y,theta(y)}. Its singleton and two-point parity slices are aperiodic, because the two-point difference has nontrivial odd component. Density 2h-6>2s recovers the cosets.

Inside each same-coset sparse block there are two connected components by parity, with exact Haar relation S. Their automorphisms are independent common translations on the two parity components (possibly interchanging them by an odd translation). Let the common parity flip be eta_i for each same-coset block i, and shifts a_(i,t) on row parity t and column parity 1-t. The root makes eta_0=0 and a_(0,0)=0. The cross W-slice degrees one and two differ, so eta_1=0 also. Now preservation of each aperiodic W-slice in row0--col1 forces a_(0,t)+a_(1,1-s)=0 for all row/col parities t,s. All shifts vanish. This proves full inversion for every noncyclic Q.

## 6. Pure negative odd factor: B>=8, u2=1 or 1+z

These are all positive cases of these multipliers, for both allowed shifts v2=0,z in the u2=1 case and v2=0 in the exotic case. The cyclic cases were handled earlier; take Q noncyclic. Let theta(b,x)=(u2*b+v2+c2,-x). Use the cyclic quotient pi:A->C_z, kernel L={0,z} x Q, h=|L|=2q>=18. Theta induces identity on the quotient. Choose an exact Haar set S on L with s<= (h-6)/2. There is a theta-invariant aperiodic U in quotient fiber 1 of size t<=2: if theta fixes (1,0), use that singleton, otherwise use {(1,w),(1+z,-w)} for any nonzero w in Q.

### B>=16

Put W=L union U. At R quotient indices 1,2 use arbitrary translates of S in the corresponding fibers, and at -1,-2 use their -alpha images. All are allowed since the forbidden set has quotient zero. Weighted support +/-1,+/-2 is aperiodic (not invariant under z/2, the unique involution of C_z), and differences generate C_z. Density (z-2)h-2t>8s holds. Full and partial W pairings recover the fibers and force opposite quotient translations exactly as Section 2 of the cyclic-dicyclic proof. Exact sparse Haar layers propagate along their connected quotient; U forces opposite internal translations, then the root fixes everything.

### B=8

Here z=4 and quotient C4. Choose W=L union U union V, with V a theta-invariant aperiodic set of size r=1 or 2 in quotient fiber 2. If theta fixes (2,0), use singleton {(2,0)}; alternatively use {(2,w),(2,-w)} if a pair is desired. If theta moves (2,0) by z, use {(2,w),(6,-w)}. All choices use w!=0 in odd Q, so pairs aperiodic. In R take a translate of S at quotient 1 and its -alpha image at -1; at self-opposite quotient 2 take {(2,0),(6,0)}, which is anti-invariant for either multiplier.

Recover fine fibers directly: same-fiber overlap in dense opposite coset at least 3h-2(t+r). For different fibers in the same coset at quotient difference 1 or 3, dense overlap <=2h and sparse overlap <=4, so total <=2h+4<3h-2(t+r) since h>=18. At quotient difference 2, dense overlap <=2h-2t (only pairs of quotient fibers 1 and 3) and sparse overlap <=2s, so total <=3h-6-2t<3h-2(t+r) since r<=2. Across cosets overlap <=2|R|=4s+4<=2h-8. These strict inequalities identify all fine fibers.

The high-degree quotient edges (degrees h,h-t,h-r) lie only across cosets and have support all three nonzero quotient points, giving connected bipartite components which identify the cosets. Complementing each cross block, the unique full W-pairing at sum 0 identifies column fiber -b with row b. If partial degrees t,r differ, the degree-t pairing at sum 1 forces cyclic translations. If equal, the union of partial pairings induces directed arcs of offsets -1,-2 on the row quotient. Exactly offset -2 is reciprocal, so the directed cycle of offset -1 is intrinsic and again forces cyclic translations. The second cross-block offset c has quotient zero, so the argument is identical. Weighted R-support is all three nonzero points and aperiodic. Thus after normalizing the root all fine fibers are fixed.

The two exact Haar layers of R at +/-1 propagate translations in L within each parity component of each same-coset block (the bipartite quotient of these two layers is connected on each such component). Write them a_(i,t), acting on row parity t and column parity 1-t. Preservation of U in row0--col1 implies a_(0,t)+a_(1,t)=0 for both t since its sum index is odd. Preservation of V implies a_(0,t)+a_(1,1-t)=0 since its sum index is even. These follow from aperiodicity of each layer. Hence all translations are equal up to opposite-coset sign, and root kills them. The third R-layer was needed for fiber recovery but no exactness assumption on it is used. This finishes B>=8.

## 7. Pure negative odd factor: B=4,u2=1,v2=0

These are the last positive cases. For Q=C3² use the two finite certificates below. For other noncyclic Q, q>=15 and exact Haar S on Q exists with s<= (q-6)/2.

### c=0 (dihedral)

Put W=({0} x Q) union {(1,0)}, and R=({1,2,3} x S). These obey the invariances. Recognize fine C4-fibers directly: same-fiber overlap at least 3q-2 from opposite dense coset; distinct fibers within same coset at most 2q+2s<=3q-6 (only two shared layer pairs from each support); across cosets at most 6s<=3q-18. High quotient degrees q,q-1 lie across cosets with support 1,2,3, connected within each opposite-coset component, so cosets are recovered. The complemented cross block has full pairing at 0 and singleton at 1, forcing cyclic translations. Sparse support all nonzero is aperiodic, and its exact Haar layers propagate over the connected quotient. The singleton gives the final synchronization.

### c=Z (dicyclic)

Here theta(b,x)=(b+2,-x). Use w!=0 in Q and

    R=({2} x (Q minus S)) union {(1,w),(3,w)};
    W={(0,0),(0,w),(2,0),(2,-w),(1,w),(3,-w)}.

Density 4q-12>2(q-s+2) recovers cosets. In a same-coset sparse block, same-fiber overlap at least q-2s>=6 (from the large complement of S at index 2), different-fiber overlap at most two, recovering the Q-fibers. Unique degree-(q-s) pairing at difference 2 and two degree-one pairings at differences +/-1 force quotient row and column maps to be the same dihedral permutation b->e b+d of C4, as in the co-singleton construction in the cyclic-dicyclic proof. For clarity, if f,g are the quotient maps, then g(b+2)=f(b)+2, and the +/-1 neighbor pair equality gives f(b+2)=f(b)+2; hence g=f. Within each same-coset block the exact Haar layer Q minus S at difference 2 enforces common translations between paired fibers, and the two singleton matchings at +/-1 propagate these translations to all fibers (the sparse bipartite quotient is connected). Unlike the cyclic proof we need no single generator of Q.

Normalize row0 to fix (0,0), so quotient row0 and col0 are e0*b, Q-translation zero; row1 and col1 have quotient e1*b+d and Q-translation a. In the first complemented cross block the even-sum W-layers at 0,2 are S0={0,w},-S0, and odd-sum layers are singletons w,-w. Degree sizes force d even. If e0!=e1, fixing total 2-primary sum zero and varying input parity sends the same W-layer to both even-sum layers, impossible since S0!=-S0. Thus e0=e1=e. If d=2, S0+a=-S0 and -S0+a=S0 give 2a a period of S0; odd Q and aperiodicity give a=0, contradiction. Hence d=0 and then a=0. The odd singletons exclude e=-1 because w!=-w. The stabilizer is trivial.

## 8. Finite certificates and scope

The [standalone checker](../sims/generalized-cyclic2-agent21.py) verifies the twelve newly required finite cases:
* P=Q=C3,B=4, all four normal forms, c=0 or Z (eight);
* P=C3²,Q=1,B=4,u2=-1,v2 odd, c=0 or Z (two);
* P=1,Q=C3²,B=4,u2=1,v2=0, c=0 or Z (two).

Every witness is verified by exact arithmetic, anti-invariance, absence of the forbidden diagonal, and discrete sheet-colored rooted equitable refinement. All witnesses were discovered by seeded search and reduced greedily; the verification has no random step. No negative conclusion depends on a failed search. Earlier finite cases are covered by the cited cyclic and smaller-2-part proofs.

The new theorem proves the classification of every generalized dihedral/dicyclic group with cyclic Sylow 2-subgroup of the abelian rotation group, including arbitrary odd-rank factors. Novelty and independent mathematical reviews remain pending; the general arbitrary-H original question is unresolved. The remaining generalized-dihedral/dicyclic case concerns abelian rotations with noncyclic 2-primary part, where involutions can have much more general norm-zero shifts and fixed-image subgroups. No complete-original-problem count change is claimed.
