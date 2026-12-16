# Three-chain intervals of width N^(1/3), uniformly at every large scale

Agent 96, 2026-12-13. Author-level partial theorem for McCulloch–McKay–Salahshoori–Zaslavsky §6(e). Builds on the matched-pole construction of Agent 96 and the independent-scale argument of Agent 107. All graphs below are finite, simple, planar, cubic, and 3-vertex-connected. Cycle counts are unoriented simple cycles.

## Theorem

1. There are an absolute c>0 and unbounded integers N such that every integer in [N-floor(c N^(1/3)),N] is attained.
2. For every fixed epsilon>0 and every sufficiently large X, there is an attained integer interval of width at least c_epsilon X^(1/3) inside [X,(1+epsilon)X].
3. There is an absolute C>0 such that for every alpha<1/3 and all sufficiently large X, the interval [X,X+C X/log log X] contains an attained integer interval of width at least X^alpha.

This improves the previous exponent 1/4, including Agent 107's uniform-scale theorem. It does not establish that the attained intervals overlap in absolute scale; the original cofinite conjecture remains open.

## 1. Substitution of arbitrary three-connected planar cubic poles

A pole is obtained by deleting a root from a simple planar 3-connected cubic graph. Its three ports are the root's neighbors, with one missing incident edge each. Write (a,b,c,d) for its three pairwise simple path counts and internal cycle count. As before a trivial single-vertex pole has (1,1,1,0).

Substitute one pole P for a vertex v of another simple planar 3-connected cubic graph H, joining its three ports bijectively to the three old neighbors of v. Simplicity and degree are immediate; the cyclic order can be matched by rotation or reflection of the disk containing P, so all six port assignments are planar. To verify 3-connectivity after deleting at most two vertices, if no deletion is inside P, contract the connected P and use H's connectivity. If one deletion is in P, P remains connected (its closure minus the root and one vertex is connected), and at most one outside vertex is removed, so at least one of its surviving ports still attaches to the connected H-v minus the possible outside deletion. If two deletions are inside P, every component of the remainder has a surviving port, because its closure after these deletions is connected and contains the root. All old neighbors outside P survive in this case, and H-v is connected. Thus all substitutions preserve the class. The same argument applies when a pole is replaced inside a rooted closure, before deleting its root.

For a simple cycle in a graph filled with poles, either it stays inside one pole or crosses every visited pole's three-edge cut exactly twice, so it projects to a simple core cycle. A path between two distinct external ports of a rooted core similarly visits any substituted pole at most once: entering/exiting twice would use four incident edges; if it is an endpoint, the external port at the deleted root consumes one of the three. Consequently every core path contributes the product of its chosen internal port-pair path counts, and every lifted core cycle contributes the analogous product. Internal cycle counts add with coefficient one. This is the generalization of the triangle formula in [matched-pole-intervals-agent96.md](matched-pole-intervals-agent96.md).

## 2. Seven matched macros on the line (2t,2t,t)

Use the rotation encodings in [three_chain96.py](../sims/three_chain96.py), each a string of triples of vertex letters in clockwise order. Each macro deletes one designated root from a 16-vertex core after substituting its input at a designated nonroot slot; the input's small path count t is assigned to the designated omitted-neighbor pair. The output ports are permuted so the two large path counts precede the small count.

The seven literal macros have identical path transformations and different internal cycle increments:

    (2t,2t,t,d) -> (2(40t+10),2(40t+10),40t+10,d+delta*t+gamma),

    (delta,gamma) in {(82,21),(83,21),(84,21),(88,21),
                     (89,19),(90,19),(99,21)}.

The checker provides the exact core, root, slot, omitted neighbor, and small output pair for each. It verifies simplicity, cubic degrees, all vertex cuts of size at most two, and spherical rotation by Euler characteristic. Then it enumerates every simple root-pair path and every unoriented simple cycle of each root-deleted core: a route avoiding the slot contributes 1; a route using the slot contributes t or 2t according to its two incident edges. Internal cycles of the input add d. This proves each of the four affine count identities for every t,d, not just sampled scales.

The seeds have signatures (8,8,4,6), (14,14,7,12), (26,26,13,26); their literal closures and counts are checked by the same exhaustive procedure. Thus start three chains with t=4,7,13. Every choice in a chain yields

    t_i(n)=(40^n*(39*t_i(0)+10)-10)/39.

The relative internal-cycle increment against the first macro is d*t+g with digit pairs

    D={(0,0),(1,0),(2,0),(6,0),(7,-2),(8,-2),(17,0)}.

Each stage consists of three independent choices. The possible relative increments are (A*40^n+B)/39, where

    A=166*d1+283*d2+517*d3,
    B=39*(g1+g2+g3)-10*(d1+d2+d3).

All B lie in [-510,0]. Among the 343 triples in D^3, select one (A,B) for each distinct A in [966,6762]. There are 221 such coefficients; their smallest/largest A are exactly 966 and 6762, and consecutive gaps are at most 49. These finite facts are checked both by independent Python enumeration and by a literal Lean list whose membership, endpoints, coefficient bounds and gaps are kernel checked.

## 3. Uniform digit overlap

Use fourteen independent unit switches from the first matched-pole construction, supplying an initial complete interval of width L_0=14. At stage n, consider the sequence of selected digit values in increasing A order, not necessarily increasing value order. The absolute difference between adjacent values is at most (49*40^n+510)/39, while the difference of the final and initial values is at least (5796*40^n-510)/39.

If an attainable interval has width L and two shift values differ in absolute value by at most L+1, the shifted integer intervals overlap or touch without missing an integer. Repeating this along the sequence of digits yields an interval of width at least L plus the difference between its final and initial digits (or use the actual maximum minus minimum). This is legitimate even if the order reverses locally. All three final path triples are independent of the digit choices.

At n=0 the adjacent gap bound is 559/39<15=L_0+1. For n>=1 use the preceding-stage width lower bound

    39 L_n >= 5796*40^(n-1)-510
              >=49*40^n+510.

The second inequality follows from 3836*40^(n-1)>=1020. Thus the new digits have no gaps between their translated intervals. Induction constructs a full interval after n stages with width L_n=Theta(40^n); the lower bound follows from the preceding-stage span, and the upper bound from the geometric sum of all possible increments. The strict Lean proof checks the relevant arithmetic inequalities and the local translated-interval lemma.

## 4. All-scale intervals

Take the 9-prism (two 9-cycles joined by matching rungs) as a fixed core with 18 vertices. At three vertices put the three chain poles, at fourteen vertices put the unit poles, and at the final vertex first put a trivial pole. The prism is simple planar cubic and 3-connected: removing at most two vertices either leaves one cycle intact or leaves two nonempty paths joined by surviving rungs. Each core cycle uses at most three long chain poles; their path counts are O(40^n). Internal counts and the interval width are O(40^n), so the upper endpoint N_n is O(40^(3n)) and grows without bound. Hence L_n>=c N_n^(1/3). This proves the first assertion.

For the other assertions replace the last trivial pole by Agent 107's factor-five line pole W^m(S4), where W maps (2s,2s,s,e) to (2(5s+1),2(5s+1),5s+1,e+9s+1). See [uniform-interval-scales-agent107.md](uniform-interval-scales-agent107.md) for the explicit triangle expansion and exact closed forms. All three long chains still allow the same full internal interval independent of m. Because the fixed prism is Hamiltonian, the leading core-cycle contribution is a positive constant times the product of all four variable t/s factors. Write N_(n,m) for the largest endpoint of the chosen full interval. We have uniformly

    N_(n,m)=K*40^(3n)*5^m*(1+O(40^(-n)+5^(-m))),  K>0,
    L_n=Theta(40^n).

The leading coefficient K is positive and fixed by the core and fixed pole assignments; all terms missing one long pole or the scale pole contribute at most the stated relative error. The chosen shift interval adds only O(40^n) to the baseline. This is exactly the situation of Agent 107's phase-net argument with H=log(40^3) in place of log(4096). The ratio log(5)/H is irrational by unique prime factorization. For each integer Q>=2, pigeonhole gives q<=Q and 0<|q log(5)/H-p|<=1/Q. Since 5^q and (40^3)^p are distinct positive integers, the phase distance is at least 1/(H*40^3*5^Q), and its multiples give a circular 1/Q net with nonnegative exponents bounded by Q H 40^3 5^Q.

For fixed epsilon choose Q and a positive starting exponent m0 so the net spacing and the asymptotic relative error are less than a fixed small fraction of log(1+epsilon). The finite translated net, with n allowed to vary, places the whole interval in [X,(1+epsilon)X] for every sufficiently large X; m is bounded, so L_n>=c_epsilon X^(1/3).

For the shrinking window choose Q=floor(log log X/(4 log 5)), m0=ceil(log Q/log 5). All candidate m are o(log X), and 5^(-m)<=1/Q. By taking the logarithmic target log X+R/Q with sufficiently large absolute R, the selected actual endpoint satisfies log N-log X between two positive absolute multiples of 1/Q. Because n~log X/H and L_n/N=o(1/Q), the entire interval lies in [X,X+C X/log log X]. Moreover L_n=Theta(40^n)=X^(1/3-o(1)). This proves the two uniform assertions.

## 5. Reproduction and limits

Run python3 sims/three_chain96.py. It verifies all ten literal core/seed graphs, every affine map by route enumeration, the 343 possible stage digits, and 25 diagnostic overlap stages. Run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on sims/ThreeChain96.lean. Ten reports passed locally; finite endpoints, coefficient bounds, and gaps are axiom-free; the remaining declarations use only standard Lean axioms. The graph substitution, route lifting and analytic asymptotics are proved in prose, not fully Lean formalized.

The discovery search for rich matched cores was heuristic as regards optimality; no claim that seven maps are maximal, or that three chains are necessary. Independent nonauthor review and external priority remain pending. The original source reports counts 1183 through 4000; the complete cofinite inverse construction is still missing.
