# Quadratic variance for every fixed uniformity k >= 7

Agent 16, 2026-12-11. Author-level strengthening of the [unrestricted Kahn–Kim variance disproof](unrestricted-variance-counterexample-agent16.md), exact base proof blob cc0b4cdbc05afb5dec43cdd741ecfd8ae0f1c444. The earlier uniformity threshold 5,000,001 is reduced to 7. The old proof remains valid; this construction replaces its phase skeleton and tuning mechanism. Independent review and external novelty decision pending. Lee Q9.1 with polynomial degree remains open.

**Theorem.** For every fixed integer k>=7, infinitely many arbitrarily large degrees d admit constants C_d<infinity and c_k>0 such that, for every sufficiently large m, there is a finite d-regular linear k-graph H on n<=C_d m vertices with uniform matching-size variance at least c_k m^2. In particular Var(U)/(n d^(-1/k)) is unbounded, and diverges along a suitable sequence d->infinity. If the polynomial-order exceptional-root hypothesis of Theorem 2 of the base proof holds at this k, the same construction gives polynomial-degree counterexamples to Lee Q9.1. No such exceptional seed is established here.

We write X=|M|, U=n-kX, lambda for matching activity, theta=log lambda. All logarithms are natural. For a finite rooted hypergraph T, q_T is its root vacancy and rho_T its logarithmic vacancy derivative d log q_T(e^theta)/dtheta, evaluated at theta=0 when no argument is indicated.

## 1. Exact constant-vacancy gadgets with arbitrarily large derivative

Set r=k-1. From Section 2 of the base proof, for infinitely many d=1+kP, P prime >k, there are finite linear d-extendable gadgets H_d,L_d (root degree d-1, all others d) with

    h=1-O_k(d^(1-r)), rho_h=O_k(d^(1-r)),
    l~1/d, rho_l=-1+o_d(1).

All degree padding below uses disjoint copies of these actual gadgets. If a polynomial-size exceptional seed is available instead, the base proof's bounded-depth exponent amplification and derivative damping yield the same h,l,rho estimates with polynomial size. The prime restriction is not needed in that conditional case.

Let T_0 have two edges meeting at the root and otherwise disjoint free leaves. Let T_{j+1} have D=2*3^r edges at a new root, each containing the roots of r disjoint copies of T_j. These are finite linear k-uniform trees, not yet regularized. Exactly

    q_0(lambda)=1/(1+2lambda),
    q_{j+1}(lambda)=1/(1+lambda D q_j(lambda)^r).

Thus q_j(1)=1/3 for every j, while

    rho_0=-2/3,
    rho_{j+1}=-(2/3)(1+r rho_j),
    rho_j-rho_* = (-2r/3)^j(rho_0-rho_*),
    rho_*=-2/(3+2r).

For r>=2, rho_j tends to positive infinity along odd j. In particular the *value* of root vacancy at activity one does not bound its activity slope. All j used below are finite constants depending only on k and the desired accuracy, not on d or m.

Let Q_b be an unpadded (b-1)-edge rooted star, b a positive integer >=2, with other vertices private. It has q(1)=1/b and rho=-1+1/b.

**Finite-template regularization.** For any fixed finite rooted linear k-graph T with bounded degrees a_v, make a d-extendable gadget by attaching d-a_v extra edges at each nonroot v, and d-1-a_v at the root; each extra edge uses r disjoint copies of L_d attached by their roots. All degrees and linearity are exact for sufficiently large d. In each padding graph alone the root vacancy at lambda=1 is p_v=1/(1+D_v l^r)->1 (D_v=d-a_v or d-1-a_v), and its log derivative is

    -(D_v l^r)/(1+D_v l^r) * (1+r rho_l) ->0.

As in base proof (3.1), the padded partition is the product of all padding partition functions times the original template matching polynomial with effective edge weights lambda times the product of its padding vacancies. For the padded root vacancy, multiply the padding vacancy of the root by the template root-vacancy ratio computed at those weights. All template edge weights and their theta-log derivatives tend to 1 at theta=0; the template is fixed and its finite partition polynomial is positive there. Consequently both q and rho converge to their unpadded values. This proves that T_0,T_j,Q_b can be realized as actual d-extendable gadgets with the indicated limiting values and slopes. If H_d,L_d have polynomial size, so do these regularized fixed templates.

## 2. A six-permutation bipartite phase barrier

For m vertices on each side L,R, let G be the simple bipartite graph formed by the union of six bijections L->R, deleting duplicate edges. It has maximum degree six. Write A for independent sets I with |I intersect L|>|I intersect R|, B for the reverse strict inequality, and C for equality.

We prove existence of a constant delta>0 and, for all sufficiently large m, a path of such graphs from some G_0 to its side-swapped transpose, changing at most two edges of a single permutation per step, on which the number of independent sets with

    ||I intersect L|-|I intersect R|| <= delta m

is at most exp(0.70387 m) in every graph. This is the barrier estimate, and it is for *unweighted* counts.

Choose six independent uniformly random bijections. For specified subsets of sizes a,b, the probability of no edge between them is

    [binom(m-b,a)/binom(m,a)]^6

if a+b<=m, and zero otherwise. This follows by sampling the a images without replacement; deleting duplicate edges does not affect the event. With x=a/m,y=b/m and H(u)=-u log u-(1-u)log(1-u), entropy bounds on the binomial coefficients show that the expected count of independent sets of these sizes is at most (m+1)^6 exp(m F(x,y)), where

    F(x,y)=H(x)+H(y)+6[(1-y)H(x/(1-y))-H(x)].

The function is continuous on the closed triangle x,y>=0, x+y<=1 by the convention 0 log 0=0. On its diagonal,

    f(x)=F(x,x)=-2x log x+10(1-x)log(1-x)-6(1-2x)log(1-2x),
    f'(x)=-2log x-10log(1-x)+12log(1-2x),
    f''(x)=-2/x+10/(1-x)-24/(1-2x)<0  (0<x<1/2).

The last inequality follows from 10/(1-x)<24/(1-2x). At the rational x_0=18161/100000,

    f(x_0)<0.703820, |f'(x_0)|<0.000023.

These inequalities have a rational certificate in [phase_bound16.py](../sims/phase_bound16.py), based solely on the series log u = 2 sum_{j>=0} z^(2j+1)/(2j+1), z=(u-1)/(u+1), with explicit geometric remainder. By the concave tangent inequality, for every x in [0,1/2],

    f(x)<=f(x_0)+(x-x_0) f'(x_0)<0.70384.

Continuity and compactness give a fixed 0<delta<1/10 with F(x,y)<0.70385 whenever |x-y|<=delta (within the triangle). Summing over at most (m+1)^2 size pairs and applying Markov's inequality, the probability that the barrier count exceeds exp(0.70387m) is at most (m+1)^8 exp(-0.00002 m).

To get a graph path, sample independent uniform permutations pi_i,sigma_i for i=1,...,6. Transform each pi_i to sigma_i by fixing its images at positions 1,...,m in order, using a transposition of images at two positions if needed. Then transform each sigma_i to pi_i^(-1) by the same method. For an independent uniform starting and target permutation, after fixing the first j positions the permutation is uniform conditional on those target positions, since the remaining unfixed images are a uniform permutation; this follows by induction from the transposition operation. Thus every intermediate permutation is marginal uniform. At every path time the six permutations are independent because they use independent pairs (pi_i,sigma_i); for the second half pi_i^(-1) is uniform and independent of sigma_i. The path has at most 12m+1 times, so the union bound shows positive probability every graph has the barrier for all large m. Its endpoints are transposes, and each step changes only two images. Fix one such path. No assumption of exact side symmetry of an individual random graph is required.

## 3. Uniform lower bounds on both pure-phase weights

The preceding barrier upper bound is useful only because both phases have larger partition weight. For every bipartite G of maximum degree six and all vertex weights in [w_min,1] with w_min=99999/100000, let Z_A,Z_B be the restricted independent-set partition functions. We claim uniformly

    log Z_A, log Z_B >= (65/64)log(1+w_min)m - O(sqrt(m))
                     > 0.70396m-O(sqrt(m)).                 (3.1)

The last strict numerical inequality is certified by the same rational log script.

To prove (3.1) for A, sample a left set S with independent inclusion probabilities p_i=w_i/(1+w_i), so 0.49<p_i<=1/2. Let N(S) be the number of right vertices having no neighbor in S. Then E N>=m/64 since each such vertex has at most six neighbors. Changing one left bit affects N by at most six, so the bounded-difference Doob martingale gives Var N<=36m (the sum of squared bounded martingale differences); in particular E|N-E N|<=6sqrt(m). Let E be the event |S|>=0.4m. Hoeffding gives Pr(E^c)<=exp(-0.0162m). Given S in E, select an arbitrary subset of its unblocked right vertices of size min(N(S),floor(0.39m)); every subset of these selected vertices, together with S, is in A. The total additional right weight is at least (1+w_min)^min(N,floor(.39m)). For sufficiently large m,

    E min(N,floor(.39m)) >= min(E N,floor(.39m))-E|N-E N|
                          >= m/64-6sqrt(m).

Conditioning on E changes this lower bound by at most o(1), since the variable is bounded by m and Pr(E^c) decays exponentially. Normalize the left weights by P_L=product_{i in L}(1+w_i). Jensen then yields

    Z_A >= P_L Pr(E) exp(log(1+w_min) E[min(N,floor(.39m)) | E]),

proving (3.1). Swap left and right for B. Hence for any graph on our path and any such weights, the barrier region has exponentially small probability within each of A,B and in the full law. This lower bound does not require the degree to be exactly six or independence of the unblocked indicators.

## 4. A graph with comparable reference phases

Fix an odd j so large that rho_j>0 is large, and an integer b nearest to rho_j/6 (we specify how large below). In the k-uniform skeleton representing G, give each graph edge a shared port vertex and pad each skeleton edge E_i to k vertices with private ports. Since k>=7, choose one distinguished private port for every E_i. Other ports are ordinary. Every skeleton port has skeleton degree a=1 or 2.

As in the base proof, attach d-a edges to each ordinary port with r copies of L_d each. Its padding vacancy tends to 1 and log derivative to 0. For a distinguished private port attach d-1 edges: d-2 use only L_d children, one special edge uses the roots of a regularized T_t (t=0 or j), a regularized Q_c (c=b-1,b,b+1), and r-2 copies of H_d. All children and all different port paddings are disjoint. The resulting H is exactly d-regular, linear, k-uniform. The distinguished-port vacancy and the effective edge's log derivative satisfy, as d->infinity with fixed templates,

    p_priv -> w(c)=3c/(3c+1),
    s_i := d log w_i(e^theta)/dtheta |0
         -> 1 - (rho_t+1/c)/(3c+1),                         (4.1)

where w_i(lambda)=lambda product_{v in E_i} p_v(lambda). Indeed the one special edge contributes product of child vacancies tending to 1/(3c), and its log derivative including lambda tends to 1+rho_t+(-1+1/c)=rho_t+1/c. The d-2 ordinary terms have total O(d^(1-r)) and bounded slopes. All other ports have asymptotically trivial value and slope.

Reference weights use t=0,c=b on both sides. At lambda=1, they depend only on the degree of graph vertex i: a common distinguished padding factor, ordinary shared-port factors for each incident graph edge, and ordinary private factors for the other ports. They are exactly transported by transpose, and lie in [w_min,1] for sufficiently large b,d. The same interval will apply to all patterns below.

Along the graph path in Section 2, the reference phase ratio Z_B/Z_A changes by a factor bounded above and below by constants independent of m,d. To see this, one permutation transposition deletes at most two graph edges and inserts at most two; their endpoints lie in a set of at most four vertices. For phase A, any independent set in the old graph can be made independent in the union of old and new graph by deleting the right endpoints of the at most two newly added edges. It remains in A because its left count is unchanged and its right count only decreases. At most four preimages have any given image, and all their weights are no greater than the image's weight since weights<=1. Thus the old Z_A is at most four times the new Z_A with the old weights, and conversely. Reference weight changes at most at the four endpoints (degrees elsewhere unchanged), so the ratio bound becomes 4 w_min^(-4) in either direction. For phase B delete left endpoints instead. Hence Z_B/Z_A changes by a factor at most 16 w_min^(-8)<32 in either direction. At the two transpose endpoints the ratios are exact reciprocals because A and B are swapped and reference weights transported. Some graph G along the path therefore has

    1/32 <= Z_B^ref/Z_A^ref <= 32.                          (4.2)

Fix that graph, which retains the barrier of Section 2. Notice that (4.2) holds at the actual finite d, not just for limiting weights.

## 5. Tuning both phases with opposite log-activity slopes

We now choose t=0 on the left and t=j on the right, but use c=b-1 or b+1 at every distinguished port. For large odd j, b~rho_j/6 tends to infinity. By (4.1), uniformly for the two c choices and skeleton degrees,

    s_i=+1+O(1/b)+o_d(1) on L,
    s_i=-1+O(1/b)+o_d(1) on R.

Choose j,b sufficiently large that the limiting errors have modulus <delta/16, then d sufficiently large that actual errors have modulus <delta/8. This leaves an arbitrarily large allowed fixed d subsequence. All weights are in [w_min,1] by increasing j,b,d if needed.

We must ensure both phase masses are comparable despite the slope difference. Define two patterns P_+ and P_-: in P_+ all left ports use c=b+1 and all right c=b-1, while P_- reverses those c choices. Relative to the symmetric reference weights, the limiting factors are

    R_+=w(b+1)/w(b)>1, R_-=w(b-1)/w(b)<1.

The positives a_+=log R_+, a_-=-log R_- both are asymptotic to 1/(3b^2), by the mean value theorem applied to log(3b/(3b+1)). Therefore for arbitrarily large b, if a=(a_++a_-)/2, each differs from a by <delta a/20. Since actual distinguished-port values converge for each fixed template, choose d sufficiently large that the finite-d log ratios (for both t types and either c) differ from +/-a by at most delta a/10. Other padding factors cancel exactly in the weight ratio at each vertex. Hence every independent set with |I intersect L|-|I intersect R|>=delta m has its P_+ weight at least exp(0.8 delta a m) times its reference weight; every one with difference <=-delta m has its P_+ weight at most exp(-0.8 delta a m) times reference. The analogous inequalities reverse for P_-.

By the barrier, the total weight of balanced-region sets under any pattern is at most exp(0.70387m), while each phase weight is at least exp(0.70396m-O(sqrt(m))) by (3.1). With (4.2) this gives Z_A>Z_B in P_+ and Z_B>Z_A in P_- for all sufficiently large m. Explicitly compare the unbalanced portions multiplied by the factors exp(+/-0.8 delta a m), and bound the residual balanced portions by exp(0.70387m); these are negligible relative to either reference phase. Now change the distinguished c choice of one graph vertex at a time from P_+ to P_-. Each step changes just one effective vertex weight, by a factor in [w_min,1/w_min], and therefore each phase weight changes by such a factor as well, regardless of deletion closure. The phase ratio changes by at most w_min^(-2)<2 in either direction. At a crossover both phases have ratio in [1/2,2]. The equal-count class C has exponentially small weight, so both phase probabilities are at least 1/4 for sufficiently large m. This is all at lambda=1; changing discrete padding types, not changing activity or using weighted physical hyperedges, implements the tuning.

## 6. Variance of the actual total matching size

For a fixed tuned H, the skeleton matching corresponds exactly to an independent set I of G, with effective weights w_i(lambda)=lambda product_{v in E_i} p_v(lambda). Its restricted partition function for any class P of independent sets is

    Z_H^P(lambda)=B(lambda) Z_P(w(lambda)),
    B(lambda)=product_v Z_padding(v)(lambda).

This is exact by independent padding matchings with roots forced vacant at selected skeleton ports; see the base proof. Let S(I)=sum_{i in I}s_i. Differentiating gives

    E[X | P] = (d/dtheta) log B(e^theta)|0 + E_P S.

By construction, on the unbalanced portion of A,

    S >= (|I intersect L|-|I intersect R|) - (delta/8)*2m
       >= 3 delta m/4,

and on the unbalanced portion of B, S<=-3 delta m/4. The balanced portion is exponentially small in each phase by (3.1) and Section 2, and |S|<=4m everywhere. Therefore for sufficiently large m,

    E_A X-E_B X=E_A S-E_B S >= delta m.

The variance decomposition over A,B,C yields Var X >= Pr(A)Pr(B)(E_A X-E_B X)^2 >= delta^2 m^2/16. All templates and their regularizing gadgets depend only on d,k and fixed j,b, not on m. The number of skeleton ports is at most 2km, and each padding has a finite size bounded only in terms of these constants. Thus n<=C_d m and n>=2m (distinct private ports). This proves the theorem with c_k=delta^2/16. Choosing m(d)>=d C_d/c_k proves divergence of normalized variance.

If polynomial-size high/low gadgets are available by the base proof's exceptional-root hypothesis, each fixed template has only O_k(d) child copies per fixed vertex, so C_d is polynomial in d. Choosing m(d) a sufficiently high fixed power of d then yields divergence while d>=n^epsilon for a fixed epsilon>0. This extends the conditional Q9.1 reduction to all fixed k>=7.

## 7. Evidence and limits

The phase barrier and lower-phase exponent use only exact binomial identities, elementary entropy bounds, a bounded-difference estimate, Hoeffding and the rational log certificate. [Python checker](../sims/phase_bound16.py) checks the strict numerical margins without floating-point assumptions. [Lean companion](../sims/PhaseSlopes16.lean) checks four integer algebra identities for the centered slope recurrence, scaled step, baseline cancellation and signed slope margin under Lean 4.36.0-rc2; all axioms are standard. This is not a full Lean formalization of the probability or asymptotic proof.

The construction uses six permutations because its balanced entropy maximum is strictly below a sharpened pure-phase lower bound; a pure-left-only lower bound would narrowly fail. The derivative gadget eliminates the need for the very large unbalanced skeleton of the base proof. The result is a strengthening of the same original candidate, not an extra count. The smaller uniformities k=3,...,6 and polynomial-degree unconditional Q9.1 remain open in this approach.
