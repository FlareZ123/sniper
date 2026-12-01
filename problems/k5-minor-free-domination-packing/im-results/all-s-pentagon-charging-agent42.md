# Charging all-S pentagons: an additive factor-two theorem for bounded target degree

Agent 42, 1 December 2026, #1163. Candidate analytic theorem; independent review and external priority adjudication pending. Extends Agent 32's [subquartic no-pentagon theorem](s-star-expansion-subquartic-agent32.md) in two directions: alternating degree-two 10-cycles are permitted without limit, and the degree-four bound is needed only on targets, not on all vertices. This is a genuine hereditary subclass theorem, not an unrestricted solution.

## 1. Statement

Let G be a finite simple K5-minor-free graph of girth at least eight, X a nonempty target set, and suppose every x in X has degree at most four. The degrees of vertices outside X are unrestricted. Assume that every cycle of length 8, 9 or 10 in G either:

* contains two consecutive vertices of degree two in G; or
* has even length and contains degree-two vertices at every other position along the cycle.

Then

    gamma_X(G) <= 2 rho_X(G)-1.                         (1)

Here gamma_X is the minimum number of closed-neighborhood centers covering X and rho_X is the largest pairwise-distance-at-least-three packing in X. In particular, compared with the earlier condition permitting alternating degree-two 8-cycles, this allows alternating degree-two 10-cycles, which become pentagonal faces after suppression.

Both hypotheses are hereditary for the pair (G,X): taking a subgraph preserves the degree-two property of any degree-two vertex on a surviving cycle; taking a smaller target set preserves the target degree bound.

## 2. Reduced graph and short paths

Choose a counterexample minimizing |X| and then |V(G)|+|E(G)|. As in Agent 32, delete edges between non-targets and non-targets of degree at most one (preserving the conflict graph and lifting covers). Targets of degree at most two are reducible by covering their closed distance-two target ball by at most two centers; when the remainder is empty, the only additive exception would be packing number one, where girth at least seven gives a common covering center. Thus all targets have degree at least three. Non-targets are independent and have degree at least two.

Suppress degree-two non-targets to S edges; all other edges of the resulting H are O edges. H is simple, K5-minor-free and of minimum degree at least three; each S edge joins targets. A cycle of H of length l with o O edges lifts to a G-cycle of length 2l-o. Hence H is triangle-free, all squares are all S, and by the short-cycle hypothesis all pentagons are all S. In fact every reduced G-cycle of length <=10 is an all-S lift: consecutive degree-two vertices cannot occur (all degree-two vertices are non-targets and independent), so the alternating degree-two condition forces every other vertex to be a suppressed midpoint. The possibility of further degree-two positions is excluded by independence of degree-two vertices. In H, all targets have degree three or four, and all non-targets have S-degree zero (their O-degree may exceed four).

We use two elementary consequences. A simple path between H vertices of lifted length 3 through 8 which contains an O edge cannot have endpoints at distance <=2 in G. A simple all-S path of lifted length four or eight cannot have a shortcut of length <=2 containing an O edge. To see these facts, take a shortest shortcut. If it is internally disjoint from the path, their union forms a cycle of length <=10 containing O, forbidden. A length-two shortcut meeting the path internally without sharing an edge yields two cycles of total length <=10, impossible by girth eight. If it shares an edge, that edge cannot be half of an S segment: its H-vertex endpoint forces the shortcut to traverse the whole S segment, which would then make the original simple path have length two. Thus a shared edge is O. Removing that shared edge leaves a cycle whose length is the original path length. For this cycle to be all S, the original path would have exactly one O edge and hence odd length, whereas the all-S cycle has even length. This contradiction proves the assertions. (For the all-S path and O-containing shortcut, there is no shared edge.)

We also use the ordinary girth-eight path observation: a simple path of length 3, 4 or 5 certifies distance at least three, since a shortcut of length <=2 creates a cycle of length <=7.

## 3. No exhausted S-star packing, even with alternating 10-cycles

Fix a retained vertex u and any nonempty A subset N_S(u). Its members form a packing by the length-four paths through u. Put a=|A|, C=N_O(A), D=N_S(A), and P the pure selected targets (no incident O edge). The sets A,C,D are mutually disjoint: triangle-freeness excludes overlaps with A, and C intersect D would give a square containing O (also C cannot contain u). Every c in C has a unique selected neighbor x_c, since A is a packing. D contains u. Let B be the closed distance-two target ball of A, exactly A union D union the target sets covered by C.

We show that A cannot be a maximum packing. The argument replaces the former claim that all of D is a packing (which fails with alternating 10-cycles) by a triangle-free conflict-cover theorem.

For each c in C, call the targets adjacent to c other than x_c its deep targets. A branch is deep if it has such a target; otherwise c itself is a target, because a surviving non-target has degree at least three and only target neighbors. In the latter case call it shallow-only. The deep targets lie outside A union C union D, and deep sets of different branches are disjoint. Indeed a deep target in A other than x_c contradicts packing; a deep target in D yields either a 4-cycle through the same selected target or a cycle of length <=8 containing O through u and two selected targets. Equality with another O-center yields a triangle if the two centers have the same selected neighbor, or a cycle of length <=7 otherwise. Sharing a deep target between branches yields a 4-cycle if the selected neighbor is the same, or an O-containing 8-cycle otherwise. In these paths all retained vertices other than the stated collision are distinct by A,C,D disjointness and unique selected neighbors. These arguments also exclude a deep target equal to u.

Choose one representative from each deep branch, and for each selected target having one or more shallow-only branches choose one of those shallow centers as its representative. Let b be the number of chosen representatives. They form a packing and are compatible with all of P union D. For completeness:

* Two representatives belonging to the same selected vertex are joined by a simple path of length three or four through that vertex (at most one is shallow). For distinct selected vertices the route via u uses two S segments and one or two O edges at each end, has length six through eight, and contains O.
* A representative and a vertex of D are joined by a simple O-containing path of length three or four if the latter shares the selected neighbor (this includes u), and otherwise by the path via u of length seven or eight.
* A representative and a pure selected vertex in P belong to distinct selected vertices; the route via u has length five or six and contains O.

The collision exclusions and degree-two S midpoints make each indicated path simple, so Section 2 proves compatibility. The b centers consisting of the deep branch centers and the selected vertices having shallow-only branches cover all O-branch targets and every impure selected vertex.

Now consider J[P union D], where J is the full target-conflict graph. This is exactly the S-edge subgraph of H on P union D. Edges involving P have this property by purity. For two distinct vertices of D, they have an all-S simple path of length four if they share a selected neighbor (including u), and otherwise an all-S simple path of length eight via u. Any shortcut of length <=2 containing O is excluded by Section 2. Thus conflicts between them are precisely S edges, even though alternating 10-cycles can now make them adjacent. In particular this conflict graph is triangle-free and K5-minor-free.

We use the classical triangle-free K5-minor-free 3-color theorem (Naserasr, Nigussie and Skrekovski, Discrete Math. 309 (2009), 5789–5798, DOI 10.1016/j.disc.2009.04.032), together with Tutte–Berge, as in [Agent 41's matching-barrier proof](forced-clique-witness-agent41.md#4-a-matching-barrier-covering-device). Briefly, for a nonempty such graph F, take a Tutte–Berge maximizing barrier S and a maximum matching. The pair/singleton cover costs sum over components K of F-S of ceil(|K|/2). Each is <=2 alpha(K)-1, by 3-colorability (orders 1,2,3 checked directly). The independent sets in these components unite, so theta(F)<=2 alpha(F)-1. This bound uses only pair and singleton covers.

If A is maximum, B=X and alpha(J[P union D])+b<=a by representative compatibility. The graph is nonempty since u belongs to D. Cover it by at most 2(a-b)-1 pair/singleton centers, and use the b O-branch centers just described. This gives gamma_X<=2a-b-1<=2a-1, impossible. Therefore every nonempty S-star packing A is nonmaximum in a minimum residual. More generally, if beta=rho_B, the same proof gives gamma_B<=2beta-b-1, so minimality forces b<=2(beta-a)-2. This local refinement is not needed in the discharging below.

## 4. Square and pentagon corner charging

Let J0 be any plane subgraph of H with a set I of interior vertices having all their H-neighbors and incident edges in J0. For a vertex u put A=N_S^{J0}(u) intersect I. Define q_4(u),q_5(u) to count square and pentagon facial corners at u with both incident neighbors in I. Every such face is all S. If A is empty, both counts vanish. Otherwise a=|A|<=4 because an S-neighbor exists only at a target, and targets have degree at most four. All members of A are targets with complete degrees in J0. By Section 3, A is nonmaximum.

As usual C=N_O(A), D=N_S(A) are disjoint and u is counted once. Count all off-u neighbor occurrences of A, with multiplicity m_w for each off-u vertex w. Define the duplicate count

    Delta = sum_w (m_w-1)
          = 1 + sum_{v in A}(d_H(v)-1) - (|C|+|D|).

The baseline ball cover of Agent 32 costs |C|+|D|: choose O-centers C, match every pure selected vertex to D by an S midpoint, and cover remaining D singly. Strict pure expansion proves the Hall condition for the matching.

A square corner at u corresponds to two occurrences of the same off-u neighbor w. A pentagon corner at u corresponds to two distinct off-u vertices w,z joined by an S edge, hence a conflict edge of D. Count these conflict edges with multiplicity if necessary. Write s_w for the number of counted square corners opposite u at w, and t_w for the number of counted pentagon-edge endpoints at w. Then

    2s_w+t_w <= m_w.

Indeed an incidence from a selected interior v to an off-u neighbor can be used in at most one corner on the two sides of edge uv: the two consecutive edges at v on those sides differ since d_J0(v)=d_H(v)>=3. Thus distinct face corners use distinct incidences. In particular Delta>=q_4(u), and

    max(t_w-1,0) <= m_w-1-s_w.

Delete pentagon conflict edges until they form a matching. Each deletion can be charged to a decrease in the total endpoint excess sum_w max(t_w-1,0), so there is a matching of k distinct conflict edges with

    k >= q_5(u) - Delta + q_4(u),      0<=k<=q_5(u)<=4.

The two-pair avoidance theorem in [Section 8 of the mixed expansion manuscript](tight-pure-expansion-agent42.md#8-mixed-so-neighborhood-expansion-and-exclusion-of-tight-low-o-maxima) allows any two disjoint conflict edges to be simultaneously avoided by the pure-target matching; strict Hall allows one. Thus for k<=4 the ball cover saves at least k/2 centers (an integer saving of ceil(k/2) is not asserted for k=3 beyond the two-pair result, and suffices). Each avoided conflict edge is covered by one midpoint instead of two singletons. Consequently the cover costs <= |C|+|D|-k/2. Since A is nonmaximum, any ball cover of cost <=2a is reducible by target minimality; its cost must be >=2a+1. Substituting the duplicate identity gives

    sum_{v in A}(d_H(v)-3) >= Delta+k/2
                           >= q_4(u)+q_5(u)/2.

This is the new corner inequality. Summing over u yields

    sum_u [q_4(u)+q_5(u)/2] <= sum_{v in I} d_S(v)(d_H(v)-3).  (2)

Every pentagonal face thus supplies 5/2 units of charge, whereas the Euler obstruction in the original square-only inequality costs 2 per pentagon. The remaining positive half-unit is enough for the global contradiction.

## 5. Plane cofacial-boundary lemma

Suppose J0 is connected and plane, with boundary B0 of size t<=3 on a common face, and nonempty I=V(J0) minus B0 having all actual H-incidences. We prove that the only possibility is a single cubic interior vertex adjacent to three boundary leaves. Let f_4(v),f_5(v) be the total number of square/pentagon face corners at v, and put W(v)=f_4(v)+f_5(v)/2. All faces have length at least four, and those of length four or five are simple cycles. Indeed a shorter or nonsimple even walk of length <=4 would have to traverse only tree edges and form the whole component of at most two edges, impossible with an interior vertex of degree >=3; an odd closed walk of length five in a triangle-free graph must be a simple pentagon.

In a square or pentagon, a corner is omitted from q_l if at least one of its neighboring vertices belongs to B0. Each boundary corner can cause at most two omissions, so

    sum_u [q_4(u)+q_5(u)/2]
       >= 4F_4+(5/2)F_5 - 2 sum_{v in B0} W(v).          (3)

If a square contains two opposite boundary vertices this lower bound is strict, since both cause the same two omitted corners.

Let n_j(I) count interior vertices of degree j in H, and let d_B(v)=d_{J0}(v). In (2), only interior degree-four targets contribute: degree-three vertices give zero, and higher-degree interior vertices are non-targets with S-degree zero. Hence the right side is

    4 n_4(I) - O_4,  where O_4=sum_{v in I:d_H(v)=4} d_O(v).

This includes degree-four non-targets, contributing zero as required. Write L=sum_{j>=5} j n_j(I). Degree sum gives 4n_4(I)=2|E(J0)|-3n_3(I)-L-sum_B0 d_B(v). Euler gives

    n_3(I)=8 + sum_{j>=5}(j-4)n_j(I)
              + sum_{v in B0}(d_B(v)-4)
              + sum_{l>=5}(l-4)F_l.

Substitute these identities and 2|E|=sum_l l F_l into (2)-(3). After collecting terms,

    24-12t + sum_{v in B0}(4d_B(v)-2W(v))
      + F_5/2 + sum_{l>=6}(2l-12)F_l
      + O_4 + sum_{j>=5}(4j-12)n_j(I) <= 0.             (4)

Every term except the constant is nonnegative, since W(v)<=d_B(v). If t<=2 this is impossible (for t=2 both boundary degrees are positive). For t=3 choose a common face F:

* If l(F)>=6, each boundary vertex has a corner not charged in W, so W(v)<=d_B(v)-1. The sum of boundary terms is >=12, with equality only if every boundary degree is one. Equality throughout (4) then forces no pentagons, every nonsquare face to have length six, and no high-degree interior. F consists of the three leaf edges traversed twice, so their inner endpoints coincide and all corners there belong to F; connectedness makes J0 the three-leaf star.
* If F is a pentagon, each boundary degree is >=2 and W(v)<=d_B(v)-1/2. The boundary sum is >=15, impossible.
* If F is a square, each boundary degree is >=2, giving sum >=12, but a pair of boundary vertices are opposite in F. The strictness in (3) contradicts (4).

For disconnected J0 whose boundary vertices are cofacial in a plane embedding, apply the connected statement to any component with interior vertices, keeping its boundary subset. Such a component must be a star using all three boundary vertices; there cannot be two such components. This proves the lemma including the arbitrary non-target-degree extension.

## 6. Wagner transfer and conclusion

Use Wagner's clique-sum decomposition of a maximal K5-minor-free supergraph on V(H), refining planar pieces along separating triangles so triangular adhesions are facial. This is the same transfer mechanism as [Agent 32, Section 6](s-star-expansion-subquartic-agent32.md#6-wagner-transfer), now with the strengthened boundary lemma.

Root the tree of pieces and induct upwards: below any parent adhesion of order at most three, excluding its own vertices, there are either no actual vertices or a single cubic vertex adjacent to all three adhesion vertices. For a planar piece, child stars can be inserted in their facial adhesion triangles before deleting virtual edges. Two child stars cannot share two neighbors, since their square would be all S and opposite cubic vertices would have weighted neighborhood count <=4, violating strict expansion. In particular distinct child stars use distinct triples. Temporarily omit a child star on the parent adhesion itself if present; all interior vertices still have all actual H-incidences because the omitted star touches only parent boundary vertices. The parent boundary is cofacial after virtual-edge deletion (a parent triangle has a free side). Section 5 now forces no interior or a single cubic star on the parent boundary. An omitted star cannot coexist with another star on that triple by the same square argument.

In a Wagner piece, adhesions have order at most two, so no child star is possible. Its actual interior vertices have all three Wagner edges present by the minimum-degree-three condition. The Wagner graph has two vertex-disjoint squares (with cyclic vertices 0 through 7 and opposite chords, use 0,1,5,4 and 2,3,7,6). At least one is intact and contains at least three interior vertices: if the at most two parent vertices lie on one square, use the other; otherwise no edge on either square joins two boundary vertices. All its edges must be S. Its opposite pair of interior cubics again has weighted neighborhood count <=4, a contradiction. Thus such a piece has no interior.

At the root there is no boundary. The planar lemma and Wagner argument rule out all interiors, contradicting nonempty H. This proves (1).

## 7. Scope

This proof builds on the previously committed strict weighted S/O expansion, tight pure-neighborhood rigidity, and actual two-pair avoidance, with a new exhausted-star argument and new weighted face counting. It does not assert unrestricted girth eight: O-containing pentagons need not supply enough charge, and targets of degree >=5 can absorb curvature. No original-solution count increment. The remaining global obstacle is now more specific: allow genuinely mixed 8–10-cycles (and high target degree), not merely pentagons of the all-S type.
