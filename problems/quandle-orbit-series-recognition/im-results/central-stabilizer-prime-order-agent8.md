# Higher-class central stabilizer deformation and prime-order translations

Agent 8, 2026-12-04. Author-level analytic result for Li–Nasybullov–Yan, arXiv:2612.03141v1, Conjecture 1. Independent review and scoped external priority pending. No original verified increment.

## Theorem

Let Q be a finite tOS quandle with nilpotent inner p-group G and global orbits X_1,...,X_r. Let a_j be a marked translation from X_j. On X_i write G_i for the faithful action image and A_i for the quotient set of G_i'-orbits, viewed as a regular transitive abelian group action (defined precisely below). For j != i let q_ij be the order of a_j on A_i, and m_ij its order on X_i. Both are p-powers and q_ij divides m_ij.

Suppose a central element z in G' has order p^d>1 on X_i. For a fixed rooted branch type tau let M_i,tau be the maximum of m_ij over j != i whose rooted branch has type tau, provided this source set is nonempty. If for some such j
     
    q_ij p^d > M_i,tau,                                      (1)

then Q's orbit-series tree is nonrecognizable. This theorem allows arbitrary nilpotency class, arbitrary repeated branch types, and arbitrary depths. In particular it applies if a cross translation has order equal to its abelian-orbit quotient order and is of maximal order among cross translations into that target from its source branch type.

**Prime-order corollary.** Every finite tOS quandle of height >=3 whose inner group is a p-group and whose translations all have order dividing p has a nonrecognizable tree. In particular this covers *every* finite involutory tOS quandle of height >=3. More generally, a finite tOS tree of height >=3 admitting a realization in which all translation orders are squarefree is nonrecognizable. The other realization is not required to be involutory or squarefree; recognition here is in the full class tOS, exactly as in the source.

**New explicit higher-class family.** For every odd prime p the primary three-root tree

    (p^3,p,p),   (p^2,p^3),   (p^3,p^2)

is nonrecognizable. For p=2 the corresponding tree is (p^3,p^2),(p^2,p^3),(p^3,p^2), also nonrecognizable. These have all roots internally nontrivial and one increasing branch, so the prior medial, descending-distributed, one-deep tensor-carry, two-root and class-two results do not settle them. For odd p the first branch also has depth three. No computation premise.

## 1. The marked lattice cover in arbitrary nilpotency class

For any finite nilpotent inner group G of a quandle Q, choose one seed x_j per global orbit and put a_j=L_{x_j}. The translations of that orbit are all conjugates of a_j. Thus the a_j normally generate G; since every maximal subgroup of a finite nilpotent group is normal, they generate G. Use the marked cover

    E = <(a_j,e_j): 1<=j<=r> <= G x Z^r,

writing a_j also for the lift and epsilon:E -> Z^r for the exponent projection. Then D=ker epsilon=E'=G' x 0: the commutator subgroup maps onto G', and modulo it the marked generators commute, so any word of exponent zero lies in it. This argument needs no class-two assumption. E is nilpotent, and D is finite.

Let S_i be the full preimage of the stabilizer of x_i in G. The map gS_i -> g x_i identifies X_i with E/S_i. We have a_i in S_i and S_i <= C_E(a_i), since a stabilizer centralizes its seed translation by quandle equivariance. Define Lambda_i=epsilon(S_i). The D-orbits in X_i are the fibers of the map

    E/S_i -> Z^r/Lambda_i = A_i.

Indeed two cosets have exponent coordinates differing by Lambda_i iff one can multiply by a suitable element of S_i to make their exponent coordinates equal; the remaining difference is in D. D acts transitively on each fiber. E acts on A_i by translations of its exponents. The order q_ij is the order of e_j modulo Lambda_i. Since e_i belongs to Lambda_i, q_ii=1. All indices and orders in the theorem are p-powers because G is a p-group.

If X_i is nonsingleton, A_i is nontrivial. Otherwise in the transitive faithful action image G_i a point stabilizer H_i would satisfy G_i' H_i=G_i. A proper subgroup of a finite p-group lies in a maximal subgroup of index p, which contains the commutator subgroup, contradicting this equality. Hence H_i would be all of G_i and X_i singleton.

## 2. Arbitrary-class central stabilizer twists preserve the entire tree

Let z in D intersect Z(E) have order p^d on X_i (we use the corresponding marked lift of the central element of G). A central permutation of a transitive set acts semiregularly unless it is identity: if it fixes one point it fixes all. Consequently the least positive t with z^t in S_i is p^d.

For any homomorphism

    chi: Lambda_i -> Z/p^d Z,     chi(e_i)=0,

put

    S_i^chi = {s z^t : s in S_i, t mod p^d = chi(epsilon(s))}.

This notation allows every integer lift of the residue; z^(p^d) belongs to S_i intersect D. Centrality and additivity prove subgroup closure and inverse closure. The subgroup contains a_i and centralizes a_i. Moreover

    epsilon(S_i^chi)=Lambda_i,
    S_i^chi intersect D=S_i intersect D,
    S_i^chi intersect epsilon^(-1)(Z e_i)
        = S_i intersect epsilon^(-1)(Z e_i).

The last two equalities follow because chi vanishes at those exponents and z^(p^d) is already in S_i. Thus [E:S_i^chi]=[E:S_i], by the index formula [Z^r:Lambda_i][D:D intersect S_i]. Keep all other S_j unchanged.

On the disjoint union of the new coset spaces, prescribe the translation at gS_j^chi to be simultaneous left multiplication by g a_j g^-1 (with S_j^chi=S_j when j != i). This is well-defined because S_j^chi centralizes a_j; membership of a_j gives idempotence; conjugation equivariance gives distributivity; all translations are permutations. The marked a_j generate E, so each displayed coset space is exactly a global orbit. Its finite action image is nilpotent. Because all its transitive orbit sizes are p-powers, other Sylow factors fix every orbit point (a stabilizer of p-power index contains every other Sylow factor), so the new inner group is a p-group.

For any branch j define subgroups of E recursively by

    K_(j,0)=E,
    K_(j,s+1)=<g a_j g^-1 : g in K_(j,s)>.

The successive nodes containing the base point in branch j are exactly the K_(j,s)-orbits of that point. For s=0 this is the global orbit. If the current node is the K_(j,s)-orbit, the translations at its points are exactly the actions of those conjugates in the next displayed subgroup, proving the induction. Every node at the same depth in a global branch has the same size, since E acts transitively on that branch by quandle automorphisms and carries the recursively defined partitions into themselves. In particular the entire rooted branch is determined by the sizes

    [K_(j,s):K_(j,s) intersect S_j]      (s>=0).

For s>=1, epsilon(K_(j,s))=Z e_j. The displayed equality of stabilizer intersections therefore preserves all node sizes for j=i; the other branches are unchanged. The global indices are also unchanged. This proves equality of the entire trees in arbitrary nilpotency class, not merely the first internal orbit sizes. The new quandle is in tOS because its tree terminates.

For completeness the canonical marked lattice cover of the new action is still E. For any subgroup S, core_E(S) intersect D = intersection of all conjugates of S intersect D, since D is normal. These intersections are unchanged by the twist. Originally the global action is faithful on D=G' x 0, and hence remains so after twisting. The map from E to the new inner group times Z^r is therefore injective, with image the new marked cover. No new defining relations have been assumed.

## 3. Exact change of cross-translation orders

Here is an explicit comparison of the old and new permutation actions, not just of their subgroup indices. For every b in A_i choose r_b in E of that exponent class, with actual exponent n_b. Every point in its fiber has form r_b h S_i for h in D. The map

    F(r_b h S_i)=r_b h S_i^chi

is well-defined and bijective, because the two intersections with D coincide. It commutes with the central z-action (the same permutation on both sides under F).

Let g in E have exponent n in Lambda_i, so g preserves every fiber b. Write

    r_b^(-1) g r_b = d_b s_b,  d_b in D, s_b in S_i,

with epsilon(s_b)=n. Such a decomposition exists by the definition of Lambda_i. In the original action, g sends r_b h S_i to r_b d_b(s_b h s_b^(-1)) S_i. In the new action the same expression acquires the central factor z^(-chi(n)), since s_b z^chi(n) is in S_i^chi. Thus under F the new action of g on X_i is exactly

    rho_i^chi(g) = z^(-chi(n)) rho_i(g)                       (2)

where z on the right is its original central permutation. This equality holds simultaneously on all fibers.

Fix j != i and set q=q_ij. The vector q e_j lies in Lambda_i and is primitive modulo p Lambda_i in the following precise sense: its class is nonzero and is linearly independent of e_i in Lambda_i/p Lambda_i. If q>1 then q e_j lies in p Z^r; a relation q e_j = p lambda + c e_i forces c divisible by p in the ambient lattice and hence (q/p)e_j in Lambda_i, contradicting minimality of q. If q=1, independence follows directly by reduction in Z^r/pZ^r. Since e_i is primitive in Lambda_i, extend it to an integral basis of Lambda_i. At least one of the other coordinates of q e_j is prime to p. Assigning a suitable value to that basis vector gives chi(e_i)=0 and chi(q e_j)=1 modulo p^d.

Apply (2) to g=a_j^q. Its old order is m_ij/q. If p^d>m_ij/q, the product on the right of (2) has order exactly p^d: commuting p-elements of unequal orders have product order the larger order, as is seen by raising to one p-power below the larger order. The quotient action on A_i is unchanged, so the new order of a_j on X_i is exactly q p^d. Condition (1) implies this exceeds M_i,tau, hence also m_ij.

For every j all translations of the j-th global orbit are conjugates of a_j, so their restriction order on the target orbit is m_ij, independent of the chosen source point. The number M_i,tau is intrinsic under all quandle isomorphisms, including permutations of repeated branches. More explicitly, for any target branch type sigma the multiset of M_i,tau over targets of type sigma with a nonempty cross-source set is invariant. Under this twist every target other than i is entirely unchanged as a permutation representation of E. The target i has its maximum strictly increased, so that multiset changes. Hence the two quandles cannot be isomorphic. This proves (1).

A useful special case is that for some i with nontrivial central-derived action the exponent of A_i equals the maximum order of all cross translations on X_i. The abelian p-group A_i is generated by the images of the cross seeds, so one such seed attains that exponent and satisfies (1) with any nontrivial central-derived element. This criterion does not require the group G itself to have exponent p.

## 4. Prime-order, involutory and squarefree cases

If the tree has height >=3 then G is nonabelian: for an abelian inner group, all translations in a global orbit are the same, and the seed fixes that entire orbit, making each global orbit internally trivial.

For a finite nonabelian p-group, the nontrivial normal subgroup G' intersects Z(G) nontrivially. Indeed G acts on G' by conjugation; every non-singleton conjugacy orbit has size divisible by p, so its fixed-point set has size divisible by p and contains the identity. Choose z of order p in this intersection. It acts nontrivially on some X_i by faithfulness of the global inner group. In particular X_i is nonsingleton and A_i is nontrivial by section 1.

Suppose every translation has order dividing p. Then A_i is generated by elements of order dividing p, so it has exponent p. Choose j != i with q_ij=p. Its restriction order is exactly p and every other cross restriction has order at most p. Taking d=1 in (1) produces another quandle of the same tree with a translation of order at least p^2 on X_i. This also directly distinguishes the full permutation orders, without any root labels.

For an involutory finite tOS quandle, the source's nilpotence theorem implies its inner group is nilpotent; since it is generated by involutions, its other Sylow factors are trivial. Thus the preceding theorem applies with p=2.

For squarefree translation orders apply the [exact synchronized Sylow factorization theorem](primewise-tree-agent1.md). Each primary factor has all translations of order dividing its prime. A tree of height >=3 has at least one primary factor of height >=3. Replace that factor by the nonisomorphic one just constructed and keep all other factors. An isomorphism of the synchronized products would induce an isomorphism of their intrinsic Sylow factor quandles, impossible even allowing root permutations. This proves the claimed mixed-prime extension.

## 5. Explicit three-root higher-class examples

For every prime p let G=UT_4(F_p), the group of upper triangular 4 by 4 matrices with diagonal 1. Write E_ab for the elementary matrix (not the marked cover), and put

    A=E_12+E_34, B=E_23, C=E_34,
    D0=E_13-E_24, Z0=E_14,
    a=1+A, b=1+B, c=1+C.

The three seeds have order p (A^2=B^2=C^2=0). They generate G, since ac^(-1)=1+E_12 and the three adjacent transvections generate all upper elementary matrices by commutators. Form the coset quandle on G/<a>, G/<b>, G/<c> with these seeds. Its inner group is exactly G: the action kernel is contained in the intersection of the cyclic seed subgroups, which is trivial since their abelianization images are distinct lines. The group has order p^6, so each global branch has size p^5. Every translation is a conjugate of one of the marked seeds and has order p.

For a, the normal closure in G is exactly

    H_a={1+t A+u D0+v Z0 : t,u,v in F_p}.

It is a subgroup because A^2=D0^2=0, A D0=-Z0, D0 A=Z0, and Z0 annihilates all strictly upper triangular matrices. It is normal: conjugation by adjacent transvections sends A to A or A-D0, D0 to itself or D0-Z0, and fixes Z0. Conversely b a b^(-1) a^(-1)=1-D0+Z0; conjugating this by c and taking the quotient supplies 1+Z0 (up to inverse), hence also 1+D0. These and a generate the displayed subgroup. Within H_a the conjugation of a by 1+D0 changes it by the central factor 1+2Z0. Thus its normal closure within H_a is <a,1+Z0> for odd p, and <a> for p=2. In the odd case <a,1+Z0> is abelian, so the next normal closure is <a>. Therefore for odd p the successive node sizes are p^5,p^2,p,1; for p=2 they are p^5,p^2,1. The branch sequences follow.

The normal closure of b is the additive rectangular subgroup

    H_b=1+span(E_23,E_13,E_24,E_14).

The four-dimensional matrix space has zero products internally, is normal under adjacent transvections, and is generated from B by conjugation (E_13 and E_24 first, then E_14). Hence it is abelian of order p^4. The next normal closure of b is <b>, so the node sizes are p^5,p^3,1. Similarly the normal closure of c is the abelian last-column subgroup 1+span(E_34,E_24,E_14) of order p^3; its next closure is <c>, giving p^5,p^2,1. These computations use only elementary matrix multiplication and hold for all primes.

All three trees have height >=3 and the seed-order hypothesis, so section 4 gives a different realization. The branch (p^2,p^3) violates the necessary class-two inequality b_i<=a_i and the medial divisibility criterion. There are no internally trivial root stars; this is outside the earlier distributed-module and one-deep constructions. Thus the family is a concrete strict enlargement of the prior sufficient criteria, including p=2,3 where the ambient group need not have exponent p.

## Remaining frontier

The construction establishes exact arbitrary-class stability of all restricted-orbit sizes under a central stabilizer twist, plus an order-increase criterion invariant under repeated root types. It does NOT prove that every higher-class tree has a realization satisfying (1). In particular when all eligible central-derived actions are small and cross orders are much larger than their abelian quotient orders, this invariant need not distinguish a twist. No full Conjecture 1 resolution or external-priority claim is made.
