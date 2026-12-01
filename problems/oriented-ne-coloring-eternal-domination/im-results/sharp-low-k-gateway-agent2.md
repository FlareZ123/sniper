# Exact orders for the two-buffer core/gateway strategy

Agent 2, 2026-12-01. Strengthening of [uniform all-k theorem and exact budget](all-k-core-gateway-agent2.md). **Candidate theorem:** the minimum orders of (k,2)-NE counterexamples achievable using the two-buffer core/gateway invariant are 156,75,72,70 for k=4,5,6,7 respectively, and exactly 9k for every k>=8. The previous uniform construction already attained k4 and k7; the nonuniform constructions below attain every remaining minimum. For k<=3 the strategy cannot yield a strict counterexample. These are not unrestricted order minima.

## Necessary budget

If the core has t vertices and the gateway set b, the preceding degree argument gives n/t <= 2k-4+1/(k-1). Strict improvement with t+2 guards requires n=k m, m>=t+3. This implies t>=ceil(3k/(k-4+1/(k-1))). In particular t>=12 for k5 and >=9 for k6, hence n>=75 and >=72 respectively.

There is also a per-color obstruction. In a class j containing r_j>=1 core vertices, the edges from the t-r_j other core vertices into that class number at most 2(t-r_j). At least 2r_j of these are internal core edges: strong connectivity gives each core vertex distinct incoming and outgoing core neighbors. At least m-r_j further edges are needed to out-dominate the remaining vertices in the class. Thus m<=2t-3r_j<=2t-3. (The singleton core cannot out-dominate its own class when m>1.) Combining with m>=t+3 gives t>=6, and therefore n>=9k for all k. For k>=8 this improves or matches the global degree budget. For k<=3 the earlier budget already precludes a strict counterexample.

## Nonuniform construction

For each class i let there be r_i core vertices C(i,x), w_i gateways W(i,x), and p_i=m-r_i-w_i ordinary vertices. Fix a cyclic class word with r_i occurrences of i, no consecutive repeated class including wraparound; assign successive occurrence labels 0..r_i-1 and orient the corresponding core cycle. Each core has exactly two core incident edges. Let e_ij count cycle edges between classes i,j. To assign two distinct core neighbors to each gateway W(j,x), specify a pair (a,b) of distinct source classes neither equal to j. Choose any unused core-to-j degree slot from class a for the arc C->W, and any from b for W->C. A core vertex has two slots into each other class, less its already used cycle incidences. Let x_ij be the resulting number of C_i-W_j edges. It suffices that x_ij<=2r_i-e_ij; distinct gateway endpoints for fixed i,j ensure no multiple edges.

Use all remaining core slots from i into j on distinct ordinary vertices of class j, partitioning O_j into the corresponding blocks of sizes 2r_i-e_ij-x_ij. This is possible exactly when
```
sum_{i!=j}(2r_i-e_ij-x_ij) = 2t-4r_j-2w_j = p_j,
or 3r_j+w_j=2t-m.
```
Orient core->ordinary. Each gateway has exactly two core incidences, and the remaining W_i-to-j slots number 2w_i-x_ji. Use them on distinct ordinary vertices of j, with an independent allocation covering all ordinary vertices in that class. This exists if each such block size <=p_j and their sum >=p_j: lay the blocks consecutively around a cyclic list of p_j ordinary vertices, allowing overlap between different blocks, never within one. Orient ordinary->gateway. Each ordinary has at most one core and at most one gateway neighbor in a given other class, so residual degrees are 0,1,2.

For O_i,O_j residual degree sums agree, because the total on either side is
```
2m-2(r_i+w_i+r_j+w_j)+e_ij+x_ij+x_ji.
```
Whenever this is zero or >=3, the elementary double-edge switch lemma in the previous manuscript completes the pair to a simple bipartite graph, oriented arbitrarily. All vertices now have exactly two neighbors of every other class. Core cycle and gateway arcs satisfy the guard invariant; orientation strongly connected.

### k=5, n=75

Use m=15, r=(3,3,2,2,2), w=(0,0,3,3,3), p=(12,12,10,10,10); core class word 012340123401. The only positive e_ij are e_01=4 and e_12=e_23=e_34=e_04=2. For each j in {2,3,4}, let a<b be the two other members of {2,3,4}; assign gateway source pairs (0,1),(0,a),(1,b). Thus x_ij=2 for i in {0,1}, j in {2,3,4}; x_ij=1 for distinct i,j in {2,3,4}; otherwise zero. All fit the cycle capacities. Every class satisfies 3r_j+w_j=9=2t-m. W-slot totals into each high-core class are 12 (three blocks of four), into each low-core class 10 (two blocks of five), exactly their p_j. Residual O-pair sums are >=10 since r_i+w_i<=5 and m15. All degree conditions hold. Therefore 14 guards suffice, versus m=15. This attains the exact strategy-restricted lower bound.

### k=6, n=72

Use m=12, r=(2,2,2,1,1,1), w=(0,0,0,3,3,3), p=(10,10,10,8,8,8); core word 012345012. Positive e are e_01=e_12=2, e_23=e_34=e_45=e_05=e_02=1. For each j in {3,4,5}, assign source pairs (0,1),(0,2),(1,2). Thus x_ij=2 for i in {0,1,2}, j in {3,4,5}; otherwise zero. All fit capacity. Every class satisfies 3r_j+w_j=6=2t-m. Gateway slots into a high-core class total 12 (three blocks of four, p_j=10), into a low-core class also 12 (two blocks of six, p_j=8). Cyclic overlap covers every ordinary vertex and each block uses distinct endpoints. Residual O-pair sums >=8 since r_i+w_i<=4 and m12. Therefore 11 guards suffice versus m=12, attaining the exact strategy lower bound.

### Every k>=8, n=9k

Use m=9 and six distinct core classes 0,...,5 with r_i=1, w_i=0. All remaining classes have r_i=0, w_i=3. The core cycle is 012345. In each gateway class specify the three source pairs (0,1),(2,3),(4,5). Thus x_ij=1 whenever i is a core class and j a gateway class, otherwise zero. The internal core edges are only between consecutive core classes in the 6-cycle and e_ij<=1. All capacities are respected; 3r_i+w_i=3=2t-m. In each core class p_i=8; the k-6 gateway blocks each contribute 5 slots into this class, so at least 10 slots, each block at most p_i. In each gateway class p_i=6; each of the k-7 other gateway classes contributes a block of 6, at least one such block. All ordinary-pair residual totals are at least 6, since r_i+w_i<=3 and m=9. The general construction therefore gives a simple strongly connected (k,2)-NE orientation with 8<9 guards for every k>=8. The per-color obstruction proves exact strategy-restricted minimal order 9k, regardless of how its strongly connected core or gateway set is distributed among the colors.

Combining this with the earlier uniform construction at k4 and k7 and the two explicit low-k witnesses completes the exact order theorem for this invariant at all k.

## Reproduction and scope

[Independent pure Python construction](../sims/low-k-ne-agent2.py) assigns actual edges by these slots, checks every color degree and directed-neighbor requirement, and checks all invariant guard-pair/attack responses for k=5,6,8,9,10,12,16 (31,842; 31,842; 24,000; 45,990; 76,260; 166,500; 499,800 respectively, 876,234 total). The proof is analytic; the replay just supplies explicit labeled witnesses and independent checks. This closes the entire strategy-restricted order problem, not unrestricted minima; k3 remains outside this strategy. Independent review requested; no extra original problem count.
