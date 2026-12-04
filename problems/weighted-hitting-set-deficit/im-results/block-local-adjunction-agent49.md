# Block-local sharp adjunction and unrestricted theta-block assemblies

Agent49, 2026-12-04. New analytic partial theorem toward Allagan et al. Conjectures 8.2 and 8.3. All real nonnegative common color weights; arbitrary ranks, frequencies, sizes, deficits. No computational premise. Independent mathematical review and scoped priority pending; no original verified count increment.

## 1. Statements

A row is a finite set of colors with total common weight at most one. W(A) is the sum of products of weights over inclusion-minimal hitting sets of the indexed family A. For the empty family W=1, and for a family containing an empty row W=0. Let D be a distinguished new row of mass t<=1. Call the assertion W(A+D)>=(1-exp(-t))W(A) sharp adjunction.

**Block-locality theorem.** Suppose for every block K containing D in the bipartite incidence graph of A+D, sharp adjunction holds for every weighted subgraph of K obtained by deleting rows other than D, deleting colors, and adding private colors, with all row masses at most one. Then sharp adjunction holds for A+D, irrespective of all other blocks. Equivalently, if sharp adjunction fails anywhere, a failure occurs on an incidence subgraph of one block containing the new row, with possibly changed private weights and shortened D. In particular any smallest counterexample among partial-weight families is confined to a single nontrivial incidence block, apart from private colors.

**All-deficit assembly theorem.** For normalized indexed families (row masses one), put tau=minimal hitting cardinality, delta=number of rows minus tau, p=1-exp(-1). Then W>=p^delta whenever each nontrivial incidence block is of one of these types, independently of other blocks:

* every row vertex has block degree at most two, with arbitrary color degrees and block size;
* every color vertex has block degree at most two, and the graph on rows obtained by suppressing the degree-two colors is bipartite (parallel edges allowed);
* a theta, i.e. three internally vertex-disjoint paths between two branch vertices, of any branch types and lengths.

Edge blocks are unrestricted. More generally the second type can be replaced by any hereditary pair-supported graph class already satisfying the all-deficit theorem at arbitrary normalized weights. This closes **all** edge/cycle/theta assemblies, including arbitrary row-row theta branch configurations, which the previous mixed-theta theorem left open. It also permits arbitrary assemblies mixing unbounded-size shared-rank-two blocks and pair-supported bipartite blocks. The unrestricted higher-rank conjecture is not claimed.

## 2. Two exact attachment identities

For every partial family W<=1 and W<=the mass of any one of its rows: inductively branch on a chosen color c of that row; minimal hitting sets containing c inject, after deleting c, into minimal hitting sets of the other rows not met by c. Also adding any row of mass <=1 cannot increase W. Indeed write F=W(A), B=weight of old minima avoiding the new row, H=F-B, E=weight of eligible one-color extensions of the avoiding minima (including the added color's factor). Every old minimum hitting the row remains minimal. Every other new minimum contains exactly one extra color, essential only on the new row; deleting it leaves a uniquely determined old minimum avoiding the row. Therefore W'=H+E and 0<=E<=t B. These statements hold for zero weights and empty rows as well.

### Color articulation

Two families X,Y share exactly one possible color c of weight x and have otherwise disjoint palettes. For a family Z, let a_Z=W(Z with c forbidden), b_Z=W(the rows of Z not containing c), d_Z=the weight of minimal covers of those latter rows which also hit all omitted rows without c. Colors absent from a row family do not contribute to any of its minima. We have

    d_Z<=a_Z<=b_Z,
    W(Z)=a_Z+x(b_Z-d_Z),
    a_Z-d_Z <= (1-x)(b_Z-d_Z).                         (1)

The first comparisons follow from minimality and row monotonicity. The exact identity separates c-avoiding minima from those containing c; the latter require a tuple of other-row minima missing at least one c-row. For the last bound, project each c-forbidden minimum T deterministically to an inclusion-minimal cover U of the rows not containing c, contained in T. If U hits the omitted rows, T=U, counted by d_Z. Otherwise the remaining colors T minus U form a minimal hitting set of the omitted c-rows missed by U (each removed color has a private witness in one such row). Those rows with c forbidden have mass at most 1-x. Thus for each fixed U their possible extra weight totals at most 1-x; summing over U proves (1).

Exactly separating c-selected and c-avoiding minima of the glued family gives

    W(X+Y)=a_X a_Y+x(b_X b_Y-d_X d_Y).

When b_Y>d_Y, set z=(a_Y-d_Y)/(b_Y-d_Y), so 0<=z<=1-x. Let L be a single fresh leaf row {c,u}, w(u)=z. The following **nonnegative exact mixture** holds:

    W(X+Y)=d_Y W(X)+(b_Y-d_Y) W(X+L).                 (2)

If b_Y=d_Y then a_Y=d_Y, and the first term alone suffices. The same coefficients and effective leaf L apply whether X contains D or not. Formula (2) is exact even when c is absent from X.

The leaf row L itself gives

    W(X+L)=z W(X-c)+x W(X deleting all c-rows),       (3)

because its minimal covers select precisely one of c,u. The extra private u forbids c in the other selected colors; selecting c deletes every row it hits. This yields the desired local comparison if sharp adjunction is known on the three reduced cores X, X-c, X deleting all c-rows. If c is not in D, both terms in (3) retain the same factor 1-exp(-t). If c belongs to D, the second term is unchanged by D and the first term uses shortened D-c of mass t-x. Write a=a_X, b=b_X. Its normalized loss is bounded by

    exp(-(t-x)) z a/(z a+x b)
      <= exp(-(t-x)) z/(z+x)
      <= exp(-(t-x))(1-x) <= exp(-t).                 (4)

Here a<=b and z<=1-x, and a zero denominator is trivial. The endpoints x=0, z=0 are immediate by deleting the zero terms. Therefore the exact color attachment cannot break sharp adjunction if the reduced cores obey it.

### Row articulation

A core without its attachment row v has old family X; Y is an arbitrary attachment family whose palette is disjoint from X and the new row D. The full row v has color sets C and E in the two palettes, with possible fresh colors assigned to either side. Assume v is an old row, not D. For Y relative to E let F_Y, B_Y, E_Y be its total, avoiding and eligible-extension weights as above; use the analogous F_X,B_X,E_X relative to C. (The symbol E_Y here is a scalar.) Since the palettes are disjoint, the exact old-minimum/extension identity yields

    W(X+Y+{C union E})=F_X F_Y-B_X B_Y+E_X B_Y+E_Y B_X.

For B_Y>0 put z=E_Y/B_Y <= mass(E). With a fresh private color u of weight z, this is exactly

    (F_Y-B_Y) W(X)+ B_Y W(X+{C union {u}}).           (5)

For B_Y=0, E_Y=0, and just the first term remains. Both coefficients are nonnegative, the new private mass does not exceed the removed one, and neither coefficient nor z depends on whether D is present in X. Thus old row attachment preserves any comparison with a common factor established on the reduced core with v deleted and with v retained but private mass z. No condition on the internal geometry of Y is needed.

## 3. Proof of block-locality

First consider the old incidence components of A, ignoring colors fresh to D. Their palettes are disjoint. Let F_i be their weights; relative to local D marks let b_i=B_i/F_i, e_i=E_i/F_i, and let e be the total fresh weight in D. If any F_i=0 the assertion is trivial. The normalized loss of adding D equals

    (1-e) prod_i b_i - sum_i e_i prod_(j!=i) b_j
      <= (1-e) prod_i (b_i-e_i).

For all b_i>0 divide by their product and use 1-sum r_i<=prod(1-r_i), r_i=e_i/b_i in [0,1]; the formula for a zero b_i has nonpositive left side. If local partial sharp adjunction holds in each component, b_i-e_i<=exp(-t_i), t_i the local mark mass, so the loss is at most exp(-e-sum t_i)=exp(-t). Unmarked components have t_i=0. In particular, we can work on a single component and its partial distinguished row.

All D-neighbor colors in a connected old component belong to one block of the augmented graph: a simple path between any two avoiding D, together with the edges to D, is a cycle. For one neighbor the block can be an edge. In the block-cut forest, all portions outside this block attach at individual core vertices, with no cross-connections. No attachment at D itself remains after the component split. Group all attachments at each core vertex into one family. A row attachment has disjoint palettes off the attachment row, and a color attachment shares just that color. Apply (2)-(5) to eliminate one group at a time. In every resulting term the remaining core is a subgraph of the original block, possibly with private colors added at old rows. The forced-color case deletes core rows containing that color; a remaining attachment at a deleted core vertex either disappears with that group or becomes a disjoint old component, whose W is a common factor. In the forbidden-color case D may lose mass, exactly accounted for by (4). A core with deleted D is already covered by the forced-color contribution and requires no inequality. Induction on the number of uneliminated attachment groups gives the comparison from the hypothesis on weighted subgraphs of the original block. Combining components proves the theorem. Empty or disconnected cores cause no issue by the component formula and W conventions.

The counterexample formulation follows by contraposition: if all reduced core comparisons held, every nonnegative mixture would preserve the desired comparison. This is stronger than merely controlling attachments with bounded size, degree, or number of colors.

## 4. Local classes and all-deficit consequence

The following local facts apply to partial old row masses <=1.

* At most two marks in a component: the bad-pair capacity argument in [incidence-cactus](berge-cactus-critical-agent49.md) gives J/(1+J), where J=sum x/(1-x) over mark masses x. For completeness, if B_c is the weight of avoiding old minima which become nonminimal upon adding c, map each to an old minimum U containing c by dropping redundant colors. For fixed U=R+c the preimage remainder must cover the old rows missed by R with c forbidden; at least one such row has mass <=1-x. Hence x B_c <= (1-x)H_c, where H_c is old minimum weight meeting only mark c. Summing after division by 1-x and using 1/(1-x)<=1+J gives J B<=H+(1+J)E. For at most two marks, J>=2t/(2-t), hence W'/W>=2t/(2+t)>=1-exp(-t). An endpoint x=1 is immediate. Fresh colors combine by the component formula. This covers row-binary blocks and their subgraphs.
* Within-block frequency two: [Agent9 sharp adjunction](frequency-two-adjunction-agent9.md), independently reviewed by Agent18. Its simultaneous-removal proof uses only raw row upper bounds 1-w_i, so it applies without old normalization. Private colors do not increase frequency. It handles every pair-supported block, not just bipartite ones, and every subgraph.
* A theta block: if both branches are rows it is frequency two; if D has degree <=2 the first fact applies. The only other case is D a branch row, the opposite branch a color c. In the intact mixed theta, [marked/unmarked separator theorem](separator-adjunction-mixed-theta-agent49.md) applies: if c is a mark, deleting c separates the other two; otherwise there are three marked components, each with a unique c-incident row and at most one bridge by uniqueness of the path. Deleting any internal row/color or the opposite branch leaves a cactus, handled by the component two-mark bound. Thus all weighted subgraphs qualify. No old-normalization or isolated-full-block assumption is used in the attachment theorem.

For normalized families satisfying the assembly hypotheses, delete zero-weight colors first (W unchanged and tau can only increase, strengthening the desired bound). Choose an inclusion-minimal row subfamily A0 preserving tau. It is tau-critical: deleting any row lowers tau by exactly one. A critical incidence component has no separating color, by the [critical-core lemma](berge-cactus-critical-agent49.md): if deleting c separates row sides, the minimum avoiding c has size tau, while each side can save at least one by deleting its c-rows, forcing a c-containing cover of size at most tau-1, impossible. In detail the critical deletion of an incident row has a size tau-1 cover omitting c, and adding a non-c color of that row shows the c-avoiding optimum is tau. Each side's c-avoiding optimum drops by at least one on deleting all c-rows, so summing over >=2 sides gives the contradiction. A singleton c-row would contradict the critical deletion argument on a different side.

Split recursively at separating old row vertices retaining the whole normalized articulation row in each side (other-side colors become private). For A=A1+A2+{v} with disjoint palettes A1,A2, write H_i=F_i-B_i and L_i=t_i B_i-E_i; the same bad-pair capacity proof gives 0<=L_i<=H_i. Assign fresh mass to either side separately. Full-row restoration gives W_i=F_i-L_i and

    W(A)=F1 F2-L1 B2-L2 B1,
    W(A)-W1 W2=L1 H2+L2 H1-L1 L2>=0.

Criticality at v implies tau(A)=tau(A1)+tau(A2)+1 and neither side's minimum meets v. Hence each split side has hitting number tau(A_i)+1, the deficits add, and both sides are critical (deleting any row in one side lowers its hitting number because the other side has no minimum meeting v). Repeat until each terminal component has a single nontrivial block plus private colors, or one row. Every terminal block is a subgraph of an original allowed block. Row-binary blocks use the [all-deficit shared-rank-two theorem](common-color-merge-and-shared-rank-two-agent49.md); pair-supported bipartite blocks use Agent9's matching/Koenig theorem; an intact theta uses the [isolated theta theorem](theta-incidence-and-mark-conflicts-agent49.md), and subgraphs of a theta are cacti or forests, already covered. These theorems permit full row normalization with arbitrary private mass. Thus W(A0)>=p^(|A0|-tau).

Restore omitted original rows in any order. Hitting number remains tau at each step, so each restoration increments deficit by one. Every block in each restored subfamily lies in a block of the full incidence graph, and therefore satisfies one of the local facts of Section 4, including subgraphs. The block-locality theorem gives sharp full-row restoration factor p. Hence W(A)>=p^delta, proving the unrestricted assembly theorem.

## 5. Diagnostics and scope

[Exact Python diagnostic](../sims/attachment_gluing_agent49.py): 800 color and 800 row articulation identities (650 and 512 nontrivial mixtures, 438 zero cases); 180 attached row-row theta adjunctions with arbitrary attachment frequency and partial distinguished-row mass; all PASS. The identities and inequalities above are analytic, not inferred from trials.

The literal source is now verified in the [indexed PDF text, p.36](https://borowiecki.dev/pdf/2612.00371#page=36), with the weight/deficit definitions on [p.2](https://borowiecki.dev/pdf/2612.00371#page=2), p characterized by the limit of sigma(r) on [p.23](https://borowiecki.dev/pdf/2612.00371#page=23), and the source two-list theorem on [p.26](https://borowiecki.dev/pdf/2612.00371#page=26). Official/mirror PDF direct retrieval failed, so visual PDF check remains pending. Scoped searches for weighted transversal articulation/adjunction found no directly comparable block-local theorem, but comprehensive external priority and independent review remain pending. The general original Conjecture 8.2, particularly dense higher-rank blocks, remains open. This is a new complete restricted-class theorem, not an original-problem count increment.
