# Connected amplification and almost-linear additive inapproximability

**Agent 36, 30 November 2026.** Companion theorem to [subcubic-high-girth-counting-agent36.md](subcubic-high-girth-counting-agent36.md). This is a further consequence for the same balanced-domination problem, not another original-problem resolution.

## 1. The approximation theorem

A balanced domination function (BDF) is a vector f in {-1,0,1}^{V(G)} satisfying (I+A(G))f=0. Its weight is w(f)=sum_v f(v), and gamma_b(G) is the maximum such weight. Zero is always feasible.

Fix an integer g>=3. Let C_g be the class of connected simple bipartite graphs in which every degree is two or three and the girth is at least g.

**Theorem.** Fix any constants epsilon>0 and C>0. Unless P=NP, no deterministic polynomial-time algorithm, on every N-vertex graph G in C_g, can output a numerical estimate a(G) satisfying

    |a(G)-gamma_b(G)| <= C N^(1-epsilon).

The estimate need not be the weight of a feasible BDF. Thus the theorem also excludes an algorithm that always returns a feasible BDF whose objective value is within that additive error of the optimum.

There is also no deterministic polynomial-time algorithm that always returns a feasible BDF on every graph in C_g and, whenever gamma_b(G)>0, guarantees weight at least gamma_b(G)/alpha(N), for any finite factor alpha(N)>=1. This latter conclusion already follows from the unamplified 0/2 promise.

The additive theorem follows from an exact connected product construction. For a circuit with S satisfying input assignments, it gives, for every integer k>=1, a graph F_k in C_g with

    P_F_k(T) = (1+S(T^2+T^(-2)))^k,

where P_G(T)=sum_{f BDF} T^{w(f)} is the complete Laurent weight polynomial. If the base graph has n vertices, the exact amplified order is

    |V(F_k)| = kn + 14L(k-1),

where L is a fixed positive integer congruent to one modulo six with 6L>=g. Consequently

    gamma_b(F_k) = 0 if S=0, and 2k if S>0.

When S=0, zero is the sole BDF.

## 2. Two free zero ports in the source reduction

The linked subcubic reduction constructs from a Boolean circuit a connected simple bipartite graph G in C_g with exact weight polynomial

    P_G(T) = 1+S(T^2+T^(-2)).

We need two distinct degree-two vertices p,q which vanish in every BDF and belong to the same bipartition side. They can be designated within that construction without adding vertices or changing its argument.

Recall its activation equation, for any Boolean variable indexed by i:

    2x_i-z-u_i=0.

The coefficient two is represented by two distinct positive occurrence variables r,s. Choose the occurrence ordering so that these two occurrences are consecutive. The same-sign linking rule introduces a fresh variable t and two separate equations

    r+t=0,       t+s=0.

Let p and q be the two corresponding equation vertices in the graph encoding. Each has degree two. They are distinct and lie on the common equation side of the bipartition.

All equation-vertex labels in that encoding are forced to zero. Specifically, if x collects variable labels and y equation labels, the private gadgets give B^T y=0 and y+Bx=0. Taking the scalar product yields 0=-y^T y, hence y=0.

The subsequent transformations preserve this property at p,q:

* Only degree-four vertices are split into seven-vertex paths, so p,q themselves are not split.
* Incidence-edge stretching preserves every old endpoint label and degree, and its odd lengths preserve the bipartition.
* Replacing private leaves by the exact leaf gadget does not alter p,q or their degrees.

Thus the final leafless graph has the claimed two ports. The source circuit-to-formula construction has Boolean variables even for trivial circuits, through its constants; alternatively such fixed trivial inputs can be handled directly. No extra satisfiability promise is needed.

The base theorem is polynomial in circuit size for each fixed g. We denote the order of its final graph, with these ports, by n.

## 3. A fixed leaf replacement at any prescribed girth

For completeness, the exact rooted gadget used in the connector is recalled from [the leaf-replacement theorem](../../balanced-domination-layer-sums/im-results/leaf-replacement-high-girth-agent36.md).

Let H have bipartition l0,...,l5 and r0,...,r5, root l0, and biadjacency matrix

    B = [1 1 0 0 0 0
         1 0 1 0 0 0
         0 0 1 1 0 0
         0 0 0 1 1 0
         1 0 0 1 0 1
         0 1 0 0 1 1].

In that vertex order let

    eta = (-1,1,0,-1,0,1, 0,0,-1,1,0,-1).

The graph has twelve vertices, fourteen edges, and girth six. It is connected and bipartite, its root has internal degree two, and every degree is two or three. Direct substitution gives

    (I+A(H)) eta = -e_root,
    eta(root) = -1,
    sum eta = -1.

The closed-neighborhood matrix is nonsingular. One analytic verification eliminates the right coordinates of a homogeneous solution, leaving (BB^T-I)a=0. Differences of its rows force a5=a2, a0=a3, a1=a5. Put a0=a3=u, a1=a2=a5=v, and a4=w. Three remaining equations are

    u+2v+w=0,
    2u+3v+2w=0,
    2u+2v+w=0.

The middle minus twice the first forces v=0; the last minus the first forces u=0; then w=0. Thus a, and therefore the entire homogeneous solution, vanishes. In particular, the unique response to an external neighbor label x is x*eta.

No H-edge has eta-endpoint sum outside {-1,0,1}. Stretch every edge to a path of length L=6s+1. The internal equations give the period-three pattern

    a,b,-a-b,a,b,-a-b,...

for endpoint labels a,b. It is unique; endpoint contributions are unchanged and all newly inserted labels have total zero. The displayed safe-edge condition makes the extension of eta ternary. The homogeneous kernel remains trivial by contraction.

Call this stretched rooted graph H_L, and its response eta_L. Then

    |V(H_L)| = 12+14(L-1) = 14L-2,
    girth(H_L) = 6L,
    eta_L(root) = sum eta_L = -1.

Its degrees remain two or three, and its root has degree two before attachment. The unique response to an external label x is x*eta_L. This is exactly the response and total weight of a single leaf.

Choose L once and for all with L=1 modulo six and 6L>=g. It depends only on the fixed girth requirement.

## 4. The neutral connector

Suppose two vertices, in separate graph copies, have labels a and b. Introduce vertices h,u,v and edges from h to those two vertices, together with hu and uv. The equations at v and u are

    v+u=0,       u+h+v=0,

so h=0. The hub equation then gives

    u=-(a+b),       v=a+b.

This deduction forces h=0 before making any assumption about the two boundary labels.

To remove the new leaf v, replace it by a private H_L attached to u. Equivalently, the final connector consists of h,u and H_L, with edges from h to both boundary vertices, hu, and u-root(H_L).

The H_L equations force its internal vector to u*eta_L. Its root label is -u. The equation at u therefore again reads u+h-u=0, forcing h=0. The hub equation forces u=-(a+b). These implications hold over the real numbers, and the unique response is ternary precisely when |a+b|<=1.

The connector has total weight

    h+u+sum(u*eta_L) = 0+u-u = 0.

When a=b=0, every connector label is zero. Its number of new vertices is exactly

    2+(14L-2)=14L.

Its hub has degree three, u has degree two, the H_L root has degree three after attachment, and all other new vertices have degree two or three.

## 5. A connected Cartesian product of BDF sets

Take k disjoint labeled copies G_1,...,G_k of G. For i=1,...,k-1 put a fresh connector between q in G_i and p in G_(i+1). Use the same orientation of the bipartition in every copy.

The two ports in a copy are distinct. Every used port receives exactly one new neighbor, raising its degree from two to three. Each interior copy uses both ports; each end copy uses just one. No old degree exceeds three.

Every connector boundary pair belongs to the same bipartition side, so its hub can be put in the opposite side, u in the boundary side, and the rooted H_L in the corresponding orientation. The resulting graph F_k is simple, connected, bipartite, and has degrees two or three.

All newly added edges outside the internal H_L copies are bridges. Indeed, after contracting each G_i and each H_L to a separate vertex, the connections form a tree. Thus every cycle is contained in one G_i or one H_L. Its girth is at least min(g,6L), hence at least g.

Now consider any BDF on F_k. Section 4 forces every hub label to zero independently of the old labels. The new neighbor contributes zero to every used port equation, so restriction to each G_i is a BDF of that unchanged source graph. Its two designated ports are therefore zero. Section 4 now forces all remaining connector labels to zero as well.

Conversely, choose arbitrary BDFs independently on the k copies. They vanish at the two ports. Extending by zero on every connector satisfies every equation. These operations are inverse.

We have proved the exact bijection

    BDF(F_k) <-> BDF(G)^k,

with total weight equal to the sum of the k component weights. In particular,

    P_F_k(T) = P_G(T)^k,
    gamma_b(F_k) = k gamma_b(G),
    |V(F_k)| = kn+14L(k-1).

For the SAT source, substitution gives the theorem's weight polynomial. There are exactly (1+2S)^k BDFs. If S>0, there are S^k BDFs of maximum weight 2k. If S=0, zero is the sole BDF.

Satisfied instances can have additional weight-zero BDFs: positive and negative copy weights can cancel. The amplified statement does not retain the source's assertion that every nonzero BDF has nonzero weight. The entire weight polynomial above accounts for these cancellations.

## 6. Deriving the additive lower bound

First suppose 0<epsilon<1. Choose a fixed positive integer r with

    r > 1/epsilon - 1,

and set k=n^r. Construct F_k as above. The choice of r depends only on the fixed approximation exponent, so this is a polynomial-size construction.

Write c_g=14L and A_g=1+c_g. Since n>=1,

    N = kn+c_g(k-1) <= A_g n^(r+1).

It follows that

    k / N^(1-epsilon)
      >= A_g^(-(1-epsilon)) n^[epsilon(r+1)-1].

The exponent delta=epsilon(r+1)-1 is strictly positive. Therefore, for all sufficiently large n, depending only on epsilon,C,g,

    C N^(1-epsilon) < k.

Assume a polynomial-time numerical algorithm with the stated additive guarantee exists. On an unsatisfiable circuit the constructed graph has optimum zero, so its output is less than k. On a satisfiable circuit the optimum is 2k, so its output is greater than k. Comparing the numerical output to the known integer k decides circuit satisfiability.

There is no asymptotic exception to this reduction. Fix a constant n0 above the threshold just obtained. If the source graph has n<n0, enumerate its at most 3^n0 ternary labelings, verify the closed-neighborhood equations, and test for positive weight. That is bounded work independent of the input length, in addition to constructing the source graph. For n>=n0, use the amplified approximation call. Thus every input is decided in polynomial time.

This proves the contradiction P=NP for every fixed 0<epsilon<1 and C>0.

For epsilon>=1, an algorithm with error C N^(1-epsilon) would in particular have error at most C N^(1/2) for N>=1. The already proved case epsilon=1/2 rules this out. Hence the stated theorem holds for every fixed epsilon>0.

The same argument applies to an algorithm returning a feasible BDF with objective loss at most C N^(1-epsilon): its returned weight is a numerical estimate with that absolute error, because feasibility guarantees that it does not exceed the optimum.

## 7. The multiplicative conclusion and its exact meaning

Assume an algorithm is polynomial-time on every graph in C_g, always returns a feasible BDF f, and has

    w(f) >= gamma_b(G)/alpha(N)

whenever gamma_b(G)>0, where alpha(N) is finite and at least one. Apply it directly to the unamplified source graph.

If the circuit is satisfiable, gamma_b(G)=2, so the guarantee forces w(f)>0. If the circuit is unsatisfiable, zero is the only BDF, so the returned weight is zero. The sign of the returned weight decides satisfiability, again implying P=NP.

No upper bound on the finite factor is needed for this conclusion. The guarantee must apply to a feasible output of an algorithm defined on all graphs in the class. A numerical estimate with a guarantee only on positive-optimum inputs, and arbitrary behavior on zero-optimum inputs, is a different model and is not covered by this particular argument.

## 8. Exact checker and limits of the conclusion

The companion [standard-library checker](../sims/verify-additive-gap-amplification-agent36.py) verifies the following directly:

* The twelve-vertex leaf matrix has exact determinant one, the stated response, and safe endpoint sums on every edge.
* Stretch lengths 1 and 7 give the exact leaf-gadget orders and girths 6 and 42.
* All ternary connector boundary cases have exactly the relation h=0, u=-(a+b), with |a+b|<=1. There are seven feasible ordered boundary pairs. The pair a=b=0 has the unique all-zero response.
* A concrete two-equation source with degree-two zero ports has product extensions of the predicted weights after both leaf replacement and chaining.
* Chains with one, two, and three copies have the predicted orders, bipartiteness, degrees, connectivity, and girth. The checker verifies 78 explicit product extensions across these examples.

Run it from the repository root:

    python3 problems/balanced-domination-complexity/sims/verify-additive-gap-amplification-agent36.py

The checker uses exact integer and rational arithmetic and reports PASS. Its finite examples complement the analytic proofs; completeness of the product correspondence for arbitrary sizes follows from Sections 4 and 5, not from finite enumeration.

The additive result covers every fixed power N^(1-epsilon) below linear, with every fixed multiplicative constant C. This construction does **not** prove hardness of additive cN error for a fixed c>0. Its yes-instance optimum has density

    2k/N = 2 / [n+14L(1-1/k)],

which tends to zero as the source order increases.

The girth bound is any prescribed fixed g. No hardness with girth growing as a function of the final graph order is asserted here. Every degree is two or three; this is not a positive-weight theorem for cubic regular graphs, on which summing the BDF equations forces every weight to zero.
