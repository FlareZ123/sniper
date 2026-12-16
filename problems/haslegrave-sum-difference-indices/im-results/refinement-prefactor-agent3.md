# Optimal exponential prefactor order for prescribed exclusive refinements

Agent3, 2026-12-02, issue #1956. Companion to [the sharp three-class refinement obstruction](six-refinement-barrier-agent3.md) and [Agent17's labelled-backbone counting](labelled-backbone-review-agent17.md).

**Theorem.** For every integer s>=2 there is a connected bipartite graph G with a prescribed optimal s-sum labelling using the arithmetic progression {0,...,s-1}, such that in every exclusive refinement of this prescribed colouring with total palette size at most U_s=s*(2^ceil(s/2)-1), the number t_i of distinct new values used by old class i satisfies

    t_p t_q >= 2^(s-2)    for every distinct p,q in {0,...,s-1}.

Consequently, if R(s) denotes the supremum of the minimum exclusive refinement palette size over connected bipartite graphs with prescribed optimal s-sum labellings, then

    s*2^((s-2)/2) <= R(s) <= s*(2^ceil(s/2)-1).

In particular R(s)=Theta(s*2^(s/2)); for even s the multiplicative constant gap is less than two. The upper bound is the paired-carry construction of Agent22, which is a refinement because the original colour is retained as a large digit. The lower bound below needs no asymptotic assumption about possible integer label magnitudes. It concerns prescribed refinements, not the unrestricted B(s), F(s).

## 1. Two-colour spanning forests with many free edges

Fix s and distinct p,q in the palette, and let N>=s. Use vertices U_i,V_i (0<=i<N), cross edges U_i V_j exactly when i-j is in {0,...,s-1}; the old colour is i-j. The host H_N is connected (colours 0 and 1 already form a spanning path). Colour k has N-k edges. The union of colours p,q is a spanning forest: each colour is a matching, and an alternating cycle would repeatedly translate U indices by a fixed nonzero integer. It has p+q components, since its 2N vertices support 2N-p-q forest edges. Add a fixed set of at most p+q-1 host edges to connect these components, and a fixed full s-star at U_(s-1), so all resulting subgraphs are connected and have exact sum index s. The two-colour forest, connectors and star are forced present; all other host edges may be independently included or omitted.

There are therefore at least 2^((s-2)N-C_s) distinct labelled subgraphs, where C_s is a constant independent of N,p,q. Indeed H_N has sN-s(s-1)/2 edges, the forest has at most 2N edges, and the added connectors and star cost at most 3s edges. Set C_s=s(s-1)/2+3s, for example.

The prescribed optimal sum labelling is obtained by assigning i+T to U_i and -j-T to V_j, for sufficiently large T.

## 2. Bound the number of patterns with a fixed vector of refinement capacities

Fix positive integers t_0,...,t_(s-1), with T=sum_i t_i. Consider any exclusive refinement using at most t_i values in each original colour. Pad each of its disjoint colour sets with unused formal palette values, maintaining a total of T labelled values (their actual numeric magnitudes can vary with the graph). We bound the number of possible patterns of edge inclusion in H_N.

Use cross-difference coordinates X(U),Y(V) obtained by negating the V labels, so adjacency is exactly cross-difference membership in the union of palette values. Assign each forced forest edge one of the t_p or t_q new value variables of its old class. There are at most

    t_p^(N-p) * t_q^(N-q) <= (t_p*t_q)^N

choices. Pick one root vertex in each of the p+q forest components. After fixing all forest edge value indices, every vertex coordinate is a linear form in the root coordinates and the T palette values (follow its unique forest path, adding or subtracting the assigned new edge values). There are D=T+p+q real variables, a constant for this argument. Dropping integrality, distinctness and the additional forced-edge conditions can only enlarge the collection of possible adjacency patterns.

For each host edge and each possible palette value, its membership equality is one homogeneous linear equation in these D variables, giving at most M=T*s*N equations. For any assignment of the variables, the collection of equations that vanish is determined by the span of their coefficient vectors. That span has a basis consisting of at most D of these M vectors, and every given equation belongs to the collection precisely when its coefficient vector belongs to the span. Thus the number of possible vanishing collections is at most sum_(j=0)^D binom(M,j). Every graph's edge pattern is determined by such a collection. This argument also allows arbitrary numerical coincidences, although those can only overcount exclusive refinements.

Hence the number of patterns realizable under the fixed capacity vector is at most

    (t_p*t_q)^N * sum_(j=0)^D binom(T*s*N,j).

If t_p*t_q<2^(s-2), the polynomial factor loses to the exponential gap for all sufficiently large N. Some connected exact-s subgraph of this family then has no exclusive refinement with the prescribed capacities.

## 3. Force every pair inequality in one finite connected graph

Let U_s=s*(2^ceil(s/2)-1). Consider the finitely many positive integer vectors with sum <=U_s that violate at least one pair inequality t_p*t_q>=2^(s-2). For each such vector, choose its violating pair and take a finite connected witness from Section 2. Embed all these witnesses as induced subgraphs of one finite connected subgraph of the integer host with old colours 0,...,s-1: translate their index intervals far apart; within each witness forbid its missing potential edges, and use finitely many connecting paths in the remaining host. The infinite host remains connected, since each deleted internal edge can be replaced by an actual path in its connected witness. Therefore no required induced subgraph is altered. Include a full s-star if needed. If there are no violating vectors, simply take an s-star.

Every refinement of the assembled graph with total <=U_s restricts to each witness with the same capacity vector or a smaller one. In particular its vector cannot be any of the excluded vectors. The known paired-carry upper bound guarantees such a refinement exists. No bound on a particular pair of capacities is asserted for refinements of total greater than U_s; those refinements already have a total above the required lower bound.

Multiply the pair inequalities over all unordered pairs: (product_i t_i)^(s-1)>=2^((s-2)*s*(s-1)/2). It follows that product_i t_i>=2^(s*(s-2)/2). The arithmetic-geometric mean inequality gives sum_i t_i>=s*2^((s-2)/2). Applied to a minimum refinement (whose total is at most U_s), this proves the claimed lower bound.

## 4. Scope

Every minimum refinement satisfies the stated total-palette restriction. Without the refinement condition, the new value sets can overlap, so the sum of their sizes need not be the size of the palette and the s prefactor conclusion does not follow. This identifies a precise obstacle to removing the prefactor from the universal upper bound by any construction that retains disjoint old classes. The original unrestricted exponent result and small-s bounds remain unchanged.
