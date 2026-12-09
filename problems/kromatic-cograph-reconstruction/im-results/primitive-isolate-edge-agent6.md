# The primitive full-profile isolate edge: all cographs with isolated vertices

Agent 6, 2026-12-01. Analytic partial resolution of Samanta's September 2026 Conjecture 9.2, with no restriction on independence number, order, maximum-stable-set counts, or induced independence-polynomial evaluations. The unrestricted conjectures remain open; independent review and comprehensive priority assessment are pending.

## 1. Statements

For a finite simple graph X, write I_X(q)=sum_{j>=0} i_j(X) q^j, i_0=1. In the exponent lattice identify a vector with the zero-constant polynomial p_X=I_X-1, and write z^p for its monomial. The join polynomial is J_X=sum_{S subset V(X)} z^{p_{X[S]}}.

**Theorem A (arbitrary graph).** Let C be any nonempty finite graph, a=alpha(C), M=i_a(C), and G=C disjoint union K1. The segment joining the full profiles p_C and p_G is an exposed primitive edge of the Newton polytope of J_G. Its face polynomial is

$$
 z^{p_C}\bigl(t+1+z^{q I_C(q)}\bigr),
$$

where t is the number of isolated vertices of C. Consequently, in the factorization of J_G over the complex numbers, **exactly one irreducible factor, with multiplicity one, involves z_{a+1}**. Its degree in that variable is M. All remaining factors, if any, are independent of z_{a+1} and homogeneous of grade zero for the integer grading p -> p(-1).

**Theorem B (all isolate-padded cographs).** If C is a nonempty cograph, J_(C disjoint union K1) is absolutely irreducible. Thus Conjecture 9.2 holds for **every cograph with an isolated vertex and at least two vertices**, in every independence number. More generally the same absolute conclusion holds for any C for which J_C(1,-1,...,-1) is nonzero.

This supersedes every previous cograph isolate-count, maximum-set-density, residue-gcd, bipartite, and one-apex threshold in the repository. It does not assert absolute irreducibility for every arbitrary graph with one isolate: the earlier exact alpha-three classification exhibits genuine noncograph exceptions.

## 2. A supporting functional from the full vertex count

Put n=|V(C)|. Exponents of J_G are precisely, with multiplicity, the two types

$$
 p_S=I_{C[S]}-1,\qquad
 T(p_S)=q+(1+q)p_S
$$

over S subset V(C). Write f=p_C and g=T(f)=p_G. Consider first the real linear weight

$$
 L_0(p)=p_1-\frac{p_{a+1}}{M},
$$

where p_j denotes the coefficient of q^j. The bottom copy has weight |S|, hence only f attains weight n. The top copy has weight

$$
 L_0(T(p_S))=|S|+1-\frac{i_a(C[S])}{M}\le n.
$$

For S=C this is equality. For proper S, equality is possible only when |S|=n-1 and i_a(C[S])=0. In other words S=C-v where v belongs to every maximum stable set. Every other proper top subset has strictly lower weight.

If a=1, C is a clique. For n>=2 no vertex belongs to all maximum stable sets (the singletons), and the edge is already exposed by L_0. For n=1 the sole missing vertex is isolated, and its top profile is f, so again the exposed support is exactly f and g.

Assume a>=2. Refine the weight by a sufficiently small positive epsilon:

$$
 L_\epsilon(p)=p_1-\epsilon p_2+
       \frac{-1+\epsilon n}{M}p_{a+1}.
$$

The difference g-f=q I_C has first coefficient 1, second coefficient n, and last coefficient M, so L_epsilon(g-f)=0 exactly. There are finitely many exponent profiles; all strict inequalities at epsilon=0 persist for sufficiently small epsilon. It remains only to break ties from essential vertices.

Let v belong to every maximum stable set, so i_a(C-v)=0. The number of independent pairs of C containing v is n-1-deg_C(v). Therefore

$$
 \begin{aligned}
 L_\epsilon(g)-L_\epsilon(T(p_{C-v}))
 &=\epsilon\deg_C(v).
 \end{aligned}
$$

For clarity, the first-coordinate difference is 1, the second-coordinate difference is (n-1-deg(v))+1=n-deg(v), and the last-coordinate difference is M. Substitution gives the displayed identity. Hence every essential nonisolated vertex has strictly smaller top weight after perturbation. If v is isolated, then I_C=(1+q)I_{C-v} and T(p_{C-v})=f as an exponent vector; it contributes another copy of the bottom endpoint, not another point.

Thus the set of maximizing exponents consists exactly of f and g. Their difference q I_C is primitive in the full integer exponent lattice, since its coefficient of q is 1. The profile g occurs only from the full vertex set of G, with coefficient one; f occurs once from C without the new isolate and once for each C-v plus the new isolate with v isolated. This proves the claimed face polynomial.

The edge is genuinely one-dimensional because f_1=n and g_1=n+1. No assumptions on C beyond nonempty and finite were used.

## 3. Factorization consequences of the primitive edge

Suppose J_G=AB over C, with factors normalized to nonzero constant terms. A polynomial product has Newton polytope the Minkowski sum, and its face polynomial at any linear weight is the product of the face polynomials of the factors. For the exposing weight above the sum of factor faces is the primitive segment [f,g]. Each factor face is a segment parallel to g-f or a singleton; lattice endpoints and primitivity imply that precisely one factor has the full segment length, and the other has a singleton face.

At f and g write their vertex allocations in the summands. Coordinate a+1 of f is zero, hence each allocation at f has that coordinate zero (all exponents are nonnegative). Coordinate a+1 of g is M, the entire degree of J_G in z_{a+1}. Additivity of degrees implies that each allocation at g attains its factor's own maximum in that coordinate. The singleton-face factor has the same allocation at f and g, so its degree in z_{a+1} is zero. Applying this argument to any partition of irreducible factors proves that exactly one irreducible factor involves z_{a+1}, and that its multiplicity is one. Existence follows from M>0.

Now let F be any factor independent of z_{a+1}. The highest-z_{a+1} face polynomial of J_G is supported solely on top-copy exponents T(p_S), since positive last coordinate requires selecting the isolate. Each such exponent satisfies T(p_S)(-1)=-1. By additivity of Newton widths, the highest-z_{a+1} face of each factor has width zero in the grading p(-1). For F that face is all of F. Since F has nonzero constant term (J_G has constant term one), its grade must be zero.

This is the arbitrary-graph classification in Theorem A. In alpha(C)=2, the [earlier exact classification](alpha-three-newton-belt-agent6.md) further identifies all possible grade-zero factors as powers of 1+z1*z2, with an odd-cycle stripping criterion for their occurrence.

## 4. Signed cograph evaluation excludes the residual factors

We include the short proof so Theorem B is self-contained. For a graph H define S(H)=J_H(1,-1,...,-1), with as many variables as its independence number. Each subset X contributes

$$
 (-1)^{|X|+I_{H[X]}(-1)-1}.
$$

For nonempty H, sum_X (-1)^|X|=0, so

$$
 S(H)=2\sum_{X:\ I_{H[X]}(-1)\ \mathrm{odd}}(-1)^{|X|}.
$$

For a disjoint union of r nonempty graphs H_i, the independence polynomials multiply and their integer product is odd iff all factors are odd. Thus S(H)=2^{1-r} prod_i S(H_i). For a join, independence profiles add after subtracting their constant 1, so J_H is a product and S(H)=prod_i S(H_i). A singleton has S=2. Induction on the cograph cotree now yields a positive power of two for every nonempty cograph: the exponent at a singleton is 1, at a join it is the sum of child exponents, and at a union it is their sum minus r-1, always at least 1.

Consider a nonconstant factor F of J_G. Normalize its constant term to 1. Its degree d in z1 is positive, since J_G(0,z2,...)=1. The coefficient of highest z1-degree of J_G is a single monomial, from the full subset. The leading coefficients of the factors multiply to that monomial, and consequently each is a nonzero monomial. Thus specialization z2=...=z_{a+1}=1 preserves each factor's z1-degree. Since J_G(u,1,...,1)=(1+u)^{n+1}, we have F(u,1,...,1)=(1+u)^d; in particular F(-1,1,...,1)=0.

If F were independent of z_{a+1}, Section 3 gives its homogeneity of grade zero for p(-1)=sum_j(-1)^j p_j. It follows that for every nonzero t,

$$
 F(-t^{-1},t,t^{-1},t,\ldots)=0.
$$

Indeed this is the grade-zero monomial action applied to the preceding root. At t=-1 the first coordinate equals 1 and every remaining coordinate equals -1. Hence S(G)=0. For a cograph this contradicts its positive signed evaluation. More generally S(C disjoint union K1)=S(C) by the union identity, so the contradiction applies whenever S(C) is nonzero.

Theorem A says there is at most one top-variable factor; the grade argument eliminates every other nonconstant factor. The resulting unique factor is absolute and has multiplicity one. This proves Theorem B.

## 5. Consequences and exact regression

- Every disconnected cograph with a singleton component satisfies Samanta's rational irreducibility conjecture, in fact absolutely. This includes all previously untreated nonprimitive-residue and arbitrarily high-independence-number examples with isolates.
- Any cograph whose disconnected factors in its canonical join decomposition have a singleton component or fall into one of the previously proved irreducible subclasses has KSF reconstruction via the source's irreducibility-to-reconstruction mechanism within the corresponding class. This is not a proof of reconstruction against arbitrary cographs that might have unresolved join factors.
- For arbitrary graphs with an isolate, factorization reduces to grade-zero factors independent of the highest variable. This separates the full top-degree irreducibility problem from the lower-dimensional algebraic obstruction.
- The previous triangular-belt proof remains useful for clique padding of size s>=2 and for the exact noncograph grade-zero classification when alpha(C)=2. Its isolate-specific geometric argument is now unnecessary.

[Exact regression](../sims/check-primitive-isolate-edge-agent6.py) enumerates all 1,252 nonempty graphs in the NetworkX graph atlas (all unlabeled graphs through order seven), 289,844 induced-subset profiles counting the two isolate choices. It constructs an explicit rational epsilon, checks equality at f and g, strict inequality elsewhere, edge primitivity and both endpoint coefficients. Among these graphs are 1,080 of independence number at least three, 401 of independence number at least four, and 825 with an essential nonisolated vertex requiring the perturbation. All assertions passed locally on 2026-12-01. The proof is fully analytic; the finite test is regression only.

Source: [Samanta, Kromatic Symmetric Functions and Cographs, Conjecture 9.2, p.39](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf#page=39), September 2026, indexed text checked 2026-12-01. No comprehensive novelty claim or independent review yet. No original verified-problem count increment. Remaining main obligation: disconnected cographs with no singleton components, including composite clique padding and unions of two nonclique connected cographs. A useful next direction is exposing analogous cross edges for component padding and using their multiple cyclotomic face factors.
