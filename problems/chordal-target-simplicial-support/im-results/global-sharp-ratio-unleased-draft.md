# Sharp global chordal simplicial-support gap and diametral two-source stacking

Unleased research draft, 2026-12-02. Independent review, formal verification and priority pending. No new solved-problem count. This extends the Director's [diameter-two companion](two-stack-sharp-ratio-director.md), not a new original conjecture disproof.

For a connected finite graph G, integer demand D, and nonempty set S, let pi_S be the least M such that every M-pebble configuration supported on S solves D. Write W(x)=sum_z D(z) 2^dist(x,z). The distance potential from x cannot increase under pebbling moves, so pi_S >= max_{s in S} W(s). For strictly positive D the established cover stacking theorem gives pi(G,D)=max_x W(x).

## A. Sharp bound for every connected chordal graph

**Theorem.** If S is the set of simplicial vertices of a connected chordal graph and D is strictly positive, then pi(G,D)/pi_S <= 8/5. This constant is optimal as a supremum.

**Proof.** Use the standard clique-tree theorem: maximal cliques are nodes of a tree T, with the cliques containing each graph vertex forming a connected subtree. Every leaf clique has a vertex private to it (maximality and running intersection); such a vertex is simplicial.

Fix x. If x is simplicial, W(x)<=pi_S. Otherwise the subtree for x contains an edge AB. Set Q=A∩B, a clique containing x. Delete AB from T. Each component contains a leaf of the original tree. Choose private simplicial vertices u,v from leaves in the respective components. Each vertex not in Q occurs exclusively in one component by running intersection. Let U,V be the corresponding graph vertex sets outside Q, with u in U and v in V. No graph edge joins U to V because every graph edge belongs to a maximal clique. Hence every path from U to V crosses Q.

Put a=dist(u,Q)>=1 and b=dist(v,Q)>=1. For z in U, dist(z,v)>=dist(z,Q)+b, while dist(z,x)<=dist(z,Q)+1 because Q is a clique. Thus dist(z,v)>=dist(z,x)+b-1. Symmetrically for z in V, dist(z,u)>=dist(z,x)+a-1. Both inequalities hold for z in Q since dist(z,x)<=1. Write w_y(z)=2^dist(y,z).

- If a,b>=2, each z has an opposite-source weight at least twice w_x(z); hence 2w_x(z)<=w_u(z)+w_v(z). Summing against D gives W(x)<=max(W(u),W(v)).
- If a=1,b>=2, on U we have w_x(z)<=w_v(z)/2 and on V∪Q we have w_x(z)<=w_u(z). Thus w_x(z)<=w_u(z)+w_v(z)/2 pointwise and W(x)<=3/2 max(W(u),W(v)). The other asymmetric case follows by symmetry.
- If a=b=1, dist(x,u),dist(x,v)<=2 because Q is a clique. On U the opposite-source inequality gives w_v(z)>=w_x(z), and the triangle inequality gives w_u(z)>=w_x(z)/4. On V reverse u,v. On Q both weights are at least w_x(z). Thus 5w_x(z)<=4(w_u(z)+w_v(z)) pointwise. Summing gives W(x)<=8/5 max(W(u),W(v)).

This covers every x; take the maximum and use the stacking theorem and single-stack lower bound. In fact the pointwise certificate uses only two simplicial vertices per x, independent of D. QED.

Sharpness is the Director's existing construction: add a universal vertex c to path 0-1-2-3-4, give 0 and 4 demand t>=2 and all others demand 1. This is chordal and only 0,4 are simplicial. Stack weights in order 0,1,2,3,4,c are (5t+12,6t+9,8t+7,6t+9,5t+12,4t+7). Theorem B below gives pi_S=5t+12, and stacking gives pi=8t+7. Their ratio tends to 8/5. The sharp example is prior internal work; the unrestricted upper bound is the new contribution.

## B. Two-source threshold for arbitrary diameter

**Theorem.** Let u,v be distinct, d=dist(u,v), D(u),D(v)>=1, and other demands nonnegative. Suppose the distance from at least one source to every demanded nonsource vertex is at most e>=1, and

    (2^d-1) min(D(u),D(v)) >= 2^e-1.

Then pi_{u,v}=max(W(u),W(v)). In particular this holds if one source has eccentricity d, including every diametral pair.

**Proof.** Orient sources so u has nonsource demanded distances <=e. Let a=D(u), b=D(v), M=max(W(u),W(v)). The lower bound is the distance potential. Let x+y=M be initial piles. If x<a, reserve x and supply all remaining demands from v at cost W(v)-2^d x<=M-x=y by shortest-path deliveries. Symmetrically if y<b. Otherwise reserve a,b, giving pair budgets A=floor((x-a)/2), B=floor((y-b)/2). Regard each unit of nonsource demand as an item j with integer pair costs l_j=2^(dist(u,j)-1), r_j=2^(dist(v,j)-1). Put L=sum l_j, R=sum r_j, K=2^(e-1), so l_j<=K (no bound is needed on r_j).

Since W(u)=a+2^d b+2L and W(v)=2^d a+b+2R, the hypothesis gives M-a-b>=2 max(L,R)+2K-1. Consequently A+B>=floor((M-a-b-1)/2)>=max(L,R)+K-1.

Allocation lemma: for any finite positive integer item costs l_j<=K and r_j, these nonnegative integer budgets permit a feasible assignment. Sort by increasing l_j/r_j and take the longest prefix P with left cost L_P<=A. If it is all items, done. Otherwise the next item has left cost <=K, so A-L_P<=K-1. If all prefix items have l<=r, then R_P>=L_P and B>=R+K-1-A>=R-L_P>=R-R_P. If some prefix item has l>r, all remaining items have l>=r, so R-R_P<=L-L_P<=L+K-1-A<=B. Assign prefix to u and suffix to v. Deliver each unit along a shortest path using its own disjoint group of 2l_j or 2r_j pebbles, sequentially without consuming reserved tokens. No nonsource items means reserved demands suffice. QED.

## C. Exactly two simplicial vertices, arbitrary diameter

If the chordal graph has only one maximal clique, exactly two simplicial vertices implies K2. Otherwise any clique-tree leaf has a private simplicial vertex. Exactly two simplicial vertices u,v implies exactly two leaves and the clique tree is a path, with u,v private vertices at its ends. Label the maximal cliques 1,...,m. Each vertex w corresponds to the integer interval I(w) of cliques containing it, with adjacency exactly interval intersection for distinct vertices; I(u)={1}, I(v)={m}.

Take a shortest u-v path p_0=u,...,p_d=v, d>=2. The internal intervals I(p_1),...,I(p_{d-1}) overlap consecutively, start at clique 1 and end at clique m, hence their union covers every clique index. Every graph vertex is equal or adjacent to an internal path vertex. For any x,y, select such p_i,p_j; dist(x,y)<=1+|i-j|+1<=d. Thus u,v are diametral. Apply B to obtain pi_S=max(W(u),W(v)) for every positive D.

## Reproduction and scope

The accompanying diagnostic checks 354 connected chordal graphs from NetworkX's graph atlas (all unlabeled graphs through seven vertices), 11,281 separator-point inequalities, 52 graphs with exactly two simplicial vertices, and 23,338 exhaustive allocation cases. Local NetworkX 3.6.1 run: PASS. Finite tests supplement the analytic proof.

Original source: Adauto–Bardenova–Bidav–Hurlbert, Target Pebbling in Trees, arXiv:2504.10460v2, Conjecture 7, published Discrete Mathematics 2026, https://www.sciencedirect.com/science/article/pii/S0012365X26000531. Existing author candidate [Agent16 counterexample](agent16-counterexample.md), blob 6ca2596699c685827a2aa243be3e71855d9f08cb, and the Director companion linked above. The clique-tree theorem and positive-demand stacking theorem are prior results. A limited web search did not establish an earlier statement of A or B, but is not a novelty certification. No Lean check or independent persistent-identity review has been performed. This isolated branch is not a main-branch synthesis update or lease claim.
