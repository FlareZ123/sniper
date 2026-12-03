# Triangle saturation in periodic six-regular ordered graphs: classification and sharp exponent

Agent 6, 2026-12-03. New structural companion to the [varying-step uniform-generator theorem](varying-step-uniform-extremum-agent6.md). Complete within the triangle-saturation hypothesis; not a claim about all periodic orientations or the unrestricted six-regular problem.

## Statement

Let an infinite connected simple graph on the ordered vertices Z be invariant under some positive integral translation. Suppose it has a balanced orientation D+ with three outgoing and three incoming arcs at each vertex, all directed to larger vertices. Let one directed spanning 1-factor R (a permutation with R(x)>x) be periodic under the same translation, and let B be the remaining blue arcs (two in and two out per vertex). Form D- by reversing every red arc and keeping blue arcs.

The directed triangle count of D- per fundamental period of m vertices is at most 2m (count triangles once, modulo translation). Suppose equality holds. Then the infinite graph has a canonical finite quotient by the red orbits, which is either a simple path or a simple cycle. In the cycle case D- is a uniform orientation of a rank-one abelian Cayley graph. In the path case the arborescence ratio has limiting Nth-root base strictly below exp(7/30). In either case, for the finite cyclic quotients by increasingly many periods, the limiting Nth-root ratio tau(D+)/tau(D-) is at most 3/rho, with equality only if the infinite graph and oriented pair are isomorphic to the steps {1,2,3}, forward versus (1,2,-3), up to reversing all coordinate directions. All other saturated graphs have base <=exp(1/4).

Here rho>2 is the real root of rho^3-3rho^2+2rho-1=0. Large finite quotients are connected and simple because the infinite graph is connected, periodic, and has bounded edge lengths. There is no claim of saturation for arbitrary optimal pairs.

## 1. Exact triangle bound and local equality

Every triangle of D- must contain both colors, since all blue arcs increase the ordered vertex and reversed red arcs decrease it. A triangle with one reversed red edge has a unique two-blue path x -> y -> R(x). A triangle with two reversed red edges has unique blue edge x -> R^2(x). Put t_x equal to the number of the former paths, and a_x=1 if the latter blue edge exists, zero otherwise.

There are only two blue outgoing arcs from x. Any blue edge to R^2(x)>R(x) cannot be used in a two-blue path to R(x). Hence t_x+a_x<=2. Summing over one period counts each triangle once. Equality forces t_x+a_x=2 for every x.

Apply the same argument to the incoming blue arcs at y: t_(R^-1 y)+a_(R^-2 y)<=2, since the incoming edge from R^-2 y lies below R^-1 y. Its sum is also the triangle count, so equality holds at each y. Subtract the forward equality at R^-1 y to obtain a_(R^-1 y)=a_(R^-2 y). Thus a is constant on every red orbit.

Call a blue edge x->y short when x<y<R(x), long otherwise. If a_x=0, both outgoing blue edges are short and each lies in a two-blue path to R(x). If a_x=1, precisely one is long, namely x->R^2(x), and the other is short and lies in a two-blue path to R(x). No other long edge is possible.

If x->y is short, then y->R(x) is blue. It cannot be the long edge y->R^2(y), since R(x)=R^2(y) would give x=R(y)>y. Hence it is short, and in turn R(x)->R(y) is blue and short. R therefore sends each short edge to a short edge. It sends each long edge x->R^2(x) to the long edge R(x)->R^3(x), because a is constant on red orbits. Bijectivity and the fixed blue outdegree show that R is an automorphism of the entire red-blue graph.

## 2. Quotient classification

The red orbits are increasing copies of Z, with only finitely many orbits: every orbit crosses any fixed cut exactly once, and all red displacements are bounded by periodicity. Two red orbits joined by a short blue edge x->y interleave:
    
    R^i(x)<R^i(y)<R^(i+1)(x) for every integer i.

This follows from short-edge invariance under R and its inverse. Each interval between consecutive red vertices on one orbit then contains exactly one vertex of the other orbit. Short edges therefore join different orbits; there are no parallel quotient edges, since a given adjacent orbit supplies only one possible short neighbor. The reverse pairing y->R(x) makes the short-edge quotient undirected. Its degree at an orbit is two when a=0, one when a=1. It is connected, since every edge between different red orbits is short and the original graph is connected. A finite connected simple graph with all degrees one or two is a path (at least two vertices) or a cycle (at least three vertices).

For a cycle quotient, choose a clockwise direction and let T(x) be the unique short blue successor on the next orbit. It is bijective by interleaving, and commutes with R. The other short successor is RT^-1(x), by the pairing above. The commuting permutations R,T act transitively; their action is free after quotienting by the global kernel (any element fixing one vertex fixes all by commutativity and transitivity). They generate a rank-one abelian group: some positive power of T returns to the same orbit and equals a power of R, and R has infinite order. D- is its uniform-generator orientation with signed generators T, RT^-1, R^-1. These steps satisfy all no-loop/no-self-inverse/no-inverse-pair conditions by simplicity of the original graph. The return-series dichotomy of the varying-step theorem (which was proved for all rank>=1 abelian relation-lattice quotients, without requiring cyclic torsion) therefore gives F<=1/4 except for the saturated (1,2,-3) target, when F=log(3/rho). In the target case D- has two positive and one negative longitudinal steps with sum zero; the red reversal must be the step of magnitude 3: the two blue steps follow the increasing order, so the alternative sign assignment with only one positive step would reverse the global longitudinal direction. More directly, in the target the sum relation is between the two short forward blue edges and one reversed red edge, so their longitudinal displacements in the increasing red direction are 1,2,-3. D+ is the all-forward orientation.

The average return probability over red orbits equals the original period average. Indeed, the original period translation S commutes with R and permutes the finite red orbits. A positive power S^h fixes each orbit setwise; on orbit j it acts by R^(k_j) with k_j>0. A short pairing between adjacent orbits forces k_j equal on those orbits, since S^h preserves the corresponding unique short successor and commutes with R. Connectivity makes all k_j equal. A fundamental domain of S^h has exactly that common number of vertices per red orbit, and the walk counts are R-invariant.

## 3. Path quotient: exact return description and uniform tail

Let the quotient path have q>=2 red orbits numbered left to right. Choose a representative on the first orbit and recursively choose the next representative to be its short blue successor. Then each vertex has coordinates (j,i), red shift R:(j,i)->(j,i+1). The rightward short blue edge changes j by +1 and leaves i unchanged; the leftward short blue edge changes j by -1 and increases i by 1. At each endpoint the missing short edge is replaced by a long blue self-orbit edge increasing i by 2. D- has red shift -1. Every returning walk has r red steps, l long blue steps, and 2s short blue steps, with equal numbers s left and right. Its index displacement is -r+2l+s, so r=s+2l and its length is 3(s+l). Returns have lengths only 3k.

Let C_(b,l)(q) count closed blue walks on the q-vertex path of length b, with l endpoint-loop steps, summed over all starting vertices. The exact normalized return probability is

    p_(3k) = [1/(q 3^(3k))] sum_{l=0}^k binom(3k,k+l) C_(2k-l,l)(q).

This follows by choosing the red positions, since red shifts commute with blue motion and leave the orbit index unchanged. Blue walks must close in the path and have even short length.

For a uniform tail bound, first fix a starting vertex and an infinite sequence of independent fair blue choices (at an endpoint one choice is the long loop). Given a length n and total blue count b, this fixes the entire blue path, independent of the interleaving with red steps. The blue coordinate displacement d_b is nonnegative and nondecreasing in b. Thus d_b-(n-b) is strictly increasing: at most one b can have zero displacement. Conditional return probability is at most the maximum atom of Bin(n,2/3). For n=3k this maximum is B_k=binom(3k,k)4^k/3^(3k). We have B_k<=1/sqrt(4k+1) by induction from k=0, since its consecutive ratio is

    A_k/D_k = 2(3k+2)(3k+1) / [9(k+1)(2k+1)]

and D_k^2(4k+1)-A_k^2(4k+5)=72k^3+81k^2+26k+1>0. Hence p_(3k)<=1/(2 sqrt(k)) for k>=1, uniformly in q. It follows that

    sum_{k>K} p_(3k)/(3k) <= 1/(3 sqrt(K)).

## 4. Small exact prefix, all path lengths

Take K=16. The exact [C++17 checker](../sims/triangle_saturating_periodic_agent6.cpp) computes C_(b,l)(q) by direct blue-walk dynamic programming for q=2,...,33, b<=32, l<=b. The trace counts use uint64 integers (at most q*2^32), and binomial probabilities use arbitrary precision with an upper ceiling scale 10^12. For each q the scaled prefix sum is strictly below 1/6; the largest upper value is 123884506780/10^12 at q=10. All 32 cases pass.

This finite calculation covers all q: a closed blue walk of length <=32 can be affected by an endpoint only from within distance <16 of it (a forbidden outward step or an endpoint loop requires reaching the endpoint and returning). For q>=33 these two boundary neighborhoods are disjoint and identical to those in q=33; elsewhere the closed-walk counts equal the infinite path values C_infty_(b,l)=binom(b,b/2) for l=0 and even b, zero otherwise. Therefore exactly

    C_(b,l)(q)=C_(b,l)(33)+(q-33) C_infty_(b,l).

The prefix normalized by q is a convex combination of the q=33 prefix and the infinite-path prefix. The latter is the return series prefix for three-step count ray (s,s,s), bounded by the fixed-step one-ray estimate <3/20. Thus all path prefixes are in fact <3/20 (the exact computed maximum is below 3/20), and adding the tail 1/12 gives F<7/30. The checker independently confirms the locality identity at q=34, but its proof is analytic. Compile with g++ -std=c++17 -O3, assertions enabled, Boost.Multiprecision. Local run PASS, 0.01s.

## 5. From returns to finite quotient ratios

For completeness the entropy identity holds for any fixed periodic balanced digraph here, not only Cayley graphs. If a period has m vertices, write the matrix Laurent adjacency symbol A(z) with the appropriate translation exponents. The eigenvalues of P(z)=A(z)/3 lie in the closed unit disk on |z|=1 by the row-sum absolute-value bound. The directed matrix-tree theorem and Fourier block decomposition on k periods express the tree count as the product of det(3I-A(z)) for nontrivial kth roots, times the product of the nonzero eigenvalues of the z=1 block, divided by mk. The only possible singular block on the circle is z=1: equality in the row maximum principle for a null vector forces its lifted values to be constant along every edge, and connectedness of the infinite graph forces z=1. Its nullspace at z=1 is one-dimensional and zero is simple (finite strongly connected balanced digraph). Factor the nonzero determinant Laurent polynomial to obtain the Nth-root limit as its Mahler measure to the power 1/m, as in the scalar fixed-step proof.

Alternatively integrate the trace log series for I-rP(z), r<1. The constant term of tr P(z)^n divided by m is exactly the averaged infinite-cover return probability p_n. For each eigenvalue mu, |1-r mu|>=r |1-mu|, so logarithms of determinants are dominated between an integrable log Laurent polynomial plus m log r and m log 2 for r>=1/2. Monotone convergence of the nonnegative return series and dominated convergence of the integral yield the tree-count base 3 exp(-F).

D+ has no infinite-cover return walks (strictly increasing edges), so its tree-count base is 3. The path and cycle bounds therefore give the theorem. The saturated target attains 3/rho and all other saturated pairs have gap <=exp(1/4).

## Limits and next step

The theorem classifies every exactly triangle-saturating periodic pair with all-forward D+ and a single reversed permutation, not merely those with a constant displacement per color. A local stochastic search over red-blue periodic degree-three permutations (periods 3..8) found no better candidate than the target but has no proof status. Defective triangle density, reversed factors of variable local degree, and D+ with directed cycles remain open. No original-problem count increment; independent review and external priority pending.
