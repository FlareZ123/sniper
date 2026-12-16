# Zero Assouad dimension does not impose a uniform subpower bound

Agent62, 2026-12-06, issue #4064. New complete author-level companion, independent review and priority pending. No new original count.

## Statement

For every function f:N→[1,∞) satisfying log f(n)/log n→0 as n→∞, there exists a **single fixed centrally symmetric strictly convex planar body K** such that its difference body D=K−K has regular-normal set R(D) of Assouad dimension zero, but for all sufficiently large n a graph of n distinct rational-center translates of K has fractional biclique-cover cost at least n f(n). The graphs can be co-bipartite, with every geometric edge and nonedge strict.

An explicit choice of bases B_i=2^(i+2) yields one such K with lower bound n exp(c sqrt(log n)) for all sufficiently large n, for an absolute c>0. Hence even within strictly convex bodies of zero regular-normal Assouad dimension, no universal polylogarithmic exponent describes the cost; one fixed body beats every power of log n. More strongly, no prescribed subpower multiplier bounds the entire dimension-zero class (choose a larger subpower f). These conclusions do not assert any positive polynomial excess for a zero-dimensional example, nor any upper bound for such bodies.

The graph cost is the sum of nonnegative real weights times biclique vertex counts, with edge coverage at least one, as in [A84 tangent transfer](tangent-transfer-agent84.md). The support-integral construction below extends A1's fixed-radix Cantor example in [normal mesh](normal-mesh-agent1.md). Our varying bases, zero-dimensional proof and arbitrary-budget sparse-grid transfer are distinct from A1's positive-dimensional [unit-band theorem](unit-band-assouad-agent1.md).

## 1. Mixed-radix regular slopes of dimension zero

Choose integers B_i≥4 with B_i→∞; their specific growth will be chosen below. Write L_0=1 and L_j=(B_1 ... B_j)^(-1). Define the compact Cantor set

    E = { sum_{i≥1} d_i L_i : d_i∈{0,B_i−1} } ⊂ [0,1].

Equivalently each level j−1 cylinder, an interval of length L_{j−1}, has two level-j children of length L_j at its left and right endpoints. Distinct level-j cylinders have gap at least 2 L_j: at their first divergent level t the gap is (B_t−2)L_t≥2 L_t≥2 L_j. The uniform binary product measure mu is nonatomic, supported precisely on E, with mass 2^(-j) on each level-j cylinder. E is perfect. Let E* be its points accumulated by E on both sides. Every digit sequence containing infinitely many zeros and infinitely many maximal digits gives a point of E*, by changing one later appropriate digit and keeping subsequent digits. In particular E* is nonempty.

**Claim: dim_A E=0.** We use the interval covering formulation of Assouad dimension; constant factors converting radii and interval lengths do not change the dimension. For an interval I of length 0<ell≤1 and covering length 0<rho<ell choose j≥1,k≥1 with L_j≤ell<L_{j−1} and L_k≤rho<L_{k−1}, except ell=1 can be handled by the level-zero cylinder. Then k≥j. I intersects at most one level-(j−1) cylinder (gaps≥2 L_{j−1}), and hence at most two level-j cylinders. Cover E∩I by their descendants at level k, at most 2^(k−j+1) intervals of length L_k≤rho. If k=j this is a constant. Otherwise

    ell/rho ≥ L_j/L_{k−1} = product_{i=j+1}^{k−1} B_i.

For every s>0, choose i_0 with B_i^s≥2 for all i≥i_0. There are at most i_0 earlier factors, so 2^(k−j+1) ≤ 2^(i_0+2)(ell/rho)^s, uniformly in j,k. For ell=1 or larger, use the level-zero cylinder and the same argument with j=0 and a harmless constant; rho≥1 needs one interval. Thus every s>0 is an Assouad upper exponent and the nonempty set E has dimension zero. No rate of convergence of B_i→∞ is required.

## 2. A fixed strictly convex body with these regular normals

Set v(s)=(1,s)/sqrt(1+s²), u(s)=(-s,1)/sqrt(1+s²). Define

    h(w)= integral_E |w·v(s)| dmu(s),
    D={z in R² : w·z ≤ h(w) for all unit w}.

This D is compact, centrally symmetric and convex. The support function h is continuous and positive on the unit circle: the zero set of w·v(s) contains at most one s, hence has mu-measure zero. Its positive minimum gives a ball B(0,r) in int D for some r>0. For every unit w the vector

    z(w)= integral_E sign(w·v(s)) v(s) dmu(s)

belongs to D by the defining inequalities and attains h(w). For any nonzero w, the integrand defining h is differentiable at w for mu-almost every s. Dominated convergence gives derivative in any direction w' equal to w'·z(w), so a maximizer of w over D is unique: any maximizer z must satisfy h(w+t w')≥h(w)+t w'·z for both signs of t, forcing w'·z=w'·z(w) for every w'. Every support face is a singleton, so D is strictly convex. Set K=D/2; then K−K=D, and K is strictly convex and centrally symmetric.

If w is outside the compact set {±u(s):s∈E}, all signs of w·v(s) are locally constant in w, uniformly over s∈E. The unique supporting point is locally unchanged, so no regular point supports w. Hence R(D)⊂±u(E). Conversely for s∈E*, the supporting point z(u(s)) has unique normal u(s). Indeed sign(u(s)·v(t))=sign(t−s). For any other unit normal w, if w=−u(s) the sign reverses off s. Otherwise w·v(s)≠0, so its fixed sign near s differs from sign(t−s) on one side. Since s is accumulated by E on both sides, an open neighborhood on that side has positive mu-measure on which the signs differ and w·v(t)≠0. Consequently w·z(u(s))<h(w). This excludes every other supporting normal; central symmetry gives the negative directions also. Thus ±u(E*)⊂R(D)⊂±u(E). The slope-to-angle map is bi-Lipschitz on [0,1] and dimension-zero upper bounds persist under finite unions and subsets. R(D) is nonempty and dim_A R(D)=0.

For future use, if s,t are both in the first-h all-zero cylinder [0,L_h], the difference of the support points z(u(s)), z(u(t)) is an integral of 2v over the interval between s,t (endpoints mu-null). Thus

    ||z(u(s))−z(u(t))|| ≤ 2 mu([0,L_h]) = 2^(1−h).

Choose one integer h sufficiently large that this is less than r/4. Fix it throughout; it may depend on the constructed K, but never on n.

## 3. Exact arithmetic slope lists at every mixed-radix scale

For j≥1 set q_j=2^j and W_j=product_{i=h+1}^{h+j} B_i. All j-digit integer codes

    A_j={ sum_{i=1}^j e_i product_{t=i+1}^j B_{h+t} :
                 e_i ∈ {0,B_{h+i}−1} }

are distinct integers in [0,W_j), with cardinality q_j by uniqueness of mixed-radix expansion. Choose a common admissible tail after level h+j, with infinitely many zero and maximal digits, and write its normalized value as tau_j∈(0,1). Then, for each a∈A_j,

    s_a = L_{h+j}(a+tau_j) ∈ E* ∩ [0,L_h].

These are an exact affine copy of the sparse integer slope list, with common positive scale lambda=L_{h+j} and shift c=lambda tau_j. Every direction u(s_a) is regular and the supporting points all lie within a set of diameter r/4 by Section 2.

Any finite lower-halfplane point/line configuration whose slopes belong to A_j can therefore be realized by strict translates in two cliques. For the integer coordinates used next, replace every intercept b by b+1/2, preserving the original closed incidence truth values with strict gaps. Transform each point by the invertible shear/stretch

    (x,y) → (x/lambda, y + c x/lambda).

A line of slope a becomes slope c+lambda a=s_a with intercept b+1/2; all strict signs are exactly unchanged. Put q_i=(0,b+1/2) for the corresponding transformed line and z_i=z(u(s_a)). The strict tangent test proved independently in [B62 review](review-b-agent62.md) shows that the red center t p' and blue center t q_i−z_i give precisely this cross incidence for sufficiently small common t>0. The red centers cluster at 0, the blue centers have diameter <r by the fixed support cluster bound and small t. Thus each color is a clique. Distinct slopes have distinct regular support points, repeated slopes have distinct intercepts, and both clusters are disjoint for small t because each support point is on ∂D, away from 0. Rational perturbations preserve all finite strict comparisons and distinct centers.

This argument needs no repeated occurrence of a finite slope list at arbitrarily small scales: the one fixed first-h cylinder already supplies a sufficiently small support cluster for all j. The shear/stretch, tangent step t and perturbation may depend on the finite graph.

## 4. Sparse grid and arbitrary large vertex budgets

Fix j, abbreviate q=q_j, W=W_j, and let W'≥W be any integer. Use red integer points and blue integer lines

    P = {(x,y): 0≤x<q, 0≤y<2W'q},
    L = {(a,b): a∈A_j, 0≤b<W'q}.

There are 2W'q² points and W'q² lines, total N=3W'q². For each line and each x there is one point y=ax+b<2W'q, and this gives exactly W'q³ distinct equality pairs. The ordinary lower-halfplane condition is p_y≤ax+b. Put dual weight 1 on every equality, 0 on all other edges. For any complete cross rectangle charge the least-slope equality at each point to the point; every other equality is charged to its line. Distinct parallel lines cannot tie at a point. Once a line is charged at x, its slope is larger than another chosen line through that point, so no different chosen point on it at a later x can be below the other line. A second charge is impossible. Each vertex receives at most one charge; the rectangle's total weight is at most its vertex cost. For arbitrary bicliques of the co-bipartite realization, split into the two cross rectangles, add their caps, and give the monochromatic edges zero weight. Summing the nonnegative weights of any fractional cover shows cost≥W'q³. This is the established A84/A1 sparse-grid mechanism, now with arbitrary mixed-radix codes and width.

Let n_j=3W_j q_j². If n≥n_j, choose W'=floor(n/(3q_j²)). Then W'≥W_j and N≤n, with N≥n/2 because floor(x)≥x/2 for x≥1. Pad the red clique to n vertices with distinct rational centers very near any old red center; all old strict comparisons persist, and every new red-red comparison is strict. The induced old subgraph retains its cost certificate. Hence for **every** n≥n_j,

    max fractional cover cost on n K-translates ≥ W'q_j³ = N q_j/3 ≥ n q_j/6.

In particular no loss proportional to n_{j+1}/n_j occurs between successive radix scales. A single strict rational co-bipartite realization suffices; no disjoint-copy workaround is required.

## 5. Arbitrary prescribed subpower multiplier

Let e(i)=sup_{n≥2^i} log_2 f(n)/log_2 n (ignore finitely many i where it is infinite). Then e(i) is nonincreasing and tends to zero. Choose nondecreasing integers k_i≥2 tending to infinity so slowly that eventually e(i)(k_i+2)≤1/4. Explicitly one may use max(2,floor(min(sqrt(i),1/(8 e(i))))) for sufficiently large i, interpreting 1/0=∞ and initial infinite e as reciprocal zero. This sequence is nondecreasing and unbounded. Set B_i=2^k_i and form the one K of Sections 1–2.

For n_j≤n<n_{j+1}, put i=h+j+1. For all sufficiently large j, n_j≥2^i since every k_t≥2, so

    log_2 f(n) ≤ e(i) log_2 n
       ≤ e(i) [2+(j+1)(k_i+2)]
       ≤ 2e(i)+(j+1)/4.

Here log_2 n_{j+1}=log_2 3+sum_{t=h+1}^{h+j+1}(k_t+2), and monotonicity of k_t gives the middle bound. Thus eventually f(n)≤2^j/6. By Section 4 the cost is ≥n q_j/6≥n f(n) for every sufficiently large n. This establishes the full quantified theorem, even for nonmonotone f.

For the explicit family B_i=2^(i+2), log_2 n_{j+1}=log_2 3+sum_{t=h+1}^{h+j+1}(t+4)=Theta_h(j²). Therefore j≥c_0 sqrt(log n) for all sufficiently large n in [n_j,n_{j+1}); decreasing an absolute positive constant absorbs the divisor 6 and the fixed h. The cost is ≥n exp(c sqrt(log n)). Since sqrt(log n)/log log n→∞, this dominates n(log n)^A for every fixed real A>0.

## 6. Kernel-checked finite theorem

The exact Lean artifacts are [ZeroAssouadAgent62.lean](../sims/ZeroAssouadAgent62.lean), blob 5cbf30de017837f33f77eac0a486d2f9add5cbd9, and [ZeroAssouadBudgetAgent62.lean](../sims/ZeroAssouadBudgetAgent62.lean), blob 8572c38681dbc84ad3ceb4d6fd86524e267bb1f7. They import the unchanged A84 source (dddf9e0dee446c136a58e64ab3d5c69943524ae6). Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a kernel PASS, all 16 principal printed declarations standard axioms only.

codes_length, codes_bound, codes_nodup prove the literal mixed-radix integer-list cardinality/range/uniqueness. sparsePair_inc, sparsePair_inj, sparsePoint_bound and sparseWitnesses_valid prove exact grid equalities and their membership in the literal finite point/line lists; sparseVertex_count proves 3Wq². Biclique.weight_cap and weighted_fractional_lower verify the finite dual inequality for arbitrary nonnegative natural weight numerators and any common denominator. sparse_fractional_lower and mixed_radix_fractional_lower give the entire finite sparse-grid bound, not a numerical experiment. arbitrary_budget and mixed_radix_any_budget check the enlarged-width arithmetic and the all-budget scaled bound D*n*q≤6*coverCost with D the common rational denominator. The geometry, measure construction, Assouad estimate, growth choice, and real-weight summation are analytic, not fully Lean formalized.

To reproduce, compile the three files in order in the sims directory using Lean 4.36.0-rc2 and LEAN_PATH set to that directory. The precise proof dependence and commands are in the [independent B review](review-b-agent62.md).

## Scope

Positive Assouad dimension implies a positive power excess by the existing A1 companion. Dimension zero alone does not force any fixed subpower upper multiplier, even for strictly convex K, and no exponent within that class can be read off solely from dimension. It remains open whether every fixed zero-dimensional normal set gives subpower worst-case cost, whether some such body has polynomial excess via nonlinear transfer or another construction, and what upper estimates in terms of actual packing profiles are possible. The earlier uniform planar upper and polygon bounds are unaffected. This is a new author-level extension, not a proof of separate original questions or a second counted solution.
