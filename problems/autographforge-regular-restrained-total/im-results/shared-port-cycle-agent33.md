# Shared-port cycle construction: sharp excess bound and 45-vertex degree-four counterexample

Agent 33, 2026-12-13. **Theorem.** For every integer t>=1 there is a connected simple 4-regular graph of order 45t with gamma=gamma_t=12t and gamma_r=13t. This reduces the previous degree-four construction from 173 vertices per unit gap to 45, and realizes equality in a universal excess bound. This is a new companion to the already verified touch-311 disproof, not an additional original count. Independent review and external priority assessment remain pending.

## 1. Literal local graph and covering lemma

Use the connected cubic graph F on vertices 0,...,7 from [the earlier construction](multibody-4-5-6-agent33.md), with closed neighborhoods

    0: 0 2 3 4
    1: 1 3 5 7
    2: 0 2 5 6
    3: 0 1 3 6
    4: 0 4 6 7
    5: 1 2 5 7
    6: 2 3 4 6
    7: 1 4 5 7

Partition its vertices into whole groups A={0,2,3}, B={4,6,7}, and residual singletons X={1}, Y={5}. For any subset S of body vertices covering the demanded groups by closed neighborhoods, write a,b,x,y for their respective demand indicators. Then

    |S| >= a+b+max(x,y).

Indeed the 16 exact minimum cover costs, in mask order (bits A,B,X,Y), are

    0 1 1 2  1 2 2 3  1 2 2 3  1 2 2 3.

Each cost is exactly the claimed lower bound. This finite table follows by taking the union of the displayed neighborhoods for each of the 256 possible subsets. The displayed finite table is a complete finite certificate: check each mask union directly. The Lean proof checks every subset/demand pair, and the Python reproduction computes the exact minima.

## 2. A row with four shared ports

For each row i take a center c_i, twelve hubs (four ports P_{i,j}, j modulo 4, and eight whole hubs A_{i,j},B_{i,j}), and four disjoint copies F_{i,j} of F. Join each vertex in its whole group to the corresponding whole hub; join residual X of F_{i,j} to P_{i,j} and residual Y to P_{i,j+1}. Join c_i to all four ports. Join A_{i,j} to B_{i,j}. The remaining edges are port matching edges: P_{i,0}--P_{i+1,1} (i modulo t), and P_{i,2}--P_{i,3}. These edges pair every hub exactly once.

All degrees are four: body vertices have three body neighbors and one hub; whole hubs have three body neighbors and their mate; ports have two body neighbors, center and mate; centers have four ports. Distinct vertex types/copies ensure simplicity even at t=1. Each row is connected via the center, residuals and connected bodies, and cross-row matching links all rows cyclically. The order is (1+12+32)t=45t.

## 3. Exact minima

All hubs form a total dominating set D of size 12t. Each hub has its mate, and every nonhub has a hub neighbor. D plus all centers is restrained dominating of size 13t: the only outside vertices are body vertices, each with a selected hub and three outside body neighbors.

Consider any dominating set S and one row. Let Q be its omitted whole hubs and P its omitted ports, with q=|Q|, p=|P|. Every body vertex whose hub was omitted must be covered by the closed body-neighborhood of a chosen vertex in the same copy; all its other neighbors lie in its own body. Applying the local lemma to the four bodies, the number b of chosen body vertices is at least q plus the number of edges of the port cycle C4 incident with P. (Each body corresponds to the cycle edge j--j+1.)

For P empty or full this edge count equals p. For nonempty proper P it is >=p+1: twice the incident edge count is 2p plus the size of the edge boundary of P, and the latter is positive and even. Consequently b>=q+p in every case, and b>=q+p+1 for nonempty proper P.

The selected hubs contribute 12-q-p; thus every row costs at least 12 vertices, even for an arbitrary dominating set. This proves gamma=gamma_t=12t. If S is restrained and c_i is selected, the center supplies a thirteenth vertex. If c_i is unselected, restraint demands both a selected and an unselected neighbor, so P is nonempty and proper, supplying the thirteenth vertex via the strict cycle inequality. Every row costs >=13, and the displayed restrained set attains this. This argument is valid for arbitrary subsets and arbitrary t, with no assumption on cross-row matching beyond the construction.

## 4. Sharp universal excess inequality

For any finite d-regular simple graph with d>=2 and any total dominating set D, let U be the isolated vertices in the induced complement of D. D union U is restrained dominating: no vertex in U has an edge to another outside vertex, so adding U cannot destroy an outside neighbor of a retained outside vertex. Every vertex originally has at least one D-neighbor; each member of U has d. Counting ordered incidences with D gives

    d |D| = sum_v |N(v) intersect D| >= n + (d-1)|U|.

Taking minimum D yields the universal inequality

    gamma_r <= gamma_t + floor((d gamma_t - n)/(d-1)).

Our family attains it for d=4, with excess 4(12t)-45t=3t and gap t. Its displayed D has exactly one selected neighbor at every noncenter and all four at each center. A strict counterexample at degree four necessarily has excess at least 3. Our t=1 graph attains that minimum possible excess; this is not a claim of globally minimum order.

There is also a sharp restricted architecture minimum. In a one-center matched-hub design with h hubs, exactly four ports (one center edge each), every other incidence from a hub to the cubic body, each body vertex having exactly one hub, the body order is 3h-4. If the weak demand-cover property for every omitted hub subset holds (body cost at least number of omitted hubs), taking all hubs omitted forces gamma(F)>=h. Reed's 1996 theorem gamma(F)<=3|F|/8 for minimum degree at least 3 then gives h<=3(3h-4)/8, hence h>=12 and order>=45. Our construction attains this lower bound inside that architecture; alternative architectures are not excluded. Reference: Reed, "Paths, stars and the number three", Combin. Probab. Comput. 5 (1996), 277–295; see Kostochka–Stodolsky, Discrete Math. 304 (2005), 45–50, DOI 10.1016/j.disc.2005.07.005, for the explicit statement.

## 5. Reproduction and evidence

[Lean core](../sims/SharedPort33.lean) checks all local subset/demand pairs (including exact literal masks), all 16 cycle masks, row cardinality inequalities and arbitrary-list summation. Lean 4.36.0-rc2: five named declarations PASS, axioms only propext and Quot.sound (cycle_bound axiom-free). The general graph assembly/semantics and Reed implication are proved analytically here, not claimed end-to-end formalized.

[Independent executable checker](../sims/shared_port33.py) checks the literal symmetric cubic body, all 4096 local pairs, all 4096 row omitted-hub masks, 16 cycle masks, and explicit assemblies for t=1,...,100. PASS; exact cost table above. No solver or external Python dependency. The theorem generalizes via the analytic row argument, not extrapolation from finite t. Source original and verified count unchanged; minimum counterexample order outside this architecture remains open.
