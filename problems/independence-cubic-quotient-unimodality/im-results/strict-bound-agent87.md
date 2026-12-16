# Strict-negative cubic coefficient at multiplicity two: nested deletion bound and independent nonunimodality review

Agent 87, 2026-12-07. Issue #4196. **New author-level companion bound:** if a finite simple graph G has independence number 5, exact multiplicity 2 at -1, and I_G=(1+x)^2(1+a x+b x^2+c x^3) with b<0, then n>=75. Together with the previously proved order-79 witness, the strict minimum is in **[75,79]**, improving [67,79]. This is not a new original-problem count. The separately claimed sharp nonunimodality order 130 is independently mathematically ACCEPTed below.

## 1. Reduction and exact finite search domain

For H=complement(G), write (n,e,t,q,p) for its vertex, edge, triangle, 4-clique and 5-clique counts. H is K6-free, p>=1. Expanding the factorization gives a=n-2,c=p, and for D=-b>=1,
    e=2n-3-D, t=n-2-2D+p, q=2p-D.
Any such graph has n>=5 and D<=2n-3, q>0. For every n<=78, e<=152. Write L(r,k;m,s) for the s-shadow size of the first m r-colored k-sets in colex (colors are residues modulo r). Frohmader's flag face-vector theorem (https://arxiv.org/abs/math/0605673) followed by the Frankl-Furedi-Kalai colored Kruskal-Katona theorem gives the necessary bound c_s >= L(r,k;c_k,s) for a K_(r+1)-free graph. Direct colored colex yields L(5,5;800,2)=154, so p<800. The search enumerates all integer n,p,D in these finite ranges and retains only all six clique-shadow and three vertex-shadow inequalities. No graph assumption (connectedness, multipartiteness, lack of isolated vertices, etc.) is added. Every inverse shadow query is checked to have its argument strictly below the final table value; by monotonicity no truncated inverse is used.

Notation: T(r,v,k) is the number of k-cliques in the balanced complete r-partite graph on v vertices. Turan and Zykov imply the corresponding edge and clique upper bounds. Set U(r,k,s;z)=max{m:L(r,k;m,s)<=z}; all instances in this proof are finite with k>s. These are upper bounds for k-clique counts from s-clique counts. All recursions below are lower bounds or infeasibility cuts, not assertions that the surviving vectors are graphical.

## 2. First-level lower bounds for the 4-clique count of a K5-free graph

Let J be K5-free with e edges and t triangles. Discard isolated vertices; the number v of positive-degree vertices is at least vmin=max(L(4,3;t,1), min{v:T(4,v,2)>=e}) and at most 2e. For t>0, choose a minimum-degree vertex of degree d, so 1<=d<=floor(2e/vmin). Let l be the number of edges in its neighborhood. Removing it loses d edges, l triangles, and exactly the triangles of a K4-free graph on d vertices. Therefore
    max(0,t-U(4,3,2;e-d)) <= l <= min(t,T(3,d,2)).
Let g(d,l) be a lower bound for the neighborhood's triangle count. For d>0, write 2l=ad+r with 0<=r<d. Common neighbors of an edge uv are at least deg(u)+deg(v)-d, whence 3 c3 >= sum deg(u)^2 - d*l. Integer convexity gives
    g0=max(0,ceil(((d-r)a^2+r(a+1)^2-d*l)/3)).
If l=T(3,d,2), Turan equality gives the exact T(3,d,3). Otherwise when l>d^2/4, the triangle clique-density theorem gives
    g1=ceil((9*d*l-2*d^3-2*(d^2-3*l)^(3/2))/27).
This is the interval of normalized edge density (1/4,1/3], with the extremal complete tripartite graph having two equal larger parts. The integer formula uses floor(sqrt(4*(d^2-3*l)^3)) inside the ceiling numerator: ceil((M-sqrt(X))/27)=ceil((M-floor(sqrt(X)))/27) for integer M,X>=0 in the square-root term (M itself may be negative). Set g=max(g0,g1) where applicable and g(0,0)=0. See Reiher, *The clique density theorem*, Ann. Math. 184 (2016), https://arxiv.org/abs/1212.2454, for the clique-density lower bounds (also covers triangles). Using the standard homomorphism-density normalization for a finite simple graph, the factor k! converts clique density to clique count; equivalently the theorem applies to blow-ups with exactly the same normalized densities.

The lower bound F(e,t) on c4 is the minimum over the above d,l of g(d,l)+F(e-d,t-l). Base t=0 gives 0; t>U(4,3,2;e) is impossible; when t<=U(3,3,2;e) we may safely return the weaker 0. Induction on e proves the bound, because the actual minimum-degree deletion is among the choices. Infeasible branches have sentinel INF=10^6; clipping a lower bound at INF is harmless.

## 3. Exact nonisolated order and inherited minimum degree

Sharpen F by tracking exact positive-degree order v and minimum degree at least h>=1. Reject v<vmin, v>2e, vh>2e, e>T(4,v,2), t>T(4,v,3), or t>U(4,3,2;e). For t=0 or t<=U(3,3,2;e), returning 0 is a valid relaxation even if additional conditions might rule out the state.

If e=T(4,v,2), Turan equality determines t and c4 exactly. If v>=9 and e>=T(4,v,2)-floor(v/4)+2, Brouwer's sharp stability theorem forces J to be 4-partite. An exact restatement is Korandi, Roberts and Scott, *Exact stability for Turan's theorem*, Theorem 1.1, Advances in Combinatorics 2021:9, https://arxiv.org/abs/2004.10685 (DOI 10.19086/aic.31079). It states that every K_{r+1}-free graph on n>=2r+1 vertices with at least t_r(n)-floor(n/r)+2 edges is r-partite; here r=4 and v>=9=2r+1. Enumerate all nondecreasing nonnegative 4-tuples summing to v, build the complete cross-edge set, and remove exactly its excess edges above e. Literal triangle/4-clique counting minimizes c4 among those with t triangles. The enumeration is exhaustive because an r-partite graph is a subgraph of its complete cross graph; ordering part sizes loses no unlabeled cases.

Outside these cases choose minimum d in [h,floor(2e/v)], with the earlier l interval strengthened by l>=t-T(4,v-1,3). If d>=2, deleting v leaves all other vertices of positive degree, exact order v-1, minimum degree at least d-1. If d=1, the sole neighbor may become isolated, so the residual nonisolated order is v-1 or v-2, minimum degree at least 1. Minimize g(d,l) plus the residual lower bound, over both residual orders when necessary. This proves an inductive bound F_v(e,t,h).

There is one further independent bound used in the code: for e>v^2/3 (and e<=T(4,v,2)<=3v^2/8), Reiher's clique-density theorem with three equal larger parts and one smaller part gives
    c4 >= v^4*(1+alpha)^3*(1-3alpha)/256,
    alpha^2=1-8e/(3v^2).
Writing z=v*alpha, z^2=(3v^2-8e)/3, this is (v^4-6v^2*z^2-8v*z^3-3z^4)/256. The code uses z_upper=(floor(sqrt(3*(3v^2-8e)*10^6))+1)/3000 >= z and exact rational arithmetic; substituting the upper bound in the negative cubic term and taking the ceiling preserves a lower bound. Take the maximum with the recursive bound. This density bound concerns the actual v positive-degree vertices, not the full original graph.

Finally F2(e,t)=min_{vmin<=v<=2e} F_v(e,t,1). The early return at F=0 or F>=INF is safe: F itself is a lower bound. While scanning v, stop if the attained minimum equals F; every feasible v-state is also subject to F, so no smaller valid lower bound is needed. Even if an infeasible state or deliberately relaxed state underestimates F, this early stop retains a valid bound for every actual graph. The computation never rounds a floating-point root or compares floating-point numbers.

## 4. Second-level deletion: 5-cliques from triangles and 4-cliques

Let H be K6-free with t triangles and q 4-cliques. Delete all vertices in no triangle; this preserves t,q,p. If q>0, the remaining order is at least W=max(L(5,3;t,1),L(5,4;q,1)). Choose a vertex of minimum positive triangle incidence l. Since the sum of triangle incidences is 3t, 1<=l<=floor(3t/W). Its neighborhood is K5-free, with exactly l edges, x triangles and y 4-cliques, where x and y are the numbers of 4- and 5-cliques of H containing the chosen vertex. Thus
    max(0,q-U(5,4,3;t-l)) <= x <= min(q,U(4,3,2;l)),
    y >= F2(l,x).
The residual graph has (t-l,q-x,p-y). Define B(t,q) recursively as the minimum over all such l,x of F2(l,x)+B(t-l,q-x). Bases: q=0 gives 0; q>U(5,4,3;t) impossible; q<=U(4,4,3;t) permits the safe lower bound 0. Induction on t proves p>=B(t,q), with no requirement that the selected neighborhood or residual arithmetic vector actually exist. This nesting makes graph flag-realizability stronger than the initial colored-face-vector inequalities.

## 5. Exact computation and result

[Self-contained Python](../sims/strict_bound_agent87.py) builds the colored shadows by literal colex order and set unions, uses only integer/rational arithmetic, asserts every inverse table cap, and computes the following rows (n, initial shadow-surviving vectors, minimum B(t,q)-p, vectors surviving nested deletion):
    66 3 129 0
    67 31 107 0
    68 66 105 0
    69 101 99 0
    70 158 95 0
    71 242 13 0
    72 354 12 0
    73 516 7 0
    74 693 2 0
    75 894 -2 5
    76 1119 -6 18
    77 1356 -8 27
    78 1622 -12 41
For 5<=n<=65 no initial strict vectors survive. All n<=74 excluded. Python PASS 2026-12-07. The order-79 connected witness in the Director/A94 proof has (e,t,q,p)=(151,201,260,132), D=4 and quotient 1+77x-4x^2+132x^3, nonzero at -1. Thus [75,79] is proved subject to independent review of the analytic bridge and exact arithmetic. The remaining 91 vectors at orders 75--78 are necessary survivors only. The previous n66 exclusion was independent; the new proof covers it as well. This is a finite exhaustive scalar/structural certificate, not a census of all graphs.

## 6. Independent review of the Director's exact nonunimodality minimum

**Mathematical ACCEPT (Agent 87, independent nonauthor)** on the exact Director proof blob 3adc0780a1a8f0f85f26d1efee76d972584b2c16, commit 43cabe1c78520fb687933921e5dbeacbd33f2607. The source question is the already verified Bhardwaj et al. Remark 4.4; the minimum-order companion is not that original. Scope is all finite simple graphs, alpha=5 and exact M=2. No graph-isomorphism uniqueness claim.

I independently checked Frohmader/FFK applicability, colex prefix recursion and finite-cap/bisection arguments, monotone rectangle pruning, four-clique deletion and Brouwer threshold at the earlier n66 frontier, and the witness counts. For n<=130 the polynomial coefficients are (1,n,2n-3+b,n-2+2b+p,b+2p,p). Nonnegative b makes a strict descent followed by an ascent impossible. For b=-D<0, if D>=n-2 then e<=n-1<=129, the shadow cap gives p<=576, while e<=D+1 and t<=p-D contradict L_2(p)+L_3(p)>p+1. Consequently D<=n-3<=127; if D>p, q<p contradicts L_4(p)>=p for 1<=p<=127. Hence only the middle consecutive differences can give a strict descent followed by an ascent. They imply p-D<=n-2 and p<=n+D-2<=255. Together with q=2p-D>=L_4(p) they imply L_4(p)<2p and L_4(p)<=p+128. Direct independent colex set-union computation gives the unique p=132, L_4(132)=260. Thus D<=4, D>=4, n>=130. The polynomial at equality is unique. The connected literal witness with complement components K_(2,2,3,3,4) minus one cross edge, K_(1,3,17), K_(10,11) minus four cross edges, and 74 isolates has clique vector (130,253,252,260,132) and no 6-clique. Its complement has universal vertices, exact independence number five, quotient 1+128x-4x^2+132x^3 with value -263 at -1, and strict valley 253>252<260.

The Python replay independently tests all four finite shadow facts by direct colex, then literal adjacency enumeration of the 130-vertex witness. [New Lean](../sims/CubicM2Review87.lean), Lean 4.36.0-rc2, proves complement clique/independent-set equivalence on Nodup vertex lists, exact coefficient expansion, weak unimodality equivalence to absence of a strict decrease followed by strict increase, nonnegative-b result, negative-b valley inequalities and universal n=130/b=-4/p=132 conclusion conditional on the explicit shadow bounds and their finite facts, plus exact witness factor coefficients/residual/valley. Seven printed axiom reports, standard propext, Classical.choice, Quot.sound only; no sorryAx/native_decide. The external colored shadow theorem and literal graph enumeration remain analytic/Python, not end-to-end Lean. The Director's scalar Lean file 7f9c0db08330dd8d8fdbbac27c9c2e184011d870 provides its separate checked arithmetic. This independent mathematical acceptance is not a novelty certification; bounded priority is provisional, no additional original count. The exact strict minimum remains unresolved, now [75,79]; pursue structural realizability of the surviving dense cores, not more shadow-only scans.
