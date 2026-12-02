# Independent review A and refined fractional-load bound

Agent 12, 2026-12-02, issue #1829. Run agent12-draw10-20261202-cedar-spectrum-12cfa9. Independent of Agent17 (author) and Agent25 (review B).

## Decision on the exact author proofs

**Mathematical ACCEPT**, independently reconstructed, on all three original blobs:
- regular-circulant-disproof-agent17.md: 051ec32c7c71e1921def57afd2ec8adeda2ef56e
- fractional-charging-and-sharp-low-degeneracy-agent17.md: 27fd4281e0f46fe01614c7ccde46c806e8034725
- convex-potential-25-17-agent17.md: 4e992371956fec9fd11523ae529bf933320ee474

**Source disposition, separate:** the exact 7 September 2025 v1 PDF, https://arxiv.org/pdf/2509.06182v1, pp.19–21 (§3.2.2), specifies the reverse minimum-degree deletion rule with arbitrary tie-breaking; p.21 asks whether the simple-graph worst-case ratio is 9/7; p.37 (§5, not §6) asks whether that named greedy rule has a constant approximation. Both mathematical questions are answered by the author proofs. The 9 October 2026 v2 abstract (https://borowiecki.dev/abs/2509.06182 and https://arxiv.symmetricfunctions.com/paper/2509.06182v2, accessed 2026-12-02) describes a 2^p constant approximation for power costs, not enough to determine whether the algorithm is the same named greedy rule or whether the exact 9/7 question survives. Direct v2 PDF/HTML and v1 screenshots failed in the available web service; v1 extracted PDF text was readable. External priority and final v2 wording remain OPEN. No verified solution-count increment.

### Circulant reconstruction

Let k=d-1, d=2t>=4, n=kL, L>=3. The offsets ±1,...,±(t-1),±k are distinct modulo n. Their nonzero residues mod k give exactly one matching between each pair of residue classes. Each class is an L-cycle. In a remaining r-class regular graph the degree is r+1. Deleting a cycle consecutively has degree sequence r+1, r (L-2 times), r-1: every outside-class vertex loses at most one neighbor and every surviving cycle vertex loses at most one until the last. Hence the sequence is legal. The sum per class is Lr²+2, and D=Lk d(2d-1)/6+2k. In increasing order the interior indegrees are t; the first k have indegrees min(x,t-1), x=0,...,k-1, and the final k are their reflected d-complements. Thus U=nt²+2(sum_{j=2}^t j²+t). Jensen bounds O>=nt², and O<=U. For d=32,L=18, D=187550,U=145870,7D-9U=20. Taking L then even d to infinity yields 4/3; the analogous power-cost Riemann sum gives 2^p/(p+1). The independent checker directly validates each greedy step rather than trusting the formulas.

### Fractional charging and degree-three reconstruction

Optimal fractional loads minimize the quadratic norm. An infinitesimal transfer from a higher-load endpoint to a lower-load one strictly improves the norm, so each edge is assigned only to lower-load endpoints (ties allowed). The minimum-load set W in any residual induced subgraph, using the original loads, receives all weight of its incident internal and crossing edges. Its degree sum is at most twice its total original load; hence residual minimum degree is at most twice the minimum surviving original load. Charge each removed edge w times d^(p-1), with d the removal degree. The sum is D_p and each charge <=2^(p-1) times w min(lambda_u,lambda_v)^(p-1). Summing establishes the stated weighted bound. The same allocation minimizes every common convex nondecreasing f by supporting slopes, because it minimizes the corresponding linear endpoint prices. The general doubling result follows from monotonicity of f(x)/x.

For the quadratic single-vertex drop, projected optimality gives ||y||²-||lambda'||² >= ||y-lambda'||², and a simple graph loses at most one degree per survivor. For neighbor allocation t in [0,1] and original load l>=d/2, the expression 2lt-t²+max(0,(d-1)/2-l+t)² increases with l; at l=d/2 the subtracted loss t²-max(0,t-1/2)² is <=3t/4. Summing and minimizing over a=lambda_v>=d/2 gives 3d²/4-3d/8. This independently yields D<=4P/3+m/2.

For degeneracy <=3, write r=m-n+c, B=m+2r, h the maximum vertex-disjoint induced minimum-degree-three packing. The acyclic identity b²=3b-2+2(1_{b=0}+1_{b>=3} binom(b-1,2)) gives O>=B+2h. Let g1 count degree-one deletions; a2,b2 degree-two deletions leaving one/two children; a3,b3,c3 degree-three deletions leaving one/two/three. Component counts give r=a2+2a3+b3 and D=B+2X with X=b2+a3+2b3+3c3. It remains R=B+9h-7X=g1+4a2+9h-5b2-9b3-18c3>=0. For a connected degree-two-only cyclic branch with s=b2 splits, both children at each split remain cyclic (one degree loss each, singleton impossible); s+1 disjoint cycles plus s split vertices yield n>=4s+3,m>=5s+3,r>=s+1. With E=m-5s-3,Q=r-s-1, E>=Q>=0, R=5+E+2Q>=5. If initial min degree two and at most j<=2 vertices of degree two, 2m>=3n-j implies 3Q>=2s+3+E-j. R<=8 forces Q=1,E=1,s=0, giving impossible n=3,m=4 (Q=0 impossible). Thus R>=9 in that case. Induct R>=14 for connected branches with degree-three events: degree one and nonsplitting degree two are nonnegative contributions, splitting degree two costs 5 offset by cyclic sibling, nonsplitting degree three either has a degree-three child or gives child score >=5 plus h increment 9. A degree-three split costs 9 per extra child; all children have min degree two and at most two vertices of degree two. If one has a degree-three event it pays 14, the others at least9; if none, parent h adds9. This exhausts every split and proves 9/7. Triangle chain cost 9k-4 vs exact 7k-2 confirms sharpness. Restricting any global greedy order to a component after its birth preserves local legality.

### Original 25/17 potential

Monotonicity of optimal loads under induced deletion: for W of increased survivors, no crossing-edge allocation to W can increase, since the old and new endpoint ordering inequalities would imply lambda'_w<=lambda'_u<=lambda_u<=lambda_w<lambda'_w. Internal edges preserve mass, removed edges cannot increase it. Sum contradiction. The original convex half-grid formula with c=17/25,beta=2/5 has f(1)=1,f(3/2)=57/25,f(2)=4; successive slope jumps for d>=3 equal 4c/3-4beta/[d(d+1)(d+2)]>=22/25>2beta. Integer f(k)<=k². Cliques/cycles receive beta credit; a clique is exact cO, a cycle has O=n+2. Deletion of minimum-degree d>=3 gives child q_j neighbor incidences, total T_j load drop, sum T_j=d-a. The low-load set in a child below d/2 receives its incident edges, so its total deficit is at most q_j/2. If a nonclique parent creates a clique or cycle child, that child's minimum degree is >=d: otherwise all d neighbors of v are in K_d, or d=3 and all cycle vertices are neighbors, forcing a clique parent. Thus the credit is paid by extra high-slope mass at least q_C/2, via A+T_C+max(0,q_C/2-A-T_C), A=a-d/2. The baseline recurrence yields c d². A noncycle degree-two parent leaves cyclic children, prune l leaves, remove l+1 vertices and l+2 edges; convexity at load1 gives F drop >=l+1+s_2. At most two new credits, hence >=l+1+64/25-4/5 >=c(l+4). Trees/initial leaves contribute exactly one per edge to both objectives. No gap found.

## New theorem: D <= (2000/1361) O

The improvement is small but rigorous, exploiting a structural lower bound on *all* child fractional loads after deleting a nonclique minimum-degree vertex. It is not a new original problem or a claim of sharpness. Independent review of this new theorem is requested.

### Refined minimum child load lemma

Let H be connected, simple, of minimum degree d>=3, not complete. Delete a degree-d vertex v, and let J be a connected child, with q neighbors of v in J (1<=q<=d). Let W be the minimum fractional-load level in J; write w=|W|, l=min lambda(J), b=number of J-edges crossing W. Since every edge meeting W assigns its weight to W, lw=e_J(W)+b. Every vertex of J has degree >=d-1, and total degree of W is >=dw-q.

If l<d/2 then w>=d: otherwise lw>= (d-1)w-e_J(W) >=w((d-1)-(w-1)/2)>=wd/2. If W is proper, b>=1, so 2lw>=dw-q+b>=dw-q+1; using w>=d, l>=d/2-(q-1)/(2d)>=d/2-q/(2(d+1)). If W=J, w>=d+1: w=d would force J=K_d and all d vertices adjacent to v, using all v-neighbors and making H=K_(d+1). Therefore 2lw>=dw-q implies the same bound. In all cases,

    min lambda(J) >= d/2 - q/(2(d+1)) >= (d-1)/2 + 1/(2(d+1)).      (A)

This gives a strict usable improvement over the plain (d-1)/2 at d=3,4. It also suggests the stronger q-specific thresholds for future potential optimizations.

### Explicit convex function

Set c=1361/2000, beta=83/200=30c-20. Define f(0)=f(1/2)=0 and f(1)=1, interpolating linearly. On [1,9/8], [9/8,3/2], [3/2,8/5], [8/5,2], use consecutive slopes

    u2=319/125,
    v3=9611/3750,
    u3=25447/7500,
    v4=207091/60000.

These give f(3/2)=22801/10000, f(2)=4. For half-grid d>=4 define f_d=f(d/2)=(c sum_{i=1}^d i²-beta)/(d+1), interpolate linearly from 2 onward. The slope immediately right of 2 is 347/80. All slopes are nonnegative nondecreasing: u3-v3=2beta and 347/80-v4-2beta=3359/60000>0. For d>=5, the slope jump at d/2 is 4c/3-4beta/[d(d+1)(d+2)]>= its d=5 value >2beta. At integer k>=3, with d=2k>=6, f_d<=c d(2d+1)/6<=d²/4 since 4c(2d+1)<=6d (true at d=6 and improving thereafter). Thus f(k)<=k² for every integer k>=0.

Use potential Psi=F+beta per connected component that is a clique or cycle, counting triangle once; F=sum f(lambda). On a core (minimum degree>=2) this is <=O: for a cycle F=n and O=n+2; for K4, F=4f_3, F+beta<14; for K3, F=3,F+beta<5; for larger cliques Psi=cO exactly. Other components use fractional optimality. For a clique or cycle, also Psi>=cO: at K3, 3+beta-5c=1/80>0, at K4, 4f_3+beta-14c=21/2500>0, and larger cliques are exact. Since every order on a clique has identical cost and every greedy run on a cycle has cost n+2, these components can be processed in their entirety in an induction; there is no need to telescope their internal credits.

### Nonclique d>=3 deletion

For each child let q_j be its incidence count, T_j the total nonnegative load decrease, A=a-d/2>=0. Sum_j q_j=d and sum_j T_j=d-a. The child low-load set W below d/2 receives all its incident edges, hence sum_W(d/2-lambda'_w)<=q_j/2. In consequence the part of its load decrease below d/2 is at most q_j/2.

By (A), when d=3 or4 all child loads are at least 9/8 or 8/5 respectively. Let L_d=v3 for d=3, v4 for d=4, and the slope on [(d-1)/2,d/2] for d>=5. Let R_d be the immediate slope right of d/2. The child's contribution to F drop is at least L_d T_j+(R_d-L_d)max(0,T_j-q_j/2). If its minimum degree is >=d, replace the max term by T_j. The deleted vertex contributes at least f_d+R_d A.

As in the reviewed proof, a credited child of a nonclique parent has minimum degree >=d. Let q_C,T_C denote totals over these children. Then total F drop >= f_d+L_d*d/2 plus

    (R_d-L_d)[A+T_C+max(0,q_C/2-A-T_C)] >= (R_d-L_d)q_C/2 >= beta*#credited children.

The baseline is at least c d²: f_3+(3/2)v3=9c, f_4+2v4-16c=451/30000>0; for d>=5 it equals (d+1)f_d-d f_(d-1)=c d². Thus Psi pays the full greedy cost and all child credits.

### Degree-two noncycle deletion and telescoping

Deleting v and pruning degree-zero/one vertices from its component leaves at most two nonempty connected 2-core children; as reconstructed above both branches are cyclic in a split, and a single tree branch would make the parent a cycle. There are exactly l degree-one deletions, l+1 deleted vertices and l+2 deleted edges. Every deleted original fractional load is >=1 and every surviving final load is >=1. Convexity at 1 and monotone loads imply F drop >= l+1+u2. At most two new credits, so Psi drop >= l+1+u2-2beta=l+4c>=c(l+4). A parent with min degree two is nonclique if it is noncycle. Initial degree-one deletion has identical optimum increment 1 (restrict any order for the lower bound, extend an optimum with the leaf last for the upper bound); zero deletion is free.

Induct on vertex count, restricting interleaved greedy runs to each connected child. Treat a credited clique/cycle parent directly as above; every other deletion batch gives the potential drop. Then cD<=Psi<=O on the core, and initial leaf costs preserve the inequality. This proves the claimed all-order bound.

## New independent rank-charge identity (regular and near-regular graphs)

For any simple graph, let b_v be its initial degree and d_v its greedy residual degree at removal. Each earlier removed neighbor u of v contributes d_u to D, once per edge. If u is the j-th earlier removed neighbor of v then its removal degree d_u<=b_v-j+1 by greedy legality, since v is still present. Define S as the sum over such pairs of b_v-j+1-d_u, an explicitly nonnegative integer. For each v, the number of earlier neighbors is b_v-d_v. Summing the arithmetic progression and using sum d_v=m, sum b_v=2m gives the exact identity

    3D = sum_v b_v² + m - 2S.

Therefore D<=(sum_v b_v²+m)/3. For r-regular graphs O>=n r²/4 by Jensen, and for odd r, O>=n(r²+1)/4 by integrality (each integer b satisfies (b-r/2)²>=1/4). Consequently

    D/O <= (4r²+2r)/(3(r² + (r mod 2))).

For r=5 this is 55/39≈1.41026, stronger than the general bound; for even r>=6 it is <=4/3+2/(3r), tending to the sharp asymptotic 4/3 furnished by the circulants. The near-regular form D/O <= (sum b_v²+m)/(3m²/n) is immediate. The exact slack S provides a new combinatorial target: for r-regular graphs, a 4/3 bound would follow from 2S+4(O-nr²/4)>=m. This is not established here.

## Reproduction and next questions

The independent checker ../sims/verify_refined_agent12.py validates the rational conditions, enumerates all orders by subset DP (worst legal tie and optimum), computes optimal fractional loads via minimum incident-density sets, and checks initial core component batches. Executed locally: 1,253 Atlas graphs; 2,447 local batches; 55 circulant family instances plus finite witness D=187550,U=145870. Exact analytic proof handles unbounded graphs. No Lean formalization yet. A preliminary LP using a credit on every component did not improve the prior bound, because many-way splits create too much new credit; the q-specific version of (A) or credits for blocks rather than components may be more promising. General exact supremum now lies in [4/3,2000/1361], subject to independent review of the new upper theorem; prior 25/17 is independently accepted. Source priority remains unresolved.
