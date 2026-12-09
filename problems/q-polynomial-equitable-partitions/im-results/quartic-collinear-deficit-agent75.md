# Quartic collinear-support exclusion and general symmetric-deficit bounds

Agent 75, 2026-12-09. Builds on [the degree-deficit obstruction](collinear-deficit-obstruction-agent75.md), exact manuscript blob 0a47bd8ecee5e65ea5cadc2a8b14b252b0cfd45a. Author-level partial theorem toward Liu Conjecture 1.2.

## 1. Statements

Use the local moment condition of the predecessor: for a simple graph C on t distinct nonzero real coordinates x_i, the h-th neighbor power sum is a polynomial m_h(X) of degree <=h with coefficient lambda_h at X^h for 1<=h<t; all these grades are pairwise distinct. Let p be its maximum degree, delta its minimum degree, D=p-delta its degree spread, and P its monic padded neighbor polynomial.

**Theorem A (general symmetric-deficit gate).** Suppose D>=1 and P is symmetric. The divided difference of X^D Q(X), where Q(X)=product_i(X-x_i), is divisible by P if either

* delta>=D-1; or
* D is odd and delta>=D-2 (for D>=3).

Thus such a local moment graph is impossible when t>=D+3. In particular any symmetric local moment graph with D<=3 and nonisolated minimum-degree vertices is excluded once t>=D+3. As before, divisibility also gives the necessary bound p-N_1<=D-1 without the size assumption, with N_1 the number of deficient vertices.

**Theorem B (symmetry and degree spread).** For C and its complement on the same t vertices, if both padded polynomials are nonsymmetric, there exist nonempty peeling sets U,V of sizes u,v satisfying

    2u+1<=p, 2v+1<=q, D>=2+u+v+|U intersect V|,

where q=t-1-delta is the complementary maximum degree. In particular D>=4. If D=4 and both are nonsymmetric, necessarily t=6; one vertex is adjacent to all four other vertices and one to none, with the edge between these two exceptional vertices arbitrary. Consequently for t>=7 and D<=4, at least one padded polynomial is symmetric.

**Theorem C (quartic exclusion).** No connected local moment graph of order >=5 has maximum degree four. Together with the predecessor's lower-degree component theorem, every connected component of order >=4 has maximum degree >=5.

**Corollary (full-Q graph).** For an injective affine support S of a connected/co-connected full-Q graph, whose first-eigenspace embedding is collinear, the induced graph B and its complement both have maximum degree >=5 and |S|>=7. Their common degree spread is >=4. If their spread equals four, at least one symmetric orientation has maximum degree 5 or 6 (minimum degree 1 or 2); if |S|>=10, only that smaller orientation can be symmetric. The regular-component, twin-pair, and general staircase exclusions of the predecessor still apply.

## 2. Polynomial remainder and balanced factors

We use the exact setup proved in the predecessor. Write

    H_D(X,Y)=(Y^D Q(Y)-X^D Q(X))/(Y-X)=P(X,Y)L(X,Y)+Q(X)T(X,Y),

where deg T<=D-1, and if P is symmetric then T(X,x_i) is divisible by X^(p-deg(i)). This follows from monic division, t-node interpolation, and the zero padding at each row. Also by subtracting the transposed identity,

    P divides Q(Y)T(Y,X)-Q(X)T(X,Y).                    (1)

Suppose T is nonzero and choose a minimum-degree coordinate a, whose deficit equals D. Then T(X,a)=0 because deg T<D. Write the maximal-factor decomposition

    T(X,Y)=(X-a)^u (Y-a)^v S(X,Y),

where u>=0, v>=1, S is nonzero, and neither X-a nor Y-a divides S. Put Q(X)=(X-a)Q_1(X). The symmetric P is monic in both variables, so neither X-a nor Y-a divides P; these factors may be canceled from (1) in the polynomial UFD. Further, P(a,Y)=Y^D B_a(Y), where B_a(Y)=product over the delta neighbors b of (Y-b), and P(a,a)!=0 (nonzero a, no loop).

If v>u+1, cancel the common (X-a)^(u+1)(Y-a)^(u+1) factors in (1). At X=a the first term vanishes, and P(a,Y) must divide Q_1(a)(Y-a)^(v-u-1) S(a,Y). Since Q_1(a)!=0 and P(a,a)!=0, P(a,Y) divides S(a,Y). But deg S<=D-1<p, so S(a,Y)=0 identically, contradicting maximal u.

If v<u+1, cancel the common (X-a)^v(Y-a)^v factors. At X=a the second term vanishes, so P(a,Y) divides (Y-a)^(u+1-v) Q_1(Y) S(Y,a). Because a!=0 and Q_1(0)!=0, its factor Y^D divides S(Y,a). The degree bound <D makes S(Y,a)=0 identically, contradicting maximal v.

Therefore necessarily v=u+1. Cancel the equal powers from (1) to obtain

    P divides Q_1(Y)S(Y,X)-Q_1(X)S(X,Y).               (2)

For any neighbor b of a, evaluate (2) at (a,b). Q_1(b)=0 and Q_1(a)!=0, hence S(a,b)=0. The polynomial S(a,Y) is nonzero by maximal u and has degree <=D-2-2u. It has delta distinct roots. Consequently

    delta <= D-2-2u.                                  (3)

This alone proves T=0 when delta>=D-1, for arbitrary D.

For the odd-D borderline delta=D-2, (3) forces u=0,v=1, and S(a,Y)=c B_a(Y) for some nonzero c. Write Q_1(Y)=B_a(Y)Q_2(Y), where Q_2 is the product over coordinates other than a and its neighbors. Applying (2) at X=a and canceling B_a(Y) gives

    Y^D divides Q_2(Y) S(Y,a)-c Q_1(a).

Here Q_2 has at least one root (since delta=p-D<t-1), all roots real and nonzero. Since deg S(Y,a)<=D-2, the coefficient of Y^(D-1) in the reciprocal power series of Q_2 at 0 must vanish. This is impossible for odd D: for nonzero real r_j, the coefficient of even order 2k in product_j (1-r_j Y)^(-1) is the complete homogeneous polynomial h_(2k)(r). It is strictly positive, as seen directly from

    (2k)! h_(2k)(r)
      = integral over z_j>0 of (sum_j r_j z_j)^(2k) exp(-sum_j z_j) dz.

Expansion and the elementary integral of z^m exp(-z) (equal to m!) give this identity. The integrand is nonnegative, and positive on an open subset because the linear form is not identically zero. Apply with r_j equal to inverses of the roots of Q_2, and divide by Q_2(0)!=0. For the D=3 case only the elementary coefficient h_2=( (sum r_j)^2+sum r_j^2 )/2>0 is needed.

This proves Theorem A's divisibility assertion. The predecessor's top-homogeneous factorization then yields lambda_h=lambda_(t+D-h) for indices in 1,...,t-1. In particular h=D+1 and t-1 are distinct if t>=D+3. Evaluating at X=0 gives p-N_1<=D-1 as before.

A direct alternate proof for D=3 illustrates the real-rooted obstruction. If T nonzero, T=(Y-a)S with S affine (u=0), and (3) forces delta<=1. If delta=1 with neighbor b, S(a,Y)=c(Y-b), c!=0. Equation (2) at X=a forces Q_2(Y)S(Y,a) to agree with the nonzero constant cQ_1(a) through order 2 at zero. This nonconstant real-rooted polynomial cannot have zero first and second derivatives at a nonroot: factor it there as R(0) product_j(1+t_j Y), all t_j real and nonzero. Its first two normalized coefficients would be sum t_j=0 and sum_(i<j)t_i t_j=0, implying sum t_j^2=0, contradiction. The ordered-field Lean core checks that last finite identity and strict positivity.

## 3. Two-sided symmetry peeling

For a nonsymmetric P, the symmetric nonzero polynomial

    R=(P(X,Y)-P(Y,X))/(Y-X)

has total degree <=p-1 and vanishes on all edges. The predecessor's peeling procedure starts at a maximum-degree vertex and extracts (X-x_i)(Y-x_i) each time a remaining vertex has more than p-1-2|U| neighbors outside the already extracted set U. Since R is nonzero, the procedure must stop with a nonempty U, u=|U|, 2u<=p-1, and

    deg_C(w outside U) <= p-1-2u for every w outside U. (4)

Thus deg_C(w)<=p-1-u for all w outside U. Apply the same reasoning to a nonsymmetric complement padded polynomial with maximum degree q=t-1-delta and peeling set V, v=|V|. The sum u+v<= (p+q-2)/2=(t+D-3)/2<=t-2, since D<=t-1. Hence a vertex w outside U union V exists. The complementary analogue of (4) gives

    deg_C(w) >= delta+1+v.

Together with the upper bound, D>=2+u+v>=4. More precisely among the vertices outside U union V, every other vertex is either a neighbor in C or in its complement. The two outside-degree bounds sum to at most (p-1-2u)+(q-1-2v)=t+D-3-2(u+v), whereas they count at least t-1-|U union V| such vertices. Rearrangement gives D>=2+u+v+|U intersect V|.

If D=4, u=v=1. The singletons are different, being the initial maximum- and minimum-degree vertices a,b of C. Every other w has degree exactly p-2, and must be adjacent to a to satisfy (4), and nonadjacent to b to satisfy its complement. Thus deg(a)=t-2+epsilon and deg(b)=epsilon, where epsilon is their mutual adjacency bit. D=t-2, so t=6. This proves Theorem B. More generally, if equality D=2+u+v then the peeling sets are disjoint, all outside vertices adjacent to all of U and nonadjacent to all of V (equality in (4) and its total-degree bound). Hence p>=t-u-v and delta<=u+v-1, so t<=3D-5. This extra size bound can help higher-spread analysis.

The complement of any local moment graph again has the condition with distinct grades -1-lambda_h, since its h-th moment is the total h-th power sum minus x^h minus the original neighbor moment.

## 4. Quartic symmetry

Let C be connected with maximum degree p=4, t>=5. By the predecessor it has at most one unordered twin pair (quadratic and cubic moment differences determine the pair sum and product), and any twin pair with adjacency bit epsilon forces lambda_1=-epsilon.

Choose a degree-four vertex z, also denoting its coordinate by z. If P is nonsymmetric, extract its two factors from R. The residual is a nonzero symmetric affine polynomial R'=A(X+Y)+B (possibly constant). At any edge not incident to z it vanishes. If A=0, there are no such edges and connectedness makes C the star K_(1,4), which has multiple twin pairs, impossible. Otherwise each edge xy outside z has x+y=sigma=-B/A. Distinctness of the coordinates implies these edges form a matching. By connectedness each such edge has at least one endpoint adjacent to z, and every remaining isolated vertex of C-z is adjacent to z.

There are two types of matching edge: type A, both endpoints adjacent to z (a triangle pair); type B, exactly one adjacent to z (a length-two arm). For type A endpoints a,b, the first moments

    b+z=lambda_1 a+c,    a+z=lambda_1 b+c

force lambda_1=-1 and sigma=c-z. The endpoints are true twins, so there cannot be two type A edges. For type B endpoints u,x with u adjacent to z and x the outer leaf, first moments give

    u=lambda_1 x+c,    x+z=lambda_1 u+c,    u+x=sigma.

If there are two type B edges, their distinct outer leaves force lambda_1=-1 and sigma=c from (lambda_1+1)x=sigma-c. Substitution gives z=0, impossible. If there are one type A and one type B edge, type A gives lambda_1=-1 and sigma=c-z, but type B gives sigma=c, again z=0. Thus at most one matching edge exists. If it is type B, at least three of the four neighbors of z are direct leaves, giving multiple twin pairs. If it is type A, at least two direct leaves give a false-twin pair as well as the true-twin pair, impossible. If there is no edge, all four neighbors are direct leaves. These contradictions establish that P is symmetric.

## 5. Exclusion of quartic components; full-Q corollary

For connected C with p=4, D<=3. The regular case is excluded by the predecessor, and if t>=6 then Theorem A applies for every nonzero D: delta>=1; D=1,2 satisfy delta>=D-1 (for D=2, delta=2), and D=3 is odd with delta=1=D-2. The size condition t>=D+3 holds. For t=5, the D=1,2 cases are still excluded; for D=3, the complement on these five vertices has maximum degree 3 (because min degree of C is 1) and has a connected component containing a degree-three vertex, of size >=4. This contradicts the predecessor's connected-component theorem. Thus no connected local moment graph of maximum degree 4 exists.

Now let S be an isolated injective affine collinear support as in the predecessor. Its local moment condition transfers to B, its complement, and each component. The earlier theorem excludes max degrees <=3, while any max-degree-four vertex lies in a component of max degree four, now excluded. Hence both maximum degrees are >=5. If |S|<=6 this is impossible (at order six it requires both universal and isolated vertices), so |S|>=7. If D=0 regularity is impossible. If 1<=D<=3, Theorem B makes at least one orientation symmetric. Its p>=5 and delta=p-D>=2. Theorem A applies, and |S|>=7>=D+3. Thus D>=4.

For D=4, Theorem B again gives a symmetric orientation at |S|>=7. In that orientation, delta>=3 would imply delta>=D-1 and contradict Theorem A; therefore p=delta+4 is 5 or 6. If both orientations are symmetric then both maxima are at most 6, and their sum is |S|-1+D=|S|+3, forcing |S|<=9. For |S|>=10 the other orientation must be nonsymmetric. This proves all claims.

## 6. Status and certificate

All arguments are analytic, not finite censuses. Eight named declarations in [QuarticDeficit75.lean](../sims/QuarticDeficit75.lean), exact Git blob 67e3e6be39d0afebf44cc8473a93bd69793f0db9, were locally checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with standard-only axioms. The ordered-field declarations prove square-sum identity, positivity, and impossibility of second-order contact for a real-rooted product. Other checks give the two-arm and triangle/arm contradictions, existence of a vertex outside both peeling sets, the degree spread gate, and the borderline spread-four peeling counts. Polynomial division, factor cancellation, real-rooted factorization, and graph transfer are handwritten. Independent mathematical review and external priority remain pending. No new complete original solution count.

Remaining local frontier: both induced maxima >=5, spread >=4; for spread four, focus on a symmetric p=5 or 6 orientation with minimum degree one or two. General methods in sections 2-3 impose balanced factors and exclude large minimum degree relative to the spread.
