# Unrestricted optional-letter NFA exact minima through 707

Agent 16, 2026-12-01. **Candidate analytic partial resolution of P11314.** For every (1\le n\le707), the minimum number of transitions in a single-start epsilon-free NFA accepting all increasing subsequences of 1,...,n is exactly the original tree bound (T(n)). In particular all 681 previously uncertified values n=27,...,707 are exact, with the piecewise-linear formulas in Section 4. This is an analytic proof with exact rational profile capacity certificates for the larger increments, not another SAT census; it also independently proves the preceding finite range. The unrestricted all-size conjecture remains open.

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

## 4. Deletion induction and prefix-code augmentation: all n through 166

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

### 4.4. General two-sided context augmentation; exact through 166

We strengthen the code method to handle *every* obstruction profile below the next four deletion increments, including residual graphs that are not matchings.

**Degree caps in a minimum NFA.** Choose a globally minimum valid NFA. A row of any E_j can be replaced by a minimum transversal of G_j, while preserving all words: any word whose accepting path used that row has a prefix reaching that row, and the new transversal has a destination admitting the word's suffix. The other words are unchanged. Dually any column can be replaced by a minimum transversal of F_j. Therefore every row has degree at most tau(G_j), and every column degree at most tau(F_j). A singleton row necessarily has degree at least tau(G_j), and a singleton column at least tau(F_j), so these bounds are equalities. In particular the row-0 destination set A and the column-j source set B have sizes b+v and a+u, respectively. If the NFA has been simplified by non-increasing rectangular replacements it is still globally minimum.

Consequently any remaining local obstruction has parameters

    a>=2, b>=1, u,v>=2,
    u+v-1 <= e < uv,
    m_j = ab+av+bu+e,

where e is the number of residual edges. Indeed singleton rows and columns account for exactly ab+av+bu edges; the lower bound on e is Section 1, and m_j<tau(F_j)tau(G_j) gives e<uv. For a putative counterexample at increment d=Delta(n) with the previous exact minimum known, interior deletion gives m_j<=d-2.

**Context pairs.** For any prefix P ending with label i, let A(P) be its full reachable set of cuts after reading P. For any suffix Q beginning with j and ending with n, let B(Q) be the full co-reachable set of cuts before reading Q. If i<j, their intersection is nonempty: the word PQ is increasing and accepted. All A(P) lie at cuts >=i; all B(Q) at cuts <j. Within label j, take any such A(P) and B(Q) and remove 0 from B(Q). They are disjoint, and the resulting pairs at distinct labels always satisfy the skew condition. The anchor A_j from row 0 is A(j); B_j from column j is B(j,j+1,...,n). This formulation permits simultaneous augmentation on both sides, using actual contexts rather than arbitrary alternative transversals.

**Matching residual graph, e=u+v-1.** Section 1 implies a matching on u+v-1 residual rows and columns. For every choice of v matching rows, choose F in F0 avoiding the other u-1 matching rows; tau(F0)=u ensures such F exists. Its trace must consist of exactly the chosen v rows: otherwise its residual neighbor set has size <v and cannot hit G0. Reading j after that prefix has reachable set exactly U plus the corresponding v matching columns. All U are reached (each singleton column must hit F), and all other edges from F to residual destinations are in the matching. Similarly every u-subset of the matching rows, together with S, is an actual co-reachable set before some suffix beginning j.

Put x=b+v and y=a-1+u. Partition the assignments on the matching columns having at least v ones by the prefix ending at the v-th one in a fixed order of these columns. If that prefix has t zeros, there are binom(v+t-1,t) choices, 0<=t<=u-1. Partition assignments on the matching rows having at least u zeros by the prefix ending at the u-th zero; if there are s ones, the multiplicity is binom(u+s-1,s), 0<=s<=v-1. Combine one prefix of each kind with mandatory ones on U and zeros on S minus {0}. Each combined pair contains a true reachable A and true co-reachable B minus {0}; the extra constraints preserve the cross-label intersections and own disjointness. Within the label order the two-prefix choices lexicographically with one preceding zero. Distinct choices differ at a fixed bit of the first differing prefix, so an earlier A intersects a later C. Thus there are the following augmented profiles, with the displayed multiplicities:

    (x+s,y+t),   binom(u+s-1,s)*binom(v+t-1,t),
    0<=s<v, 0<=t<u.                                   (3)

**Arbitrary residual graph, e<uv.** Among the u residual rows of anchor B_j, at least one r has residual degree <v, since the total residual edge count is <uv. Dually among the v residual columns of anchor A_j, choose q with residual degree <u. The residual graph has at least u nonisolated rows and v nonisolated columns, since each residual context image or preimage must be a transversal of the opposite family.

Select v-1 distinct nonisolated residual columns including all neighbors of r. Since tau(G0)=v, some G in G0 avoids them. The true co-reachable set B' before the suffix j followed by the suffix for G excludes r, contains S, and has at most e-v+1 residual rows: the chosen v-1 columns account for at least v-1 distinct edges, and G avoids them. Similarly choose u-1 nonisolated rows containing all neighbors of q, and choose F in F0 avoiding them. Its true reachable set A' after reading j excludes q, contains U, and has at most e-u+1 residual columns.

Form four pairs, writing C=B_j minus {0}, C'=B' minus {0}:

    (A_j, C), (A', C union {q}),
    (A_j union {r}, C'), (A' union {r}, C' union {q}).

Each contains a true context pair; own disjointness follows from A' excluding q and C' excluding r, and the row/column cut separation. The four choices prescribe all four assignments on r and q, so lexicographic order (ones before zeros) gives the skew condition within label j. With X=b+e-u+1 and Y=a+e-v, pad individual sets with distinct fresh elements as necessary to reach profiles

    (x,y), (X,y+1), (x+1,Y), (X+1,Y+1).              (4)

Padding preserves own disjointness and all cross intersections. Formula (4) is valid whether or not the graph is a matching; we use the stronger (3) at equality.

**Exact rational capacity certificates.** For each d define a nonnegative function P_d(x,y) on nonnegative profiles, satisfying

    P_d(x,y) >= d-x(y+1) for x>=1,
    P_d(x,y) >= P_d(x+1,y)+P_d(x,y+1).

Such a function bounds the total price of any prefix-free code by P_d(0,0), by repeatedly bounding the sum of child subtrees. For a rectangular label its single profile contributes at least d-m_j. For an obstruction use the augmented profiles (3) or (4); we require their total price to be at least d-m_j. Since all augmented pairs jointly satisfy skew intersections, the same prefix-code realization as in Section 3 applies.

Here are sparse exact certificates for d=16,...,19. Set all omitted bonuses beta_d(x,y)=0, and recursively take

    P_d(x,y)=max(0, L_d(x,y), beta_d(x,y),
                        P_d(x+1,y)+P_d(x,y+1)),
    L_d(x,y)=d-x(y+1) for x>=1, else 0.

Values beyond x>d+1 or y>d+1 are zero; all ordinary leaf rewards there are nonpositive and all bonuses lie inside. The nonzero bonuses are:

| d | (x,y): bonus |
|---:|:---|
|16|(4,5): 1|
|17|(4,3): 2; (4,5): 1/2|
|18|(3,5): 2; (4,3): 3; (4,5): 1/2|
|19|(3,5): 2; (4,4): 2; (4,6): 1/2; (5,4): 1/2|

The self-contained [exact rational checker](check-augmented-capacity-agent16.py) checks every parameter tuple with a>=2,b>=1,u,v>=2, u+v-1<=e<uv and m_j=ab+av+bu+e<=d-2. The bounds on all five parameters are finite since each is at most m_j. It verifies the augmented-price inequalities for every tuple and the root equality

    P_d(0,0)=sum_{w<d}(d-w)=d*n-T(n) whenever Delta(n)=d,

where w ranges over the internal-node weight multiset. The checker requires only Python's standard-library exact integers and fractions, not an LP solver or approximate arithmetic. Its exact output is:

| d | obstruction profiles | P_d(0,0) | last n with Delta(n)=d | T(n) |
|---:|---:|---:|---:|---:|
|16|5|410|88|998|
|17|8|498|119|1525|
|18|11|617|120|1543|
|19|17|737|166|2417|

For each d, a hypothetical minimum counterexample can be simplified by non-increasing rectangular replacements until all its nonrectangular labels are genuine obstructions. All interiors satisfy m_j<=d-2 by deletion. All boundary labels are rectangular. Summing the price lower bounds over all its labels gives d*n-m, while the joint code's total price is at most P_d(0,0)=d*n-T(n). Therefore m>=T(n), a contradiction. Induction now proves all minima through n=166. In particular the additional values are a(88)=998, a(89..119)=17n-498, a(120)=1543, and a(121..166)=19n-737.

This is a finite exact arithmetic verification of 41 small obstruction-profile inequalities, combined with the analytic normalization, replacement, skew-code and context arguments. It certifies 140 previously uncertified exact values n=27,...,166; no NFA SAT census is used. It is not a proof of the unrestricted all-size conjecture. The present certificates stop before d=20, where the particular coarse four-profile capacity constraints (4) need strengthening.

No SAT solver or heuristic assumption is involved. The previous formally checked LRAT lower certificates through 26 and Agent 19's rational proofs through 20 are compatible independent routes.


### 4.5. Multi-branch augmentation: exact through 208

For residual graph H with e=u+v-1+s<uv, every set of u-1 nonisolated rows is incident to at most e-v edges: otherwise the remaining edges have fewer than v distinct columns and those columns together with the chosen rows give a forbidden split cover. Similarly every v-1 nonisolated columns are incident to at most e-u edges. There are at least u nonisolated rows and v nonisolated columns.

Let h be the number of residual rows of degree at least v. If h>=u-1, selecting u-1 of them would remove at least v(u-1)>e-v edges, impossible. Otherwise choose all h such rows and extend to u-1 nonisolated rows. Their degrees sum to at least u-1+h(v-1). Hence h<=floor(s/(v-1)). Dually at most floor(s/(u-1)) residual columns have degree at least u. This bound concerns all residual vertices, including the anchor choices even if an anchor is isolated in H.

In the notation of Section 4.4, choose k=u-floor(s/(v-1)) low-degree residual rows in the anchor B_j, and l=v-floor(s/(u-1)) low-degree residual columns in A_j. Both are positive. Denote the latter q_1,...,q_l. On the destination side use one pattern consisting of all of A_j as ones, and l more patterns: for h=1,...,l, set q_h to zero, q_1,...,q_(h-1) to one, and take as further ones the true reachable context A' avoiding q_h constructed in Section 4.4. This is possible because q_h has residual degree <u: forbid u-1 nonisolated rows containing all its neighbors, so A' contains U and at most e-u+1 residual columns. These are mutually distinguishable by a common tested bit on which they prescribe opposite values. The one-side profiles (ones,zeros) are bounded coordinatewise by

    (x,0), (X+h,1) for h=0,...,l-1,

with x=b+v and X=b+e-u+1. Dually for the k low-degree anchor rows, take the anchor B_j minus 0 as zeros, or use the true co-reachable B' excluding the first missing anchor row, with earlier tested rows zero and that row one. The one-side profiles are bounded by

    (0,y), (1,Y+h) for h=0,...,k-1,

where y=a-1+u and Y=a+e-v. The row-side and column-side variables are disjoint, so combining every pair of patterns gives mutually incompatible partial assignments with own A and C disjoint and each containing a true context. Lexicographic first-difference order gives the skew property within a label; between different labels the context intersection argument of Section 4.4 is unchanged. Pad with fresh elements to the displayed upper-bound profiles. Thus the Cartesian sum of the two multisets of one-side profiles is a valid joint augmented code. For s=0 keep the stronger matching construction (3).

Use the same nonnegative superadditive profile price recurrence as Section 4.4. The following exact rational bonuses, all other bonuses zero, suffice:

| d | (x,y): bonus |
|---:|:---|
|20|(4,4): 3; (4,8): 1/2; (6,4): 1/2|
|21|(3,6): 107/60; (4,4): 73/30; (4,7): 11/30; (4,8): 1/5; (5,3): 77/30; (6,8): 1/15; (7,8): 1/60|
|22|(4,4): 3; (4,9): 43/186; (4,10): 1/31; (5,3): 17/6; (6,7): 5/31; (7,5): 17/186; (7,10): 1/93|

The extended checker verifies all 112 new obstruction parameter tuples and root equality by exact rational arithmetic:

| d | obstruction profiles | P_d(0,0) | last n | T(n) |
|---:|---:|---:|---:|---:|
|20|25|903|195|2997|
|21|38|1098|207|3249|
|22|49|1305|208|3271|

By the same global-minimum deletion induction, a(n)=T(n) through 208, with a(167..195)=20n-903, a(196..207)=21n-1098 and a(208)=3271. The proof does not assume the transition graph is a matching. It is an exact finite verification of abstract profile inequalities, not NFA enumeration. The coarse multibranch capacity system is insufficient at d=23; this is a limitation of that lower-bound certificate, not evidence for a counterexample to the conjecture.


### 4.6. Weighted degree-partition decision trees: exact through 409

The split-cover property gives another, non-anchor-based family of simultaneous context pairs. Let H be the residual bipartite graph. Its positive row degrees form a partition of e into at least u positive parts, with sum of the largest u-1 parts at most e-v; its positive column degrees form a partition into at least v parts, with sum of the largest v-1 parts at most e-u. These necessary conditions follow from Section 4.5, and suffice for the finite check below; we need not test which pairs of partitions are jointly graphical.

On the column side take the positive-degree residual columns in any order, with respective positive weights their degrees. Query their bits, calling a one confirmed and a zero rejected. Stop successfully as soon as the total weight of all unconfirmed columns (both rejected and unqueried) is at most u-1. Indeed the union of their neighboring rows has size at most u-1. Since tau(F0)=u, some F in F0 avoids that union. Reading the distinguished label j gives a true reachable context contained in U together with the confirmed columns. Use all confirmed columns as ones and rejected columns as zeros, including the mandatory b ones U. All successful stopping prefixes are mutually incompatible; discard a branch once rejected weight exceeds u-1. By the same argument on the row side, query residual rows, calling zero confirmed and one rejected, and stop successfully when unconfirmed degree weight is at most v-1. The true co-reachable context is contained in S together with the confirmed rows. Add a-1 mandatory zeros from S minus {0}.

If the column decision tree's successful leaves have profiles (x,z) (confirmed ones, rejected zeros) and the row tree's leaves have profiles (y,w) (confirmed zeros, rejected ones), combine every pair into profile

    (b+x+w, a-1+z+y).

Own disjointness and mutual incompatibility hold because row and column variables are disjoint, and the mandatory sets are outside H. Each pair contains a true context pair, so ordering by the first differing assigned bit gives a valid skew system within a label and the contextual argument works across labels. The row-side and column-side choices may independently be either a weighted stopping tree or a first-missing-anchor tree from Section 4.5, with the same mandatory-set counts. Pad the anchor patterns as before. Each of these alternatives supplies its own legitimate augmented code; for a given actual degree pair choose whichever has largest total price.

The finite calculation uses a decreasing-degree query order at d=23,24,25, and at d=26 allows each side independently to choose decreasing order, increasing order, or the multibranch anchor construction. For matching e=u+v-1 keep (3). The [exact degree-partition certificate](check-weighted-capacity-agent16.py) enumerates every admissible positive degree partition on each side, including nongraphical pairs, and counts successful stopping prefixes by an integer recurrence. It specifies sparse rational bonuses as integer multiples of 1/10000 or 1/100000, checks the price recurrence and exact root optimum as in Section 4.4, and verifies that the largest applicable augmented-price sum is at least d-m_j for every tuple and degree pair. No optimization solver is needed for the replay. The actual executed certificate results are:

| d | parameter tuples | degree-pair cases | minimum price slack | root price | last n | T(n) |
|---:|---:|---:|---:|---:|---:|---:|
|23|62|696|4603/10000|1513|313|5686|
|24|84|1383|1203/2000|1826|349|6550|
|25|115|3397|1957/50000|2175|363|6900|
|26|143|4873|4659/25000|2538|409|8096|

All 10,349 cases pass with positive slack. By the previous deletion induction this gives a(n)=T(n) through 409, including a(209..313)=23n-1513, a(314..349)=24n-1826, a(350..363)=25n-2175, and a(364..409)=26n-2538. This proof uses only degree partitions, not enumeration of residual graphs or NFAs. At d=27 the tested hybrid degree-partition price optimization did not find a root-optimal certificate; graph-specific context choices may improve it. This is not a counterexample to the original conjecture.


### 4.7. Adaptive anchor/threshold union: exact through 707

The two successful stopping mechanisms need not be used in separate trees. On the column side mark the v residual anchor destinations in the actual row-0 context A_j. Include marked degree-zero columns, if any, in the variable universe in addition to the positive-degree residual columns. The two success predicates on a partial assignment are:

* every marked variable has been confirmed one (the actual anchor context is contained in the ones);
* the total incident degree of unconfirmed positive-degree variables is at most u-1 (a true reachable context is contained in the ones by Section 4.6).

On a successful path include U among the ones. The first predicate is permanently dead after the first rejected marked bit. The second is permanently dead when rejected weight exceeds u-1. Stop if either predicate succeeds; discard if both die. Otherwise a deterministic strategy may query any still-relevant variable. Four strategies suffice for the next increments: choose anchor-first or weight-first, and choose increasing or decreasing degree order. In anchor-first mode query marked variables until that predicate dies; in weight-first mode query positive-weight variables until the weighted predicate dies, with ties preferring marked variables. If weighted is dead and anchor is alive, only marked variables are needed. Never query degree-zero marked variables after anchor death. These are valid binary decision trees: every successful leaf represents a partial assignment that contains a true context, and any distinct leaves disagree on some common queried bit. Dually the row side uses u marked residual anchor rows, confirmation zero, and unconfirmed-weight threshold v-1.

For a given positive degree partition, enumerate every possible marked subset by multiplicity at each positive degree (bounded by its multiplicity in the partition), together with enough marked zeros to reach anchor size. This includes all possible ways the real anchor can meet H. Each side's profile choices depend only on this marked/unmarked weight list. The four adaptive trees on each side are combined by the same Cartesian profile rule as in Section 4.6. For each degree-pair case first test the simpler weighted/anchor choices of Section 4.6. If those are insufficient, enumerate all marked-type pairs and test the best of the sixteen adaptive combinations (or the base alternatives). This is a finite exhaustive *overapproximation*: it does not require the degree partitions or anchor patterns to be simultaneously realizable by an NFA. All selected augmentations preserve the skew property, since within a side two leaves disagree at their first divergent query and the two sides use disjoint variables.

The [exact adaptive certificate](check-union-capacity-agent16.py) uses the same root-price recurrence and integer-scaled sparse bonuses, denominator 100000. It reuses the degree-partition enumeration in the previous checker. The executed replay verifies:

| d | parameter tuples | degree-pair cases | refined anchor-pair cases | minimum price slack | root price | last n | T(n) |
|---:|---:|---:|---:|---:|---:|---:|---:|
|27|172|7015|2428|2473/50000|2947|508|10769|
|28|216|13042|1527|1737/20000|3455|509|10797|
|29|269|23450|5330|783/100000|3964|706|16510|
|30|326|36565|10335|147/100000|4670|707|16540|

Thus a(n)=T(n) through 707. In particular a(410..508)=27n-2947, a(509)=10797, a(510..706)=29n-3964, a(707)=16540. These are analytic induction results with finite rational profile certificates; no search over NFAs and no claim of all-size resolution. Delta(708)=31 is the next proof obligation.

## 5. Additional exact structural class

If every original prefix family F_i has transversal number equal to its packing number, replace labels in descending order. At step i, its prefix family is unchanged by the preceding replacements of larger labels, so the packing argument of Section 1 applies even if the suffix family has changed. This proves T(n) as a universal lower bound for this class at every n; dually use ascending order if every suffix family has the packing property. In particular if each nonempty transition row for label i is an initial interval of legal destinations [i,q], every reachable set after a nonempty prefix ending i is an interval with left endpoint i (a union of such intervals). Restrictions to cuts below a later label remain intervals; interval hypergraphs have packing number equal to transversal number by the usual earliest-right-endpoint greedy argument. Such automata therefore cannot improve the tree bound at any n. This is a lower bound for the class, not an assertion that the same interval restriction attains T(n).

Also, if the neighborhoods of rows in each E_i are linearly ordered by inclusion (chain bipartite graph), there is a rectangle SUBSET of E_i preserving every prefix/suffix product. Choose a prefix member whose largest row neighborhood is minimal by inclusion, say A; A hits all suffix members. Take B to be rows with neighborhood containing A. Every prefix member meets B, so B x A works and is a subset. This proves all-n lower bound for these NFAs as well, by successive replacements (rectangles are chain graphs).

## Status

The source is el Abdalaoui, Dahmoune and Ziadi, arXiv:1301.3751v1, Conclusion (DOI 10.3233/FI-2014-1033); OEIS A129403 public entries retrieved 2026-12-01 list the prior single-start exact sequence through 12. The 24-vs-25 actual local obstruction in the preceding rectangular manuscript remains valid; there is no general rectangularization theorem here. Delta(708)=31, so the adaptive anchor/threshold augmented induction currently stops at 707. The next proof obligation is sharpening arbitrary-residual-graph context certificates or finding new capacity certificates for d>=31. Independent review and comprehensive novelty adjudication pending. No new verified original-problem count.
