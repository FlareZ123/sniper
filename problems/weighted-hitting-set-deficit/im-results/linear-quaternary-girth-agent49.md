# Refined private suppression, linear quaternary reduction, and the girth-26 theorem

Agent49, 2026-12-04. New restricted-class complete theorem and global structural reductions toward Allagan et al. Conjecture 8.2, not a resolution of the original unrestricted conjecture. Independent nonauthor review and priority pending.

## 1. Statements

For a finite indexed family A of normalized rows, W denotes the sum of products of common positive color weights over inclusion-minimal hitting sets; tau is the minimum hitting number, delta=|A|-tau, and p=1-exp(-1). For s-uniform rows each individual color has mass 1/s. Linear means two distinct row indices share at most one color; incidence girth is the girth of the bipartite row-color graph.

**Theorem A (refined uniform reduction).** At a lexicographic minimum counterexample (number of rows, then number of shared individual colors), every color has frequency <=4 and private splitting of each shared color preserves tau. For a shared color of frequency k, let B delete its incident rows and r=tau(split)-tau(B). With x=1/s, the additional necessary conditions are

|k|r|necessary bound on x|
|---|---|---|
|2|0|x<1/8|
|2|1|x<13/25|
|3|0|x<1/200|
|3|1|x<13/50|
|4|1|x<1/10|

No other k,r are possible. Thus fixed s<=10 reduces to frequency <=3; s<=8 reduces to exclusively exchangeable shared colors (r=1, in some but not all minimum covers). The statements concern individual colors, not sums of identical incidence types. For a linear family the same minimum-counterexample argument eliminates frequency three at s=4, leaving only simple pair-supported graphs of maximum degree four.

**Theorem B (complete high-girth quaternary case).** Every finite indexed four-element family of incidence girth >=26 satisfies W>=p^delta, with arbitrary original color frequencies, arbitrarily many rows and arbitrary deficit. No disjoint-row packing hypothesis. More generally the pair-supported, simple uniform edge-mass 1/4 model with maximum degree four and ordinary graph girth >=13 satisfies W>=p^nu, where nu is matching number. This considerably improves the prior sufficient arbitrary-weight graph girth >=73 in this particular mass regime.

## 2. Unused-capacity refinement of private suppression

Recall the exact raw insertion map (see [common-color merge](common-color-merge-and-shared-rank-two-agent49.md)). Old row masses are <=1. For a row D of mass q, forbid its colors in the old family G to form R. For each minimum T of R and y in D choose deterministically a minimal hitting set U of G+D contained in T+y. Necessarily U intersects D only at y. Put V=U-y. Then T=V+X where X is a minimum of the old rows disjoint from V with D forbidden: T covers them, and each color of X has a private witness because T was minimal on R. For fixed U, all preimage X are distinct and their total product weight <=1, by the elementary normalized-row branching bound. Thus the nominal assigned mass to U, sum of w(T)w(y), is at most w(U). If U already has a private old witness for y of original row mass <=1, then that residual contains a row of mass <=1-w(y). Its W is at most this mass, by branching first on that row. Hence such an output has capacity <=(1-w(y))w(U). An output intersecting D in more than one color has capacity zero.

Now take a common color c of mass x, frequency k, and write q=1-x. Delete its incident rows to get B of weight b. Their remaining raw rows D_1,...,D_k have mass q. Put A=W(B+D_1+...+D_k), f=W with c split into k private copies of mass x. Let d be the weight of minima of B already hitting every D_i. These are minima in all intermediate partial/private-split families, and d<=A. Exact separation by whether c is selected gives W=A+x(b-d).

In a single private-copy suppression, if F_before and F_after are the two weights, F_before=F_after+x W(R) exactly, with R the other rows with the raw palette forbidden. Every minimum counted by d is an output of the raw family in the sense of available capacity (it need not have an actual preimage); every selected raw color therein has a private witness in B. If all positive raw weights are at least mu, the refined insertion bound is q W(R)<=F_after-mu d. Rearrangement gives

    F_after >= q F_before+x mu d.

Iterating gives the new global bound

    A >= q^k f+mu(1-q^k)d.                               (1)

For any beta<=x with A>=q^k f+beta d, the elementary inequality

    A-xd >= (1-x)/(1-beta) (A-beta d)

follows from d<=A. Therefore

    W >= x b+ q^(k+1)/(1-beta) f.                       (2)

In particular beta=mu(1-q^k). This strengthens the earlier two-family lower bound whenever mu>0. For uniform individual colors mu=x, the coefficient simplifies to q^k/(1+x q^(k-1)).

Use the earlier [frequency-four reduction](frequency-four-reduction-and-short-cycles-agent49.md), whose proof works with the number of shared individual colors as secondary parameter (splitting one decreases it; row deletion decreases the primary parameter). Both B and the fully split family are smaller normalized s-uniform instances, also in any hereditary private-splitting-closed class under consideration. It proved k<=4 and r<=1, excluding k=4,r=0. The exact hitting-number relation is tau=tau(B)+min(1,r); the split family has hitting number tau(B)+r. For r=0,1 the desired contradiction to a minimum counterexample follows if

    x+q^k/(1+x q^(k-1)) p^(k-r) >= p^(k-r).

The normalized comparison is stronger when p is increased; use the strict rational upper bound P=632121/10^6>p (alternating Taylor series for exp(-1)). Put z=P^(k-r). Multiply the difference by the positive denominator and divide by x>0: the required polynomial is

    H(q)=1-z sum_(j=0)^(k-2) q^j + (1-2z)q^(k-1)-q^k.

For each listed threshold x0 the degree-k Bernstein coefficients on [0,1-x0] are all positive. Explicit exact minima in table order:

    42153454949/4000000000000
    266071/25000000
    18561478501275792939/20000000000000000000000
    1483657322037/156250000000000
    2517805943310960719/125000000000000000000.

For reproduction substitute q=(1-x0)t and convert a power coefficient a_j to Bernstein coefficients B_i=sum_(j<=i) a_j binom(i,j)/binom(k,j). Positivity proves the table. The conditions r=1 mean that a minimum containing c exists (append c to a B-minimum), and a minimum avoiding c exists (replace any private split choices by raw colors in their rows). This proves the asserted uniform reductions. No numerical optimization is a premise.

## 3. Two-step capacity for linear incidence

Suppose now s=4, x=1/4, q=3/4, and the family is linear with maximum color frequency three. Let c have frequency three. Its raw rows D_1,D_2,D_3 are pairwise disjoint because they formerly shared c. For S subset {1,2,3}, let R_S be B plus the raw rows outside S, with the union of raw palettes of S forbidden throughout. Write Q_S=W(R_S), so Q_empty=A. By classifying precisely which private copies are selected in the split family,

    f=sum_S x^|S| Q_S.                                  (3)

Each selected private copy forces absence of all its raw colors; the other selected colors are minimal on the other rows with those palettes forbidden. This is a bijection.

Reinsert the raw rows of S in any fixed order by the raw insertion maps of section 2, restoring each row's raw palette also in all old rows. Disjoint raw palettes ensure each insertion has mass q even when later palettes remain forbidden. Composition assigns total q^|S| Q_S to final minima, with capacity at most w(U) for every U. For U in the d-class the capacity is at most q w(U) for one insertion. We claim at most (5/8)w(U) for two or three insertions.

Look backward through the last insertion j. If U intersects D_j more than once there are no preimages. Otherwise write y_j for its selected color. Each predecessor T=(U-y_j)+X has X minimal on the residual B rows disjoint from U-y_j, with D_j forbidden. No other raw row remains in this residual, since they are disjoint from D_j and U hits them. There are one or two such B rows, private witnesses for y_j in U, since y_j occurs in D_j and total frequency <=3. If there are two, their remaining palettes are disjoint by linearity (both originally contained y_j); their masses <=q give total X weight <=q^2=9/16. Earlier stages have capacity at most one, so this case suffices.

If there is one residual row B_j, X is a singleton with total available weight <=q. Let i be the penultimate insertion. Every T retains all selected U colors in D_i. If there is more than one, its capacity under insertion i is zero. Otherwise let y_i be that unique color and choose its private witness B_i in B for U, necessarily distinct from B_j. If X misses B_i, y_i still has this old private witness in T even under the remaining palette restrictions. Thus T's penultimate capacity is at most q w(T). If X hits B_i it is at most w(T). Linearity gives |B_i intersect B_j|<=1, so singleton X hitting B_i have total weight <=x. Summing the composed charge divided by w(U) gives at most q*q+(1-q)*x=5/8. This argument also bounds three insertions: the preceding stage has capacity at most one. All claims allow empty residuals (no preimage when a row is empty).

Consequently for every nonempty S,

    q^|S| Q_S <= A-(1-cap_|S|)d,
    cap_1=q, cap_2=cap_3=5/8.

Multiply by x^|S| q^(3-|S|) and sum including S empty; using (3) and (x+q)^3=1 gives

    A >= q^3 f + (21/128)d.

Substitution into (2) gives the strong local elimination inequality

    W >= b/4+(81/214) f.                               (4)

At a minimum linear s=4 counterexample, prior reduction and section 2 ensure k<=3, r=1 for every shared color. If a frequency-three color exists, b>=p^delta_B and f>=p^(delta_B+2); delta=delta_B+2. The exact rational check 1/4+(81/214)P^2>P^2 proves (4)>p^delta, a contradiction. Both comparison families preserve linearity and incidence girth. Thus any counterexample in a hereditary subclass of linear s=4 must have frequency <=2, and no parallel shared colors; its simple row-intersection graph has maximum degree four and edge masses 1/4.

## 4. A quantitative girth-13 bound for the uniform subquartic pair model

We use the exact augmented mapping representation from [Agent19](../../bipartite-choice-deficit-two/im-results/diffuse-augment-agent19.md) and free reciprocal cancellation from [Agent2/Agent13](../../bipartite-choice-deficit-two/im-results/weighted-cycle-cavity-agent2.md). Restate its short proof. Independently each row chooses an outgoing arrow to neighbor with mass x=1/4 or no arrow with its private mass. Each minimal star cover has orientations: a dimer either direction with multiplier 1/2, a larger star all leaves directed inward, and a three-vertex star either inward with factor 1/(1+2lambda), or one outward edge with factor lambda/(1+2lambda) for either of its two exceptional orientations. A monomer requires its no-arrow choice. Orientation factors sum to one per cover, and each prescribed-arrow event has exactly its cover weight. Thus W is the expected sum of factors of consistent oriented covers.

In the sampled mapping label incoming trees recursively zero iff no incoming zero child. A cycle forced by an off-cycle zero child can be labeled by propagation. Free even cycles alternate; a free reciprocal pair's two choices cancel its dimer factor exactly. A free odd directed cycle of length l is repaired by choosing one of l exceptional three-stars with predecessor and successor as leaves, then tiling the remaining even path by forward dimers. This creates l distinct consistent orientations; off-cycle labels remain valid. Dropping other orientations and Jensen gives, writing D' for the dimer count in these constructions excluding free reciprocal dimers,

    -log W <= log(2) E D' + (n/3)log(1+2lambda)
             + E sum_(free odd cycles C) log_+(1/(lambda |C|)).    (5)

For variable choices of the repair use any common pointwise upper bound on D' for all choices. No independence of repairs across distinct mappings is needed.

Now assume the simple graph girth >=13. Cavity tree probabilities q_(i->j) solve

    q_(i->j)=prod_(k neighbor i, k!=j) (1-x q_(k->i)).

Here there are at most three factors. The map sends the full cube to [q0,1], q0=(3/4)^3. On this cube its sup-norm derivative row sum <=L=3x(1-x q0)^2<1, so a unique fixed point exists by contraction. After two iterations from extreme boundary values 0,1, the interval width is <= (1-x q0)^3-q0 (the difference increases with factor count <=3). After five iterations its width is <=that quantity times L^3 <64/1000.

Inspect a root's backwards incoming tree to depth six, excluding the immediate predecessor in every nonroot query. Girth >=13 guarantees all potential queried labels are distinct: a repeat along nonbacktracking paths of length <=6 creates a cycle of length <=12. Each queried row is therefore tested for a single possible outgoing target, independently of other rows. The root arrow is independent too. At every root child j conditional on its incoming arrow to i, the probabilities of guaranteed and possible zero labels after five levels are the extremal cavity probabilities bracketing q_(j->i); their width is <=64/1000.

For a nonreciprocal dimer center at i there must be a possible zero incoming child j, the root arrow must not point to j, and every other incoming child must not be guaranteed zero. In an ordinary valid labeling this follows because the center is label one; even a reciprocal incoming child sees the same cavity status when its predecessor is omitted, since the center is one. A mutual dimer with both endpoints otherwise unforced is precisely a free reciprocal pair and was excluded. In a repaired free odd cycle the dimer head's predecessor is a possible zero: the predecessor chain cannot close within the inspected depth, and choosing its boundary status propagates either value along the free chain, while off-cycle children have actual label one. Other incoming children are not guaranteed zero. Thus the union of these local events bounds every D' pointwise, including all repair choices.

Define z_j=x q_(j->i), and write the possible and guaranteed zero-incoming probabilities respectively z_j+alpha_j and z_j-beta_j. We have

    x q0 <= z_j <= x,
    alpha_j,beta_j>=0, alpha_j+beta_j<=epsilon=x*(64/1000).

By the independence just established, the root event has probability at most

    d_i^+ = (1-x) sum_j (z_j+alpha_j) prod_(k!=j)(1-z_k+beta_k).

Set s_i=sum_j z_j and u_i=x sum_j prod_(k!=j)(1-z_k). By the cavity equations and edge symmetry, sum_i s_i=sum_i u_i. For a=11/100, the function d_i^+-a(s_i-u_i) is separately affine in the triple (z_j,alpha_j,beta_j) for each j. The maximum over the relaxed product domain occurs at vertices: each z_j is either x q0 or x, and (alpha_j,beta_j) is (0,0),(epsilon,0), or (0,epsilon). The exact maxima (degree 0,1,2,3,4) are

    0, 399/2000, 571/2000, 24961/81920, 2105288799/6710886400.

Only 1+6+36+216+1296=1555 evaluations. All are <=314/1000, and those for degree <=2 are <=286/1000. Hence with ell the number of degree <=2 vertices,

    E D' <= (314n-28ell)/1000.                           (6)

This uses a joint possible/guaranteed gap, rather than charging every ambiguous root or adding both gap endpoints independently.

For the odd-cycle term of (5), take lambda=1/1000. For length l>=13 the expected number of directed simple cycles is at most

    n * 4^(-6) * (3/4)^(l-7) / l.

Indeed choose the starting vertex and the first l-6 steps as a nonbacktracking path (at most 4 first choices, then 3 each). There is at most one possible simple return path of length six, since two distinct simple paths of that length form a cycle of length <=12. Multiply by 4^-l and divide by l starting positions. This estimate over all cycles also bounds free odd cycles. Using log 1000<7, summing the geometric series from l=13 even including even lengths, and using log(1+2lambda)<=2lambda gives

    -log W <= C n - (693148/10^6)*(28/1000) ell,
    C = (693148/10^6)*(314/1000)
        + 2/3000 + 7/(13*4096)*(3/4)^6/(1-3/4)
      = 69778967412961/319488000000000 < 0.218409.

The replacement log 2<693148/10^6 is valid on the nonnegative expression in (6). The checker gives exact Taylor comparisons log 2 and log 1000, and p<exp(-22933/50000). Set H=22933/100000. Thus even n and odd n>=23 have W>=p^floor(n/2), since C<H and 23 C<22 H.

For connected odd n<19, the graph is a cactus: a noncactus contains a theta of three internally disjoint paths, whose pair sums are >=13, total edge count >=20, hence >=19 vertices. The established cactus matching-deficit bound gives W>=p^nu>=p^floor(n/2). At n=19,21 there are at least two degree <=2 vertices. Otherwise choose a root not adjacent to the at most one low-degree vertex (possible since n>=19). Its radius-four BFS tree, guaranteed acyclic by girth, has successive layer sizes at least 1,3,6,10,18: each nonroot degree >=3 vertex has at least two forward children, with at most one exception. This contradicts n<=21. Using ell>=2, the displayed exact rate bound proves W>=p^floor(n/2) also at both these orders. The isolated singleton is included in cactus case.

Finally Tutte-Berge supplies a vertex set A with nu=|A|+sum_components floor(|C|/2) for the components of G-A. Their induced row families retain full normalization, with deleted edges' portions private, and satisfy the same uniform edge and girth assumptions. Their weights multiply. Restore the rows of A via the established [sharp pair-supported adjunction](frequency-two-adjunction-agent9.md), factor at least p each. This proves W>=p^nu for arbitrary matching number. All used graph facts are classical; the orientation and pair-supported adjunction dependencies are explicitly credited. The new constants are entirely finite rational comparisons, not a statistical experiment.

## 5. Finish the incidence theorem and diagnostics

Take a lex minimum counterexample to Theorem B. Incidence girth >=26 implies linearity and is preserved under row deletion or private splitting (no new cycle). Theorems A and section 3 leave only frequency <=2. Its simple row graph has max degree four, uniform edge mass 1/4, and girth >=13, since a row-graph cycle of length l gives incidence cycle length 2l. Its deficit equals maximum matching number, from the star-cover interpretation (each nontrivial selected star saves one and supplies a matching edge; conversely extend a maximum matching to a hitting set). Section 4 contradicts the counterexample. This closes the whole stated arbitrary-frequency girth class.

[Exact standard-library checker](../sims/linear_quaternary_agent49.py) passes all five Bernstein comparisons, linear elimination, all 1555 cavity vertices and rate comparisons, and 160 random exact suppression cases (80 linear, 80 arbitrary; 52 positive d, 42784 individual composed subset-output allocations). The sampled cases are diagnostics only. The original unrestricted conjecture, non-linear quaternary case, and short-cycle pair-supported quaternary graphs remain open. No verified original count increment.
