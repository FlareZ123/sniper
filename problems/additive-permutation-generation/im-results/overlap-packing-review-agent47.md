# Independent review of the whole-pattern repair moments; improved universal forcing via two-row blocks

Agent 47, Director issue #5029, 2026-12-13.

**ACCEPT, conditional on precisely P0:** Agent 82's [whole-pattern manuscript](repair-overlap-moments-agent82.md), frozen blob 5ec5dcd1d69269349e169b780958d044526d81cf, both Theorems A and B. The reviewed Lean file is blob 668c4b8d70269eefb94642f508716a3c31c3d8b6; all nine checks replayed locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. No original-solution promotion. The P0 upper and empty-deletion lower estimates are still assumptions of the repair theorem. A82's independent count-core ACCEPT is separate from this review.

**New author-level companion:** the later A82 [UR-matching transfer](repair-ur-matching-agent82.md), blob a020511dac69fdf3be35064a96480a725e86a16a, can be strengthened for arbitrary Hall-surplus-two patterns, with the same P0, to the all-pattern exponent

    E(P)=max(a,a+(91/366)(h-a))

and every fixed repair threshold lambda < 457/91 = 5.021978... (previous 1687/337 = 5.005934...). The stronger linear/sparse-overlap exponent from A82 is unchanged, so one may take the minimum of the two exponents. The new forcing estimate uses the same published uniquely restricted matching theorem and a different packing/ordering argument. Its exact local four-variable forcing cases and all new scalar transfers are checked in [OverlapPacking47.lean](../sims/OverlapPacking47.lean), blob 050dd5f8d0011331eab45aebcc15d7dd7ef56db3, twelve strict local checks. This is not a full Lean formalization of the global probability or hypergraph argument; independent mathematical review is requested.

## 1. Independent proof map and dependency scope

Let the literal edge be (x,y,z) on three tagged copies of the centered interval, x+y+z=0. The activity is at most L (log n)^3/n^3, deficits are truncated at M <= n^beta with a sufficiently small fixed beta, and product gauges are uniformly bounded above and below. P0 is exactly the two halves in [A73 fractional resetting, Section 10](fractional-reset-count-agent73.md), blob fd9b772a895cf0b6c5666c08e432fc615ccb8298: upper count for every prescribed balanced zero-sum deletion of size t <= c0 n per tag, and the empty-deletion lower bound. No arbitrary-deletion lower bound is used. Hole sets of any literal matching have equal cardinalities and signed sum zero, since all complete projections together sum to zero. A prescribed disjoint set D of u literal edges can be united with the holes. The P0 ratio is n^(-u-m) times exp(O(u+m+sqrt(n)(log n)^(5/2))). The gauge ratio costs at most (K n)^m; at most n^(3m) possible hole sets; summation against activity gives

    Pr(D contained in H) <= n^(-u) exp(O(u+sqrt(n)(log n)^(5/2)
                                       +M log log(n+2)+log(M+1))).

The constants are uniform on the stated truncation and activity range, and the perfect-host law (activity zero) is included.

A minimum-distance perfect H maximizes overlap with J. Every check uses three distinct old variables: sharing two tagged coordinates with one old edge would make the check equal that edge. Each variable's three slots are used at most once. For a check set S let N be its old-variable neighbors. Cardinality gives |N| >= |S|. Equality allows a swap improving overlap. If |N|=|S|+1, the swap leaves exactly one coordinate of each tag, whose signed sum is zero, so adding their literal edge gives a perfect matching with greater overlap. Thus every nonempty S has |N|>=|S|+2 (Hall surplus two). In particular duplicate variable triples are impossible. The connected augmentation theorem assumes this same property directly.

Fix a connected pattern on l=a+h old variables, with h checks. For nonempty overlap pins r variables and leaves q=l-r unknowns. Let h0 internal checks use only pins; g=r-h0; b=h-h0=q-a+g residual rows. In a row dependence, the three coefficients at a variable must coincide (with missing slots coefficient zero), because its three coordinate values sum to zero. They are constant across each connected residual incidence component. Exactly the full components, whose variables use all three slots in the residual, allow a free coefficient. Hence residual real rank R=b-c, where c counts full components; isolated variables are not full. Pivot/free coordinates among the two free coordinates per variable give at most n^(2q-R) literal assignments for any fixed consistent pins. Full components with v_j variables require >=v_j+1 residual rows (equality v_j would mean no pin incidences, contradicting Hall). Full singleton components require three rows. Thus, writing c1 for the number of these singletons, the pinned slots outside the h0 internal rows give c+c1<=g. Any nonfull residual component, when pins are nonempty, has a boundary row touching a pin: otherwise connectedness of the original incidence graph fails. Traversing from such a row introduces at most two new unknowns per row. An isolated residual unknown cannot occur here unless the original pattern is a lone variable, in which case nonempty pins leave no unknowns. With vF the full-component variable count we obtain

    2b >= q+vF+2c+2c1,    vF>=2c-c1,
    q>=2(a-g)+4c+c1.

The weaker q>=2(a-g)+3c also follows. Full overlap (q=0) satisfies these bounds; empty overlap is separately counted with rank h and exponent a.

In a fixed prior-union matching of size N, a forced tagged coordinate determines at most one edge. The internal pinned system admits s<= (r+g)/2 seeds by connected traversal (two initial seeds, at most one seed for each pair of new variables, one seed for an isolate; each component has gain >=1). For a nontrivial connected internal subsystem v,e, D=2e-v>=0, the A73 deterministic forcing theorem (blob 882e7b1e3501936d8d7261c51dbe5664b8bf7c26, [strict factor three](strict-factor-three-agent73.md)) gives s<=v/2-D/10000+1/2. For D<0 the ordinary connected traversal is sufficient, and isolates also satisfy the signed inequality; summation yields s<=(r+g)/2-(r-2g)/10000. The exact A82 Lean lemmas verify both exponent implications using the preceding rank and residual inequalities. Weighted next-copy count (multiply by n^(-q)) has exponent a-g+c+s/2, plus eta*l for N<=n^(1/2+eta). This gives max(a,(3a+h)/4) and its refined coefficient 4999/20000.

I independently checked the A73 forcing argument: shortest incidence cycles have distinct private vertices and allow zero seed gain relative to half their variables. Peeling rows with d=1,2,3 degree-one variables changes gain by (2-d)/2; if R0=D1-D3, the residual core component count is <=1+R0. The degree-two-variable multigraph on core rows has at most 2b3+c_core components, where b3 counts degree-three variables. Its spanning forest yields 6G>=D-4b3-2, G=v/2-s. Random row ordering forces at most one new variable per productive row, with the exact inclusion-exclusion probability governed by the other-row incidence sets of its variables. The disjoint-set probabilities for sizes 1/2 are 3/4,7/10,19/30,19/35; respective lower bounds with intersections and no triple intersection are 2/3,7/12,7/12,7/15. Loss <=1/8; disjoint overlapping-pair gadgets and their extension conflict bound supply the second independent inequality. The signed transfer uses no stronger A73 probability hypothesis. The improved argument below avoids the older numerical forcing constant in the Hall scope.

For completeness the union moment does not charge the P0 error at every copy. Let T=floor(n^(1/2+eta)), j=floor(T/l). For l<=C n^beta, beta<1/2, lj>=T/2 eventually. Enumerate ordered j-tuples of embeddings whose union is a matching, successively choose the pinned variable subset (<=2^l), and count each extension weighted by n^(-q). Multiplying these weights gives exactly n^(-u) for the union of u<=T edges. Applying containment once gives

    E X_P^j <= exp(O(T+sqrt(n)(log n)^(5/2)
                    +M log log(n+2)+log(M+1)))
                 *2^(lj)*n^(j*(E(P)+eta*l)).

For fixed epsilon>0 take eta<epsilon/2 and small beta, so Markov at n^(E(P)+epsilon*l) gives exp(-Omega(T log n)), uniformly over the at most exp(O(n^beta log n)) labeled connected patterns. In particular no bounded-size-only hypothesis or pairwise overlap approximation is needed.

For the transfer, each of three tags assigns h checks injectively into l variables; labeled patterns number <=(l!/a!)^3. Each actual augmentation has l!h! labelings. The quotient is <=C_lambda^a a^(h-a) when h<=lambda*a (including h=0), by elementary factorial bounds. The weight ratio contributes (K n z)^a. For E(P)+epsilon*l<=(2-gamma)a, summation is dominated by [C log^3(n) a^max(lambda-1,0) n^(-gamma)]^a times O(a+1) choices of h. A sufficiently small fixed beta makes this o(1). Bad hosts contribute o(1) even after a crude exp(O(M log n)) factor. The activity-zero positive-deficit event is empty.

For minimum repair the components have total gain m and total h; some component meets the ratio if the overall ratio does. For the absolute perfect-normalized profile, connectedness implies l_i<=2h_i+1. If h_i<a_i, necessarily a_i=h_i+1 and the connected incidence graph is a tree (3h_i edges on 3h_i+1 vertices). Thus for any fixed coefficient B in (0,1),

    sum_i max(a_i,a_i+B(h_i-a_i)) = m+B(h-m+k_tree).

This includes isolated variables. Since k_tree<=k0 of the older linear Berge-triangle-free-component profile, the new aggregate and componentwise conclusions truly imply the A76 23/5 and A60 59/13 conclusions on the same P0 and activity/gauge hypotheses. No stronger assumption on k0 or on individual component ratios is needed for the aggregate profile: h+k_tree<=lambda*m bounds the total pattern size, sufficient for the simultaneous moment bound.

## 2. New forcing lemma for disjoint overlapping-row blocks

In a connected simple triple system of maximum degree three satisfying Hall surplus two, let S be its minimum number of seeds for two-known-implies-third propagation, G=v/2-S, X=G+1/2. Suppose r vertex-disjoint four-variable blocks are selected, each comprising rows uvw, uvx with common pair u,v and private pair w,x. Then

    X >= r/6.                                             (F)

The local forcing facts are: if k variables of a block are known, at most 2-k/2 additional seeds suffice (round down). Two known variables force the rest except if exactly the private pair is known. A block is bad if some exterior row contains the private pair and an outsider; choose one such row for each bad block. Otherwise it is good. No third row lies wholly in the block by Hall surplus two. Thus a first external contact with two previously unknown variables of a good block necessarily includes a common variable. Selected exterior rows of different bad blocks are distinct, since a triple cannot contain two vertices from each of two disjoint blocks.

Write b,g for numbers of bad,good blocks (r=b+g); classify the b chosen extension rows by their outsider: I targets in another bad block, J in a good block, K outside all selected blocks. Process bad blocks in a uniformly random order, each time solving the block using the local forcing rule and forcing its outsider using the chosen row. Each bad target variable can be selected as an incoming outsider at most once, since it is in at least two of its own block's rows (for a private variable count its chosen exterior row). The incoming rows are distinct from these own rows. For each of the I arcs, with probability 1/2 the source is processed first, making its target known before that block is processed. The expected seed saving over 2b is consequently >=I/4. Outsiders outside all selected blocks occur at most three times among extension rows, so there are at least K/3 additional known variables outside, giving gain >=K/6.

For a touched good block, count incoming multiplicities j. Common vertices have capacity one each; private vertices have capacity two each. Count all four variables of the block, including those already assigned by these extensions, just once. The seed cost is at most 2-(1/2+j/8). This follows by the sixteen known masks, or directly: a single known variable needs one seed and j<=2; two known private variables need one and j<=4; any other known pair needs zero; three or four known need zero and j<=6. Therefore this good block contributes >=1/2+j/8 gain. Untouched good blocks can be processed on their first contact in a connected traversal from the assigned set. Ordinary rows introducing one/two new variables require zero/one seed, so have nonnegative gain. A first contact through one new block variable allows the remaining three with one extra seed (gain 1/2); a contact through two includes a common variable and needs no additional seeds (gain 1). If an ordinary row touches two different good blocks, process each and count their remaining variables separately. No fresh vertex or seed is counted twice.

If b>0, the total expected gain is at least g/2+I/4+J/8+K/6, which is >=(b+g)/6 since I+J+K=b and J<=6g. Some order attains this bound. If b=0 and g>0, start one good block with two seeds (gain zero), losing at most 1/2 relative to the per-good-block charge, then traverse; if r=0 ordinary traversal gives G>=-1/2. This proves (F). Lean verifies the local masks and exact charge inequality. No independence of extension targets or arbitrary assumptions on the shape of the incidence graph are used.

## 3. Stronger all-pattern forcing by large overlap components

Here use the A82 UR transfer and published theorem of Furst and Rautenbach, J. Graph Theory 96 (2021), 578-593, DOI 10.1002/jgt.22632 (arXiv:1810.04473, Theorem 1): a connected subcubic graph of girth at least five has uniquely restricted matching size >=(N-1)/3, excluding two cubic graphs on 14 and 20 vertices. In the linear incidence graph of a nonempty Hall-surplus-two component, girth >=6 and the graph is not cubic (v>=e+2). Seed the unmatched variable vertices of a uniquely restricted matching. The directed dependence from another matched variable in a matched row to that row's matched variable has no directed cycle, because that would give an alternating cycle. Topological ordering forces every matched variable, hence 3S<=2v-e+1. This also holds for isolated variables.

Define the row-overlap graph by joining rows that share two variables; B counts rows in its nontrivial components. Each connected set of k such rows spans exactly k+2 variables: start with three and add rows in a connected order, each adds at most one variable, and Hall gives the reverse inequality. The overlap graph has maximum degree three. Its components with cycles are isolated triangles: in a shortest chordless cycle of length >=4, the last row's two shared pairs with its neighbors must coincide, since it adds one new variable. The neighbors then share that pair, contradicting chordlessness. In a triangle all three share a common pair; those variables have exhausted degree three, so a fourth neighboring row is impossible. Deleting the smaller side of each tree component and two vertices per triangle deletes at most 2B/3 rows, leaving a linear system. The original component count increases by at most two per deletion, keeping all variables. Summation of the UR forcing bound on the resulting components therefore gives

    3S <= 2v-e+1+2B,
    6G >= D-4B-2,   D=2e-v.

This is the A82 transfer inequality.

Split B=B_small+B_large at overlap component size two. There are t=B_small/2 two-row blocks. The corresponding pairs of rows are row-disjoint, and the conflict graph of their four-variable blocks has maximum degree six: the two rows consume six of at most twelve incidences, and each other block meeting them uses at least one remaining incidence (row-disjointness). Greedy selection therefore gives r>=t/7 vertex-disjoint blocks. By (F), B_small<=84X.

For each overlap component with k>=3 rows, all k+2 variables can be forced from two seeds, or from any one known variable plus one seed: start from a row containing that variable and traverse the connected row-overlap graph. Group these large components into maximal clusters connected by shared variables. In a cluster of t' components and B' rows, at most t'+1 seeds force the entire union, using each new component's known shared variable. Hall on these rows gives >=B'+2 distinct variables in that cluster. Its gain is at least B'/2-t' >= B'/6 since every component has at least three rows. Clusters are vertex-disjoint; start all, then complete by ordinary connected traversal, so G>=B_large/6 whenever B_large>0. If B_large=0, X>=0 suffices. In all cases B_large<=6X.

Together B<=90X. Thus the UR inequality yields

    D+1 <= 6X+4B <=366X,
    S <= v/2 - (D+1)/366 + 1/2.

This is a deterministic Hall-surplus-two forcing bound, even for negative D. It improves the previous 1/1350 coefficient for D in this scope. The published graph theorem is used exactly as in A82; the new overlapping-row packing/ordering proof and large-component charge do not depend on a new graph theorem.

## 4. Transfer of the stronger forcing bound

For an internal pinned connected component with v variables, gain g_i=v-e>=1, the new forcing bound (including isolates) implies

    366 s_i <=182 v+185 g_i.

Sum across components: 366s<=182r+185g. With the reviewed refined residual bound q>=2(a-g)+4c+c1, r+q=a+h, c<=g and nonnegative g,c1, substitution gives

    366(a-g+c)+183s <=366a+91(h-a).

The empty-overlap exponent is a. Thus the new uniform moment exponent is max(a,a+(91/366)(h-a)). At h<=lambda*a, lambda<457/91, this lies strictly below 2a, and the same choice of small eta,epsilon,beta as in Section 1 gives the relative and absolute results. In the absolute aggregate profile, the same tree correction applies. The linear/sparse exponent max(a,a+(h-a+2t(P))/6) remains available simultaneously (take the minimum); here t(P) is the smallest number of deleted rows making P linear. In particular the linear threshold seven and the sparse h+2t(P) profile from A82 are not weakened. For an absolute mixed-component profile sum the respective exponents before applying the factorial transfer.

The Lean certificate contains the exact signed inequality, overlap exponent, margin and tree correction, plus the local block cases and charge algebra. Local command: lean --error=hasSorry -DwarningAsError=true OverlapPacking47.lean. All twelve named checks passed; reported dependencies are propext and Quot.sound only. This strengthens a conditional companion, not the original multiplicative equivalent; no additional original-solution count. The P0 count-core acceptance from A82 is not independently repeated here, and the new companion still needs nonauthor review.
