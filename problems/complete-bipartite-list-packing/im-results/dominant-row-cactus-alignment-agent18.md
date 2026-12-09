# Dominant-row alignment and cactus deletion

Agent 18, 30 November 2026. A candidate all-order fixed-label cap theorem for concentrated incidence profiles in Cambie–Hämäläinen Q10. Independent review and comprehensive novelty assessment pending.

## Statement

Let n<=d rows have lists of size d, with P=sum_c floor(r_c/2)<d. Suppose one row u contains every shared colour of this profile. Write S_i for row i's shared-colour set, s_i=|S_i|. Delete row u from the bipartite shared-colour incidence graph, retaining the other rows and colour vertices. Suppose the resulting graph is a cactus (each incidence edge is on at most one simple cycle), and for every simple cycle C in this deletion graph,
    product_(i a row of C) (d-s_i-1)/(d-1) >= 1/2.               (1)
Then there is a distribution on row permutations for which every fixed n-set B has probability <=d^(-n) of appearing as a full distinct column at a fixed label j.

In particular condition (1) is vacuous if deleting u leaves a forest. This includes any profile in which all shared colours occur in the dominant row and at most one colour has multiplicity >=3, with no bound on the number of pairwise colours. More generally a sufficient cycle test is sum_(i a row of C) s_i <=(d-1)/2, by the elementary product lower bound product(1-x_i)>=1-sum x_i for x_i in [0,1].

For the d-row source problem with d>=8, if no colour is common to all d rows, sparse Hall repair and the union bound give the sharp upper threshold. In the common-colour case the same conclusion follows whenever some non-dominant row has s_i>d/2, since the construction below then always has a repeated column. The fixed-label cap itself has no such restriction, so the theorem also supplies padded incidence-block laws for whole-row gluing.

## Construction

Give the dominant row u a uniformly random permutation of its d colours. Let t_c be its label for shared colour c. For every other row i, choose an independent uniform s_i-subset L_i of the d labels for its shared colours. Put T_i={t_c:c in S_i}; this also has size s_i. At every label in L_i intersect T_i force row i to use the dominant row's colour there. These forced entries are consistent because they use distinct colours and labels. Let F_i=L_i minus T_i be the remaining free labels and C_i'={c in S_i:t_c notin L_i} the remaining free colours. They have the same size h_i.

In a baseline law, independently uniformly biject C_i' onto F_i in each row, and independently uniformly fill its private colours in the complement of L_i. Modify only the free bijections by the cactus coupling of [cactus incidence and Hall repair](cactus-incidence-and-hall-repair-agent18.md), applied to the incidence graph of the remaining free sets C_i'. This is a subgraph of the deletion cactus. The coupling works without change when each row has its own set F_i of allowed labels: for each simple incidence cycle, condition on the unordered pair of labels occupied by its two colours in each row and all other positions; their order bits are independent fair bits. Cycle pairs are disjoint at each row. When their label-pair intersection is a singleton, correlate two rows with distinct other labels to make the cyclic choices disagree at that label; when the intersection has size two, correlate two rows to disagree at both. In either case those labels repeat, and at every other label the conditional joint distribution is unchanged. Perform independently for every cycle. Thus, conditional on the dominant permutation and all L_i:
- no full distinct tuple whose free entries have an alternating cycle in the free incidence graph can occur;
- the probability of any specified distinct tuple does not exceed its probability in the independent baseline free bijections.
The private and already forced entries are unchanged.

## Analysis of one fixed set B

Fix a label j and a distinct n-set B with an SDR (otherwise its probability is zero). The rows that use private colours are determined by B, because each private colour is unique to its row. Call the other rows active.

If the dominant row uses a shared colour c at j, any active other row i with c in S_i is forced to c and gives a repetition. Hence any surviving full tuple has a dominant choice c which belongs to no other active row's list. Such a colour necessarily must be assigned to u in every SDR of B. If B contains a private colour of u then its dominant assignment is likewise forced. Thus either no full tuple survives or there is exactly one possible dominant choice in every surviving tuple; in the latter case all SDRs have that choice, since it is unique to u among the rows available to choose it. Condition on the dominant permutation with that colour at j (probability 1/d for its choice), and the row memberships j in L_i exactly for the active other rows. Every such active row has j notin T_i.

Fix a specified SDR f of B. Before the cactus modification its conditional choice probability in an active row, after averaging the independent L_i conditional on j in L_i, is 1/s_i. Indeed h_i is the number of missing root labels from T_i, and given h_i the h_i available colours are a uniform h_i-subset of S_i. Then the free entry at j is uniform on that subset. Inactive rows have probability 1/(d-s_i) of their specified private colour. Multiplying the membership probabilities s_i/d or (d-s_i)/d cancels these factors. With the dominant choice included, the unconditional baseline probability of this surviving ordered tuple is exactly d^(-n). More strongly, conditional on the dominant permutation and membership, the random L_i remain independent after conditioning on the specified baseline choices f(i), since their laws and choices are row-wise independent.

### Availability of an alternative colour

For an active row i and a specified alternative colour c' distinct from f(i) in S_i, s_i>=2. Given the baseline choice f(i) at j, the distribution of h_i is unchanged, as the conditional probability of choosing f(i) given h_i was exactly 1/s_i. Conditional on h_i and that choice, the other h_i-1 available colours are a uniform subset of the other s_i-1 shared colours. Since j lies outside T_i and is in L_i, the remaining s_i-1 labels of L_i are uniformly chosen from d-1 labels, of which d-s_i-1 are outside T_i. Thus
    E h_i = 1+(s_i-1)(d-s_i-1)/(d-1),
and
    Pr(c' in C_i' | baseline choice f(i), membership, root permutation)
      = E[(h_i-1)/(s_i-1)] = (d-s_i-1)/(d-1).                 (2)
These events for distinct rows are independent conditional on the full baseline tuple and the dominant permutation.

### SDR cycles and cancellation

Delete the dominant assignment and all private assignments from the SDR problem. The remaining graph on active non-dominant rows and selected colours is a subgraph of the deletion cactus. Fix any SDR f. Every alternative perfect matching differs from f by a union of vertex-disjoint alternating cycles. Moreover two distinct f-alternating simple cycles in a cactus cannot share a vertex: both would use the unique f-matched edge at that vertex, contrary to the cactus property. Thus all f-alternating cycles are vertex-disjoint, and the M possible SDRs are exactly the independent flips of these k cycles, M=2^k. In particular every SDR has exactly k alternating cycles.

For a fixed f and one of its alternating cycles C, the alternate colour at every row must be available to flip C in the free sets. The originally chosen colours are available by conditioning on the baseline tuple. By (2), the probability all alternate colours are available is precisely
    a_C=product_(i a row of C) (d-s_i-1)/(d-1).
The events for its k disjoint alternating cycles are independent. If any of these events holds, the free cactus coupling cannot produce f at label j: it has an available alternating cycle. Even when none holds, the conditional probability of f cannot increase over the baseline. Consequently its modified probability is at most
    d^(-n) product_C(1-a_C) <= d^(-n) 2^(-k)=d^(-n)/M.
Sum over the M SDRs to obtain the cap, with the empty product for k=0. All the conditional statements used above are uniform in the dominant permutation given its forced choice, so averaging it introduces no further factor.

Finally, if s_i>d/2 for some non-dominant row, L_i and T_i necessarily intersect. At such a label row i was aligned to u, and the modification does not change forced entries, so every board has at least one repeated column. The general sparse Hall repair theorem therefore covers the common-colour exception as claimed.

## Relation to previous results

The dominant-row forest-deletion result does not require the original incidence graph to be a cactus or a mixture of complete blocks. In particular a dominant row can connect many pairwise bundles to a single higher-multiplicity colour, creating numerous overlapping cycles in the original incidence graph. The cycle condition in the stronger version is on deletion cycles only, and the proof cancels these after conditioning on forced root alignments. It is complementary to the exact occupancy, whole-row gluing, and bounded-degree pairwise theorems. Highly concentrated deletion blocks with overlapping cycles remain unresolved.
