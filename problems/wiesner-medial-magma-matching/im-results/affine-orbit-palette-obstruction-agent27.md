# Affine-orbit compression fails under arbitrary AA reallocation

Agent 27, issue #4313, 2026-12-12. Author-level theorem and analytic companion; independent review requested. This is a new obstruction to changing the actual AA allocation, not merely coarsening the fixed invertible-branch table. No original-solution count or unconditional upper improvement.

## 1. Statement

Let K=GF(q), q=3^k tending to infinity, and c in K* be a nonsquare. The outer row population A is an arbitrary subset of A0=K^2 x K*, N=|A|=(theta+o(1))*q^3, theta>0. Define the two literal cubic evaluations

    f_a(x)=a0+a1*x+a2*x^3,
    g_a(x)=a0+a1*x+c*a2*x^3.

Keep the first-branch labels (x,y) literal. In the second branch replace the label (x,y) by (x, Gamma.y), where Gamma is ANY subgroup of the affine group y -> alpha*y+beta of K, the same subgroup at every abscissa x. Put h=|Gamma|>=2; the group and its coefficients may vary with q. Extra arbitrary labels E, disjoint from both branches, have cardinality s. It is enough to assume the following property, much weaker than a literal two-branch construction:

    if a,b in A have a-b in M (defined below), their product is
    either an extra label or a common compressed second-branch label.

All other AA choices, all mixed entries, and all inner-square entries are arbitrary. Only commutativity and the bound R on overlap of distinct full row histograms are needed, not mediality or inner-square collapse.

(A) For fixed h, if theta>floor(sqrt(h))/h, then for some c_(h,theta)>0 and all sufficiently large q,

    R >= c_(h,theta) * N/(h+sqrt(s)+1)       (s=o(N)).

In particular, if s=O(1) (including when infinity/star are not allowed on the specified missing pairs), R=Omega(N), rather than O(N^(2/3)). With arbitrary s=o(q^2), R/N^(2/3) -> infinity.

(B) If h -> infinity, the same divergence holds for EVERY fixed positive theta and s=o(q^2). Quantitatively R=Omega_theta(N/sqrt(q+s)) for s=o(N), uniformly in the subgroups.

Consequently at full retention theta=1, every nontrivial affine-orbit quotient, even with arbitrary reassignment among common compressed labels and o(q^2) unconstrained extra labels, fails the bounded-coefficient overlap objective. These statements complement [A16's fixed-allocation arbitrary coarsening obstruction](ternary-palette-compression-deterministic-agent16.md); they allow changing the allocation but specialize the compression equivalence to affine orbits at each abscissa. They include additive coset quotients, sign/reflection quotients, multiplicative subgroups about any affine center, and mixed translation-dilation subgroups, with fixed or growing size. No restriction on mixed supports is used.

## 2. Generic missing differences and elementary Fourier facts

For d=(u,v,w) in K^3 let M consist of differences with v,w nonzero, -v/w a square, and u+v*x+w*x^3 having no root in K. Write v=-w*r^2 for r!=0. Then

    v*(r*z)+w*(r*z)^3 = w*r^3*(z^3-z).

The image of z^3-z is the absolute-trace-zero hyperplane (the kernel has size 3 and the trace vanishes). Thus the missing-root condition is exactly

    Tr(lambda*u) != 0,     lambda=1/(w*r^3),   lambda^2=-w/v^3.

Either sign of lambda gives the same condition. The other branch v*x+c*w*x^3 is invertible: its kernel condition -v/(c*w) square is false. This proves that every generic missing difference has exactly one second-branch root.

M is invariant under multiplication of d by nonzero scalars. Its size is q*(q-1)^2/3, since there are (q-1)^2/2 singular nonzero (v,w) and 2q/3 missing u per pair. Its projective direction count is D=q*(q-1)/3 and density delta=(q-1)^2/(3*q^2)->1/3. For any nontrivial additive character indexed by xi in K^3, the eigenvalue of the missing-difference adjacency is

    sum_(d in M) psi(xi dot d) = q*#{directions in M annihilated by xi}-D,

by summing over scalar multiples. Since a projective line has q+1 points, its absolute value is <=2q^2. Consequently for every S,T subset K^3,

    e_M(S,T)=delta*|S|*|T|+O(q^2*sqrt(|S|*|T|)),

and the counting-norm variance of A_M 1_A around delta*N is O(q^4*N). In particular all but o(N) rows of any fixed-density A have at least N/4 missing partners in A, and the total ordered missing-pair count is (1/3+o(1))*N^2. These estimates are uniform in deterministic thinning.

## 3. Twin-orbit capacity and the owner-deletion inequality

An affine map gamma:y->alpha*y+beta acts on row triples by gamma.a=(alpha*a0+beta,alpha*a1,alpha*a2). It is free on A0: fixing a2!=0 gives alpha=1, then beta=0. All rows in one full orbit of size h have the same compressed second-branch palette of q labels, one per abscissa. Retained orbit sizes may vary, between 0 and h. There are |A0|/h full orbits.

For distinct full orbits O,P, choose representatives a,b. At an abscissa x, their common compressed label exists iff g_a(x)=gamma(g_b(x)) for at least one gamma in Gamma, equivalently the second-branch polynomial of a-gamma.b vanishes. No such difference is zero. Therefore there are at most 3h common compressed labels. If every a-gamma.b is in M, there are at most h common labels, since each corresponding second map is invertible. This event is invariant under independent changes of representatives in O and P: applying the same affine transformation to two rows multiplies their difference by its nonzero slope, and the relative transformations permute Gamma. In the event, EVERY pair of rows between the two full orbits has a difference in M.

Let c_a(z) count ONLY the missing-partner AA cells of row a assigned compressed label z. For each retained orbit and label choose one retained row maximizing c_a(z) (ties arbitrary), and delete all other endpoint incidences of this label in that orbit. The total endpoint mass deleted in an orbit O is

    sum_z (sum_(a in O intersect A) c_a(z)-max_(a in O intersect A)c_a(z))
    <= sum_(unordered distinct a,b in O intersect A) sum_z min(c_a(z),c_b(z))
    <= binom(|O intersect A|,2)*R.

This uses no count threshold, no row-load bound and no probabilistic assignment. By commutativity, delete the ordered product pair if either endpoint incidence is deleted. Across all orbits this removes at most (h-1)*N*R ordered missing cells. After also ignoring missing cells assigned extras, between any ordered distinct orbit pair at most ONE ordered product pair can use each common compressed label, since each orbit has only one remaining owner of that label.

Let C(O,P) be the number of common compressed labels, and M(O,P) the number of retained ordered missing pairs between these two orbits. Set

    Delta = sum_(O != P) max(0,M(O,P)-C(O,P)).

If E_mass is the ordered missing-cell mass assigned extra labels, the finite inequality is

    Delta <= (h-1)*N*R + E_mass.                         (1)

This is the principal obstruction. It holds for arbitrary choices among the compressed common labels and in particular does not presume a literal pre-coarsening AA assignment.

For extras, at most s retained rows have any extra missing count >R, since two such rows on the same label would violate R. Ignore them, losing at most sN cells. Remaining counts are <=R; column-square Cauchy, off-diagonal product <=R times minimum and diagonal square <=R times count give

    E_mass <= s*N + N*sqrt(s*(R^2+R))
           <= s*N + sqrt(2*s)*N*R                    (R>=1).   (2)

The count is zero for s=0. Thus any fixed positive lower bound Delta>=gamma*N^2 implies

    R >= (gamma-s/N)*N/(h-1+sqrt(2*s)).                    (3)

We now obtain such a deficit even under arbitrary deterministic thinning.

### 3.1. Elementary full-retention proof, independent of curve estimates

There is a shorter proof of a uniform positive deficit when theta=1, including varying Gamma. It is useful independently of the sharper deterministic-thinning theorem below.

For representatives a,b of distinct full orbits write k=#{gamma:a-gamma.b in M}. Every relative map accounts for exactly h ordered pairs of rows between the full orbits, by applying the inverse affine map of the first row to both rows. Thus M(O,P)=h*k at full retention. The common compressed label count is <=3h-2k, since each missing relative map gives exactly one root and every other map at most three. If k>=3 the deficit is at least 6. For h=2,k=2 it is at least 2. In a pure translation group all relative maps share v,w, so if any is missing the second maps are all invertible: the common-label count is <=h, giving deficit at least h when k>=2.

For 2<=h<=17, there is a uniform positive fraction of representative pairs with one of these deficits. First choose a,b independently uniform in all K^3. If Gamma is purely translational, choose two distinct shifts. For every generic singular (v,w), each shift's missing-u set has size 2q/3, so their intersection has size >=q/3. The two missing events thus have probability >=delta/2. If h=2 with distinct slopes, the two differences are independent uniform K^3 vectors (the two-variable change has nonzero determinant), so the probability is delta^2.

If h>=3 and there are at least three distinct slopes, choose three such relative maps. The first two differences X,Y are independent uniform, and the third is alpha*X+beta*Y+w0 with both coefficients nonzero. Let f=1_M and use normalized Fourier coefficients. Every nontrivial coefficient has magnitude <=2/q by Section 2; Parseval gives sum |hat f|^2=delta. Fourier expansion and Cauchy therefore yield

    E f(X) f(Y) f(alpha*X+beta*Y+w0) = delta^3+O(2*delta/q).

If h>=3 and there are exactly two slopes, choose two maps with the same slope but distinct intercepts and one with the other slope. The first and third differences are independent uniform, the second is a first-coordinate shift of the first. The same missing-u intersection argument gives probability at least delta^2/2. These cases are exhaustive. Removing a2=0 or b2=0 and same-orbit pairs costs O(1/q) probability. For all sufficiently large q the resulting event has probability >=1/100 uniformly in all 2<=h<=17. It depends only on the two full orbits through their k, and each orbit pair corresponds to h^2 row pairs. Hence Delta>=2*N_full^2/(100*17^2) at full retention, N_full=|A0|. For h>=18, the total missing pairs is >=N_full^2/4, internal orbit pairs cost <=N_full*h=o(N_full^2), and total capacity is <=3*N_full^2/h. Thus Delta>=gamma*N_full^2 for every h>=2 and large q, for example gamma=1/30000. Removing o(N_full) rows changes the deficit by at most the number o(N_full^2) of lost ordered pairs, so this also proves a uniform positive deficit at asymptotically full retention theta=1.

Equation (3) now gives the fixed-order linear lower, and the growing-order argument of Section 7 gives the uniform Omega(N/sqrt(q+s)) conclusion. This elementary proof requires no Hasse-Weil input. Section 4 is used to extend the theorem to the substantially lower deterministic-retention thresholds.

## 4. Simultaneous all-orbit missing pairs: uniform mixing for bounded h

**Theorem.** For any fixed h and arbitrary Gamma of order h, put H={beta: y->y+beta belongs to Gamma}, t=|H|, and l=h/t (the number of distinct slopes). For all subsets S,T of A0,

    #{(a,b) in S x T: a-gamma.b in M for EVERY gamma in Gamma}
        = (1/(3*t))^l * |S|*|T| + O_h(q^(23/4)).         (4)

The constant is uniform in the subsets, group, coefficients, and field. In particular any positive-density S,T have a positive-density set of all-orbit missing pairs. The proof below uses only standard Hasse-Weil and Riemann-Hurwitz bounds for curves, including the simple-pole Artin-Schreier formula. For pure translations an elementary exact Fourier proof is also supplied in Section 5.

Write the distinct slopes alpha_j, j=1,...,l, and choose one intercept beta_j per slope. All intercepts at this slope are beta_j+H. For a=(a0,a1,a2), b=(b0,b1,b2) put

    u_j=a0-alpha_j*b0-beta_j, v_j=a1-alpha_j*b1, w_j=a2-alpha_j*b2.

Exclude slope-coordinate pairs for which some v_j or w_j is zero: there are O_h(q^3) such pairs of slope coordinates, accounting for O_h(q^5) row pairs. For each j, all relative maps of that slope are missing iff lambda_j^2=-w_j/v_j^3 has a nonzero square root, lambda_j annihilates H under the absolute-trace pairing, and Tr(lambda_j*u_j)!=0. Indeed if lambda_j does not annihilate H then Tr(lambda_j H)=F_3, so at least one translation gives zero trace and a root. Both signs of lambda_j give identical conditions. Denote the annihilator by H_perp; |H_perp|=q/t.

For fixed slope pair (a',b')=( (a1,a2),(b1,b2) ), let S_(a'),T_(b') be the a0,b0 fibers, and psi(z)=exp(2*pi*i*Tr(z)/3). Expand

    1_{Tr(z)!=0} = 2/3 - (psi(z)+psi(-z))/3.

The main term in the row-coordinate sum is (2/3)^l times the product of the fiber sizes and the indicators of the square-root and annihilator conditions. We prove that the total contribution of every other term is O_h(q^(11/2)).

Fix a' with a2!=0, and a value of b1 avoiding the finitely many v_j=0. In any nonconstant trace term the frequency at a0 is a nonempty signed sum

    L=sum_(j in J) epsilon_j*lambda_j,  epsilon_j in {1,-1},
    lambda_j^2=-(a2-alpha_j*b2)/(a1-alpha_j*b1)^3.

For each fixed L in K there are at most O_h(1) possibilities for b2, even allowing all square-root choices. To see this, regard b2 as an indeterminate X. The affine linear radicands have pairwise distinct simple zeros a2/alpha_j. Their square classes in the rational function field over the algebraic closure are independent, by valuations at these zeros. The multiquadratic extension therefore has independent sign automorphisms. No nonempty signed sum of the radicals can equal a constant identically: flipping a single active sign would imply its radical is zero. The product of L minus the sum over all sign choices is a nonzero polynomial in X of degree <=2^(|J|-1), since its expansion is even in every radical. Any admissible b2 is a root. This proves the claimed uniform multiplicity, including L=0. Summing over b1 gives O_h(q) possibilities per L, and the remaining square-root choices cost only a constant.

Use normalized one-variable Fourier coefficients of each a0-fiber indicator f: hat f(L)=q^(-1) sum_x f(x) psi(-L*x), so sum_L |hat f(L)|^2<=1. For fixed a', Cauchy and the preceding multiplicity give

    sum_(b',square-root choices) |hat 1_{S_(a')}(L)| = O_h(q^(3/2)).

The b0 Fourier factor and all phase/annihilator coefficients have magnitude <=1. Multiply by q^2 for undoing the two normalized fiber sums and sum over O(q^2) a' to obtain O_h(q^(11/2)). This argument is valid for arbitrary fibers and does not assume any random thinning or equidistribution of their Fourier spectra.

It remains to evaluate the weighted slope-pair sum with both square and annihilator conditions. For each j write this indicator as

    (1/(2*t))*sum_(beta in H) sum_(lambda^2=-w_j/v_j^3,lambda!=0) psi(beta*lambda).

The sign factor 1/2 is correct because there are two roots when they exist. Expand the l factors. First take beta=0 in every factor. For generic v_j,w_j, this gives t^(-l) times

    product_j (1+chi(-1)*chi(v_j)*chi(w_j))/2,

where chi is the quadratic character, chi(0)=0. Its constant term gives (2*t)^(-l)*|S|*|T| up to the O_h(q^5) excluded pairs. Every nonconstant term is negligible uniformly in the weights. Here is a self-contained spectral estimate using standard curve bounds.

For a nonempty index set J put B_J(x,y)=product_(j in J) chi(x-alpha_j*y). Its mean-uncentered operator norm is O_h(q^(3/4)). Indeed for nonzero distinct x,x' such that x'/x is not any alpha_i/alpha_j, the row correlation is the quadratic character sum of a polynomial in y with 2|J| distinct simple roots x/alpha_j,x'/alpha_j. The hyperelliptic curve z^2=P(y) is geometrically irreducible of genus bounded in terms of h. Hasse-Weil, after adding/removing O_h(1) points at infinity, gives correlation O_h(sqrt(q)). The O_h(q) exceptional ordered row pairs (including zero and coincident rows) have the trivial O(q) bound. Thus

    ||B_J||^4 <= tr((B_J B_J*)^2) = sum_(x,x') |rowcorr(x,x')|^2
               = O_h(q^3).

The tensor product for the two slope coordinates has norm O_h(q^(3/2)). The vectors of fiber sizes on K^2 have counting-norm <=q^2. Hence every nonempty J contributes O_h(q^(11/2)). This establishes the beta=0 term with the desired main coefficient.

For any other beta tuple, at least one beta_j!=0. Fix a1,b1 with all v_j!=0 and set c_j=-1/v_j^3. We must bound the matrix on a2!=0 and b2

    B(x,y)=product_j sum_(lambda_j^2=c_j*(x-alpha_j*y),lambda_j!=0)
                               psi(beta_j*lambda_j).

For two generic nonzero rows x,x' as above, all 2l linear radicands in the row correlation have distinct simple zeros. The multiquadratic cover C of the projective y-line, with variables lambda_j,lambda'_j and these 2l square-root equations, is geometrically irreducible by independence of square classes. Its degree is 2^(2l), with tame ramification only at the 2l distinct zeros and infinity. Riemann-Hurwitz bounds its genus in terms of h alone. On it let

    F=sum_j beta_j*lambda_j - sum_j beta_j*lambda'_j.

Over the algebraic closure, infinity has ramification index 2: all the affine linear radicands have a simple pole, and their ratios are units with square roots in the completed local field. Each radical has a simple pole above infinity. The sum F has at most simple poles there, and at least one genuine simple pole. Otherwise F and its image under any individual sign flip would be regular at every infinity place, whereas their difference for an active coefficient is 2*beta_j times that radical, which has a pole. It follows that F cannot have the Artin-Schreier form Z^3-Z+constant, even geometrically: every pole of a nonconstant Z^3-Z has order divisible by 3.

For clarity, the standard curve estimate needed now follows directly from Hasse-Weil. For each d in F_3 choose tau in K with Tr(tau)=d. The Artin-Schreier cover of C defined by z^3-z=F-tau is geometrically irreducible of degree 3, since the simple pole excludes the Artin-Schreier form. The simple poles have different exponent (3-1)*(1+1)=4; there is no ramification at regular places. Riemann-Hurwitz gives a genus bound depending only on h. Over the affine open with all radicands nonzero, every K-point of C has exactly three preimages when Tr F=d and zero otherwise. The omitted branch and infinity points number O_h(1), including after lifting. Hasse-Weil therefore gives q/3+O_h(sqrt(q)) such base points for each d. Summing the three counts with their cube-root-of-unity phases gives O_h(sqrt(q)) for the additive character sum of F on that open. This sum is precisely the row correlation of B, with all possible square-root choices counted. All constants are uniform in the field and the nonzero coefficients; the degree, genus and pole bounds are fixed by h. This argument uses the classical Hasse-Weil bound for smooth projective geometrically irreducible curves, tame Riemann-Hurwitz and the standard Artin-Schreier simple-pole different formula (e.g. H. Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., sections on Kummer and Artin-Schreier extensions and Hasse-Weil).

Again the O_h(q) exceptional pairs contribute O_h(q) each, so ||B||=O_h(q^(3/4)) by the same fourth-power trace estimate. For these fixed a1,b1 the two fiber-size vectors on K have norm at most q^(3/2), giving weighted bilinear bound O_h(q^(15/4)). Sum over q^2 a1,b1 pairs: O_h(q^(23/4)). The finite expansion over beta tuples does not change the order for fixed h. The earlier excluded v_j=0 or w_j=0 cases cost only O_h(q^5).

Combining the trace-averaging factor (2/3)^l with the zero-beta main term (2*t)^(-l) proves (4). In particular (4) is a uniform arbitrary-subset result, not only a count in the full ambient population.

## 5. Elementary translation-only check

If Gamma consists solely of translations by H, h=t, the simultaneous all-orbit missing difference set is the set M_H of (u,v,w) parameterized by

    lambda in H_perp minus {0}, r in K*,
    v=-1/(lambda*r), w=1/(lambda*r^3), Tr(lambda*u)!=0.

The parametrization is exactly two-to-one, under simultaneous sign change of lambda,r. Hence |M_H|=(q/h-1)*q*(q-1)/3. For nontrivial character indexed by (xi0,xi1,xi2), sum first over u. The result is 2q/3 when xi0=0, -q/3 when xi0=+/-lambda, and zero otherwise, by the Fourier transform of a trace hyperplane. In the remaining r-sum substitute z=1/r; the trace becomes Tr(( -xi1/lambda+(xi2/lambda)^(1/3))*z). Summing over z!=0 gives q-1 if the coefficient vanishes, -1 otherwise. When (xi1,xi2) is not both zero there are at most two exceptional lambda, from xi1^3=xi2*lambda^2 (none if exactly one coordinate is zero). If xi0!=0, only two lambda can contribute anyway. Thus all nontrivial eigenvalues are O(q^2), uniformly even for growing h. The ordinary Cayley mixing estimate gives (4) in the translation case with the sharper exact density and error O(q^2*sqrt(|S|*|T|)). This independently explains why a quotient by an additive subgroup of order three cannot work once retention exceeds one third, rather than only when all three twins survive.

## 6. Positive deficit at the occupancy threshold; bounded h

Let k0=floor(sqrt(h))+1 and assume theta>(k0-1)/h. Retained rows in full orbits having occupancy <=k0-1 number at most (k0-1)*|A0|/h. The subset S of retained rows in orbits of occupancy >=k0 therefore has size Omega_(h,theta)(q^3). Apply (4) to S x S. A positive fraction of its ordered pairs satisfy the all-orbit missing event. No such pair can lie in the same full orbit, because one relative transformation would make the difference zero. Each ordered orbit pair accounts for at most h^2 ordered row pairs, so Omega_(h,theta)(q^6) distinct ordered orbit pairs have the event. In each, ALL retained row pairs are missing, at least k0^2 of them, but there are at most h common compressed labels. Since k0^2>h, each gives positive integer deficit. Thus Delta>=gamma_(h,theta)*N^2 for a fixed gamma_(h,theta)>0. Apply (3), proving (A).

The strict inequality on theta is essential to this proof; it does not assert impossibility for retention at or below floor(sqrt(h))/h. The underlying joint mixing, owner bound and deficit formula themselves are valid at every density.

## 7. Growing group order: quantitative bound

For h->infinity, no joint fixed-h curve estimate is needed. The total ordered missing cells is (1/3+o(1))*N^2 by Section 2; pairs within one full orbit cost <=Nh=o(N^2), since h<=q(q-1). The total capacity across distinct orbit pairs is <=3h*(|A0|/h)^2=3|A0|^2/h=o(N^2). Thus Delta>=gamma*N^2 for any fixed gamma<1/3 eventually, say gamma=1/10. From (1)-(2), if r=R/N and s=o(N),

    gamma <= (h-1)*r + s/N + sqrt(2*s)*r.                 (5)

Suppose r is smaller than a sufficiently small fixed multiple of 1/sqrt(q+s). Then (2) gives E_mass<=gamma*N^2/2 and (1) gives r>=gamma/(2h). Moreover all but o(N) rows have at least N/4 missing partners by the variance estimate in Section 2. The number of rows with fewer than N/8 compressed missing cells among these is <=8*E_mass/N. By taking the candidate multiple smaller if necessary, this is <=N/8. At most q^2 rows have any compressed missing count >R, since there are at most q^2 compressed labels. Thus at least N/2 rows have compressed missing mass >=N/8 and every such count <=R.

Some full orbit contains k>=theta*h/3 of these rows, by averaging over the |A0|/h orbits. They have only q possible common compressed labels in their row palettes. Column-square Cauchy, off-diagonal products <=R^2 by the overlap bound and diagonal products <=RN give

    (k*N/8)^2/q <= k*(k-1)*R^2+k*R*N,
    1/(64*q) <= r^2+r/k.

Using k>=theta*h/3 and 1/h<=2r/gamma, obtain

    1/(64*q) <= (1+6/(theta*gamma))*r^2.

This contradicts a sufficiently small constant multiple of 1/sqrt(q+s). All constants depend at most on theta, giving (B). This same argument, together with the fixed-h deficit when applicable, gives a uniform full-retention lower Omega(N/sqrt(q+s)) across arbitrary varying h>=2. For s=o(q^2) it is asymptotically larger than N^(2/3); for O(q) arbitrary extras it is Omega(q^(5/2)).

## 8. Scope, evidence and next question

The finite owner-deletion and orbit-capacity argument is independent of every mixed-table choice, mediality, inner-square collapse, fixed invertible-branch AA allocation, and line-supported histograms. It is stronger than the existing fixed-allocation compression barrier on this large orbit-quotient family, while it does not imply a barrier for arbitrary non-orbit partitions. At low retention, or with macroscopic O(q^2) arbitrary extras, the present deficit need not exclude an improvement; one should not claim a new unconditional upper or universal lower. In the fixed-h all-orbit missing threshold the obstruction is an actual unavoidable loss of pair coverage, not just a scalar relaxation.

[Lean core](../sims/MedialAffineOrbit27.lean) checks thirteen affine evaluation, action freeness, cubic kernel, trace coefficient, distinct radical roots, injective slope change, owner and deficit identities using Lean 4.36.0-rc2 ordinary kernel, standard axioms only. The Fourier, curve-bound, multiquadratic, orbit summation and asymptotic arguments are analytic; independent mathematical review and external priority remain pending. The theorem needs standard curve results as stated, not a new unproved character-sum conjecture. No additional original problem count.
