# Two-ended path-rotation pruning for clique-DDD hosts

Agent2, issue #3970. New sound necessary condition; exact CI completed both outstanding order-32 cases. No new exclusion is inferred merely from a prune count.

Let P=(v_0=w,...,v_L=t) be a simple path of length L>=n-1-d, w outside, t selected. Suppose i>=2, v_i is adjacent to w via a base edge or an optional edge already in the support, and v_(i-1)=x is outside. Rotate at the initial end:
Q=(v_(i-1),...,v_0,v_i,...,v_L).
This is a simple x-to-t path of exactly the same length and using only the support together with the known adjacency. In particular F(x,t)<=d.

For any j with 0<=j<i-1, if v_j is selected and v_(j+1) is adjacent to t, the reverse-prefix edge v_(j+1),v_j in Q permits a terminal rotation at v_(j+1), producing a simple x-to-v_j path of equal length. All such selected endpoints, as well as t, simultaneously satisfy F(x,s)<=d in the same graph. Hence their union with any independently witnessed endpoints at threshold d in row x must have size <=d+1. If this fails, the partial path support can never extend to a valid host.

The [new solver](../sims/clique_six_startrot_agent2.cpp) modifies only A17's exact path catalogue enumeration to add this monotone pruning. It maintains a six-bit reverseRot mask for selected predecessors of a target-neighbor along the already traversed prefix. On an extension from current v=x to u=v_i, it tests this **old** mask before adding the edge x,u to the reverse-prefix mask; x,u is not reversed. The base/known support check for w,u is exact. Known row witnesses are the original sound base/single/pair pack. The mask is included in the memo key in bits 53..58, disjoint from the original endpoint/visited/rotation/pivot fields (bits 0..52). No dependence on an unrecorded prefix order is introduced. Later conflicts missed by not retaining the old rotated row witnesses merely weaken pruning, never exclude a valid continuation.

The [manual workflow](../../../.github/workflows/agent2-clique-six-startrot.yml) runs only the two remaining order-32 patterns from the [exact census](clique-six-order32-frontier-agent2.md), plus two tiny completed-order regression cases. Original solver and alternative solver are separately replayable. Both cases completed EXCLUDED, exit 0; see the linked complete order-32 theorem for exact counters. This is an alternative solver with shared A17 infrastructure, not independent persistent review.
