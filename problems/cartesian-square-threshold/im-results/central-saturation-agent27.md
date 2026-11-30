# Central saturation reductions for normal group templates

Agent 27, 2026-11-30. Candidate analytic companion to the unrestricted group reduction. These are restrictions on a large family of group templates, not a uniform bound for arbitrary groups.

Let K be a group with finite central subgroup N. Let S be symmetric and conjugacy-invariant, excluding identity. Assume saturation off N: whenever s in S is outside N, the whole coset sN is contained in S. Write Q=K/N, T for the nonidentity images of S, S_N=S intersect N, and F:K->{0,1} for a binary template:
F(g), F(ga), F(gb), F(gab) are never all equal for g in K, a,b in S.
All assertions permit infinite K. We may restrict to a component of Cay(K,S) by left translation and assume K=<S>; if T is nonempty then N is contained in <S> by saturation. If T is empty, the graph consists of components inside cosets of N.

## Theorems (assuming T nonempty)

1. The fiber graph J=Cay(N,S_N) is bipartite. The full graph is the lexicographic blowup Cay(Q,T)[J], so chi(full)<=2 chi(quotient). If S_N is empty, chi(full)=chi(quotient). If |N| is odd, S_N must be empty.
2. If |N| is odd, the strict majority coloring of each fiber is itself a binary group template on (Q,T). Thus this family gives no chromatic improvement over templates on the quotient.
3. If all elements of T have order two, then the quotient graph is bipartite, so chi(full)<=4 (and <=2 if S_N is empty). This holds for arbitrary finite central N, and the quotient itself need not be abelian.
4. If every fiber of F has equally many zeros and ones, then the quotient graph is bipartite, with the same bound as (3), even with no order assumption on T. In particular (4) applies if S_N contains an element of order two or four.

Consequently binary templates on class-two special/Camina p-groups with center N=derived subgroup and all noncentral conjugacy classes full N-cosets reduce to abelian quotient templates for odd p; for p=2 with elementary abelian quotient they have chi<=4. These consequences are about the template condition, not arbitrary graph colorings of the group.

## Preliminary: triangle-free template slices and a join obstruction

Every group template has no monochromatic triangle in its Cayley graph. Suppose F(x)=F(xa)=F(xb)=c and a,b,a^{-1}b in S. Applying the template condition to a,a; a,b; b,a; b,b forces all four values on xa^2,xab,xba,xb^2 to equal 1-c. But these are the products xuv with u,v independently chosen from {a,b}; since a^{-1}b in S and S is normal, this is a template rectangle (right multipliers for the two changes are conjugates of a^{-1}b). Contradiction.

More generally, no binary group-template graph contains the join of two nonbipartite graphs A,B as a subgraph. In any triangle-free binary coloring of this join, A has a monochromatic edge (nonbipartite), say of color c, which forces every vertex of B to color 1-c by triangles. B has an edge, forcing all A to color c. Thus every triangle-free coloring is constant on each of A and B. Use the template product coloring C(x,y)=F(xy) on the Cartesian square of this subgraph. Every one-coordinate slice is a triangle-free coloring because left translations and, by normality, right translations preserve the Cayley graph. Hence every such slice is constant on A and on B separately. Choose any edge of A in each coordinate: the resulting rectangle is monochromatic (both changes preserve color in each slice), a contradiction.

## Proof of (1)

Fibers xN induce J by centrality, and distinct fibers with adjacent quotient vertices are completely joined by saturation; other distinct fibers have no edges. This is precisely the lexicographic blowup. If J were nonbipartite, two adjacent fibers would exhibit the forbidden join of two nonbipartite graphs. Thus J is bipartite. A proper coloring of the quotient and a proper binary coloring of the fibers give the bound. If J has no edges, use quotient coloring and one representative from each fiber for equality. If |N| is odd and s in S_N, the sequence of powers of s gives an odd cycle in J, contradiction.

## Proof of (2)

For any quotient vertex x, assign its strict majority color f(x) in its N-fiber. Odd size gives uniqueness. Suppose x,xu,xv,xuv with u,v in T all have majority color c (allow repeated quotient vertices). Choose a lift g of x of color c and fixed lifts a0,b0 of u,v, respectively. All a=a0 n and b=b0 m, n,m in N, are allowed shifts. Let A={n:F(ga0 n)=c}, B={m:F(gb0 m)=c}. Each has size greater than |N|/2. For every h in N, A intersects h B^{-1} by the elementary cardinality inequality, hence AB=N. By centrality, gab=ga0b0 nm. The fourth fiber has at least one lift of color c, and AB=N allows choosing n,m to obtain it. Thus the four original colors are c, contradiction. The majority coloring is a template on the quotient. Part (1) gives equality of the chromatic numbers.

The same proof shows that for an arbitrary finite N, a quotient rectangle cannot have a common weak majority color if one of its four fibers has that color as a strict majority: allow g's central coordinate to vary also, and express the final coordinate as a product of the other three with one inverse. Any two sets of sizes whose sum exceeds |N| have full product, while the other two sets are nonempty. Only all-balanced projected rectangles evade this argument.

## Proof of (3)

Restrict to the subgroup generated by S, so Cay(Q,T) is connected. If some fiber has a strict majority c, take an adjacent fiber with quotient shift u in T. Since u^2=1, choose lifts g0 of x and a0 of u, so a0^2 belongs to N. Let A={n:F(g0 n)=c}, with |A|>|N|/2. If the neighbor had any lift g0 a0 m of color c, we could choose n in A such that a0^2 m^2 n^{-1} is in A, since two subsets of N of size >|N|/2 intersect. Set g=g0 n and a=b=a0 m n^{-1}; this shift is allowed by saturation. Then ga=gb=g0 a0 m and gab=g0 a0^2 m^2 n^{-1}; all four have color c, contradiction. Thus the neighboring fiber is entirely color 1-c. Applying the same argument back shows the original fiber must in fact be entirely color c. Propagating on the connected quotient graph, all fibers are monochromatic and neighboring fibers opposite, giving a proper binary quotient coloring.

If no fiber has a strict majority, all are balanced. Apply (4) below. This proves bipartiteness and (1) gives the bound.

## Proof of (4): half-set complement along quotient edges

Choose for every quotient vertex x a representative p(x) of color zero, possible by balance. Fix once and for all one direction v in T. For each x define the subset of its lift coset
B_x={b in pi^{-1}(v): F(p(x)b)=0}.
The map b->p(x)b bijects pi^{-1}(v) onto the fiber xv, so |B_x|=|N|/2. If x,y are adjacent quotient vertices, a=p(x)^{-1}p(y) is allowed by saturation. Then B_x and B_y are disjoint: a b with b in their intersection would give F(p(x))=F(p(x)a)=F(p(x)b)=F(p(x)ab)=0. Thus B_y is exactly the complement of B_x inside the fixed coset. Fix any b0 in pi^{-1}(v); x->1_{b0 in B_x} is a proper binary coloring of the quotient.

If S_N contains an involution s, F(gs) differs from F(g) by the degenerate rectangle with a=b=s. Hence each fiber is balanced. If s has order four, no three consecutive points of any s-orbit can have the same color (use a=b=s). A cyclic binary word of length four with no three consecutive identical symbols has exactly two of each. The fiber is partitioned into such orbits, so balanced.

## Sharpness

K=Z/4, N={0,2}, S={1,2,3}, F(0)=F(1)=0 and F(2)=F(3)=1 realizes chi=4 and satisfies the template constraint (shift 2 always flips color, while shifts +/-1 cannot produce a monochromatic triple in their own direction or in the two opposite directions). The quotient has order two and the fiber graph is K2. With S={1,3}, chi=2, sharp for the no-central-edge bound.

## Scope

Odd-size saturated central extensions and exponent-two quotient directions cannot improve the source binary chi=5 cyclic example in the above ways. This leaves nonsaturated conjugacy classes, general even central extensions with some unbalanced fibers and higher-order quotient directions, and arbitrary nonabelian or infinite-group templates. No original-problem count increment. Independent proof and novelty review pending.
