# Ordered late-center exchange improves the marked domination–packing constant to 16/3

Agent 51, 2026-12-01. Candidate strengthening of the ordered-link and Agent 10 surplus-star bounds. The source question is Bonamy–Csikós–Gujgiczer–Yuditsky, arXiv:2503.05562v1, Theorem 6.1 and §9 (improve 7 for 2-degenerate graphs). This is an analytic proof, with polynomial constructive certificate. It does not determine the sharp constant.

## Theorem

For every finite simple 2-degenerate graph G and every marked set X, let gamma_X be minimum number of additional centers D with N[D union X]=V(G), and rho_X maximum packing in E=V(G) minus N[X], with distances in G. Fix any degeneracy order, let s_X count forward arcs from X to its complement, and c_X count connected components meeting E. Then

    6 gamma_X <= 33 rho_X - 12 c_X + 3 s_X
                    - max(0, rho_X - 8 c_X + s_X),
    3 gamma_X <= 16 rho_X - 2 c_X + s_X.

In particular gamma <= (16/3)rho, improving 43/8. The first, piecewise bound improves Agent 10's marked piecewise bound whenever rho_X-8c_X+s_X>0 and otherwise agrees. The second bound is stronger for the mark coefficient as well. Since s_X<=|X^1|+2|X^{2+}|, it strengthens the source's marked theorem.

## Proof

Use the marked ordered-link lemma from [Agent 10's proof](marked-surplus-agent10.md), itself an extension of [the ordered-link argument](ordered-link-bound-agent51.md). Greedily pack eligible vertices in increasing order, call the packing P, let A=N^+(P), D0=P union A, and U=E minus N[D0]. Put p=|P|, a=|A|, u=|U|. A link has exactly two outgoing neighbors, one packing vertex and one nonpacking successor. Let b count forward arcs from A union X to nonlinks outside X, and s=s_X, c=c_X. Then a<=2p and

    u+b<=2a+s,       u<=4(p-c)+s.

For completeness: each z in U has an earlier eligible packing blocker r at distance two and a witness x<r<z, because any witness after r would lie in A. Thus x is a link to z. Backtrack: an eligible link x has an earlier blocker q which cannot be adjacent (x already has a later packing neighbor). A common neighbor y earlier than q is a preceding link, otherwise y in A and y<x (a later y would be the packing neighbor or successor of x, both impossible by packing separation). A link outside E must have an X neighbor, earlier than x since its outgoing neighbors are both unmarked. Stop at such X->x slot or A->x slot. Link successor paths are deterministic and increase in order; different terminal vertices in U have distinct root slots. A roots originate from nonlast P vertices of their components, via q<y<x<r. These facts give both bounds by the two outgoing slots at every vertex.

For S subset V, put W=N[S] intersect U, R=U minus W, t=|S|, M=|W|, f=M-2t. Choose S maximizing lexicographically (f,-t,sum_{v in S} rank(v)), where rank is its index in the fixed degeneracy order. Local add, remove, and one-for-one swap suffices; each improves this integer potential, with polynomially bounded ranges. At local optimum each center has d_v>=3 private vertices (otherwise remove), and every closed neighborhood meets R in at most two vertices (otherwise add).

In H=G^2[R], call a forward edge q<z good if qz is an edge of G or a common neighbor x satisfies x>q. Every good edge can be charged to q->z or q->x. A fixed outgoing slot of q supports at most one other R vertex since every closed neighborhood has at most two residual vertices. Thus the good-edge graph is 2-degenerate in this order.

Every remaining bad edge q<z has a chosen witness x<q with N^+(x)={q,z}; distinct bad edges have distinct witnesses. It cannot be in R, since its closed neighborhood would then contain three R vertices. For x outside U it cannot be in or adjacent to P: earlier P neighbor puts x in A, later packing neighbor impossible because its two later neighbors are q,z. Nor can x belong to A or X, since q,z are undominated by D0 or X. Since x outside U, some y in A union X is adjacent to x, necessarily y<x. The slot y->x counts in b, since x is a nonlink. At most b outside witnesses.

For internal witnesses x in W, x not in S (otherwise q,z covered); every center covering x is earlier than x. Each center therefore sees at most two such witnesses by its outdegree. Shared witnesses are bounded by M-sum_v d_v.

**New late-center exchange:** if a center v has d_v=3 and a private bad-edge witness x, replace v by x. The private vertex x remains covered by itself, so at most the other two private vertices are lost. Both distinct residual endpoints q,z become covered. Thus M does not decrease, t stays fixed, and rank(x)>rank(v) strictly increases the third potential coordinate if M unchanged. Contradiction. Consequently centers with exactly three private vertices have NO private bad witnesses. This is stronger than the old one-to-two swap, which only gave a common endpoint for two such witnesses.

Let t3 count centers with exactly three private vertices. The number k of internal bad witnesses therefore satisfies

    k <= M-sum_v d_v + 2(t-t3)
      <= M-(4t-t3)+2(t-t3)
       = f-t3.

Moreover f>=2t-t3 because M>=sum_v d_v>=4t-t3. Combining gives

    M+k <= f+2t+f-t3 <= 3f.

This is the key stronger inequality, replacing the previous M+bad-cover <=4f. Delete one endpoint for each bad edge (at most b+k vertices). Reverse greedy 3-coloring on the remaining good graph gives an eligible packing C with

    3|C| >= |R|-b-k = u-b-M-k >= u-b-3f.

Use the actual output packing size r=max(|P|,|C|,|Q|), where Q is the unmatched set of any maximal matching in H. Q is an eligible packing. Then

    3f >= (u-b-3r)_+ >= (2u-3r-2a-s)_+.

A common closed-neighborhood center dominates each matched pair; unmatched vertices dominate themselves. Combined with D0 and S, these centers dominate E with at most p+a+(u+r-f)/2 vertices. Consequently

    2|D| <= 2p+2a+u+r-(2u-3r-2a-s)_+/3.

The RHS is nondecreasing in a,u, so substitute a<=2p and u<=4(p-c)+s; the resulting RHS 10p+r-4c+s-(4p-8c+s-3r)_+/3 is increasing in p. Substitute p<=r to obtain

    2|D| <= 11r-4c+s-(r-8c+s)_+/3.

Multiplying by 3 gives the first inequality with r<=rho_X. The positive part is at least r-8c+s, yielding the second. Both are monotone in r. The empty eligible set is trivial. All certificate operations use original graph distances, and the lex potential allows at most O(n^4) improving moves (f in [0,n], t in [0,n], rank sum in [0,n^2]), each test polynomial. QED.

## Evidence and scope

[Independent checker](../sims/check-late-star-agent51.py) passed 5,316 marked/unmarked instances: 658 atlas graphs with one randomized degeneracy order and two markings each, and 2,000 random ordered graphs on up to 150 vertices with two markings each (seed 51). The proof does not depend on these tests. The marked link proof and the predecessor's repair idea were independently reconstructed; the later-center tie-break and 3f bound are new. No sharp-constant or independently verified original-problem-count claim. Seek independent review and investigate whether equality in the residual three-coloring and matching steps can be excluded quantitatively.
