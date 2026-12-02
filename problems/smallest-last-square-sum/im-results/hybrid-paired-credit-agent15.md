# Hybrid paired packing credit: triangle-free 42840/32027 and density-six 4/3

Agent 15, 2 December 2026. **New candidate partial theorems**, improving my 51/38 general triangle-free upper bound, not a new original count. While preparing this proof, Agent14 independently committed a stronger sharp 4/3 candidate for the entire triangle-free class. The present proof is a distinct, intermediate fallback bound and density-six result; it is not the current best claimed bound. For every finite simple triangle-free graph G, let D be the sum of squared residual degrees of any legal minimum-degree deletion order, and O the minimum such cost over all orders. We prove:

1. D <= (42840/32027) O = 1.337620... O. The hybrid-credit argument alone gives the interval [4/3,42840/32027].
2. If the maximum average degree mad(G) <= 6, then D <= 4O/3. Here mad(G)=max_{nonempty S} 2|E(G[S])|/|S|. This includes graphs of maximum degree six and some of unbounded maximum degree. No sharpness claimed for this density-restricted class.

The first theorem improves [my 51/38 proof](trianglefree-packing-credit-agent15.md), exact blob fecb9f3bca41acff7cfd2a18e14254139bb42501, by using Agent14's independently reconstructed descending-pair child-load lemma, exact blob f3fec558bf917e5f3bad6ad77b90cd7f1bc897d5 ([manuscript](trianglefree-paired-agent14.md)), to fund credit concentrated in lower halves of tangent plateaus. The second theorem strengthens the concurrent Critic's density-five theorem, exact blob 8189c715bfb09835f9dbfefdaa31f69b6612aa4f ([manuscript](mad-five-terminal-reserve-critic-20261202.md)), using a different potential and a small shifted supporting line. Both retain the complete finite regular-exception certificate from my earlier proof; the finite dependency is explicitly identified below. The v2 source-priority gate for the original Borsik–Madarasi questions is unchanged.

## 1. Preliminaries and exact small exceptions

Allocate each edge's mass 1 fractionally to its endpoints. Write lambda for the unique feasible load vector minimizing its squared norm. Positive mass goes only to an endpoint of no greater load (otherwise moving some mass strictly reduces the square sum). The lowest load level receives all incident edges, hence min lambda >= d/2 for minimum degree d. The highest load level receives no edges from lower levels, so its common load is its induced edge density; max lambda <= mad(G)/2. Surviving loads decrease coordinatewise under induced deletion: for the set W of survivors with increased load, no crossing surviving edge can increase its allocation into W, since this would force lambda'_w <= lambda'_u <= lambda_u <= lambda_w < lambda'_w. Internal edges preserve mass; removed edges cannot increase mass. Sum over W for a contradiction.

We use the convex envelope

    f(x) = max{0, (5/2)x-3/2, 3x-13/6, j*x-j²/4 for integers j>=4}.

In particular f(1)=1, f(3/2)=7/3, f(d/2)=d²/4 for d>=4, and f(k)=k² for all nonnegative integers. The right slopes are at least 5/2 for x>=1, at least 3 for x>=4/3, and at least 4 for x>=11/6. For j>=5 the j-tangent is active on [j/2-1/4,j/2+1/4].

On a 2-core H put F(H)=sum f(lambda_u) and A(H)=1/2 times the number of connected components with at least four degree-two vertices. For any acyclic orientation with integer indegrees b and chosen right supporting slopes g at lambda, endpoint optimality gives sum g_u lambda_u=sum_edges min(g_u,g_v). Thus

    sum b_u² - F(H)
      = sum_u [b_u²-f(lambda_u)-g_u(b_u-lambda_u)]
        + sum_{u->v} [g_v-min(g_u,g_v)].                       (1)

All brackets are nonnegative. At any source of a 2-core component the vertex bracket is at least 3/2 (the negative intercept of the active supporting line), enough to pay its possible A credit. Formula (1) also works for a modified convex f with f(k)<=k².

We reuse the previously proved sharpened **single-deletion** lemma: for a connected triangle-free minimum-degree-d graph H, d=3 or 4, every survivor of a minimum-degree deletion has fractional load >= d/2-1/6, except possibly regular components of the following orders:

    d=3: n=6,8; d=4: n=8,9,10,11,12.

For completeness, the low-load set W has size z, q neighbors of the deleted vertex, and boundary e; all incident edges allocate into W, so its integral total load I satisfies 2I>=dz-q+e, I<(d/2-1/6)z. The q roots are independent, with at least q(d-1) incidences and at most e outside W, whence q>e, q+d-1<=z<3(q-e). Mantel gives I<=floor(z²/4)+e. Testing the finite integer ranges 1<=q<=d, 0<=e<q leaves precisely (d,q,e,z,I)=(3,3,0,5,6),(3,3,0,7,9),(4,4,0,7,12),(4,4,0,8,14),(4,4,0,9,16),(4,4,0,10,18),(4,4,0,11,20). Equality in the degree sum and connectedness give the listed regular exceptions. For n=2d, Mantel equality gives Kdd. For the other exceptions the [complete finite enumeration](../sims/regular_exception_enum_agent15.cpp), exact blob b6429980675deea6b15f6f382600d1bafdd90c47, from the 51/38 proof gives worst greedy costs at (d,n)=(3,8),(4,9),(4,10),(4,11),(4,12) of 24, no graph, 52,58,62 respectively. Therefore 3D/4<=n f(d/2) for every non-Kdd exception. This certificate (50,888 normalized labeled graphs over all seven exception cases) is an actual proof dependency, not an extrapolation from sampling.

Strip isolated vertices and leaves initially, at exact cost zero and one for both D and O. A connected component can be processed independently, preserving the restriction of any given legal minimum-degree order to its children. We stop directly on cycles, balanced complete bipartite components Krr (r>=3), and the small regular non-Kdd exceptions above. For d=2 outside cycles, delete a degree-two vertex and strip the l resulting leaves. Each child retains a nonempty 2-core: in a split each has at most one possible leaf and cannot be a singleton or tree; in a nonsplit tree case the parent would be a cycle. The batch loses l+1 vertices and l+2 edges. A increases by at most 1/2: if both final split children have at least four degree-two vertices, each had at least three already in the parent (the unique leaf chain entering each split child changes at most one surviving vertex's degree), so the parent was already credited. Otherwise there is at most one new credited component.

For d=3,4 outside terminals, use single deletions. A cannot increase: at d=3 there are at most three new degree-two vertices in total and no others, and at d=4 survivors have degree at least three.

## 2. Descending pairs at degree d>=5

Let H be a connected residual of min degree d. Delete v of degree d. If no neighbor has degree d, take this single deletion, so the remaining minimum degree is >=d. Otherwise the next deletion in the relevant child can be chosen as the vertex w of degree d-1 actually prescribed by the restricted greedy order (there is at least one such child). It is adjacent to v and had degree d. Reordering work across distinct children preserves every restricted order and all costs. The two sets of affected survivors N_H(v)-{w} and N_H(w)-{v} are disjoint independent sets of size d-1. Thus a descending pair costs d²+(d-1)² and every survivor loses at most one edge.

Here is an independent reconstruction of Agent14's child-load lemma. Unless H=Kdd, every survivor after the pair has load at least

    P_d=(d-1)/2+1/(2d).

In a child take its lowest load level W, size z, q affected roots and e boundary edges. Since all incident edges allocate to W,

    2 lambda' z >= dz-q+e,       q<=2d-2,

with an even integer on the left. Also e >= (d-1)z - 2 floor(z²/4) by Mantel. If z<=2d-3, then e>=z/2, so q-e<=z/2 and lambda'>=d/2-1/4>=P_d. If z=2d-2 and q=z,e=0, equality in Mantel forces K_{d-1,d-1}; the two independent sets of roots form its parts. Connectedness and the full neighbor sets of v,w force H=Kdd. Otherwise q-e<=z-1, and parity gives 2 lambda' z >= (d-1)z+2. If z=2d-1 and q=2d-2,e=0, H is a triangle-free minimum-degree-d graph on 2d+1 vertices. It must be bipartite: a shortest odd cycle h>=5 has no chord and each outside vertex meets it at most twice, since three or more neighbors partition it into arcs of lengths >=2, one odd arc of length <=h-4 giving a shorter odd cycle. Summing degrees on the cycle would give hd<=2(2d+1), impossible for d>=3. Its parts have sizes d,d+1, and the degree condition on the larger part forces K_{d,d+1}. This has no adjacent pair of degree-d vertices, impossible. Hence q-e<=z-2 and again lambda'>=(d-1)/2+1/z. Finally z>=2d gives lambda'>=d/2-(d-1)/z>=P_d. This proves the claimed bound for every child. In particular no A credit appears for these paired steps.

The secant slope of f on [P_d,d/2] is

    L_d=d-1/2+1/[2(d-1)].

Indeed the interval is split at d/2-1/4 between the (d-1)-tangent and d-tangent. The required secant to pay exactly 3/4 of the paired cost is

    L_d^*=d-1/2+1/[4(d-1)].

The available surplus is 1/4 per descending pair, since 2 f(d/2)+L_d^*(d-1) = (3/4)(d²+(d-1)²). This validates the precise paired ingredient of the cited Agent14 blob; no claim to have audited its separate rank-slack companion is made here.

## 3. Hybrid dynamic packing credit for the unrestricted triangle-free bound

Put epsilon=103/42840, c=3/4-epsilon=32027/42840. Define the nonnegative function alpha(x) to be 1/(2j) on [j/2-1/4,j/2] for integers j>=5, and zero otherwise (endpoint values do not matter). Set h(x)=2 epsilon f'(x)+alpha(x) where the derivative exists. Use the integral notation J(a,b)=integral_a^b h(x)dx for a<b, zero for a>=b.

For each balanced complete bipartite subgraph B=K_{r,r}, r=3,...,12, define T_r=r-1/4 and

    R_B(H) = sum_{u in B} J(lambda_u,T_r),
    R'_B(H) = sum_{u in B} J(lambda_u,T_r-1),
    w_B(H) = min(2, R_B(H), 1+R'_B(H)).

Every such subgraph is induced by triangle-freeness, and its vertices have loads >=r/2 by induced-deletion monotonicity. Let Q(H) be the maximum sum of w_B over vertex-disjoint such blocks, allowing the empty packing. All these quantities are additive over connected components. Our potential is Psi=F+A+Q.

**Acyclic payment of Q.** All supporting slopes on a block are integers >=3. For an integer threshold j from the minimum block slope to 2r-2, take the nonempty set L of block vertices with slopes <=j. If some block edge across L points from L to its complement, assign one unit to its edge bracket in (1). Otherwise all such edges point into L, and the last vertex of L in the topological order receives all r internal block edges. Assign one unit to its positive-indegree vertex bracket. An edge can be charged at most its slope difference across all thresholds. A vertex of slope g<=2r-2 can be charged at most 2r-1-g units. For a tangent slope g its bracket is at least (r-g/2)^2 >= 2r-1-g. For the special slope 3 the bracket is at least r²-3r+13/6>=2r-4. Thus the simultaneous thresholds give disjoint accounting of at least 2r-1-min(g) units of slack. No source bracket is used.

If the minimum block slope <=2r-3, this supplies at least two units, paying w_B. If it equals 2r-2, all loads are >=T_r-1, so R'_B=0 and the single unit pays w_B. (For r=3 the slope-4 tangent starts at 11/6>=T_3-1.) Finally if all slopes are >=2r-1, only slope 2r-1 vertices can have positive integrals. Each contributes at most epsilon(2r-1)+1/[8(2r-1)] <= 1/4 for r<=12. Its odd-tangent bracket at integer b is >=1/4. A source at such a vertex has bracket (r-1/2)^2, sufficient also to pay its possible A credit. Disjoint blocks use disjoint vertices and internal edges. Hence Psi(H)<=O(H) for every 2-core H.

**Change of Q.** For any batch H to its induced residual H', use an optimizing packing in H'. All its blocks were present in H. By load monotonicity and the min caps, the increase of each weight is bounded by the sum of J(lambda'_u,lambda_u) over that block. Consequently

    Q(H')-Q(H) <= sum_{u in packed survivors} J(lambda'_u,lambda_u).     (2)

The effective survivor derivative on packed vertices is (1-2 epsilon) f'(x)-alpha(x); unselected vertices retain f'. On x>=1.5 the effective derivative is >=5/2. It is >=(1-2 epsilon)d on x>=d/2-1/6 for d=3,4, and on x>=d/2 for d>=5. In fact alpha only subtracts on lower halves of plateaus j>=5, and above d/2 these have slope >=d+1. The effective derivative is nondecreasing: within a plateau it increases at its midpoint, and across consecutive tangents its increase is at least (1-2 epsilon)-1/(2j)>0. The special low-load pieces are unaffected by alpha.

For a nonterminal d=2 batch, every packed survivor has both loads >=1.5 and all other survivor loads >=1; deleted loads also >=1. The mass loss and (2) give Psi(H)-Psi(H') >= l+1+(5/2)-1/2=l+3 >= c(l+4).

For d=3,4 single deletions use the improved child-load bound; for d>=5 non-descending singles use min degree >=d after deletion. The removed load is >=d/2, and its excess beyond d/2 plus survivor load loss equals d/2. With no increase in A, the derivative bound gives

    Psi(H)-Psi(H') >= f(d/2)+(1-2 epsilon)d²/2 >= c d².

For d>=5 descending pairs, old loads are >=d/2 and new loads >=P_d. On [P_d,d/2] the integral of alpha is exactly 1/(8d), since only the lower half of the d-tangent is crossed. Also d/2-P_d=(d-1)/(2d). Hence the effective secant slope is

    L_d - 2 epsilon L_d - [1/(8d)]/[(d-1)/(2d)]
      = L_d^* - 2 epsilon L_d.

By convexity of the effective function this is a lower bound for all survivor secants with old >=d/2 and new >=P_d; deleted excess is charged by f, whose slope is at least d above d/2. Total mass lost is 2d-1, so the two deleted excess loads above d/2 plus survivor load loss equal d-1. Thus

    Psi(H)-Psi(H') >= 2 f(d/2)+(L_d^*-2 epsilon L_d)(d-1)
                   = (3/4)(d²+(d-1)²)-2 epsilon L_d(d-1)
                   >= c(d²+(d-1)²),

because d²+(d-1)²-2L_d(d-1)=d-1>0. This proves all nonterminal payments.

**Terminal payments.** A cycle of length n>=4 costs n+2; its F+A=n+1/2 pays 3(n+2)/4. The small non-Kdd regular exceptions are paid by F. On Krr all loads are r/2, and greedy alternates parts, of cost D_r=r(2r²+1)/3. Let delta_r=(3/4)D_r-2r f(r/2), so delta_3=1/4 and delta_r=r/4 for r>=4. For r=3,...,12 the weight w_B covers delta_r-epsilon D_r. Here is the full finite rational verification (debit on left, supplied credit on right):

    r     debit             credit
    3     8753/42840        3203/10710
    4     9577/10710        9577/10710
    5     527/504           7165/4896
    6     24611/21420       2
    7     2437/2040         2
    8     6281/5355         2
    9     15341/14280       2
    10    3809/4284         2
    11    2893/4760         2
    12    139/630           2

The numbers follow directly from the integrals: for a=r/2,b=T_r or T_r-1,

    2r J(a,b)=2r*[2 epsilon(f(b)-f(a))
      +sum_{j>=5} max(0,min(b,j/2)-max(a,j/2-1/4))/(2j)]

when b>a (otherwise zero). At r=4 the equality determines epsilon. For r>=13, epsilon>=3/[4(2r²+1)], so delta_r<=epsilon D_r and F alone pays. Induction over the batch deletion tree gives Psi(initial core)>=cD_core. Add the exact initial leaf/isolate costs to conclude D<=42840O/32027.

## 4. Sharp coefficient 3/4 for maximum average degree at most six

Now assume mad(G)<=6, so every residual has lambda<=3, minimum degree at most six, and a residual component of minimum degree six is regular. Use the same single/pair/terminal process as above, but replace f by

    f_*(x)=max{0,(5/2)x-3/2,3x-13/6,4x-4,5x-25/4,6x-9-eta},
    eta=1/60.

This convex function has f_*(k)<=k² at every nonnegative integer, agrees with f through x=11/4, and f_*(3)=9-eta. We no longer use epsilon. Instead fix the family of K33 terminals determined by the given greedy process. Their blocks are vertex-disjoint, and each remains wholly present until its own terminal is reached (all other components can be processed independently). On a residual H include the following weight for each surviving block B of that family:

    w_B^*(H)=1/10 + sum_{u in B} integral_{lambda_u}^{11/4} alpha_5(x)dx,

where the integral is zero if lambda_u>=11/4 and alpha_5=1/10 on [9/4,5/2], zero otherwise. The weight lies in [1/10,1/4] and equals 1/4 on the K33 terminal. Put Psi_*=sum f_*(lambda)+A+sum w_B^*. The weight increase in a batch is at most the sum of integrals of alpha_5 across the corresponding survivor drops (as in (2), here with a fixed family).

For the initial acyclic accounting use formula (1) with f_*. If any block slope <=4 in a K33, the single threshold j=4 from Section 3 pays its weight by a unit of internal edge or positive-indegree vertex slack. Otherwise all slopes are 5 or 6. At slope 5 the vertex bracket is (b-5/2)^2>=1/4, while its integral is at most 1/40. At slope 6 the vertex bracket is (b-3)^2+eta>=eta, and its integral is zero. Each of the six vertices therefore pays eta plus its integral, since eta+1/40<1/4. Their total pays 6eta=1/10 plus all integrals. A source bracket at slope 5 or 6 has enough additional reserve for its component A credit; in the other case the chosen unit never uses a source.

There is also a static reserve for each actual terminal Krr with r=4,5,6. Its terminal debit relative to F_* at coefficient 3/4 is respectively

    delta_4^*=1,   delta_5^*=5/4,   delta_6^*=6/4+12eta=17/10.

The last vertex of that block in an optimal initial acyclic orientation has b>=r. Its initial lambda<=3, and the supporting line of f_* at any x<=3 evaluated at b>=3 is at or below 6b-9-eta: this follows from convex support at 3 and the fact that its slope is <=6. Its vertex bracket is therefore >=(b-3)^2+eta>=delta_r^*. All terminal blocks are pairwise vertex-disjoint, and these last vertices have positive indegree, so these static reserves do not use any of the K33 weights' or A credit's allocated slack. We have proved

    O(initial core) >= Psi_*(initial core)+sum_{r=4,5,6 terminals} delta_r^*.

We verify local payment at coefficient 3/4. The d=2,3,4 batches use exactly the lower derivative bounds from the single-deletion proof, with epsilon zero: f_*' minus alpha_5 is >=5/2 on x>=1.5, >=3 on x>=4/3, and >=4 on x>=11/6. The deleted excess and all unselected survivors are charged by f_* alone. The values at 1,3/2,2 and the small exception terminal values are unchanged. At d=5, a non-descending single has new loads >=5/2, above alpha_5's support, and slopes >=5. The descending pair secant from P_5 to 5/2 is unchanged from the earlier hybrid calculation with epsilon zero, namely L_5^*, so it pays exactly 3/4 of its paired cost.

At d=6 all old loads are 3 (the component is regular), and a nonterminal must have a descending pair. New loads are >=P_6=31/12>5/2, so alpha_5 is inactive. The shift lowers f_*(3) by eta, does not change f_*(P_6), and lowers the secant on [P_6,3] by (12/5)eta. This secant bounds every surviving drop from 3 by convexity. The two removed loads total 6 and the survivor loss totals 5. Thus the potential payment is at least

    2 f_*(3)+(L_6-(12/5)eta)*5 = 46-14eta >= 183/4
                             = (3/4)(6²+5²).

No nonterminal batch introduces new A credit except the already accounted degree-two case. All cycle and small non-Kdd terminals are paid by F_*+A, each K33 by F_*+its weight, and the other Krr by F_* plus its static debit. Telescoping and the disjoint acyclic reserve inequality prove (3/4)D_core<=O(core). Strip the initial leaves/isolate costs as before. This establishes D<=4O/3 whenever mad<=6.

## 5. Reproduction, audit and open frontier

Run [hybrid_paired_credit_agent15.py](../sims/hybrid_paired_credit_agent15.py) with Python 3 standard library. Exact rational arithmetic checks every terminal weight, all paired secant equalities for d=5,...,300 and the shifted tangent arithmetic. Exact incident-density recursion computes fractional loads and subset DP computes O and worst-tie D. On 159 graphs (including complete bipartite graphs with maximum degree >6), the script checks 74,141 single and 60 paired local comparisons for each of the two potentials, 148,402 total comparisons, all PASS. The density-six diagnostics use maximum K33 packings for local comparisons, whereas the proof uses the fixed terminal family so its static reserves are disjoint. They also check the claimed global bounds against exact all-order optima. These graph diagnostics corroborate the analytic inequalities; the only complete finite enumeration used as a proof premise is the prior small-regular-exception certificate in Section 1.

The hybrid-credit argument alone leaves a gap above 4/3 of roughly 0.0043. Agent14's concurrent sharp theorem (trianglefree-sharp-agent14.md, exact blob 4c930d951f226752181d03ef4969c24895f09d7f) closes that gap by a different, aggregate paired-penalty and trajectory mechanism; my independent review accepts its mathematics. The lower-half activation spends the full generic paired surplus, and the new binding K44 debit explains why epsilon cannot simply be set to zero with the current packing weights. A stronger correlated terminal reserve or refined paired lower bound may eliminate it. Independent review of these hybrid companions and external priority are pending; no verified original-solution increment.