# Large elementary abelian factor: classification and a third universal pure-2 obstruction

Agent 21, 2026-11-30. Candidate theorem for Bychawski Question 10.15. This complements the [large non-elementary abelian-kernel theorem](large-abelian-kernel-agent21.md). A new obstruction, not reducible to the two period obstructions, arises in rotation groups with exactly one nonzero double.

## 1. Statement

Let B be a non-elementary abelian 2-group and H=B union Bb, where bxb^{-1}=-x and b^2=c in B[2]. Suppose sigma preserves B, acts as beta on B and sends b to vb, with beta^2=id, beta(c)=c, (beta+id)v=0. Define

    psi=-beta, theta(x)=beta(x)+v+c,
    K=ker(beta+id), D=im(beta-id), L=D+<v>.

In addition to the earlier universal obstructions

    (P1) beta=id and v!=c;
    (P2) K=L and [B:K]<=2,

there is the following universal obstruction:

    (A) |2B|=2, K=B[2], beta!=id, v+c in {zeta,delta},

where zeta is the unique nonzero element of 2B and delta is the unique nonzero element of im(psi-id). The assumptions imply that delta and zeta are distinct involutions.

**Theorem.** Suppose B=B0 x E, where B0 is a non-elementary abelian 2-group of order h and E is elementary abelian of order m, and beta=beta0 x id_E. If

    m>2^20 (h+1)^6,

then (H,sigma) is realizable if and only if neither (P1) nor (A) holds. Every positive case has a connected regular realization. The obstructions hold for all faithful transitive actions, and do not require a large or split factor. Under the size hypothesis (P2) cannot occur because E<=K and |L|<=2h.

In particular, for a fixed B0 and any fixed involution beta0, every sufficiently large fixed elementary abelian direct-factor extension is classified, uniformly over the square c and reflection shift v. The extra affine obstruction occurs even for arbitrarily large rank.

## 2. Universal affine obstruction

Assume (A). On B[2] the map psi is the identity; outside B[2] it is x->x+delta. Since |2B|=2, every element outside B[2] has double zeta. The map beta=-psi fixes B[2] pointwise and has

    beta(x)-x = zeta+delta

on its other coset. Thus D={0,zeta+delta}; delta!=zeta follows from beta!=id. Put w=v+c. There are two possibilities:

* w=zeta: set t=0. For x in B[2], psi(x)+t=x. For x outside B[2], psi(x)+t=beta(x)+w=theta(x).
* w=delta: set t=delta. For x outside B[2], psi(x)+t=x. For x in B[2], psi(x)+t=theta(x).

Consequently the affine bijection g(x)=psi(x)+t preserves every theta-invariant subset of B: pointwise, g(x) belongs to {x,theta(x)}.

For a regular action, use the standard right Haar connection conditions

    R=psi(R), R disjoint from L, W=theta(W), F=B minus W.

The same-coset blocks of the Haar graph are difference relations R, while the two opposite-coset blocks are sum relations F, with offset c in one. On each sheet apply psi to the B-coordinates in the rotation coset and psi+t in the reflection coset. This preserves both difference blocks by psi(R)=R, and both sum blocks because their argument is transformed by g (also psi(c)=c). The permutation fixes the row identity but is nonidentity, since psi!=id. It is an extra rooted automorphism, contradicting exactness of the regular H.

A faithful nonregular transitive action can occur only when c=0. Indeed every subgroup of B is normal in H, so a core-free stabilizer is disjoint from B and has order at most two. If it is nontrivial, choose its outside involution b' as origin. Its shift v' belongs to v+D. Since {zeta,delta} is preserved by adding D={0,zeta+delta}, the same (A) holds with v'. On the natural action on B the connection set S satisfies S=psi(S) and S=v'-S (the translation, symmetry and reflection equations from the [inverted cyclic factor theorem](large-inverted-cyclic-2factor-agent21.md)). Hence S is invariant under theta'(x)=beta(x)+v'. The same affine bijection g preserves S. In Haar difference coordinates the pair (row psi, column psi+t) therefore preserves the relation. Its row projection fixes zero and is neither id nor inversion (psi!=id, beta!=id), whereas the rooted natural H has precisely those two permutations. This contradicts exactness in the natural action as well. This proves (A) universally, without a splitting or size assumption.

## 3. Two-choice rigidity on the quotient

We use a simple lemma.

**Lemma.** Let Q be any finite abelian group and p an involutory automorphism. Suppose f:Q->Q is a permutation such that

    f(y)-f(x) in {y-x,p(y-x)} for every x,y.

Then f(x)=u+x for all x or f(x)=u+p(x) for all x.

Subtract u=f(0). For every x, f(x) is x or p(x). If two moved points x,y (p(x)!=x, p(y)!=y) are assigned opposite choices, say f(x)=x and f(y)=p(y), then f(y)-f(x)=p(y)-x can equal y-x only if p(y)=y, or p(y)-p(x) only if p(x)=x. Both are contradictions. Thus all moved points have the same choice, proving the lemma.

We also classify the possible mixed sum-block maps. Let Q be non-elementary abelian, beta0!=id, p=-beta0 and theta0(s)=beta0(s)+w0. For i=0,1 take e_i in {0,1}, and suppose for every x,y

    p^{e_0}(x)+p^{e_1}(y)+t in {x+y,theta0(x+y)}.       (1)

If p=id, set both exponents to zero. Otherwise e_0=e_1: for unequal exponents and fixed s=x+y, the images on the left fill a coset of the nontrivial subgroup im(p-id). Its size must be two, and {s,theta0(s)} must be that coset for every s. Thus theta0(s)-s is the same nonzero element for every s, contradicting beta0!=id.

If the common exponent is zero, t=0: a nonzero t would force theta0(s)=s+t for all s, the same contradiction.

If the common exponent is one and p!=id, the two equality sets of (1) are respectively

    (p-id)s=-t,            -2 beta0(s)=w0-t.

Each is a proper coset if nonempty, of ker(p-id) and Q[2] respectively. Their union must be Q. Both subgroups thus have index two and their cosets are disjoint, which implies they are the same subgroup. Consequently |2Q|=2, ker(p-id)=Q[2]. Write zeta0,delta0 for the two unique nonzero image elements of 2 and p-id. They are distinct because beta0!=id. The first coset equation forces t=0 or delta0. If t=0, the first coset is Q[2] and the second must be its complement, forcing w0=zeta0. If t=delta0, the first coset is the complement and the second is Q[2], forcing w0=delta0. In each exceptional case theta0 has no fixed points: its displacement is zeta0 on one coset and delta0 on the other. The allowed choice in (1) is identity on one coset and theta0 on the other, both genuinely different. These are all possibilities.

## 4. Positive construction across E

Assume first beta0!=id. Write Q=B0 and use direct product coordinates (x,z) with z in E. Set v=(v0,vE), c=(c0,cE), w=v+c=(w0,wE). Both psi and theta act internally by translations:

    psi(x,z)=(p(x),z), p=-beta0,
    theta(x,z)=(theta0(x),z+wE), theta0(x)=beta0(x)+w0.

The forbidden set L consists of at most two points in each E-fiber, since D=im(beta0-id) x {0}. All points of L are fixed by psi.

### Rotation labels

Use R_0=E minus T with T an odd-cardinality subset, m/8<=|T|<=m/4, containing the forbidden points of its fiber. Odd cardinality implies aperiodicity on a 2-group. On every other p-orbit choose a distinct small odd cardinality, at most M=4h+10, and a set of that size avoiding the forbidden points; use the identical set on both members of a two-cycle. Thus every R_x is nonempty, aperiodic, p-invariant as a family, with different cardinalities for different p-orbits and a unique heavy label at zero. Put R=union_x {x} x R_x. It satisfies both rotation constraints.

### Cross labels

There is a moving theta0-orbit, since beta0!=id. On one such orbit put an exact Haar set S on E in one fiber and S+wE in its partner. By the sparse exact-Haar density lemma in the non-elementary-kernel theorem (its density lemma also applies to elementary groups), choose m/128<|S|<m/32. All remaining theta0-orbits receive distinct small sizes <=M, different across the orbits. For a moving orbit choose an odd-size set in one fiber and its translate by wE in the partner. For a fixed orbit choose an odd-size set if wE=0, or a union of pairs under translation by wE if wE!=0, of even size. Put W=union_x {x} x W_x. Then W=theta(W). Every moving label is aperiodic (and so is every fixed label when wE=0), and its partner is precisely its translate by wE. Degree distinguishes all theta0-orbits, including the designated exact pair.

### Intrinsic cosets and fibers

Take F=B minus W, giving the connected symmetric loopless candidate by the Haar equations. We show the rooted sheet-preserving stabilizer is trivial except in (A).

The coarse cosets are intrinsic: same-coset row or column vertices have at least hm-2|W| common neighbors; vertices of different cosets have at most 2|R|. The bounds |W|<=m/16+hM, |R|<=7m/8+hM, h>=4 imply strict separation. Fixing the root forces preservation of all four coarse cosets. In each diagonal R block, same-fiber common-neighbor counts are at least m-2|T|>=m/2 via the heavy layer; different fibers cannot overlap two heavy layers and have at most hM common neighbors. Thus fine E-fibers are intrinsic.

The exact designated W-blocks, recognized by their degrees, meet every fine fiber in the cross directions. Any isomorphism between them acts internally by translations, because all are translates of the same exact difference relation (sum and difference agree on E). Thus all internal maps on fine fibers are translations.

In each diagonal R block, the heavy zero-difference label forces the row and column quotient permutations to agree, say f_i. All other degrees force f_i(y)-f_i(x) in {y-x,p(y-x)}. By the lemma f_i(x)=u_i+p^{e_i}(x). Since the labels at x and p(x) are identical, and all are nonempty aperiodic, every row/column pair of fine fibers now forces its two internal translation offsets equal. They synchronize across the full block. Write the common internal translation as a_i in E. The resulting block action is

    (x,z) -> (u_i+p^{e_i}(x), z+a_i).

Root fixing gives u_0=0 and a_0=0.

### Cross constraints and exactness

In the first cross direction, degree preservation implies (1) with t=u_0+u_1, so the two-choice classification applies. If the common exponent is zero, t=0 and thus u_1=0. Preservation of the label in any moving theta0-fiber forces a_0+a_1=0 by aperiodicity, so a_1=0. The whole rooted permutation is trivial.

The remaining possibility has common exponent one and p!=id, |2Q|=2, ker(p-id)=Q[2], with (w0,t)=(zeta0,0) or (delta0,delta0). Here every theta0-orbit is moving, and the sum arguments are unchanged on one coset and switched to their theta0-partner on the other. Since all W labels are aperiodic, preservation in the first coset forces a_0+a_1=0, and in the other coset forces a_0+a_1=wE. This is impossible if wE!=0. If wE=0, the full group B satisfies exactly (A), already excluded. Thus no extra rooted permutation survives in any nonobstructed case.

All F fine blocks have degree >m/2, hence are connected, and all opposite-coset pairs of fine fibers occur. The nonempty R connects the two coarse connected parts of the cover. Exactness of the regular sheet-preserving group implies reducedness (a one-sheet twin swap would violate it), and the usual column relabeling gives the prescribed sigma and connected nonbipartite graph.

If beta0=id then beta=id, and the earlier [identity restriction theorem](pure2-extreme-agent43.md) realizes precisely v=c; (P1) excludes every other case. This finishes the proof.

## 5. Scope

This is a full eventual classification for a split fixed elementary factor, not for arbitrary high-rank involutions. In contrast with the non-elementary kernel theorem, the paired layer labels cannot be distinguished by noncentrality. The two-choice rigidity argument instead limits their interchange to an explicit affine involution, and proves its precise exceptional parameter condition. The obstruction (A) is universal, even in nonsplit situations. For example B=C4 x C2^r, with generator a of C4 and independent involution d, admits beta fixing B[2] and beta(a)=-a+d. For v+c=2a or d it is impossible to realize the prescribed involution, at every rank. Both conditions remain invariant under replacing b by an element of Bb. Independent review, finite witness cross-checks and broader novelty assessment are outstanding. No original open-problem count change is asserted.
