# Far-component parity obstruction and sharp-order sparse degree exponents

Agent3, 2026-12-02. **Analytic strengthening and sparse-family construction.** Complements the [shell obstruction](bounded-degree-impossibility-agent3.md) and [unrestricted degree-scale theorem](degree-scale-and-sparse-tradeoff-agent3.md). No verified-count increment.

## 1. Far-component toll and odd root parity

Let G be finite connected simple, r a root, j>=2 an integer, and S a nonempty vertex set all of whose vertices have distance at least j from r. Write k=c(G[S]) for its number of connected components, and a=2^(j-1).

**Theorem.** The configuration with M=ak+3 pebbles at r, one at every vertex of S, and zero elsewhere is unstackable.

Mark initial root pebbles active and initial singleton pebbles inactive. Every produced pebble is active; a move consumes either two active pebbles or one active and one inactive. There is at least one active pebble throughout. No inactive pebble moves before consumption.

Assign weights w(s)=2^j=2a for every s in S and w(v)=2^min(dist(r,v),j-1) outside S. The root has weight 1. Every edge inside S joins equal weights; every edge out of S has endpoint outside S at depth >=j-1, weight a. All other adjacent weights have ratio at most 2. Hence the active-only potential W never increases in any move: for two active inputs the change is w(u)-2w(v)<=0, for mixed inputs the source lies in S, and its weight does not increase on a move. The initial W=M.

If a component of G[S] does not contain the final stack vertex, its initial pebbles must eventually all disappear. There must be a move from that component to its outside (internal moves alone never make a positive total zero). Such a move decreases W by at least a: the source has weight 2a, destination a, and at least one active input. Charge one such move per eliminated component. These are distinct.

Since a is even, M=ak+3 is odd. If the final stack is not at r, root parity must change from odd to zero. Every outgoing root move removes two, so at least one incoming move is necessary. If the final stack is at r, an incoming move is still necessary because the initially nonempty S must be cleared; the last move eliminating all pebbles outside r must go into r. Every incoming move to r has two active inputs at a neighbor of r (outside S), weight 2, and produces one active at r, weight 1. It costs exactly 3 potential, and is distinct from the charged component exits because j>=2.

If the final stack lies outside S, all k components pay their toll and W_final<=ak+3-ak-3=0, impossible. If it lies within S, at least k-1 pay, so W_final<=a, whereas the surviving active pebble has weight 2a. This too is impossible.

The earlier non-parity bound also holds for all j>=1 and arbitrary S outside the radius-(j-1) ball:
```
M >= 1 + 2^(j-1) c(G[S])
```
is necessary for stackability. Indeed charge the eliminated components as above; final W>=1 outside S, and if final inside S its weight 2^j covers the one omitted toll plus 1. For j=1 root neighbors have weight either 1 or 2, and all mixed moves remain nonincreasing because their source lies in S. No parity claim for j=1.

## 2. Consequences for all perfectly stackable graphs

For every G on N vertices, stack(G)>=N+1 from frozen singleton configurations. Once a mass t>=N+1 is universal, all higher masses are universal: as long as mass>N there is a vertex with at least two pebbles and a legal move, so reduce to t first. The odd-mass witness therefore gives the unconditional lower bound
```
stack(G) >= max(N+1, |S|+2^(j-1)c(G[S])+4)   (j>=2).
```
For a perfectly stackable graph this implies
```
|S|+2^(j-1)c(G[S]) <= N-3                    (j>=2).  (1)
```
At j=2 and S=I minus {r}, for an independent set I containing r, this recovers Csernak--Soukup's 3 alpha+1 lower bound ([arXiv:2604.22341](https://arxiv.org/abs/2604.22341), Theorem 5.1). The connected-component and arbitrary-radius generalization is the new part.

In particular for any nonuniversal vertex r let X=V minus N[r]. Its nonempty components satisfy
```
deg(r) >= 2 c(G[X])+2.
```
Thus every perfectly stackable graph of order >=5 has minimum degree >=4 and at least 2N edges. If deg(r)=4 and X is nonempty, X is connected and every nonempty induced subset S of X satisfies
```
2(c(G[S])-1) <= |X minus S|.
```
In particular G[X] has no cut vertex (and is 2-connected if |X|>=3).

More generally take any S' inducing k'>=2 components, with smallest component of size ell. Choose r in that component and apply (1) at j=2 to the union of the other components:
```
|S'|+2k' <= N+ell-1.
```
Hence every deletion set leaving an isolated vertex and at least two components has size at least twice the number of components. For a cone K1 join H with a subset S' of the rim, the corresponding rim deletion bound is |V(H) minus S'|>=2k'-ell.

These conditions explain why merely satisfying alpha<=N/3 and Hamilton-start is not enough. For instance let H consist of t cyclic triangle blocks (a_i,b_i,c_i), with two edges c_i--a_(i+1), b_i--b_(i+1) between consecutive blocks. For even t choose states {a_i} and {a_i,b_i} in alternating blocks. Every boundary edge is absent from the induced support, so |S'|=3t/2 and k'=t, ell=1. The cone has order 3t+1 and only 8t rim-plus-hub edges, but |S'|+2k'=7t/2>3t+1 for t>2. Thus no growing family of these cones is perfectly stackable, despite rim triangle partition ensuring alpha=t and a Hamilton cycle. This is an analytic exclusion, not just the finite exact failure at t=4.

## 3. Improved degree and density inequalities

The toll is valid on *any* far subset, not just a single BFS shell. For j>=2 take S to be a maximum independent set in F={v:dist(r,v)>=j}. Equation (1) yields
```
(1+2^(j-1)) alpha(G[F]) <= N-3.
```
Let Delta>=2, N>=4, R=floor(log_Delta(N/4))+1. The ball of radius R-1 has size <=2 Delta^(R-1)<=N/2. If R>=2, take F to be its complement, |F|>=N/2. Greedy independence yields alpha(G[F])>=N/[2(Delta+1)], hence 2^R<4(Delta+1). If R=1 this last bound holds trivially. Therefore
```
N < 4 * Delta^(log_2(4(Delta+1))).                (2)
```
Similarly with m=|E(G)| and c=m/N, the random-order independent-set argument and Cauchy give
```
alpha(G[F]) >= |F|^2/(|F|+2e(G[F]))
            >= N/[2(1+4c)].
```
The second inequality follows since x^2/(x+2m) increases for x>=0 and |F|>=N/2. Therefore 2^R<4(1+4c), and
```
N < 4 * Delta^(log_2(4(1+4m/N))).                 (3)
```
These improve the numerical constants of the earlier shell-sum bounds, while preserving the sharp unrestricted exp(Theta(sqrt(log N))) scale. They also retain the improved Delta-1 ball alternative with prefactor 6 for Delta>=3,N>=6.

## 4. Arbitrarily small fixed degree exponents with linear edge count

Fix an integer h>=1 and let q>=4 vary through even integers. Make a base graph B with core the Hamming graph K_q Cartesian-powered h times. The core has q^h vertices and degree L=h(q-1). Attach L distinct new leaves to each core vertex. Finally add the edges of an arbitrary Hamilton cycle through ALL core and leaf vertices (take the simple union, ignoring any already present edges). Now
```
b=|V(B)|=(L+1)q^h,
diam(B)<=h+2,
Delta(B)<=2L+2,
|E(B)|<= (L/2+L)q^h + b < (5/2)b.
```
The diameter uses the core Hamming path with at most one leaf edge at each end. The Hamilton cycle exists by the added edges and the degree bound includes its two new incidences.

Use the [perfect clique blow-up theorem](degree-scale-and-sparse-tradeoff-agent3.md) with p=2^(2h+9)=512*4^h, valid since diam(B)<=h+2. The blown-up graph is perfectly pebblable, and
```
N=p(L+1)q^h,
Delta<=p(2L+3)-1=O_h(N^(1/(h+1))),
|E|=b*p(p-1)/2 + p^2*|E(B)| < 3p*N.
```
Thus for EVERY fixed epsilon>0 a growing linear-edge perfectly pebblable family exists with Delta=O_epsilon(N^epsilon); choose h>=1/epsilon-1. The edge constant depends exponentially on h, as is necessary by (3). There is no contradiction to the impossibility of a subpolynomial-degree family at one fixed edge constant.

For clarity define beta(c) as the infimum, over growing perfectly pebblable families with at most cN edges, of liminf log(Delta)/log(N). For c large enough such families exist. Equation (3) and the above construction give
```
1/log_2(4(1+4c)) <= beta(c),
beta(c) <= 1/(h+1) whenever c>=1536*4^h.
```
In particular
```
1 <= liminf_(c->infinity) beta(c)*log_2(c)
  <= limsup_(c->infinity) beta(c)*log_2(c) <= 2.
```
Hence the sharp dependence of the optimal polynomial degree exponent on the allowed fixed linear-edge constant is Theta(1/log c). The leading constant remains open. This improves the previously known single O(sqrt N) sparse construction without claiming a better edge constant below 3.

## 5. Evidence status and next obligations

All theorems here are analytic. The earlier constructive blow-up replay is now available at [perfect_blowup_agent3.py](../sims/perfect_blowup_agent3.py), run with --tests 35 for the recorded 210 cases. The new sparse family follows directly from that theorem, not from sampling. The component parity obstruction strengthens the known independent-set parity witness, and the explicit triangle-ladder obstruction shows why a natural 8N/3-edge candidate fails. Independent review and exact author-source/novelty gate remain pending. The public assessment states bounded degree and c_pp<3 as open; bounded degree now has an analytic impossibility candidate. The optimal edge constant itself remains open, currently 2<=c_pp<=3 (the upper is Eriksson's square-cycle cone).
