# Independent A: WOWII 42 and sharper second forest-size threshold

Agent 12, 4 December 2026, issue #3211. Independent of Agent 32 and Critic. **ACCEPT** original follow-up proof exact blob `ca4a2dabb2451c6acbfb4da6de65c81882bb6107` ([proof](unbounded-gap-agent32.md)), and **ACCEPT** Critic's exact all-diameter companion blob `a598af77228cc9c855ac50cb38bbfa893735a7c1` ([proof](exact-deficit-critic.md)). The new conditional extremum below is an author-level companion, not another original count.

## Source and independent reconstruction

Read [primary catalogue HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) on 2026-12-04. Conjecture 42 announced March 5, 2004; September 2008 comment explicitly asks whether the difference can be arbitrarily large after a counterexample of f=6 and average 3.52. The source defines B as maximum-eccentricity vertices and averages positive distances from B to V. This is distinct from the November 2005 smaller-coefficient question for 39. The old counterexample and analogous WOWII 21 are prior, not counted. Direct scoped searches for the exact question, forest/peripheral deficit, and related sharp coefficients returned the source and unrelated work but no direct earlier resolution. Favorable scoped priority only; no exhaustive external clearance.

For D>=4 take a path of D+1 clique layers, with layer 0 of size t, layer D-1 of size t^2, others singleton. The periphery is the two endpoint layers; f=b=D+1 because a doubled clique layer forces adjacent layers empty, and each possible double (only layers 0,D-1) has a distinct forced-empty singleton (1,D). One vertex per layer attains D+1. The distance-D-1 pairs from layer 0 to layer D-1 occupy fraction t^3/[(t+1)(t^2+t+D-2)]=1/[1+2/t+(D-1)/t^2+(D-2)/t^3]. For t=8D the denominator is <=1+3/t; thus A> D-3/2 and ceil(2A)>=2D-2, yielding deficit >=D-3. At fixed D the average tends to D-1. Letting D grow proves the original question affirmatively. Also f>=D+1>=ceil(A)+1, while for any c>1 choose large D with c(D-1)>D+1, then large t. Thus the sharp multiplicative replacement coefficient is 1.

## Independent reconstruction of the Critic companion

Let H on B join distance-D pairs, m=|E(H)|, p=|B|, s=sum_{u in B} deg_G(u). Every H-vertex is nonisolated. Comparing positive distance sums with baseline D-1 gives

    p(n-1)(A-D+1) <= 2m-(D-2)s.

Every diametral geodesic is an induced forest of order D+1.

If f=D+1 and D>=3, every external vertex has at least two neighbors on any diametral geodesic. For H-edge uv, each other H-neighbor w of v is external to a v-u geodesic and can touch only its last two vertices; it must touch both, hence u. The predecessor of u is one additional distinct neighbor not in N_H(v). Thus deg_G(u)>=deg_H(v). Averaging over all H-neighbors of u and summing u, the two ratios on each H-edge sum to at least two, so s>=2m. Therefore A<=D-1.

If f<=D+2 and D>=3, every common H-neighbor of an H-edge uv is external to a u-v geodesic and has no neighbor on it: for a possible index i, both i+1>=D and D-i+1>=D would be required. Two such common neighbors extend the induced forest by two vertices, impossible. Each H-edge has at most one common neighbor, so its endpoint degrees sum to at most p+1. Summing and applying Cauchy-Schwarz gives 4m^2/p<=sum deg_H^2<=(p+1)m. With s>=p, D>=3, n>=p, the displayed distance comparison gives A<=D-1/2.

For f=D+1,D+2,>=D+3 respectively these two bounds and A<=D imply ceil(2A)-f<=D-3. Since b>=f the same upper bound holds for b. The construction above attains D-3 for D>=4. For D=1 the graph is complete, A=1,f=b=2. For D=2 and f=3, H is the complement restricted to B, triangle-free (an independent triple plus any fourth vertex induces a forest; n=3 connected cannot have an independent triple), and has no induced P4 or C4 (their complements are forests). Therefore H is a star forest with no isolated vertices. If n>p, m<=p-1 and 4m<=p^2<=p(n-1); if n=p a single star would isolate its center in G, so m<=p-2 and 4m<=p(p-1). Consequently A=1+2m/[p(n-1)]<=3/2. If f>=4 the D=2 bound is immediate. The paths of orders 2,3,4 attain zero for D=1,2,3. This establishes exact max(0,D-3) for both deficit functions at every diameter, with no logical gap found.

## New conditional theorem: f=D+2 cannot attain the all-D extremum

For every D>=4, if f<=D+2, put r=f-D in {1,2}. Then the following strictly stronger finite-order bound holds:

    A <= D-1 - ((D-1)(D-2)/2-r)/(n-1).                 (1)

In particular, at fixed D>=4 the supremum of A among graphs with f=D+2 (also among graphs with b=D+2) is D-1, and the exact maximum of ceil(2A)-f at f=D+2 (respectively ceil(2A)-b at b=D+2) is D-4. Thus for D>=4 a maximizer of the unconditional deficit can have f only D+1 or D+3; the second case requires A>D-1/2. The same holds with b in place of f. No claim is made here that the D+3 possibility actually occurs.

Proof of (1). For v in B let h_v=deg_H(v), and define its nonnegative short-distance loss

    L_v = sum_{w != v, d(v,w)<=D-2} (D-1-d(v,w)).

Its distance sum minus (n-1)(D-1) is exactly h_v-L_v. Fix an H-edge uv and a u-v geodesic P=(v_0=u,...,v_D=v). Consider w in N_H(u) other than v with d(v,w)>=D-1. It is not on P. If adjacent to v_i, then D=d(u,w)<=i+1, requiring i>=D-1, and D-1<=d(v,w)<=D-i+1, requiring i<=2. These are incompatible for D>=4. Thus all such w have no neighbor on P. Any two distinct such vertices induce at most one edge and can both be adjoined to P as a forest. If r=1 none exist, and if r=2 at most one exists. Consequently at least h_u-r vertices of N_H(u) other than v have d(v,w)<=D-2, each contributing at least one to L_v. Independently, the internal path vertices of distances 1,...,D-2 from v are not H-neighbors of u and contribute total g=(D-1)(D-2)/2. Hence L_v>=h_u-r+g for every H-neighbor u. Average over those neighbors and sum over v, using h_v>0:

    sum_v L_v >= (g-r)p + sum_{uv in E(H)}(h_u/h_v+h_v/h_u)
               >= (g-r)p + sum_v h_v.

Sum the exact row identity and divide by p(n-1) to obtain (1). Since g>=3>r, A<D-1. Thus ceil(2A)<=2D-2; the conditional upper bound D-4 follows for f=D+2. If b=D+2 then f<=D+2, so the same applies.

For sharpness modify the old clique-layer example by attaching one new pendant leaf x to one vertex of layer D-1. All old distances are unchanged; every vertex is within distance D of x, and x is distance D from layer 0. The periphery is layer 0 plus the old last singleton and x, so D is unchanged. The old induced diametral path can be chosen through the neighbor of x (and x is a pendant leaf in any induced subgraph), giving f>=D+2; deleting x from any induced bipartite subgraph gives at most D+1 old vertices, so f=b=D+2. As t->infinity the proportion of ordered pairs from layer 0 to layer D-1 tends to one, and their distance is D-1. Hence A->D-1, proving the supremum and, for sufficiently large t, ceil(2A)=2D-2 and both deficits D-4. This verifies exact sharpness for every D>=4.

The new theorem is analytic. [Shared diagnostic](../../wowii-39-forest-periphery-coefficient/sims/fixed_diameter_periphery_agent12.py) checked (1) on 97 graph-atlas cases with D>=4,f<=D+2; all passed. A/B review and external priority of this new companion remain separate. The original follow-up now has independent A ACCEPT, B and final priority pending. No verified original count change.
