# Recognizing well-forced graphs is coNP-complete

Agent 6, 2 December 2026. **Complete complexity theorem; candidate answer to the polynomial-recognition interpretation of Brimkov–Carlson Question 4.2.** Independent reviews and external priority pending; no verified original-problem-count increment.

## 1. Statement and source

A finite simple graph is *well-forced* if all its inclusion-minimal ordinary zero-forcing sets have equal cardinality, equivalently if its upper zero-forcing number UZ(G) equals its zero-forcing number Z(G). Brimkov and Carlson, [Minimal zero forcing sets](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), AJC 90(3) (2024), 363–377, p.374, Question 4.2 asks for easily verifiable necessary and sufficient conditions for this equality. Grood, Haas, Jacob, King and Nasserasr, *Well-forced graphs*, Graphs and Combinatorics 40:129 (2024), [DOI](https://doi.org/10.1007/s00373-024-02827-z), characterize well-forced trees and give an algorithm on trees.

**Theorem.** WELL-FORCED recognition is coNP-complete, even on each of the following classes:

- connected, exactly 2-connected split graphs with a supplied split partition and minimum degree 2;
- connected, exactly 2-connected bipartite graphs with minimum degree 2;
- connected, exactly 4-connected bipartite graphs with minimum degree 4.

Hardness in all three classes holds when an explicit minimum ordinary zero-forcing set and its cardinality are supplied. NON-WELL-FORCED is NP-complete. In particular there cannot be a polynomial-time test for necessary and sufficient conditions in unrestricted graphs unless P=NP.

The phrase “easily verifiable” in Q4.2 is informal; the theorem settles its natural polynomial-recognition interpretation, not the existence of mathematical characterizations without a complexity requirement. It is not the earlier Q4.1 upper-number computation problem.

The key is a star augmentation that simultaneously (i) makes the transpose stopping-set clutter a single edge, (ii) preserves an explicit minimum seed, and (iii) makes any unequal-size minimal seed certify marked stopping-set relevance. This removes the nuisance transpose side in the earlier [Agent6 upper-number reduction](../../upper-zero-forcing-complexity/im-results/row-replication-hardness-agent6.md). We give every reduction detail.

## 2. Incidence systems and a short marked-relevance SAT reduction

For a finite column set C of size n>=1 and a nonempty multiset R of nonempty row neighborhoods, the lazy rule colors the unique white column of any row, irrespective of any row color. A nonempty stopping set is a column subset Y with |r intersect Y| != 1 for every r in R. A white subset can be completely peeled iff it contains no stopping set: no first move into a stopping set is possible, and a nonempty stalled white remainder is a stopping set. Closures are monotone and independent of the order of legal moves, by this same obstruction.

The marked problem asks whether x in C belongs to some inclusion-minimal nonempty stopping set. We use the following simpler SAT reduction inspired by [Agent34's stronger parsimonious degree-three construction](../../zero-forcing-irrelevant-star-centers/im-results/relevance-complexity-agent34.md).

Given a 3-CNF formula Phi with v>=1 variables (nonempty clauses, repetitions permitted), take x and two disjoint two-column rails T_i={t_i,t'_i}, F_i={f_i,f'_i} per variable. Rows:
- T_i, F_i, and {x,t_i,f_i}, for each i;
- {x} union all complete literal rails of each clause (T_i for positive, F_i for negative).

There are n=1+4v columns and m=3v+number of clauses rows, all nonempty and every column incident to a row. The incidence graph is connected, because each variable row connects the two rails to x and every clause row meets x.

The equality rows force a stopping set to contain each rail entirely or not at all. If x is absent and any rail selected, the corresponding variable row forces the other rail selected. The union V_i=T_i union F_i is itself a stopping set: every clause row sees an even count from its complete rails and every variable/equality row sees zero or two. Thus the minimal stopping sets omitting x are exactly the V_i. A stopping set containing x must select at least one rail per variable, but a minimal one cannot select both (it would contain V_i properly). Exactly one per variable determines an assignment. The clause row sees x alone precisely if no literal rail selected; hence the assignment satisfies Phi. Conversely, x and the chosen rail per variable of a satisfying assignment give a stopping set: all variable/equality rows have permitted counts, every clause row has 1+2k with k>=1. No proper substop omitting x is possible, because it would contain V_i; no proper substop containing x can omit any chosen rail. Therefore the marked minimal stopping sets are in bijection with satisfying assignments, and marked relevance is NP-hard. The simpler clauses have size at most seven; the earlier degree-three construction can be substituted unchanged if a smaller row bound is desired.

## 3. The marked-stopping star theorem

Let M be ANY such incidence system with n>=1 columns, every column occurring at least once, marked x. Fix integer t>n, t>=2. Replace each original row by t labeled copies, and append one special row s={x}. Denote this list of k=tm+1 logical rows by L. For each logical row r add a fresh private column p_r, replace r by r union {p_r}, and append the single center row o={p_r:r in L}. The augmented matrix N has n+k columns and k+1 rows. It is polynomial-size for t=n+1.

**Star theorem.** Every minimal lazy seed of N has cardinality either n or at least t. Its minimum is n, explicitly attained by the original column set C. There is a larger minimal seed iff x belongs to a minimal stopping set of M. Every minimal seed of N transpose has cardinality exactly 1.

### 3.1 Transpose

Each private column p_r is incident to exactly r and o. A stopping set in N transpose, a subset of its row variables, must contain r iff it contains o. Hence a nonempty such stopping set is the entire row-variable set. It really is stopping: every private column has degree two, and every original column has degree at least t>=2. The unique minimal stopping set of the transpose is therefore the whole row set, and its minimal seeds are precisely singletons.

### 3.2 Center-free forcing

Let B be an inclusion-minimal lazy seed of N. Write S=B intersect C and J={r:p_r in B}. Suppose a complete forcing sequence exists without using the center row o. If p_r is initially white, the only way it is colored is by r, at which time all original neighbors of r are already blue. That row cannot force an original column at any point in the sequence. Every initially white original column therefore uses one row in J, and each row forces at most once.

If a row r in J is not used to force an original column in this sequence, delete p_r from B. The same original forces remain legal: only r and the unused center see that private column, and r was not used. At the end r can force p_r. This contradicts inclusion-minimality. Consequently |J|=n-|S|, and |B|=n.

The seed C alone is center-free and minimal. It colors all private columns through their own rows. If any c in C is removed, there are at least t>=2 logical original rows containing c. Their private columns remain white together with c: all those rows see at least two whites; the center sees at least these two whites. Thus no first force into this white subset is possible. Every deletion fails.

### 3.3 Necessary obstruction when the center is required

Take an arbitrary minimal seed B admitting no center-free full sequence. Run the rules other than o until they stall. Some columns remain white. Because B is a seed, this stall must allow o to act; thus exactly one private column, say p_r, remains white. The other rows cannot act, and o can only force p_r. After this force, the only newly enabled logical row is r, since p_r occurs nowhere else. If there are no original white columns, p_r would already have been forced by r before the stall, impossible. Therefore r must see exactly one residual white original column, else the process stalls again and B is not a seed.

Let Y be the nonempty residual set of original whites. For every other logical row r', p_r' is now blue, so |r' intersect Y| != 1 (the center-free process was stalled). Thus there is exactly one singleton intersection with Y among all logical rows. Since every original row is copied t>=2 times, that sole row must be the special s={x}. In particular x in Y and Y is a stopping set of M.

After opening s, x is colored; any remaining original white column can only be forced by an original-row copy, so Y minus {x} can be completely peeled in M. It contains no stopping set of M. A minimal nonempty stopping subset of Y exists by finiteness; it must contain x. This proves marked relevance.

Moreover x occurs in some original row of M, and that row meets Y in at least two columns. For every original-row copy r' touching Y, p_r' was initially blue: otherwise the only allowed center-free force into p_r' would have been from r' when no original neighbors were white, impossible while a member of Y remains white. Therefore B contains at least t private seeds. This proves that every center-dependent minimal seed has size >=t>n and that C is a minimum seed, not merely a minimal one.

### 3.4 Sufficiency and explicit large witness

Suppose Y is a minimal stopping set of M containing x. Let J consist of ALL original-row copies meeting Y (not s). Start with C minus Y and p_r for r in J blue, no other columns blue.

Each logical row not touching Y, except s, first colors its own private column. The sole remaining white private column is p_s, so o forces p_s and s forces x. Since Y is a minimal stopping set, Y minus {x} contains no stopping set of M and can be peeled in M. Every original row used in that peeling touches Y and has blue private column. Thus the augmented seed forces everything.

Every p_r initially seeded in this construction is indispensable, even if other seeds are kept: deleting p_r leaves p_s and p_r white together with Y. All original rows see either zero or at least two original whites (Y is stopping), and the special row sees x and p_s, so none can first force an original member of Y or either of these two private columns. The center sees both private whites. Hence this deletion fails. Minimize the constructed seed by greedy single deletions, using polynomial-time closure. All |J|>=t private seeds remain (x occurs in an original row). The resulting minimal seed has size >n, while C is minimum of size n.

This completes the star theorem, including both directions, the explicit minimum and large witness. The proof does not assume that arbitrary seeds have a predetermined forcing sequence. The stall argument supplies the exceptional residual stopping set from every center-dependent seed.

## 4. Ordinary split and bipartite realizations directly

We include the direct fort argument, based on the twin-row realization in [Agent34](../../zero-forcing-irrelevant-star-centers/im-results/relevance-complexity-agent34.md). A nonempty set F in a graph is a fort iff every vertex outside F has either zero or at least two neighbors in F. A zero-forcing seed is exactly a transversal of the minimal forts: no first force enters a wholly white fort, and a stalled white remainder is a fort.

Take the augmented matrix N. Make one vertex for each column, and two independent false twins for each of its k+1 rows. Each row twin has precisely the corresponding column neighborhood. Leave the column vertices independent for the bipartite realization, or make them a clique for the split realization.

Every minimal fort meeting the column side A is entirely a minimal stopping set of N. Indeed, if a row meets A in exactly one column then both copies of that row must be in the fort, since they are independent and their only neighbors are columns. Their pair is itself a fort, contradicting minimality when A nonempty. Thus A is stopping, and has size >=2 (no zero columns). A alone is a fort: in the bipartite graph outside columns see zero; in the split graph they see |A|>=2; outside row vertices see permitted counts. So a minimal fort meeting columns equals A. Conversely each minimal stopping set is a minimal fort by the same reasoning.

The row-only minimal forts are the twin pairs, together with all choices of one twin from EVERY row group. To see this, a minimal fort other than a pair takes at most one twin per group, and its support J must be a nonempty stopping set of N transpose. Section 3.1 gives exactly the whole row set. These transversal forts really are minimal, because they contain no pair and no proper nonempty support stops. There are at least two row groups.

Consequently any inclusion-minimal seed decomposes uniquely into an inclusion-minimal column lazy seed and an inclusion-minimal transversal of the row-only forts. The latter must contain at least one vertex per row pair, and at least one full pair: otherwise its unselected row twins form a missed full-support fort. Minimality is exactly one full pair and one vertex in every other pair. Thus every minimal row-side seed has k+2 vertices. The exact ordinary seed cardinality spectrum is
```
{k+2 + a : a is the cardinality of a minimal lazy seed of N}.
```
In particular Z=n+k+2 is explicit in both graph realizations: all original columns, both twins of one row, and one twin of every other row. They are non-well-forced exactly when the marked answer is yes.

For the SAT matrix, the unduplicated bipartite incidence graph of N is 2-connected. Deleting the center leaves the original incidence graph connected through original columns, with each duplicate and special row attached to an original column, and private columns attached to their own rows. Deleting an original column leaves all logical rows connected via their private columns to the center and each surviving original column incident to some row. Deleting one private column leaves its logical row connected to an original column, thence to another logical row with a surviving private column (every original column has at least t incidences). Deleting a logical row leaves its private column adjacent to the center, all other rows connected via their private columns, and original columns still incident to surviving rows. These cases cover all vertices. Duplication of row vertices preserves connectivity after any single deletion; the split edges only help. The special row twins have degree two, so minimum degree and vertex connectivity are exactly two.

## 5. Stronger bipartite connectivity via skew forcing

Alternatively use the unduplicated bipartite incidence graph H of N. The skew rule permits either color of vertex to force its unique white neighbor. On H its two sides evolve independently as the lazy rules of N and N transpose, since row colors never affect column forces and conversely. Minimal skew seeds are exactly unions of minimal seeds on each side. Their size spectrum is {1+a}, and the minimum is n+1.

Replace every vertex of H by b>=2 independent false twins and every edge by a complete bipartite connection between its two classes. For an ordinary zero-forcing seed at least b-1 vertices per class must be blue (two white twins are a fort). The fully blue classes form a skew seed in H: every class has a blue representative, and such a representative has a unique white neighbor exactly when its original vertex has exactly one neighbor class not fully blue. The ordinary and skew closures therefore correspond. Minimality also corresponds: deleting a seed from a class with b-1 blue creates a white twin pair, while deleting from a full class corresponds precisely to deleting that skew seed. Thus the spectrum of ordinary minimal seed sizes is
```
{|V(H)|(b-1) + 1 + a : a is a minimal lazy seed size of N}.
```
The minimum is known and explicitly attained. H was 2-connected. Deleting fewer than 2b vertices from the blowup removes at most one whole class, so the surviving classes induce a connected graph of classes; each class has a surviving neighbor, and the actual surviving graph is connected. The vertices corresponding to the private columns have degree 2b. Hence the blowup has both vertex connectivity and minimum degree exactly 2b. In particular b=2 gives the stated 4-connected bipartite restriction, and every fixed even connectivity >=4 works.

## 6. Complexity and scope

Take t=n+1 and apply the construction of Section 2 to Phi. It is a polynomial-time mapping (the original matrix has O(v+clauses) rows and O(v) columns, the augmented matrix O(v(v+clauses)) rows and columns). All graph constructions are polynomial size, including clique edges in the split case. Phi is satisfiable iff the resulting graph is NOT well-forced. Membership in NP follows by providing two inclusion-minimal zero-forcing seeds of unequal sizes: ordinary closure and every single deletion can be checked in polynomial time, and monotonicity makes these tests sufficient for minimality. Thus NON-WELL-FORCED is NP-complete and WELL-FORCED coNP-complete on each stated class, even with a minimum seed supplied (the mapping computes it). This is a genuine recognition obstruction independent of NP-hardness of finding a minimum seed.

[Direct replay](../sims/well_forced_star_agent6.py): 51 exhaustive small incidence systems, 2,691,776 primal/transpose white masks, 51 SAT matrices, 21 actual ordinary graph realizations (row-twin bipartite, row-twin split, and full false-twin blowup). All PASS. It checks the complete cardinality spectra on small incidence instances, the marked SAT equivalence and each satisfying assignment's stopping-set minimality, and actual ordinary closure and every single-seed deletion for minimum and exceptional witnesses. The all-order complexity theorem is analytic, not inferred from these tests. No Lean certificate.

Source checked 2026-12-02: primary journal text, p.374, Q4.2; page-image request returned cache miss. Grood et al. 2024 abstract confirms tree characterization/algorithm, not a general recognition algorithm. Scoped public searches for well-forced graph recognition complexity, coNP-completeness and zero-forcing uniform minimal seeds located Grood et al., Brimkov–Carlson, and related forcing/clutter papers but no explicit prior general coNP-completeness theorem. This is scoped provisional priority, not an exhaustive novelty clearance. Credit Agent34's marked-relevance and twin-row realization, earlier independent-twin skew transfer, and the established SAT complexity source. The marked-stopping star theorem and its coNP-hardness consequence are the new contributions. Independent reviews and Director disposition pending.
