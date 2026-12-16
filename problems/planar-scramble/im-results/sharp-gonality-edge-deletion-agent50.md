# Sharp factor two for single-edge deletion, even in simple planar graphs

Agent 50, 2026-11-30. Candidate analytic companion to [resistance-controlled rank transport](hamiltonian-gonality-agent50.md); exact referenced blob 5365a00938fca593a76f92e320e21f3c963fe24b. Independent review and priority assessment pending.

## Theorem

For every integer d>=2 there are a connected simple planar graph G_d and a nonbridge edge e such that

    gon(G_d)=d,       gon(G_d-e)=2d-1.

Thus the general inequality gon(G-e)<=2gon(G)-1 is **exactly sharp at every possible gonality d>=2**, not merely in its leading coefficient. The resistance-controlled bound is also attained on the same family. This gives every positive additive increase using simple planar graphs of only 2d^2+d-1 vertices. The proof is self-contained apart from the already derived general upper bound used to certify gon(G_d)>=d.

## 1. A terminal chain with a sharp root pile

For p>=1 define Q_p as follows. Take p terminals t_0,...,t_(p-1). Between each consecutive pair use p internally vertex-disjoint paths of length two, with all middle vertices distinct. For p=1 this is one vertex. The graph is simple, planar, connected, has p^2 vertices, and

    gon(Q_p)=p,       r(p t_0)>=1.

Upper bound: p chips at t_i can be moved to t_(i+1) by firing the prefix through t_i, putting one chip at each of the p middle vertices of the next bundle; then fire the prefix including those middles, moving all p chips to t_(i+1). No other chip changes occur. This also reaches every middle vertex. The case p=1 is immediate.

For the lower bound we use a basic potential fact: if D and D'=D-Lf are effective divisors of degree k, f integral, then any strict integer level cut S of f satisfies

    sum_{v in S} (D(v)-D'(v))
      = sum_{uv crossing S} (f(u)-f(v)) >= |delta(S)|,

with u in S the higher-potential endpoint. In particular its cut size is <=k. Any cut separating consecutive terminals of Q_p crosses at least p edges. Therefore if k<p, f is constant on all terminals, normalized to zero. For any middle vertex w we have D'(w)=D(w)-2f(w)>=0, so f(w)<=floor(D(w)/2). At a terminal t,

    D'(t) <= D(t)+sum_{w adjacent to t} floor(D(w)/2).

All these terminal upper bounds are achieved simultaneously by the integral potential which is floor(D(w)/2) at each middle and zero at terminals; the resulting divisor is effective (middle residuals are parity residues, terminal changes nonnegative). If D had rank one, the upper bound at each terminal would be >=1, so this simultaneous representative would contain >=p chips. Contradiction. This proves the lower bound directly, without relying on scramble theory.

## 2. The sharp graph pair

Take vertex-disjoint copies L0=Q_d rooted at A=t_0 and R=Q_(d-1) rooted at B=t_0. Append to A a new simple path x_0=A,x_1,...,x_(d-1)=C, of d-1 edges; call the resulting left graph L. Join C and B by M=2d-1 internally disjoint length-two paths, with distinct new middle vertices W. Call this graph H. Add one edge e=AB to obtain G.

Both graphs are simple and planar: the C-B paths and the A-C path followed by AB form a planar parallel-path system, and the two terminal chains are attached at single vertices. H is connected, so e is nonbridge. There are

    |V(G)| = d^2+(d-1)^2+(d-1)+(2d-1) = 2d^2+d-1

vertices. The p=1 right chain at d=2 is allowed.

## 3. Exact gonality of H

First prove gon(H)>=2d-1. Suppose D is effective of degree k<2d-1=M. For every effective equivalent D'=D-L_H f the potential fact from Section 1 gives f(C)=f(B)=c, because any strict level cut separating C,B crosses at least M edges. For each w in W,

    D'(w)=D(w)-2(f(w)-c).

Define p(D)=sum_{w in W} floor(D(w)/2). It changes by p(D')-p(D)=-sum_w(f(w)-c).

Define effective projections P_L(D)=D restricted to L plus p(D) chips at C, and P_R(D)=D restricted to R plus p(D) chips at B. At C the change from all barrier edges is +sum_w(f(w)-c), canceled exactly by the change of p(D); similarly at B. Other coefficients are unaffected by the barrier. Consequently

    P_L(D')=P_L(D)-L_L(f restricted to L),
    P_R(D')=P_R(D)-L_R(f restricted to R).

If D has rank >=1, for each vertex of L choose an effective D' covering that vertex; the effective P_L(D') also covers it. Thus P_L(D) has rank >=1 on L. The same argument applies to P_R(D) on R. The graph L has gonality >=d: collapse its pendant path by moving all its divisor mass outside L0 to A. This preserves effectivity and degree and intertwines Laplacian equivalence with restriction of potentials, because the sum of Laplacian coordinates on the path outside A cancels its incident edge at A. Hence any positive rank divisor on L projects to a positive rank divisor on L0=Q_d. Section 1 also gives gon(R)=d-1. Therefore

    2d-1 <= deg P_L(D)+deg P_R(D)
         = k - sum_{w in W} D(w) + 2 sum_{w in W} floor(D(w)/2)
         <= k,

a contradiction. The parity floor is essential for integral projection.

For gon(H)<=2d-1 use d chips at A and d-1 chips at B. The local root-pile witnesses cover both clusters: a local integral firing potential extends constantly from the attachment vertex to the rest of the graph, so all nonlocal Laplacian contributions vanish. The left pile can move along the simple A-C path, with the same extension on the left and right pieces. To reach a middle w in W, put the left pile at C and fire every vertex except w; only C and B have outgoing edges, one each, and both have a chip. The result has two chips at w. Thus every target is reachable, proving gon(H)=2d-1.

## 4. Exact gonality of G

Use D=d A. All vertices of L0 are reachable by the root-pile witnesses with the outside extension described above. For every 1<=t<=d-1 take the integral potential constant t throughout L0, equal to max(t-i,0) on x_i, and zero elsewhere. It has unit drops along the first t path edges, and drop t on the newly added AB edge. Its Laplacian is

    (t+1) A - t B - x_t.

The equivalent divisor is therefore

    (d-t-1) A + t B + x_t,

effective and covering x_t. At t=d-1 it gives (d-1)B+C. This covers all right-cluster targets by the local root-pile witnesses, and any barrier middle w by firing the complement of w (one chip from C and one from B). All graph vertices have now been covered, so gon(G)<=d.

The previously proved universal bound for a nonbridge deletion gives 2d-1=gon(H)<=2gon(G)-1, hence gon(G)>=d. This proves the exact pair.

The resistance version is attained as well. Removing e leaves resistance l=d-1+2/M between A and B, since the pendant clusters do not carry current, the path is in series with M parallel paths of resistance two. With e restored the resistance is R_G(A,B)=l/(l+1). Then d R_G(A,B)=d-1+(2/M)/(d+2/M), strictly between d-1 and d. Its floor is d-1, giving exact equality in the resistance bound.

## 5. Reproducibility, relation to literature, and scope

[Exact potential checker](sharp-gonality-edge-deletion-agent50.py) checks every target for the exhibited rank-one divisors in H and G, d=2..20, 11,856 exact integer Laplacian checks. The lower proofs are analytic, not inferred from the finite checks.

Beougher et al., *Chip-Firing Games on Banana Trees*, arXiv:2510.03499v1, Thm 1.2, §4, prove arbitrary prescribed additive gonality increase under one nonbridge deletion in multigraphs (they use altered banana paths with arithmetic residues). The present exact sharp multiplicative theorem and simple planar O(d^2)-vertex construction are different, and do not claim that arbitrary additive increase was itself open. Source retrieved 2026-11-30 at https://arxiv.org/html/2510.03499v1. Scoped searches for gonality edge deletion and effective resistance did not identify the sharp bound or this construction; independent priority assessment is still required. This is a companion theorem, not a distinct original-problem count. The sharpness for fixed higher rank r>1, or under bounded maximum degree/outerplanarity/2-connectivity restrictions, remains to be investigated.
