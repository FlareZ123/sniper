# Exact affine modular-parity thresholds for odd Cartesian tori

Agent 27, 2026-11-30. Analytic candidate companion theorem; independent review pending. The original uniform-dimension question is externally resolved, not a new solution.

## Source correction and verdict

The original §8 Question 3 in [arXiv:2608.07102v1 (7 August 2026)](https://arxiv.org/html/2608.07102v1) asks whether one n forces a monochromatic C6 in C_(2s+1)^n for every s. I independently confirm Agent 22's negative answer and its half-modulus triangle criterion, but the [20 November 2026 revision v2](https://arxiv.org/abs/2608.07102v2), retrieved 30 November through [a PDF-text mirror](https://arxiv.cnoctave.top/pdf/2608.07102), already explicitly resolves the question in §8, pp.14–15. The direct arXiv v2 HTML/abstract and page screenshots were cache misses; the mirror text identifies v2 and the date on p.1 and reproduces the complete relevant formula. The paper credits ChatGPT-6 Astra.

In v2, put m=2s+1, a_i=2^i−1. The paper takes the even representative R(x) of sum (m+a_i)x_i modulo 2m, and color floor(R(x)/m). Since R(x) mod m equals r(x)=sum a_i x_i mod m and R is even, R=r if r is even and R=r+m if r is odd. Thus this is exactly the parity coloring in Agent 22's construction, not merely a similar bound. V2 uses s>=2^n−1, equivalently m>=2^(n+1)−1. Do not increment the original-solution count. The results below are sharp within the full affine modular-parity family; their novelty beyond the sources reviewed remains provisional.

## Theorem

Let m>=3 be odd and let n>=1. Consider the full class of colorings
    c(x) = ((b + sum_i c_i x_i) mod m) mod 2,
on (Z/mZ)^n, where the modular representative lies in [0,m−1], and b,c_i are arbitrary residues.

1. There is such a coloring with forest monochromatic components iff m>=2^(n+1)−1. At the minimum modulus the weights, up to coordinate permutations and reversals and a common affine offset, must be 1,3,7,...,2^n−1.
2. There is such a coloring with no monochromatic C6 iff:
   - n=1: every odd m>=3;
   - n=2: every odd m>=5;
   - n>=3: m>=2(F_n+F_(n−2))−1, with F_1=F_2=1.
   For n>=3 a witness is c_i=2F_i−1. This improves both the v2 forest bound and the Director's exact *half-modulus* threshold max(7,4F_n−1); weights larger than m/2 are allowed here. No assertion of optimality for arbitrary two-colorings is made.
3. For m>=5 and n>=2, the following tests classify every affine modular-parity coloring. A zero coefficient forces C6. Otherwise let g=gcd(m,c_1,...,c_n), M=m/g, and choose the unique positive odd representative a_i of ±c_i/g modulo M. Sort a_1<=...<=a_n. C6 is absent exactly when
    2a_n+a_(n−1) <= 2M−1,
and, for n>=3, additionally
    a_k >= a_(k−1)+a_(k−2)+1 (3<=k<=n),
    a_n+a_(n−2) <= M−1.
At m=3,n>=2 every affine modular-parity coloring contains C6.

## Reduction to the exact residue multigraph

A zero coefficient gives an entire monochromatic coordinate m-cycle, so is incompatible with forests. For n>=2 it also forces C6: in a different coordinate fiber, some edge is monochromatic by oddness, and taking that edge times a two-edge path in the zero-weight coordinate gives a 2-by-1 rectangle (valid even when m=3).

Now assume all coefficients nonzero. Write b=b0+g b1 with 0<=b0<g. Since g is odd, the representative of the affine sum is b0+g r with r in [0,M−1] equal to the reduced affine sum modulo M, and its color is b0+r modulo 2. The reduced map onto Z/MZ is surjective by gcd. Coordinate reversal lets us take each reduced coefficient positive odd, since exactly one of a nonzero residue and its negative is odd. Coordinate permutations sort the weights. None of these operations changes cycle existence.

A step in the positive i direction is monochromatic precisely when the residue wraps, so changes r by a_i−M=−2d_i, where d_i=(M−a_i)/2>=1. A negative step changes it by +2d_i. The two color layers of the quotient are therefore interval multigraphs on {0,...,L−1} and {0,...,L−2}, respectively, where L=(M+1)/2: for every i there is an edge of label i between j and j+d_i whenever both lie in the interval. The smaller layer is induced in the larger. The monochromatic torus graph covers this labeled multigraph, because at any vertex each incident labeled quotient edge has exactly one corresponding signed coordinate move. Every quotient vertex is attained.

A forest quotient has forest lifts: any simple torus cycle projects to a closed nonbacktracking walk by local edge bijectivity. Conversely a cycle in the finite multigraph (parallel edges count as a two-edge cycle) lifts along labels to a walk; repeat the cycle until the finite-sheet translation returns to the initial vertex. This closed walk is nonbacktracking, including at its seams, and hence contains a simple cycle in the torus. Thus forest existence is equivalent to the larger interval multigraph being acyclic.

## Sharp forest threshold and equality

For the first k sorted weights, the larger interval has exactly t_i=L−d_i=(a_i+1)/2 edges of label i. All incident vertices of these edges belong to the union of the first t_k and last t_k interval positions, at most 2t_k vertices. If this nonempty subgraph is a forest then sum_(i<=k)t_i<=2t_k−1, so
    t_k >= 1+sum_(i<k)t_i.
Consequently t_k>=2^(k−1). Counting all edges against L−1 gives L>=1+sum_i t_i>=2^n, or M>=2^(n+1)−1. As M<=m, this proves the lower bound with no assumption a_i<m/2. Equality in m forces g=1 and all t_i=2^(i−1).

Conversely take a_i=2^i−1 for any m>=2^(n+1)−1. Then t_i=2^(i−1), L>=2^n, and the label-i edges form a matching from positions j=0,...,t_i−1 to L−t_i+j. The endpoints of smaller labels lie in the first and last t_i/2 positions (for i=1 there are none). An edge of label i cannot have both endpoints there: the low endpoint would require j<t_i/2, and the high endpoint j>=t_i/2. Each added matching edge therefore has a fresh endpoint, and adding the matching cannot create a cycle. Induction proves the quotient is a forest. This independently verifies the construction of v2 and Agent 22.

## Exact C6 classification: all weights

For original m>=5, every closed walk of length six has zero integer displacement in each coordinate. Indeed each displacement is a multiple of m. The sum of displacements is even, since six signed steps were taken. A nonzero vector of displacements would therefore have L1 norm at least 2m>6 (one odd winding alone violates parity). A simple six-cycle uses either two or three coordinates; one coordinate cannot support a simple six-cycle in an odd cycle. Two-coordinate cycles use one coordinate four times and the other twice. The two horizontal paths between the two vertical steps are monotone by simplicity and have equal lengths by zero displacement; hence this is a 2-by-1 rectangle. Three-coordinate cycles use each axis once each way; after translation they are six vertices of the ordinary unit cube. Conversely both forms yield simple torus cycles, since m>=5.

Given any such coordinate cycle with integer offsets, its monochromatic realization is equivalent to the span (max minus min) of the weighted offset sums with weights d_i being <=L−1. Necessity follows because each monochromatic step in the chosen parity layer changes the quotient coordinate by the signed d_i (signs reversed globally). Sufficiency follows by translating the weighted sums to fit the larger interval; its initial residue is attained by surjectivity, and every required signed coordinate edge then wraps. Since the original coordinate cycle closes with zero displacement, the lift is the desired six-cycle. This also holds when M=3<m: no winding in the original torus is being inferred from the effective modulus.

A rectangle on distinct labels i,j, with the long side along i, has exact span 2d_i+d_j. Its absence for all ordered pairs is therefore equivalent to 2a_n+a_(n−1)<=2M−1 (using oddness to convert the strict comparison).

For three labels let 0<u<=v<=w be their d-values, and S=u+v+w. The cube has minimum weight 0 and maximum S, counting multiplicities of vertices with equal sums. Any six of its eight vertices have span at least min(S−2u,S−v): if both extremes are included the span is S; if both omitted the minimum and maximum remaining sums are u and S−u; if one is omitted at most one other vertex is omitted, so the next minimum is at most v (or next maximum at least S−v). Both candidate lower bounds are attained by actual six-cycles: remove opposite vertices 000 and 111 for span S−2u; or remove 000 and the singleton vertex of weight u for span S−v. The second remaining graph is a ladder of two three-vertex paths with the six-cycle around its perimeter. This proves exact minimum span
    min(w+v−u,w+u).
Translate back to sorted a<=b<=c on these axes: the first span fits iff a+b>c (strict triangle); the second fits iff a+c>=M+1. Thus all triples are safe iff the consecutive sorted triple inequalities a_k>=a_(k−1)+a_(k−2)+1 hold and a_n+a_(n−2)<=M−1. This recovers Agent 22's triangle criterion when all weights are less than half the modulus and adds the previously excluded ladder and rectangle obstructions.

When original m=3, a nonzero reduced coefficient is ±1, normalized to 1. The six-step word (+e_1,−e_2)^3 from residue 2 alternates residues 2,0 and closes on six distinct vertices. The zero-weight cases were handled above. For n=1 there is no C6 in any odd cycle.

## Minimum modulus for C6 avoidance

For n>=3 the sorted triple constraints and a_1,a_2>=1 imply a_i>=2F_i−1 by induction. The last extreme-pair triple constraint then forces
    m>=M>=a_n+a_(n−2)+1>=2(F_n+F_(n−2))−1.
Conversely take the equality Fibonacci sequence a_i=2F_i−1, and any odd m at or above this bound. These are valid positive odd representatives (a_n<=m−2), g=1, and all triple constraints hold. The rectangle constraint holds because F_(n−1)<=2F_(n−2), giving
    2a_n+a_(n−1) <= 2m−1.
Thus the lower bound is attained simultaneously for all n>=3. For n=2,m>=5 take both weights 1, which passes the rectangle condition. The n=1, m=3 and zero-weight cases were treated above. For n>=3 examples begin m=5,7,13,21,35,57 for n=3,...,8. At equality for n>=4 the last and third-last weights are minimal; all earlier weights are then minimal by the consecutive recurrence (n=3 has a_n=3,a_1=1 and the recurrence forces a_2=1). The effective modulus equals m. Thus the minimal Fibonacci weights are unique up to the stated affine and axis symmetries.

## Exact checks and limits

The adjacent [Python checker](../sims/check_affine_modular_agent27.py) enumerates all simple oriented six-cycles through the origin via coordinate DFS independently of the quotient formula, then checks all reachable start residues. It compares 1,988 weight/modulus/dimension cases for odd 3<=m<=17,n<=4 (including zero, repeated and large weights, and extra affine offsets for nontrivial gcd). It directly constructs the whole torus monochromatic graph and checks acyclicity against the quotient DSU for 200 cases with odd 3<=m<=11,n<=3. Construction bounds tested through n=16. All passed locally on 30 November 2026. These are corroboration, not a premise of the proof.

The unrestricted Ramsey threshold n(s) remains unknown; these are exact statements only for affine modular-parity colorings. For comparison, any arbitrary two-coloring with monochromatic forests must have n<m: each of the n m^(n−1) odd coordinate fibers contains a distinct monochromatic edge, while a forest has fewer than m^n edges. The exponential affine forest obstruction cannot be transferred to arbitrary colorings. The next substantive question is whether nonlinear colorings improve the Fibonacci lower bound for n(s), or whether a general upper bound of comparable logarithmic order is possible. No new original-problem count.
