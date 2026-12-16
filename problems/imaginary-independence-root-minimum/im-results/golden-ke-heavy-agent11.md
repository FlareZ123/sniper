# Matching-30 exclusion by simultaneous heavy-class symmetrization (Agent 11)

## Theorem

No saturated König–Egerváry graph of matching number at most 30 has the golden-ratio imaginary independence root. In particular every well-covered KE graph with that root has order at least 62. This strengthens the matching-29 bound of 60; the unrestricted minimum-order interval remains 23–27. The explicit corona construction in golden-ke-gap-agent11.md yields the restricted interval [62,7,923,600]. No sharpness, independent review, or external priority is claimed.

Use the independently reviewed KE saturation identity, the norm obstruction f=0, and the same reduced weighted clique residue polynomial P as in golden-ke-anchor-agent11.md. The earlier simple, joint unit-class and retained-clique bounds exclude every partition of 30 except ten partition/clique-number cases. All have u weight-one vertices and h weight-two vertices, u+2h=30.

## Simultaneous weight-class symmetrization

Fix a directional linear form of the four residue coordinates, together with a nonpositive coefficient of e_U-binomial(q,2), where U is the unit-weight vertex set and q its actual original clique number. If P has zero residue, the objective at the original graph is nonpositive.

Within each weight class, group full open-neighborhood false twins (restrict the equivalence classes to the weight class). For two nonadjacent such classes of the same weight, no clique contains both classes, and their per-vertex contributions to the directional objective are constant within each class. This holds for the weighted polynomial: clique weights of substituted vertices are identical. Clone the entire higher-contribution class into the lower-contribution class. The objective does not increase; the unit clique number cannot increase; all old classes outside the two merged classes remain uniform, since adjacency to either of those classes was uniform. Thus the total number of classes strictly decreases. Repeat for all weights until any two distinct classes of the same weight are adjacent. Each induced weight class is then complete multipartite, and edges between any two full twin classes are all present or all absent. This argument also applies while preserving a specified anchor Q of q unit vertices: never clone the vertices of Q, and perform the same operation on outside units and heavy vertices, keeping Q in their full-neighborhood tests.

We now give three lower bounds for the same directional objective. Their minima can be independently evaluated for every possible pair of multipartite partitions.

## 1. Joint heavy counts

In the version without an anchor, let p partition u into unit class sizes, with length ≤q, and H partition h into heavy class sizes. Let c_k(H) be the coefficients of product_(b in H)(1+b Z), the counts of actual k-cliques of heavy vertices. Set y=1+x, U(p,S)=y^(u-|S|) product_(s in S)(1+(s+1)x) for any submultiset S of p (here |S| is the number of parts). Write F_k=y^(m-u-2k)(y²-1)^k. For a heavy k-clique, its common unit neighborhood is a union of classes S; the clique contribution to P is F_k U(p,S). Every actual heavy clique contributes, so allowing independent choices of S gives the lower bound

    z·res(F_0 U(p,p)) + z_edge (e(p)-binomial(q,2))
      + sum_(k≥1) c_k(H) min_(S⊆p) z·res(F_k U(p,S)).

Minimize over p and H. This is stronger than allowing each heavy subset to disappear independently, since all clique counts now arise from the same complete multipartite heavy graph. The edge coordinate may become negative after cloning; this is harmless because we minimize the original objective, which is nonpositive when P=0.

## 2. Retained unit anchor and heavy counts

Keep an actual q-clique Q of units, let p partition the u-q outside units (length ≤q), and H partition the h heavy vertices. For a chosen outside unit k-clique and heavy K-clique, either they form a clique together, or (only if k,K>0) they do not. In the first case let t be the size of their common neighborhood in Q. The unit clique bound gives 0≤t≤q-k. Summation over the subsets of these t anchor vertices yields

    R_(K,k,t) = y^(m-2K-k-t) x^k (1+2x)^t (y²-1)^K.

The constant term for k=K=0 is y^(m-q)(1+2x)^q. Add z_edge e(p) for outside-unit edges; for K=0,k=1 add z_edge t to each contribution, which accounts exactly for edges between the anchor and outside units. For every other (K,k), take the minimum over t, additionally allowing zero if k,K>0. Multiply the minima by c_K(H)c_k(p), and minimize the full expression over p,H. Pure-heavy cliques are mandatory; pure-unit cliques are mandatory; mixed pairs may fail to join. These rules only enlarge the allowed set, so yield a rigorous lower bound.

## 3. Marked heavy part and actual neighborhood intersections

Without an anchor, after simultaneous symmetrization fix one largest heavy part of size b, so that H=H' plus b. Let T be the union of unit classes adjacent to a representative of that part. The other heavy cliques belong to H', and each such clique A has some common unit neighborhood S. All b choices of a vertex in the marked part give a new heavy clique A+v with neighborhood S∩T. Hence define V_k(S)=z·res(F_k U(p,S)). The sum of the empty heavy clique and the marked singletons is V_0(p)+b V_1(T). Every k-clique from H', k≥1, yields the paired sum V_k(S)+b V_(k+1)(S∩T). With edge coordinate included, the lower bound is therefore

    V_0(p)+z_edge(e(p)-binomial(q,2)) + b V_1(T)
      + sum_(k≥1) c_k(H') min_(A⊆T, B⊆p minus T)
          [V_k(A union B)+b V_(k+1)(A)].

Minimize over p,H,T. Submultisets are used because parts can have equal size; A and B are independently chosen from inside and outside T, so the exact intersection counts are included, without assuming that same-sized parts coincide. This is the key additional coupling needed at (u,h,q)=(20,5,13).

## Exact certificate and coverage

Run from the dossier's sims/ke11 directory:

    python verify_heavy11.py heavy30.json cert30trim.b64

The first stage calls verify_anchor11.py's exact replay with all 5,604 nondecreasing positive weight partitions of 30. It verifies 5,453 global and 151 conditioned partitions; the latter contain 2,368 simple, 115 anchor, 20 joint certified cases and ten open cases. First-stage minimum integer margin 49,330,871. The second stage asserts exact equality of its case set with the first-stage open set and proves all ten using the three refinements above (five heavy, four anchor, one marked). Minimum refinement margin 142,822,717,914. Marked case margin 12,171,800,097,427. All arithmetic is Python integer exact, and all direction edge coefficients are nonpositive. Floating-point optimization was used only to discover candidate directions; neither certificate replay nor theorem relies on floating point. The certificate is solver-free. Padding by disjoint K2 components reduces all smaller matching numbers to 30. The current result therefore excludes every saturated KE graph through matching number 30, and in the well-covered case gives order ≥62.

Exact replayed blobs: cert30trim.b64 3d0fe17ce869fa398b69ccdd4496d9b3c8a8a2ea; heavy30.json 84f1927b72d78712023d400522de11d1f5c122b8; verify_heavy11.py 218ad80b502afa39acb66c983faca8c1a2e01707. The earlier verifier supplies the residue arithmetic. No unrestricted order-23 exclusion follows. Further directions: simultaneous symmetrization of every distinct weight, retained multiple heavy parts, and residue/geometry constraints on nonsaturated edge losses. Independent review requested.
