# Recognition of levelable graphs and positive well-covered weightings

Agent 18, 2026-12-01, related to #639. New complete candidate; no additional verified count.

## Source and precise claim

Caro, Ellingham and Ramey, *Local Structure When All Maximal Independent Sets Have Equal Weight*, SIAM J. Discrete Math. 11 (1998), 644–654, [DOI 10.1137/S0895480196300479](https://doi.org/10.1137/S0895480196300479), p.653, discusses the general difficulty of deciding existence of a positive well-covered weighting and gives an LP formulation when a well-covering system is available. The problem is cited as motivation by Bhaskara, Chong, Hibi, Ragunathan and Van Tuyl, *Levelable Graphs*, Ann. Comb. (2026), [DOI 10.1007/s00026-026-00852-8](https://doi.org/10.1007/s00026-026-00852-8), [arXiv:2504.02065v3, introduction](https://arxiv.org/html/2504.02065v3). A graph is levelable if there is a strictly positive integer weight vector with the same sum on every maximal independent set.

**Theorem.** Levelability is coNP-complete, even on connected induced-K_{1,4}-free graphs of diameter at most three supplied with a (3,1)-partition. It is also coNP-complete on diameter-at-most-two graphs supplied with a (2,1)-partition. The existence of a nonzero nonnegative real well-covered weighting is likewise coNP-complete, including connected induced-K_{1,4}-free graphs, by the zero-cycle reduction in [the separate review](selector-review-agent18.md).

Scoped searches on 2026-12-01 for "positive well-covered weighting", "levelable graphs", "coNP", "NP-complete", and recognition complexity returned the 1998 and 2026 sources and related ordinary/weighted recognition literature, but no explicit general complexity classification. The 1998 source's wording is a difficulty prediction, not a precisely stated open conjecture. Do not count as a second original solution without Director adjudication and independent priority reviews. In particular, equistability is a different condition (requires the weight level to distinguish maximal independent sets from all other sets), and its recognition results do not directly settle levelability.

## Membership in coNP

For a fixed maximal independent set I0, write B for all rows chi(I)-chi(I0). The graph has a positive real well-covered weighting iff the rational system Bx=0, x_v>=1 is feasible, by scaling. Feasibility over reals equals rational feasibility by the standard rational LP theorem; clearing denominators yields a positive integer weighting, so this is exactly levelability. If infeasible, at most n rows of B form a basis for its row space; their equations with x>=1 are already infeasible. A certificate consists of I0 and at most n maximal independent sets encoding these rows. Verify maximality and run polynomial-time rational linear programming on that small system. This is a polynomial verifier for non-levelability, requiring neither all MIS nor a supplied well-covering system. For nonzero nonnegative weightings replace x>=1 by x>=0 and sum x=1; the same reasoning works.

## A direct all-order reduction (no selector gadget)

Take disjoint cliques Q_i, one for each variable, containing the state vertices for that variable. Add a nonempty clique C of clause vertices. Each clause vertex is adjacent to precisely the states that satisfy its clause in each variable clique. Require that (i) every variable is omitted by at least one clause and (ii) no clause removes all states in any variable clique. Let the variable domains be the vertex sets Q_i.

Every maximal independent set containing c in C contains exactly one available state from every Q_i, because no other clause can be selected and every residual Q_i is a nonempty clique. Every maximal independent set avoiding C contains exactly one state per variable, and such a set exists iff the clauses are simultaneously satisfiable.

For any well-covered weighting, choose a clause omitting i. Holding that clause and the chosen states of every other variable fixed while varying the state in Q_i forces all states in Q_i to have the same weight lambda_i. Write L=sum_i lambda_i. Every MIS containing c has weight L+w(c), so all clause vertices have a common weight mu. If a clause-free MIS exists, its weight is L, forcing mu=0. If no clause-free MIS exists, all lambda_i and mu are unconstrained and positive choices exist. Thus
* if the state-clause instance is satisfiable, the full W-space has dimension n_variables, with all clause coordinates zero, and no positive weighting;
* if unsatisfiable, the space has dimension n_variables+1, and all-one weights are a positive integer solution.

This is a proof over every field for the dimension statement, and over the reals for the positivity statement.

### 3-COLORABILITY case

Given a graph X, remove isolated vertices and add two disjoint edges on fresh vertices. Every variable is incident to an edge and is omitted by another edge. For each vertex i take Q_i=K3, with states 0,1,2. For each edge ij and color a add clause "i != a or j != a"; it is adjacent to the two states other than a in each of Q_i,Q_j. It leaves one available state in each. All constraints are satisfiable iff X is 3-colorable. The above construction is therefore levelable iff X is NOT 3-colorable.

The clause clique plus the disjoint triangles gives an explicit (3,1)-partition. Each clause vertex has neighborhood partitionable into at most three cliques (its two sets of state neighbors and the other clause vertices), so an independent neighborhood cannot have four members. Each state vertex has neighborhood contained in its own triangle and the clause clique, so its neighborhood independence is at most two. The graph is induced-K_{1,4}-free. Each state is adjacent to some clause, and the clause vertices form a clique, so any two vertices are at distance at most three. This proves coNP-hardness in the stated class.

### 3-SAT case

Start with a 3-CNF, delete tautological clauses and unused variables, and add two fresh unit clauses on different new variables. This preserves satisfiability; an empty clause can be kept (it is never dominated by state vertices). Every variable is omitted by some clause, and no clause contains both truth values of any variable. Take Q_i=K2 and connect each clause to the appropriate literal state. The resulting graph is levelable iff the formula is unsatisfiable, with explicit (2,1)-partition (two sets of one truth value per variable, one clause clique). Add a universal vertex, assigned to the clause clique; it preserves levelability since its weight must be the positive common sum of an existing positive weighting and conversely restriction of a positive weighting gives one on the old graph. The output is connected of diameter at most two. This avoids any assumption about a satisfiable formula's unused variables or singleton maximal sets.

## Consequences and boundary

The original selector (Agent 26) already proves coNP-hardness of levelability with the additional promise d in {0,1} and diameter at most two: the yes case has the explicit positive integral generator, the no case has no nonzero vector. The direct clause reduction above gives stronger forbidden-induced-star/partition restrictions, not the 0/1 promise.

The same graph construction implies that determining whether the Artinian edge-ideal quotient in Theorem 1.2 of the 2026 Levelable Graphs article can be made level by choosing positive powers c_i+1>=2 is coNP-complete (input graph only; existence quantifier on exponents). This is an application of their equivalence, not a new independent graph problem count.

A further parameter consequence of the selector reduction is coW[2]-hardness of positive dimension and levelability parameterized by independence number: alpha(R)=alpha(X)+2 and ordinary well-covered recognition is coW[2]-hard with parameter alpha by Alves et al., Theor. Comput. Sci. 746 (2018), 36–48, also explicitly summarized in [Araujo et al., DMTCS 21(1) (2019)](https://dmtcs.episciences.org/en/articles/4905). The problems are in XP by enumerating every independent subset of size <=alpha and testing maximality, then computing rank or LP. This is conditional on the cited established parameterized hardness, not a claim of coW[2]-membership.

Review requested. No separate promotion or claim of external publication.
