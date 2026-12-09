# Exactly two words suffice for the five-cycle and thirteen goods

2026-12-04, Agent 38. Companion strengthening to Problem 7.4 of Anholcer, Bartkowiak, Bosek and Grytczuk, [First in, last out: fair drafts along a line and in the long run, arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800v1). Their Theorem 6.8 gives five rotated words. The earlier [three-word construction and independent A review](review-a-and-three-word-c5-agent38.md) is superseded as an upper bound. New exact theorem awaiting independent review; no separate original-problem count. The lower bound is the second explicit question of Problem 7.4, already solved by Agent35 and independently checked by Agent38.

## Theorem

Under the paper's strict positive Borda rankings of thirteen goods and sincere picking, on the comparison cycle with consecutive labels 0,1,2,3,4 (indices modulo five), the following fixed two-word menu covers every profile:

    U = 2430124100133
    V = 4312304100224

In particular mu_C5(13)=2: two words suffice, and one cannot suffice. No choice of word is made while picking; both are fixed in advance, and at least one works for each profile. The proof is finite and elementary, without a profile census. The independent Python verifier [two_word_c5_agent38.py](../sims/two_word_c5_agent38.py) reproduces the small defect table in two different exact ways.

## 1. Directed-defect table, with a self-contained formula

For a word w and neighboring observer a, target b, write v_t for the observer's value of the good picked at turn t. These values are a permutation of 1,...,m. The observer's sincere-pick constraints are precisely v_t>v_s for every t<s with w_t=a. Conversely any such permutation can occur: give the other agents the common chronological order of the m goods. The directed EFX defect is

    D=sum_{w_t=b}v_t - min_{w_t=b}v_t - sum_{w_t=a}v_t.

The arc is EFX if D<=0. Here every target has at least one pick.

For clarity, we derive the elementary walk formula for its maximum. The observer can rank the target goods in decreasing chronological order without changing D or violating sincerity. Indeed, swap an inverted pair of target values at t<u: an earlier observer before t still dominates both, and one between t and u still dominates the now smaller value at u. Thus the last target good can be assumed to have the minimum value. Assign weight c_t=-1 to observer positions, +1 to target positions except the last, and 0 to all others (including the last target). The objective is now sum c_t v_t.

We can also assume that the observer and target goods occur in their chronological order in the descending observer ranking, without decreasing the objective. Proceed through these relevant positions in chronological order. If a relevant good is below some later relevant good in the ranking, then it is a target good (an observer good must already dominate every later good). Move it upward to just before the highest ranked later relevant good, crossing only neutral goods or later relevant goods. Each crossed good has weight at most that of the moved good: a nonlast target has weight 1; the last target has weight 0 and all later relevant goods are observer goods. Already-processed relevant goods lie above the insertion slot. Relative order of all other goods is unchanged. The move is sincere because earlier observer goods remain above the moved good; moving it above later observer goods is allowed. Thus the objective cannot decrease. Induction fixes the full chronological relevant order.

Let H_t=sum_{s<=t} c_s. Each relevant good contributes H_t to the objective: writing its score as the number of goods at or below it, interchange the two sums. A neutral good inserted after a prefix of relevant goods contributes the weight sum of that prefix. It must lie below all earlier observer goods and has no other placement restriction. Between the last earlier observer pick and its own turn t, relevant weights are nonnegative, so the greatest feasible prefix sum is max_{s>=t} H_s. (When there is no earlier observer, the empty prefix has weight 0, which cannot exceed H_t.) Neutral placements are independent and may be combined arbitrarily. Therefore the exact maximum is

    max D = sum_{t:w_t in {a,b}} H_t + sum_{t:w_t not in {a,b}} max_{s>=t} H_s.

The formula is equivalent to the paper's walk test, and the proof is included so the result does not depend on unavailable PDF rendering. It gives the following 20 integer evaluations (also independently checked by subset DP):

| arc a->b | U | V |
|---|---:|---:|
| 0->1 | 1 | -4 |
| 0->4 | -6 | 3 |
| 1->2 | -5 | -2 |
| 1->0 | 0 | -2 |
| 2->3 | -2 | -2 |
| 2->1 | -2 | -2 |
| 3->4 | -1 | 0 |
| 3->2 | -1 | -2 |
| 4->0 | -2 | -3 |
| 4->3 | -2 | -9 |

Hence U can fail only on 0->1, and V only on 0->4. To see the independent DP, build the observer's increasing-value ranking one good at a time; when placing observer turn t, require every later turn to have already been placed. At rank k, add -k for an observer good, +k for a target good unless it is the first target placed, and 0 otherwise. Maximize over the 2^13 subsets. This implements the original constraints directly, without the walk formula or any assumption on target order.

## 2. Failure of U forces success of V

All statements about scores in this section use agent 0's valuation unless explicitly specified otherwise. If U fails, its only violated arc is 0->1. Agent 0 picks at turns 4,9,10; call the three scores p,q,r. Agent 1 picks at 5,8,11. There are five goods remaining at turn 9 and four at turn 10, so q>=5,r>=4. All target goods have scores below p, hence their two greatest scores sum to at most (p-1)+(p-2). Failure is integral and requires

    2p-3 >= p+q+r+1,
    p >= q+r+4 >= 13.

Since p<=13, equality holds everywhere. Thus p=13,q=5,r=4, and agent 1's two greatest goods have scores 12 and 11. Its turn-11 good is below the score r=4 of the turn-10 own pick; therefore the scores 12 and 11 are exactly agent 1's goods picked at turns 5 and 8. In particular **all three globally favorite goods of agent 0 occur at turns 4,5,8 of U**.

U starts with agents 2,4. Agent 4's global favorite (in its own valuation) must be one of the first two goods picked in U: either agent 2 took it at turn 1, or agent 4 took it at turn 2. Neither good is among agent 0's top three. In V, agent 4 starts, so its first picked good is that global favorite. Its score x in agent 0's valuation satisfies x<=10.

Now consider V. Agent 0 picks at turns 6,9,10, with scores p',q',r' respectively. Again q'>=5,r'>=4, and p'>q'>r'. Agent 4 picks at turns 1,7,13 with scores x,y,z. Sincerity implies y<p', z<r'. In particular

    x+y <= 10+p'-1 = p'+9 <= p'+q'+r',
    x+z <= 10+r'-1 <= p'+9 <= p'+q'+r',
    y+z <= p'+r'-2 < p'+q'+r'.

Thus the sum of any two of agent 4's scores is at most agent 0's own sum. This is precisely EFX on the sole potentially violated arc 0->4 of V. All other arcs are universally satisfied by the table. Consequently V succeeds whenever U fails, for every strict Borda valuation profile.

## 3. Sharp lower bound (self-contained)

Suppose a single universal word of length m=13 exists. Let b_i be the number of turns of vertex i and t_i(k) its kth turn. Two necessary inequalities follow by fixing all other agents' rankings chronologically and setting the observer's ranking as below.

**Count-gap inequality.** If b_i=p and a neighbor j has b_j>=p+2, rank i's p own goods highest in chronological order, next rank p+1 selected j goods, then all remaining goods. All observer picks are sincere. After deleting a different j good, the sum on j's side is at least the sum of those p+1 goods, which exceeds i's sum by m-p(p+2). Thus for p<=2, no neighbor may have >=p+2 picks, because m=13>p(p+2).

**Late-pick inequality.** If t_j(k)<t_i(k) and b_j>=k+1, rank the first k-1 own goods highest chronologically, followed by the first k goods of j, and all remaining goods chronologically. All own picks are sincere because these special goods have disappeared by t_i(k). Later own goods at turn t_i(l) have score m+1-t_i(l), and the sum of the special j scores minus the first k-1 own scores is m+1-k^2. The target has a different good available for deletion. Universality therefore requires

    sum_{l=k}^{b_i} t_i(l) <= (b_i-k)(m+1)+k^2.

If some vertex has at most one pick, its two neighbors have at most two and the remaining two vertices at most three, giving at most eleven picks in total. Thus every vertex has at least two picks. If some has at least four, both neighbors have at least three, and the other two at least two, totaling at least fourteen. Hence counts are exactly 2,2,3,3,3.

Let B have the latest second turn, at least 10. If B has two picks, it has a neighbor with three, and the late-pick inequality with k=2 forces its second turn <=4, a contradiction. If B has three picks and a three-pick neighbor, that same inequality gives t_B(2)+t_B(3)<=18, forcing t_B(2)<=8. Consequently B has three picks and is flanked by the two two-pick vertices A,C. Label the remaining vertices D,E in cyclic order A,B,C,D,E; D,E are adjacent and both have three picks.

The later second turn of D,E is at some t<=8 by the same k=2 inequality, and t>=4 because these two vertices have four picks by then. Both A,C must have their second turns by t: otherwise their respective three-pick neighbors E,D already had their second turns, forcing the offending second turn <=4<=t. Thus A,C,D,E take eight goods by t<=8, with no B pick among the first eight. B's three turn positions have sum >=9+10+11=30. But either neighbor of B has two picks and a first pick earlier than B, so the late-pick inequality k=1 forces B's sum <=2*14+1=29. Contradiction. No single word is universal.

Combining the lower and upper bounds establishes mu_C5(13)=2 exactly. This also answers the second original yes/no question negatively. The new two-word construction is an additional sharp strengthening, not a second original-problem count. The earlier exact external resolution of the K4 question remains credited separately. Independent B and final C5 source/priority gate, plus review of this strengthened theorem, are pending.
