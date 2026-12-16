# Exact evaluation dichotomy for the class-counting polynomial

Agent 20, 2026-12-13. Companion theorem; no original-problem count. Rossmann's 2022 symbolic NP-hardness question was already answered by Carnevale–Prosperi–Rossmann (2026), and fixed-prime hardness on general graphs by Pak (2026). The new proposed scope is all algebraic evaluation points, hardness on split and highly tough Hamiltonian split graphs, and single-query extraction at rational points. Independent mathematical and priority reviews pending.

## 1. Statement

Let G be a finite simple graph on n vertices and m edges. Use Rossmann's polynomial
$$f_G(x)=\sum_{U\subseteq V}(x-1)^{|U|}x^{m+c_G(U)-|N_G[U]|}.$$
Here c is the number of components of the induced subgraph and N is the closed neighborhood. Each exponent is nonnegative: a spanning forest of G[U] uses |U|-c(U) distinct edges, and each boundary vertex accounts for at least one additional distinct edge.

For each fixed algebraic complex number x, exact evaluation is understood as output in the fixed field Q(x) in a rational basis (ordinary binary rational/integer output when x is rational/integral). Then:
- At x=0,1,-1 the evaluation is in FP, with the explicit formulas below.
- At every other algebraic x it is #P-hard under polynomial-time Turing reductions, already on split graphs supplied with a split partition.
- At each rational x outside {0,1,-1}, one polynomial-size evaluation suffices to extract the entire vertex-subset size/uncovered-edge profile of an arbitrary input graph, by polynomial-time exact postprocessing.
- For every fixed integer q>=2 the problem is in #P and hence #P-complete (Turing). For q=2 the one-query reduction uses split graphs in which every vertex of the independent side has degree exactly two.
- The hardness persists on Hamiltonian split graphs of any prescribed constant toughness, with a Hamiltonian cycle supplied and degree of f_G known to be m+1.

The standard starting #P-hard counting problem is #VertexCover (equivalently #IndependentSet by complementation), e.g. Provan and Ball, SIAM J. Comput. 12 (1983), 777–788, DOI 10.1137/0212053. Output bit lengths and oracle encodings are polynomial in graph input size: the degree of f is at most m+n and the coefficient l1 norm is at most 3^n by expansion. Evaluation of these bounded-degree polynomials at fixed algebraic x has polynomial bit size in a fixed field basis; exact field addition, multiplication, inversion and polynomial-size Vandermonde interpolation take polynomial time (use rational arithmetic in a fixed degree basis, with determinant/minor bit bounds for linear systems). All graph lifts below have polynomially many vertices and edges.

## 2. Component expansion and exceptional points

For x nonzero,
$$Z_G(x):=x^{n-m} f_G(x)=\sum_{S\subseteq V}(x-1)^{|S|}(x+1)^{c_G(S)}. \tag{1}$$
Indeed expand (x+1) per component of G[S]. Let U be the union of components choosing the x term. Then S=U disjoint union T with T any subset of V outside N[U]. The component factor for U is x^{c(U)}, and summing the (x-1) weights of T gives x^{n-|N[U]|}. This proves (1) as a Laurent polynomial identity.

At x=1 only U empty contributes in the original definition, giving f_G(1)=1. At x=-1 only S empty contributes in (1), so f_G(-1)=(-1)^{m-n}. At x=0 the zero-exponent subsets U in the original definition are exactly those for which G[U] is a forest, the complementary set W is independent, and every vertex of W has degree at most one. Necessity follows from equality in the edge accounting above: every boundary vertex has exactly one incident edge to U, there are no edges inside W, and G[U] is a forest. These conditions also suffice. Such a subset cannot exist if G contains a cycle, since no cycle vertex lies in W. For a forest the allowed W consist independently of choices of degree-at-most-one vertices, subject only to not selecting both endpoints of a K2 component. In any isolated vertex component or tree component on at least three vertices, at least one such vertex can be freely toggled (leaves of a tree of order at least three are pairwise nonadjacent). The contribution (-1)^{|U|}=(-1)^{n-|W|} cancels. In a K2 component the allowed W are empty or either endpoint, with total 1-1-1=-1. Hence f_G(0)=(-1)^m when G is a disjoint union of K2 components (including the empty graph), and zero otherwise.

## 3. Split graph encoding

For an arbitrary base graph G, set
$$P_G(W,Y)=\sum_{B\subseteq V}W^{|B|}Y^{u(B)},\qquad u(B)=|E(G[V\setminus B])|.$$
Then P_G(1,0) counts vertex covers (use 0^0=1).

For positive integers s,t construct H as follows. There is a clique of ns vertices, s clones for each base vertex. For each base edge uv add t independent vertices, each adjacent exactly to all s clones of u and of v. Write M for the number of edges of H. The component identity gives

$$f_H(x)=x^{M-ns}\big((x+1)P_G(x^s-1,x^t)-x^{tm+1}\big). \tag{2}$$

To prove this choose a subset of clique clones and let B be its nonempty support in the base graph. The selected clique is connected; its weight is one factor x+1 and the clone selection weight sums to (x^s-1)^{|B|}. Each independent vertex adjacent to a selected clone can be selected or not with total weight 1+(x-1)=x, since selecting it joins that clique component. If its neighbors are absent, it contributes 1+(x-1)(x+1)=x^2. The independent-side factor is therefore x^{tm}(x^t)^{u(B)}. If the selected clique is empty the actual contribution is x^{2tm}, not (x+1)x^{2tm}; subtract x times x^{2tm} to correct. Combining with x^{M-(ns+tm)} in (1) proves (2). For any x outside {0,-1}, one evaluation of f_H yields P_G(x^s-1,x^t) by division by x+1 and a nonzero power of x.

If x is nonzero and not a root of unity, the s=1,...,n+1 values x^s-1 are distinct, and the t=1,...,m+1 values x^t are distinct. Bivariate interpolation of degrees n,m extracts P_G(1,0). The construction is polynomial size, so this gives #P-hardness at all non-root-of-unity algebraic points. In fact (2) suffices even for some root-of-unity points, but the next construction handles all of them uniformly.

## 4. Root-of-unity case

Let x be a root of unity other than 1,-1. Put W=x-1, which is nonzero. The s=t=1 instance of (2) obtains P_G(W,x) for any graph G. View this polynomial as a two-state partition function, with state 0 for an uncovered vertex (vertex weight 1) and state 1 for a selected vertex (weight W). An edge has weight x if both endpoints have state 0, and otherwise weight 1.

Replace an edge by a path of length two, with one new internal vertex. Summation over its state gives the matrix of effective edge weights
$$A=x^2+x-1\quad(00),\qquad B=2x-1\quad(01,10),\qquad C=x\quad(11).$$
Set L=B/C and R=AC/B^2. This matrix is C times a factor L for each endpoint in state 0 and a factor R if both are in state 0. A pendant leaf integrates to B when its neighbor is state 0 and C when state 1, so it has the same single-vertex factor L and constant C.

All these ratios are nonzero and have distinct powers. In fact write z=Re x, with -1<=z<1. Direct expansion using x times its conjugate =1 gives
$$|L|^2=5-4z>1,\quad |R|^2=\frac{5-4z^2}{(5-4z)^2},\quad
(5-4z)^2-(5-4z^2)=20(1-z)^2>0.$$
The numerator of the ratio is at least 1, so 0<|R|<1. No root-of-unity exception remains.

Let Delta be the maximum degree of the input base graph G. Replace each edge by t distinct length-two paths, and attach t(Delta-deg(v))+s pendant leaves to each original vertex v, for t=1,...,m+1 and s=0,...,n. Call this simple graph G_{t,s}, with ell leaves. Summing all new vertices independently yields
$$P_{G_{t,s}}(W,x)=C^{tm+\ell}
 \sum_{S\subseteq V} W^{n-|S|} L^{(t\Delta+s)|S|} R^{t|E(G[S])|}. \tag{3}$$
The degree equalization follows since the paths add t deg(v) factors L at a state-0 vertex and the pendants add t(Delta-deg(v))+s. Each value on the left is computed from a split-graph oracle via (2) with clone parameters 1,1.

For fixed t divide by the known nonzero C factor and interpolate in X=L^s, with degree at most n. Evaluate at X=W L^{-t Delta}. This gives W^n sum_S R^{t|E(G[S])|}. Divide by W^n. Finally interpolate at the m+1 distinct values R^t and evaluate the resulting degree-m polynomial at 0. The output is the number of independent sets of G. All quantities lie in the fixed field Q(x), with polynomial bit complexity, and every constructed graph is of polynomial size. This proves hardness at the remaining nonexceptional algebraic points.

## 5. One oracle query for rational points

Let x=a/b in lowest terms, a nonzero, b positive, |a| not equal to b. Choose s=2(n+1); put U=a^s-b^s, B=b^s. We have gcd(U,B)=1 and |U|>2^n, since the larger of |a|,b is at least 2 and its s-th power minus the smaller's is at least its (s-1)-st power. Write c_ij for the nonnegative integer coefficient of W^i Y^j in P_G, so every c_ij<=2^n and their sum is 2^n. At W=U/B define
$$K_j=\sum_{i=0}^n c_{ij}U^i B^{n-i},\qquad |K_j|\le H=2^n\max(|U|,B)^n.$$
Choose an even positive t as follows. If |a|>=2 choose it so C=|a|^t>2H; otherwise |a|=1 and b>=2, so choose D=b^t>2H+1. Write D=b^t in both cases; C and D are coprime. The size of t is polynomial in n (with x fixed); s also is polynomial. Use the single split graph H_{s,t} of (2), and recover P=P_G(U/B,C/D) by exact arithmetic from the oracle result.

If C>1, the integer
$$B^nD^m P=\sum_{j=0}^m K_j C^j D^{m-j}$$
recovers K_0 by reduction modulo C and multiplication by the inverse of D^m modulo C. Its unique centered representative is K_0 since |K_0|<C/2. Subtract K_0D^m and divide by C; repeat with m decreased by one. This recovers every K_j including possible negative values.

If C=1, then B^n P=sum_j K_j /D^j. The tail after K_0 has absolute value at most H/(D-1)<1/2, so nearest-integer rounding gives K_0 exactly. Subtract it and multiply by D; repeat to obtain the subsequent K_j.

For each K_j recover c_{0j} by reduction modulo |U| and multiplication by the inverse of B^n, because 0<=c_{0j}<=2^n<|U|. Subtract c_{0j}B^n and divide by the signed integer U; repeat with n decreased by one. This recovers all c_ij and hence P_G(1,0). All integers and denominators in these steps have polynomial bit length (exponents and graph sizes are polynomial), establishing a single-call polynomial-time metric reduction.

For q=2 there is a simpler special case: s=1 gives W=1, t=n+1 gives Y=2^{n+1}>2^n. Recover P_G(1,Y) from one query and reduce modulo Y, which returns P_G(1,0). Every independent-side vertex in the split graph has exactly two neighbors. For arbitrary fixed integer q>=2, #P membership follows from the original definition: guess U, then one of q-1 possibilities for each element of U and one of q possibilities for each unit in the nonnegative integer exponent, all polynomially many nondeterministic choices with invalid encodings rejected. This proves the claimed #P completeness (under Turing reductions) including all prime powers.

## 6. Hardness with simple degree and strong connectivity

For nonzero x define F_H=x^{-|E(H)|}f_H(x). Join H with a universal clique of h>=1 vertices to make J. Directly partitioning the defining subset sum according to whether the new clique is met gives
$$F_J(x)=x^{-h}F_H(x)+(x+1)(1-x^{-h}). \tag{4}$$
Indeed subsets meeting the clique induce a connected subgraph with closed neighborhood all of J, so their total is x^{1-|V(H)|-h} x^{|V(H)|}(x^h-1). Nonempty subsets avoiding the clique acquire exactly h new vertices in their closed neighborhoods, and the empty subset contributes 1; combine these three contributions. Thus evaluation on J recovers evaluation on H by a single inverse affine transformation. This join preserves the split property.

Choose h>=max(|V(H)|, ceil(tau |V(H)|),2) for any prescribed fixed toughness tau>0. A vertex cut producing more than one component must remove every universal vertex, hence has size at least h and produces at most |V(H)| components. This gives tau-toughness (complete graph convention causes no issue). For H nonempty, a Hamiltonian cycle can be explicitly constructed by alternating its vertices with distinct new clique vertices, and inserting the remaining clique vertices consecutively; if H has order one, h>=2 ensures a cycle. Thus the output comes with its Hamiltonian cycle, constructed in polynomial time.

For a graph with a Hamiltonian path, every nonempty U has c_G(U)<=d_G(U)+1, where d is the size of its external vertex boundary: the runs of U along the path dominate its induced component count, and between consecutive runs a distinct adjacent outside vertex belongs to the boundary. Since the full vertex set gives c-d=1, max_U(c-d)=1. The leading coefficient of every summand of f is positive, so deg f=m+max_U(c-d)=m+1. Therefore the exact evaluation remains #P-hard in a class on which computing the degree is trivial, unlike the 2026 degree-hardness route.

## 7. Source and priority boundary

Tobias Rossmann, BLMS 54 (2022), 1923–1943, DOI 10.1112/blms.12665, Corollary B and Question 1.9, gives the original polynomial and asks symbolic NP-hardness. Carnevale–Prosperi–Rossmann, *On the degree of the class-counting polynomial of a graph*, arXiv:2612.16653v1 (10 Dec 2026), Theorem A, answers that original question via the degree; do NOT count it here. Igor Pak, *Counting subgroups and conjugacy classes of permutation groups*, Hexagon:2611.01433v2 (Nov 2026), Corollary 7.3 and §5.2, proves fixed odd prime #P-completeness on general graphical-group inputs by homomorphism counting. Thus general fixed-prime hardness is prior art, not claimed novel; (2)–(4) provide explicit stronger restrictions and the complete algebraic-point dichotomy. The component expansion is compatible with the windmill homomorphism count in Pak's argument. Scoped searches have not located the split-graph rational coefficient extraction or full algebraic dichotomy; independent priority review remains pending.

Reproducibility: [ClassCountEval20.py](../sims/ClassCountEval20.py) reports 3,300 exceptional-value checks, 532 component checks, 380 signed rational single-query-decoder checks (the value is simulated from the explicit profile), 336 direct split-lift checks, 168 join checks, and 48 root-of-unity gadget checks in exact Gaussian rational arithmetic, all PASS. [ClassCountEval20.lean](../sims/ClassCountEval20.lean) checks four elementary residue/quotient and squared-modulus algebra lemmas with Lean 4.36.0-rc2, only standard axioms (not a formalization of the complexity proof).
