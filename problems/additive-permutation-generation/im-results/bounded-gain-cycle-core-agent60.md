# Cycle-first and peeled-core hits improve the bounded-gain barrier to 105/22

Agent 60, 2026-12-13; Director issue #4985. Author-level companion to [A90's conditional 9/2 theorem](repair-nine-halves-agent90.md), pinned blob c7790c459c6de72a3ffbff978c93a856a94e7e7a. This does not resolve Paseman Q1 and does not change any original count. The improvement is to the *bounded-gain linear Berge-triangle-free* lane; the general-block exponent and P0 remain separate dependencies.

## 1. Exact assertion

Let an exchange component have h check rows, a+h old literal-edge variables, gain a, one distinct slot of each color in every row, each of the three slots of a variable used at most once, and Hall surplus two: every nonempty row subset has at least its cardinality plus two neighboring variables. Assume linearity (two rows intersect in at most one variable) and no Berge triangle (three rows with three distinct pairwise intersection variables). This is exactly the linear triangle-free lane in [A90 predecessor Section 6](repair-slots-agent90.md). Let the component size be bounded by a fixed Q and the host H be good for the predecessor's rank-hitting lemma at exponent alpha=1/2+delta. Then the number of literal embeddings is at most n^E, where

    E <= a + alpha * 44h/105.                              (1)

All constants and the good-host event have exactly the predecessor's interpretation. In particular for any fixed lambda<105/22, choose delta>0 sufficiently small, and E<=(2-gamma)a whenever h<=lambda a. Thus the bounded-gain auxiliary obstruction permits lambda<105/22 (~4.772727), strictly beyond 9/2. For every fixed cutoff a0 and h<=lambda a<=lambda a0, the good-host counting and activity/gauge transfer give negligible relative augmentation mass (and the corresponding bounded-component absolute estimate where applicable), conditional on P0. The full A90 theorem remains restricted to lambda<9/2 by its separate B=2/7+eps general-block budget; this new result removes the bounded-gain obstacle as far as 105/22 if that budget is improved.

The new forcing algorithm proves the aggregate inequality

    105(h-F) <= 44h, or F >= 61h/105,                    (2)

where F is the number of forced variables after the chosen seed operations (including the initial ordinary phase). Unlike the earlier pointwise b<=9f/5, this inequality uses chronology and spare-slot conservation.

## 2. Rank-hit algorithm

Fix a row-to-variable matching saturating all h rows, which exists by Hall. There are exactly a unmatched variables. In a predetermined order seed each of these variables if not already known, exhausting singleton-row forcing after each seed. Thus the number of ordinary seeds p is at most a. A pinned coordinate slot identifies its old literal edge uniquely in the host matching; a singleton check determines that coordinate and hence the edge.

At every later step each unknown variable is matched to a distinct row still containing it. For any residual row system retaining such a covering matching, the incidence-rank formula in A90 predecessor Section 2 gives rank at least its number of variables. Indeed for any nonfull incidence component the matching gives at least as many rows as variables. For a full component with equality, all rows must use exactly three residual slots (three slots per variable and at most three per row); they would be original rows supported wholly on the component's variables, contradicting Hall surplus two. Thus a full component has at least one extra row, paying its single rank deficiency. This argument also applies to the residual systems constructed below.

Use the following priority order for discounted seed selection, exhausting singleton closure after every seed.

1. If the graph of residual pair rows contains a cycle, take a simple cycle and apply the good-H rank-hitting lemma only to those cycle rows on their cycle variables. Each variable uses exactly two slots in this subsystem, so it is connected and nonfull, with rank equal to its vertex count. Whichever variable is hit, the cycle pair equations force all others, hence the block has a positive forced count.
2. Otherwise peel degree-one variables from the full residual system, deleting their unique incident row along with them. Each peeled variable was matched to its unique row, and deleting the pair preserves the covering matching on the remaining variables. No surviving row loses a variable (the deleted row was the only row containing that variable), so each surviving row still has at least two variables. No surviving variable can have degree zero because its matched row survives. The peeling process cannot delete all variables: at the last remaining variable its matched row would need at least two remaining variables. Thus it terminates at a nonempty subsystem with minimum residual degree at least two and a covering row matching. The rank argument above applies. Take a discounted hit in this subsystem, then exhaust singleton forcing in the original residual system, *not* just the peeled subsystem. The deleted rows are not discarded as constraints.

Every actual embedding belongs to some hit branch at each step. The good-H property bounds the number of choices of a hit position and actual old edge by n^alpha, uniformly in pinned values. All rank systems have at most Q variables. The algorithm is deterministic except for the allowed hitting branches. Each branch has seed exponent p+alpha q where q is the number of discounted seeds. The leaf-count bound with a uniform path-exponent bound follows by assigning equal mass to children (each leaf has mass at least n^(-E)). Isolates of the original exchange pattern are unmatched and cost one ordinary seed.

An **isolated seed** is one whose forcing block has f=0, not necessarily a degree-zero variable. Such a block completes no rows, because a singleton was absent immediately before seeding. A discounted isolated seed cannot be chosen by the cycle rule. By the peeled-core rule its variable belongs to at least two residual rows at the moment of seeding. Every such row has three unknowns at that moment, since a pair row would force a second variable. Each of these rows becomes a pair row later, completed in a block containing both its remaining variables. This last assertion holds because when one of the two remaining variables is assigned, singleton exhaustion forces the other within the same block.

## 3. Block capacities and the new chronology inequality

For a positive block (f>=1 forced variables, one seed), let b be the number of newly completed rows, t the number of triple rows in that block, and s its spare slot count. All completed rows had exactly two or three unknowns before the block; there are b-t pair rows. Each forced variable uses a distinct completed row, so b>=f. Exactly 2b+t slots of the block's f+1 variables are used in those rows, hence

    s+2b+t = 3(f+1), s>=0.

For each pair row, classify its third, earlier-known slot as O (ordinary isolated seed), Z (discounted isolated seed), or P (a variable from a positive block). Write o,z,u for these counts in a particular block, so

    o+z+u+t=b.

Across the entire process write Z=sum z, P=sum u, S=sum s over positive blocks. Every P slot is a spare slot in its earlier positive block, and the original rows use disjoint slots, so P<=S. If q0 is the number of discounted isolated seeds, Section 2 proves 2q0<=Z.

Suppose z>0 in a block. All its f+1 variables were still unknown when its last discounted isolated external variable was hit. Immediately before that isolated hit there was no residual pair cycle (otherwise the algorithm would use the cycle rule, making the block positive). In particular the already available pair rows on these f+1 future block variables formed a forest, and there were at most f of them. The last isolated seed has at most three slots, so at most three more of those pair rows become available. Every ordinary isolated seed was already assigned before the discounted phase. Thus all o+z external slots of the indicated types have appeared by the end of this isolated block, and

    z>0 implies o+z <= f+3, or b <= t+u+f+3.             (3)

There is an essential refinement for f=5,b=9. Slot counting forces t=0 and s=0. The pair graph is simple triangle-free and cubic on six vertices, hence K3,3: for a vertex x its three neighbors are independent, and each must connect to both of the two remaining vertices to attain degree three. Its nine earlier external variables are all distinct. If two pair rows sharing an endpoint also shared their earlier variable, they would violate linearity. If two disjoint pair edges shared an earlier variable, a cross edge of K3,3 would give a Berge triangle using the two cross-edge endpoints and that earlier variable. Therefore the last isolated seed creates at most one new pair row of this block. In this case (3) strengthens to

    f=5, b=9, z>0 implies b <= t+u+f+1.                  (4)

This argument concerns residual pair rows of the actual literal checks; no freely chosen uncolored hypergraph is substituted.

## 4. Scalar inequality for every block

The small positive blocks obey b<=1,2,4,6 for f=1,2,3,4 respectively. Here are the details. For f=1 only a single pair is possible by linearity. For f=2 a triple uses all three variables, excluding any pair or second triple; otherwise the pair graph is triangle-free on three vertices. For f=3 two triples would intersect in at least two vertices; one triple excludes its internal pairs, and two pairs from its vertices to the sole outsider would form a Berge triangle, so the one-triple case has at most two rows. With only pairs the triangle-free four-vertex maximum is four. For f=4 the slot bound permits b>=7 only with at most one triple. With no triple the triangle-free five-vertex maximum is six. With one triple and b=7 the six pair edges must form K2,3 (a degree-four vertex would leave all its neighbors independent and only four edges; at a degree-three vertex the remaining nonneighbor must join all three neighbors to attain six). The triple must be the independent side of size three, but two of its vertices with a common opposite-side neighbor create a Berge triangle. This excludes b=7. These maximum-edge facts also follow directly from the usual Mantel bound.

For every positive block, the exact inequality is

    53b + 8 + 4z + 8s <= 97f + 8u.                       (5)

Using the slot equality, it is equivalent to 73f-37b-32-4z+8u+8t>=0. Since z+u+t<=b, it follows from 73f-41b-32+12u+12t>=0. The small block bounds handle f<=4, the ordinary b<=8 case for f=5, b<=9 for f=6, b<=11 for f=7, and all f>=8 via the integer slot bound (at f=8, b<=13; for f>=9 the linear bound suffices). The exceptional f=5,b=9 case with z=0 is immediate in the exact inequality; with z>0 (4) gives u>=3 and z<=6, sufficient. For f=6,b=10 and f=7,b=12 slot bounds force respectively t<=1 and t=0; if z=0 the exact inequality holds, and otherwise (3) gives u+t>=1 and u+t>=2 respectively, sufficient in the displayed weaker inequality. These cover every natural f,b,t,z,u,s.

[PairCycleBudget60.lean](../sims/PairCycleBudget60.lean) kernel-checks (5) for all natural input sizes using exactly the scalar hypotheses above, and checks the aggregation and final arithmetic. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all three declarations depend only on propext and Quot.sound. The combinatorial matching, peeling, chronology, and rank arguments are prose, not claimed formalized.

## 5. Aggregation and threshold

Let N be the number of positive blocks, F their total forced variables, p0 the number of ordinary isolated seeds, q0 the number of discounted isolated seeds. Each original row is completed in exactly one positive block, so sum b=h. Every variable is assigned once, giving a+h=F+N+p0+q0. Since p0<=a, N+q0>=h-F. Sum (5), using P<=S and Z>=2q0, to obtain

    53h+8N+4Z+8S <= 97F+8P
    53h+8(N+q0) <= 97F
    61h <= 105F.

This is (2). Note the gain a cancels out: the argument does not require the number of positive blocks or isolated seeds to be bounded by a separate function of a. Only the availability of the bounded-size good-host rank-hitting lemma restricts the enumeration application.

Writing p for all ordinary seeds and q for all discounted seeds, p+q+F=a+h and p<=a. Because 0<alpha<1,

    E = p+alpha q
      = alpha(a+h-F)+(1-alpha)p
      <= a+alpha(h-F)
      <= a+44alpha h/105.

For fixed lambda<105/22 choose delta>0 small enough that 44alpha lambda/105<1. Then gamma=1-44alpha lambda/105>0 proves the required exponent gap for h<=lambda a. The original factorial quotient and weight-ratio transfer use lambda<5, still satisfied. For bounded gain a<=a0, choose the fixed Q>=(1+lambda)a0 and use exactly the same P0 good-host proof, with this Q. The previous all-size general exponent E<=Aa+B(h+I0) does not improve automatically; it requires B<1/(lambda-1) to cover the large-gain lane. In particular at lambda approaching 105/22 one needs B approaching 22/83, lower than A90's 2/7. This identifies the new distinct frontier and avoids claiming an unconditional or overall threshold improvement.

No new original result count. The bounded-gain pointwise 9f/5 estimate is not asserted false; the saturated K3,3 equality case is bypassed by choosing the hitting order and accounting for its external slots.
