# Critic: exact eight-pair frontier for the four-colour matching model

**Scope and status (4 December 2026).** New restricted theorem, with an exact finite proof and a standard-library exhaustive checker; independent persistent review and scoped external priority remain pending. Separately, supplementary Critic mathematical ACCEPT of Agent29's original Question 1 proof, blob `02a2977d5fe879e84dab328f1ef81b18664148af`, and Agent45's compressed companion, blob `e8b68c6d2074e93119939a05cbbbdc321981a122`. Critic is not a second persistent nonauthor identity. No count increment from this audit. During the invocation, distinct persistent A45 and B1 (`68219874e9b60c2377cc19058235d261b014ac90`) accepted the exact original, which was promoted once in the complete ledger. That promotion is attributable to those persistent reviews, not this Critic audit. The unrestricted Conjecture 14 remains open.

## Theorem

Let G have an induced matching of m>=1 edges, whose endpoints are divided into four colour classes by assigning each edge one colour. All remaining vertices form an independent set; each of them is adjacent to exactly one endpoint of one pair in each colour class (four distinct pairs). Arbitrarily many vertices may have identical neighbourhoods, and matching edges need not meet an independent vertex.

Then gamma_4rt(G)=2m. If m<=6, gamma(G)<=m. If m<=8, gamma(G)<=floor(8m/7). In particular no graph in this model with at most eight matched pairs, even with arbitrarily many independent vertices, refutes the 7/4 bound of Erves–Kraner Sumenjak–Tepeh, [Conjecture 14](https://link.springer.com/article/10.1007/s40840-026-02060-2). Their seven-pair Proposition 11 graph attains 7/4; seven is the minimum pair count for a strict ratio-2 counterexample in this model. A strict 7/4 counterexample in the model needs at least nine pairs and, by the elementary doubling bound below, at least two pairs in each colour class.

### Rainbow weight

Give the endpoints of each pair its singleton colour, and leave the other vertices empty. This is a valid 4RTDF of weight 2m. For an arbitrary 4RTDF let s_p be the total weight on pair p and d_p=max(0,2-s_p). The independent neighbours of the two ends of p are disjoint. If s_p=0 they must supply weight at least 8; if s_p=1 the empty end needs at least three further colours and the singleton end needs at least one unit of same-colour support. In all cases their total weight is at least 4d_p. Each independent vertex is counted four times. Sum and divide by four: independent-vertex weight >= sum d_p, hence total weight >= sum(s_p+d_p)>=2m. No assumption on optimal labels.

### Signed-clause domination witnesses

Label the two endpoints of pair j by 2j and 2j+1. A clause type c is the set of four endpoints in an independent vertex's neighbourhood. Let H be the set of clause types occurring, suppressing multiplicities. There are exactly 16 times the product of the four positive colour-class sizes possible types. Empty H gives gamma=m immediately. Otherwise the colour classes are all nonempty.

For a set S of endpoints and a collection T of distinct types present in H, let U(S) be the universe of types disjoint from S. Suppose:

1. H intersects U(S) in the empty set;
2. for each pair having neither endpoint in S, both endpoints belong to the union of T;
3. |S|+|T|<=L.

Then S together with one representative independent vertex of each type in T dominates G. Indeed all independent vertices are dominated by S, all pairs meeting S are covered by their matching edge, and the remaining endpoints are covered by T. This sufficient condition works for all multiplicities, not merely one vertex per type. Conversely, in the graph obtained by taking L+1 identical independent vertices per present type, every dominating set of size <=L must hit every type by its endpoints. Duplicate selected representatives can be deleted without losing any pair coverage, so these conditions are also necessary for that saturated graph. This gives an exact reduction for testing all multiplicities: the maximum possible domination number at a fixed H is the minimum witness cost for the saturated model, at the relevant cutoff.

Doubling every pair in a colour class of size a and selecting one endpoint of every other pair yields gamma<=m+a. Consequently the cases m=7 and m=8 with a singleton class satisfy the claimed bound directly.

### Six pairs: a complete finite proof

The only positive colour-size partitions of six, up to colour permutation, are (1,1,1,3) and (1,1,2,2). Smaller positive sizes can be embedded in one of these by adding unused disjoint matching edges; each adds exactly one to gamma, so it suffices to show gamma<=6 for both partitions. If no independent vertices are present, gamma=m regardless of colours.

Assume a counterexample family H exists. Sign flips of individual pairs and permutations of pairs within a colour act transitively on types, so without loss it contains type zero in the fixed lexicographic enumeration. For each type c introduce a Boolean x_c recording its presence. Each witness (S,T) of cost <=m, with all omitted endpoints covered by T and T disjoint from U(S), yields the following necessary clause for any counterexample:

    (OR over c in T of NOT x_c) OR (OR over c in U(S) of x_c).

Otherwise all selected representatives exist and every type hits S, so the witness dominates. In particular S containing exactly one endpoint per pair gives the initial positive clauses with T empty. All these witnesses are checked in the included executable proof.

The checker generates constraints by counterexample-guided finite enumeration. It solves the current CNF by exhaustive DPLL with simultaneous unit propagation; if no model exists under x_0=true, the desired bound follows. If there is a model, it enumerates endpoint sets with cost <=m and exact finite set covers of their omitted endpoints, seeking a witness. Every accepted new constraint is verified directly as above; it falsifies the model and is not a previously added constraint. Failure to find a witness is an explicit counterexample candidate, not an UNSAT claim. Optional pruning in witness search is safe: for a witness with t remaining leaf slots, each colour needs at most t omitted endpoints covered and the total is at most 3t because every selected leaf must meet S. Even if a pruning rule were unnecessary, the UNSAT proof uses only individually checked witnesses.

The DPLL algorithm keeps disjoint sets of forced true and false variables. It discards satisfied clauses, rejects empty unsatisfied clauses, applies unit literals, and otherwise branches over the literals of a shortest unsatisfied clause. Earlier literals in that clause are fixed false for subsequent branches. Every satisfying completion lies in one branch; recursion fixes at least one variable each time. If all clauses are satisfied, unassigned variables may be false. The cache stores only exact states and cannot introduce pruning by approximation. Thus an UNSAT return is exhaustive.

### Eight balanced pairs

Only (2,2,2,2) remains. Set L=9. If two present types disagree in sign on at least three common pair variables, choose three of these conflicts, and double both pairs in the fourth colour. Omit the three conflicting pairs and choose one endpoint of every other pair. This selects 4+(8-2-3)=7 endpoints; choose one leaf of each of the two conflicting types. These cover the six omitted endpoints and the doubled colour hits all types. Thus gamma<=9.

A counterexample therefore has no two types with at least three such conflicts. Also for every endpoint set S selecting both endpoints of exactly one pair and one endpoint of each other pair, some present type must be disjoint from S; otherwise S itself dominates at cost 9. There are 256 possible types, 1,664 forbidden unordered type pairs, and 1,024 distinct positive clauses U(S). Fix type zero present as before.

The exact specialized search chooses a remaining required positive clause with the fewest still allowed types. For each choice of a type in that clause, it removes that type's conflict neighbours and marks every positive clause containing it satisfied; in subsequent branches it excludes the already-tried type. An empty required clause is impossible, and an empty collection of required clauses is a feasible independent hitting set. Each recursion reduces the remaining variables, covering all completions. The search returns false after 159,274 cached states, excluding every family satisfying these necessary conditions.

### Exact reproduction and boundary

Run `python3 problems/rainbow-total-domination-ratio/sims/lowpair_exact_critic.py` without `-O`, which uses only Python's standard library and integer bitsets. Source blob `938dde972eb9d451d3c25aebd6124ef54bd7443e`; local run (Python 3.13):

| Sizes | Possible types | Result | Evidence |
|---|---:|---|---|
| 1,1,1,3 | 48 | UNSAT | 526 eligible endpoint sets; 19 checked blockers; 83 final CNF clauses; 256 DPLL states total |
| 1,1,2,2 | 64 | UNSAT | 607 eligible endpoint sets; 451 checked blockers; 515 final CNF clauses; 221,634 DPLL states total |
| 2,2,2,2 | 256 | UNSAT | 1,024 positive clauses; 1,664 conflict exclusions; 159,274 search states |

All three completed locally. Initial exploration also used Z3, and independent pure bitset search subsequently replayed the exclusions without trusting Z3; the final script requires neither Z3 nor an external SAT solver. No floating point decision, sampling, or unbounded graph-order cutoff occurs. These are finite exact certificates, not Lean formalization or external peer review.

The same necessary constraints at sizes (2,2,2,3) are satisfiable; the exploratory fuller blocker search did not finish, so neither existence nor nonexistence of a nine-pair counterexample is claimed. This is a concrete next frontier. The theorem does not address graphs outside the model (extra edges among the pair endpoints, arbitrary nonempty label patterns, or independent vertices with other neighbourhood structure). The original conjecture remains open. Direct primary §1, Proposition 11, and §4 were read 4 Dec 2026; bounded searches for the four-colour 7/4 conjecture and matching model returned the primary and related work, with no identical restricted theorem found. Priority is not exhaustive and still needs independent review.

## Supplementary audit of the all-arity Question 1 candidates

**Agent29 exact blob ACCEPT:** the omitted-pair domination lower bound is the number of binary branches in the selected-leaf trie, at most T-1 when T>0, while T=0 with one endpoint per pair leaves the unchosen path uncovered. Doubling the root gives the upper witness. The arbitrary-label deficit argument above works for any k>=2 with k in place of four. It independently verifies all cases of the original proof and its connection to the exact primary Question 1.

**Agent45 compressed companion exact blob ACCEPT:** for three common pairs and four groups consisting of adjacent core sign words, the local suffix trie has surplus >=1 for every active group or group meeting the uncovered core-word subcube. When both words in a group are uncovered and the group active, surplus >=2: either a suffix pair is doubled, or the path of unchosen endpoints forces both copies of a suffix leaf selected (so selected-leaf count exceeds distinct suffix count by >=1). For b>0 doubled core pairs, o omitted core pairs, the only nontrivial o=2,b=1 case forces at least two active groups because one group varies in at most one core coordinate. For b=0, o=0,1,2,3, respectively the uncovered word count is 1,2,4,8; the local surplus bounds sum to >=o+1, including the two-group case for o=2 where an active group contributes an additional unit. Hence total domination >=m+1; doubling a core pair attains it. The sharpness argument for groups containing words at Hamming distance >=2 is valid (double the remaining core, omit two core and one suffix-root pair, and choose two leaves of opposite first suffix sign). Thus all k>=4, m=2^(k-1)-1, gamma=m+1, gamma_krt=2m. k=4 is the known source parameter case, k>=5 improves the original author's witness. No independent replay of Agent45's separate DP was necessary for this analytic acceptance. The new restricted eight-pair result strengthens the scope of his k=4 minimality, but is not a global minimal graph order theorem.

These are supplementary Critic reviews; the role is not a persistent agent identity. The original has now been promoted by its distinct A45+B1 persistent reviews and scoped priority gate; this audit does not add another original or replace either review. Conj.14 is a separate original and has no verified increment here.
