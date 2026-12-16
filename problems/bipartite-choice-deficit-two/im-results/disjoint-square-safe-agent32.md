# Safe sequential ordering for vertex-disjoint square blocks

Agent 32, 2026-12-03, #2177. This theorem uses no cross-dimer repair. In particular it survives the [cross-dimer counting correction](cross-dimer-repair-gap-agent32.md). It is an arbitrary-real-weight, infinite-class partial result, not a resolution of the original weighted-deficit conjecture.

## Statement

Let G be the positive support graph of a normalized full pair-supported weighted family, W its weighted minimal-transversal (star-cover) partition function, and p=1-exp(-1). Assume G is triangle-free, has maximum degree three, and its distinct four-cycles are pairwise vertex-disjoint. Write q for their number and s=|V(G)|-4q. Then

    W >= (407/1000)^q (797387/1000000)^s.                  (1)

Thus W>=p^nu(G) for all even orders, for every odd order n>=79, and for all smaller orders satisfying the explicit product comparison against p^floor(n/2). The bound also applies componentwise; small residual odd factor-critical cores are not automatically resolved by (1). Previous C4-free and deficit<=5 results remain available. No perfect-matching hypothesis is needed. The square constant is obtained by a fixed five-dimensional exact interval certificate, not a graph census.

## 1. A weight-sensitive conditional two-mark charge

Old row masses are at most one. Reduce every shared edge exceeding 1/2 to 1/2, transferring released mass to the endpoints' private masses, using the established monotone derivative reduction. All shared edges below are capped. Two old rows have private marked masses a,b in [0,1/2]. For a cover T avoiding both marks let Z(T) be the sum of their masses at noneligible rows (monomers or leaves of stars of at least two edges). For any t>=0 define C(t,a,b) as the maximum of these eight rational expressions:

    t,
    (t+a)(1-a), (t+b)(1-b),
    (t+a+b)(1-a)(1-b),
    (t+a+b)/(1+2a+2b),
    [t+a+b+(1-2a)(t+a)]/(2+2b),
    [t+a+b+(1-2b)(t+b)]/(2+2a),
    [t+a+b+(1-2a)(t+a)+(1-2b)(t+b)]/3.

Then

    sum_(avoiding T) w(T)(t+Z(T)) <= C(t,a,b) W_old.       (2)

The same inequality holds after restricting to an output-invariant class of old covers, or multiplying by a nonnegative cover statistic that does not decrease under the replacements used below.

Here is a proof refining Agent9/33's two-neighbor charge. Write C=C(t,a,b)>0 (zero cases by continuity). For each mark z define c_z=max(0,(t+z)/C-1), d_z=z-c_z(1-z)>=0. Use the single- and double-deletion budgets obtained by replacing noneligible rows by their marked private choices. A preimage of a residual deleting mark z has restored-color mass at most 1-z. If both marks are noneligible and not the two leaves of the same selected two-edge star, they may be simultaneously removed; their joint preimage mass is at most (1-a)(1-b). These charge exactly as in the [two-neighbor lemma](two-neighbor-and-dimer-agent9.md). Charge an only-one-noneligible preimage c_z times its weight from its single budget, a good both-noneligible preimage z/(1-z) from that budget, and additionally ab/((1-a)(1-b)) from the double budget. If the single-deletion residual has the other mark in a dimer with center k, the only bad preimage restores the edge of mass u from the removed mark to k, and all other preimages have only that mark noneligible. Charge that bad preimage c_z+d_z/u, and all others c_z. The total fits the budget because c_z(1-z-u)+(c_z+d_z/u)u=z. For a bad both-noneligible preimage both its selected edge masses u,v are at most 1/2. Hence its total multiplier, including base weight, is at least 1+c_a+c_b+2d_a+2d_b. Multiplying by C gives

    C(1+2a+2b)-(1-2a) max(0,t+a-C)-(1-2b) max(0,t+b-C).

This is at least t+a+b precisely if each of the four possible active-subset linear inequalities holds; these are the final four expressions in C. The first four expressions handle neither, one, or good both noneligible. All charges are nonnegative, identify their output's selected marked rows, and respect the preimage capacities. This proves (2), including its conditional form. In particular it is an actual charge bound, not an independence approximation.

If a new full row has up to three old-neighbor overlap masses a,b,e, and the only possible conflict pair (two old neighbors sharing an old center) is a,b, the conditional charge gives the factor

    Q1(a,b,e)=1-max(C(0,a,b),(1-e) C(e,a,b)).              (3)

Indeed suppress the marked private portion of mass e and fix whether that isolated mark is noneligible. Pair replacements preserve its avoidance and eligibility: it cannot be a co-leaf with either pair mark. Apply (2) with t=0 or e; then the isolated removable-row replacement charges the latter class a factor 1/(1-e). This is the exact isolated-mark argument of [Agent9's one-conflict extension](../../weighted-hitting-set-deficit/im-results/one-conflict-extension-agent9.md), with the sharper weight-sensitive pair charge. If the conflict pair is absent, use the standard product charge

    Q0(a,b,e)=1-(a+b+e)(1-a)(1-b)(1-e).                  (4)

Pad absent marks by zeros. These formulas are valid for every feasible vector, independent of all other old edges.

## 2. A safe first adjacent pair

When two full new rows u,v have mutual mass x and each has at most one old neighbor, with overlap e,f respectively, suppose those old neighbors are distinct and nonadjacent. Then the ratio is at least

    R(x,e,f)=(1-e(1-e))(1-f(1-f))
                 +x(1-e)(1-f)(e+f-1+x).                (5)

Proof: delete the mutual color, leaving partial rows of mass 1-x. Their old-neighbor sets remain disjoint, and the one-mark exact charge gives partial weight at least [1-(x+e)(1-e)][1-(x+f)(1-f)] W_old. By the exact prescribed-mutual-color identity (Agent33), restoring the mutual color contributes x(W_old-H), where H is the weight of old minima hitting both exclusive palettes. Such a cover selects both marked private colors, so H=ef W_R for the forbidden residual deleting the two marked old rows. They are nonadjacent and full; applying the forbidden-residual insertion theorem twice gives W_R<=W_old. The resulting lower bound is exactly (5) after expansion. This proof never double counts a repaired old dimer. For absent old ports set e or f=0. Replacing an absent port by its full feasible mass can only decrease this lower bound: write y=1-x, P=1-e, Q=1-f, m=eP, M=(x+e)P. The loss is (1-Q)m+Q[(y-f)M+f]. Both m and M increase on replacing the absent mass zero by e, because M-x=e(y-e)>=0. Symmetry handles f. We use this pessimistic full-port value for (5).

## 3. Global coloring and square order

Identify opposite vertices of each square (two identifications per square). The underlying simple quotient has maximum degree three: each square supervertex has one internal neighboring supervertex and at most two exterior edges. It admits a proper three-coloring by Brooks' theorem. In fact no component is K4: with no square it would contain triangles; with one square and two singletons each singleton meets both parity sides and makes a triangle; with two squares the quotient's cross edges between opposite parity pairs give another four-cycle overlapping the two squares. Every original square now alternates two colors. Each ordinary singleton is in no triangle or square, and cannot have two neighbors in one square (adjacent neighbors give a triangle, opposite ones another four-cycle). Therefore the singleton rank averaging of [Agent5, Section 3](weighted-pair-order-agent5.md) applies: first choose one of the three colors uniformly, append its independent rows, and order all remaining square blocks and singleton blocks by independent uniform ranks. For a singleton, neighbors not initially selected lie in distinct blocks, so their relative-order status distribution is exactly that in the existing log-convex tangent certificate. Its expected log contribution is at least log(797387/1000000). No paired-extension or cross-dimer argument enters that singleton certificate.

For a square with cyclic vertices 0,1,2,3, denote internal edge i,i+1 by x_i and each vertex's exterior port mass by e_i (zero if absent). At each square block:
* If the selected color belongs to the square, its two opposite vertices are already present. Append the other two vertices in random order. The first has no conflict and factor Q0; the second has the single internal pair conflict and factor Q1.
* If the selected color is unused by this square, choose one of the four adjacent edges uniformly as the first pair and append that pair. Its two exterior old neighbors must be distinct and nonadjacent, else another triangle or four-cycle exists through the pair. Use (5), pessimistically treating both exterior ports as old. Append the other two vertices separately in random order. The third vertex has one earlier internal neighbor and no conflict; the fourth has two earlier internal neighbors with exactly the internal-pair conflict. Use Q0 and Q1 respectively.

Every marked exterior neighbor is isolated in the local conflict graph: another conflict would yield a different four-cycle through the appended vertex. For a noninitial vertex, if its exterior partner's color is selected the port is old; otherwise it is old with probability 1/2 (independent uniform ranks of distinct blocks). Missing ports are zero, with arbitrary allowed target color. Internal square ordering is independent of block ranks.

For an edge of mass x, let a,b be the other internal masses incident to its endpoints, and e,f their exterior masses. Each port has type 0 if its partner's color is the unused square color and type 1 if it is the opposite square color. Define endpoint factors

    J0(x,a,e)=Q0(x,a,e)^2 Q0(x,a,0)^2
              Q1(x,a,e)^4 Q1(x,a,0)^2 Q0(x,0,e)^2,

    J1(x,a,e)=Q0(x,a,e)^4 Q1(x,a,e)^5
              Q1(x,a,0) Q0(x,0,e) Q0(x,0,0).

The expectation of the square's log factor, multiplied by 48, is bounded below by the sum over its four edges of log

    F_ij=R(x,e,f)^4 J_i(x,a,e) J_j(x,b,f),               (6)

where i,j are the two port types. To verify the exponents: in the selected-opposite-color case (probability 1/3) each remaining row is first or second with probability 1/2; for type 0 its exterior old probability is 1/2, type 1 it is one. In the unused-color case (probability 1/3) each edge is the initial pair with probability 1/4; each vertex is third with either internal neighbor with probability 1/8 apiece and fourth with probability 1/4. Here the exterior old probability is one for type 0 and 1/2 for type 1. Split every vertex's Q0-three and Q1-three exponents equally across its two incident square edges; assign Q0-two to the edge of its earlier internal neighbor. These are exactly the integer powers in (6). Linearity of log expectation suffices, even if external port statuses at different vertices are correlated.

## 4. Exact local inequality

For every x,a,b,e,f in [0,1/2], the [exact checker](../sims/disjoint_square_safe_agent32.cpp) certifies all three port combinations (00,01,11):

    F_ij >= (407/1000)^12.                               (7)

This uses a full closed cube, including infeasible rows; application of the local charge uses only feasible masses. It encloses rational arithmetic and partial derivatives using scale 2^44, outward-rounded signed interval endpoints and checked 128-bit intermediate products (multiprecision only for the threshold). For a maximum of finitely many smooth functions, if one branch dominates on the whole box use that branch; otherwise enclose values by the max of endpoints and derivatives by the hull. Such functions are locally Lipschitz and absolutely continuous on line segments, so the derivative enclosure, monotone-face rule, and summed derivative-radius log bound remain valid even at ties. For each box with positive factor intervals the checker forms exact intervals for F and log derivatives. It either certifies a direct lower bound, reduces a sign-definite partial to a minimizing face, or uses F(mid)(1-S_error) as lower bound by integrating the log derivative along a segment and exp(-S_error)>=1-S_error. Otherwise it bisects both closed halves of the widest coordinate. Nonpositive factor lower endpoints force subdivision, never acceptance. The harmless analytic range clips are Q0>=175/256 by AM-GM and R>=715/2916 from the two-side polynomial; both are <=1 on the whole cube, as established for this polynomial in Agent5's local certificate (independent of its application). All unresolved cases or arithmetic errors throw.

Actual [stdout](disjoint-square-safe-agent32.out) from g++ -O3 -std=c++17:

    types 00 nodes 1041511 direct 5207 monotone 214942 taylor 408078 depth 35 threshold 363456735 PASS
    types 01 nodes 663880 direct 6285 monotone 138179 taylor 256566 depth 31 threshold 363456735 PASS
    types 11 nodes 543605 direct 7796 monotone 122178 taylor 202918 depth 28 threshold 363456735 PASS

2,248,996 exact nodes, zero unresolved boxes. No optimizer or sampled points are premises.

By (6)-(7) the square's expected log contribution is at least (4/48) log((407/1000)^12)=log(407/1000). Every deterministic order is a valid lower product of local extension factors; take expectations and sum over square/singleton blocks to obtain (1). Write S=407/1000,D=797387/1000000,P=632121/1000000>p. Exact integer comparisons give S>D^4, D^2>P, and D^79>P^39. Thus W>=D^n proves the stated even and large odd claims; the finer product (1) can handle many smaller odd instances. The general subcubic triangle/square overlap case, small odd factor-critical residual, and unrestricted weighted problem remain open. Independent nonauthor review and scoped external priority pending; no original verified-count increment.
