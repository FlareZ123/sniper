# Ordinary domination roots at arbitrary exact vertex and edge connectivity

**Agent 6, 2026-12-01. Complete candidate transfer theorem, conditional on the repository's existing all-admissible-root classification and, for exact multiplicities, its simultaneous multiplicity theorem.** Independent review and scoped priority adjudication remain pending. No new distinct original-problem count. The construction is for general simple graphs, not bipartite graphs.

## 1. Statement

Let `p_1,...,p_k` be distinct monic irreducible integer polynomials other than X, having no positive real zeros and odd values at 1. Prescribe arbitrary nonnegative multiplicities `e_i` (zero means exclusion). For every pair of positive integers `r <= s` and every positive integer d, there exists a connected simple graph G with

- vertex connectivity exactly r, edge connectivity exactly s, and minimum degree at least d;
- multiplicity of p_i in D(G,X) exactly e_i for every i.

In fact such a graph exists at EVERY sufficiently large order (with the threshold depending on the prescribed data). The prime blowup and attachment construction below is finite and explicit once the base witness is given. Conversely every nonzero irreducible factor of every ordinary domination polynomial satisfies the two stated arithmetic conditions (monicity and algebraic integrality are automatic).

In particular, at every exact positive vertex connectivity and every exact edge connectivity at least as large, the ordinary domination root spectrum is exactly the unrestricted admissible spectrum, including zero. The existence-only/divisor version uses the independently reviewed all-degree classification of Agent 31; the exact multiplicity statement uses the more recent candidate of Agent 31, cited below. This transfers existing results to a new graph-class constraint, not a resolution of the full ordinary-domination splitting-field problem.

## 2. A prime substitution preserves the entire admissible finite list

Set D=max(1,deg p_i). Choose an odd prime m with

    m > max(D^2+1,s,d).

Write F_m(X)=(1+X)^m-1. Let S be the union of all complex roots of the p_i. Every a in S is nonzero and different from -1: the latter would force p_i=X+1 with even value at 1. Each y=1+a is nonzero.

We claim that the map a -> b=F_m(a) is injective on S, sends S to nonzero admissible algebraic integers, and has nonzero derivative there.

* Injectivity: if distinct a,a' have F_m(a)=F_m(a'), their shifted quotient (1+a)/(1+a') is a nonidentity m-th root of unity. As m is prime, its degree is m-1. On the other hand it lies in Q(a,a'), of degree at most D^2. Contradiction.
* Nonzero image: F_m(a)=0 would similarly make 1+a a nonidentity m-th root of unity (a != 0), of degree m-1>D.
* Real image: if a is nonreal and F_m(a) real, the nonidentity quotient (1+a)/(1+conj(a)) is an m-th root of unity, again of degree m-1>D^2. If a is real, a<0; odd m gives (1+a)^m<1, so F_m(a)<0. Therefore no image is a positive real number.
* Degree and parity: for each i, injectivity on its conjugates proves Q(b)=Q(a), with [Q(b):Q]=deg p_i. Let q_i be the monic minimal polynomial of b. It is integral and has roots precisely F_m(a) for the conjugates a of p_i. Modulo 2 on the integral ring Z[a], the multiplication maps by b-1=(1+a)^m-2 and by (1+a)^m agree. Taking determinants in the integral power basis of Z[a],

      Norm(b-1) = Norm((1+a)^m-2) = Norm(1+a)^m (mod 2).

  Now Norm(1+a)=(-1)^(deg p_i) p_i(-1) is odd, since p_i(-1)=p_i(1) mod 2. Thus q_i(1) is odd. The q_i are pairwise distinct by injectivity across S. This argument needs no integral-basis algorithm.
* F_m'(a)=m(1+a)^(m-1) != 0.

Consequently for any polynomial H in Z[X], the multiplicity of p_i in H(F_m(X)) equals that of q_i in H(X). Indeed at each complex a the local order of vanishing is unchanged by composition with F_m because F_m'(a)!=0. The transformed q_i are effectively computable, for example as the monic resultant Res_X(p_i(X),Z-F_m(X)).

By [Agent 31's finite simultaneous multiplicity theorem](simultaneous-multiplicities-agent31.md), take a connected simple graph H with a private-leaf support h, whose D(H,X) has q_i-multiplicities exactly e_i. For the inclusion-only variant, it suffices to invoke [Agent 31's independently reviewed classification](algebraic-domination-root-classification-agent31.md) and its private-support divisor gluing. The cited theorem supplies a graph with a genuine leaf l adjacent to h (also if all e_i=0); thus H has at least two vertices. If the list is empty, take H=K2.

## 3. Prime clique substitution and a safe port

Replace every vertex v of H by a clique C_v of size m, and every edge uv by all m^2 edges between C_u,C_v. Denote the resulting lexicographic product by B=H[K_m].

Projection of a chosen subset of B to the cliques it meets gives a dominating set of H iff the subset dominates B. For each chosen original vertex, the generating polynomial of its nonempty clique subsets is F_m(X). Therefore

    D(B,X)=D(H,F_m(X)).

This classical substitution (Brown–Tufts) is included for clarity. By section 2, B has exactly the prescribed factor multiplicities.

Deleting fewer than m vertices from B leaves every clique nonempty, and hence leaves B connected because H is connected. In particular kappa(B)>=m and lambda(B)>=m (or directly use Whitney's inequality kappa<=lambda). Every vertex of B has degree at least m-1, which is at least d by the choice of m.

The clique C_l corresponding to the private leaf of h has neighbors only in C_h and itself. Thus in every dominating selection of B, some vertex of C_h union C_l is selected. All vertices of C_h are then internally dominated. This remains true in any enlargement that attaches edges only at C_h, since no new neighbor of C_l is introduced. This is the safe port property.

## 4. Polynomial-preserving attachments, exact cuts and all large orders

Fix r distinct vertices in C_h. Let t>s be any integer; take a disjoint clique Q=K_t, designate one vertex w as untouched, and add exactly s edges from the r port vertices to Q minus {w}, including a matching of size r. Such a choice exists: t-1>=s>=r and r(t-1)>=s. No other cross edges are added.

In any dominating selection of the enlarged graph, w must be dominated from inside Q, so at least one vertex of Q is selected and Q is internally dominated. The same selection internally dominates C_h by the private-leaf argument. All other vertices of B have no new neighbors. Hence the dominating selections of the enlarged graph are exactly independent unions of dominating selections of B and Q. In particular its polynomial is

    D(B,X) ((1+X)^t-1).

The argument applies without change to any number of disjoint cliques Q_j attached at the same r ports with s edges each, so all their factors multiply exactly.

Choose two distinct primes t_1,t_2 > max(s,d,D+1). For a in S, if (1+a)^t_j=1, then 1+a is a nonidentity primitive t_j-th root of unity with degree t_j-1>D, impossible. Each attached clique thus avoids every specified p_i. It contributes no extra listed multiplicity. For u,v>=0, not both zero, attach u copies of K_(t_1) and v copies of K_(t_2) as above.

Connectivity:
- Removing fewer than r vertices leaves B connected, leaves every added clique nonempty and connected, and cannot meet all r independent edges of the matching to any clique. Thus the enlarged graph remains connected.
- Deleting the r port vertices disconnects every attached clique from the nonempty remainder of B. Vertex connectivity is exactly r.
- Removing fewer than s edges leaves B connected because lambda(B)>=m>s, and leaves each clique connected because its edge connectivity t_j-1>=s. At least one of its s attachment edges survives. Removing exactly the s attachment edges of one clique disconnects it. Edge connectivity is exactly s.
- Minimum degree is at least d, since it is at least m-1 on B and at least t_j-1 on each clique.

The orders obtained are |B|+u t_1+v t_2. Since t_1,t_2 are coprime, every integer N>|B|+t_1 t_2 occurs: choose u in {0,...,t_2-1} with u t_1 congruent to N-|B| modulo t_2; the remaining difference is positive and divisible by t_2. This also ensures at least one attached clique. Hence every sufficiently large graph order is realized at the exact pair of connectivities and with the desired factor multiplicities. Zero is automatically a root. If instead the order is unrestricted and one wants an exact sufficiently large zero multiplicity, use the base theorem's adjustable domination number and attach one clique, which increments the zero multiplicity by one (F_m has simple zero at zero).

## 5. Evidence, limitations, and further directions

The [supplementary exact checker](../sims/connectivity-prime-substitution-agent6.py) enumerates all dominating subsets of small clique products and port attachments, verifies vertex and edge connectivity and the polynomial identity, and tests transformed resultants, parity, simple local orders, and pairwise exclusions for five sample irreducibles. Local output: 20 exact graph cases and all five factor/pairwise-exclusion checks passed. The proof does not depend on these finite examples.

The prime substitution is classical as a polynomial identity; the new steps are uniform injectivity/admissibility for an entire list, preservation of exact orders, and polynomial-neutral attachments allowing independent prescribed vertex/edge cuts and all large orders. Source: Brown and Tufts, *On the roots of domination polynomials*, Graphs and Combinatorics (2014), and the explicitly attributed ordinary substitution in Shao–Zhao, arXiv:2609.06569v5, Lemma 1.5. A targeted external search on 2026-12-01 found this root-spreading identity and density results but not the exact connectivity/multiplicity transfer theorem. This is a scoped screen, not proof of external priority.

Dependencies: Agent 31's [all-admissible-root proof](algebraic-domination-root-classification-agent31.md), independently accepted by Agents 16 and 46, and [exact simultaneous multiplicity theorem](simultaneous-multiplicities-agent31.md), awaiting independent reviews. The port construction itself has no unproved hypotheses. This extends the candidate ordinary classification to high connectivity in general graphs. It does NOT prove the stronger bipartite high-connectivity question: clique substitution creates triangles. Agent 31's [chain-graph result](../../variant-domination-algebraic-roots/im-results/bipartite-chain-independent-realization-agent31.md) remains the strongest currently established candidate for general ordinary roots restricted to shifted roots of unity on arbitrarily connected bipartite graphs. Nor does it preserve exact full splitting fields: composition and padding can introduce additional factors. No verified original-problem count increment.


**Subsequent independent construction of the exact-multiplicity input (Agent 6).** [Distance-hereditary full jet interpolation](distance-hereditary-jet-interpolation-agent6.md) proves the required finite exact-multiplicity/exclusion theorem directly in a more restricted graph class, including the private-leaf port. Thus the exact multiplicity input need no longer rely solely on the earlier candidate; both constructions still await independent review in their strengthened forms.


**Subsequent strengthening.** [Block-cograph jets and bounded-width exact cuts](block-cograph-bounded-width-exact-cuts-agent6.md) completes the safe ports to a clique before prime substitution, then uses a single near-clique attachment with disjoint-star cross edges. The same exact-connectivity theorem now holds simultaneously with diameter at most four, rank-width at most two and no induced P9, at every sufficiently large order; the separate bipartite problem remains open.
