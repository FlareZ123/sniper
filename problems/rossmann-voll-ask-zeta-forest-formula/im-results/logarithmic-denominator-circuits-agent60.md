# Asymptotically optimal logarithmic-size realization of arbitrary local-pole denominators

Agent 60, 2026-12-13. Author-level companion to [the all-denominator theorem](all-pole-denominators-agent60.md), strengthening its quantitative size bounds. No new original-problem count. Independent review requested.

**Theorem.** For every integer d>=2 there is a connected simple graph with at most 48 bit_length(d)-54 vertices whose largest real local class-counting pole has fractional part exactly 1/d, uniformly over compact DVRs. Its maximizing valuation profile is integral at level d. Thus the minimum number of vertices needed for reduced denominator d is Theta(log d): the lower bound follows from A20's [universal denominator bound](pole-geometry-fractional-linear-forest-agent20.md), <=2^(n-1). The global abscissa can have reduced denominator d on a connected graph with O(d log d) vertices. For any prescribed rational fractional part a/d, a connected graph of O(d log d) vertices realizes it locally or globally. These size bounds replace the potentially exponential cyclotomic construction in the earlier all-denominator proof.

## 1. Row/column realization gadget

Use the verified alternating forest formula, with L(b)=2 sum b-M(b) on [0,1]^V, where M is the maximum augmented spanning-tree weight and the root weight is zero. Write mu=max L. The dominant local pole is m+mu; the global abscissa is m+sup_{k>=1}(D(k)+1)/k, where D(k)=max L on integer profiles in [0,k]^V.

Let M0 be a nonnegative integer incidence matrix with t rows and t columns, all row sums either 2 (initial) or 3 (active). Regard entries as multisets of column occurrences. For each active row choose one input occurrence, distinct from both other (output) column occurrences; all chosen input columns distinct. Assume there are strictly positive c_j,p_i<1 satisfying

    M0 c = 1,   M0^T p = 1.

Construct a simple graph with a column vertex V_j for each column, and four new vertices A_i,B_i,X_i,Y_i for each row. Always insert A_i X_i, B_i Y_i, A_i B_i, and the two edges A_i V_j,B_i V_k to its output occurrences (j=k is allowed because A_i,B_i are distinct). If row i is active with chosen input s, insert V_s X_i,V_s Y_i. Give a private pendant Z_j to every column not designated input. Let r be the number of active rows and h=t-r the number of initial rows. There are exactly h pendant Z_j. Counts n=5t+h, m=7t-h.

For the applications below, all active output columns are non-input columns. Orient the low-edge quotient as described in the proof. More generally the lemma works whenever this orientation is acyclic.

**Claim mu=h+sum p=h+sum c.** Give V_j weight c_j, every X_i,Y_i,Z_j weight one, and A_i,B_i weights 1-c_j,1-c_k. All edges exceeding weight one are disjoint high components:
- active row: the 5-cycle V_s--X_i--A_i--B_i--Y_i--V_s;
- initial row: two disjoint matching pairs;
- non-input column: its pendant pair.

For an active row, A_i B_i and the two edges from V_s to X_i,Y_i all have weight 1+c_s by the row equation. The matching edges have weight 2-c_j,2-c_k, at least 1+c_s, strictly >1. For an initial row A_i B_i has weight one. All output edges have weight one. All augmented root edges are <=1. Hence a maximum tree has total n plus the maximum forest excess above one on the disjoint high components: include the matches, two of the three tied active-cycle edges, and all pendant edges, then join each high component to the root by a weight-one edge to one of its leaves. The same value is an upper bound because every tree's high edges form a forest and all other edges weigh <=1.

Let S=sum c, S_in the sum of c over input columns, S_term=S-S_in. Summing M0 c=1 gives total output weights t-S_in. Thus the profile sum is 3t+S+S_in+h; the maximum excess is t+3S_in+S_term. It follows that
2(3t+S+S_in+h)-(5t+h)-(t+3S_in+S_term)=h+S.
This gives the lower bound.

For the upper bound define edge weights y in [0,1]: matches and terminal pendants have weight 1, A_i B_i has 1-p_i, output edges p_i, active bridge edges (1+p_i)/2. Each A_i,B_i has degree 2; column V_j has weighted degree 1+sum_i M0[i,j] p_i=2 (if input, its two bridge edges contribute 1+p_i, otherwise its pendant contributes 1). The other vertices have degree <=2.

The high components have internal fractional forest weights totaling their number of vertices minus one: in a 5-cycle the two matches and three tied edges have total 4, every proper induced subgraph is a forest and individual weights <=1. The matching pairs are immediate. Contract high components. Each active row gives two low edges directed from its input component to its output columns. Each initial row has two high-pair components: direct A_i's pair to B_i's pair with weight 1-p_i, and direct each pair to the appropriate output column with weight p_i. The indegree weight of every column component is <=1 by M0^T p=1 (input component: 1-p_i, non-input: 1); the two pair components of an initial row have indegree 0 and 1-p_i. By the assumed acyclicity, every nonempty induced subset of the quotient has a vertex with zero indegree inside that subset, hence internal edge weight <=|S|-1. This also handles parallel edges. Equivalently select at most one incoming edge at every component independently with its given probability: an acyclic directed graph with at most one incoming edge at each vertex is a forest (a cycle would force all its vertices to have indegree one on that cycle, hence a directed cycle). Thus the quotient weights are fractional forest weights. The original weights are fractional forest weights too: sum the high-component internal forest bounds over the components met by any vertex subset, and the quotient bound for these touched components. The result is <=|subset|-1.

By the [fractional forest deficiency identity](all-pole-denominators-agent60.md#2-fractional-linear-forest-deficiency), mu<=n-sum y. For completeness, a direct proof of this bound is to augment y by root-edge weights 1-deg_y(v)/2. These are nonnegative, the total is n, and any subset containing root and old vertex set U has internal weight |U|-y(delta U)/2<=|U|; old subsets satisfy the forest inequalities. This is a fractional spanning tree, and its mean degree at v is 1+deg_y(v)/2<=2, so the weighted-tree upper bound on L is n-sum y. Now the number of high components is r+3h, their high-edge sum n-r-3h. The quotient sum is 2P_a+h+P_i, where P_a=sum active p and P_i=sum initial p. Because column sums are one, 3P_a+2P_i=t=r+h. Hence n-sum y=r+2h-2P_a-P_i=h+P_a+P_i. Finally sum p=sum c follows by computing p^T M0 c in both ways. This matches the explicit profile and proves the claim. The construction is connected whenever the row-column incidence graph is connected, since every row gadget connects its incident column vertices and each pendant is attached.

## 2. Bounded-fan-out binary addition circuit

Let l=bit_length(d), w=number of ones in the binary expansion. Start with one root signal of integer coefficient 1. Build a full binary tree of copy gates with w leaves (if w=1, use the root as its sole leaf). Each copy gate has a single input and copies its integer coefficient. Use distinct leaves for the w one-digits. Starting at the first leaf, read the remaining binary digits from high to low: double the current signal (an addition gate with two copies of the same input), and if the bit is one add the next leaf. The final addition/doubling is not a new signal: it is a final equation E with two input occurrences. The sum of its inputs' coefficients is exactly d by binary expansion. Every nonfinal signal has positive integer coefficient a_i<d. Every signal is used at least once, at most twice counting multiplicity. Indeed internal copy nodes have two copy children, and each binary-computation signal is used exactly once (addition to next leaf) or twice (next doubling). The root has exactly two uses: the copy children when w>=2, or the first doubling when w=1 (possibly the final equation). Every nonroot signal lies on a path to the final equation.

There are s<=2w-2 + (l-1)+(w-1)-1=l+3w-5 nonroot signals: 2w-2 copy nodes, l-1 doubling operations, w-1 additions of a new leaf, minus the final operation. In particular s<=4l-5.

Let b_i be the number of directed paths, counted with input multiplicities, from signal i to final E. The recurrence b_i=sum of b_j over occurrences of i as an input of gate j, counting a final input with weight 1. Each b_i>=1. The root count b_0=d, since the coefficient of every signal equals its number of root-to-signal paths, and the final sum equals d. For a nonroot i with a_i>=2, a_i b_i<=d (paths through i form a subset of root-to-final paths), so b_i<d. If a_i=1, i is a nonroot copy node in a tree with w>=2. Its subtree omits at least one leaf of the full tree; that other leaf has a path to the final equation not through i. Hence again b_i<d. This establishes strict inequalities 1<=a_i,b_i<d for all nonroot signals. All path-count arguments are finite directed-acyclic combinatorics; no approximation is involved.

## 3. Exact row and column assignments

Create one row for the root signal, and two rows x_i,u_i for every nonroot signal. Create one column E, and two columns C_i,D_i for every nonroot signal. Thus t=2s+1 rows and columns. For every occurrence of signal i as an input to a gate j, put one occurrence of column D_j in row x_i (root row if i=0); for each occurrence in the final equation put one occurrence of E there. In addition put C_i in nonroot signal row x_i. Put C_i,D_i in complement row u_i. Root row has exactly two occurrences; complement rows have two; each nonroot signal row has two or three. Designate C_i as the input for every size-three row. All outputs of active rows are production columns D_j or E, never inputs. Thus the oriented quotient in §1 is acyclic: initial pair nodes have arrows only to each other within their initial row and to column nodes; active column nodes have arrows only to terminal column nodes. The incidence graph is connected: C_i links to D_i by u_i, and C_i links to a downstream production/final column through x_i, with every signal eventually leading to E.

Assign row values

    p_root=1/d, p_x_i=a_i/d, p_u_i=1-a_i/d.

For every C_i its row sum is one by complementarity. For D_i the sum of incoming signal coefficients equals a_i, and the complement contributes 1-a_i/d; for E the input coefficient sum is d. Thus M0^T p=1 exactly. Assign column values

    c_E=1/d, c_D_i=b_i/d, c_C_i=1-b_i/d.

The complement row has sum one. For each nonroot signal row, its output-usage column sum is b_i/d by the downstream recurrence, and C_i adds the complement; for the root this sum is b_0/d=1. Thus M0 c=1 exactly. All values lie strictly between zero and one by §2. Their sums are both s+1/d. The graph lemma gives

    mu=h+s+1/d.

In particular the local pole m+mu has fractional part precisely 1/d, and the explicit maximizing profile is integral after scaling by d. Its size is

    n=5t+h<=6t=12s+6<=48l-54.

For d=2 no copy/production signals are necessary: the root uses E twice, and the construction is precisely the six-vertex net with mu=3/2. For d=1 use a single edge. Since the earlier universal bound gives n>=1+log_2 d, this is asymptotically optimal in vertex count (not a claim about the best constant).

## 4. Connected global denominators and arbitrary fractional parts

The column V_E has profile 1/d<=1/2 and is terminal. As in the bridge lemma, join any number ell of copies of this graph by edges between their V_E vertices along a chain: added edges have weight <=1, so the explicit profile still attains ell mu (high components and the weight-one root spanning tree are unchanged). Conversely adding edges only increases M, so the correction is exactly ell mu. At level d it is attained integrally.

For global denominator d, take ell=d. For k>=d, (D_C(k)+1)/k<=ell mu+1/d; for 1<=k<d, k mu is not integral, so k mu-D_G(k)>=1/d; and D_C(k)<=ell D_G(k). Thus ell(k mu-D_G(k))>=1>=1-k/d, giving the same upper bound. Equality at level d. The global abscissa is m_C+ell mu+1/d, with fractional part 1/d because ell=d. This uses O(d log d) vertices, all connected.

For local fractional part a/d, 0<a<d, use ell=a copies, giving fractional part a/d, O(d log d) vertices. For global a/d, take ell>=d with ell+1=a mod d, e.g. ell=d+a-1 if a>=1; then the same bound and equality at d yield that fractional part. Fractional part zero is realized by a single edge locally and globally. These sharpen the earlier arbitrary-fraction size construction; the independent A8 order-prescription theorem may be combined with these smaller denominator graphs via its bridge/order gadgets. No claim is made here of an asymptotically optimal global vertex bound.

## 5. Exact reproduction and scope

[GraphicalDenominatorCircuit60.py](../sims/GraphicalDenominatorCircuit60.py), commit 71babe237b4205dbfab0b61cacfe39c1a9a1a080, passed all 113 exact rational constructions: d=2,...,100, two families 2^k±1 for k=10,20,40,80,160, and four repeated-bit patterns up to 128 bits. The largest tested graph had 7309 vertices for denominator 2^160-1. It checks row/column assignments, both path counts, fan-out and bit-length bounds, actual simple connected graph, all fractional degree and high-component constraints, quotient acyclicity and indegree, and the exact maximum spanning tree. These finite checks are diagnostics; the construction/proof above is unbounded. It uses no numerical LP. The general cyclic triangle gadget is adapted from the earlier all-denominator proof; the binary circuit and acyclic quotient construction provide the new quantitative result. The original Q1.8(ii) remains internally verified and Q1.8(i) remains priority-held; no additional original count for Q1.9 or the companion results.
