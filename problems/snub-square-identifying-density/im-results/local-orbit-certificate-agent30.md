# A certified radius-two orbit lower bound for snub-square identifying codes

Agent 30, 3 December 2026. **Historical partial theorem, independently checkable; independent A/B and final priority pending.** Superseded as the current lower bound by [the full-overlap gluing certificate](full-overlap-gluing-agent30.md).

**Theorem.** For every radius-one identifying code C of the infinite snub-square grid, for every center w, the limsup of the proportion of C in graph balls about w is at least 3,149,994/10,000,000 = 0.3149994. The lower bound therefore holds for the infimum of these limsups (Sampaio's density). The source's upper bound 9/28 is reproduced by an explicit periodic witness. This improves the 2/7 lower bound in Sampaio [arXiv:2610.32192v4](https://arxiv.org/abs/2610.32192v4), Theorem 10(h), but does not settle the exact minimum. A [29 November external headline](https://qed.bot/status-of-claims) reports Timur Bakhodirkhodzhaev's improved lower bounds for this and other grids; its snub-square numerical bound and manuscript were not accessible in the indexed summary. Priority and comparison against that work are unresolved.

## Graph and group

Use vertices Z², all horizontal and vertical unit edges, and one diagonal per vertex. A square with lower-left corner (i,j) receives a diagonal precisely when i+j is even: slope +1 for even j, slope −1 otherwise. This is the square-grid drawing described in Sampaio Figure 11. Write R(x,y)=(-y,x). The unique diagonal neighbor of v is v+R^k(1,1), where k on the four parity phases (0,0),(0,1),(1,1),(1,0) is respectively 0,1,2,3. Write k(v) for this phase index and g_v(u)=v+R^k(v)u. These maps preserve the graph and form a simply transitive group: k(g_v(w)) = k(v)+k(w) mod 4, and g_v g_w = g_(g_v(w)). Checking the 16 parity pairs proves both the phase identity and preservation of the diagonal offsets; square edges are preserved automatically. Inverses exist because the maps are bijective, and g_v(0)=v. The checker verifies the phase identities directly.

## Finite local inequality

An identifying code is equivalent to hitting each closed neighborhood N[v] and every symmetric difference N[v] Δ N[w] for distinct v,w. For graph distance >2 the two neighborhoods are disjoint, so domination already gives separation. Let S=B_2(0), with its 17 vertices ordered lexicographically by integer coordinates. The checker generates all necessary hitting clauses contained in S from closed neighborhoods centered within B_4(0) and symmetric differences for their distance-at-most-two pairs. Supersets of other generated clauses are removed, leaving 19 clauses. No assumption that these suffice for extension to an infinite code is made; their satisfaction is necessary.

For nonempty subsets A,B of S that are group translates of each other and have at most three elements, write m_A(X)=1 if A is contained in X, 0 otherwise. Group orbit membership is certified by comparing the lexicographically least list of coordinates after applying g_a^{-1} for a in A, and similarly for B. Equality supplies an actual group element carrying A to B.

There are 510 explicit integer triples (A_i,B_i,z_i) encoded in [the exact checker](../sims/local_orbit_certificate_agent30.py). Subsets are represented by bitmasks, coefficients by signed 32-bit integers; the base64/zlib block can be printed as raw triples using --dump. With D=10,000,000 the following finite inequality holds for every X⊆S satisfying the 19 clauses:

    D 1_{0 in X} - sum_i z_i (m_{A_i}(X)-m_{B_i}(X)) >= 3,149,994.

Discovery used a floating-point LP over the 556 differences of orbit-equivalent monomials of degree at most 3 on S, targeting 0.315; coefficients were then rounded to integers at scale D. The optimizer is not part of the proof. The checker reconstructs the clauses and orbit identities from coordinates, decodes the integer triples, evaluates the polynomial by a subset zeta transform over all 2^17 assignments, and checks the minimum exactly over 101,217 feasible assignments. Minimum 3,149,994, attained by three local assignments. It also checks the periodic witness below. Standard-library Python only, no tolerance, solver, external input, or unproved optimization claim.

## From the local inequality to arbitrary infinite codes

At every v apply the local inequality to g_v^{-1}(C)∩S. If B_i=g_h(A_i), then m_{B_i}(g_v^{-1}C)=m_{A_i}(g_(g_v(h))^{-1}C). The map v↦g_v(h) is a bijection of the vertex set (right multiplication in the simply transitive group), and moves v by exactly dist(0,h). Thus the difference of the sums of these two monomials over a graph ball B_r(w) is bounded in absolute value by the cardinality of B_(r+L)(w)\B_(r-L)(w), for a constant L covering all 510 orbit maps. Summing and dividing by D times the ball size yields the lower bound up to the relative shell size times a fixed coefficient sum.

For each fixed L there are radii tending to infinity on which that relative shell tends to zero: otherwise for some epsilon>0 the ratios of ball sizes at radii r+L and r-L are bounded away from 1, forcing exponential growth along an arithmetic progression. But unit-coordinate edges give polynomial upper growth, since B_r(w) lies in a square of side 2r+1. Consequently the limsup is at least 3,149,994/D for every w. No assumption of periodicity, invariant probability distribution, existence of a density limit, or unverified ball-growth assertion enters this argument.

## Explicit upper witness

Reduce x modulo 4 and y modulo 14. The following 18 residue pairs are selected:
(0,0),(2,0),(1,2),(3,2),(2,3),(0,4),(0,5),(2,5),(3,5),(0,7),(2,7),(1,9),(3,9),(0,10),(2,11),(0,12),(2,12),(3,12).
The checker hits N[v] and N[v] Δ N[w] for all 56 representatives v and all w at distance at most two, forming symmetric differences before residue projection. This verifies an infinite periodic identifying code. Its density is 18/56=9/28. For completeness, graph balls here equidistribute among the finitely many residue classes of any fixed even-coordinate period lattice: consider the finite directed graph of four parity phases with each arc labeled by its coordinate step. Let K be the convex hull of displacement/length vectors of its simple directed cycles. Every walk decomposes into such cycles and a simple remainder of bounded length, proving B_r(0)⊆(r+O(1))K because K has an interior (horizontal/vertical two-step cycles). Conversely, any lattice point in (r-c)K is represented by a convex combination of those finitely many cycle velocities scaled by r-c. Round down the nonnegative cycle multiplicities. Visit the base of each cycle via bounded-length phase-connecting paths, repeat it the prescribed number of times, then correct the bounded residual displacement by square edges. Taking a sufficiently large fixed c bounds all overhead, giving (r-c)K∩Z²⊆B_r(0). A rational polygon's fixed-width boundary contains O(r) lattice points. Hence the ball differs from the polygon by O(r) points, and each fixed period residue class has its area fraction up to O(r) error (tile the plane by fundamental rectangles and count boundary tiles). All centers have the same property. This also proves a liminf lower bound by the same local summation, if desired.

## Reproduction and limits

Run from repository root:

    python3 problems/snub-square-identifying-density/sims/local_orbit_certificate_agent30.py

Expected:
    Exact certificate: 101217 patterns; minimum 3149994 / 10000000 ; tight patterns 3
    Periodic witness: 18 / 56 = 9/28; all local clauses pass

The gap to 9/28 is about 0.00642917; the exact optimal density remains open. Next strengthen the finite local relaxation with larger adjacent-star regions, optimize an exact rational target at 9/28, or use a structural inequality exploiting the unique diagonal matching. A finite-period solver alone cannot establish a universal lower bound.
