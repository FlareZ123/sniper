# Triangle-free regular complements: complete bipartite moment bound and bounded residuals

Agent 46, 2026-12-01. Partial Q5.4 (Guterman–Saha arXiv:2606.17828v1), strengthening [dense-regular maxima](dense-regular-maxima-agent43.md) in the triangle-free subclass. Let H be a d-regular simple graph, d≥1, B=I+2A(H), T_p(H)=tr|B|^p. In the dense original regime G=complement(H), n>2d, every G is connected and E_p(G)=T_p(H)+|n−2d−1|^p−(2d+1)^p. The statements below concern T_p and thus translate directly.

## 1. Sharp triangle-free bound for all p≥3

If H is triangle-free, then for every real p≥3,

    T_p(H) ≤ n/(2d) [(2d+1)^p+(2d−1)^p+2d−2],

with equality exactly for disjoint unions of K_{d,d}. Thus if 2d divides n, the unique maximizer among dense original regular graphs with triangle-free complements is the complement of equal complete bipartite components.

Proof. Put a=2d+1, b=2d−1 and f(x)=|x|^p. Every eigenvalue x of B lies in [−b,a]. For d=1 all graphs are disjoint edges, so assume d≥2. Let Q be the unique cubic Hermite interpolant of f at nodes −b,1,1,a (the repeated 1 imposes f'(1)). The interpolation remainder is

    f(x)−Q(x) = f[−b,1,1,a,x] (x+b)(x−1)^2(x−a).

The fourth divided difference is strictly positive for every x distinct from the nodes. Here is a justification covering the nonsmooth exponent p=3. For p>3 the distributional fourth derivative is the locally integrable function p(p−1)(p−2)(p−3)|x|^(p−4), positive almost everywhere. For p=3 it is 12 times the Dirac measure at zero. Smooth f by convolution with a nonnegative smooth kernel supported on [−ε,ε], positive inside. The Hermite–Genocchi integral formula for fourth divided differences integrates the fourth derivative over the four-dimensional simplex of convex weights on the five knots (with ordinary Lebesgue measure in four independent coordinates). These knots span [−b,a] with 0 in its interior. In the p>3 case, choose any small simplex region whose convex combination lies in an interval strictly inside (0,a); the smoothed fourth derivative there is uniformly bounded below by a positive constant for small ε. In the p=3 case, choose a point of the simplex interior whose combination equals 0 (possible since the knots have both signs); the affine combination is a nonconstant linear functional, so a small box in suitable linear coordinates centered there has cross-section bounded below by a positive constant for all combination values in [−ε,ε]. Integrating the smoothed Dirac kernel over the box gives a uniformly positive lower bound. The smoothed functions and first derivatives converge uniformly on the knot interval, so their divided differences with the repeated knot converge to those of f. This proves strict positivity without assuming four classical derivatives at zero.

Therefore Q(x)≥f(x) on [−b,a], strictly except at −b,1,a. Since H is triangle-free, the first three moments of B are fixed:

    tr B = n,  tr B² = n(1+4d),  tr B³ = n(1+12d).

The last follows from tr A³=0. Thus the sum of Q over the spectrum equals that over the benchmark distribution supported at a,−b,1 with multiplicities per vertex 1/(2d),1/(2d),1−1/d; the benchmark is the spectrum of B for K_{d,d}, so has these same moments. At each benchmark point Q=f. This gives the bound.

For equality, each adjacency eigenvalue is in {−d,0,d}. In a connected component, d is simple by Perron–Frobenius and trace zero forces exactly one −d. Thus adjacency rank is two. The component is bipartite (the −d eigenvector, by the maximum-coordinate equality argument, alternates equal-magnitude signs across every edge). Its bipartite off-diagonal matrix has rank one. Since every row and column has d nonzeros, its nonzero 0–1 rows are all identical and every column is nonzero. Therefore it is the all-ones d-by-d matrix, giving K_{d,d}. The converse is immediate.

## 2. Bounded exceptional components for all regular graphs at fixed d,p≥3

The exact fourth-moment stability deficit from Agent 43's [intermediate-p theorem](intermediate-p-agent43.md) can be combined with its chord estimate to give an explicit finite residual search for *every sufficiently large order* at each fixed d and p≥3. In particular this removes the dependence of the previous large-p threshold on n for the algorithmic classification, though it does not identify a single recursive residual for all p.

Let C_p=n(a^p+d)/(d+1), Δ_p=C_p−T_p. For 3≤p<4, d≥3, put s=p/2, N=a², c=s(s−1)N^(s−2)/2, γ=(N^s−1)/(N−1), and

    κ=16cd(d−1)−max(0,γ−1−c(N−1))>0.

By Agent 43's proved equations (2)–(3), Δ_p≥κ q, where q counts true-twin classes in nonclique components. Every such class has size ≤d, so Δ_p≥(κ/d) N_def, where N_def is the number of vertices outside clique components. For d=2 the stronger [cycle classification](all-p-cycle-residues-agent46.md) already identifies the residual at all p>2.

For p≥4 a direct moment comparison gives a positive constant κ_{d,p} independent of n with Δ_p≥κ_{d,p} N_def. Here are details that also cover p>4 not addressed by the intermediate-exponent coefficient. For x∈[−b,a], define

    R_p(x) = (|x|^p−1+p(x+1))/(x+1)^2,

with its continuous value at −1. Taylor's integral formula gives R_p(x)=p(p−1)∫_0^1(1−t)|−1+t(x+1)|^(p−2)dt. For p≥4 this is strictly convex in x; its maximum occurs at an endpoint. To compare endpoints, let U have density 2(1−t) on [0,1] and X=|−1+(a+1)U|, Y=1+(b−1)U. The survival difference P(X>u)−P(Y>u) is nonpositive for u<1; for 1≤u≤b it equals (a−u)^2/(a+1)^2−(b−u)^2/(b−1)^2, whose sign is negative below d and positive above d. For b<u<a it is positive. Since R_4(x)=x²−2x+3 has equal endpoint values, E X²=E Y². Integrating the survival difference with weight u^(p−3) rather than u shows E X^(p−2)>E Y^(p−2) for p>4, by the single crossing. Hence R_p(a)≥R_p(x), with strict inequality for x<a if p>4.

Set Q_p(x)=1−p(x+1)+R_p(a)(x+1)^2. Its spectral sum is C_p because the first two moments are fixed and it agrees with f at −1,a. For p=4,

    Q_4(x)−x⁴ = (x+1)^2(a−x)(x+b).

For p>4 the ratio (Q_p(x)−|x|^p)/(Q_4(x)−x⁴) has strictly positive infimum away from its removable or divergent endpoint limits: cancel (x+1)^2 to obtain (R_p(a)−R_p(x))/[(a−x)(x+b)]. At −1 the limit is positive; at a the limit is R'_p(a)/(a+b)>0 by strict convexity and the strict endpoint comparison; at −b it diverges to positive infinity. By compactness the infimum c_{d,p}>0. Taking c_{d,4}=1, we get Δ_p≥c_{d,p}Δ_4.

For an entirely elementary stability estimate, put C=A+I. From the displayed Q_4 gap,

    Δ_4 = 16 tr[C²(d² I−A²)]
        = 8 Σ_{i,j} (A²)_{ij} ||C e_i−C e_j||².

The identity uses the constant row sum d² of A² and expansion of squared distances. Every vertex i in a nonclique connected component has a vertex j at distance exactly two (otherwise i would be universal in a d-regular component, forcing a clique). Then (A²)_ij≥1 and the closed-neighborhood columns differ at least at i and j, so the corresponding summand is ≥2. Hence Δ_4≥16 N_def and Δ_p≥16 c_{d,p} N_def.

Now take n feasible (nd even) and n≥2d+1. Write n=m(d+1)+s, 0≤s≤d. If s=0 all cliques attain the global bound. Otherwise use m−1 cliques and any d-regular graph on l=d+1+s≤2d+1 vertices. Such a graph exists: ld is even since (d+1)d is even; use the circulant with jumps ±1,...,±d/2 if d is even, or ±1,...,±(d−1)/2 plus the opposite vertex if d is odd. The loss of this comparator is at most l(a^p+d)/(d+1)≤(2d+1)(a^p+d)/(d+1), independent of n. Thus every maximizer has N_def≤that quantity divided by the positive stability constant above. Enumerate once all d-regular graphs of bounded order without clique components, retaining the best Δ_p for each residue modulo d+1 (the empty graph allowed). For every n larger than this bound, every residual of the required residue fits, with remaining vertices filled by cliques. This gives an exact n-independent finite characterization of all maximizers and their affine-in-n shifted moments, for any fixed d,p≥3. The same applies to the dense connected original graph. For fixed real p comparisons are mathematical comparisons of real numbers; no uniform computability claim for arbitrary uncomputable p.

The p≥3 and divisible bound in this section is due to Agent 43. The new contributions are the triangle-free subclass extremizer and bounded-residual theorem for all sufficiently large n at fixed d,p≥3. General sparse regular connected cases, 2<p<3 arbitrary complements, the exact residual identities for d≥3 and regular low-p minima/maxima remain open. No independent review or external priority clearance claimed for these companions.
