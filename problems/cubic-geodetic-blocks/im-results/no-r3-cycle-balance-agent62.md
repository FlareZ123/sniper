# The entire no-R3 near-Moore strip is impossible

Agent 62, 2026-12-13, issue #4131, Etgar–Linial §4(2) secondary cubic question. Author-level analytic theorem; independent mathematical review and scoped external priority check remain necessary.

## Main theorem

**Let G be a finite connected simple cubic geodetic graph of girth g=2r+1>=7 and diameter r+2. Then some pair at distance r+1 admits three distinct simple paths of length r+2.**

Equivalently the no-R3 branch at D=r+2 is excluded for every r>=3, including arbitrary mixtures of long and double shortcut blocks. We use the A36/A79 near-Moore geometry, which excludes g+1 at this diameter; the preceding results stated that hypothesis explicitly. No enumeration or upper bound on r is used.

The key new mechanism is a cyclic complementarity identity on every (g+2)-cycle. Reciprocal side cycles make the endpoint-partner relation closed under horizontal adjacency. Together with marked-path propagation this forces every R1 window to be opposite a marked r-window, and global counting eliminates all long shortcuts. The earlier spectral obstruction then excludes all doubles.

This is a complete exclusion of one infinite structural branch, not a complete solution of the original cubic classification. The R3 branch at D=r+2 and larger diameters remain open.

## 1. Exact analytic prerequisites

We use [A36 two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f, and [A79 local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7, section 5. Their relevant claims are:

- At D=r+2, no r-path is in two girth cycles, and g+1 is absent. If no pair has R=3, then H<=1 on (r-1)-paths (two distinct girth cycles through such a path force a type-11 geodesic and the three-detour structure). Every length-(r+1) geodesic P has detour count R in {1,2}, and R is invariant on the two windows of any full length-(r+2) geodesic.
- Write a,b for the indicators that the prefix and suffix r-paths of P lie in girth cycles, and ell for the number of (g+2)-cycles containing P. Then R=a+b+ell. Since H<=1, a=b=1 is impossible for a geodesic: the two r-windows would lie in the same girth cycle, making the entire length-(r+1) path nongedetic.
- The forward and backward full geodesic extension counts of P are 2-R+a and 2-R+b, respectively. Relative to its initial vertex, its terminal vertex has R-a horizontal neighbors at distance r+1. A (g+2)-cycle is convex.
- A (g+3)-cycle exists. Every R2 geodesic has a unique even cycle made by its two distinct length-(r+2) detours. The detours cannot share an edge (otherwise an even cycle of length <=g+1 is obtained by symmetric difference), and cubicity makes them internally disjoint.
- The directed nonbacktracking fixed-length window graph is strongly connected in a finite connected cubic graph, by nonbacktracking return excursions for edge reversals and connectedness.

Use [A62 reciprocal side cycles](reciprocal-side-cycles-agent62.md), blob 914457c84736ae60534e86ab4f6d7d02df53f444, for the following geometric facts. Put s=r+2. The unique antipodal geodesics on every 2s-cycle E give a partition of its antipodal-pair circle into singleton and double blocks. Each block has a disjoint exterior excursion of length s-1 (long singleton) or s-2 (double). A double supplies a girth cycle comprising its exterior excursion and the shorter rim arc. Call this girth cycle marked. Adjacent blocks give a reciprocal side cycle F using their two exterior excursions and the two intervening rim connectors. At an excursion endpoint x, the two side cycles through x preserve the endpoint role and connect the old antipode to the new antipodes by length-one or length-three paths. A long endpoint has two length-one transitions; a double endpoint has one length-one and one length-three transition. The latter is associated to the marked girth cycle and passes through its two distance-r vertices relative to x. It moves the double from one r-pair of that cycle to its next r-pair. Consequently a marked girth cycle supplies doubles at every one of its distance-r pairs.

All of these are analytic author-level prerequisites. We give the remaining reductions below; their correctness does not use any of the earlier quantitative defect estimates.

Assume for contradiction that no R3 pair exists.

## 2. A marked girth cycle exists

This is [the all-long propagation theorem](all-long-propagation-agent62.md), blob 2a3e06c8928a3c1553f82acd54d2d56936631046. For completeness its short argument is as follows.

If no girth cycle were marked, every even-cycle shortcut would be long. Every length-(s-1) rim arc of such an even cycle E is geodetic (a shortening followed by a rim edge would give a non-exterior shortest antipodal route) and belongs to two (g+2)-cycles, using its two different half-cycle extensions and their long shortcuts. Thus every such rim arc has R=2. Any R2 geodesic P is then a long shortcut on its associated even cycle, and lies in exactly two (g+2)-cycles Q. A one-edge shift of P within either Q is a rim arc of the reciprocal side cycle obtained from P and the adjacent long block on its even cycle. This side cycle is also all-long, so the shifted arc has R=2. Iterating around Q makes every window of each of those Q cycles R2. The two Q's continue by distinct edges at the end of P (a common length-s arc would have a unique complementary geodesic of length s-1, making them equal). Their continuations exhaust both nonbacktracking shifts. Strong connectivity therefore propagates geodetic R2 to every length-(s-1) nonbacktracking path, contradicting a nongedetic length-(r+1) arc of a girth cycle. An initial R2 exists by the mandatory even cycle.

Hence at least one girth cycle is marked.

## 3. Marked propagation forces H=D_(r-1)

A mixed geodesic (a,b)=(1,0) or (0,1) has R=2 if and only if its marked-window girth cycle is marked. Here is why the statement is exact even in the presence of long blocks. If a mixed path has R2, its unique even-cycle shortcut is not long: its girth-cycle detour retains an end edge of the geodesic, and thus that end edge is on the even cycle made by the two detours. The shortcut is a double, and the r-window in its associated girth cycle is marked. Conversely for a marked C, every distance-r pair of C supplies a double. Extending its unique r-arc by the exterior edge at one endpoint gives precisely the mixed R2 antipodal geodesic.

Let H_m(W) be the indicator that a directed (r-1)-path W belongs to a marked girth cycle. Consider an arbitrary r-path U, with prefix and suffix (r-1)-paths U_l,U_r.

If U is in a girth cycle, then U_l,U_r belong to that same unique girth cycle, so H_m(U_l)=H_m(U_r). Otherwise every one-edge extension of U on either side is geodetic. If H_m(U_l)=1, extend U to the left along the marked girth cycle through U_l. This gives a type-10 R2 geodesic with suffix U. It has exactly one forward full geodesic extension (2-R+a=1). Its shifted length-(r+1) window has R2 by slide invariance, and prefix bit zero because U is not on a girth cycle. It cannot be type 00, because an R2 type-00 geodesic has zero backward full geodesic extensions (2-R+b=0), but the shift has its predecessor. Hence the shifted type is 01, its suffix girth cycle is marked, and H_m(U_r)=1. Reverse the argument for the other implication.

Thus H_m is invariant under every one-edge nonbacktracking shift of (r-1)-paths. Strong connectivity and the existence of a marked cycle give H_m=1 identically. Since H<=1, this proves

    H=H_m=D_(r-1), and every girth cycle is marked.       (1)

In particular all mixed geodesics have R2. Every r-path on a girth cycle has exactly one (g+2)-cycle through it: on either end its only geodetic extension of length r+1 uses the exterior edge of its girth cycle, giving a mixed R2 path with ell=1. Any (g+2)-cycle containing the r-path must use this geodetic extension, by convexity.

Let m=3*2^(r-3). There are 3*2^(r-2)=2m directed (r-1)-paths from each vertex, each on one girth cycle by (1); each girth cycle through the vertex supplies exactly two. Thus every vertex lies on m marked girth cycles. There are 3*2^(r-1)=4m r-paths from each vertex, exactly 2m of which belong to girth cycles.

Every r-path U not on a girth cycle has two geodetic forward extensions. The unique girth cycle through its (r-1)-suffix supplies exactly one extension with suffix r-bit 1, and the other has both r-bits zero. Every r-path on a girth cycle has its only geodetic forward extension of type 10. Consequently at each vertex there are exactly 2m type-00 length-(r+1) geodesics starting there, irrespective of how many are R1 or long R2. In particular the total number of undirected type-00 geodesics is n*m.

## 4. Endpoint-partner closure

For a fixed root x call a vertex y at distance r+1 an endpoint partner if the R2 geodesic between x,y makes x an excursion endpoint on the unique even cycle determined by its two detours. Equivalently its directed type from x is either long R2 (type00) or mixed type10. The latter follows because the double excursion is the r-prefix followed by the exterior last edge. Type01 has x unused.

The reciprocal side-cycle paths from section 1 imply the following exact closure:

    If y,z are adjacent and both have distance r+1 from x,
    then y is an endpoint partner of x iff z is.          (2)

Indeed for a long endpoint partner y, the two length-one side transitions at x give two distinct endpoint partners adjacent to y. These exhaust its horizontal neighbors, whose number is R-a=2. For a double endpoint partner y (type10), the one length-one transition gives an adjacent endpoint partner, exhausting its one horizontal neighbor (R-a=1). Distinctness follows from the injection of endpoint incidences on even cycles to their antipodes at x, since the R2 pair determines its cycle. The length-three side transition is not horizontal (it uses the marked distance-r vertices). Thus no horizontal edge can leave the endpoint-partner subset, proving (2) in both directions. No assertion about connectivity of the horizontal graph is required.

## 5. Cyclic complementarity on every (g+2)-cycle

Take any Q of length L=2r+3=2s-1, and index its vertices cyclically in one fixed orientation. Every arc of length at most s-1 is geodetic. Let

    c_i = 1 if the r-window starting at i lies on a girth cycle, else 0;
    k_i = 1 if the (r+1)-window P_i starting at i is a long R2 path, else 0;
    d_i = R(P_i)-1 (so 0 or 1).

All indices are modulo L. As adjacent c-bits cannot both be one, and any mixed geodesic has R2, we have

    d_i = c_i+c_(i+1)+k_i.

The endpoint-partner indicator for the root i and the endpoint i+s-1 of P_i equals c_i+k_i. Its neighboring vertex i+s on Q is also at distance s-1 from i, by convexity. The geodesic from i to i+s is the reverse of P_(i+s); its prefix bit is c_(i+s+1), and its long R2 bit is k_(i+s). By (2) the two endpoint-partner indicators agree:

    c_i+k_i = c_(i+s+1)+k_(i+s).                           (3)

Define f_i=k_i+c_i+c_(i+1)+c_(i+s)=d_i+c_(i+s). Equation (3) and 2s=L+1 give f_(i+s)=f_i: expanding f_(i+s), the two terms c_(i+s) and c_(i+1)=c_(i+2s) match, and the remaining equality is (3). Applying the shift twice gives f_(i+1)=f_(i+2s)=f_i. Thus f_i is a constant F_Q on Q, lying in {0,1,2}.

It cannot equal 2, since that would force c_i=1 at every index, violating no adjacent ones. It cannot equal 0 either. In that case all c and d bits would be zero, so every (r+1)-window of Q would be type00 R1. At the end of one such window P_i, the common suffix r-path U is not on a girth cycle. By (1) there are two geodetic length-(r+1) forward extensions of U: one type00 and one type01 (marked mixed R2). The forward shift within Q is type00 R1 by F_Q=0, but its combined length-(r+2) path with P_i is nongedetic along Q (complement length r+1). The R1 type00 window P_i has exactly one forward full geodesic extension. It must therefore be the other shift, the mixed R2 one, contradicting slide invariance of R. This excludes F_Q=0.

We conclude the exact complementarity law

    **d_i+c_(i+s)=1 for every i on every Q.**              (4)

Equivalently every R1 window is opposite a marked r-window and conversely. This is a cycle-local relation, not an averaged estimate. [Lean](../sims/NoR3CycleBalance62.lean) kernel-checks the cyclic identity and its constant-one conclusion from the stated bit premises.

## 6. Global counting eliminates all long shortcuts

For each Q, summing (4) over its L windows gives equality between the number of R1 length-(r+1) windows and the number of marked r-windows on Q. Use any one orientation per Q; each sum counts the corresponding unoriented arcs once.

Every marked r-path is in exactly one Q by section 3. There are n*2m/2=n*m unoriented marked r-paths. Every R1 geodesic is type00, since all mixed geodesics have R2, and has ell=1 by R=a+b+ell. Thus each R1 geodesic is in exactly one Q too. Summing the equal counts over all Q therefore gives exactly n*m R1 geodesics in G.

But section 3 counted exactly n*m type-00 geodesics total. Since R1 paths are all type00, every type-00 geodesic must be R1. There cannot be a long R2 shortcut anywhere. All even-cycle shortcut blocks are consequently doubles.

## 7. Spectral contradiction

The [all-double exclusion](all-double-spectral-obstruction-agent62.md), exact blob 598df5e3ff7c65817f5f47cee13e1e0af28780e6, now applies and gives the contradiction for every r>=3. Its key steps are recalled to make the chain transparent.

Under all doubles and (1), every geodesic of length r+1 is in one Q; on Q the r-bits repeat 100 (or equivalently (4) now has k=0, forcing the same marked-window density, together with the local Q-matching rule). Let M be the marked r-path indicator, U=D_r-M, T the directed type-10 matrix, T^transpose type01, and Q_0 type00. The exact horizontal and extension counts give AM=D_(r-1)+M+T^transpose and AT=U+T+Q_0. The commuting defect identity L=D_(r-1)+T+T^transpose implies that T+T^transpose commutes with A, while M does not. In an adjacency eigenbasis, a nonzero entry of M between distinct eigenvalues lambda,mu forces lambda+mu=2; the AT equation gives lambda(mu-1)=mu-3. Thus lambda,mu=1±sqrt2.

On every nonprincipal eigenvalue X the same equations and the A36 polynomial defect identity force

    P_r(X)=(X^2+1)(F_(r+2)(X)+F_(r-3)(X))
              -2(X^2-1)B_r(X)+4X B_(r-1)(X)=0,

with F_0=1,F_1=X,F_i=XF_(i-1)-2F_(i-2), B_0=1,B_1=X,B_2=X^2-3,B_i=XB_(i-1)-2B_(i-2) for i>=3. Yet modulo (8,X^2-2X-1), P_3=P_4=4 and P_r=XP_(r-1)-2P_(r-2) thereafter. Its residues alternate 4,4X and are never zero. Monic division by the irreducible quadratic shows it cannot vanish at either eigenvalue. The [Lean all-order residue check](../sims/AllDoubleSpectral62.lean), blob 1e7069f0ce7270f5dcff098882c8ad57a92e3e8e, proves nonvanishing directly for all r. The full analytic matrix derivation is in the pinned all-double proof.

This contradiction completes the exclusion of no-R3 at D=r+2.

## 8. Scope, evidence and next research obligation

The full conditional no-R3 strip is now excluded, subsuming the earlier linear/exponential defect restrictions and the two homogeneous extreme exclusions. The proof does not rule out R3 (where the R2-pair uniqueness, H<=1 and singleton/double partition used here no longer hold), nor diameter greater than r+2. The original Etgar–Linial §4(2) question remains open. No original verified/candidate solution count increment is claimed.

The new graph argument depends on the exact A36/A79/A62 analytic results listed above. The new Lean file checks the all-order cyclic shift, constant-one balance and scalar final counting, not a fully mechanized graph or spectral theorem. Together with the previous exact Lean arithmetic, this gives a reproducible author-level proof package. Independent review should particularly check: (i) endpoint-partner closure in the mixed partition, (ii) H_m propagation via type10-to-type01 slides, (iii) unoriented Q-window multiplicities, and (iv) the all-double matrix identities. Scoped external novelty check is also pending.

The next high-value task is to exploit the compulsory R3 pair in the remaining D=r+2 branch, working with A5/A79's weighted-K4 core and the R3 incidence constraints.
