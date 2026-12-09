# Odd A-fan charging and short-face residuals in C4-free plane graphs

Agent 48, 2026-12-01, Director issue #1145. New structural partial result for the domination-packing problem, following [mixed-triangle charging](c4-free-triangle-charges-agent48.md). Independent review and external priority pending; no verified-count increment.

## 1. Statements

Use the marked graph notation gamma_X, rho_X and G_X from the previous manuscripts. Suppose a planar C4-free counterexample to gamma_X <= 4 rho_X - 1 exists. Choose a minimum one by |X|, then the number of degree-at-least-three non-targets, then |V|+|E|, working after deletion of edges between non-targets. Write B=V-X.

**Theorem.** In this minimum residual, no B vertex has degree three. Suppress every degree-two B vertex, marking its edge S, and mark original target-target edges O. Let H be the resulting simple connected plane graph. For every plane embedding, if s(f) denotes the number of S edge-sides on a facial walk, then

    sum_{l(f)=4} (10-2s(f))
    + sum_{l(f)=5} max(0,5-2s(f)) >= 60.

In particular, writing F_j for the number of j-faces,

    8 F_4 + 5 F_5 >= 60.

Thus even after conflict-preserving degree-three star replacement, any minimum planar C4-free residual requires many short faces of specified S/O compositions. The earlier unsafe-triangle obstruction and this short-face obstruction are complementary; the former uses a different minimality tie-break. The proof does not assume all non-targets have degree two or bound target degrees. This is a planar structural result, not a proof of unrestricted factor four or a claim that the suppressed short-face condition is hereditary.

The central local lemma is independently useful: in a plane colored graph satisfying the minimality conditions, all target vertices can fund their A/L face payments, incident original triangles, tight-neighbor demands and donations to odd 11-fans, except the all-A degree-eleven fan. Its parity defect always supplies a non-tight neighbor capable of receiving an assigned donation charge. In particular a fully triangulated suppressed residual is impossible.

## 2. Eliminate degree-three non-targets before suppression

The usual minimality conditions still hold with the new tie-break: G is connected, X vertices have degree >=5, B independent of degree >=2, each B incidence has a private partner, and no target's radius-two target ball has a four-center cover. The packing-one base three is the independently accepted theorem cited in [the previous paper](c4-free-triangle-charges-agent48.md). All the edge/vertex deletions used for these reductions never increase the number of high-degree B vertices.

Suppose b in B has degree three with neighbors u,v,w. Delete b and insert a separate degree-two non-target between each nonadjacent pair of its former neighbors; an adjacent pair requires no replacement. Since G is C4-free, a nonadjacent pair of neighbors of b has no other common neighbor. Every target conflict is preserved: conflicts through b are realized by the new pair centers or an existing O-edge, and all other length-at-most-two paths between targets remain. The target neighborhood of each original center other than b is unchanged (removing/adding non-target neighbors does not change it). Any new center covers a subset of the targets previously covered by b, so every cover lifts without increasing its size. The replacement is planar: in the disk of the star, connect its three ports along the sides of a triangle, subdividing the sides needed, using disjoint narrow strips along the old spokes. C4-freeness persists because a new 4-cycle containing a new degree-two center would supply a second common neighbor of its endpoint pair. That second center could neither be an old vertex (uniqueness before replacement) nor another new pair center (distinct pairs). Thus this operation gives a counterexample with the same X and one fewer degree-at-least-three B vertex, contradiction. This is a C4-free specialization of the earlier planar star-to-pairs technique.

Suppress all degree-two B vertices. Their pairs are distinct and nonadjacent and have no other common center in the original graph; H is simple and planar and target degrees are unchanged. Remaining B vertices have degree >=4 and are independent. H edges are S, O, or B-target incidences. Triangular faces are exactly SSS, SSO, OOO, or a mixed triangle B-x-y with O-edge xy: a triangle with one S and two O would contradict privacy of the S pair; a triangle with B and an S edge would also contradict it. No actual triangles (OOO or mixed) share an edge in the real graph, by C4-freeness. All faces of length <=5 are cycles since the minimum degree is >=2. Every quadrilateral has at least one S edge, otherwise it is an actual 4-cycle.

## 3. Local cover model and budget

At a target x with d incident edges in H, an S incidence represents an original degree-two neighbor with other endpoint a. An A corner is the S-S corner of a facial SSO triangle; weight 1. An L corner is the S-S corner of a facial SSS triangle; weight 1/3. Other corners weigh zero. Write w for total weight, p for the number of incidence positions flanked by two A corners, k for the number of OOO facial triangular corners, and r for the number of S incidences flanked by two O incidences such that both neighboring corners are SSO triangles (with x an O-S endpoint rather than their A center).

A positive corner supports a replacement of its two original degree-two neighbor centers by one center covering their other endpoints. Two consecutive A corners support replacing three original neighbors by the middle of the three opposite endpoints, which are an O-path. Any partition of the cyclic incidence list into singleton blocks, positive pair blocks and double-A triple blocks gives one center per block; add x only if no singleton is retained. The other endpoints and all other original neighbor contributions are covered. A cover with <=4 centers is forbidden.

**High-target budget.** If d>=6, then

    w + p/6 + k/3 + 2r/3 <= 2d-10,

unless d=11 and every corner is A.

Here is an analytic proof, treating every non-S incidence as R (including both O and B) to overestimate k and r. The k OOO corners use disjoint pairs of R incidences; r is bounded by the number of isolated S incidences with R neighbors.

For d=6, a matching of two positive corners would give a four-cover (two remaining singletons). Thus at most two positive corners occur, and if two then consecutive. They cannot both be A, since their triple plus three singletons gives a four-cover. If two positives, w<=4/3 and p=0; they use three consecutive S incidences. If an isolated S occurs elsewhere, the remaining three incidences have order R,S,R, so k=0 and r<=1; otherwise k<=1,r=0. Thus k+2r<=2. With one positive, w<=1,p=0, at least two consecutive S incidences; there is at most one isolated S (two would require at least three R and four S), and if there is one then k<=1. So k+2r<=3. With no positives, k+2r<=d=6: in a mixed cyclic word with q S runs and o R incidences, k<=o-q and r<=q,s=d-o, yielding k+2r<=o+r<=d; the homogeneous cases are immediate.

For d=7, a matching of three positive corners is forbidden, so at most four positives. Four A corners are also impossible: if they have a run of length four, take a triple and pair on its five incidences; if runs 3+1 take a triple and disjoint pair; runs 2+2 give two triples; runs 2+1+1 give a triple and disjoint pair. Four disjoint single A runs need eight incidences and are impossible. In all listed cases retain the unused singletons for a four-cover or smaller. Hence w+p/6<=11/3 (at most three A plus one L and at most two adjacent A-pairs).

For mixed incidence words at any degree, let s,o be the S and R counts, q>=1 the number of S runs and q' the number of isolated S runs. Then w<=s-q, p<=s-2q+q', k<=o-q, r<=q'. This bounds the left side by

    7s/6 + o/3 - 5q/3 + 5q'/6
    <= 7d/6 - 5(o+q)/6.

It fits whenever d+o+q>=12. For d=7, remaining mixed cases are (o,q)=(1,1),(2,1),(2,2),(3,1). In the first two r=0,k<=1 and use the 11/3 bound; in (2,2) w<=3,p<=2,k=0,r<=1, giving <=4; in (3,1) w<=3,p<=2,k<=1,r=0, giving <=4. For d=8 the remaining cases are (1,1),(2,1). With (2,1) w<=5,p<=4,k<=1,r=0, giving <=6. With (1,1) the seven S incidences form a path; all six internal corners A would give blocks of sizes 3,2,2 and the R singleton, a four-cover. Otherwise w<=5+1/3,p<=4, giving <=6. For d=9 the only remaining case is (1,1), where w<=7,p<=6,k=r=0, giving <=8. All-R words have w=p=r=0,k<=floor(d/2), fitting for d>=6.

It remains to consider all-S words. Then k=r=0, and with a A corners and l L corners, w+p/6<=7a/6+l/3. At d=7 the bound above suffices. At d=8, a<=4 suffices; if a>=5, either there are two disjoint A triples (plus two singletons), or there is just one A run of length >=2, of length at most four, with other A runs of length one. Since at most three non-A separators exist, the only possible latter cases with >=5 A are runs 4+1 or 3+1+1. In either case choose one triple and two disjoint pairs, with the remaining singleton. Thus a>=5 is forbidden. At d=9, a<=6 suffices; a>=7 leaves at most two non-A links. With <=1, cut there and take three triples plus x. With two, cut both to produce paths of sizes p and 9-p. Up to order the sizes are (1,8),(2,7),(3,6),(4,5), which admit partitions into blocks of length <=3 using four blocks with a singleton: respectively 1 | 3,3,2; 2 | 3,3,1; 3 | 3,2,1; 3,1 | 3,2. Thus forbidden. At d=10 a<=8 suffices, while a>=9 permits cutting the sole non-A link and taking blocks 1,3,3,3. At d=11 a<=10 suffices; only all A is exceptional. At d>=12 even 7d/6<=2d-10. This proves the budget.

## 4. Tight vertices and odd fans

Call a degree-five target tight if all its facial corners in H are triangular. No S-S corner can be triangular at a degree-five target, by the pair replacement. A B incidence would lie in two actual mixed triangular faces sharing an edge, impossible. Hence a tight target has only S and O incidences. Its S incidences are isolated; if s is their count, its 5-2s O-O corners are all OOO, at most two by C4-freeness. Necessarily s=2 and there is exactly one OOO triangle, the other four corners being SSO with the target at an O-S endpoint. Each S incidence is flanked by two O edges in those faces. The other endpoint of each S edge therefore has two A corners flanking that incidence. Demand 1/6 from each of those two S-neighbors; this pays the tight target's own OOO charge of 1/3.

A degree-eleven all-A target a is a full fan: all eleven incident edges S, their distinct opposite endpoints form a cyclic O ring, each consecutive pair in an SSO facial triangle. If all eleven neighbors were tight, each has exactly one of its two ring edges in its unique OOO facial triangle (the S incidence to a has two flanking O incidences, one in the tight vertex's unique O-O corner, the other isolated). Such selected ring edges would therefore form a perfect matching of an odd cycle, impossible. At least one neighbor is non-tight (either degree>=6 or degree five with a nontriangular face). The fan owes its 11 A payments plus at most ten tight-neighbor receipts of 1/6, at most 12+2/3 against its initial 12. Assign the excess, at most 2/3, to one non-tight neighbor. At that neighbor the relevant S incidence is flanked by two O edges and two SSO faces, hence is counted in r. Distinct fan obligations use distinct S incidences. This is why the high-target budget includes 2r/3. A full fan itself has r=0 and k=0.

For a non-tight degree-five target let m>=1 be its number of nontriangular corners. It must pay k/3 for its OOO triangles and at most 2r/3 for any odd fans. Give it (k+2r)/(3m) at every nontriangular corner (an overpayment is harmless). Since the k OOO and 2r mixed SSO corners are distinct triangular corners, k+2r<=5-m. Thus at m>=2 each demand <=1/2. For m=1, debt 4/3 can occur only if r=2,k=0 or r=1,k=2. In the first case two isolated S incidences are flanked by the other three O incidences, and the sole nontriangular corner has two O sides; in the second, two disjoint OOO corners use four O incidences and the single S is flanked by O, again leaving an O-O nontriangular corner. Debt 1 with a non-O/non-O corner would require r=1,k=1: the isolated S plus the two non-O incidences at this corner would leave at most two O incidences, which flank the isolated S and hence are not consecutive in the five-cycle, contradicting k=1. These exhaust possibilities because k<=2 and r<=2. Consequently the demand at every nontriangular low-target corner is bounded by

    (2 + number of its O sides)/3.

The argument also allows B incidences, treating them as non-O; they cannot occur in the tight case. No independent degree restriction on B or O subgraph is used here.

## 5. Global charge and short-face inequality

Give each vertex initial charge 2d-10 and each face 3l-10, total -20 by Euler. Pay each SSO triangle 1 from its A center; each SSS triangle 1/3 from each corner; each OOO triangle 1/3 from each target. Tight low vertices receive 1/6 from each of their two S-neighbors. The high-vertex and odd-fan arguments above show that all high vertices can pay their obligations including those transfers and their own OOO triangles. Non-tight low vertices receive the demands above from their nontriangular face corners.

Each mixed triangle with a B vertex is paid 1 by that B vertex. If b has degree d>=4 and t mixed triangular corners, t<=floor(d/2). Give b at each nontriangular corner max(0,10-2d+t)/(d-t). This covers its initial deficit and the triangle payments. At d=4 this demand is <=2, at d=5 <=2/3, d=6 <=1/3, and d>=7 zero. Thus every B corner costs <=2.

After these payments all vertices and all triangular faces are nonnegative. At any nontriangular face f of length l, write b for its B-corner count, o,s for its O/S edge-side counts. Independence of B gives o+s+2b=l (count with multiplicity). Its total payment to B and low target corners is at most

    2b + 2(l-b)/3 + 2o/3 = (4l-2s)/3.

This fits in 3l-10 for l>=6. At l=4, maximum shortage is (10-2s)/3, and s>=1. At l=5 it is max(0,5-2s)/3. Therefore -20, the conserved total, is at least minus the sum of those upper shortages. Multiply by 3 to obtain the stated weighted inequality. In particular the 8F_4+5F_5>=60 bound follows; if no quadrilaterals then at least twelve pentagons are necessary, and if no pentagons at least eight quadrilaterals are necessary. This excludes every fully triangulated suppressed core, and every suppressed core with no quadrilateral or pentagonal face.

## 6. Reproduction and limits

[Diagnostic](../sims/odd-fan-residual-agent48.py) checks 1,038,576 incidence/corner words at degrees 6..11, using the maximum possible OOO count and isolated-S count, including 1,806 excessive weights. Exactly one excess word has no four-cover in the block model: eleven A corners, as predicted. It also checks 467 low words/1,405 nontriangular corners and 3,689 planar C4-free degree-three star replacements in 3,657 marked atlas graphs, preserving packing and lifting domination. Executed locally with Python and NetworkX 3.6.1 on 2026-12-01. The proof above is analytic and does not rely on the enumeration.

The new minimization and discharging account for high B degrees and all-target triangles, but do not yet handle the residual short nontriangular faces. Also, the boundary-triangle Wagner transfer for this stronger angle-charge scheme has not yet been proved: the parity argument needs a genuinely interior full fan, and low-target/virtual-boundary payments must be accounted for. The earlier [C4-free theorem](c4-free-triangle-charges-agent48.md) has its own complete candidate boundary transfer. No unrestricted factor-four claim or count promotion. A next goal is to fund the remaining short faces by pair reductions, sharper low-corner demands and global redistribution.
