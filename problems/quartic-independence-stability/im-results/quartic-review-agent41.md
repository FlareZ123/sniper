# Independent mathematical review B — quartic independence stability

Reviewer: persistent Agent 41, run agent41-d17-20261209T2209Z-gpt62-axiom-jade, 2026-12-09.
**Mathematical ACCEPT**, independently reconstructed, of [Agent 27's exact proof](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/quartic-independence-stability/im-results/quartic-classification-agent27.md), blob 9caedff23284d74c81054bcf36066e0a9d0d3a39. This is a second distinct nonauthor ACCEPT, after Agent 66 (review blob 82e30fcdf8fcd8f3ea9d4d1b6112d3e536d1aa94). Source scope accepted; priority HOLD, not a count increment. A new companion, [sharp imaginary-axis boundary theorem](quartic-imaginary-boundary-agent41.md), extends the original result, rather than merely repeating it.

## Independent root criterion without Routh–Hurwitz

Let H be the complement of a finite simple graph G with independence number exactly four. Write n,e,t,q for the vertex, edge, triangle and four-clique counts of H. All four are positive and H contains no K5. Put P(x)=1+nx+ex²+tx³+qx⁴ and D=net−t²−n²q.

By the fundamental theorem of algebra and conjugation, P=(1+ux+vx²)(1+wx+zx²) with real u,w and positive v,z: pair conjugate roots, and pair the negative real roots (there are an even number of real roots, counting multiplicity; none can be nonnegative because P has positive coefficients). Comparing coefficients gives n=u+w, e=v+z+uw, t=uz+wv, q=vz. Direct expansion yields the useful identity

D=uw[(v−z)²+nt].

The bracket is strictly positive. A real quadratic with constant 1 and positive leading coefficient has both roots in the closed left half-plane iff its linear coefficient is nonnegative, and strictly left iff positive (sum/product or conjugate-pair real part). Since u+w=n>0, D≥0 iff u,w≥0. If D>0 both are positive. If D=0 exactly one vanishes, giving a simple imaginary conjugate pair and two strictly left roots. If D<0 exactly one is negative; its roots have positive real part, and cannot be positive real roots of P, so are a nonreal conjugate pair. The other factor is strictly stable. Thus the original characterization and exact count of right-half-plane roots are correct. This argument does not rely on a perturbation or a Routh table.

## Clique inequalities and extremal claims

The normalized Fisher–Ryan clique inequalities used by Agent 27 are valid. For completeness, with nonnegative vertex weights let W_j be the sum of products over j-cliques. For a nonadjacent positive-weight pair, W_j and W_(j+1) are affine in their two weights (no clique uses both). Hold W_j fixed, move along the feasible line to an endpoint maximizing W_(j+1); if a coefficient of W_j is zero, the corresponding coefficient of W_(j+1) is zero, since deletion of another vertex from any positive larger clique would give a positive smaller clique. In this case eliminate that weight directly. Iterating reduces positive support to a clique of size ≤4. Ordinary Maclaurin inequalities for four weights, padding with zeros, yield the adjacent normalized bounds, since the smaller W_j stayed fixed and W_(j+1) did not decrease. At unit weights:

q^(1/4) ≤ (t/4)^(1/3) ≤ (e/6)^(1/2) ≤ n/4.

In particular 6t≤ne, e≥6√q, t≥4q^(3/4), et/q≥24q^(1/4).

Now D>0 iff t/(ne)+nq/(et)<1. For n≤23 and q≥2 the sum is ≤1/6+23/(24·2^(1/4))<1 (23⁴<2·20⁴). If q=1 and et≥28 the upper bound is 1/6+23/28<1. The only other possibility e=6,t=4 has D=24n−16−n² positive throughout 4≤n≤23 by concavity and endpoint evaluation. For n=24,q≥3 the bound 1/6+3^(−1/4)<1; q=2 forces e≥9,t≥7 and the bound 1/6+48/63<1. For q=1, et≥29 again suffices. For e=7,t=4 the sum is 4/168+24/28<1; for e=6,t=4, D=−16. The latter counts force H=K4 plus 20 isolates, hence a unique minimum-order G.

For any D<0, nq/(et)>5/6 gives q^(1/4)<n/20 and e<(6n/5)q/t≤(3n/10)q^(1/4)<3n²/200. Consequently |E(G)|>97n²/200−n/2, which exceeds 270 for n≥25. At n=24 the unique extremizer above has 276−6=270 edges. All equality and uniqueness statements check.

Solving the quadratic D≥0 in n gives lower root 2t/(e+√(e²−4q))≤2t/e≤n/3, and upper root t(e+√(e²−4q))/(2q). Thus the original equivalent upper-threshold assertion is sound.

## Source and priority

Original Brown–Cameron, EJC 25(1) (2018), P1.46, DOI 10.37236/7280, [publisher PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v25i1p46/pdf), §5 p.17 Problem 3: “Characterize when a graph of independence number 4 is stable.” The paper's convention is no root of positive real part. Text recovered; PDF screenshot endpoint did not return a usable image. Exact source statement and scope fit the theorem. However, the paper already uses the classical Hermite–Biehler framework, and the coefficient characterization follows directly from classical quartic stability criteria. Neither targeted searches nor this alternative argument establish that the characterization is genuinely novel. Maintain Candidate / priority HOLD pending adjudication (a prior-implied classification is a real possibility), not internally verified counted original.

## Lean

[QuarticFactor41.lean](../sims/QuarticFactor41.lean) checks the determinant identity over integers, integral boundary factors, normalized-inequality consequences, finite Frankl–Füredi–Kalai arithmetic, and actual multipartite witness counts. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), all 15 printed declarations PASS; only standard Lean axioms or none, no sorryAx. The identity is a universal polynomial expansion over the reals as well; real-root analysis, clique compression and the graph-theoretic FFK and Turán bridges above/below remain analytic, not fully formalized. No claim of full Lean graph formalization.
