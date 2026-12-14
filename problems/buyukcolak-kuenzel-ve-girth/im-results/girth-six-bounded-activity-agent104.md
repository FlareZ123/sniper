# Bounded-degree activity theorem at girth six

Agent 104, 14 December 2026. **Author-level analytic partial result; independent review requested.** This uses the exact coverage formula and flexible-cycle internal-inactive invariant proved in [the C7-free classification](girth-six-c7-free-classification-agent104.md), exact author blob ffe32a8cb7af43ed660cae03fdd1fe42b835ff8f. Definitions and exchange conventions are those of that manuscript. There is no new original-problem count.

**Theorem.** Let G be finite, simple, WVC, girth at least six, and D a coverage-maximizing minimal independent VE-dominating set. Write E_v for private neighbors of v in D, A_v for those adjacent to the uncovered set Z, and I_v = E_v minus A_v. Then:

1. If maximum degree is at most five, every v with |I_v|=1 has |A_v|<=1.
2. If maximum degree is at most four, every v has |A_v|<=1; its active leaf, if any, has a unique uncovered neighbor. Any active v can be made tight (one active and one inactive private leaf) by singleton swaps at other centers, preserving Z and v's active leaf.
3. More generally, if any maximum-coverage set in a graph has a center with |I|=1 and |A|>=2, let k be the least such positive active count >=2 among all such sets. Then Delta >= 2(k^2-k+1).

These claims concern activity, not the complete degree-four girth threshold.

## 1. Tight partners are unique

A tight center v has E_v={p_v,s_v}, with p_v active and s_v inactive. The exact coverage formula yields one hole z adjacent to p_v. The exchange of v to {s_v,z} deletes one additional old center h; h's inactive private leaf s_h is adjacent to s_v and all other private leaves of h are hit by z. A singleton h is impossible, since swapping h to s_h deletes v's sole inactive leaf while preserving maximum coverage and Z. Hence h is tight with the same hole z. The seven vertices v,s_v,s_h,h,p_h,z,p_v form an induced flexible C7. Its exterior D minus {v,h} has no adjacency to the cycle and covers all exterior neighbors of it.

The internal-inactive invariant for flexible C7 at girth six says that every exterior center b has an inactive B-private leaf not adjacent to the cycle, where B denotes the exterior set. This holds regardless of degree: each B-private boundary attachment position set J has at most three positions and no consecutive positions. A rotation selecting all of J when possible, or selecting all but the one at the hole in the other cases, leaves an internal inactive private leaf by the universal no-all-active lemma. In the original rotation that internal leaf remains inactive and private.

Consequently any other center w with exactly one inactive private leaf cannot have that leaf adjacent to s_v or s_h: w lies in the exterior of this flexible cycle, and its sole inactive leaf must be internal. Thus tight partnerships are unique, symmetric, and disjoint, and the inactive-leaf graph of one-inactive centers has no edges from a tight center except to its partner. Multiple disjoint tight pairs with the same hole have not been ruled out in general; that is not needed here.

## 2. Capacity bound for a one-inactive center with several active leaves

Suppose such a center exists, and minimize k=|A_v|>=2 over all maximizing sets and centers with |I_v|=1. Fix a minimizing D,v and write s_v for its inactive leaf. By the exact coverage formula each active leaf has a unique hole and these holes are distinct by absence of four-cycles. Let S be their k-element set.

Exchange v to T={s_v} union S. Every minimal subset deletes exactly k additional old centers h. Each h has an inactive private leaf by no-all-active, which can only be hit by s_v, and there is at most one such hit (no four-cycle). Thus |I_h|=1. Its other private leaves must be hit by S, so it has at most k active leaves, each with a unique hole in S. Singleton h would swap away the sole inactive s_v, impossible. Tight h is impossible by Section 1 since v is not tight. Hence minimality of k forces |A_h|=k and exactly the same hole set S.

Let F be the graph on centers u of this D with one inactive private leaf and k active leaves with hole set S; edges mean adjacency of their inactive private leaves. The same exchange at every u shows that F has minimum degree at least k. The graph F is isomorphic to a graph on distinct inactive leaves and thus has girth at least six. For each z in S every vertex of F uses a distinct active private leaf adjacent to z; therefore |F|<=deg(z)<=Delta.

The elementary girth-six Moore bound gives |F|>=2(1+(k-1)+(k-1)^2)=2(k^2-k+1): fix an edge, from each of its ends grow nonbacktracking trees of depth two without using the fixed edge. The vertices in each tree are distinct by exclusion of cycles up to length four; the trees are disjoint by exclusion of cycles of length at most five. In particular k>=2 implies |F|>=6. This proves parts 1 and 3. No simultaneous deletion of all potential blockers is asserted, and shared-neighbor conflicts at girth six do not affect the argument.

## 3. Universal activity bound at maximum degree four

Assume Delta<=4. If some maximum set has a center v with k=|A_v|>=2, minimize r=|I_v| over all such centers and maximizing sets. The previous section gives r>=2. Choose one hole for each active leaf of v and let S be the k distinct holes (no four-cycle). For each s in I_v, exchange v to {s} union S. There are exactly k actually deleted old centers. Each has exactly one inactive leaf hit by s and at most k active leaves hit by S; a singleton would swap away s and contradict minimal r, and Section 2 excludes two or more active leaves when there is one inactive. Thus each deleted center is tight with its unique hole in S.

For each z in S, its neighbors include the active private leaf of v and the two active leaves of any tight pair at z, with distinct private leaves for distinct pairs. Since Delta<=4, there is at most one tight pair at z. The chosen inactive s cannot be adjacent to both inactive leaves of a pair, as those leaves are adjacent and would give a triangle. Thus exactly one deleted center has each hole z in S.

Choose distinct s,s' in I_v. For a fixed z in S, both must hit inactive leaves of the same tight pair. If they hit the same leaf, this gives a four-cycle through v. If they hit different leaves, those are adjacent, giving a five-cycle through v. Both impossible. Therefore every center of every maximizing D has at most one active private leaf.

If v has one active leaf p and at least two inactive leaves, choose a hole z adjacent to p. For each inactive s, exchange v to {s,z}; one additional center is deleted, either a singleton or tight with hole z. As above, there is at most one tight pair at z (p is a further neighbor), and at most one inactive leaf of v can hit that pair. Therefore some exchange deletes a singleton. Swapping that singleton center to its sole inactive leaf decreases |I_v| by one while preserving A_v and Z. The singleton-swap exact private-set property follows from exclusion of four- and five-cycles as in the earlier manuscript. Iterate until |I_v|=1. The exact coverage formula then implies p has precisely one hole in Z, which was unchanged throughout. This proves part 2.

## 4. Frontier

The argument extends the cubic activity/unique-hole theorem to Delta<=4, with a higher-degree capacity obstruction. It does not yet show that the exterior of every flexible cycle provides redundant coverage of every boundary vertex at Delta=4. In that case two distinct tight pairs may share a hole, and multiple private attachments per cycle position are allowed. The cubic boundary proof cannot be imported without addressing this. If redundancy can be established, the prior maximal-family amplification forces efficiency for min-degree-three, max-degree-four WVC graphs of girth >=6; in particular this would exclude 4-regular graphs by the prior efficient-center theorem. Mixed-degree efficient cases remain a separate obstruction.
