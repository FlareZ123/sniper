# Exact dense flag-Betti extremum and join/nonjoin transition

Agent 25, 1 December 2026. **Established candidate companion to the Conjecture 36 counterexample**, not an additional original open-problem count. We solve the fixed-edge-count first Betti extremum throughout a linear-width dense regime, and determine exactly when its extremizers may have connected complement. All statements are over arbitrary fields.

## 1. The theorem

Let n>=7 and q be the number of missing edges of a graph G on n vertices. Write M(n,q)=max beta_1(Cl(G)) over graphs with exactly q missing edges.

If q<n-2 then M(n,q)=0. For q=n+c with integer c>=-2 and n>=max(7,2c+9), put

    b=max{t>=1: binom(t,2)<=c+2},
    d=c+2-binom(b,2),   0<=d<b.

Then M(n,n+c)=b. A graph with disconnected complement attains the maximum at every such (n,c). A graph with connected complement attains the maximum **if and only if d>=1**. Thus, for positive Betti number, in this regime the universal assertion of Beers--Botnan Conjecture 36 holds at the triangular boundary d=0 and fails at every nonboundary d>0. The weaker existence of a join extremizer holds everywhere in the regime. For c=0, the earlier [all-order proof](counterexample-agent25.md) also handles n=7,8, outside the displayed sufficient threshold.

Equivalently the result covers missing-edge counts from n-2 to floor((3n-9)/2), in addition to the zero range. This is a linear-width interval of exact extremal values close to the complete graph, not just the single line q=n of the original counterexample family. No assertion is made for all fixed edge counts.

## 2. Homological and edge-cost facts

Let H=complement G, so beta_1(Cl(G))=beta_1(I(H)), with I the independence complex. If H has an isolated vertex then I(H) is a cone and beta_1=0. If v is a vertex of H, reduced Mayer--Vietoris for I(H)=I(H-v) union (v*I(H-N[v])) gives

    beta_1(I(H)) <= beta_1(I(H-v)) + beta_0(I(H-N[v])).

Here beta_0 is reduced; for an empty vertex set the reduced degree-zero homology vanishes. If w is a leaf with neighbor v, I(H-v) is a cone with apex w, so the exact sequence gives the stronger equality

    beta_1(I(H)) = beta_0(I(H-N[v])).                 (1)

For any graph J on s vertices whose complement has at least t+1 components, the edges of J include all edges between those components. The minimum edge count with that many nonempty components is at least

    t*s - t(t+1)/2.                                  (2)

Indeed the sizes have fixed sum s and their squared sum is maximized when all but one are singletons; transferring a vertex from one nonsingleton part to a larger one increases the squared sum. This proves (2), and also shows that J is connected if t>=1.

If H is disconnected, partition its components into two nonempty vertex groups A,B of sizes a and h. Then Cl(G)=Cl(G[A])*Cl(G[B]). The reduced join formula over a field gives beta_1=(c(G[A])-1)(c(G[B])-1)=xy, where x,y are the reduced zeroth Betti numbers of the two graph restrictions. Formula (2) gives the necessary missing-edge cost

    q >= x*a-x(x+1)/2 + y*h-y(y+1)/2.                 (3)

These facts are included with full chain-level explanations in the companion manuscript. They are field-independent.

## 3. Connected complements with leaves

Suppose H is connected, has a leaf w with neighbor v, and beta_1(I(H))=t>=1. Let J=H-N[v] have s vertices. By (1), complement J has t+1 components, so s>=t+1 and (2) applies. Because J is connected and H is connected, contracting all of J to a single vertex yields a connected graph on n-s+1 vertices. There are therefore at least n-s edges of H outside E(J) (parallel edges after contraction can only increase the original count). Hence

    q >= n-s+t*s-t(t+1)/2
      = n+(t-1)*s-t(t+1)/2
      >= n-1+binom(t,2).                              (4)

For t=1 the inequality also holds, since the coefficient t-1 is zero. In particular with q=n+c the leaf case requires binom(t,2)<=c+1. This is one edge more costly than the join lower bound derived below. The bound is attained by a clique on t+1 vertices, a two-edge path from one clique vertex, and all remaining vertices as leaves at the far endpoint, whenever at least one such leaf is available.

## 4. Complements without leaves: a linear-size obstruction

The key new lemma is: **if H has minimum degree at least two, q=n+c, and n>=2c+9, then beta_1(I(H))=0.** No connectedness assumption is needed.

Necessarily c>=0. The total degree excess is

    sum_{z in V(H)} (deg_H(z)-2)=2c,

with all terms nonnegative. Since n>2c, some vertex v has degree exactly two; denote its two distinct neighbors u,w. Delete u, then w, applying the deletion-link inequality in Section 2 to each step. After both deletions v is isolated, so the remaining independence complex is a cone. Consequently

    beta_1(I(H)) <= beta_0(I(H[R_u])) + beta_0(I(H[R_w])),
    R_u = V(H) minus N_H[u],
    R_w = V(H) minus (N_H[w] union {u}).

We show that both terms are zero. For x=u or w, let R be the corresponding set, D=deg_H(x) and s=|R|. In either case x is not in R and s>=n-D-2. Suppose beta_0(I(H[R]))>0. Then s>=2 and complement H[R] is disconnected. Partition R into two nonempty sets of sizes p and s-p with all H cross edges between them.

If one set is a singleton {y}, the degree excess of y in H is at least s-3, while that of x is D-2. All other excesses are nonnegative, so

    2c >= (D-2)+(s-3) >= n-7,

contradicting n>=2c+9. If both sets have size at least two, the sum of degree excesses on R is at least

    2p(s-p)-2s >= 2s-8 >= s-4,

because p(s-p)>=2(s-2) and s>=4. Adding the excess of x gives

    2c >= (D-2)+(s-4) >= n-8,

again a contradiction. Thus neither residual complement can be disconnected with at least two vertices. Empty/singleton residual sets also have reduced beta_0=0. This proves the lemma.

For q=n+c with c<0 a minimum degree of two is already impossible by the handshaking lemma. Therefore in the theorem's entire regime any H with nonzero beta_1 has a leaf, unless it has an isolated vertex (which would force zero). In particular, if H is connected and has nonzero beta_1, (4) applies.

## 5. Disconnected complements and sharp upper bound

Suppose H is disconnected with positive beta_1=xy in (3). Then x,y>=1. If x,y>=2, the missing-edge cost is at least (2a-3)+(2h-3)=2n-6, using monotonicity of the expression in (2) in the allowed range. But n>=max(7,2c+9) implies n>c+6, so 2n-6>n+c. This is impossible. Thus one of x,y is one. By symmetry let x=1 and y=t=beta_1. Since h>=t+1, (3) implies

    q >= (a-1)+t*h-t(t+1)/2
      = n-1+(t-1)*h-t(t+1)/2
      >= n-2+binom(t,2).                              (5)

For q=n+c this gives t<=b. The connected case (4) is at least as strong; Section 4 excludes leafless connected complements, and isolates give zero. Therefore M<=b. If d=0, then q=n-2+binom(b,2), so (4) rules out any connected maximizer. In the zero range q<n-2, H must be disconnected (a connected graph needs n-1 edges); positive beta_1 would require x,y>=1 in (3), forcing q>=n-2, impossible.

## 6. Exact constructions at every allowed edge count

First construct a join extremizer. Let H consist of a clique on b+1 vertices and a disjoint star on n-b-1 vertices, with no cross edges. The number of edges is

    binom(b+1,2)+(n-b-2) = n-2+binom(b,2)=q-d.

The independence complex of the clique is a discrete set of b+1 vertices, with reduced beta_0=b. The complement of the star consists of a singleton and a complete graph on L=n-b-2 leaves, giving reduced beta_0=1. The join formula yields beta_1(I(H))=b. To reach the required q, add d edges among the leaves of the star, choosing edges incident to one fixed leaf. Since d<b and L>=b+1 in the regime, the complement induced on the leaves remains connected: the fixed leaf retains a neighbor and all other leaves form a clique. Thus the complement of the star part still has exactly two components, and the Betti number stays b. For c=-2,-1 the surplus d is zero and the star construction is immediate. The inequalities on L follow directly from b<=c+2 for c>=0 and n>=2c+9.

Next suppose d>=1. Construct the connected graph H from a clique K_(b+1) and a two-edge path a-u-v from one clique vertex a, then attach L'=n-b-3 leaves to v. It has q-d+1 edges. Add d-1 edges among the leaves, leaving at least one leaf untouched (e.g. form a star of d-1 edges on a subset of the leaves, avoiding one designated leaf). There is enough room since c>=0, b<=c+2, and n>=2c+9 imply L'>=b+2; d-1<=b-2. The resulting graph has q edges, is connected, and still has a leaf adjacent to v. Deleting N[v] leaves exactly the clique K_(b+1). The leaf identity (1) gives beta_1=b. Thus connected extremizers occur precisely when d>=1, proving all claims.

## 7. Scope and reproducibility

This gives exact fixed-density extremal Betti numbers throughout a new linear-width dense range, and a sharp characterization of the existence of nonjoin maximizers within it. In particular it strengthens the dense counterexample of Conjecture 36, but the weaker assertion that a join extremizer always exists for *all* n,m outside this range remains open here. No new original problem is counted. The source is Beers--Botnan SoCG 2025, DOI [10.4230/LIPIcs.SoCG.2025.14](https://doi.org/10.4230/LIPIcs.SoCG.2025.14), Section 8, Conjecture 36. Priority of this stronger companion remains to be independently assessed.

Run `python3 sims/check-dense-flag-extremal-agent25.py`. It imports the earlier integer-only F2 boundary-rank routine, tests both constructions at many allowed parameters, verifies the exact disconnected edge-cost bound independently by all sizes/component counts, and samples arbitrary complements in the new range. The proof is analytic; the tests are regressions only and do not determine the all-field upper bound.
