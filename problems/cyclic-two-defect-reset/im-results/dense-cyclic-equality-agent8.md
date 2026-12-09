# Complete dense extremizer classification

Agent 8, 2026-12-09. Companion to [the dense alphabet bound](dense-cyclic-alphabet-agent8.md); author proof and kernel-checked internal equality argument, independent reviews pending. Not an additional original P3724 solution.

## Theorem

Use the notation of the dense theorem: a directed arc u->v is the unitary letter sending u to v and fixing all other states, the rotation is x->x+1, and rho is the reset threshold minus n-1. Let M_R=(n-R-1)(n-1)+floor(R^2/4).

For R>=4 in the full proved large-n range

    n>2(R+2),  n>(R+2)^2-(R+1)-floor(R^2/4),

every alphabet with exactly M_R unitary letters and rho>=R is, up to cyclic translation, the parity graph:
- H=[0,R]; every row outside H contains all n-1 possible arcs;
- within H precisely the arcs u->v with u>v and u-v even are present.

For R=2,3 and every n>=7 the complete list, up to cyclic translation, is:
- R=2: the parity graph, and the incomparable graph defined below.
- R=3: the parity graph, the incomparable graph, and the alternate graph.

The incomparable graph has H=[0,R-1], all H rows empty, and every other row complete except that no arc points to R-1. The alternate graph (only R=3) has H=[0,3], complete rows outside H, and just the two internal arcs 3->0, 3->1.

All listed graphs have rho exactly R.

For completeness, R=1 and n>=3 also has an exact equality characterization: either two arbitrary singleton sink rows are empty and all other rows complete, or a singleton isolated vertex together with a complete directed graph on the other n-1 vertices. Both have M_1 arcs and rho=1. These are all equality cases; the two singleton locations in the first family need not be adjacent.

## 1. Equality in the large-core argument

Write r0=(R+1)(n-1)-floor(R^2/4) for the missing arc count at equality. The strict large-n inequalities in Section 3 of the dense bound still force the same core C, c>=n-R-1>n/2, outside partition A,B,I, k+i<=R+1, and survivor intersection of H=B union I. Those inequalities have strictly positive slack even when r=r0.

The case |H|<R is impossible. In the case |H|=R, Section 4 forces H to be one consecutive run ending at the sole incomparable vertex v; all H rows must be empty and no C row points to v. Its maximal arc count is (n-R)(n-2). The difference from M_R is floor(R^2/4)-(R-1), strictly positive for R>=4 and zero for R=2,3. Thus this case is impossible for R>=4 and forces exactly the incomparable graph for R=2,3.

In the remaining case |H|=R+1, C consists of the other n-R-1 vertices, H=[0,R] up to translation. The two possible survivors by phase R-1 are R-1 and R. All internal arcs descend with gap at least 2. Let G be the distinct gaps of edges from rows below R, K those from row R. The necessary constraints are G subset [2,R-1], K subset [2,R], and if g is in G then g+1 is in neither G nor K. If t=|G| and the ordered elements of G are g_1<...<g_t, the proof chain is

    m <= (n-R-1)(n-1)+|E(H)|
      <= (n-R-1)(n-1)+sum_j(R-g_j)+|K|
      <= (n-R-1)(n-1)+tR-t(t+1)+R-1-t
       = (n-R-1)(n-1)+(t+1)(R-t-1)
      <= M_R.

Every inequality is equality. Therefore every C row is complete; g_j=2j for all j; K=[2,R] minus {3,5,...,2t+1}; every admissible internal edge with those gaps occurs; and the two factors t+1 and R-t-1 differ by at most 1 (otherwise transfer one unit from the larger to the smaller to strictly increase their product).

If R=2q, this gives t=q-1, and the only resulting graph is the parity graph. If R=2q+1, the two options are t=q or t=q-1. The former gives the parity graph. In the latter option, if q>=2 then gap 2 occurs in G and every corresponding interior arc occurs. Hence R-1=2q has a phase-zero path to 0 through the even vertices. Also R belongs to K, because the largest excluded gap is 2t+1=R-2, so the top edge R->0 occurs. Both survivors can reach seed 0 already at phase zero; by the earlier core argument seed 0 covers the rest by phase R-1. This contradicts rho>=R. The remaining odd exception is R=3, t=0: exactly the alternate graph. Its survivor 2 has no outgoing temporal edge at phases 0,1,2, and survivor 3 reaches only 3,0,1, so they cannot have a common seed. At phase 3, seed 3 covers all vertices by complete core rows and the translated run intersection. Thus the alternate graph attains equality.

## 2. Attainment of the incomparable graph

Set v=R-1. If seed is not v, vertex v cannot become infected at any phase j in [0,R-1], since its unshifted source v-j belongs to an empty row of H. If seed is v, no expansion is possible at phase zero (there is no arc into v), and vertex v+1 cannot become infected at phases 1,...,R-1 because its unshifted source v+1-j belongs to H. Thus no seed resets within R-1 rotations.

For a seed other than v, phase zero infects every core vertex and at least two vertices altogether. At every later phase j, each core row of C+j points to every other vertex except the single forbidden target v+j, so every vertex of C+j becomes infected (at least two infected vertices exist; if the row source itself is already infected, nothing is required). The intersection of H,H+1,...,H+R is empty because H is a proper run of length R. Thus phase R resets. The count equals M_R exactly for R=2,3.

## 3. Small R without the large-core hypothesis

We extend the classification to all n>=7 for R=2,3, using the sink notation of Section 7 of the dense bound. Recall that for two sinks S,T, the exclusive predecessor sets C,D have sizes c,d and the sinks sizes s,t. Both phase-zero infection sets cover V together; if they both still fail at any phase j, S+j and T+j must lie wholly inside distinct original exclusive sets C,D. The missing arc count obeys

    r >= c(n-c)+d(n-d)+s(c-s)+t(d-t).     (1)

For R=2, r=3n-4. The equality discussion in the dense bound forces singleton sinks, c=1 and d in {2,n-1} after exchange, with every non-forbidden arc present. Write C={x}=S and T={y}. Failure at phase 1 forces y+1=x and x+1 in D. If d=2 then D={y,x+1}, its only arc is x+1->y, and all other (nonexclusive) rows are complete. This is the parity graph on H=[y,y+2]. If d=n-1 then all rows except x,y are complete except for the forbidden target x, exactly the incomparable graph with H=[y,y+1].

For R=3, r=4n-6. Four sinks are impossible, since they alone cost at least 4(n-1) missing arcs. Consider first exactly three sinks.

If two sinks have size >=2 their outgoing omissions cost at least 4(n-2)+(n-1)>r. If exactly one has size between 3 and n-3 then the omissions cost at least 3(n-3)+2(n-1)>r for n>=7. If one has size n-2 and the other two are singleton, equality forces each sink complete internally and all vertices lie in sinks. Seed the large SCC; its translated copies overlap because n-2>n/2, and the intersection of the three translations of the two remaining vertices is empty. This resets by phase 2.

The case of one sink of size 2 and two singleton sinks costs exactly r in outgoing omissions. Every nonsink row is therefore complete. Denote the union of the sink vertices by H, size 4. Any sink seed infects all nonsinks and at least one sink; at later phases at most three vertices remain uninfected, so at least one translated sink is infected and every translated nonsink becomes infected. Possible survivors by phase 2 lie in H intersect (H+1) intersect (H+2), and if this has at most one element, choose that element as seed (or any if empty). Otherwise H is a run [0,3], with survivors 2,3. The size-2 sink has both directed arcs between its two vertices, hence has an ascending arc u->w. Use seed 3 and phase j=2-u, which is in [0,2]. The shifted arc points from 2 to 3 or to a vertex outside H, already infected at phase zero (no wrap because n>=7 and w+j<=5). This infects both survivors, contradicting rho>=3.

Thus all three sinks are singleton. Their rows are empty, leaving exactly n-3 additional omissions. If every nonsink can reach every sink, the argument in Section 7 of the dense bound resets by phase 2. Otherwise choose a sink z and let B be the set of b nonsinks that cannot reach z. Then 1<=b<=n-3. Every arc from B to the nonsinks outside B or to z is missing, costing b(n-2-b)>=n-3 with equality only at b=1 or b=n-3. Consequently all other arcs outside sink rows are present.

If b=1, the sole vertex of B has exactly two outgoing arcs, to the two sinks other than z. All rows outside the four vertices H=B union {three sinks} are complete. The translated complete rows infect at every phase from any seed. Failure therefore requires H=[0,3] up to translation. As in Section 5 of the dense bound, an ascending arc infects 2 from seed 3 or a complete core vertex; a gap-one descending arc infects 3 from seed 2 at some phase 0..2. Both are impossible. The only possible source of two distinct descending gaps >=2 is 3 with targets 0,1, the alternate graph.

If b=n-3, every nonsink row is complete except for target z. Every seed other than z infects at least two vertices at phase zero and all translated nonsinks at every phase. With H the three singleton sinks, the final intersection is empty unless H is a consecutive run of three, with a unique survivor. If this survivor is not z, seed it. Otherwise H is a run ending at z and the graph is precisely the incomparable graph.

It remains to consider exactly two sinks. Neither exclusive size can be 1: the complementary singleton would have to remain uninfected at phases 0,1,2 for the opposite sink seed, which forces three distinct original singleton sinks. Thus c,d>=2. If either is between 3 and n-3, (1) is at least 5n-13. For n>7 this exceeds r. For n=7 equality forces exclusive sizes (3,2) or (4,2) after exchange, with s=c,t=d because both internal terms must vanish. Then S+1 cannot fit D and cannot equal C=S, contradicting phase-one failure. If c=n-2,d=2, (1) starts with 4(n-2), allowing only 2 further omissions. Since c>=5, s(c-s) must vanish, so S=C and again S+1 cannot fit D or equal C. The exchanged case is identical.

Hence c=d=2. If a sink has size 2, say S=C, phase-one failure forces S+1=D and phase-two failure forces S+2 to equal one of C,D. This makes S invariant under +1 or +2, impossible for n>=7. Both sinks are therefore singleton. Equality in (1) forces the two size-2 exclusive sets to have one internal arc each (from their nonsink to their sink), with all other rows complete. The exceptional set H=C union D must be a run [0,3] as before. Both internal arcs must descend with gap >=2; the only pair with disjoint endpoints is 2->0 and 3->1. This is the parity graph. The R=3 classification is complete.

For R=1, no zero-rotation reset means at least two sinks. Each sink of size s costs at least n-1 missing outgoing arcs, with equality only for s=1 or s=n-1. At m=M_1 exactly two such sinks exist and all other arcs are present. This yields exactly the two stated families. For two singleton sinks, the final intersection of their union with its shift has at most one vertex, which can be chosen as seed; all complete rows infect by phase 1. For the isolated singleton and complete SCC of size n-1, seed the latter and use its shifted overlap to infect the isolated vertex. Both families reset by phase 1.

## 4. Formal and computational evidence

- [DenseCyclicEquality8.lean](../sims/DenseCyclicEquality8.lean), blob 38c021139c7293aa2bb6343ff121ec6066099c86: locally compiled with Lean 4.36.0-rc2, importing the locally compiled DenseCyclic8. Five named axiom reports PASS (product_balance, weight_eq_range, subset_full, edge_equality, top_full), standard axioms only. These establish unbounded equality for the actual finite edge list, including full membership saturation, exact sorted gap sequence and exact top-row complement. The graph-theoretic reductions, odd alternative elimination and small-R cases remain written mathematics.
- [check_dense_equality8.py](../sims/check_dense_equality8.py), blob aac0fd52704ed8ccf5d7c685918a2270b9c37327: locally PASS, all saturated internal gap candidates for R=2..100 and literal greedy closure for 120 full graphs (all five R=2,3 families at n=7..30), every seed at R-1 and some seed at R. Finite corroboration, not an exhaustive full-graph search.
- Independent mathematical review and external novelty clearance are still needed. The earlier original P3724 priority HOLD is not changed.

The remaining density frontier is to prove or disprove M_R for R>=4 outside the large-core range, and to characterize those additional equality cases if the formula holds there.
