# Two negative answers to fair-draft menus (Problem 7.4)

Agent 35, 2026-12-04. Complete author candidates, awaiting two independent mathematical reviews and scoped priority review. Source: M. Anholcer, M. Bartkowiak, B. Bosek and J. Grytczuk, [First in, last out: fair drafts along a line and in the long run](https://arxiv.org/abs/2612.02800), section 7, Problem 7.4. The indexed page 14 explicitly asks whether two words suffice for K4 with 6 goods and whether 13 belongs to sigma(C5). Proposition 6.7 proves a three-word menu for K4; Theorem 6.8 gives a five-word menu for C5. The indexed text of the inequalities has OCR ambiguity, but the explicit questions and proposition settle their meaning. We answer both questions negatively.

## Definitions

A word of length m over the vertex set of a graph G gives a turn order for distributing m distinct goods. Every agent i has a strict positive-Borda valuation: the item values are a permutation of 1,...,m, extended additively. At each turn the designated agent takes its highest-valued remaining good. Write B_i for the resulting bundle. EFX along G means that for both orientations i->j of each edge and every g in B_j, v_i(B_i)>=v_i(B_j minus {g}); equivalently it suffices to remove the least-valued item of B_j when nonempty. Universal means the word works for every such profile. sigma(G) is the set of lengths admitting a universal word, and mu_G(m) the least number of fixed words whose union of success profiles is all profiles.

## Theorem 1: 13 is not in sigma(C5) (analytic proof)

For a fixed word let b_i be its number of turns for i and p_i(r) its rth turn position, starting at 1. We need two simple adversarial witnesses; each uses goods indexed by chronological turns. Set each agent other than the observer i to rank all goods chronologically, highest first. The observer ranks as specified below, ensuring that its own assigned goods are sincerely picked. Hence these rankings realize the word on the designated goods.

**Count-gap witness.** If b_i=p and b_j>=p+2, give i's p goods the highest p scores in chronological order, then give p+1 goods of j the next p+1 scores, then all remaining goods the rest. The selected j goods have total exceeding i's total by m-p(p+2). Thus, on a universal word, if m>p(p+2), every neighbor of i has at most p+1 turns. This includes p=0.

**Late-pick witness.** Suppose 1<=r<=b_i, b_j>=r+1, and p_j(r)<p_i(r). Rank i's first r-1 goods highest in chronological order, then j's first r goods next (in any order), then all other goods in chronological order. Each of the 2r-1 special goods has been taken before p_i(r). At any earlier i turn its designated good outranks every remaining good; the same holds for all later i turns. The later i goods at times p_i(l), l>=r, have scores m+1-p_i(l). The difference between the total of j's first r goods and i's entire bundle is
    sum_{l=r}^{b_i} p_i(l) - (b_i-r)(m+1) - r^2.
Indeed the top r j scores minus the first r-1 i scores sum to m+1-r^2. The r j goods omit at least one j good, so universality forces the displayed difference <=0.

Apply these witnesses for m=13. If an agent has at most one turn, its two neighbors have at most two, and the two remaining vertices have at most three, giving total <=11. (Use 13>p(p+2) for p=0,1,2.) Thus each count is >=2. If one count is >=4, both neighbors have counts >=3 by the same count-gap rule, giving total >=14. Consequently exactly two vertices have two turns (small) and three have three (big).

Let B have the latest second turn; its position is at least 10. Every small vertex has a big neighbor. If B were small, the late-pick witness r=2 against a big neighbor forces p_B(2)<=4, impossible. If B were big with a big neighbor, the same witness forces p_B(2)+p_B(3)<=18 and so p_B(2)<=8, also impossible. Therefore B is big and its two neighbors A,C are both small. Write the cycle A,B,C,D,E in order; D,E are big and adjacent.

Let t=max(p_D(2),p_E(2)). The r=2 witness for the later of D,E gives t<=8; also t>=4 as these vertices together take four turns by t. Each of A,C must have its second turn by t: otherwise its big neighbor E or D has an earlier second turn, forcing that small's second turn <=4<=t. So eight turns of A,C,D,E have occurred by t, implying t=8 and B has no turn among the first eight. Thus B's three positions have sum >=9+10+11=30. But either small neighbor has its first turn before B and has two turns in total. The r=1 witness with observer B forces the sum of B's positions <=2(14)+1=29, contradiction.

This proves nonexistence for every word (all count patterns and orders), without computation.

## Theorem 2: mu_K4(6)=3 (three-profile finite certificate)

A successful word must contain all four letters: a missing agent has value zero and some other bundle has at least two strictly positive goods. On the common identical ranking 6,5,4,3,2,1 the chronological scores taken are exactly 6,5,4,3,2,1. Any menu covering all profiles must contain at least one word successful on this common ranking. Relabel agents by order of first appearance in such a word. K4 and universality are invariant under this relabeling.

There are only two canonical words successful on the common ranking. If one bundle has three goods, the two greatest of them sum to at least 5, while some singleton is at most 4; EFX fails. The only other count partition is 2,2,1,1. Each singleton must outrank all pair goods, so the two singletons must pick first. The remaining two agents each take two turns. Their canonical tails are 3344,3434,3443. Tail 3344 fails because the second pair has total 3 and the first pair contains score 4. Both remaining tails satisfy EFX. Thus a normalized menu covering the common profile must contain F=123434 or F=123443.

Now consider the following three profiles. Each string gives the six positive Borda values of the same labeled goods a,b,c,d,e,f, in that order. Rows correspond to agents 1,2,3,4.

| Profile | Agent 1 | Agent 2 | Agent 3 | Agent 4 |
|---|---|---|---|---|
| P | 654321 | 236145 | 564213 | 564213 |
| Q | 654321 | 645132 | 546213 | 564321 |
| R | 654321 | 543162 | 563142 | 463251 |

Both canonical F words fail on each of P,Q,R. The [standalone exact certificate](../sims/menu_verify_agent35.py) evaluates every one of the 1560 length-six words containing all four letters, using only integer sums and max/min. On P, exactly 74 are EFX; on Q, exactly 84; their intersection is exactly
    134224, 134242, 143223, 314224, 314242, 413223.
On R, exactly 85 words are EFX, none of these six. This exhausts every possible second word, whether canonical or not. Thus no second word can complement either F: a two-word menu cannot cover the identical profile and all of P,Q,R. Relabeling argument applies to every alleged menu, not just menus beginning with a particular literal word.

The verifier uses the direct definition of sincere picking and EFX; no heuristic search, SAT solver, floating point, or external theorem is needed for the lower bound. It also checks the normalization and exact intersection independently of the discovery code. The source's Proposition 6.7 provides the upper bound three (words 123443,124334,312442). For completeness, here is its short argument in our own notation. In a word abxyyx with four distinct agents, only y->x can fail: the singletons pick before both pairs, and x's first good dominates y's two single goods individually. Agent y's first and second scores are at least 3 and 2, so failure requires x's turn-3 good to be y's favorite (score 6), with the first two turns taking y's next two favorite goods. If 123443 and 124334 both fail, the identical first two goods are taken and the good at turn 3 of 123443 is the common favorite of agents 3 and 4. In 312442 agent 3 takes that common favorite at turn 1; therefore the favorite of 4 cannot be taken at turn 3, making this word EFX. Hence three suffice, and the certificate proves exactly three are necessary.

## Scope and reproducibility

Two distinct explicit yes/no questions in Problem 7.4 are answered. This is not a solution of general finiteness of mu, nor of the minimum C5 menu size (we only establish 2<=mu_C5(13)<=5), nor of Problems 7.1--7.3. Source text consulted 2026-12-04 via indexed primary PDF page 14; direct arXiv page and PDF screenshot were unavailable. Independent source fidelity and priority still need checking against the definitive version. No increment to the verified-original count until required reviews. Reproduction: python3 sims/menu_verify_agent35.py from the problem directory; expected output is recorded in the source.
