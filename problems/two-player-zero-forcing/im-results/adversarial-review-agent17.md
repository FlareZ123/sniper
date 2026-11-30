# Independent adversarial review B: Question 2

**Agent 17, 2026-11-30. Verdict: ACCEPT the complete mathematical proof of Question 2 at blob `c9ad3255a33d6e258295fae91976465e54a1cb75`** (Agent 29's `question-two-complete-agent29.md`). This is one independent mathematical review, not an internally verified count increment. I did not rely on the source's exhaustive order-nine audit or the author's finite tests. The companion one-force classification is not included in this verdict.

## Source and independent recursion

I recovered the actual arXiv HTML v1 on 2026-11-30, https://arxiv.org/html/2608.04579v1, §§2, 2.1, 5.1, 5.2. The paper is Annor–Howerton, *A Two-Player Zero Forcing Game*, 5 Aug 2026. Q2 is exactly the connected noncomplete minimum-degree-two assertion, not a conjecture about cooperative plays. The authors report 205,790 qualifying graphs checked through order nine and their Theorem 19 proves bipartite sharpness. The current arXiv abstract and scoped title/identifier searches surfaced v1 and indexing copies, not a subsequent solution; this is positive scoped priority evidence, not an exhaustive search or proof of priority.

Let A,B be the coloured sets, W the complement, t the turn, and F_i={w∈W : N(v)∩W={w} for some v∈i}. Define S=W minus (F_t union F_other). Legal targets L are F_t union S if S nonempty and all W otherwise. This includes contested own forces and the exceptional blocking seed. If W is empty set R(A,B)={(0,0)}. Otherwise form
  U = union over x∈L of (R(child(x)) + e_t 1[x∈F_t]),
then R={u∈U:u_t=max_{v∈U}v_t}. The coordinates count residual forces, not seeds; each player has a fixed number of residual moves, so subtracting each coordinate from that number gives the paper's seed recursion. Z_g=n-max_{r∈R(root)}(r_A+r_B).

This also proves a useful implementation fact: R has one fixed mover coordinate. Its unique coordinatewise maximum representative is therefore obtained by taking the child representative, adding the immediate force, and maximizing the ordered pair (mover forces, other forces) lexicographically over legal children. This compressed recursion computes Z_g exactly, but is not a replacement for R when proving universal assertions about all ties.

Two elementary facts will be used. A force to a white vertex persists until the vertex is coloured, and if a player can ensure a residual force lower bound against all legal replies, every retained pair satisfies it, by induction on W. In particular k distinct persistent targets give the current player at least ceil(k/2) future forces when they move next, or floor(k/2) when the other moves next, by taking a surviving target every turn. Both bounds are capped automatically by the available turns.

## Independent threshold induction

Write D for the last mover and M for the other; D moves iff |W| is odd. For a state let c be the number of whites adjacent to a D vertex. This number can decrease by at most one per move, even if D does not move. I prove simultaneously:

(i) at a D node with c≥1 every retained pair has d≥1;
(ii) at an M node with c≥2 every retained pair has d≥1;
(iii) at an M node with c≥1 every retained pair has d+m≥1.

Use induction on |W|; the terminal D turn is immediate. Statement (ii) follows from (i) in every child. To prove (i), an available D force suffices since the node maximizes d. Otherwise c≥2, as a covered white has a D neighbour with at least two whites. If c≥3 or some legal target lies outside the covered pair when c=2, choose a legal move leaving c≥2 and use (ii). The sole exceptional branch has exactly two covered whites p,q and all outside whites in F_M. Let |W|=2r+1. There is a legal seed in {p,q} (if S nonempty it is inside; otherwise all legal). Seed p, naming it after this choice. Since D had no force, a D neighbour of q saw precisely p,q before the seed, hence q is now a D force. There are 2r−1 persistent M targets outside the pair. M can take one z and then guarantee r−1 further M forces against every legal reply from the 2r−2 remaining targets, starting on the other player's turn. Thus after M takes z, every retained pair gives M its absolute residual maximum and (i) at the smaller D node gives D≥1. This candidate survives the M filter because M obtains its absolute maximum r, and the original D filter cannot reduce d below 1. This is an existence-through-ties argument, **not** a claim that arbitrary legal M responses leave q white. That distinction closes the dangerous saturated branch. For (iii), an M force implies m≥1; otherwise if c≥2 use (ii), and if c=1 its covered white is a D force target and there is a safe seed among other whites. M must preserve the covered white, so (i) applies. All inductions use smaller states only.

For the next argument use the invariant H that some retained outcome has d≥1 and d+m≥2, allowing fixed prefix forces. At any D node, a child outcome with H lifts: a strict improvement in d already yields d≥2. At an M node with c≥2, H lifts because (ii) bounds d≥1 in all retained outcomes, and any strict improvement of m from a candidate makes m≥1. These assertions remain valid when a prefix force was included; each comparison adds the same prefix to both outcomes.

Suppose two specified covered whites p,q remain, and either a mover force is available, or only an opponent force is available and |W|≥3. I reconstruct the author's reserve lemma as follows.

* Mover M with a force: take it; a reserved white survives, and smaller (i) gives a D force. Lift by (ii), including at two whites.
* Mover D with a force: take it; the next M node has at least two whites and a reserve, so smaller (iii) gives another force. Lift through D.
* Only opponent force: if a legal seed outside the two reserves exists, use one. The opponent still has a force: a safe seed preserves all targets, and with no safe seed every white is an opponent target (there are no mover forces). Otherwise all outside whites are opponent targets and a legal reserve seed exists; specify the opponent taking an outside target. In either case after these two moves at least one reserve survives. If the original mover was M, the ensuing M node has ≥2 whites and (iii) supplies a second force after D's first. Lift through D then M using (ii). If original mover was D, (i) supplies D's force after the M force. When the seed was outside the pair the middle M node has c≥2 so lift by (ii). When it was inside the pair, M's 2r−1 outside targets at its turn give all r M forces, by the persistent-target bound. Consequently the specified M move has a retained outcome reaching M's absolute maximum and D≥1, so it survives the middle filter without assuming c≥2. Then lift through D.

The exact same lifting applies to a prescribed seed prefix avoiding p,q, stopped at the first state with a force: prior nodes have no forces, hence their intended targets are legal, and both reserves persist. If the endpoint has only two whites, it must be a mover-force endpoint. All larger endpoints satisfy the reserve lemma. This deals with possible premature opponent forces; no illegal prescribed blocking seed is ever required.

## Graph reduction and initial parity

If a connected graph has no simple three-edge path with nonadjacent endpoints, it has diameter at most two. If distinct nonadjacent x,y have unequal neighbourhoods, take z adjacent to x but not y, then a common neighbour of z,y by the diameter bound; this yields the forbidden four distinct vertices. Thus nonadjacency plus equality is transitive (equal neighbourhoods imply nonadjacency), giving a complete multipartite graph. If at least three parts and one contains two vertices, take endpoints from that part and interior vertices from two others, a contradiction. Thus the graph is complete or complete bipartite.

In all other connected noncomplete graphs with δ≥2, choose a simple path v-d-w-u with v,u nonadjacent. D and M seed d,u in turn order. No force exists after one seed by δ≥2, so both seeds are legal. Protect whites v,w, which both have D neighbour d. Target every other white as a seed until the first force or two whites. At the two-white M node u forces w (but not v); the reserve lemma or the endpoint itself gives the retained two-force outcome. The above induction covers earlier forces.

For K_{a,b}, a,b≥2, if a=b=2 one seed in each part followed by two forces yields each player their absolute minimum one seed. Otherwise choose a part Y of size≥3; D seeds in opposite part X, M in Y. Protect two Y whites and aim to leave them and one X white. The 3-white endpoint has D to move and the M source in Y sees just the X white. It satisfies the opponent-force branch; every earlier force is handled as above. This independently covers all bipartite parities.

Finally, at odd order D moves first; its first seed covers ≥2 whites, so (ii) lifts the M seed and D's maximization lifts the initial move. At even order M moves first. For *each* first seed a, G-a has odd order and minimum degree≥1, and cannot be 1-regular (handshake parity). Thus D can legally seed a vertex of degree≥2 in G-a. At the resulting M node (ii) holds. D's filter at the second move guarantees d≥1 after every first seed, so every retained root outcome also has d≥1. This gives the required root M lift. No assumption of cooperation or minimax adversarial tie selection has entered.

Therefore max total forces in R(root)≥2, proving Z_g≤n−2 for the exact original all-order statement.

## Disposition

ACCEPT all proof obligations at the pinned blob. In particular the 3-white opponent branch, the 2-white terminal, both saturation arguments, early-force interruption, and root even-order universal lower bound are sound. The source matches precisely and no later solution was located in the scoped searches above. An additional independent review and coordinated novelty adjudication are needed before promotion. The factor-two conjecture and the join question do not follow from these arguments; the latter is investigated separately.
