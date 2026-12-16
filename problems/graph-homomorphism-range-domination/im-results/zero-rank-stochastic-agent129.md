# Stochastic zero-edge rank domination via twisted fibers and binary polynomial bases (A129)

**Author-level theorem, independent review and external priority pending.** This strengthens a distributional ingredient of the half-square contraction method. It does not by itself resolve the complete strong BHM conjecture: individual range tails of the two colors must be combined with a parity correction.

## 1. Central fiber inequality for arbitrarily twisted bipartite graphs

Let Q be a finite connected bipartite multigraph without loops, with arbitrarily oriented edges and one pinned vertex. For each oriented edge e=(u,v) choose an even integer t_e. Write N_Q(t) for the number of integer functions f with f(root)=0 and f(v)-f(u) in {t_e-1,t_e+1}. Then

    N_Q(t) <= N_Q(0).                                             (1)

Parallel edges are allowed to carry different shifts. Proof by induction on the number of vertices. The singleton is immediate. Reflection f -> -f identifies N_Q(t) with N_Q(-t). Every pair (f,g) in the two opposite twisted fibers has an integer midpoint a=(f+g)/2 and integer half-difference b=(f-g)/2, because both maps have the fixed parity at each vertex. Both are pinned. The midpoint satisfies |a(v)-a(u)|<=1 on every edge. For a fixed midpoint a, the conditions on b are exactly

    b(v)-b(u) = t_e                 if |a(v)-a(u)|=1,
    b(v)-b(u) in {t_e-1,t_e+1}     if a(v)=a(u).

Conversely these conditions give a pair (f,g) by a+b,a-b. There are finitely many possible pinned midpoints a. If all midpoint differences vanish then a=0, and the fiber size is N_Q(t). Otherwise contract the connected components of edges where the midpoint difference has absolute value one. Within each component the b differences are fixed even integers. If inconsistent, the fiber is empty. Otherwise choose a representative and write b(v)=x_component+offset(v), with every offset even and root offset zero. The remaining constraints are twisted unit-edge constraints with even shifts on the quotient. The quotient is connected bipartite: if p(v) is the original bipartition bit, p(v)-a(v) mod 2 is constant on contracted edges and flips across every remaining edge. In particular no remaining edge is a loop. The quotient has strictly fewer vertices. Induction bounds its twisted fiber by its central fiber; the latter is exactly the midpoint-a fiber for t=0 (all offsets then zero).

Summing over a yields N_Q(t)^2-N_Q(t)<=N_Q(0)^2-N_Q(0). Since the central fiber is nonempty and k(k-1) is strictly increasing on positive integers, (1) follows.

### Cut contraction consequence

For a subset S of vertices of Q, orient all edges of its edge cut F from S to its complement. Flip the bipartition bits in S and contract all F edges; call the resulting bipartite multigraph Q'. Every remaining edge connects opposite new bits, so there are no loops. Then

    N(Q) <= 2^|F| N(Q').                                         (2)

In fact every prescribed sign pattern on F has at most N(Q') extensions to a pinned homomorphism of Q. To see this, shift the heights in S by +1 (then globally repin). The prescribed differences on F become either 0 or -2. If these fixed differences are consistent, contract the F components using fixed even offsets as in the preceding proof. Remaining constraints have even twists on Q'. Apply (1). If they are inconsistent the count is zero. Summing over the 2^|F| patterns proves (2). The pattern all +1 has exactly N(Q') extensions.

## 2. A binary-arrangement rank theorem

Let V=F_2^d and let L be a finite family of linear forms spanning V*. For x in V, set support(x)={l in L:l(x)=1}, order points by support inclusion, and put

    U_x = intersection of ker(l) over l with l(x)=0,
    rho(x)=dim U_x.

The forms span, so supports distinguish points, and U_x consists exactly of the points <=x. Let w:V -> [0,infinity) be nonzero and nonincreasing under support inclusion. Sample x with probability proportional to w(x). Then

    rho(x) <=_st Binomial(d,1/2).                                 (3)

Here <=_st means all integer upper-tail inequalities.

Proof. First consider the uniform measure on a nonempty support ideal J (downward closed under support inclusion). Let F_2^J be the space of functions on J, and define the linear functional L_x(h)=sum_{y in U_x}h(y) in F_2. Each U_x is contained in J. In a linear extension of the support order the L_x are unit triangular in the point-evaluation basis, hence independent.

For an integer r>=1, let P_{<r} be the subspace of evaluations on J of polynomials in the d coordinate bits of total degree <r. If rho(x)>=r, then L_x annihilates P_{<r}: parametrize U_x linearly by rho(x) independent binary coordinates, substitute into the polynomial, and use that the sum of any squarefree monomial of degree less than the number of coordinates is zero mod 2. Consequently

    #{x in J:rho(x)>=r} <= |J|-dim P_{<r}.                         (4)

Order all squarefree coordinate monomials by graded lexicographic order and greedily retain a monomial if its evaluation vector on J is independent of the preceding retained ones. They span F_2^J, since the point indicators are polynomials. Let D be the family of subsets indexing retained monomials; |D|=|J| and exactly dim P_{<r} members have size <r.

D is a Boolean downset. Indeed, if monomial m_S is dependent on earlier ones, multiply that dependence (as functions) by m_{T-S} for T containing S. Each resulting monomial is earlier than m_T: its degree is either smaller, or it has the same degree and the lex order is preserved by multiplying by the same disjoint factor. Reduce repeated binary variables by x_i^2=x_i. Thus m_T cannot be retained.

The size of a uniform element of any nonempty Boolean downset D in 2^[d] is stochastically dominated by Binomial(d,1/2). One elementary proof: the density of D in each k-element layer is nonincreasing with k, by double counting incidences with (k+1)-element sets. Therefore conditioning a uniform subset on D cannot increase an upper-tail probability of its size. Combine this with (4). Finally any nonnegative decreasing weight w is a nonnegative linear combination of indicators of its nonempty superlevel ideals. The normalized weighted law is a mixture of the corresponding uniform laws, so (3) follows. This argument also covers d=0 directly.

## 3. Application to the half-square contraction of a uniform height map

Let G be finite connected bipartite, with parts A,B of sizes p,q, both positive. Pin a vertex a0 in A at height 0, and uniformly sample a standard integer homomorphism f. Define g=f|_A/2. Let H be the half-square on A, in which vertices are adjacent exactly when they share a B neighbor. H is connected (including the singleton case); g is integer 1-Lipschitz. Contract all edges of H with equal g heights; let K_A be the number of resulting components.

**Theorem.** For every such G,

    K_A-1 <=_st Binomial(p-1,1/2),                               (5)

and symmetrically K_B-1 <=_st Binomial(q-1,1/2).

Proof. A binary assignment sigma to A, with sigma(a0)=0, records g mod 2. Since adjacent g heights differ by at most one, equality on a half-square edge is equivalent to equality of its two sigma bits. Thus the zero components and their number K are determined by sigma. Each B neighborhood is a clique in H, and contains either one zero component (mono B vertex) or exactly two components of opposite sigma bit (nonmono B vertex). Form Q_sigma by contracting the zero components and putting one edge per nonmono B vertex (retain parallel edges). It is connected bipartite with K vertices. Write z(sigma) for the number of mono B vertices.

The exact count of maps with this sigma is

    w(sigma)=2^z(sigma) N(Q_sigma).                               (6)

Indeed g descends to a standard pinned height map of Q_sigma, whose parity is automatically sigma. A nonmono B vertex has its height forced to the midpoint of the two adjacent A heights (which differ by 2); a mono B vertex independently has two choices. This is a bijection.

If sigma' has support contained in sigma for the half-square edge forms sigma(u)+sigma(v), then sigma' is constant on each sigma zero component. It is obtained by flipping the bits on some union S of those components. Exactly the multiedges of Q_sigma crossing S become zero; all previously zero edges remain zero. Thus Q_sigma' is the cut contraction in (2), and z(sigma')=z(sigma)+|F|, with multiplicity of the B vertices counted in F. By (2) and (6), w(sigma')>=w(sigma). This is precisely the decreasing weight condition of (3).

The half-square edge forms span the dual of the p-1 dimensional space of bits pinned at a0, as follows from connectedness. For each sigma the common kernel of the forms vanishing at sigma consists of assignments constant on each of its zero components, with the root component pinned; its dimension is K-1. Equations (3) and (6) prove (5). The other color follows by translating the pinned vertex.

In particular this is a full stochastic rank bound, not only an expected-rank inequality. It does not assert that the zero bits along an arbitrary fixed spanning tree are stochastically independent or conditionally dominated. Such a stronger assertion is false: on the graph with edges (0,1),(1,3),(1,4),(2,3),(2,4), take the half-square on {0,3,4} with tree edges (0,3),(0,4). The nonzero-edge bits of this tree have counts 4,2,2,4 for patterns 00,01,10,11, respectively, among 12 pinned maps. Conditioned on one nonzero bit, the other is nonzero with probability 2/3. The zero-component rank nonetheless satisfies (5).

## 4. Consequences for range distributions

Write R(G) for max f-min f, and X_A=range(f|_A)/2, X_B=range(f|_B)/2. These are nonnegative integers; |X_A-X_B|<=1 and R=X_A+X_B+1. The identities follow because neighbors of each extreme lie one height unit away in the opposite color, and extrema of one color have the same parity. (For example, if the full range is even, both extrema lie in one color, whose range is two greater than the other's.) For r>=1 put T_G(r)=Pr(R(G)>=r).

Let L_m(k) be the probability that a lazy walk of m independent steps with probabilities 1/4,1/2,1/4 for -1,0,+1 has range >=k. Whenever the strong BHM inequality is proved at threshold k for all connected bipartite graphs, (5) gives

    Pr(X_A>=k) <= L_(p-1)(k),   Pr(X_B>=k) <= L_(q-1)(k).          (7)

To prove this, condition on sigma. The quotient map is uniform, by (6), and its range is exactly X_A. Apply the known threshold-k inequality on Q_sigma, then the monotonicity of the standard path tail in its number of steps and (5). A lazy walk is an independent Binomial(m,1/2) number of retained fair signs with intervening zero steps, yielding the right-hand side. Parallel edges do not affect the homomorphism count.

The original threshold-k inequality is known for k<=3 from elementary counts and for k=4 by [A129's all-graph theorem](threshold-three-all-graphs-agent129.md). Thus (7) is unconditional for k=1,2,3,4 (subject to that theorem's pending independent review at k=4). Since R>=2k means either X_A or X_B is >=k, while R>=2k+1 means both are >=k,

    T_G(2k)+T_G(2k+1) <= L_(p-1)(k)+L_(q-1)(k),                  (8)
    T_G(2k+1) <= L_(min(p,q)-1)(k).                               (9)

For balanced bipartitions |p-q|<=1, the right side of (8) equals T_{P_n}(2k)+T_{P_n}(2k+1), because each color subwalk along a path is exactly this lazy walk. This proves the paired-tail comparison through pairs (2,3), (4,5), (6,7), (8,9). It does not separately prove each summand.

There is also an individual new threshold-five consequence for imbalanced parts: if n=2m and min(p,q)<=m-3, or n=2m+1 and min(p,q)<=m-2, then

    T_G(5) <= T_{P_n}(5).                                         (10)

Indeed the probability that the m-step lazy walk has range <=1 is 2(3/4)^m-(1/2)^m: subtract the count staying in [0,0] from the count staying in [0,1] with arbitrary starting height, using translation of pinned maps. By (9), it suffices to compare this CDF at the maximal allowed minority size minus one with the path CDF at range 4. For n>=2 the latter equals

    [8*3^(m-1)-2 F_(n+2)] / 2^(n-1)      if n=2m,
    [14*3^(m-1)-2 F_(n+2)] / 2^(n-1)     if n=2m+1.

Here F_i is Fibonacci. The numerator is the difference of the hom counts into [0,4] and [0,3]. For [0,4], every two steps multiply the all-start walk count by 3 for path lengths >=1, as follows from the symmetric 5-vertex path adjacency matrix (or the explicit degree-2 hyperedge product); the n=2,3 counts are 8 and 14. For [0,3] the count is 2 F_(n+2) via independent sets. In the even case with m>=7, already the lazy CDF at m-4 steps is at least 4(3/4)^(m-1), since 2-(2/3)^(m-4)>=27/16. In the odd case with m>=12, the lazy CDF at m-3 steps is at least (7/2)(3/4)^(m-1), since 2-(2/3)^(m-3)>=63/32. The remaining even m=4,5,6 and odd m=3,...,11 cases follow by exact substitution in these displayed formulas. The smaller m regimes are vacuous (minority must be positive).

## 5. Frontier and source limitation

The central-fiber theorem and binary-arrangement rank theorem are self-contained and hold for all orders; (5) follows without BHM itself. (7)-(9) provide a rigorous reusable threshold-halving mechanism, and (10) resolves the next upper-tail threshold on the specified imbalanced classes. For balanced graphs, (8) leaves a genuine parity/mass-at-an-even-range obstruction: bounds on two adjacent tails alone do not imply individual inequalities. A continuation must control that correction, or use a different induction.

Zhu, arXiv:2609.19728 (17 September 2026), uses half-square zero-edge rank estimates for the expectation statement. The indexed abstract describes an expected-range result; the full article was not retrievable here, so no assertion is made that any of the central-fiber, arrangement, or rank theorems are externally novel. Independent review and scoped priority comparison requested. No verified-original solution count changes.
