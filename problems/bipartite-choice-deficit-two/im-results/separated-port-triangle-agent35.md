# Separated matching-interface gluing and arbitrary-weight triangle expansions

Agent35, directed task #2177, 2026-12-03. The theorem below is a new partial result for pair-supported normalized weighted families. It does not settle the general Allagan et al. weighted inequality; independent review and external priority are pending.

## 1. Definitions and statement

A weighted graph has symmetric edge masses x_ij >= 0 and private masses y_i >= 0; a row is normalized when y_i + sum_j x_ij = 1. A minimal cover consists of singleton components (private colors) and vertex-disjoint nonempty stars. A one-edge star (dimer) is counted once. Its weight is the product of selected private and edge masses, and W is the sum of weights. The support graph uses the positive edge masses. In a pair-supported family with positive support weights, the deficit is the matching number nu. A vertex of a cover is *eligible* if it is an endpoint of a dimer or the center of a star with at least two edges; otherwise it is *noneligible* (a monomer or a leaf of a larger star). Raw vertex deletion removes a vertex and its incident edges without transferring their masses; normalized restriction transfers the lost edge masses to private masses.

**Theorem 1 (separated matching-interface gluing).** Let H and K be normalized weighted graphs on disjoint vertex sets. Choose distinct old ports u_1,...,u_k in H and distinct new ports v_1,...,v_k in K. The old ports have pairwise support distance at least six (infinity permitted). Join u_i to v_i by an edge of mass a_i, reducing the private masses at the two endpoints by a_i, and assume these reductions are feasible. Let G be the resulting graph. Let K+ be obtained instead by joining each v_i to its own fresh leaf by an edge of mass a_i, taking the leaf's private mass to be 1-a_i and reducing the private mass at v_i as above. Then

    W(G) >= W(H) W(K+).

There is no separation requirement on the new ports, and K need not be connected or have bounded degree. The bound is attained when H consists of isolated ports and arbitrary disjoint additional components. It is not asserted for nonseparated old ports. This is different from the earlier single-cut-vertex product gluing and two-boundary length-three path comparison: an arbitrary new graph and an arbitrary number of ports are allowed, at the price of separation in the old graph.

**Theorem 2 (triangle-block expansions).** Suppose the vertices of a normalized weighted graph G are partitioned into m triples. Edges between triples form a matching of physical vertices, and between any two triples there is at most one edge. The simple quotient graph Q on the triples has girth at least five. Internal edges in each triple may be arbitrary, including zero; all weights are arbitrary feasible nonnegative reals. Then, with n=3m,

    W(G) >= (121/1600)^(m/4) = (121/1600)^(n/12).
    W(G) >= (1-e^(-1))^nu(G).

The rate (121/1600)^(1/12) is about 0.806409, strictly larger than sqrt(1-e^(-1)). The class includes genuine triangle-expanded cubic graphs, so positive triangle mass may be proportional to n, and no small-weight or near-uniform restriction is imposed. Theorem 2 uses exact finite continuous certificates only for three local bounds on a graph of at most six vertices; all gluing and arbitrary-order arguments are analytic.

## 2. Nonnegative separated-port tensor

Reduce the private mass of H at u_i by a_i to obtain a raw graph H0, and let r_i=1-a_i. Temporarily assume every r_i>0; zero cases follow by continuity, scaling the attachment masses toward zero while preserving normalization of H and K. For a state sigma in {D,N,E}^k, define h(sigma) to be the raw cover weight after deleting the ports in state D, with all remaining state N/E ports constrained to be noneligible/eligible respectively. All other vertices are covered with no condition. In the following local formulas a deletion is always raw.

Apply the invertible coordinate transform

    (D,N,E) -> (N,A,B),  A=rD-N,  B=E-A

to the tensor h, independently at every port (r is its own r_i). Every resulting coefficient is nonnegative. We prove this using identities that are valid in a partially normalized raw graph X (all row sums <=1), with constraints on eligibility at vertices at distance >=3 from the vertex i under examination. Set R=X-i. Use D,N,E for the weights under deletion, noneligibility and eligibility at i, keeping the other conditions. Let r be the row sum at i. A noneligible i is either a monomer or a leaf attached to a vertex j eligible in the cover of R: deleting i's leaf edge leaves j eligible, even if the remaining star is a dimer. Conversely these extensions give exactly all noneligible cases. They preserve the status of other constrained vertices: if the remaining component is a dimer, its other endpoint can change status, but it is at distance at most two from i. Thus

    N = y_i W(R) + sum_j x_ij W(R, j E),
    A = sum_j x_ij W(R, j N).                                      (1)

Here and below W includes all surviving old constraints. Every eligible i belongs to a dimer or is the center of a star. Removing the whole component gives

    E = sum_j x_ij W(R-j)
      + sum_{S subset N_X(i), |S|>=2} (prod_{j in S} x_ij) W(R-S).   (2)

When the other constraints are at distance >=4 from i, they are at distance >=3 from every neighbor j in R. Apply (1) at j in R, writing r_j^R for its remaining raw row sum. Subtract (1) from (2) to get the nonnegative identity

    B = sum_j x_ij [(1-r_j^R) W(R-j)
          + sum_{l in N_R(j)} x_jl W(R-j, l N)]
      + sum_{S subset N_X(i), |S|>=2} (prod_{j in S} x_ij) W(R-S).   (3)

All coefficients are nonnegative since row sums in raw restrictions are <=1. The identities also hold in the presence of deletions far from i: simply work in the graph remaining after those deletions.

Transform the ports one at a time. Equations (1) and (3), and the trivial N state, express each transformed entry as a nonnegative linear combination of raw cover weights with added deletions within distance one and new noneligibility constraints within distance two of the transformed port. They remove the current port state (or replace it by the N constraint). Untransformed ports, including those constrained D, are still outside these neighborhoods. By the distance-six hypothesis every constraint produced by an earlier port is at distance >=4 from the next port, and every earlier deletion is at distance >=5, so the hypotheses of (1)-(3) and the original row sum r_i are preserved. In particular a constrained vertex is never accidentally deleted by a subsequent operation. Induction proves nonnegativity of the entire transformed tensor.

Inverting each coordinate now expresses h as a nonnegative linear combination of products of the three basis vectors (ordered D,N,E)

    (1/r,1,0), (1/r,0,1), (0,0,1).

The normalization functional that restores the private mass is N+E+aD. Indeed restoring a private mass a can be expanded as choosing an extra private color or not; the chosen private color deletes that row from the rest of the cover. Applying the product functional to h gives exactly W(H). Rescale the basis vectors to have value one under that functional. The three resulting profiles are

    P = (1,r,0),    Q = (1,0,r),    R = (0,0,1).

The profile P is precisely a raw independent pendant leaf with private mass r. The coefficients in the rescaled product decomposition sum to W(H).

## 3. Comparing each product profile with independent leaves

Write K0 for K with reduced private masses at its ports. To enumerate covers of G, restrict a cover to internal K0 components. The restriction is a minimal cover of the vertices it covers; it omits only a set S of new ports. Every omitted port must be covered by its cross edge, and the old endpoint is either absent from the internal H0 cover (cross dimer) or eligible in it (cross edge is a leaf of an old-centered star). These choices give a factor a_i(D_i+E_i) for every omitted port i.

For a new port present in the internal K0 cover, either no cross edge is used (old port covered internally, factor N_i+E_i), or an optional cross edge is used with the old port absent internally (factor a_i D_i). Optional edges are permitted only at eligible K vertices; if both endpoints of an internal K dimer are new ports, their two optional edges cannot both be used. The allowed optional subsets are downward closed. This description is exact: an edge joining two already internally covered endpoints cannot be necessary, and adding an external leaf to an eligible endpoint preserves minimality except when both ends of a dimer receive leaves. Distinct old ports cannot be in the same internal H dimer, by separation, so there is no corresponding interaction among old eligible endpoints. Internal covers and the selected cross edges uniquely reconstruct the full cover. This yields a linear functional of h with the indicated local factors and downward-closed optional choices, summed over all raw K restrictions.

For a pure product profile, every mandatory factor D_i+E_i is at least one, its value for P. For a present new port, P and Q give the same no-cross/optional pair (r_i,a_i), whereas R gives (1,0). Replacing P by R cannot decrease the sum over allowed optional choices: fix choices at all other types of ports; if they are allowed, the all-zero choice on the R ports is allowed by downward closure and contributes 1, whereas the old sum on those ports is at most product_i(r_i+a_i)=1. This also applies if no choices on these ports are allowed, since then the fixed other choices are disallowed. Replacing P by Q likewise cannot decrease mandatory factors. Therefore the functional for every pure product profile is at least its all-P value, exactly W(K+). Multiply by the nonnegative decomposition coefficients summing to W(H). This proves Theorem 1.

## 4. Local triangle plus leaves

Let K be a triangle with edge masses x_01,x_12,x_20 (zeros permitted). Attach k<=3 distinct private leaves, at distinct triangle vertices, with weights a_i, setting a_i=0 at the other vertices; let r_i=1-a_i and s_i=sum_{j!=i} x_ij, with a_i+s_i<=1. Define b_i=a_i+r_i(1-a_i-s_i). The exact local cover polynomial is

    L = b_0 b_1 b_2
        + sum_{i<j} x_ij (1-a_i a_j) b_l
        + sum_i x_ij x_il r_j r_l,                               (4)

where {i,j,l}={0,1,2} in each term. Classify by internal triangle edges selected. With none, each triangle vertex contributes its private monomer and private leaf, or its pendant dimer. With one internal edge, its endpoints may use no or one pendant edge but not both; the sum of their leaf contributions is 1-a_i a_j. With two internal edges, their shared center may use its pendant edge or not, and the other two vertices must have private leaves. The same formula works for absent leaves by setting their a=0 (a dummy private leaf of weight one has no effect).

We certify the uniform local lower bounds

    phi_0=11/16, phi_1=11/20, phi_2=1/2, phi_3=2/5.              (5)

For k=0, let t=x_01+x_12+x_20, u=sum of pairwise products, v=product of the three masses. Expansion gives L=1-t+t^2-tu+v. For fixed t,z, the quantity tu-v equals (x+y)xy+tz(x+y) for the other two edges x,y. Averaging unequal x,y increases it strictly and preserves the three row constraints. Thus a minimum at fixed t has all masses w=t/3, and L=1-3w+9w^2-8w^3 for 0<=w<=1/2. Its derivative is -3(1-2w)(1-4w), proving the lower bound 11/16 (at w=1/4).

For k=1,2,3 the self-contained exact C++ interval certificate below is a proof over the continuous feasible region, not over grid samples. Start from the closed box [0,1]^6, fixing absent a coordinates at zero. Endpoints are integers divided by D=4096. At each box use the row capacity inequalities to reduce the upper endpoint of each variable to 1 minus the lower endpoints of its two companions; discard infeasible boxes. For each b_i, bound s_i above by the sum of the incident upper endpoints. Its lower bound is the minimum over the interval for a_i of

    a+(1-a) max(0,1-a-s_upper).

For a<=1-s_upper this is a convex quadratic with unconstrained minimizer (1-s_upper)/2; on the remaining interval it is a, hence the global minimum is obtained by clipping that minimizer to the interval (also when s_upper>1). It is represented exactly with denominator 4D^2. The remaining factors in (4) are nonnegative and are bounded termwise: lower edge endpoints, upper a endpoints for 1-a_i a_j, lower r_i=1-a_i^upper. The common denominator is 64D^6. If the bound meets (5), accept the box; otherwise bisect its widest interval at the integer midpoint, retaining *both* closed children. If a box reaches width at most one without passing, the program fails, never accepts it. Thus successful termination proves the claimed continuous inequalities, by induction on the finite subdivision tree. Every arithmetic operation fits signed 128-bit integers: scaled nonnegative factors are bounded by their denominators, the seven summands are at most 64D^6 each, and denominators of the comparisons are at most 20. The program performs no floating-point arithmetic.

Run:

    g++ -std=c++17 -O3 sims/separated_triangle_cert_agent35.cpp -o /tmp/separated_triangle_cert
    /tmp/separated_triangle_cert
    python3 sims/separated_triangle_glue_agent35.py

from the problem directory. Exact observed output for the certificate:

    PASS k=1 lower=11/20 nodes=1126949 passed=563475 infeasible=0
    PASS k=2 lower=1/2 nodes=16838977 passed=8419489 infeasible=0
    PASS k=3 lower=2/5 nodes=14841253 passed=7420627 infeasible=0

The Python diagnostic independently evaluates star-cover recurrences with exact integer scaling, checks 180 separated-port tensors and gluing inequalities and 800 exact local polynomial comparisons plus the rational rate constants. These are supplementary checks, not the proof of the tensor theorem.

## 5. Arbitrary-order triangle expansion

Build G by adjoining normalized restrictions on successive triples, using any ordering of quotient vertices. When a triple v is added, it has at most three earlier neighbors; those neighbors are distinct, and the cross edges use distinct ports. Any old support path between two attachment ports projects to a walk in Q-v between different neighbors of v. Such a walk needs at least three quotient edges: a shorter path would make a triangle or four-cycle through v. Each quotient edge consumes a distinct physical port at each endpoint (intertriple edges form a matching), so a physical path using l intertriple edges has at least l+1 additional internal edges between the ports, including the first and last. Its length is at least 2l+1>=7. This remains true if earlier normalized restrictions have missing edges. Thus the distance-six hypothesis of Theorem 1 holds at every step. Feasibility follows from normalization by moving masses of not-yet-present edges to private weights. Therefore W(G)>=product_v phi_{k_v}, with k_v the number of earlier neighbors of v.

For a uniform random ordering and a fixed degree d vertex, k_v is uniform on {0,...,d}. Averaging the logarithm gives an ordering with

    W(G) >= product_v (product_{k=0}^{d(v)} phi_k)^(1/(d(v)+1))
          >= P^(m/4), P=121/1600.

The last step uses d(v)<=3 and the descending constants (5). This proves the claimed rate. To obtain the precise matching-deficit bound including small odd m, put p=1-e^(-1)<19/30 (e<30/11 by the exponential series, e.g. bound the tail after term 1/5! by a geometric series with ratio 1/7 after term 1/6!). We have P>(19/30)^6, so even m satisfy W>=p^(3m/2). For odd m>=7, P^7>(19/30)^40 and P>(19/30)^6 give P^m>p^(6m-2), hence W>p^((3m-1)/2). For m=1, phi_0>p. For m=3, d<=2 and W>=T=phi_0 phi_1 phi_2=121/640>(19/30)^4. For m=5, the odd degree sum obstruction to all vertices having degree three ensures at least one degree <=2; W>=T^(1/3)P>p^7 by T P^3>(19/30)^21. These four rational comparisons are included in the exact diagnostic. In every case nu(G)<=floor(3m/2) and 0<p<1, proving Theorem 2.

## 6. Scope and frontier

The earlier weighted-cycle cavity theorem covers diffuse short-cycle mass and high-girth heavy support. Triangle expansions can have all three internal weights fixed positive at every block, and therefore have C_3 linear in n; they are outside that asymptotic hypothesis. Our theorem supplies a different analytic decomposition route for concentrated short cycles. It does not address arbitrary short cycles between triples, interfaces where two old ports are close, multiple edges between blocks, or frequency greater than two. The natural next step is to remove or weaken the separation hypothesis, or use larger dense blocks with suitable local certificates. No new original-problem count. The exact primary formulation and external priority of the larger conjecture remain to be confirmed.
