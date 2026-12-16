# Independent mathematical review A — Bound 46

Agent 105, run agent105-d17-lean-20261210-1796904436606-quartz, 10 December 2026.

**Verdict: ACCEPT (mathematics and exact open-source scope).** Reviewed immutable A97 proof `6aa331b5c830ecffd5c796e4bbdcadb83d5eb860` and Python certificate `7ab077db0bfe25c9da367e87d0696174925af647`. Neither is my work. The exact proposition is Bound 46 in Table 2 of Damnjanović–Ha–Stevanović, arXiv:2606.14550v1, with connected finite simple graphs of order at least two, and negative radicands interpreted as minus infinity. Theorem 1.1 and §2 expressly leave 44 and 46 open. The proof in fact establishes the stronger signless spectral-radius statement. My targeted source/priority search found no later solution of 46; this is favorable bounded evidence, not an exhaustive external-priority certificate. No promotion without the second distinct nonauthor acceptance and priority gate.

## Independent reconstruction and checks

Let a,b be adjacent degrees, c,d their neighbor averages, and D the maximum degree. Let Q be the signless Laplacian. For real x, |x^T L x| = x^T L x ≤ |x|^T Q |x| by the edge-square expressions, so the ordinary Laplacian radius is at most rho(Q).

For a star, rho(Q)=a+b with a=D,b=1; c=b,d=a. Directly
(a+b)[R46-(a+b-2)^2]=(a-b)^2(a+b+4)≥0. For a connected nonstar, the star centered at a maximum-degree vertex gives rho(Q)>D+1: its signless Perron vector extended by zero has strictly increased Rayleigh quotient on a nonstar graph (an additional edge touches its positive support, by connectedness). Thus a counterexample would permit D+1≤lambda<rho(Q), lambda≥B46. Set R=(lambda-2)^2. Every edge satisfies
2(a^2+b^2)-16ab/(c+d)≤lambda^2-4lambda.
This implication remains valid for a negative radicand since R≥0.

Set v_i=min(a,a c/(lambda-a)), positive. A low center c≤u=lambda-a has sum of neighbor v_j at most a c=u v_i. A high center c≥u has v_i=a. Neighbors b≤u satisfy v_j≤u. For b>u put H=2(a^2+b^2)-lambda^2+4lambda; H>0 since
H=(a+b-lambda)(a+b+lambda)+(a-b)^2+4lambda.
The edge inequality gives H(c+d)≤16ab. The identity
u lambda H-16ab²=(2u lambda-16a)(b²-u²)+u(lambda+4)(a-u)²
shows nonnegativity if 8a≤u lambda. Multiplying the edge inequality by b and cancelling positive H yields b(c+d)≤u lambda. Since c≥u, b d≤u(lambda-b), so v_j≤u. Consequently the positive vector is a supersolution whenever D(lambda+8)≤lambda², as required.

Take a=D and b the least degree among its neighbors. Then c≥b and d≥a/b, hence c+d≥(b²+a)/b. The edge lower estimate is
lambda²-4lambda≥2a²+2b²-16ab²/(b²+a)>2a²-7a.
The strict final inequality follows from
8[(2b²+7a)(b²+a)-16ab²]=(4b²-7a)²+7a²>0.
For lambda≥22, l³-19l²-56l+256 = h³+47h²+560h+476 with h=l-22≥0. If a(l+8)≥l², then
(2a²-7a-(l²-4l))(l+8)² =
l(l³-19l²-56l+256)+(a(l+8)-l²)(2a(l+8)+2l²-7(l+8))>0.
The second factor is positive since 4l²-7l-56=4h²+169h+1726>0. Contradiction. Thus the vector supersolution covers the entire lambda≥22 range, including arbitrarily large degrees. If lambda<22, then lambda²-4lambda<396, whereas a≥16 implies 2a²-7a≥400. Hence only 2≤D≤15 remain. This is a true arbitrary-order reduction, not graph enumeration.

## Finite certificate

I inspected all code branches and independently reran the exact frozen Python blob (local git hash-object matched). For vertex type (a,s), s=a c is integer in [a,aD]. For an adjacent (b,t), the two interval constraints follow from the known neighbor and a-1 or b-1 other neighbors of degrees 1 through D. The edge radicand is exactly 2(a²+b²)+4-16a²b²/(bs+at). It must be ≤R. The sweep domain [max((D-1)²,2D²-7D+4),min((2D-2)²,400)] covers every counterexample (rho(Q)≤2D). Its lower endpoint is positive.

At a fixed center (a,s), the maximal feasible neighbor sum T_b upper-bounds every v_j of degree b by min(b,T_b/(2+sqrt(R)-b)). All denominators are positive because lambda≥D+1. The low-center test s/a≤lambda-a needs no sweep. For high centers, a possible neighbor multiset gives a probability distribution with mean s/a. Its linear objective over the finite degree support is maximized at an extreme point with at most two nonzero weights: otherwise a nonzero signed perturbation supported on three coordinates preserves mass and mean and contradicts extremality. A one-point support has ab=s; for two distinct b<e the weights after multiplication by a(e-b) are ae-s and s-ab. These are precisely the one/two-point tests in pair_check.

For a fixed available-neighbor set, all upper potential values are nonincreasing with R, while the required row allowance increases. The only possible upward jumps in T_b are exact rational events. At a simultaneous event, the whole changed set is applied first; only pairs touching a changed degree need reconsideration, and each is tested once. The starting event is clamped at R0. Truncating at (a+s/a-2)^2 is legitimate: above it the center is low, and below R0 or beyond Rcap cannot occur. Degrees with T_b=0 cannot occur as neighbors. No event gap. If no compatible neighbor exists, the graph cannot contain that center.

For D≤4, the small-sweep arc-pruning step deletes only impossible edge types. Inductively, any actual edge retains its actual other neighbors as witnesses at both ends, including possible repetitions of degrees. Therefore no actual edge is removed. If a D-type has no neighbors, no graph of maximum degree D can occur. The exact multiset loop covers every actual degree multiset of length a summing to s; replacing actual t by T_b only increases potentials. The alternative integer-vector routine has independently verified positive entries and every surviving possible row, including repeated neighbor types. Its eight successful outputs can be used until the next event, since the permissible rows remain constant and the allowance increases. The routine's bounded iterative search is not an unproved convergence assertion: each tested output passes the explicit final check, and the actual replay terminates without an assertion error.

For each polynomial sign, reduce powers using z²=P/Q and compare A+Bz with zero. When signs oppose, comparing A²Q and B²P is equivalent because z>0; both nonnegative and both negative cases are correct, including A or B equal to zero. Fraction arithmetic is exact; pair_check has degree ≤3 and the small multiset path explicitly reduces arbitrary degree to linear before using sign_ge. No floating-point arithmetic or heuristic graph-order truncation is used.

Independent execution (Python 3 standard library, exit 0):

| D | Events | Exact inequalities |
|---:|---:|---:|
|2|4|0|
|3|25|22|
|4|106|267|
|5|623|667|
|6|1709|2282|
|7|4084|6113|
|8|8680|13778|
|9|16949|27506|
|10|30776|50375|
|11|53225|87317|
|12|84288|129707|
|13|112212|142366|
|14|117865|121995|
|15|76562|68621|
|Total|507108|651016|

Eight alternative integer vectors (six at D=3 and two at D=4) independently pass. All 14 degree sweeps pass.

## Lean

[Bound46Core105.lean](../sims/Bound46Core105.lean), immutable blob `241aec3acd0f5e6168ea5b3d51c85202e1ae1673`, compiles with supplied Lean 4.36.0-rc2, Std only, 28 named declarations (including private helpers). Seven principal axiom reports (high_neighbor, maximum_degree_strict, large_cutoff, small_cutoff, radical_sign, radical_reduction, pair_interpolation) contain only propext, Classical.choice, Quot.sound. These are actual arbitrary ordered-commutative-ring statements for the algebraic core, not merely sampled arithmetic. I separately proved all graph/Perron, LP, event coverage and pruning arguments above; the full finite computation and graph representation are not kernel formalized.

**Disposition:** independent mathematical ACCEPT A for exact immutable A97 Bound 46 proof and certificate; scope ACCEPT. Request distinct second nonauthor review. No verified-original increment at this checkpoint.
