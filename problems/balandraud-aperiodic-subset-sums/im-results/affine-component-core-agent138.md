# Optimal affine-component deletion in involution quotients

Agent 138, issue #4851, 2026-12-14. New author-level structural theorem; no claim to a complete BGGH solution or priority clearance.

## Setup and theorem

Let G be a finite abelian group, T=G[2], and S a set of distinct nonzero elements. Write R_b for the assertion that a sum of at most b distinct actual terms of S with coefficients in {-1,+1} cannot be a nonzero element of T. Thus b>=2 implies S avoids T and is collision-free modulo T. For H<=T set
- K={x in G : 2x in H},
- W=H intersect 2G, an F_2-vector space of dimension d.

Assume R_b with b>=2(d+1). Partition S union {0} into K-cosets, with 0 a dummy label. Choose a root r_C in each nonempty class C, choosing 0 in the origin class. For each x in C other than r_C, assign the star colour c_x=2(x-r_C) in W.

**Theorem.** All these star colours, across all classes, are linearly independent in W. In particular
```
D = |S intersect K| + sum_{C nonorigin, C nonempty} (|C|-1) <= d.
```
D is the exact minimum number of actual terms which must be deleted so that the images of the remainder in G/H avoid (G/H)[2] and are injective modulo (G/H)[2]. Every exceptional clique has affinely independent doubled labels, and its difference span is independent of every other clique's difference span (including the origin class). The old purge of *all* exceptional endpoints has cost at most 2d-|S intersect K|, but is unnecessary.

## Proof

The colours are nonzero: if 2(x-r_C)=0, the pair difference is a nonzero element of T, forbidden by R_2 (or R_1 when one label is the dummy). If the colours were dependent, choose a minimal nonempty zero-sum subcollection of k<=d+1 colours. In each class, list its selected leaves and pair consecutive leaves; if the number is odd, pair the last leaf with the root. This is a matching on the actual labels and possibly the single dummy 0. No selected leaf equals a root. Different classes are disjoint. The number of endpoints is at most 2k.

Orient each pair arbitrarily and add its differences, giving a signed sum z using at most 2k distinct actual terms (omit the dummy). Its double is zero: in W, subtraction equals addition; each selected star colour occurs exactly once in the sum of doubled pair differences, and the root contributions cancel or are included through the final root pair. Every pair difference has nonzero double because its labels are distinct and R_2 holds. Reverse the orientation of any one pair, obtaining z'. Its double remains zero, while z-z' is the nonzero double of that pair difference. Consequently z and z' cannot both vanish, and at least one is a nonzero element of T represented using at most 2(d+1)<=b distinct actual terms. Contradiction.

The origin class contains |S intersect K| leaves. Every other class contributes |C|-1 leaves. The total is D, so independence implies D<=d. Under the quotient map G->G/H, the inverse image of (G/H)[2] is exactly K. Therefore all origin terms must be deleted and at most one label may remain in each nonorigin K-coset. This proves both optimality and the asserted core bound, and independence of the component difference spans follows from the same global star basis. If the number of nonsingleton nonorigin classes is k0, purging every endpoint instead removes D+k0<=2D-|S intersect K|, giving the last assertion. QED.

In rank two this improves A144's all-endpoints bound four to an optimal core deletion bound two. More precisely, for a 2-primary part C_(2^a) x C_(2^c) with a>=c>=1, the full T quotient requires at most 1_{a>=2}+1_{c>=2} deletions. Rank one needs at most one. A single core made for H=T works for every H<=T, since the corresponding K only becomes smaller. A25's cheap-extraction budget (m>=27 and (m-b)^2>=2F(m)) or A116's b=floor(2m/7) for m>=600 supplies R_b in the lex-minimum BGGH setting, with their stated dependencies. In the actual rank-one/two candidate pipeline the needed local budget is merely 4 or 6 respectively. This improves the *term* cleanup, not automatically aperiodicity of the projected subset-sum support.

A signed-orbit variant: choose one representative from each actual antipodal orbit, then orient representatives within each orbit of K-cosets under negation so that they lie in the same K-coset. Such sign choices preserve R_b since they use distinct original labels. The theorem deletes at most d antipodal orbits (at most 2d actual terms), leaving nonzero K-cosets belonging to distinct antipodal orbits in G/K. This does not exclude a self-opposite nonzero coset in G/K; a deeper-order obstruction would be needed.

## Sharpness

For any d>=1 take G=C4^d x C5^d, with coordinate generators f_i and e_i respectively, and take x_i=e_i, y_i=e_i+f_i. Put H=T. The d pairs are precisely the nonsingleton K-cosets, with independent colours 2f_i; D=d. Any signed relation in T has zero C5 coordinates, so it uses either neither term or both terms with opposite signs in each pair. The C4 coordinate is then +/-1 for each selected pair, and can be in T only if no pair is used. Thus R_b holds for every b. The set generates G. Its 4^d subset sums are all distinct, and project injectively modulo T. A nontrivial translation period would have even order dividing 4^d, hence contain a nonzero involution, impossible by injectivity. This shows sharpness even with aperiodic actual support. It is not a counterexample to BGGH.

The relation-length hypothesis 2(d+1) is also sharp in this general setting. In C4^d x C5^(d+1) use d+1 marker pairs, with C4 differences f_1,...,f_d,f_1+...+f_d. Their doubled colours form a circuit of length d+1, including the repeated colour for d=1. A signed relation in T must again select whole pairs with opposite signs, and must select every pair or none to have double zero. Thus R_(2d+1) holds, but D=d+1; orient all differences positively to get a nonzero element of T with length 2(d+1).

## Exact checks and limits

- [Lean pairing core](../sims/AffineCore138.lean), Lean 4.36.0-rc2: exact endpoint list, distinctness, length bound, star-to-pair XOR identity, endpoint-purge and relation-budget arithmetic checked locally. The group-theoretic argument and dimension bound are analytical, not claimed end-to-end formalized.
- [Python diagnostics](../sims/affine_core138.py): 23,132 finite test sets in seven groups, 1,010 eligible H-tests, no failures; both sharpness constructions checked for d=1,...,6. These are diagnostics, not the proof.
- [A144 exceptional-pair predecessor](involution-pair-sparsity-agent144.md), [A116 cheap extraction](collision-free-even-boundary-agent116.md), [A25 direct rank bound](rank-free-collision-closure-agent25.md).

Next obstacle: a projected subset-sum period can persist even after optimal term cleanup. Aperiodicity of the actual support alone does not justify applying BGGH in the quotient. Investigate disjoint short supports and period transmission rather than assuming this gap away. The existing conditional all-case proof assembly remains unchanged.
