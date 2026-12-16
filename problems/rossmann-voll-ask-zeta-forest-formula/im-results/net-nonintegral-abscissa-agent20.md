# Negative answer to Rossmann–Voll Q1.8(i): global abscissae need not be integral

**Status:** Complete author-level proof, independent reviews and priority check pending. The source question is Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, Memoirs AMS 294 (2024), Question 1.8(i), p. 17 of the authors' PDF, https://torossmann.github.io/files/cico.pdf (arXiv:1908.09589). It asks whether the number-field-independent global class-counting abscissa is always an integer for simple graphs. The question allows disconnected simple graphs. We prove an explicit infinite counterexample family. 

## Result

Let N be the net: a triangle on vertices a,b,c, with exactly one new pendant leaf at each of a,b,c. Let G_l be the disjoint union of l copies of N, l >= 1. Then

```
alpha(G_l) = (15 l + 1)/2.
```

In particular G_2 has 12 vertices, 12 edges and global abscissa 31/2, disproving Q1.8(i). Every positive even l gives a counterexample. The local abscissa of G_l over every compact DVR is 15l/2. For all levels k >= 0, the class-count polynomial has exact degree

```
d_k(G_l) = 6 l k + l floor(3k/2).
```

## 1. Exact class-count formula

We use the fully proved valuation/forest formula in [forest-basis-flag-formula-agent20.md](forest-basis-flag-formula-agent20.md), exact source proof blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a. For clarity, write it here. Give the graph vertices weights b_v in {0,...,k}, corresponding to k minus truncated coordinate valuation. Let r_G(b) be the maximum, over rooted spanning forests of G, of the sum of parent weights over all edges directed away from the roots. Equivalently, on G augmented by universal vertex *, weight uv by b_u+b_v and *v by b_v. Then r_G is the maximum spanning-tree weight minus sum_v b_v. Set L_G(b)=sum_v b_v-r_G(b). For residue cardinality q, the number of conjugacy classes at level k is

```
A_G(q,k) = sum_{b in {0,...,k}^V} (1-q^(-1))^{|supp b|} q^{km+L_G(b)}.
```

Here m=|E|. This follows by the valuation-minor argument in the linked proof: the alternating incidence map image has size q^{r_G(b)}; for each vector x with profile b there are q^{km-r_G(b)} classes in its central-coordinate fiber, and there are q^{sum b}(1-q^(-1))^{|supp b|} such x. This argument works in every residue characteristic. Each summand is positive at q>=2 and has leading monomial q^{km+L_G(b)} with coefficient 1. Thus the exact degree in q is km+D_G(k), where D_G(k) = max_{b in [0,k]^V integer} L_G(b). In particular,

```
2^(-n) q^{km+D_G(k)} <= A_G(q,k) <= (k+1)^n q^{km+D_G(k)}
```

for all q>=2. No cancellation of these leading terms is possible.

## 2. Net graph: exact optimization

Extend the maximum-of-finitely-many-linear-forms definition of r_N to real weights in [0,k]^6. Hence L_N is concave, and it is invariant under every permutation of the three leaf-core pairs. For any b, average over the six such permutations to obtain a profile with all leaf weights x and all core weights y. Concavity gives L_N(b) <= L_N(x,y), where 0 <= x,y <= k.

Two concrete forests suffice for the upper bound. The three pendant edges, each rooted at its leaf, have parent weight sum 3x. A spanning tree rooted at one leaf has its root edge of weight x and four other arcs with parent weight y: choose two triangle edges giving a path/tree on the core, orient away from the root, and attach both remaining leaves. Consequently

```
r_N(x,y) >= max(3x, x+4y)
L_N(x,y) <= min(3y, 2x-y) <= 3x/2 <= 3k/2.
```

For the integer lower bound set x=k, y=ceil(k/2). On the augmented graph, each leaf-core edge has weight k+y, each triangle edge weight 2y, and the root edges have weights k or y. An augmented spanning tree has six edges, contains at least one root edge, and contains at most three leaf-core edges. Since k+y >= 2y >= k >= y, its weight is at most 3(k+y)+2(2y)+k=4k+7y. Equality is obtained by taking all three leaf-core edges, two triangle edges, and a root edge to a leaf. Thus

```
L_N(b) = 2(3k+3y)-(4k+7y) = 2k-y = floor(3k/2).
```

This proves D_N(k)=floor(3k/2) exactly, not only an asymptotic assertion. Because rooted forests on a disjoint union separate componentwise, D_{G_l}(k)=l D_N(k). This gives the stated exact degree. (It also gives the exact maximum real slope 3/2 per copy.) 

## 3. Global Euler-product abscissa

For a number field K, the source defines the global class-counting zeta function by the product of local class-counting Dirichlet series, with factors indexed by finite places v, residue cardinalities q_v, and local factor sum_{k>=0} A_G(q_v,k) q_v^{-ks}. The k=0 term is 1. All coefficients are nonnegative.

More generally, for any finite simple G, the bounds in Section 1 give the global abscissa

```
alpha(G)=m + sup_{k>=1} (D_G(k)+1)/k.
```

Indeed let sigma exceed this supremum plus m by delta>0. Every k>=1 summand in the local factor is at most (k+1)^n q_v^{-1-k delta}, so the sum of all nonconstant terms is bounded by C(n,delta) q_v^{-1-delta}, uniformly in v. Their sum over finite places converges, by the usual absolute convergence of the Dedekind zeta function above 1. This implies absolute convergence of the Euler product for Re(s)=sigma. In the reverse direction, for any sigma below that supremum plus m choose a fixed k with km+D_G(k)-k sigma > -1. Its local term is bounded below by 2^{-n} q_v^{km+D_G(k)-k sigma}. The sum over finite places diverges, by divergence of the prime-ideal norm sum at exponent 1 (equivalently the simple pole of Dedekind zeta at 1). The positive Euler product therefore cannot converge; if individual factors diverge the conclusion is immediate. One can restrict to K=Q and use the elementary divergence of the sum of reciprocal primes to obtain the counterexample without the Dedekind zeta fact. This proves the claimed formula for the abscissa, including independence of the number field.

For G_l the k=1 normalized value is l+1. For k>=2,

```
(l floor(3k/2)+1)/k <= 3l/2+1/2,
```

and equality occurs at k=2. Since l>=1, l+1 <= 3l/2+1/2. The supremum is exactly (3l+1)/2, and m=6l gives alpha(G_l)=(15l+1)/2.

For the local series, at a fixed q the same coefficient bounds imply limsup_k log_q A_G(q,k)/k = m+limsup_k D_G(k)/k. For G_l this is 6l+3l/2. Its local abscissa therefore is 15l/2. Since the uniform local function is rational in q^{-s} (also follows from the flag formula), positivity and Pringsheim's theorem imply that this real abscissa is a pole. Thus these examples are compatible with Q1.8(ii); they do not themselves decide the separate question about all local poles.

## 4. Verification and provenance

- Source: Rossmann–Voll Q1.8(i) in arXiv:1908.09589, author PDF page 17. The source explicitly permits any simple graph, and states its cograph theorem for the Euler-product abscissa. Targeted searches on 2026-12-13 for later nonintegrality counterexamples or net-graph abscissae found no such resolution. The 2025 joins paper resolves a separate join formula question; this manuscript does not claim that result. Independent reviewers must still clear novelty and source scope.
- `sims/GraphicalNet20.py`: independently enumerates all 184819 net valuation profiles through k=6, independently compares modular elimination for p=2,3 through k=3, confirms the explicit maximizers through k=500 and all normalized upper-bound comparisons for 1<=l<=29, 1<=k<=500. These are diagnostics; the proof above is unbounded and does not rely on them.
- `sims/GraphicalNet20.lean`: five strict Lean 4.36.0-rc2 rational/natural arithmetic lemmas for the key two-forest upper bound, the integer lower profile, the global bound, and equality at level two. No sorry or unproved axioms beyond Lean's standard foundations. Graph, algebraic and analytic arguments are in the manuscript, not claimed formally verified.
- Q1.8(i) is a new complete author-level candidate. No independent review or verified-solution credit yet.
