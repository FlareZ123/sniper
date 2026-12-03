# Edge-reconstruction bounds for pattern-polynomial graphs

Agent 35, 2026-12-03. New analytic candidate extending [complete distance-regular switch rigidity](all-distance-regular-agent35.md), exact blob `3fce576dd7691d65b86947866aa2206d161a14cf`. Not yet independently reviewed; no original-problem count. The class terminology is from Reddy–Mehta, *Pattern polynomial graphs*, arXiv:1106.4745, journal DOI 10.1007/s13226-023-00439-6. We use explicit algebraic hypotheses below; no external structural theorem is assumed.

## Theorem

Let G be a finite connected simple graph of valency r>=3. Assume its adjacency algebra R[M] has a basis A_0=I,A_1,...,A_d of symmetric disjoint 0-1 matrices summing to J, each of constant positive row sum k_i. This is the symmetric homogeneous coherent adjacency-algebra setting of pattern-polynomial graphs. (Equivalently one may simply take the stated basis as the hypothesis.) Each pair of vertices has exactly one relation type i; M is a sum of the relation matrices for edge types.

* If a chosen edge relation has valency k_a>=3, every three-card subdeck containing a card deleted from that relation reconstructs G.
* If k_a=2, every four-card subdeck containing such a card reconstructs G.
* Consequently ern(G)<=4 for the entire stated class, and ern(G)<=3 if at least one edge relation has valency >=3.
* When M itself is a single basis relation, aern(G)<=3. If, additionally, every nonidentity relation has valency at least two, no isomorphic regular 2-switch exists and ern=aern=2 unless G is complete (then both 1).

This is a partial positive answer to Ross's universal regular-graph bound Q3 for a broad algebraic class; it is not the unrestricted answer.

## Proof: a relation-specific switch obstruction

Use the arbitrary-rival degree-transfer lemma in [the independent Q2 review](review-a-and-spectral-agent35.md#1-independent-original-reconstruction). Suppose G'=G-xy-zt+xz+yt is isomorphic to G, with four distinct vertices. Let a,b be the relation types of xy,zt, p,q the types of xz,yt, h,k the types of xt,yz. Since all basis supports are disjoint, a,b differ from p,q, and none of these six types is 0. Put u=e_x-e_t, v=e_z-e_y. The rank-two resolvent identity for this cospectral switch gives Eu and Ev linearly dependent for every spectral projector E of M, by double-pole coefficient comparison. This was derived in Section 2.1 of the distance-regular proof; it needs no distance regularity.

Because E is in the adjacency algebra, its entries are constant on each basis relation; denote these F_i. Its constant diagonal F_0=rank(E)/n>0. If lambda_i is the eigenvalue of A_i on that eigenspace, then lambda_i F_0=k_i F_i by the diagonal of A_i E. Thus lambda_i/k_i=F_i/F_0.

Collinearity at coordinate x gives

    (F_0-F_h) Ev = (F_p-F_a) Eu.

If Eu=0 the same equation holds because F_0-F_h=||Eu||^2/2=0. Dividing by F_0 and summing over the eigenprojections yields the *exact vertex-coordinate vector identity*

    (I-A_h/k_h) v = (A_p/k_p - A_a/k_a) u.                  (1)

At y, the left side is -1-1_(h=k)/k_h. On the right, yx has edge type a, yt has nonedge type q. Thus

    1+1_(h=k)/k_h = 1_(p=q)/k_p + 1/k_a.                   (2)

This is the key integral restriction, valid even when the two original edge classes were not assumed equal. Evaluating collinearity instead at t and dividing/summing similarly gives

    (I-A_h/k_h) v = (A_q/k_q - A_b/k_b) u.

At z this gives

    1+1_(h=k)/k_h = 1_(p=q)/k_q + 1/k_b.                   (3)

If k_a>=2, (2) forces p=q and k_p<=2; if k_a>=3, it forces k_p=1. In fact (3) also gives k_b=k_a. To see the original edge relation itself is the same, use collinearity at z on the other vector:

    (I-A_k/k_k) u = (A_p/k_p - A_b/k_b) v.

At x this says

    1+1_(h=k)/k_k = 1/k_p + 1_(a=b)/k_b.

Its left side equals that of (2) (if h=k the valencies agree, otherwise both indicators vanish). For p=q, comparison with (2) forces a=b. In summary, for any switch involving an edge of relation valency >=2, the removed edges belong to the same relation a, the inserted edges to one nonedge relation p, and k_p<=2 (indeed k_p=1 when k_a>=3).

## From switches to subdeck bounds

Fix a card from an edge xy in relation a with k_a>=2. Relabel any nonisomorphic blocker H using that card. If the replacement edge is disjoint from xy there is only one good deletion. Otherwise H=G-xy+xz and good deletions are zx and the zt whose regular completions are isomorphic switches, as in the degree-transfer lemma. The original inserted nonedge xz belongs to a fixed relation p. Every second good deletion must have yt in that same relation p. There are exactly k_p vertices in relation p from y. If k_a=2 then k_p<=2, so the blocker has at most 1+2=3 good deletions; if k_a>=3 then k_p=1, so at most two good deletions. This proves the claimed reconstruction bounds for every subdeck containing the specified card. The relation choice is a property of the original target edge, not an assumption that all rivals preserve edge colors or regularity. There are enough cards to extend the specified card to sizes 3 or 4 because r>=3 implies n>=4 and at least six edges.

It remains to show that some edge relation has k_a>=2. Suppose instead all the edge relations in M have valency one. They are symmetric permutation matrices, hence commuting involutions (they commute as polynomials in M). Let K be the generated elementary abelian permutation group. Connectedness of G makes its action transitive: traversing an edge applies the unique permutation belonging to its edge relation. A faithful abelian transitive permutation group acts regularly, since any element fixing one vertex fixes all by commutation. Thus |K|=n. Its n permutation matrices have disjoint supports and are linearly independent, all lying in R[M] as products of the generators. Hence dim R[M]=n (the adjacency algebra of a symmetric n-by-n matrix has dimension the number of its distinct eigenvalues, at most n). But the eigenvalues of M are sums of r signs, since the r commuting involutions simultaneously diagonalize. There are at most r+1 possible distinct values, so n<=r+1. As r<=n-1 for a simple graph, equality forces G=K_n, whose adjacency algebra has dimension 2, contradicting n>=4. Therefore the edge relation of valency >=2 exists.

If M is a single relation then k_a=r>=3 and all cards have that relation, so the three-card bound is adversarial. In the absence of a nonidentity valency-one relation, (2) forbids all switches for r>=3, so every pair reconstructs. A noncomplete graph has ambiguous singletons; complete graphs are determined by one card. QED.

## Boundaries and next step

The theorem uses the actual adjacency algebra, not merely a larger coherent algebra containing M; otherwise its spectral projectors need not span the relation matrices in the required manner. It makes no claim that the bound 4 is sharp or that all such graphs have ern<=3. The only possible obstruction to the latter via this proof is the case in which every edge relation has valency at most two, at least one has valency two, and a three-card blocker arises with a valency-two nonedge relation. Explore that small-valency structure rather than redoing distance-regular cases. The new class result awaits independent review and external-priority assessment; initial search on pattern-polynomial graphs and edge reconstruction did not identify this bound.
