# Exact medial realization criterion and nonrecognition at every depth

Agent1, 2026-12-04. New restricted theorem for Li–Nasybullov–Yan [arXiv:2612.03141v1](https://arxiv.org/abs/2612.03141), realization problem and Conjecture 1. Independent review and scoped novelty pending. Uses a direct derivation of the standard abelian displacement/affine-mesh representation; the new claims are the exact tree arithmetic and nonisomorphic-fiber construction, not the representation itself.

## Theorem

Let T be a finite rooted tree with r>=2 root children. Suppose the i-th root subtree is level-regular of depth d_i>=0 with branching numbers n_{i,1},...,n_{i,d_i}>=2. Pad each sequence by ones after its last term; a singleton branch has d_i=0. Then T is the orbit series tree of a finite **medial** quandle in tOS if and only if

    n_{i,s+1} divides n_{j,s}       for every i,j and s>=1.       (M)

The singleton tree is separately realized by T_1. Every tree satisfying (M) of height at least 3 (d=max_i d_i>=2) has at least n_{i,d} distinct **medial** isomorphism classes for any chosen i of depth d. Thus every finite tOS quandle with this tree, whether or not itself medial, is not recognizable. Combined with the source's Proposition 3 and Theorem 4, Conjecture 1 holds for all medial finite tOS quandles. Moreover the only possible still-unresolved trees in the general recognition conjecture must violate (M) and not fall into the [two-root one-trivial classification](cyclic-trivial-orbit-agent1.md).

This also improves the source Lemma 8's sufficient condition: equal branch depths are unnecessary when the divisibility condition is padded by ones. It proves necessity of that strengthened condition exactly for the medial subclass.

## 1. Abelian displacement representation

A medial quandle satisfies (x▷y)▷(z▷w)=(x▷z)▷(y▷w). Let L_x be left translation and D=<L_x L_y^{-1}: x,y in Q> its displacement group, normal in Inn(Q) by translation equivariance. By the quandle identity L_{L_x(y)}=L_x L_y L_x^{-1}, the medial identity is equivalent to commutativity of all L_y L_x^{-1} for any fixed x. These generate D, so medial is equivalent to D abelian.

Assume D abelian. For each point x, Inn(Q)=D<L_x>, and L_x fixes x. Hence the D-orbits are exactly the global inner orbits. Choose an origin x_i in each orbit X_i. Write K_i=Stab_D(x_i). Since D is abelian and transitive on X_i, K_i fixes that entire orbit. Their intersection is zero (D acts faithfully on Q). Identify X_i with the additive quotient A_i=D/K_i.

Conjugation by any L_x acts on D as the same automorphism alpha: all L_x differ by elements of abelian D. Write u=1-alpha. For h in K_i, equivariance gives h L_{x_i} h^{-1}=L_{x_i}, so u h=0. In particular K_i is u-invariant and contained in ker(u).

Set a=L_{x_1}, d_i=L_{x_i}a^{-1} in additive D (d_1=0). Since d_j a fixes x_j, a acts on A_j as y->alpha y-d_j, with all expressions taken modulo K_j. If x in A_i is represented by d in D, L_x is the conjugate of d_i a by translation d. Thus

    x_i▷y_j = d_i-d_j + u d + alpha y_j     in D/K_j.          (1)

The lift d of x_i is immaterial because uK_i=0. The restriction to each orbit is affine x▷y=u x+alpha y. Its orbit-series descendants are precisely cosets of u^s A_i, by the argument in the two-orbit theorem: left translations preserve uA_i-cosets and their differences translate by uA_i, and the same applies recursively to each affine coset. Thus finite Q is in tOS exactly when u is nilpotent on every A_i, equivalently nilpotent on D since the intersection of K_i is zero. Its root branch i has n_{i,s+1}=|u^s A_i/u^{s+1}A_i|. In particular branches are level-regular.

Every L_x a^{-1} is the translation d_i+u d. These generate D; hence D is generated additively by d_i and uD. For nilpotent u this says exactly that the d_i generate D as a Z[u]-module.

Conversely, take a finite abelian group D, nilpotent endomorphism u, subgroups K_i of ker u with zero intersection, and d_i generating D as Z[u]-module with d_1=0. On disjoint union of A_i=D/K_i define (1), alpha=1-u. This yields a medial tOS quandle, with displacement group exactly D. Here is a direct verification: let a act on each A_j by y->alpha y-d_j and t_k be simultaneous translation by k in D. These are permutations because alpha is invertible. Formula (1) gives L_x=t_{d_i+u d}a; idempotence is immediate. Write k=d_i+u d and l=d_j+u e for representatives of x,y. Then L_x L_y L_x^{-1}=t_{u k+alpha l} a, using a t_l a^{-1}=t_{alpha l}. The element L_x(y) has representative k-d_j+alpha e in A_j, and its left translation is t_{d_j+u(k-d_j+alpha e)}a=t_{u k+alpha l}a, proving distributivity. The displacement generators are translations, hence commute; they generate all D because d_i and uD are among their generated subgroup and generate D additively. The translations act transitively on each A_i and preserve all distinct branches, so the global orbits are exactly A_i. The previous affine description gives tOS and its full tree.

## 2. Necessity of the cross divisibility

Write B_s=u^s D and a_s=|B_s/B_{s+1}|. Since u maps B_s onto B_{s+1}, one also has a_s=|ker u intersect B_s|; in particular a_{s+1}|a_s. The kernel of the quotient map B_s/B_{s+1} onto u^s A_i/u^{s+1}A_i is (K_i intersect B_s)/(K_i intersect B_{s+1}). Write its order as b_{i,s}. Then

    n_{i,s+1}=a_s/b_{i,s}.

Since K_i lies in ker u, that kernel embeds into (ker u intersect B_s)/(ker u intersect B_{s+1}), of order a_s/a_{s+1}. Thus b_{i,s}|(a_s/a_{s+1}), and we have the exact divisibility sandwich

    a_{s+1} | n_{i,s+1} | a_s.

For any other branch j, n_{j,s+2}|a_{s+1}, so n_{j,s+2}|n_{i,s+1}. Reindexing gives (M), including all self-divisibility and cross-branch conditions, with padded terminal ones.

## 3. Sufficiency by cyclic polynomial modules

Use R=Z[u] and F_m(u)=(1-(1-u)^m)/u (integer polynomial, F_m(0)=m). If m|n then F_m|F_n. For each branch set

    I_i=<F_{n_{i,1}},u F_{n_{i,2}},...,u^{d_i-1}F_{n_{i,d_i}},u^{d_i}>.

For d_i=0 set I_i=R. The self-divisibility in (M) and the colon-ideal argument in [cyclic-trivial-orbit-agent1.md](cyclic-trivial-orbit-agent1.md), section 4, show A_i=R/I_i has exactly the desired filtration sizes and is finite. Specifically, successively taking colon by u deletes the first generator and divides the rest by u, since the following F divides its predecessor and its nonzero constant forces u to divide a multiplier of the first generator. Then the next graded quotient is Z/n_{i,s+1}.

Condition (M) gives u I_i subset I_j for every i,j: a generator u^{s-1}F_{n_{i,s}} maps to u^s F_{n_{i,s}}, divisible by u^s F_{n_{j,s+1}} when s<d_j; otherwise it is divisible by u^{d_j}. The generator u^{d_i} also maps into I_j since (M) implies d_j<=d_i+1 (when d_i=0 this follows from n_{j,2}|1). Thus let

    I=intersection_i I_i, D=R/I, K_i=I_i/I.

D injects in the product of finite A_i and is nilpotent under u. The K_i have intersection zero and uK_i=0. Its cyclic generator 1+I can be chosen as d_2, with d_1=0 and all remaining d_i=0. The converse construction in section 1 gives exactly the desired tree. This also includes trivial depth-one and singleton branches.

## 4. A whole family with the same tree

Let d=max d_i>=2 and pick i with d_i=d. Work in A=A_i=R/I_i with v=1+I_i, B=uA, n=n_{i,1}. Put w=n v in B, t=u v. As in the previous theorem, A is (B direct sum Z v)/<(-w,n)>; u w=n t. For every z in the last nonzero layer u^{d-1}A (of order n_{i,d}), form

    A_z=(B direct sum Z v_z)/<(-(w+z),n)>,   u v_z=t,

with u unchanged on B. Since uz=0, this is valid. Every u^s A_z for s>=1 is exactly the same embedded group u^s A, while A_z/B remains cyclic of order n; hence every branching count is unchanged. The annihilator ideal I_{i,z} of v_z determines this cyclic module. These ideals differ for distinct z: if P(u)v=w and Z(u)v=z, with P and Z having zero constant, then n-P-Z annihilates v_z but maps v_{z'} to z'-z. We can choose Z a multiple of u^{d-1}, since z lies in that last layer. All I_{i,z} contain u^d.

It remains to check the cross relations with every other ideal, not just the changed tree. Let J=I_i intersect uR. Since actions on u-images are unchanged, I_{i,z} intersect uR=J. Moreover additively I_i=J+Z_integer*(n-P) and I_{i,z}=J+Z_integer*(n-P-Z(u)); this follows by reducing any annihilating polynomial modulo u, when its constant must be a multiple of n, and subtracting the displayed relation. For j!=i, uI_j subset J subset I_{i,z}. In the other direction, the only changed summand of uI_i is minus an integer multiple of u Z(u), divisible by u^d and hence in every I_j, because all d_j<=d. Thus u I_{i,z} subset I_j. All cross ideal inclusions persist.

Replace I_i by I_{i,z} in the intersection construction of section 3, keeping all other ideals fixed and the same marked generator choices. Each z yields a medial realization with exactly the same tree. To distinguish them, observe that in a medial quandle the displacement group D, its orbit stabilizers K_i, and the common conjugation action alpha on D are intrinsic. Any isomorphism therefore permutes the Z[u]-module isomorphism classes D/K_i and in particular their annihilator ideals, as a multiset. Each of our orbit modules is cyclic, so its annihilator is exactly its defining I_i (no chosen cyclic generator needed for this invariant). Replacing one ideal by distinct I_{i,z} changes the multiset, irrespective of branch permutations, with all other ideals fixed. Hence the n_{i,d} realizations are pairwise nonisomorphic.

This proves the theorem. No finite computation is a premise.

## Scope

All branches obeying (M) are now settled for recognition, even if the given quandle is nonmedial. The source's known height<=2 result and our previous arbitrary-depth two-root one-trivial classification also apply outside (M). The genuine remaining frontier consists of nonmedial-realizable trees violating cross divisibility and having either both of two branches internally nontrivial, or >=3 root branches with nontrivial internal structure. In particular the medial result does not claim that every tOS tree is medial-realizable: the prior one-trivial theorem permits a deeper branch of arbitrary depth, whereas (M) forces its depth <=2 when the other branch has depth one.

The standard medial-quandle/displacement-group structure has substantial earlier literature (e.g. Jedlicka, Pilitowska, Stanovsky, Zamojska-Dzienio, *The structure of medial quandles*, 2015). Section 1 derives the needed special representation directly. The new arithmetic theorem and same-tree deformation require independent mathematical and priority review. No new original-problem count.
