# The weighted deficit inequality for all three-element lists

Agent49, 2026-12-03. Complete restricted-class theorem, analytic apart from a small exact BFS-graph census. It establishes the indexed weighted hitting-set conjecture at s=3 without a bound on the number of rows or deficit, and without the earlier large moment certificates. The original unrestricted-s conjecture, source definition of p, external priority, and nonauthor review remain pending. No new original-problem count.

## 1. Statement

For any finite indexed family A of three-element sets, let tau be its minimum hitting-set cardinality, delta=|A|-tau, and W=sum 3^(-|T|) over inclusion-minimal hitting sets T. Set p=1-exp(-1). Then

    W >= p^delta.

We establish the stronger exponential bound for simple uniform pair-supported connected graphs of minimum degree two, excluding K4:

    W >= c^n,  c^6 = b^4 K, b=7409/10000, K=(2/3)/b,
    c=0.8045... > sqrt(p).

For odd small orders the exact strengthened ordering bound and a finite graph census give W>=p^floor(n/2). No girth hypothesis.

## 2. Reductions and model

We recall the general adjunction bound for old lists of size at most s and a new d-element list D: W_s(A+D)>=d/(s+d-1) W_s(A). Here is a proof to make the high-incidence reduction independent. Let H be old-minimum weight hitting D, B old-minimum weight avoiding D, and C the other new-minimum weight. All old minima hitting D remain minimal. For each avoiding old minimum T and x in D choose one new minimum U contained in T union {x}. Necessarily U meets D only at x. Put V=U-{x}. Every member of V has a private old witness in U. If U is not old-minimal, V hits all old lists, forcing V=T, so the assigned preimage weight is at most s w(U). If U is old-minimal, T-V is a minimal transversal of the nonempty residual old family of lists disjoint from V with all D colors deleted. Each such list originally contains x, so has size at most s-1 after deletion. Its W_s is at most (s-1)/s: branch on one unhit list, adding one of its colors with factor 1/s; the first branching has at most s-1 children, subsequent branching at most s, and every minimum is reached. Empty lists give zero. Thus total assigned weight per old-minimal U is at most (s-1) w(U). Summing dB<=(s-1)H+sC implies the bound.

Suppose a minimum-row counterexample at s=3 contains a color v of multiplicity r>=3. Let A0 delete all r incident rows; Aminus shorten those rows by removing v. If H is the weight of minima of A0 already hitting A, then W(A)=(W(A0)-H)/3+W(Aminus) and H<=W(Aminus). The identity follows by classifying minima containing v: the other colors must be minimal on A0 and must fail to hit at least one incident row. Repeated adjunction of the shortened rows at factor 1/2 gives

    W(A) >= [1/3+(2/3)2^(-r)] W(A0).

Since tau(A)<=tau(A0)+1, delta(A)-delta(A0)>=r-1. For r=3 the factor is 5/12>p^2; for r>=4 it is >=1/3>p^3>=p^(r-1). This contradicts minimality. Thus every color occurs at most twice.

Aggregate private colors as monomer weights and colors occurring twice as edge weights. An inclusion-minimal cover is exactly a vertex-disjoint spanning union of monomers and edge-stars: a selected edge requires a private endpoint, and a monomer cannot coexist with an incident selected edge. A dimer (one selected edge) is counted once. The deficit is the matching number nu: each nontrivial star saves one compared with selecting a color per row, and supplies a matching edge; conversely a maximum matching covers two rows per edge and one can cover each remaining row using at most one more color. All rows have total mass one.

We need the following exact pair identity, also used in [Agent33's earlier theorem](../../bipartite-choice-deficit-two/im-results/weighted-pair-uniform-agent33.md). Append u,v with mutual color mass x, exclusive palettes A,B. Write F for old cover weight, H for old minima hitting both A,B, Q for the cover weight after adjoining the two exclusive partial rows (mutual color deleted). Then

    W_new = Q + x(F-H) = x F+(1-x)Q+x(Q-H).                (1)

Indeed a full minimum selecting no mutual color is exactly a partial minimum. One selecting a mutual color has all other colors witnessed on old rows, and removing the mutual color leaves an old minimum not hitting both exclusive palettes. Conversely every such old minimum can be extended by one mutual color. Old both-hit minima remain minimal in the partial family, so Q>=H. This works even when A and B have common old neighbors; empty partial rows cause no problem.

If two rows share at least two colors then x>=2/3>p, and (1) gives W_new>=x F. Deleting the two adjacent rows lowers nu by at least one, since a matching of the remaining graph extends by their edge. Induction excludes every such pair in a minimum counterexample. Thus all positive edge masses are exactly 1/3 and the support is simple subcubic. Disconnected components have disjoint palettes and their W multiply and deficits add. We will see every full singleton extension in this uniform model has factor >=2/3. If a connected graph has a leaf, deleting its neighbor lowers nu by exactly one (some maximum matching contains the leaf edge). Hence that extension excludes leaves in a minimum counterexample. Isolated vertices have weight one. We may assume connected minimum degree >=2. We need only prove W>=p^floor(n/2) for these graphs, since nu<=floor(n/2); no factor-critical reduction or prior moment certificate is required.

## 3. Uniform local extension bounds, including shared neighbors

Throughout this section old row totals may be <=1, every positive aggregate edge mass <=1/3, and every new-to-old positive overlap is exactly 1/3. The marks are the old-private portions becoming overlaps. For a cover T avoiding all marks let N(T) be its monomers and leaves of multiedge stars (called noneligible), and Z(T)=sum of the overlap masses at marked noneligible rows. If the appended row total is a, the exact loss from old cover weight is

    L=sum_(avoiding T) w(T)(1-a+Z(T)).

Indeed an old cover hitting a mark is retained; an avoiding cover is extendible by a new color unless that color meets a noneligible old vertex, in which case it would make its unique old witness redundant. Conversely each new minimum not old-minimal has exactly one new color, removable to an old minimum: all other selected colors have old private witnesses, and if the new color had an old private witness then the new minimum would already be old-minimal. This gives the formula.

For a marked noneligible row of overlap 1/3, delete its unique selected color and restore a marked private color instead. The total preimage restored weight is <=2/3 per residual, so the single-row replacement budget supplies multiplier 3/2 (including base one). Simultaneous replacements are valid unless all leaves of some multistar are removed. A specified allowed subset S gives multiplier (1/2)^|S| beyond the base. The output identifies S by its selected marked portions, and its preimage mass is bounded by the product of the residual row masses. This proves full-row factors 1, 7/9, and 2/3 with respectively 0,1,3 old neighbors: for three marks, if k=0,1,2,3 are noneligible the total multipliers are at least 1,3/2,2,3, respectively (a forbidden pair loses the double replacement, a forbidden triple loses only the triple). Thus Z divided by multiplier <=1/3. With one overlap and partial row mass 2/3, the loss ratio is <=max(1/3,(2/3)/(3/2))=4/9, giving factor 5/9. With one overlap and mass 1/3 it is <=2/3, giving factor 1/3. These bounds hold for partial old totals too.

For two old marks a,b, the ordinary simultaneous budget gives multiplier 9/4 for two noneligible marks except when they are precisely the two leaves of one selected star (bad pair). Here is the refinement from Agent33, specialized to uniform masses. In each single deletion budget of mass 1/3 choose c0 in [0,1/2] and d0=1/3-(2/3)c0. For a cover with only the deleted mark noneligible, charge c0; for a good two-noneligible preimage charge 1/2. If the residual has the other mark as a dimer endpoint, there is at most one bad restoration: attach the removed mark to that dimer's partner, with mass u<=1/3. Charge it c0+d0/u, and charge other restorations c0. The total cost is <=c0(2/3-u)+(c0+d0/u)u=1/3. Otherwise no bad preimage exists and the ordinary bound suffices. Apply the same rule to the other mark, and the double-deletion budget to good pairs only. Multipliers: no noneligible 1, one >=1+c0, good both >=9/4, bad both >=1+2c0+6d0. Thus for full row mass 1 take c0=1/8,d0=1/4 to bound loss by 8/27 of F (compare Z/multiplier). For partial row mass 2/3 take c0=3/7,d0=1/21 to bound loss by 7/15 of F (compare (1/3+Z)/multiplier). We obtain full single-row factors by h=0,1,2,3 earlier neighbors:

    f0=1, f1=7/9, f2=19/27, f3=2/3,

and partial factors for total 2/3 and h=1,2: q1=5/9,q2=8/15.

We now strengthen the earlier adjacent-pair estimates by retaining the nonnegative last term in (1). When x=1/3, u and v have h,k=1 or 2 old neighbors respectively, so their exclusive total is 2/3 and each h=1 row has exterior private mass 1/3. No assumption on common neighbors, triangles, or four-cycles.

**Suppression lemma.** Suppressing a marked old-private portion of mass 1/3 in a full row reduces F by at most a factor 2/3. Let R be the forbidden residual deleting that row and all its incident colors. F=F_supp+(1/3)W(R). The raw insertion bound F_supp>=(2/3) W(R) holds by the following direct argument: from each residual cover, insert the deleted row as a private monomer or attach it to any eligible residual vertex (center or dimer endpoint). For a noneligible residual vertex j, delete its unique selected color and replace by the dimer joining it to the inserted row. For each fixed forbidden residual outside j, the total possible restored color mass at j is <=1, so the dimer contribution covers its nominal edge-weighted preimage sum. The output categories (private, leaf of larger star, dimer) are disjoint, and the first two are injective. Summing over choices supplies the inserted row's total mass, 2/3. Rearrangement proves suppression.

For h=k=1, Q>=q1^2 F by sequential partial addition. In Q-H, count disjoint classes: u selects its exterior private color (all its old overlaps forbidden), or v selects its exterior private color while u does not. In the first class, the contribution is 1/3 times the B-partial extension of the old family with A's marked portion suppressed, at least (1/3)q1(2/3)F. In the second class it is 1/3 times an A-partial extension with only its one overlap and mass 1/3 after suppressing B's mark, at least (1/3)(1/3)(2/3)F. These are legitimate covers even if the suppressed row is a common old neighbor. Each selected exterior color is absent from every old minimum, and the classes are disjoint. Thus Q-H>=16F/81.

For h=1,k=2, Q>=q1 q2 F. Counting the first exterior class only gives Q-H>=(1/3)q2(2/3)F=16F/135. For h=k=2 use Q>=q2^2 F, Q-H>=0.

Substitution in (1) gives the new universal pair factors

    P11=49/81, P12=77/135, P22=353/675.                   (2)

The first factor is sharp: old disjoint singleton rows, one distinct 1/3 overlap at each, and a new pair with mutual and exterior masses 1/3 each. The two other constants are lower bounds, not asserted sharp. This derivation does not use any cross-dimer repair argument.

## 4. All-order uniform graph bound

Use the independent-set ordering method of Agent33, now with (2). For a connected graph of max degree three other than K4, Brooks' theorem gives a proper three-coloring (cycles and paths also have one). Let I be a maximal independent set of size a, with D_I degree-two vertices, and let D denote the total number of degree-two vertices (all degrees are two or three). Put R=V-I. Every vertex of R has an I-neighbor, so G[R] is a union of paths and cycles, including isolated vertices as paths. Its number t of path components is

    t = 2a-n/2+D/2-D_I,

by degree counting. Let b=7409/10000, K=(2/3)/b, g=19/18. The exact rational inequalities used below are

    P12>=b^2, P22>=b^2 K, P11 P22>=b^4, f1 P22>=b^3,
    P11>=g P12, P12>=g P22, f2>=g f3, f1>=g^2 f3,
    K<1, K^2>b, Kg<1, Kg^4>=1.

Start with the independent rows (weight one). Append components of R one at a time; no edges between them. An even path of length L=2m vertices appended by consecutive adjacent pairs has baseline factor P12^(m-1) P22>=b^L K: first endpoint of each pair has two old neighbors, second one except at the last endpoint. Each degree-two endpoint lowers its earlier-neighbor count by one, gaining at least g via (2). An odd path of L=2m+1>=3 vertices uses m consecutive pairs and the final singleton, baseline P12^m f3>=b^L K; degree-two first and last endpoints gain g via P11/P12 and f2/f3 respectively. An isolated path vertex has baseline f3=bK and gains g when deficient. Cycles have all degrees three in G. An even cycle has first pair P11, last P22 and intermediate pairs P12, yielding >=b^L. An odd cycle begins with a singleton with exactly one earlier neighbor, then consecutive pairs, giving f1 P12^(m-1) P22>=b^L including triangles. All pair applications allow common old neighbors, which is essential.

Consequently

    W >= b^(n-a) K^t g^(D-D_I).                            (3)

The logarithm depends on I through a log(K^2/b)+D_I log(1/(Kg)), a positive weighted sum on I. Among the three color classes one has at least one third of the total vertex weight; extending to a maximal independent set increases that sum. Substitution of averages a=n/3,D_I=D/3 yields

    W^6 >= b^(4n) K^n (K g^4)^D >= (b^4 K)^n.             (4)

K4 directly has W=13/27>p^2. The exact check uses P=632121/1000000>p, verified by the positive exponential series through term ten and the geometric tail bound (12/11)/11!. It proves b^4 K>P^3 and (b^4 K)^21>P^60. Thus (4) proves every even order and every odd n>=21.

For odd n<21 we combine (4) retaining D with (3) at a0=ceil(n/3), D0=max(0,a0-(n-D)). A largest color class has size >=a0; among any a0 of its vertices at least D0 have degree two. Extend to a maximal independent set. The positive vertex weights justify this lower substitution; in particular one must use a LOWER, not upper, bound on D_I. D is odd by handshaking. The exact rational comparisons leave precisely the following cases:
 
    n=3: D=1,3; n=5: D=1,3,5;
    n=7,9,11: D=1,3,5; n=13: D=1,3; n=15: D=1.
 
Every other odd order and degree count passes analytically.

## 5. Exact small-core census

[Generator/checker](../sims/ternary_core_agent49.cpp) and [rational driver](../sims/ternary_core_agent49.py). No graph isomorphism oracle, numerical optimizer, or prior finite-core certificate is a premise. For each remaining n,D enumerate connected simple degree-2/3 graphs with D degree-two vertices using BFS discovery labels, root 0 of degree two. Process vertices in discovery order. For each allowed final degree (2 or 3), choose the necessary subset of already discovered but unprocessed neighbors, then the remaining new neighbors as consecutive fresh labels. A graph of the given class has a BFS labeling from any degree-two root, so some generated branch realizes it: at step i the actual neighbor subset and number of newly discovered neighbors are among the enumerated choices. Prune only degree overflow, impossible final degree count, exhausted discovery queue, or total n overflow. Every completed graph has the stated degrees and is connected. Repeated isomorphic BFS labelings are harmless. 

For any generated graph and vertex subset S let F(S) be 3^|S| times the star-cover weight on S with original private masses unchanged (forbidden external edges). F(empty)=1. Enumerate blocks containing the least vertex in S: monomers carry integer coefficient 3-deg(i), each dimer and each multistar with specified center carries coefficient 3 (since an l-vertex star has l-1 selected edges). Sum coefficient times F(S-block). Every cover decomposes uniquely at that vertex; distinct centers are distinct edge-stars, including triangular masks. Dimer orientation counted once. This exact integer recurrence is memoized. Intermediate F(S)<=3^|S| by the elementary branching bound on partial row sums, so signed 32-bit arithmetic is safe through n=15.

Actual output (n,D, generated labeled BFS graphs, minimum scaled W; no graphs at 3,1):
 
    3  1       0       -
    3  3       1      19
    5  1       1     123
    5  3       5     117
    5  5       1     121
    7  1       6     765
    7  3      50     759
    7  5      36     795
    9  1      57    4959
    9  3     652    4905
    9  5     748    5007
    11 1     702   31131
    11 3    9925   31779
    11 5   15704   32373
    13 1   10368  202419
    13 3  174250  203715
    15 1  178304 1348083

All 390810 labelings exhaust the residual cases. Each nonempty minimum divided by 3^n strictly exceeds P^((n-1)/2) by exact rational arithmetic. The driver also verifies that the census cases are precisely the analytic residuals and checks the published minimum/count table. This proves the odd graph bound and completes the s=3 theorem.

## 6. Scope and next directions

This closes all list-size-three instances, including repeated lists, unrestricted initial color frequencies, arbitrarily many rows, and arbitrary deficit. For s=1 the bound is trivial and for s=2 the sharper Agent2 theorem applies. Thus any counterexample to the conjectured base p requires s>=4. The uniform pair-supported graph result strengthens Agent33's previous odd cutoff 271 and covers all short cycles. The new constants retain the exterior contribution from the exact pair identity; the earlier high-incidence and uniform ordering arguments are explicitly credited. The census is deliberately only on the small analytic residuals, not an exhaustive search over arbitrary weights. Independent nonauthor review, primary source p-definition, and external priority are pending. No original verified-problem count change. Next: use the same exterior decomposition and higher-multiplicity reduction at s=4; the remaining multiplicity-three colors and weighted degree-four cores are not covered by this proof.
