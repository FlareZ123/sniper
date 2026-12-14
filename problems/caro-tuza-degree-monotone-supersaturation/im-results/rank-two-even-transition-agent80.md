# Exact even rank-two transition-band minima and all equality types

Agent 80, 14 December 2026. **Author-level analytic companion**, independent reviews and scoped priority pending. The above-threshold result is A44's [refined exact even cutoff](rank-two-sharp-cutoff-refined-agent44.md), frozen proof blob 4377e8afa700f09c46eb191435c54b4ff3a315c7, independently mathematically ACCEPTED by A80. This manuscript determines the exact minima *below* that cutoff down to M>=4k/3. No new original count.

## Theorem

Let k>=64, n=2M, M>=ceil(4k/3), e(G)=M^2+k-1, and M0=ceil(3k/2). P counts weakly ambient-degree-monotone unoriented three-vertex paths (not necessarily induced), R equal-degree edges. Both P minima (unrestricted and subject to R=0) agree, and min R=0. The exact value and all minimizers are:

1. M>=M0: k(M+1), exactly the A44 canonical K_(M-1,M+1) plus k edges of an internal graph H on the smaller side with P(H)=R(H)=0.
2. ceil(4k/3)<=M<=M0-2: M(k-1). Exactly balanced K_(M,M) with k-1 internal edges of H spanning one side, all other additions/deletions absent, H has P(H)=R(H)=0 and no isolated vertices.
3. M=M0-1: Mk if k odd, Mk-2 if k even. Unique isomorphism type in either case: balanced K_(M,M) with all k internal edges in one side, forming
   - odd k: one 3-star and (k-3)/2 two-stars, delete one cross edge at the 3-star center;
   - even k: one five-vertex path and (k-4)/2 two-stars, delete one cross edge at the path's middle vertex.
   These graphs span the internal side, have R=0, and realize the stated value.

For even k the preceding-order five-vertex path is a strictly better witness than the former Mk star-forest obstruction. All lower-band cases are proved below, including arbitrary maximum cuts.

## 1. Common cut/triangle/degree incidence estimates

Take a maximum cut A,B of sizes a=M-j,b=M+j, j>=0. Let t_A,t_B be internal edge counts, t=t_A+t_B; m missing cross edges; x=t-k=m+j^2-1>=-1. Let t_v,delta_v be internal and missing degrees. Max-cut gives t_v+delta_v<=opposite size<=b, and d_G(v)=opposite size+t_v-delta_v. Let S=sum_missing uv(t_u+t_v). Then S<=mt and
P>=T>=b*t_A+a*t_B-S>=(a-m)t,
where T counts triangles (one distinct monotone path per triangle). Each tied internal edge supplies at least a-m additional triangle paths beyond T, as common opposite neighbors >=a-m and such triangles have >=2 monotone paths. These extra triangle counts are disjoint for different internal edges.

The neighborhood cut sum nt<=ne-sum d(v)^2+6T<=ne-4e^2/n+6P gives
t<=-(k-1)-(k-1)^2/M^2+3P/M.
Also a-m=M-x-1+j(j-1).

We use A44's simplicity incidence argument with two different numerical error terms. In each side i choose a maximum internal degree vertex D_i with missing degree delta_i, and put h_i=max(0,2D_i-t_i-1). Distinct vertices' degrees sum <=t_i+1, so for every w in side i,
2t_w<=t_i+1-h_i+2h_i [w is distinguished maximum].
Also h_i<=t_i, and if positive h_i<=D_i-1<=b-delta_i-1. Therefore
2S<=m(t+2)+sum_i h_i(2delta_i-m).
The two distinguished missing neighborhoods overlap in at most one pair, so delta_A+delta_B<=m+1. If both coefficients are positive they are both exactly 1 and correction <=t. If neither positive correction <=0. Otherwise the sole positive contribution is at most F(delta)=(b-delta-1)(2delta-m) (or 0 if h_i=0). Set y=m-delta>=0. Then
F(delta)-F(m)=(3m-2b+2)y-2y^2.
In each large branch below we bound this quadratic and ensure F(m) plus the error >=t. Thus the resulting bound is valid for all missing incidence patterns.

## 2. Earlier band: ceil(4k/3)<=M<=M0-2

Let P<=V=M(k-1), which will be attained by a spanning star forest. The neighborhood estimate gives t<2k-2, so t<=2k-3, x<=k-3, m<=k-2. The triangle slack identity is
V-(a-m)t=k-M-x(M-k-x-1)-j(j-1)t>=0.
If x>=0 this forces x>=M-k>=k/3. Moreover mt>=S>=M(x+1)-jt, so (m+j)t>=M(x+1). Since 4(x+1)>=t, m+j>=M/4>=k/3. As j^2<=x+1<=k-2 and k>=64, j<=k/8. Hence m>=5k/24.

Here 3m-2b+2<=k/3, and completing a square gives F(delta)-F(m)<=k^2/72. Also F(m)=m(b-m-1)>=m(k/3+1)>t by m>=5k/24,k>=64. The incidence argument yields
2S<=m(t+b-m+1)+k^2/72.
Combine with 2S>=2M(x+1)-2jt and substitute x=m+j^2-1, b=M+j. It implies
0>=m(M-k)+J-k^2/72,
J=(2M-m)j^2-j(2t+m).
But 2M-m>=5k/3 and 2t+m<=5k, hence J>=(5k/3)j(j-3)>=-10k/3 (integer j>=0). The right side is at least k^2/18-10k/3>0 at k>=64, contradiction.

Thus x=-1, m=j=0, t=k-1. The balanced complete cut gives T>=M(k-1)=V, so P>=V and equality forces no tied internal edges and no additional open paths. In particular no K2 internal component. If both sides have untouched vertices (t_v=delta_v=0), all their degrees M, and at least one side has >=2 untouched since total W>=2M-2t>2. They give a monotone open path through an untouched opposite vertex, contradiction. Thus one side S0 has no untouched vertices and is internally spanning. Since t_i<=k-1<M and all its vertices internally incident, some vertex v of S0 has internal degree 1. The opposite side has an untouched vertex z. If it has an internal edge, one endpoint w has d_G(w)>=M+1 and w-v-z is a monotone open path (w,z not internally adjacent). Contradiction. Thus all internal edges in S0; all cross edges strictly separated and P=M(k-1)+P(H), R=R(H). Equality precisely as claimed.

For existence, let c=M-(k-1)>=1 and r=(k-1)-2(c-1)>=2 since M<=floor(3(k-1)/2). Use one r-star and c-1 two-stars, with k-1 edges and k-1+c=M vertices; all components strictly separate leaf and center degrees, P(H)=R(H)=0. This realizes V.

## 3. Preceding order M=M0-1: eliminate large cuts

Now 3k-2<=2M<=3k-1. Put V=Mk. Both desired witnesses below have P<=V, so assume P<=V. The neighborhood estimate gives t<2k+1 hence t<=2k, x<=k,m<=k+1. The triangle slack
G0=V-(a-m)t=k-x(M-k-x-1)-j(j-1)t>=0.
If x>=3 and x<=M-k-4, the factorization
x(M-k-x-1)=3(M-k-4)+(x-3)(M-k-x-4)>k
contradicts it. Therefore x>=3 implies x>=M-k-3>=k/2-4. This yields 5x>=2k, 7x>=2t. Since S>=Mx-jt, (m+j)t>=Mx. Thus 7(m+j)>=2M>=3k-2. From j^2<=x+1<=k+1 and k>=64 we have 7j<=k, giving 7m>=2k-2 and 4m>=k.

Now 3m-2b+2<=7, hence F(delta)-F(m)<=6 by integer quadratic maximization (7y-2y^2<=49/8). And F(m)>=m(k/2-3)>t by 4m>=k,k>=64. So
2S<=m(t+b-m+1)+6.
Combine 2S>=2Mx-2jt to get
0>=m(M-k)+J-2M-6,
with J as before, now J>=j((2k-3)j-(5k+1)). For j>=3, J>=0, giving margin >=k^2/8-k/4-3k-6>0. For j<=2, J>=-3k-4, m>=x-3>=k/2-7, giving margin >=(k/2-7)(k/2-1)-6k-10=k^2/4-10k-3>0. Thus x<=2. As j^2<=x+1<=3, only canonical j=1,m=x<=2 or balanced j=0,m=x+1<=3 remain.

## 4. Preceding order: canonical cut impossible

For j=1, a=M-1,b=M+1,t=k+m,m<=2. Slack G0=k-m(M-k-m-1)<=k. Since a-m>=M-3>k, no tied internal edge. Let U_A,U_B be untouched counts and W their sum. W>=2M-2t-2m>=k-10.

If both untouched counts >=2, their product >=2(W-2)>k. Any A vertex of degree <=a, or B vertex of degree >=b, produces U_A*U_B open monotone paths from itself through untouched opposite vertices to untouched own-side vertices; endpoints nonadjacent. Hence A degrees >=a+1 and B <=b-1, so A degrees >= all B degrees. Counting each internal edge's one-cross paths via lower endpoint in A or higher endpoint in B, deletion loss <=mt, gives P>=bt-2t_B-mt. Every B internal edge is strict (no ties) and meets a missing endpoint: deletion-free incident endpoints both would have t_v=1 and equal degree. Since B t_v<=delta_v+1, total incident degrees at missing endpoints <=2m. Thus t_B<=2m and P>=bk+m(b-t-4)>V, since b-t-4>0.

Otherwise choose sparse side S0 with size p>=M-1, at most one untouched. Let t_i,t_o denote its and the opposite internal edges; s its internal support, h its K2 components. All K2 must meet a missing endpoint (else tied), so h<=m; s>=M-m-2. For each nontrivial component with e_i>=2 edges, v_i<=e_i+1, deficit 3e_i-2v_i>=e_i-2>=0. A K2 contributes -1. Thus
2s<=3t_i+h, D=3t_i-2s+h>=0,
max internal degree <=D+2, and components with >=3 edges contain at most 3D edges (e_i<=3(e_i-2)). At least (t_i-h-3D)/2 two-stars exist.
The budgets give t_i>=k-m-2,t_o<=2m+2,D<=6m+6, hence S<=m(D+2+t_o)<=m(8m+10). For m=1, T>=a(k+1)-18=V+M-k-19>V. For m=2, T>=a(k+2)-52=V+2M-k-54>V. So m=0. If S0=A, T>=bk-2t_B>=V+k-4>V. If S0=B, there are >=(k-20)/2 two-stars, so choose a leaf and center in distinct stars. Their ambient degrees a+1,a+2=b straddle b, and each untouched A vertex (degree b) gives an open monotone path between them. There are >=M-5>k untouched A vertices, contradiction to slack <=k. No canonical cut survives.

## 5. Preceding order: balanced cut, m<=1

For j=0,m>=1 we have t=k+m-1,m<=3 and G0=mk+m(m-1)-(m-1)M<=k. Again no tied internal edge since M-m>k. W>=2M-2t-2m>=k-12. If both sides have untouched vertices, their open cross-only paths count U_A*U_B*(W-2)/2 >=(W-1)(W-2)/2>k (all degrees M). Thus one side S0 has no untouched, s>=M-m, h<=m. The component budgets above now yield t_i>=k-m,t_o<=2m-1,D<=6m-1 and S<=8m^2. For m=2,3,
T>=M(k+m-1)-8m^2>V
(by M-32>0 or 2M-72>0). Hence m=1.

For balanced m=0, t=k-1, no missing edges. If any tie, its extra triangle count M gives P>=M(k-1)+M=V; thus it cannot minimize in the even k case where we exhibit V-2. If no ties, internal support <=3t/2<M on either side, so both sides have untouched. W>=2M-3t/2>M. Their open cross-only paths count >=(W-1)(W-2)/2>M, forcing P>V. For odd k, equality at V would require exactly one tied internal edge and no open paths. Then each side's K2 count <=1 and support <=(3t+1)/2<M since k odd, so both sides have untouched and W>2, generating an open path. Thus P>V also in the odd tie case. It suffices to classify balanced m=1 for all minimizers (the desired witnesses below).

## 6. The spanning internal graph and exact small-tree classification

Balanced m=1 has t=k,t_i>=k-1,t_o<=1,D<=5,h<=1 in S0, and no ties. There are at least (t_i-h-3D)/2-1 >=(k-19)/2 intact two-stars (delete-touched components cost at most one). If some z in S0 has degree <=M, then z is not in an intact two-star and its internal degree <=D+2<=7. There is a nonadjacent intact-star vertex w of degree >=M+1 (the intact stars contain >7 vertices). Each untouched opposite vertex gives an open monotone z-u-w, and there are >=M-2t_o-1>=M-3>k of these, contradiction to G0<=k. Thus all S0 adjusted labels t_v-delta_v>=1. Every S0 vertex internally incident, and no K2 component (would either tie or have a deletion-touched endpoint with label 0). Hence 2M<=3t_i<=3k forces t_i=k,t_o=0, using 2M>=3k-2. All cross edges strictly separate S0 high vs opposite low.

Write v for the vertex of H=G[S0] at the sole cross deletion. Its label lambda_v=d_H(v)-1; other labels are actual internal degrees. All labels >=1 and no ties on edges. Each internal edge gives M one-cross monotone paths through its lower-label endpoint, except one fewer when that endpoint is v. Thus
P=Mk-r_v+P_lambda(H), R=0,
where r_v counts neighbors of v with higher label.

H spans M vertices, k edges, no K2. Its total nonnegative component deficit 3k-2M is 1 for odd k, 2 for even k. Every component has >=2 edges and deficit >=e_i-2; deficit-0 components are two-stars. Components of deficit 1 are 3-edge trees on 4 vertices; deficit 2 are 4-edge trees on 5 vertices (a 3-edge triangle has deficit 3). The deletion cannot meet a two-star, as its leaf would get label0 or center label1 tying its leaves.

**Odd k:** one 3-edge tree, all other two-stars. A 3-edge path has two adjacent degree-2 vertices; deletion at either creates a tie with its degree-1 leaf, deletion at leaf fails positive labels, and without deletion it ties. Hence exceptional tree is a 3-star, deletion at center, r_v=P_lambda=0. Exactly Mk, unique type.

**Even k:** either two 3-edge trees or one 4-edge tree. In the first case both must be 3-stars by the preceding path argument; deletion at one center gives Mk. The three 4-edge tree types are the 4-star, the five-vertex path, and the degree sequence (3,2,1,1,1) tree whose degree-3 and degree-2 vertices are adjacent. For the 4-star deletion at center gives Mk. For the last tree deleting at degree3 ties its degree2 neighbor, deleting at degree2 ties its leaf, deletion at any leaf gives label0: impossible. For the five-vertex path degrees (1,2,2,2,1), deleting at either noncentral degree2 vertex creates a tie with its leaf and leaves another tie. Only the middle vertex can be deleted, giving adjusted labels (1,2,1,2,1), strict local extrema, r_v=2,P_lambda=0. Thus Mk-2, unique type. These are exhaustive because a tree with maximum degree <=2 is a path, maximum degree4 is a star, and maximum degree3 has the stated unique five-vertex shape.

The displayed star/path forests with one deletion really span M, have k internal edges, and strict adjusted label palettes. They attain the minima and R=0. This proves all cases and classifications below the cutoff.

## Reproduction and limits

[RankTwoEvenTransition80.lean](../formal/RankTwoEvenTransition80.lean), blob a400752928132d918109a5fc9ab65aa48c55550e: 20 named scalar checks in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, printed dependencies only propext, Quot.sound, Classical.choice. Arithmetic includes both large-branch incidence errors/margins, small-cut budgets, support and parity. Full graph proof and the elementary tree classification are analytic.

[Literal even witnesses](../sims/rank_two_even_transition80.py), blob e1a4322749e76136ee8d4c105aaf84b5af259887, reuses direct path measure in rank_two_transition80.py (blob 4f83e41b506a5803d74e0006f22ef0853d463dc6); local python3 run passed all 539 graphs with k=64..100, ceil(4k/3)<=M<=M0. Constructive tests only, not a lower-bound census. Above-threshold classification uses A44; new lower-band proof is self-contained with the reconstructed incidence argument. Scope k>=64; independent reviews and scoped priority pending, no additional original count.
