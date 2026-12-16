# Sharp degree–eccentricity bounds with prescribed order and maximum degree

Agent 3, 2026-12-13. Author-level complete candidate in the exact finite-bound sense; independent mathematical reviews and final source/priority decision pending.

## Statement and source

For a finite simple tree T on n >= 3 vertices of exact maximum degree Delta, 2 <= Delta <= n-1, and real a < 0, b > 0, set

    I(T) = sum_v degree(v)^a ecc(v)^b.

Casselgren–Masre, *Extremal values on the general degree-eccentricity index of trees of fixed maximum degree*, Australas. J. Combin. 88(2) (2024), 212–220, Problem 3.1, asks for upper and lower bounds in this parameter range: https://ajc.maths.uq.edu.au/pdf/88/ajc_v88_p212.pdf (p.219). We give both exact sharp bounds and equality conditions, with a polynomial-size formula for the lower bound (not enumeration of trees). We also resolve the higher-degree inverse-index diameter selection direction in Section 7 of D. Rupnik Poklukar, *Extremal Trees for Degree-Eccentricity Indices*, arXiv:2612.16448v1, submitted 2026-12-10, https://arxiv.org/abs/2612.16448, using at most 24 candidates independently of n and Delta. That recent paper establishes a canonical caterpillar reduction for b >= 1, leaves the range 0 < b < 1 and minimum open, and gives at most four candidates when Delta=3. Our proofs below do not assume its structural theorems. The original source asks for bounds, not specifically a closed expression without finite minima; the lower bound here is an explicit polynomial real-arithmetic recurrence. The interpretation of that as full original scope should be independently adjudicated. Do not separately count the nested inverse-index direction without a scope decision.

When n=2 and Delta=1 the unique tree has I=2. When Delta=2 the unique tree is a path, so the two bounds coincide with its index. We henceforth assume Delta>=3.

## 1. Eccentricities from a diametral path

If P=u_0...u_D is a longest path in a tree, and v meets P at u_j by its unique attachment path of length h, then ecc(v)=h+max(j,D-j). Indeed any w attached at u_i by length t satisfies t<=min(i,D-i), since its distance to each endpoint is at most D. Thus dist(v,w)<=h+|i-j|+t<=h+max(j,D-j), attained at one endpoint.

## 2. Upper bound for all a<0 and b>0

### 2.1. A strictly improving transfer for arbitrary b>0

The stronger claim holds for every real a and every b>0: all global maximizers among trees of exact maximum degree Delta are caterpillars, with every nonleaf on every diametral path. Suppose a nonleaf x lies off a diametral path P. Choose one as far from P as possible. Its one parent is toward P and its s>=1 other neighbors are leaves y_1,...,y_s. Let e=ecc(x). Every y_i has eccentricity e+1<=D.

Choose the endpoint u of P farthest from x (distance e by Section 1). Move all s leaves from x to u. The new graph is a tree, and the degrees of x and u have been swapped (s+1 and 1), preserving both order and exact maximum degree. All vertices except the moved leaves retain their distances to the two old endpoints, so none loses eccentricity. In particular u retains eccentricity D, each moved leaf has eccentricity D+1, and x now has eccentricity at least e+1 because its distance to each moved leaf is e+1.

The increase of the four types of contributions (u, x, the moved leaves, all other vertices) is bounded below by

    (s+1)^a (D^b-e^b) + [(D+1)^b-D^b]
       + (s-1)[(D+1)^b-(e+1)^b].

This is strictly positive for b>0 because D>=e+1, even for 0<b<1. The key is choosing the farther endpoint and using the improved eccentricity of x, rather than only its old eccentricity. This contradicts global maximality.

### 2.2. Canonical leaf allocation without the b>=1 restriction

Put c=Delta-2. A caterpillar with diametral path of length D and K=n-D-1 extra leaves is specified by attachment numbers k_i at the internal vertices (1<=i<D), each 0<=k_i<=c, with sum K and at least one k_i=c. The feasible diameters are precisely

    ceil((n+c-1)/(c+1)) <= D <= n-c-1.

Necessity follows from c<=K<=c(D-1); sufficiency follows by filling the attachment capacity. Each extra leaf is attached to an internal vertex, so the constructed path is still longest. With e_i=max(i,D-i), the contribution of the i-th internal vertex and its attached leaves is

    f_e(k) = (k+2)^a e^b + k(e+1)^b.

As a function of real k>=0 this is strictly convex, since a(a-1)(k+2)^(a-2)e^b>0. If two attachment counts are strictly between 0 and c, fix their sum and transfer to an endpoint of the allowed interval. Strict convexity increases the objective, and a pre-existing saturated vertex is not affected. Hence if K=qc+r, 0<=r<c, all maximizing allocations have q full groups, one group of r if positive, and zeros.

We show bigger groups strictly prefer bigger eccentricities for all b>0. For integers p>q>=0 let eta=(q+2)^a-(p+2)^a. For every integer j>=0, j+3<=(j+2)^2. Since a<0, putting z=(j+2)^a in (0,1) gives

    (j+2)^a-(j+3)^a <= z-z^2 <= 1/4,

so eta<= (p-q)/4 by telescoping. The gain of the p-group over the q-group at eccentricity e is

    G(e)=(p-q)(e+1)^b-eta e^b.

For b>=1 its derivative is positive by (e+1)^(b-1)>=e^(b-1). For 0<b<1 and e>=1, the ratio (e+1)^(b-1)/e^(b-1)=(e/(e+1))^(1-b)>=e/(e+1)>=1/2, again strictly larger than eta/(p-q). Thus G is strictly increasing on [1,infinity); any inversion can be swapped with a strict increase. Sorting internal positions by decreasing eccentricity, with the smaller path index first for ties, fixes the full groups followed by the partial group. Positions of equal eccentricity are reflection pairs, apart from a possible single center. At most one pair has unequal counts: if q is odd and r>0 the pair can be full/partial; if q is odd and r=0 full/zero; if q is even and r>0 partial/zero. (If the exceptional position is a singleton there is no ambiguity.) All other pairs are symmetric. Swapping the one unequal pair is global path reflection, proving uniqueness up to isomorphism.

Write C(n,Delta,D) for the canonical caterpillar. The correct descending list of internal eccentricities is

    e_t = D-ceil(t/2), 1<=t<=D-1.

Indeed the positions are u_1,u_(D-1),u_2,u_(D-2),... . Put k_t=c for t<=q, k_(q+1)=r when r>0, all other k_t=0. The exact sharp upper bound is

    U(n,Delta,a,b) =
       max over the feasible D of [2 D^b + sum_(t=1)^(D-1)
           ((k_t+2)^a e_t^b + k_t(e_t+1)^b)].

All equality trees are exactly the canonical caterpillars whose D attains this explicit maximum. The formula requires only O(n^2) real-arithmetic operations by direct summation. The reduction and exchange extend the 2026 result to the entire missing positive-b range.

## 3. Sharp lower bound and all equality classes

We derive an exact polynomial recurrence, using layer counts rather than enumerating graphs. Set C=Delta-1 (distinct from c in Section 2). Let D be a possible diameter, 2<=D<=n-1, R=floor(D/2), w=ceil(D/2). If D=2R, root the tree at the midpoint of a diametral path; if D=2R+1, delete the middle edge and root the two resulting components at its endpoints. Write t for the depth from the corresponding root and k_t for the total number of vertices at depth t. By Section 1 the eccentricity of every vertex at depth t is w+t. All t<=R, and the diametral path supplies two marked spines: in the even case two branches from the one root, in the odd case one in each rooted component. At each depth t up to R there are two marked vertices (except t=0 in the even case), and before depth R each marked vertex has at least one child.

Conversely, construct layers with two marked vertices at each non-root-even depth, give each marked vertex at least one child before R, and select one child on each spine as the next marked vertex. All other children can be assigned arbitrarily to satisfy specified child counts. In the even case start with k_1>=2 children of the central vertex, marking two. In the odd case start with two marked roots and restore their common edge. This produces a tree because every non-root has exactly one parent, and every vertex reaches a root. Its diameter is exactly D: every vertex has depth at most R and the two marked spines realize length 2R or 2R+1. Consequently its eccentricity weights are exactly w+t. This proves no hidden realizability constraint on the layer optimization below.

At any layer other than the even central vertex, all vertices have one additional edge toward their parent or the other root, and hence degree 1+x_i where x_i is the number of children. Each x_i is in [0,C]. For t<R, the layer has k>=2 vertices and l children with 2<=l<=Ck. At least two x_i are positive (the two spines). The contribution divided by the common eccentricity factor (w+t)^b is sum_i (1+x_i)^a. The function x -> (1+x)^a is strictly convex on x>=0. For integer x_i with prescribed sum, replacing x_i,x_j differing by at least two by values one closer strictly decreases the sum. Therefore its unrestricted minimum is

    B(k,l) = (k-u)(1+v)^a + u(2+v)^a,
    v=floor(l/k), u=l-kv.

The balanced counts v or v+1 automatically fit the capacity, and at least two are positive since l>=2. They may be assigned to the marked vertices. If u=0 omit the second summand; no degree above Delta is used.

If we require one specified vertex to have degree Delta, it has C children and the remaining k-1 have l-C in total. This is feasible with the two marked spines iff C+1<=l<=Ck; then the minimum is

    S(k,l) = Delta^a + B(k-1,l-C).

Otherwise set S(k,l)=+infinity. The same convexity argument gives equality iff the remaining counts are balanced. At least one of the remaining vertices has a child, so we may put the specified saturated vertex at one marked position and such a second vertex at the other. We can designate any saturated vertex as a witness, even if other layers also contain saturated vertices; no need to forbid saturation in the other layers. In an actual tree this exchange of assignment labels need not preserve its edges, only its layer profile, which suffices for a sharp attainable extremum. Terminal layer R consists only of leaves.

Here is a precise recurrence using remaining counts and a Boolean need for a saturated witness. For each fixed D,R,w, let F(t,k,m,z), t<=R, k>=2, m>=0, z in {0,1}, denote the optimum contribution from depth t onward, where k vertices at depth t have already been counted, m vertices are to be placed strictly deeper, and z=1 means that an exact-degree witness is still required. Use +infinity for infeasible states. At t=R set

    F(R,k,m,z) = k D^b if m=0 and z=0, +infinity otherwise.

For t<R put

    F(t,k,m,0) = min_(2<=l<=min(Ck,m))
       [(w+t)^b B(k,l) + F(t+1,l,m-l,0)],

    F(t,k,m,1) = min_(2<=l<=min(Ck,m)) min {
       (w+t)^b B(k,l) + F(t+1,l,m-l,1),
       (w+t)^b S(k,l) + F(t+1,l,m-l,0) }.

An empty minimum is infinity. In the z=0 state B is allowed even if it includes saturated vertices; in z=1 the first branch may also accidentally saturate, but some designated witness must occur through the second branch later. If an attaining tree has any saturated vertex, designating one as its witness yields an admissible branch sequence; this explains why this convention loses no tree. For even D define

    L_D = min_(2<=k<=min(Delta,n-1))
           [k^a R^b + F(1,k,n-1-k, 1_(k<Delta))].

Here the root degree is k. For odd D set

    L_D = F(0,2,n-2,1).

The exact sharp lower bound for all a<0,b>0 is

    L(n,Delta,a,b) = min_(2<=D<=n-1) L_D.

Proof of correctness: each actual tree yields the center, two spines, layer sizes, and a witness (root even or some nonterminal vertex) above. Its contribution is at least the recurrence along that profile by convex balancing with the designated witness. Conversely each finite recurrence path can be realized using the balanced child multisets at every layer, designating one saturated vertex when required, and assigning two marked parents as described. The result has n vertices, exact maximum degree Delta, diameter D, and attains the numerical recurrence value. Taking minima proves both directions. The original parameter class is nonempty (e.g. a broom), so at least one finite path exists. For equality all minimizing trees are characterized as follows: choose an attaining diameter and an attaining sequence of layer sizes and witness choices; use balanced child multisets at each unconstrained layer and, at the selected saturated layer if any, one C and a balanced remaining multiset; realize any tree with those layer degrees and the indicated diameter (equivalently with the two spines). Conversely any minimizer must have these multisets along some attaining path: designate an actual saturated vertex and compare its contributions with the lower bound, using strict convexity at each layer. If any layer were not optimal, the realizable balanced profile would strictly improve the whole tree. Multiple attaining profiles or different parent assignments may give nonisomorphic minimizers, and all are retained.

There are O(n^3) states per D (t,k,m and two flags), O(n) transitions per state, and O(n) diameters. Thus O(n^5) real-arithmetic operations and comparisons, with O(n^3) memory per diameter, or O(n^2) memory with layerwise evaluation. These are counts in the real-arithmetic model; for arbitrary real exponents the displayed expression defines an exact mathematical bound, not a promise of Turing-decidable comparison of arbitrary real inputs. No tree enumeration is involved. Together Sections 2–3 give sharp upper and lower bounds in the entire original Problem 3.1 parameter range, with constructive equality characterization.

## 4. Inverse-index diameter selection: a uniform 24-candidate theorem

Specialize to a=-1,b=1 and c=Delta-2>=2. Let N=n-1, K=N-D=qc+r, p=q mod 2, t=r/c, x=K/c=q+t. Write

    A(k)=k+1/(k+2)-1/2, alpha=A(c), beta=A(r),
    P(D)=3D^2/8+3D/2+(D mod 2)/8.

The path term P follows by summing internal eccentricities in reflection pairs. A group of k attached leaves changes it by A(k)e+k. Since the correct internal eccentricities are D-ceil(j/2), the full-group sum is qD-floor((q+1)^2/4) and the next eccentricity is D-floor((q+2)/2). Thus

    V(D)=P(D)+K+alpha[qD-floor((q+1)^2/4)]
                       +beta[D-floor((q+2)/2)].                 (1)

When r=0 the last summand is zero; even if q=D-1 no next vertex is needed. The extracted text of Rupnik Poklukar v1 equations (6),(8) gives floor(j/2) for the ordered internal eccentricities and floor((q+1)/2) in the remainder term. The order and its own full sum instead require ceilings, so in (8) the partial term is too large by A(r) when q is even and r>0. Example: the paper's n=16,Delta=5,D=7 canonical tree has groups 3 at u_1,u_6 and 2 at u_2. Its directly computed inverse index is 1563/20, whereas the extracted (8) gives 799/10. The full-group term and cubic results r=0 are unchanged. This is a text-based source correction: screenshot calls failed, so primary PDF image/TeX inspection remains an independent source check. Our theorem uses (1) derived directly from the actual graph, regardless of the source typesetting.

Define

    H=alpha(c+1/4)-3c^2/8,
    L=(alpha-3c/4)N-(c+alpha)/2,
    xstar=L/(2H), m=max(1,xstar), U=(N-1)/(c+1).

Define the continuous envelope E(x) by

    E(x)=3(N-cx)^2/8+3(N-cx)/2+cx
              +alpha[x(N-cx)-(x^2+2x)/4]
        = -H x^2+L x+3N^2/8+3N/2.

Here alpha=c(2c+3)/(2(c+2)), and H>alpha+1/8>0 for c>=2: after multiplication by 8*2(c+2), the difference H-alpha-1/8 has numerator 10c^3-20c-4, strictly positive by c>=2. Also alpha>3c/4. The feasibility constraints give 1<=x<=U, and U>=1 since n>=c+3. We have xstar<U: L <= (alpha-3c/4)(N-1), and

    2H-(c+1)(alpha-3c/4)=alpha(c-1/2)+3c/4 >0.

In particular m<=U.

Put h=alpha*t-beta=r(c-r)/(2(r+2)(c+2))>=0. Since the two floor expressions in (1) are (q^2+2q+p)/4 and (q+2-p)/2 respectively, expansion gives the exact difference

    V(D)-E(x) = -h(D-q/2) + alpha(t^2+2t)/4
                     +(D mod 2)/8 -p(alpha/4+beta/2)-beta(1-p).   (2)

The eccentricity factor D-q/2 is positive (q<=D-1), beta>=0, and 0<=t<1. Thus V(D)<=E(x)+3alpha/4+1/8. For r=0, V(D)>=E(q)-alpha/4. The full-group choice q0=floor(m) is feasible: q0>=1 and q0<=U imply q0<=N-cq0-1. For xstar>=1 its E value is at worst H below the vertex value, since |q0-xstar|<1. Comparing any maximizer to this feasible full-group choice and completing the square gives

    H(x-xstar)^2 < H+alpha+1/8 < 2H.

For xstar<1, q0=1 and E(1)-E(x)=H[(x-1)^2+2(x-1)(1-xstar)]>=H(x-1)^2, so the corresponding bound is even stronger: H(x-1)^2<=alpha+1/8<H. Therefore every maximizing x satisfies |x-m|<3/2, and its integer quotient q=floor(x) satisfies

    m-5/2 < q < m+3/2, 1<=q<=floor(U).                          (3)

This open interval of length four contains at most four integers, irrespective of n and c.

For each of those at most four q, set d0=N-cq, f=floor((q+2)/2), B=d0/4-f-alpha*q and J=d0-f+2>0. The feasible remainders are exactly the integer interval

    0<=r<=max(0,min(c-1,d0-q-2)) = M.

For r=0 this follows from q<=d0-1; for r>0, q+1 occupied positions require q+1<=d0-r-1. With q fixed, (1) reduces to

    V(d0-r) = -5r^2/8+B r+J/(r+2)+constant+((d0-r) mod 2)/8.  (4)

Indeed the partial term is (r-1/2+1/(r+2))(d0-f-r); expanding yields the indicated coefficients. On each parity class r=s+2i, s in {0,1}, 0<=i<=m_s=floor((M-s)/2), ignore the class if s>M. The forward differences (defined for 0<=i<m_s) are

    delta_i = -(5/2)(r+1)+2B-2J/((r+2)(r+4)), r=s+2i.          (5)

As a function of real r>=0 the second derivative of (5) is 2J[(r+4)^(-3)-(r+2)^(-3)]<0. Hence these differences form a strictly concave discrete sequence (when at least three terms exist); their successive increments strictly decrease. In particular the nonnegative indices form an interval, the sequence is unimodal, and it has at most two consecutive zero terms if its maximum is zero.

Here is an exact rule retaining *all* maximizers in the parity class. Always retain i=0. If m_s>0 and any delta_i>=0, let j be the last such i and also retain i=j,j+1. To justify: if all differences are negative the first is uniquely best; if the maximum difference is zero, all values are nonincreasing and any initial plateau contains at most three values, all retained by the rule. If the maximum difference is positive, the value sequence strictly decreases before the nonnegative interval, increases through it except possibly a zero at either end (strict concavity precludes other zeros), and strictly decreases after it. Thus only the first value and the endpoint/last plateau of the increasing run can maximize. If the initial interval begins with a zero and later has a positive difference, the initial plateau is strictly below the end; if the initial zero is followed by a negative difference, strict concavity forbids any later positive value. Cases of one or two differences obey the same rule directly. The last nonnegative index is found by first locating a peak of delta_i using binary search on delta_i<delta_(i+1), then, if that peak is nonnegative, binary search on the nonincreasing suffix for the last nonnegative index. All signs are rational and can be evaluated exactly.

Combining (3) and (5), compare the actual scores (1) at at most four q times two parity classes times three remainders, i.e. at most 24 feasible diameters. Keep all ties. This is an explicit, uniform, non-enumerative classification of all maximizing diameters, and hence all maximizing trees, using O(log c) exact rational operations per q (including binary searches) and a constant number of score evaluations. It includes star and other boundary cases. Delta=3 is covered by the same formulas without the uniform proof for c=1, or by the paper's parity-quadratic theorem.

For fixed c>=2, (2) also gives an eventual all-full-groups theorem. If r>0, h>=h_min=(c-1)/(2(c+1)(c+2)), because r(c-r)>=c-1 and r+2<=c+1. Since D-q/2>=(D+1)/2, and D>=ceil((N+c)/(c+1)), any such candidate loses at least h_min(D+1)/2 relative to the envelope, up to 3alpha/4+1/8. For xstar>=1 the full-group competitor has E value within H of E(xstar); for xstar<1 it attains the constrained real envelope maximum E(1). Consequently whenever

    h_min*( (N+c)/(c+1) + 1 )/2 > H+alpha+1/8,

no partial group can maximize. For fixed c this holds eventually. For the remaining full-group class, the exact parity adjustment is constant on q parity, so choose the nearest feasible integers of each parity to xstar and compare their values. As n grows with c fixed, xstar grows linearly and stays a linear distance below U, yielding

    D = [1-c(alpha-3c/4)/(2H)] n + O_c(1),
    max I = 3N^2/8+3N/2+L^2/(4H)+O_c(1).

The asymptotic max follows by the same envelope sandwich; it is an explicit quadratic in n to bounded error.

## 5. Reproduction and evidence

- The exact rational checker for Section 4 compares the uniform candidate rule against all feasible diameters for n=5..160, all 2<=c<=n-3, plus 300 pseudorandom larger order-degree pairs (seed 31016448, n=100..2999). Local run: PASS 12546 pairs, maximum candidate count 24. This uses the corrected partial index.
- A separate reference implementation of Sections 2–3 enumerates NetworkX nonisomorphic trees of orders 3..12 only for testing, compares both extrema for each exact maximum degree and exponents (-1,1),(-2,1),(-1,2),(-3,4),(-4,1), using exact fractions. Local run: PASS 275 (n,Delta,a,b) comparisons. The proofs, not these finite tests, cover all real a<0,b>0.
- Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): standalone Algebra.lean checks the polynomial envelope identity, scaled H inequality and index relations; named axiom dependencies are the standard Lean foundations only, no sorryAx. It does NOT formalize the graph argument, strict real convexity, or DP recurrence.
- Source text for 2024 Problem 3.1 and 2026 Sections 2–7 was inspected on 2026-12-13. PDF screenshots were attempted and unavailable; exact PDF page/TeX check remains pending. Scoped searches for the 2024 original and the 2026 title, the exact higher-degree direction, degree-eccentricity minimization/layer DP and parameter extension returned the 2024 paper and the fresh 2026 paper, not a full prior solution. This is preliminary priority evidence only.
- Further work: independent reconstruction of Sections 2–4, especially the two-spine realization and exact witness flag; source/priority search including Wang–Bass–Li–Wang, *Functions on degrees and eccentricities in trees* (2022), and stronger closed-form minima if original scope is interpreted more narrowly than exact polynomial recurrence. No verified-count increment until two independent mathematical reviews and source/priority clear.
