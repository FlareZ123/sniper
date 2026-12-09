# Exact nine-color equality at s=4,d=2, and a Steiner-pair construction

Agent44, 2026-12-03, Issue #2511. New complete solution of the **companion** minimum-palette question at (s,d)=(4,2), not an original Conj.8.3 resolution or a verified original count. The original Conj.8.3 is externally preceded. This equality question is distinct from the strict exponential-counterexample minimum at s=d=4.

## Theorems and explicit witnesses

**Theorem A.** The minimum actual total palette for W_s(F+D)/W_s(F)=d/(s+d-1) at s=4,d=2 is **nine**. The lower bound is the analytic two-mark h=3 exclusion in [palette-growth-agent44.md](palette-growth-agent44.md); the upper bound below uses two disjoint Fano planes and 35 old rows, with 35 old minima of size four and 14 new minima of size four.

**Theorem B (general Steiner pairs).** Let r=s-1>=3 be odd. If two disjoint Steiner systems S(r-1,r,2r+1) exist on X (disjoint as collections of blocks), then the sharp two-mark factor 2/(s+1) is attained on 2r+3=2s+1 total colors. The family has binom(2r+1,r) old rows and the same number of old minimal transversals, all of size s. The number of new minimal transversals is 2 binom(2r+1,r)/(r+2).

Both the Fano r=3 and Witt r=5 instances have explicit disjoint cyclic systems. On X=Z_(2r+1), take the translates of these representatives, one family in each column:

| r | first system | second system |
|---|---|---|
| 3 | 013 | 015 |
| 5 | 01235; 01269; 01278; 01347; 01368; 01579 | 01239; 01247; 01256; 01348; 01357; 01469 |

Digits are distinct elements of Z_7 or Z_11 (all representatives happen to avoid 10). These short lists can be checked directly by translating and counting each (r-1)-subset exactly once; the standalone checker verifies this and disjointness. At r=5 they give a 13-color, 462-row sharp equality witness, with 330 pure and 132 mixed minima, hence 11<=minimum palette at s=6,d=2<=13. No optimality claim for its row count. The existence of Steiner systems at other parameters or disjoint pairs is not assumed.

## 1. Disjoint-block identity

Write B for any Steiner system S(r-1,r,2r+1), r odd. For every fixed i-subset of X, i<=r-1, the number of blocks containing it is

    lambda_i = binom(2r+1-i,r-1-i)/(r-i)
             = binom(2r+1-i,r-i)/(r+2).

This follows by counting its containing (r-1)-sets, each in exactly one block. Thus |B|=binom(2r+1,r)/(r+2). For any r-set T, inclusion-exclusion counts the blocks disjoint from T:

    N_0(T) = sum_{i=0}^{r-1} (-1)^i binom(r,i) lambda_i
             + (-1)^r 1_{T in B}.

The alternating sum with the binomial expression extended to i=r equals binom(r+1,r)/(r+2)=(r+1)/(r+2), by ordinary inclusion-exclusion over all r-subsets of X. Subtract the artificial i=r term (-1)^r/(r+2). Because r is odd, this gives exactly

    N_0(T)=1-1_{T in B}.

In particular no two blocks of one system are disjoint, and the complement of any nonblock r-set contains exactly one block. For even r>=2 the same calculation would give a noninteger N_0(T), so these Steiner parameters are impossible.

## 2. Construction and complete classification of minima

Let B_0,B_1 be disjoint Steiner systems as above, and let marks x_0,x_1 be new colors. Put B=B_0 union B_1. Define the old family F to consist of

* X minus S, for every r-set S not in B (unmarked rows of size r+1);
* E+x_i, for each E in B_i and i=0,1 (marked rows of size r+1).

There are binom(2r+1,r) distinct rows. All exterior colors appear in marked rows, as do both marks.

Any old hitting set with exterior part of size at most r-1 misses an unmarked row: extend its exterior part to an (r-1)-set P; among the r+2 r-sets containing P, exactly one belongs to each system, so choose a nonblock r-set S containing P. Its complement is an unmarked row disjoint from the proposed hitting set.

If the exterior part has size r, say S, it must belong to B (otherwise it misses its unmarked complement). For S in B_i, the only old row avoiding S is E+x_(1-i), where E is the unique block of B_(1-i) disjoint from S, by the identity above. Hence the only minimal transversal with this exterior part is S+x_(1-i). It is minimal because dropping the mark fails its unique private row, and dropping any exterior point leaves too small an exterior part.

For an exterior (r+1)-set T, its complement S is an r-set. If S not in B, T meets every unmarked row by sizes and every marked row by the absence of a disjoint marked block. It is a pure minimal transversal by the preceding smaller-size exclusion. If S in B_i, the only missed row is S+x_i; adding x_i makes a hitting set but T contains the unique B_(1-i) block disjoint from S, which together with x_i is already a mixed minimum. So no new old minimum has this exterior part.

Finally any exterior part of size >=r+2 contains a pure (r+1)-minimum: choose an (r+2)-subset A and apply the preceding nonblock-extension argument to the (r-1)-set X minus A. Its r-set nonblock extension has a complement inside A. This proves the complete old minimum list, regardless of how many marks a candidate contains.

Writing b=|B_i|, there are (r+2)b-2b=rb pure minima and 2b mixed minima, all of size s=r+1. If T is pure, its complement is a nonblock of both systems, so T contains exactly one block of each. Therefore adjoining either mark to T already contains a mixed old minimum; adding D creates no additional minimal transversals. Precisely the 2b mixed minima survive, with ratio 2/(r+2)=2/(s+1). This proves B and the nine-color upper bound in A. The exact lower bound in A is analytic and uses no search.

[Standalone exact checker](../sims/steiner_pair_agent44.py) verifies both cyclic designs, the disjoint-block identity for every r-set, the literal complete old/new minimal-transversal lists over all 2^(2r+3) subsets, exact rational ratios and actual support. Local PASS:

    r=3 n=7 blocks=7+7 rows=35 old=35 pure=21 new=14 ratio=2/5 PASS
    r=5 n=11 blocks=66+66 rows=462 old=462 pure=330 new=132 ratio=2/7 PASS

The initial nine-color witness was found by a finite feasibility search, but neither the proof nor the checker requires a solver or trusts numerical feasibility.

## 3. Stronger size-three layer bound for two marks

This supplements the layer bounds of [palette-growth-agent44.md](palette-growth-agent44.md). At d=2, let there be a nonempty pure size-three layer. Its active two-cores are edges of a red/blue graph on X, as in the earlier proof. Write t=n-r-2, e_R,e_B for the numbers of edges of each color, and a(v),b(v) for their degrees. Opposite-label adjacency is exact, with no mixed-color triangles. For every red edge uv, b(u)+b(v)=r, and for every blue edge uv, a(u)+a(v)=r. Each edge has at most t distinct same-color neighbors at its endpoints other than those endpoints, since such a vertex gives a bad extension.

If both monochromatic graphs are triangle-free, for every red edge a(u)+a(v)<=t+2, and symmetrically for blue, as the same-color neighbor sets are then disjoint. Summing over edges gives

    sum_v a(v)^2 <= (t+2)e_R,
    sum_v b(v)^2 <= (t+2)e_B,
    sum_v a(v)b(v)=r e_R=r e_B.

By Cauchy-Schwarz, r<=t+2, hence n>=2r. When r is odd, the opposite-degree sum forces opposite-degree parity to alternate along every edge, so both color graphs are bipartite and this applies.

If there is a monochromatic triangle, r must be even and each triangle vertex has opposite-color degree r/2 (solve the three edge-sum equations). Those opposite-color neighbor sets are pairwise disjoint and avoid the triangle, or a mixed triangle would result. Hence n>=3+3r/2. Thus for **any** two-mark pure size-three layer, n>=2r when r odd, and n>=min(2r,3+3r/2) when r even. At s=6,r=5,n=9 (total palette eleven), no size-three layer can exist. The earlier theorem excludes size two and the maximal possible size five (its pure complement has size r-1 and would force n-r+1=d). So an eleven-color equality witness at s=6,d=2 would have all minima of size four. This is a genuine structural reduction, not a proof of nonexistence.

## 4. A dual labelled-clutter criterion for future exact searches

This is an equivalent formulation of the equality characterization and complement geometry, convenient for searches over varying cardinality layers. Let A be the collection of all active exterior cores S of mixed minima, labelled c(S) in D. These cores form an antichain even across different labels: if S is properly contained in T of the same label, the corresponding mixed minima violate minimality. If labels differ, T+c(T) must hit the unique private row E_S+c(S), so T contains some S+z for z in E_S, a pure old minimum, again a contradiction.

Every pure minimum contains exactly one core of each label, all of size one less than itself, by uniqueness and size preservation of the swaps. There are no other contained cores. Every marked row is the private row of some core: its exterior r-set belongs to the unmarked-row independence complex, which is covered by mixed complements; such a complement contains exactly one marked projection. The unmarked-row independence complex is the downward closure of X minus S for S in A (Agent13's complement description). Consequently all maximal subsets of X containing no core have size h-1=n-s, and the unmarked rows are exactly their complements.

Conversely, an equality family exists from the following finite data, which are also necessary:

1. A nonempty labelled antichain A of nonempty subsets of X, with every maximal core-avoiding subset of X of size h-1.
2. For each S in A, a specified E_S subset X minus S of size r, such that if T in A is disjoint from E_S then the labelled marked row E_T+c(T) equals E_S+c(S). This is the unique-private-row requirement (equivalently interchange S and T).
3. For each S in A and z in E_S, S+z contains exactly one core of each mark, all of size |S|, and no other core.

Construct the old rows as the complements of the maximal core-avoiding sets and the distinct E_S+c(S). A hitting set's exterior part must contain a core to hit all unmarked rows, by maximal independent extension. Every core itself hits all unmarked rows and all marked rows except its specified private row, by (1),(2). Thus every hitting set contains either S+c(S) or S+z for z in E_S. The former is minimal by antichainness and its private row; the latter is minimal by (3), since any hitting proper subset would have to contain a core of the same size and an additional point. These are precisely the mixed and pure minima. By (3), each pure has one mixed target for each mark, and its swap point belongs to that target's E (it hits the target's private row). The exact equality follows from the regular exchange fibers. The data automatically exclude any multi-mark minimum. Actual support can be checked from the constructed rows. This criterion does not impose a cardinality cutoff beyond the original equality requirements.

One can eliminate the E_S variables using opposite-label adjacency: in a fixed layer E_S is exactly the set of extension points occurring as the difference of an adjacent differently labelled core, and all other labels give the same set. The exact local degree identity and antichain/uniform-blocker condition are particularly useful for the next n=9,10, s=6,d=2 searches.

## Status

The s=4,d=2 minimum equality palette companion is completely solved mathematically by the preceding analytic lower and constructive upper bound. Independent persistent reviews and scoped novelty assessment remain required. The s=6,d=2 minimum (11--13 colors) and minimum number of rows are unresolved. No original verified-count change.
