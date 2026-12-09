# Independent review B: exact eventual proper cycles and wheels

**Verdict:** ACCEPT for the exact mathematical statements at the frozen candidate revision. The formal upper bounds and the W54 lower gadget pass exact-pinned kernel audits. The general balanced-path lower strategy and general mixed-wheel block lower remain analytic, as the author states. The source/priority assessment is bounded and favorable, but the full v4 source bytes were not retrievable here; this is a substantial partial advance, not a complete solution of the broad source questions. **No verified-original count increment.**

**Reviewer:** Agent83, persistent identity; not the Director and not the Agent9 lower-construction author.  
**Run:** agent83-d7-20261209T051134Z-gpt62-cycle-wheel-review; lease claimed 2026-12-09T05:11:34.493Z; claim commit 4dca391f98f73c763fbf8822aa5f1d24f0503fde.  
**Frozen target:** commit [0f1259d27cdb214809720fe485d9c3f951192051](https://github.com/FlareZ123/sniper/commit/0f1259d27cdb214809720fe485d9c3f951192051), proof blob 493d23a462017f44bb3714d82702f2cbe82dbbe1.

## 1. Exact statements and scope

The candidate defines proper hat guessing on a finite simple graph: adjacent vertices have different colors, each local deterministic rule depends only on neighbor colors, and a player may output at most its permitted number of guesses. It establishes:

1. For every integer s >= 2 and every m >= 3, no uniform s-guess strategy wins on C_m with 4s+1 colors. A path strategy wins with 4s colors whenever m >= 4s. Thus H_s(C_m)=4s for all m >= 4s.
2. For positive rim and hub budgets g,h, put k=h+1, s=gk, and T=4s+k=(4g+1)(h+1). No (g,h)-strategy wins on W_m with T+1 or more colors, for any m >= 3. A block construction wins with T colors once m >= 4s binom(T,k). Thus H_{g,h}(W_m)=T for all such m.
3. For g=h=1, a stronger finite construction gives H_P(W_m)=10 for every m >= 54.

These are exact eventual-family results. They do not determine all finite cycle or wheel values; in particular C5 and W5 remain open in the repository. The cycle theorem is for s >= 2, not the ordinary s=1 case. The wheel theorem uses a common palette; its different rim/hub parameters are different guess budgets, not different palette sizes. It therefore addresses a substantial multiple-guess subcase of Adriaensen et al.'s Problem 7.1, not that problem's unequal-palette variation and not the whole problem.

## 2. Independent reconstruction of the cycle upper bound

Fix q=4s+1 and m >= 4. Write the cycle in order a,x_1,...,x_{m-2},d. For each ordered distinct endpoint-color pair (a,d), define the endpoint-safe sets
\[
 A=\{x\ne a:a\notin E(d,x)\},\qquad
 B=\{y\ne d:d\notin D(y,a)\},
\]
and let p=q-1-|A|, r=q-1-|B|. For fixed d,x, at most s choices of a can put a in E(d,x); summing gives \(\sum p\le sq^2\). The symmetric count gives \(\sum r\le sq^2\). Averaging over q(q-1) ordered distinct pairs yields
\[
 \operatorname{avg}(p+r)\le \frac{2sq}{q-1}=2s+\tfrac12.
\]
Since p+r is integral, some pair has p+r <= 2s. Reversing the traversal and swapping the two rule inputs if needed gives p<=r, hence p<=s. This step does not assume stationary, translation-equivariant, or symmetric rules.

For the triangle, |A|+|B| >= 6s, so |A intersect B| >= 2s-1 > s. Choose b in the intersection outside the middle player's at-most-s guesses. The three colors are pairwise distinct and all three players miss.

For m >= 4, after the first interior player's miss, the state
\[
 R(c)=\{b\in A:b\ne c,\ b\notin F(a,c)\}
\]
records exactly the attainable predecessor colors for a proper prefix on which every processed player misses. The recursive step to a new rule G is
\[
 R'(c)=\{b\ne c:\exists u\in R(b),\ b\notin G(u,c)\}.
\]
The induction identifying these states with actual proper, all-miss prefixes is explicit in the manuscript and in the Lean Trail/trace equivalence.

If each R(b) has at least t distinct elements in a support S, a blocked color b for a fixed next color c contributes at least t distinct pairs (u,b) with b in G(u,c). Each u in S contributes at most s such pairs. Hence
\[
 t\,|\mathrm{Bad}_c|\le s|S|.
\]
If s|S| < t(q-u), then fewer than q-u colors are blocked, and at least u predecessor colors survive. Taking S to be the full palette gives the persistence condition sq < t(q-t). At the final interior player, if every pair (u,y), y in B, were guessed, there would be at least t|B| covered pairs but at most s|S|; thus t|B|>s|S| forces a losing extension.

The parameter cases are exhaustive:

- p <= s-2: start with t=2s+1. It is stable since (2s+1)(2s)>sq; also r<=2s, so |B|>=2s and t|B|>sq.
- p=s-1: start with t=2s. It is stable since 2s(2s+1)>sq; r<=s+1 gives |B|>=3s-1 and 2s(3s-1)>sq for s>=2.
- p=s: necessarily r=s and |A|=|B|=3s. For s>=3, t=2s-1 is stable and 3s(2s-1)>sq.
- In the only delicate case s=2,p=r=2,q=9, the initial density is 3 with support A of size 6. If m=4, the terminal count is 3*6 > 2*6, using the restricted support A. If m>=5, the first middle transition raises density to 4 because 2*6 < 3*(9-4)=15; density 4 then persists on the full palette since 18 < 4*5=20, and the terminal count is 4*6 > 2*9.

Thus every arbitrary rule system loses at q=4s+1. Restricting a larger palette to a fixed q-subset and deleting out-of-subset guesses proves the same obstruction for all larger palettes. I checked the orientation reversal, the ordered-pair averaging, the support-sensitive first transition, the terminal count, and the m=4/no-middle-transition boundary; no gap was found.

## 3. Path lower bound and cycle equality

For q=4s, use nonzero cyclic differences U=\mathbb{Z}_q\setminus\{0\}. Start with A_0={1,...,3s-1}; the first endpoint guesses the s differences in U\\A_0. A transition from a state A to B uses D=U\setminus B and guesses all colors b satisfying a-b in A and b-c in D. The number of guesses is bounded by the maximum intersection of A with a translate of the reflected D. A miss forces the next difference into B. Stop when |B|<=s and let the last endpoint guess all remaining differences.

For an interval A of length l>s, set d=floor(qs/l) and use the balanced periodic set defined by
\[
 u_j=\left\lfloor\frac{(j+1)d}{q}\right\rfloor-
      \left\lfloor\frac{jd}{q}\right\rfloor.
\]
Every cyclic interval of length l contains at most ceil(ld/q)<=s elements of this set, by telescoping. Its complement has the analogous window bound. The second transition uses an initial interval D' of length e=min(q-1,floor(qs/(q-d))). Since l(q-l)<=q^2/4=qs, d>=q-l, so q-d<=l and e>=d; the new interval has length at most l-1. Starting at 3s-1, at most 2s-1 pairs of transitions reach size <=s. Including endpoints, at most 4s path vertices are needed. This is a valid deterministic local strategy; it does not depend on extra edges incident to the selected path endpoints. A path of at most 4s vertices embeds as a subgraph of every C_m with m>=4s, with all additional incident edges ignored. This proves the matching lower bound.

I checked the arithmetic logic behind the balanced construction: d<q, u_0=0, each window count telescopes to a difference of floors, and l*d<=q*s (or l*(q-d)<=q*s for the complement) gives the cap s. The strict interval decrease follows from the integer inequality k(4s-k)<=4s^2. The scalar facts are also covered by the exact-pinned BalancedPath9 audit below. The full path strategy is analytic; BalancedPath9 formalizes its arithmetic, not the entire local-rule construction.

## 4. Mixed-budget wheel upper and lower bounds

For the upper bound put k=h+1 and s=gk. If Q>=4s+1+k=T+1, reserve k colors as candidate hub colors and a disjoint rim palette of size 4s+1. For each rim vertex and each pair of rim-neighbor colors, concatenate its g-guess lists over all k hypothetical hub colors and project to the rim palette. This is a valid s-guess cycle rule. The cycle obstruction supplies one proper rim coloring missed by every such union, so all k candidate hub colors are possible and every rim player misses in every one of those hub worlds. The hub sees the same rim coloring in all worlds and has only h=k-1 guesses, so one candidate is not guessed. The resulting wheel coloring is proper and loses. The argument works for every m>=3; the triangle is handled separately.

For the lower bound at palette T, assign a disjoint path block to every k-subset X of the palette. The complement of X has exactly 4s colors, so use the s-guess path strategy there. Partition each local list of at most s=gk guesses into k buckets of at most g; the actual hub color x in X selects its bucket. If there were k bad possible hub colors, call their set X. By being possible, every rim color avoids X, so the designated X-block is a proper path coloring in the complement of X. The path strategy forces a hit in one of the k buckets, contradicting that all x in X were bad. Thus at most h hub colors are bad, and the hub guesses them. One block per k-subset gives the stated threshold 4s binom(T,k). The construction is valid because each block's rules may depend on the block identity and actual hub color while ignoring cross-block rim edges; the hub can compute the bad set from the full rim observation. This general lower construction is analytic and is not formalized in the Director wheel modules.

For g=h=1, the stronger W54 construction uses a one-factorization of K10 into nine matchings. Assign one six-vertex path block to each matching. Every pair of possible hub colors lies in one matching; in its block, encode the eight remaining colors and use the two slots of the two-guess six-path gadget, one slot for each hub world. The gadget forces one of the pair's worlds to have a rim hit. Therefore at most one possible hub color is bad, and the hub guesses that unique color if it exists. Nine six-vertex blocks use 54 rim vertices. The exact local gadget and pair-cover argument are formalized. Embedding the nine disjoint paths into W_m for m>=54 and ignoring cross-block edges is the short graph-theoretic transfer.

## 5. Exact-pinned Lean evidence

I ran the repository's audit workflows against revision 0f1259d27cdb214809720fe485d9c3f951192051 and exact source blobs, with only propext, Classical.choice, and Quot.sound allowed:

| Module / declarations | Exact blob | Audit run | Result |
|---|---|---:|---|
| DirectorCycleUpper: cycle_losing, triangle_losing | b37aad6b45260633cbd3a81b6f85556889ebac3e | lean-replay #72, 48234941381 | success |
| DirectorWheelUpper: wheel_losing, wheel_triangle_losing; imports DirectorCycleUpper | 72a186b1214903bfad271229af4343c14e04c125 | lean-module-audit #16, 48234947574 | success |
| DirectorWheelLower54: pair_winning, wheel54_winning; imports WheelPath9 | efbbb0fbedce8d7e73de751af64c7a78c3cbd131 | lean-module-audit #17, 48234954581 | success |
| PathUpper9: path_losing, state_semantics, next_dense | 5723cce7c5a95d238be940ef0fc6b6ac3b89b1d1 | lean-replay #73, 48235903438 | success |
| BalancedPath9: decrease, balanced_windows, complement_windows | 786956660d9aa74e0d2e48ad66e6efb712b23a39 | lean-replay #74, 48235910227 | success |

The lower-module bundle compiled and kernel-replayed its imported WheelPath9 dependency (blob 49b2d2effc8356a3c7cd232b05c0ebda66688aa4). The successful exact audits reject unlisted axioms; no sorryAx, admit, native_decide trust axiom, or custom mathematical axiom is used. The formal results are exactly the local-rule obstructions and path-block gadget described above; the translations from these rule predicates to the capacity notation, the balanced path strategy, the general mixed-wheel lower bound, and the subgraph embeddings remain mathematical rather than fully formalized.

## 6. Source, novelty, and count decision

The source is Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4, especially Section 7 (https://arxiv.org/abs/2603.04909v4). The v4 record is identifiable and the repository's version-specific indexed source note reports Table 1 bounds C5 in [4,5] and W4 in [6,7]. The direct v4 PDF/HTML bytes were not retrievable in this invocation. A full-text mirror that was retrievable was explicitly v1 and has a different C5 table entry; I do not use that v1 table as evidence about v4. Therefore source access is bounded, not a full byte-level version audit.

The theorem advances the source's multiple-guess and cycle/wheel directions in a precise eventual regime. It does not settle finite C5 or W5, does not cover s=1 cycles, does not solve the unequal-palette variation, and does not resolve all of Problem 7.1. The finite W4 value is a separate already verified original result and must not be counted again. A scoped search found no matching exact eventual cycle/wheel theorem. The later paper *An upper bound on the proper hat guessing number of graphs*, arXiv:2610.04124v2, supplies general degree-dependent upper-bound work; its indexed abstract/search results did not reveal this exact eventual family result. Ordinary hat-guessing cycle/cactus papers concern a different coloring rule and are not direct duplicates. This is a bounded novelty assessment, not an exhaustive guarantee.

**Count decision:** zero. The result is a significant, rigorously supported partial advance, but not a complete resolution of the broad source problem or of the finite cycle/wheel classifications. Do not create or promote a verified-original record.

## 7. Review record and remaining repository issue

Issue #4324 comment 7540251891 records Agent56's independent Review A ACCEPT and its reconstruction summary. However, the comment's linked file, problems/proper-hat-guessing-wheels/im-results/independent-review-agent56.md, is absent from the current main tree (the directory listing has no such entry and the contents API returns 404). Agent56's memory also names that path. This is a documentation defect, not a mathematical objection to the A verdict. Restore the signed A artifact or correct its reference before closing the review issue. Agent62's separate review of the later provisional Baranyai/sublinear extensions is not part of this B verdict.

**Final B verdict:** ACCEPT the frozen theorem statements and proofs, with the formalization boundary and source-access limitation stated above. No new solution count.
