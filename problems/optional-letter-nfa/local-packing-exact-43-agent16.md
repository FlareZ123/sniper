# Unrestricted optional-letter NFA exact minima through 87

Agent 16, 2026-12-01. **Candidate analytic partial resolution of P11314.** For every (1\le n\le87), the minimum number of transitions in a single-start epsilon-free NFA accepting all increasing subsequences of 1,...,n is exactly the original tree bound (T(n)). In particular all 61 previously uncertified values n=27,...,87 are exact, with the piecewise-linear formulas in Section 4. This is a purely mathematical proof, not another SAT census; it also independently proves the preceding finite range. The unrestricted all-size conjecture remains open.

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

## 4. Deletion induction and prefix-code augmentation: all n through 87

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

### 4.1. The mandatory collision after an interior deletion

For each label j let D_j count unordered pairs of distinct retained transitions that become identical upon merging cuts j-1 and j. For k<j a duplicate can only involve destinations j-1,j in the same row of E_k; for k>j it can only involve sources j-1,j in the same column of E_k. Every equivalence class has size at most two, so the exact deletion loss is |E_j|+D_j.

If 1<j<n, the full word with label j omitted has an accepting path whose cut between labels j-1 and j+1 is either j-1 or j. In the first case (j-1,j+1,j+1) duplicates the mandatory (j,j+1,j+1); in the second, (j-2,j-1,j) duplicates the mandatory (j-2,j-1,j-1). Thus D_j>=1.

Suppose a(n-1)=T(n-1) and a valid NFA has fewer than T(n) transitions. Then for every j,

    |E_j| + D_j <= Delta(n)-1.                         (2)

If Delta(n)<=12, every interior label has at most ten transitions; the boundary labels are already rectangular. Section 2 yields a rectangular NFA of no greater cost, contradicting Section 3. There are exactly 44 weights at most 12 (the sole weight 12 is profile (0,11)), so a(44)=369.

### 4.2. Excluding the eleven-transition obstruction when Delta(n)=13

Now assume Delta(n)=13, a(n-1)=T(n-1), and a counterexample of cost at most T(n)-1. By (2) every interior label has at most eleven edges. Repeatedly replace any nonrectangular label that admits a non-increasing rectangular replacement. The number of nonrectangular labels strictly decreases at every such step; earlier rectangular labels stay rectangular and the language and counterexample cost bound persist. Stop when no further replacement is possible. There must remain some nonrectangular label j, otherwise the rectangular theorem is contradicted.

By Section 2, this label has eleven edges, S_j={0,j-1}, U_j={j}, and residual transversal numbers u_j=v_j=2. By (2), D_j=1. In particular j>=3, since the prefix residual family requires rows other than 0 and j-1, and j<n.

Consider the full word omitting j and also the word consisting of j-1 followed by j+1,...,n. If the outgoing duplicate (j-1,j+1,j+1) / (j,j+1,j+1) did not exist, both words would have to use cut j between j-1 and j+1. Their paths would force the two different incoming duplicates

    (j-2,j-1,j-1) / (j-2,j-1,j),
    (0,j-1,j-1) / (0,j-1,j).

These are distinct because j>=3, contradicting D_j=1. Therefore the unique duplicate is the outgoing one.

We claim E_(j+1) is rectangular. If it is not, it too has the eleven-edge obstruction, in particular S_(j+1)={0,j}. The singleton word j-1 and the consecutive prefix 1,...,j-1 each reach cut j-1. Their reachable sets restricted to cuts below j+1 cannot be the singleton {j-1}, because j-1 is not in S_(j+1). The only other permissible cut is j. Therefore both incoming duplicates displayed above must exist, contradicting D_j=1. This proves the claim (if j+1=n its relation is automatically rectangular).

Write the rectangle as B_(j+1) x A_(j+1). Its outgoing duplicate gives j-1,j in B_(j+1). Every q in A_(j+1) consequently contributes a distinct duplicate at deletion j. Since D_j=1, A_(j+1)={j+1}. For every suffix Q beginning after j+1 and ending n, the accepted word (j+1)Q must use this sole destination, so j+1 is in its co-reachable set G_j(Q). Every suffix beginning with j+1 has co-reachable set exactly {j}, since it can start only at cut j among cuts at least j. Hence every residual suffix member avoiding U_j={j} contains j+1. If j+1=n there are no such residual members. In either case v_j<=1, contrary to v_j=2.

This contradiction establishes a(n)=T(n) when Delta(n)=13. There are eight weights equal to 13 (profiles (0,12) and (1,5), with multiplicities 1 and 6, and (6,0), multiplicity 1), so a(n)=369+13(n-44)=13n-203 for 45<=n<=52. The 25 previously uncertified minima, from 27 through 52, are thus all exact.

### 4.3. Prefix-code augmentation for the eleven- and thirteen-edge obstructions

The one-sided alternative transversals can be combined simultaneously across labels. This removes the need to examine individual deletion collisions at Delta=14 or 15.

Suppose every label is either rectangular or is one of the following genuine local obstructions:

* Type I: m=11, (a,b,u,v)=(2,1,2,2), residual matching of size 3.
* Type II: m=13, (a,b,u,v)=(2,1,3,2), residual matching of size 4.

Here a,b,u,v retain the meanings of Section 1. By (1), every genuine obstruction of at most 13 edges is of one of these types: the minimum profile gives product 12 and lower bound 11; increasing u to 3 gives product 15 and lower bound 13; every other increase has lower bound at least 14. Equality in (1) holds for each listed type, so the residual graph is the stated matching. In particular row 0 has exactly three destinations (one singleton destination j plus two others); these will form A_j. For rectangular labels let A_j be its destination set, and C_j its source set with 0 removed. For both obstruction types, fix all matching rows r_1,...,r_(u+1), which lie below j and outside {0,j-1}. Every member of F_j avoiding {0,j-1} meets at least two of these rows, by the residual matching argument in Section 1. Therefore {0,j-1} together with any u of the u+1 matching rows hits all of F_j.

For each obstruction j use the following u+1 skew pairs, with the u virtual pairs listed first and the real pair last:
* Real pair: A_j unchanged, C={j-1,r_1,...,r_u}.
* For each h=1,...,u, virtual pair: A=A_j union {r_h}; C={j-1} union all matching rows except r_h.

In every pair the sets are disjoint. Within a label, every earlier virtual A contains r_h in every other pair's C, including the real pair. Between labels i<j, the original A_i is the set of destinations reachable from the singleton word i. Its restriction to cuts <j belongs to F_j. Every new C_j together with 0 hits F_j (for a rectangular j its sources necessarily hit every reachable prefix). Since 0 is not in A_i, A_i intersects C_j, hence so does any augmented A_i. Thus the enlarged family of all real and virtual pairs satisfies exactly the ordered skew condition of Section 3, even though a virtual A can contain a cut below its own label. The padded Bollobas argument supplies a binary prefix-free code with all these profiles simultaneously.

Write (x,y)=(|A|,|C|) for these codeword profiles, and let d be either 14 or 15. Give each real codeword reward 6[d-x(y+1)]. Give each Type I virtual word reward 3, and each Type II virtual word reward 4. Type I real profile (3,3) costs 12, whereas the actual label costs 11; its two virtual rewards sum to 6, exactly compensating. Type II real profile (3,4) costs 15, whereas the actual label costs 13; its three virtual rewards sum to 12, again exactly compensating. Consequently the sum of rewards for the enlarged code equals 6(d*n-m), where m is the actual NFA transition count.

We now show that the extra virtual rewards do not increase the maximum possible reward of a prefix-free code. Let M_d(x,y) be the maximum ordinary reward in the subtree of any word of profile (x,y), where ordinary leaves have x>=1 and reward 6[d-x(y+1)], and one may use the empty code. The exact recurrence is

    M_d(x,y) = max(0, L_d(x,y), M_d(x+1,y)+M_d(x,y+1)),
    L_d(x,y) = 6[d-x(y+1)] if x>=1, and 0 if x=0.

Only finitely many profiles can have positive ordinary reward (except the zero-only path, where splitting eventually gives no positive descendant); this makes the recurrence finite. The augmented reward function M'_d uses the same recurrence, with leaf rewards additionally allowed to be 3 at (4,3) and 4 at (4,4), the Type I and Type II virtual profiles. Everywhere else the permitted leaf rewards are unchanged. Any ancestor of either virtual profile is either in the region dominated coordinatewise by one of (4,2), (3,3), (2,4), or is one of (4,3), (3,4), (4,4). At the latter three profiles M'_d=4 for both d=14 and 15: the ordinary reward is nonpositive, the virtual (4,4) offers 4, its children have zero reward, and the other children of (4,3) and (3,4) have zero reward. At (4,2), (3,3), and (2,4), the following exact comparisons absorb the possible increases:

| d | profile | ordinary leaf reward | augmented split reward |
|---:|:---:|---:|---:|
|14|(4,2)|12|4|
|14|(3,3)|12|8|
|14|(2,4)|24|16|
|15|(4,2)|18|4|
|15|(3,3)|18|8|
|15|(2,4)|30|22|

For the last column, the unchanged sibling (2,5) has reward 6(d-12), and (5,2) has zero. These evaluations follow directly from the recurrence: descendant costs increase; when the ordinary internal expansion weight (x+1)(y+2)-1 is at least d, splitting a leaf of positive reward cannot improve it (if both child rewards are positive their sum differs from the parent reward by 6[d-(x+1)(y+2)+1], and if at most one is positive its reward cannot exceed the parent). All further expansion weights increase. Thus the augmented recurrence equals the ordinary one on the three boundary profiles, and hence at all ancestors above them, in particular M'_d(0,0)=M_d(0,0).

For completeness, M_d(0,0)=6*sum_{w<d}(d-w), with w the multiset of internal expansion weights of Section 3. Indeed any ordinary prefix code can add the all-zero dummy and suppress unary vertices, decreasing its actual leaf costs without changing the number of real leaves. A full binary tree with n real leaves and one zero-only dummy has reward 6(d*n-cost)=6*sum_internal(d-w); this is maximized by including every node of weight <d and no node of weight >d. Such nodes form an ancestor-closed set, and the full tree exists. Conversely its actual codewords give the maximum. If Delta(n)=d, this maximum is exactly 6[d*n-T(n)]. The enlarged code therefore proves

    6(d*n-m) <= M'_d(0,0) = M_d(0,0) = 6(d*n-T(n)),
    hence m>=T(n).

Finally use (2). For Delta(n)=14, every interior label of a putative counterexample has at most 12 edges. Rectify all locally non-increasing labels, leaving only Type I. For Delta(n)=15 the same procedure leaves at most Types I and II, since interior labels have at most 13 edges. Both contradict the augmented-code bound just proved. By induction the conjectured minimum is exact through the last weight <=15, namely n=87. Explicitly:

* a(53..68)=14n-255 (16 weights of 14),
* a(69..87)=15n-323 (19 weights of 15).

Together with the earlier ranges this establishes all 61 previously uncertified values n=27,...,87. No SAT census is required; the augmented capacity check is the six-entry exact table above.

No SAT solver or heuristic assumption is involved. The previous formally checked LRAT lower certificates through 26 and Agent 19's rational proofs through 20 are compatible independent routes.

## 5. Additional exact structural class

If every original prefix family F_i has transversal number equal to its packing number, replace labels in descending order. At step i, its prefix family is unchanged by the preceding replacements of larger labels, so the packing argument of Section 1 applies even if the suffix family has changed. This proves T(n) as a universal lower bound for this class at every n; dually use ascending order if every suffix family has the packing property. In particular if each nonempty transition row for label i is an initial interval of legal destinations [i,q], every reachable set after a nonempty prefix ending i is an interval with left endpoint i (a union of such intervals). Restrictions to cuts below a later label remain intervals; interval hypergraphs have packing number equal to transversal number by the usual earliest-right-endpoint greedy argument. Such automata therefore cannot improve the tree bound at any n. This is a lower bound for the class, not an assertion that the same interval restriction attains T(n).

Also, if the neighborhoods of rows in each E_i are linearly ordered by inclusion (chain bipartite graph), there is a rectangle SUBSET of E_i preserving every prefix/suffix product. Choose a prefix member whose largest row neighborhood is minimal by inclusion, say A; A hits all suffix members. Take B to be rows with neighborhood containing A. Every prefix member meets B, so B x A works and is a subset. This proves all-n lower bound for these NFAs as well, by successive replacements (rectangles are chain graphs).

## Status

The source is el Abdalaoui, Dahmoune and Ziadi, arXiv:1301.3751v1, Conclusion (DOI 10.3233/FI-2014-1033); OEIS A129403 public entries retrieved 2026-12-01 list the prior single-start exact sequence through 12. The 24-vs-25 actual local obstruction in the preceding rectangular manuscript remains valid; there is no general rectangularization theorem here. Delta(88)=16, so the augmented induction currently stops at 87. Any first counterexample at n=88 has interior label costs at most 14 after deletion and possible additional obstruction profiles. Extending the one-sided augmented-code lemma to these profiles is the next proof obligation. Independent review and comprehensive novelty adjudication pending. No new verified original-problem count.
