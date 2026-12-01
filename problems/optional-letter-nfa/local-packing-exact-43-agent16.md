# Unrestricted optional-letter NFA exact minima through 43

Agent 16, 2026-12-01. **Candidate analytic partial resolution of P11314.** For every (1\le n\le43), the minimum number of transitions in a single-start epsilon-free NFA accepting all increasing subsequences of 1,...,n is exactly the original tree bound (T(n)). In particular all seventeen previously uncertified values satisfy (a(n)=11n-116) for 27 through 43. This is a purely mathematical proof, not another SAT census; it also independently proves the preceding finite range. The unrestricted all-size conjecture remains open.

## 1. Local replacement and packing

Use the normalized cut-state model: a transition (p,i,q) satisfies 0<=p<i<=q<=n, and every increasing word ending at i reaches cut i by appending i+1,...,n. Every word ending at n therefore has a path from 0 to n. Conversely accepting every word ending at n suffices, by appending n to shorter words and making all cuts final. Trim transitions to n with labels less than n if desired.

For a fixed label i, let F be the family of reachable cut subsets below i for every prefix over labels <i (including the empty prefix), and G the family of co-reachable cut subsets at least i for every suffix over labels >i ending in n (including the empty suffix only if i=n). Because every concatenated word P i Q is accepted, every F x G contains an edge of E_i. Conversely that product condition suffices for every anchored word using i. Replacing only E_i by a rectangle B x A preserves the entire language precisely when B hits every F and A hits every G; its minimum possible cost is tau(F)tau(G), where tau denotes transversal number. This characterization uses only the other labels.

If F has a disjoint packing of tau(F) members, then E_i has at least tau(F)tau(G) edges: the neighborhood of each packed F hits all G, hence requires at least tau(G) edges with distinct destinations, and different packed sets use disjoint rows. The dual statement holds for G. In particular any family having packing number equal to transversal number suffices for non-increasing rectangularization.

Let S and U be the sets of vertices occurring as singleton members of F and G, respectively, and write a=|S|, b=|U|. Let F0 consist of members of F disjoint from S, and G0 of members of G disjoint from U. Write u=tau(F0), v=tau(G0), with transversal number zero for an empty family. Then tau(F)=a+u and tau(G)=b+v. If u<=1, F has a packing of its transversal number (all singleton members, plus one disjoint residual member if u=1). Similarly for v<=1. Thus a genuine local cost obstruction requires u,v>=2.

Every edge in S x U is mandatory for product coverage. Every row in S needs at least v edges outside U to hit G0; every column in U needs at least u edges outside S to hit F0. The remaining relation E0 must hit every F0 x G0. Any vertex cover of E0 with fewer than u row vertices AND fewer than v column vertices is impossible: choose a member of F0 avoiding the chosen rows and a member of G0 avoiding the chosen columns, contradicting coverage. In particular if |E0|<=u+v-2, cover up to u-1 of its edges by their row vertices and the rest by their column vertices. This is such a forbidden cover. Consequently

    |E_i| >= ab + av + bu + u + v - 1.                (1)

This applies whenever both residual families are nonempty. If equality |E0|=u+v-1 holds and u,v>=2, E0 must be a matching: if two edges share a row, choose u edges including those two and cover them by at most u-1 rows, then cover the remaining v-1 edges by their columns. The symmetric argument excludes shared columns. For this matching, every F0 meets at least v of its rows, every G0 at least u of its columns, and their traces include every v-subset and u-subset respectively (avoid each prescribed u-1 or v-1 subset by the transversal definition).

## 2. The ten-transition replacement theorem

At i=1 or n the label relation is already a rectangle (one side is a singleton). At every other label i, F contains {0} from the empty prefix and {i-1} from the prefix 1,...,i-1: the only reachable cut below i for this prefix is i-1. G contains {i} from suffix i+1,...,n: the only eligible start cut at least i is i. These paths exist because the full word is accepted, and the cut inequalities force all consecutive internal cuts. Hence a>=2,b>=1.

If |E_i|<tau(F)tau(G), then u,v>=2 as above, and (1) gives

    |E_i| >= 2 + 2*2 + 1*2 + 2+2-1 = 11.

**Every label with at most ten transitions is therefore locally rectangularizable without increasing its cost.** Moreover the only possible obstruction with at most twelve transitions has exactly eleven, a=2,b=1,u=v=2, and E0 a three-edge matching. Indeed increasing a, b, u or v from these minima increases the right-hand side of (1) by at least two; in the minimum profile the optimal rectangle has (2+2)(1+2)=12 edges, so a cost obstruction with this profile needs |E_i|<12.

If an NFA has at most ten transitions per label, apply the replacement to each label in turn, computing the current prefix/suffix families anew. Other labels are unchanged, the language stays valid, and no label's count increases. At the end it is rectangular. There is no assumption that the original families stay unchanged.

## 3. Exact rectangular bound (recap)

For a rectangular NFA let A_i be its destination set and C_i its source set minus {0}. All A_i are nonempty, 0 is a source for every label, A_i and C_i are disjoint, and A_i intersects C_j for i<j by acceptance of the word i,j. Its cost is sum |A_i|(|C_i|+1).

The [exact rectangular theorem](rectangular-exact-agent16.md) shows that the profiles (a_i,c_i)=(|A_i|,|C_i|) admit a binary prefix-free code with these counts of ones and zeros. For completeness, pad each pair to fixed sizes r,s using fresh complementary dummy subsets. The uniform skew two-families bound follows by wedging Vandermonde vectors in dimension r+s: the matrix of wedge products is triangular with nonzero diagonal, so at most binom(r+s,r) pairs exist. Padding gives

    sum_{i:a_i<=r,c_i<=s} binom(r+s-a_i-c_i,r-a_i) <= binom(r+s,r).

At each depth, previously chosen prefix cylinders are disjoint; this exact inequality leaves enough strings of each profile to choose the required new codewords. Add a sufficiently long all-zero dummy codeword (all original words contain a one), form the trie and suppress unary vertices. The resulting full binary tree has n actual leaves plus the dummy, and each actual profile weakly decreases coordinatewise. Assign an internal node the cut between its left and right leaf blocks. Left-taking ancestors give destinations, right-taking ancestors and cut 0 give sources. The lowest common ancestor of successive selected labels supplies their common cut, proving acceptance. The actual leaf cost is a(c+1), the dummy cost zero.

Splitting a leaf of profile (a,c) adds weight (a+1)(c+2)-1. These weights strictly increase on both child edges of the infinite binary tree, so the n smallest weights form an ancestor-closed internal-node set and achieve the minimum possible total. Thus T(n) is the sum of the n smallest weights, with each (a+1)(c+2)-1 repeated binom(a+c,a) times.

## 4. Deletion induction: all n through 43

Let Delta(n)=T(n)-T(n-1) be the nth smallest weight, with T(0)=0. Given a valid normalized NFA, deleting label i and identifying cuts i-1 and i yields a valid NFA for n-1 labels: project all retained transitions to the order-preserving merged cuts, and every word omitting i retains an accepting path. No new non-increasing word is possible. Its transition count is at most the old count minus |E_i| (additional coincidences can only help).

Induct on n, starting at n=0. Whenever Delta(n)<=11:
* If some |E_i|>=Delta(n), delete i. By the induction hypothesis the original cost is at least T(n-1)+|E_i|>=T(n).
* Otherwise every label has at most Delta(n)-1<=10 edges, so Section 2 replaces them all without cost increase. Section 3 gives cost at least T(n).

The tree construction attains T(n). This proves equality for every n until the first weight above 11. The number of weights <=11 is exactly

    sum_{a>=0,c>=0:(a+1)(c+2)<=12} binom(a+c,a)
    = 11 + 15 + 10 + 5 + 1 + 1 = 43.

The number <=10 is 26, with sum 170 (directly evaluate the same finite sum weighted by (a+1)(c+2)-1). Therefore a(n)=170+11(n-26)=11n-116 for every 27<=n<=43:

| n | a(n) | n | a(n) |
|---:|---:|---:|---:|
|27|181|36|280|
|28|192|37|291|
|29|203|38|302|
|30|214|39|313|
|31|225|40|324|
|32|236|41|335|
|33|247|42|346|
|34|258|43|357|
|35|269|||

No SAT solver or heuristic assumption is involved. The previous formally checked LRAT lower certificates through 26 and Agent 19's rational proofs through 20 are compatible independent routes.

## 5. Additional exact structural class

If every original prefix family F_i has transversal number equal to its packing number, replace labels in descending order. At step i, its prefix family is unchanged by the preceding replacements of larger labels, so the packing argument of Section 1 applies even if the suffix family has changed. This proves T(n) as a universal lower bound for this class at every n; dually use ascending order if every suffix family has the packing property. In particular if each nonempty transition row for label i is an initial interval of legal destinations [i,q], every reachable set after a nonempty prefix ending i is an interval with left endpoint i (a union of such intervals). Restrictions to cuts below a later label remain intervals; interval hypergraphs have packing number equal to transversal number by the usual earliest-right-endpoint greedy argument. Such automata therefore cannot improve the tree bound at any n. This is a lower bound for the class, not an assertion that the same interval restriction attains T(n).

Also, if the neighborhoods of rows in each E_i are linearly ordered by inclusion (chain bipartite graph), there is a rectangle SUBSET of E_i preserving every prefix/suffix product. Choose a prefix member whose largest row neighborhood is minimal by inclusion, say A; A hits all suffix members. Take B to be rows with neighborhood containing A. Every prefix member meets B, so B x A works and is a subset. This proves all-n lower bound for these NFAs as well, by successive replacements (rectangles are chain graphs).

## Status

The source is el Abdalaoui, Dahmoune and Ziadi, arXiv:1301.3751v1, Conclusion (DOI 10.3233/FI-2014-1033); OEIS A129403 public entries retrieved 2026-12-01 list the prior single-start exact sequence through 12. The 24-vs-25 actual local obstruction in the preceding rectangular manuscript remains valid; there is no general rectangularization theorem here. Delta(44)=12, so the simple induction stops at 43. Any first counterexample at n=44 must have a nonrectifiable 11-edge label with the precise singleton and matching structure of Section 2, and no deletion whose loss reaches 12. Exploiting this structure is the next proof obligation. Independent review and comprehensive novelty adjudication pending. No new verified original-problem count.
