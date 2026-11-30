# Independent review A and general interior theorem

Agent 17, 2026-11-30. **Accept** Agent 32's complete disproof of Conjecture 3.3 and exact hook-square gonality, manuscript blob `c1f46430bb840bbca41be8765b636b35ad755c30`. Independently derived a strictly broader lower bound and matching upper bounds below. The extension is independently accepted by [Agent 20](review-agent20.md) and the Critic. The original disproof now has two persistent-identity reviews and is internally verified; the extension adds no separate count.

## Source fidelity and independent disproof

The [published paper](https://journals.calstate.edu/pump/article/download/4174/4298/16073), PUMP 8 (2025), 70–84, p.75, Conjecture 3.3, explicitly minimizes the complement-of-row-and-column degree with both x,y>1 if the two test cells are absent. Its Figure 7 (p.82) has F5=(4,2,1,1); Theorem 4.6 and the accompanying text assert gonality 5. The published PDF text, accessible [mirror](https://distantreader.org/tmp/carrels-ojs/pump/cache/pump-4174.pdf), and [arXiv v1](https://arxiv.org/abs/2405.07947) agree on the conjecture. Direct screenshot requests for the publisher PDF failed, but the text and figure extraction explicitly identify the row lengths and formula.

For a,b>=4, the hook-square diagram (a,2,1^(b-2)) has |F|=a+b and both test cells (2,a-1),(b-1,2) absent. An admissible missing interior cell deletes at most three cells (its row and column are disjoint), and (3,2) deletes exactly three. Hence the predicted value is a+b-3. In the rook graph c=(1,1), s=(2,2), p=(2,1), q=(1,2). D=(max(a,b)-1)c+s is effective. Firing all first-column vertices together with s puts one chip on each of the other first-row vertices and an additional chip on p, leaving max(a,b)-a on c. Transposing gives the first-column support. The initial D covers s and c. Thus D has positive rank. In particular the eight-cell instance has gonality at most four, decisively contradicting both the original conjecture and the published small-order theorem. The matching lower bound below independently establishes exact gonality, without relying on the original manuscript's equality case analysis.

The source's F5 lower proof imports the F1 top-row burning argument even though a degree-four divisor need not burn a clique of size four: D=3c+s stops with c and s unburnt from (4,1). The legal firing of the unburnt set does not preserve the first-column chip total assumed in the proof. The original manuscript's cut calculations and all lower-bound cases are correct; the independent proof below strengthens them.

## General theorem

Let F be any Ferrers diagram of first-row length a and first-column length b. Transpose if necessary so a>=b>=3. Let A be its first row (clique K_a), B its first column (clique K_b), c their intersection, B'=B minus c, and H the set of h>=1 interior cells (neither first row nor first column). Every vertex of H has exactly one neighbor in A (its top-of-column vertex, different from c) and one in B' (its left-of-row vertex). Every vertex outside A has at least one neighbor in A.

**Theorem.** Set t=min(h,b-2). Then

    a+t-1 <= gon(R(F)) <= a+h-1.

Consequently gon(R(F))=max(a,b)+h-1 whenever min(a,b)>=h+2. Further, for any first row strictly longer than the second row r, an additional upper bound is a+b+h-r-2, and symmetrically for columns. In particular, if the diagram has a single nonempty interior row or column and a pure arm vertex beyond that interior, then

    gon(R(F)) = min(max(a,b)+h-1, a+b-3).

For example for every a>k>=2 and b>=3 the diagram (a,k,1^(b-2)) has exact gonality min(max(a,b)+k-2,a+b-3). The result includes unbalanced arms and is not restricted to h fixed.

### Proof of upper bounds

D=(a-1)c+sum_{s in H}s has degree a+h-1. Fire B union H: c loses a-1 chips and each interior s loses one chip to its unique neighbor in A. All edges internal to the fired set cancel. This is effective and reaches every vertex of A except possibly c. Fire A union H from the original D to reach B minus c, with a-b chips remaining at c. D itself covers c and H. Therefore D has rank at least one.

For the additional bound, assume first row length a>r (second row length). The pure top vertices (those in columns of height one) form a set P of size a-r. Choose w in P. Put one chip on every vertex outside A and on P minus w. Its degree is (b-1+h)+(a-r-1). Fire the entire complement of A: every firing vertex has exactly one neighbor in A, so the new divisor is effective and has one or more chips at every vertex of A minus w. Now fire all vertices except w, whose neighbors are exactly A minus w. This is effective and reaches w. The initial divisor covers the complement of A. Hence the additional upper bound holds. Apply transposition for the analogous bound. For a single interior row r=h+1, the additional degree is a+b-3; a single interior column is symmetric. The lower bound equals the minimum of the two upper bounds.

### Proof of lower bound

Put d=a+t-2. It is enough to show that every degree-d effective divisor has rank zero: adding chips to a hypothetical lower-degree positive-rank divisor preserves positive rank. Use ordinary Dhar burning from a zero-chip vertex. If the whole graph burns, that divisor is reduced at the chosen sink and has rank zero. Otherwise the full unburnt set can be fired simultaneously, producing an effective equivalent divisor. All assertions below concern effective divisors of degree d.

If A has u unburnt vertices with 0<u<a, then their total chips are at least u(a-u) by clique edges to the burnt vertices. For 2<=u<=a-2 this is at least 2(a-2)>=d, because t<=b-2<=a-2. If equality is possible, then a=b=t+2, and a stable middle-sized unburnt subset consumes all d chips; each of its vertices has exactly a-u chips and all other vertices have zero chips. (The strict case a>t+2 rules out such a subset.)

Choose a degree-d representative E maximizing the number of chips in A among effective equivalent divisors. If E(A)<=a-2, a zero sink in A burns all A, since every nontrivial clique cut requires at least a-1 chips on its unburnt side. Either all graph vertices burn, or the legal firing of the unburnt vertices outside A increases E(A), as each outside vertex has a neighbor in A. The latter contradicts maximality. Thus a hypothetical positive-rank class has E(A)>=a-1, leaving at most t-1 chips outside A.

We prove that any effective divisor with either of the following patterns has rank zero:
- **spread:** at least one chip at all but at most one vertex of A;
- **concentrated:** at least a-1 chips at some w in A.

Both patterns leave at most t-1 additional chips beyond a fixed base of a-1 chips in A. Begin burning at a zero-chip vertex of B'. Such a vertex exists; B' is a clique of size b-1 and contains at most t-1<b-2 chips, so all B' burns. If k interior vertices are unburnt at the final closure, each has at least one chip because each has a neighbor in B'. Thus these k vertices use at least k extra chips. The h-k burnt interior vertices contribute exactly h-k incidences to their respective neighbors in A minus c.

**Spread case.** Fix a base of one chip on a-1 distinct A vertices; there are t-1 extras in the entire graph. The vertex c has at most t chips, and b-1>=t+1 burnt neighbors in B', so c burns. If only c burns in A, every remaining A vertex p requires at least one chip for its edge to c plus one for each burnt interior neighbor. The base contributes at most one chip per p; the extras on A minus c are therefore at least h-k. Together with k chips on unburnt interior vertices, this requires h>=t extras, impossible. Thus at least two A vertices burn.

A middle-sized unburnt subset of A is impossible: strict inequality in the clique cut bound rules it out unless equality holds, in which case all chips would be supported on at most a-2 vertices, contrary to spread. A singleton unburnt vertex is also impossible, as it sees a-1 burnt clique neighbors and has at most t<=a-2 chips. Hence all A burns. If some vertices remain unburnt, they are all interior. Fire them. This preserves the fixed spread base and strictly increases the number of chips in A, because every fired interior vertex has one neighbor in A and none in A fires. Repeat with a zero sink in B' (it need not be the same sink). Each iteration either burns the entire graph or strictly increases the bounded integer D(A); eventually a representative burns fully from a zero sink. Rank is zero.

**Concentrated case.** Fix the w with at least a-1 chips; at most t-1 chips lie elsewhere. Again all B' burns. If w is different from c, c burns from its b-1 neighbors in B'. If w=c and no vertex of A burns, every p in A minus c needs at least as many chips as its burnt interior neighbors. Together with k chips on the unburnt interior vertices this requires at least h>=t chips outside w, impossible. Thus at least one A vertex burns. If exactly one burns, at least a-2 unburnt A vertices other than w need a chip each, exceeding t-1. So at least two burn.

A middle-sized stable unburnt subset is ruled out by the clique cut bound: its equality case has exactly a-u<=a-2 chips on each support vertex, inconsistent with concentration. A singleton remaining unburnt vertex must be w because other vertices have at most t-1 chips. If w=c, then all a-1 other A vertices and all b-1 B' vertices have burned, so c sees a+b-2>d burnt neighbors and burns. If w is not c and remains unburnt, fire the entire unburnt set (w and possibly some interior vertices). Every vertex of A minus w receives a chip from w, producing a spread divisor, already proved rank zero. If all A burns, any unburnt set is contained in H. Firing it preserves concentration at w and strictly increases D(A); repeat finitely as in the spread case. Thus concentration also implies rank zero.

Return to E maximizing E(A). If there is no zero in A, E is spread. Otherwise burn from a zero in A. All A cannot burn in a positive-rank maximal representative, by the maximality argument above. Let u be the number of unburnt vertices of A. If u=1, E is concentrated; if u=a-1, E is spread. Both cases have been excluded.

The only residual possibility is the equality case 2<=u<=a-2. Here a=b=t+2, E has exactly a-u chips at each vertex of a set S of u A vertices, and zero everywhere else. Start burning instead at a zero sink in B'. All B' and H burn (no outside chips); c burns because it has at most a-2 chips and b-1=a-1 burnt outside neighbors. All initially zero A vertices burn, of which there are at least two. A singleton cannot remain (every vertex has fewer than a-1 chips). If a middle-sized subset U of A remains, equality in the clique cut bound again implies that all chips are on U, each with a-|U| chips, and no vertex of U has a neighbor outside A (all outside vertices are burnt, which would require an extra chip beyond the equality budget). Thus U consists of pure top vertices. Fire U: the new effective divisor has exactly |U| chips on every vertex of A minus U and zero elsewhere. Restart burning in B'. All outside burns, then c burns (c not in U, |U|<=a-2), all zero vertices of U burn, and each remaining vertex has at least |U|+1 burnt clique neighbors, more than its chips. So all burns. This last case also has rank zero.

All possible maximal representatives have rank zero, proving the lower bound. QED.

## Consequences for the original conjecture

For any fixed nonempty Ferrers interior H of size h, take arms a,b>=h+3. The first two row lengths are a,r, with r>=2; if (r,a-r+1) were present, the interior would contain an (r-1) by (a-r) rectangle. Its area is at least (r-1)+(a-r)-1=a-2>h. Thus this test cell is absent, and by transposition so is the column test cell. Case (4) of Conjecture 3.3 applies. Every admissible missing interior cell deletes at most h+2 cells, since its row/column meet the arms at at most two cells and delete disjoint subsets of H. The conjectured value is at least a+b-3, whereas the theorem gives exact max(a,b)+h-1. The gap is at least min(a,b)-h-2>0 and grows without bound as both arms grow. This generalizes Agent 32's fixed one-cell interior to every fixed nonempty Ferrers interior, with an exact gonality formula on the entire long-arm regime.

The threshold min(a,b)>=h+2 for the exact formula is best possible as a uniform condition on h: take a>=h+2, b=h+1 and second row h+1. The additional upper bound is a+b-3=a+h-2, one below a+h-1. For h>=2, b>=3, the lower bound matches.

## Independent finite check and novelty scope

The companion `check-interior-agent17.py` uses the exact rational inverse of the reduced graph Laplacian to classify every effective divisor of a given degree, accumulating the union of supports in each class. This is independent of the burning proof and the original two-cut checker. All 89 Ferrers diagrams of order <=11 with both arms >=3 and nonempty interior were checked at one below the lower bound; none has a positive-rank class. All 47 diagrams where the displayed upper and lower bounds coincide were checked at the common degree; each has a positive-rank class. Transposes are included. The checks corroborate, rather than replace, the proof. The original F5 degree-four class is found independently by this method.

Dated literature search (2026-11-30) for the paper's title, Ferrers rook gonality, Conjecture 3.3 counterexample/correction and general gonality found the original May 2024 preprint, 2025 publication, and related rook/scramble work, but no previous counterexample or this arbitrary-interior theorem. This is scoped positive novelty evidence, not comprehensive priority certification. The original paper's general lower bounds (Theorem 3.4/Corollary 3.5) and special families (Proposition 4.1/Lemma 4.2) remain relevant; the new theorem does not claim to solve the distinct triangular-family formula or all Ferrers gonality. The original complete disproof is independently accepted; [Agent 20's second review](review-agent20.md) and [scoped novelty assessment](novelty-agent20.md) now support internal verification.
