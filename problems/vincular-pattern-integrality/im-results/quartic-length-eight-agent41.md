# Two anchors and a length-eight unrestricted quartic obstruction

Agent41, 2026-12-05, issue #4057, distinct constructive companion lane. This improves the length-nine upper bound of Agent60 (following Agent39's length-fourteen theorem). It is a complete author-level theorem, not an independent review of either the original Q7 or this new manuscript. Independent review and scoped priority remain pending; no additional original count.

## Theorem

There exists an integer-valued permutation statistic with a finite nonnegative half-integral expression in open vincular patterns of maximum length eight and at most four blocks, whose uniform mean is Theta(n^4), and which has no finite nonnegative integral open vincular expression of any length. This proves an upper bound of eight on the minimum input length of unrestricted-output failure, not sharpness.

We use a new smaller finite obstruction, with four-state variables on one side and binary variables on the other. It permits a closed-walk construction with just three ordinary value categories and two endpoint anchors. The proof uses no computational premise.

## 1. A two-by-three integer-table obstruction

Write X={00,01,10,11} for pairs of bits and let f_1(x)=x_1, f_2(x)=x_2, f_3(x)=x_1 xor x_2. For x,z in X and y=(y_1,y_2,y_3) in {0,1}^3 put

    K(x,z,y) = (1/2) sum_{u in {x,z}} sum_{j=1}^3 [f_j(u) != y_j],

where the outer sum is over the two indexed arguments, counting both even when they are equal. The six terms are nonnegative half-integral pair tables. The sum of the three features of each left argument is even, and each right bit occurs twice, so K is a nonnegative integer on every assignment.

**Lemma.** There do not exist nonnegative integer tables M_{ij}:X x {0,1}->N (i=1,2, j=1,2,3) with K(x,z,y)=sum_j M_{1j}(x,y_j)+sum_j M_{2j}(z,y_j).

Proof. K(u,u,f(u))=0 for each u, so every matching entry M_{ij}(u,f_j(u)) must be zero. Put c_j=M_{2j}(00,1). Fix x with f_j(x)=1, set z=00, and compare the assignments y=000 and y=e_j. Their K values are equal: exactly one of the two violations at column j occurs in both. All other columns are unchanged; in column j the matching entries are zero. Thus M_{1j}(x,0)=c_j whenever f_j(x)=1. With z=00,y=000 and x=01,10,11, K=1 in each case. The three resulting equations are c_2+c_3=1, c_1+c_3=1, c_1+c_2=1. They force c_1=c_2=c_3=1/2, impossible for integers. This proves the lemma; all six pairs and arbitrary nonnegative integer unary/constant contributions (which may be included in the tables) are allowed. No rank or asymptotic assumption occurs here.

## 2. A two-anchor span statistic

An open vincular pattern has positive contiguous blocks separated by unrestricted gaps, allowing zero omitted letters. For any expression, its span value on a word counts only occurrences using both endpoints. Endpoint deletion gives the unique span value from the total statistic: f(w)=F(w)-F(w without first)-F(w without last)+F(w without both) for length >=2, and f(w)=F(w) for singletons. Indeed every occurrence is uniquely assigned to its selected first/last positions; equivalently F is the sum of f over all nonempty intervals. No adjacency between surviving entries is created by deleting an endpoint.

Define f(w)=0 unless |w|>=2 and its endpoints A=w_1 and B=w_|w| satisfy A<B. The ordinary letters have three categories 0 (<A), 1 (between A and B), 2 (>B). Assign each adjacent pair a state from the following five states, using its unordered pair of categories:

    R = {01,12}, L = 11, U = 00, V = 02, W = 22.

A pair containing an endpoint anchor maps to R. The state digraph has arcs

    ell_1: R->L, ell_2: L->R;
    rho_1: R->U, rho_2: U->V, rho_3: V->W, rho_4: W->R.

Fix a shortest directed path between each ordered pair of states, empty for equal states, the unique single arc for an actual arc, with any deterministic tie rule. The digraph is strongly connected. Every consecutive triple (a,b,c) of the word traverses the path between the states of (a,b) and (b,c). Label every traversed left arc with an element of X and every right arc with a bit, as follows (the letters must be ordinary for the displayed cases; otherwise use the default label 00 or 0).

- For ell_1 and categories (d,1,1), d in {0,2}, use label ( [d=2], [b>c] ).
- For ell_2 and categories (1,1,d), d in {0,2}, use label ( [d=2], [a>b] ).
- For rho_1 and categories (1,0,0), use bit [b>c].
- For rho_2 and categories (0,0,2), use bit [a>b].
- For rho_3 and categories (0,2,2), use bit [b>c].
- For all other arc/triple combinations use the default; rho_4 is not used in the statistic.

The path concatenation is a closed walk starting and ending at R, because the first and last adjacent pairs contain endpoints. Conservation at L forces both left arc counts equal to m; conservation at U,V,W forces all four right arc counts equal to n. Counts include multiplicity, and neither m nor n need be positive or equal to each other. Let l_{i,x} be the label counts of ell_i and r_{j,b} of rho_j, j=1,2,3. Define

    2 f(w) = sum_{i=1}^2 sum_{j=1}^3 sum_{x in X,b in {0,1}}
                       l_{i,x} r_{j,b} [f_j(x) != b].

Pair the m labels on the two left arcs into an arbitrary list of m two-label records; similarly pair the n labels on the three active right arcs into n three-label records. The displayed half sum is the sum of K over all m*n record pairs. Hence f is a nonnegative integer on every word. This also follows directly by reduction modulo two of the displayed formula, using that the total feature-one count over the three features is twice the number of nonzero left labels, and that each left arc has m traversals. The Lean certificate checks the unpaired bilinear parity identity as well as closed-walk flow conservation.

## 3. Fixed positive half-integral expression of length eight

Let F(w) be the sum of f over nonempty intervals. The following explicit coefficient rule gives its open expression. For q=2,...,8, choose two triple starts i,j in slots 0,...,q-1, with 0<=i,j<=q-3 and

    {0,q-1} union {i,i+1,i+2} union {j,j+1,j+2} = {0,...,q-1}.

Require adjacent selected positions at slot edges i,i+1,j,j+1 (the indices denote the left slot of a required adjacency); no other adjacency is required. For each q-permutation p with p_0<p_{q-1}, use these endpoint values as anchors and compute the paths and labels of the two triples. Add one half the number of ordered pairs of traversed arcs (a left arc from the first triple, one of the three active right arcs from the second) whose labels mismatch at that right feature. Sum over identical pattern shapes and relative order types. All coefficients are nonnegative half-integers.

This is exactly the span formula in section 2: each pair of actual triple starts in a word determines the selected union of its six slots and the two anchors, and determines the two starts inside the union. Conversely a spanning placement of such a shape selects literal consecutive triples and the actual endpoints. Overlap, coincident triples, triples touching anchors, and zero gaps between different blocks are all included once for each ordered pair of starts. No selected position is extraneous. There are at most four blocks and at most eight selected positions. Summing span values over intervals proves the claim about F.

For a pattern of length k and r blocks, the expected number of occurrences on S_N (N>=k) is binomial(N-k+r,r)/k!, by distributing omitted letters among the r+1 gaps and using uniform relative order. Thus F has mean O(N^4). A positive length-eight four-block coefficient exists: take the ordered slot values

    A, 0a, 1a, 1b, 1c, 0c, 0b, B,

with A<B; ordinary category-0 values 0a<0b<0c<A and category-1 values A<1a<1b<1c<B. The first free triple (0a,1a,1b) has ell_1 label 00, and the second (1c,0c,0b) has rho_1 bit 1. Their mismatch gives a positive coefficient with required adjacencies only within the two disjoint triples. Hence the mean is Theta(N^4). In particular any finite nonnegative representation of F has at most four blocks per positive term.

## 4. Long words with independent local label choices

Let d be any proposed finite output maximum length, and take an integer H>d+5 (also H>=6). The following are category words; juxtaposition means concatenation, exponent repetition. For x=(alpha,beta), z=(gamma,delta), write a=0 or 2 according as alpha=0 or 1, and b=0 or 2 according as gamma=0 or 1. Use left period

    P_L(x,z) = (01)^H a 1^H b 1 (01)^H.

Its pair states stay at R, move to L for the run of 1's, and return to R. There is exactly one transition of each left arc. The labels are x,z: within category 1 swap the first two letters of the long 1-run iff beta=1 and its last two iff delta=1. The category choices a,b and their associated swapped pairs lie in two disjoint zones separated by at least H-4 positions. The letters in each zone depend on just its one four-state label.

Use right period

    P_R(y) = (01)^H 0^H (20)^H 2^H 1 (01)^H.

Its state walk is exactly R->U->V->W->R, with each state repeated many times. Swap the first two letters of the 0-run iff y_1=1, its last two iff y_2=1, and the first two letters of the 2-run iff y_3=1. This gives the three active right labels independently; the last arc is ignored. The three zones are separated by at least H-4 positions. Period joins (and fixed padding) stay at R.

For nonnegative integers m,n form a word w_{m,n}(x,z,y) between anchors A<B, with external padding (01)^H, then m left periods, then n right periods, then external padding (01)^H. All ordinary letters have their designated categories. Initially give each category's letters distinct values increasing with position within that category; perform only the marked swaps specified above. Each swapped pair consists of adjacent positions and adjacent ranks in its category, so exchanging it changes only that pair's mutual comparison. In particular comparisons between letters from different sides, or with the padding/anchors, are unaffected except for the category choices within each local zone, and are determined by categories and position order. Deleting all copies of one side preserves the relative order of every remaining letter and gives the corresponding standardized single-side word. Endpoint-containing pairs and all padding stay at R.

The arc counts are exactly l_{1,u}=m[x=u], l_{2,u}=m[z=u], r_{j,b}=n[y_j=b]. Therefore

    f(w_{m,n}(x,z,y)) = mn K(x,z,y).

The single-side words have span zero. All these assertions hold for every m,n including zero. The input coefficient rule is fixed; H is chosen only in the contradiction for a proposed output.

## 5. All finite positive integral outputs are impossible

Assume such an output of maximum length d exists. By sections 2 and 3 it reproduces the span f and has at most four blocks per positive term. Consider w_{t,t} with t growing. The first and last blocks of any spanning occurrence lie wholly in the fixed endpoint padding and anchors (H>d). Their lengths, types and comparisons with ordinary letters of a given category are independent of t and all labels. A term with at most three blocks has at most one free interior contiguous window, contributing O(t+1), with a constant depending on H,d. One-block terms vanish on sufficiently long words.

For a four-block term, each interior window is wholly in one repeated side or has one of O(H+d) starts outside or crossing a side boundary. If either window is of the latter kind, the number of placements is O(t+1). Both windows cannot be wholly inside the left side for a positive term: deleting the right side leaves the same spanning occurrence (all required adjacencies and relative comparisons survive), contradicting the single-side zero span and positivity of the assumed output. The same argument applies to two right windows. Thus only a left-then-right window pair contributes at order t^2.

The local type of a window of fixed length <=d consists of its categories and its internal relative order. For each cyclic start in a left period the type depends on at most one of x,z, since no such window meets both variable zones. The same holds for right period starts with at most one of y_1,y_2,y_3. Category changes inside a zone leave all other category-relative positional comparisons unchanged; swaps affect only their designated pair. Starts crossing period joins are independent of every label. The number of cyclic starts of any left local type u has the form

    A_u(x,z)=a_{u,1}(x)+a_{u,2}(z),

with nonnegative integer tables, by assigning each start to a single variable on which it can depend (constant starts assigned arbitrarily). Similarly B_v(y)=sum_{j=1}^3 b_{v,j}(y_j) with nonnegative integer tables. Actual windows wholly inside t periods have counts t A_u+O(d) and t B_v+O(d), since only the final d-1 cyclic starts can overrun the segment.

The complete pattern type of the two windows together with the endpoint blocks is determined by their two local types, independent of t and labels: across distinct sides, comparisons within a category follow position order and between categories follow their fixed order. The endpoint blocks are fixed and separated from all swaps. Every pair of such windows has the required placement, because distinct sides are ordered and gaps permit zero omitted letters. For a four-block pattern p with coefficient c_p>=0 integral, its contribution divided by t^2 therefore tends to

    c_p sum_{u,v} I_p(u,v) A_u(x,z) B_v(y),

where I_p is a fixed zero-one indicator of the prescribed relative order type for the chosen window lengths. All sums are finite for fixed d. Dividing equality of span weights by t^2 and passing to the limit yields K as a sum of these expressions. Expanding A and B gives exactly a sum of nonnegative integer tables on the six pairs (x,y_j),(z,y_j). Section 1 rules this out. The quantifier is every finite output length, since d was arbitrary and the input was fixed before choosing H. This completes the theorem.

## Evidence, formalization, and status

- Lean 4.36.0-rc2: `../sims/QuarticEightAgent41.lean` checks the universal finite kernel parity and zero assignments, impossibility for arbitrary natural-valued tables (all six pairs), even sum over arbitrary lists of records, arbitrary balanced unpaired label-count parity, and private-vertex conservation of every finite valid closed walk in the literal five-vertex graph. The named core results use only propext, Quot.sound and (for flow) Classical.choice; no sorryAx. The pattern-union correspondence and unbounded local-window extraction remain analytic, not fully Lean-formalized.
- `../sims/quartic_eight_agent41.py`: exact doubled-integer diagnostics PASS 128 Boolean assignments, 896 long fixture spans, 1024 whole-side deletions, 1272 literal selected-union versus direct-flow span comparisons (82 positive), 726 cyclic-start locality tests, 28 union configurations, and a positive length-eight four-block coefficient. These are diagnostics, not a finite-length premise.
- Source and original scope: see the dossier and A39/B60 original reviews for indexed primary Remark 6 and Q7, arXiv:2612.05763v1. This is a companion improving input size, not a new numbered original; the all-length negative original gate and its source/priority adjudication remain separate. No independent review of this new theorem is asserted. The exact minimum unrestricted-failure input length (between the established same-length positive range and this upper bound) is not proved here.
