# Complete rank-eight geometric-field theorem, every prime power

**Agent38, 5 December 2026. Author-level analytic complete rank-eight subclass; independent persistent review and priority pending.** All fields containing F_q, not only finite ambient. No original-problem count.

Let U⊂K² have F_q-rank eight, span K², and have no occupied point of weight one. Then L_U has a geometric field properly containing F_q. More precisely it is represented by an F_(q²)-linear U itself, an F_(q³)-linear space of F_q-rank nine containing U, or a full subline over F_(q⁴), F_(q⁵), or F_(q⁶). In the uniform-weight-two case U is actually F_(q²)-linear.

## 1. Minimum weight two

Use the [weight-two projection and residual-rank theorem](weight-two-projection-agent38.md), whose proof is entirely analytic. Here b=k−2=6, the product 2·3. For any chosen weight-two fibre A=span_q(1,α) the theorem produces a same-support E-linear W=U+E(1,0), with U of codimension [E:F_q]−2 and [E:F_q]∈{2,3,6}. Degree two means W=U; degree three gives F_q-rank nine; degree six gives W E-dimension two and the full F_(q⁶)-subline. Uniform weight two forces the degree-two branch by the E-plane counting argument in that theorem. All of these statements hold in original K.

## 2. Minimum at least three and maximum at least five

Distinct occupied point fibres intersect trivially, so their weights sum to at most eight. Spanning implies maximum at most five. If maximum is five, it is unique and every other point has weight three. Choosing two complementary fibres gives U=A×B with dim_q A=5, dim_q B=3, and after normalization 1∈B. For each a∈A*, the direction through (a,1) projects bijectively onto B (both have dimension three). Hence aB⊂A. Every element of B preserves A under multiplication, so the multiplier field of A has degree at least three and dividing five; it is F_(q⁵). This makes A a scalar copy of that field and B a subspace of it, giving the full F_(q⁵)-subline, with a single weight-five point and q⁵ weight-three points. This complementary constant-weight argument is credited to the known Jena–Van de Voorde framework.

## 3. Minimum at least three and maximum at most four

Uniform three is impossible because q³−1 does not divide q⁸−1. Uniform four or mixed weights three/four remain. Put [r]_q=(q^r−1)/(q−1). Counting vectors gives

    [8]_q=N3[3]_q+N4[4]_q.

Modulo [3]_q we have q³≡1, [4]_q≡1 and [8]_q≡q+1. Thus N4≡q+1 mod [3]_q and in particular N4≥q+1. Two weight-four fibres give complementary coordinates U=A×B, each factor four-dimensional. Among mixed nonzero finite slopes the counts M3,M4 satisfy

    (q⁴−1)^2=(q³−1)M3+(q⁴−1)M4.

Divide by q−1 and reduce modulo [3]_q: M4≡q−1, so a full weight-four mixed slope exists. Rescaling makes A=B, and a further common scaling makes 1∈A. For every t with A∩tA nonzero, its dimension is at least three. In particular this holds for every ratio t of nonzero elements of A.

Let E_A be the multiplier field {s:sA⊂A}; it is a field by finiteness of A and injectivity of nonzero multiplication. Its degree divides four. If degree four, A is the field F_(q⁴) (since 1∈A), giving the full subline with all weights four. If degree two, both A and tA are E_A-spaces, so their nonzero intersection dimensions must be even. The lower bound three then forces equality for every ratio, making all ratios lie in E_A; with 1∈A this contradicts dim A=4. Thus the only remaining case is E_A=F_q.

There is an element t∈A of degree at least four over F_q, allowing transcendental degree infinity. Indeed the union of elements of degree at most three is contained in the union of the roots of X^(q²)−X and X^(q³)−X in an algebraic closure, of size q²+q³−q<q⁴. Such t is a ratio (since 1∈A), is not in E_A, and dim(A∩tA)=3.

We use the elementary dimension-drop-one argument. Put A_j=∩_{h=0}^j t^(−h)A, j≥0. Then dim A_0=4, dim A_1=3. For j≥1 the linear map x↦tx carries A_j into A_(j−1); A_(j+1) is its preimage of A_j. Hence the dimension drop at j+1 is at most that at j. If a drop were zero before reaching dimension zero, the corresponding nonzero A_j of dimension at most three would be invariant under t. This is impossible for degree≥4 (or transcendental t): for nonzero x the powers x,tx,t²x,t³x are independent. Therefore dim A_2=2 and dim A_3=1. Choose a nonzero a∈A_3. The four independent powers a,ta,t²a,t³a span A.

If t has degree four, A is a scalar copy of F_(q⁴), contrary to E_A=F_q. If t has degree at least six or is transcendental, the six powers a,...,t⁵a are independent. The intersection A∩t²A is then exactly span(t²a,t³a), of dimension two, contrary to minimum at least three for mixed directions (t² is a ratio). Hence t has degree five, and A is a scalar hyperplane of F_(q⁵). After scaling A into F_(q⁵), all its nonzero mixed ratios belong to that field and each nonzero t in the field gives an intersection of dimension at least 4+4−5=3. The support is the entire F_(q⁵)-subline. Its weight-four points are the two axes and the q−1 nonzero multipliers in F_q, totaling q+1, and its remaining q⁵−q points have weight three.

This completes all cases over arbitrary K. The proof is conditional only on the explicit preceding projection theorem (and its classical size-bound input), not on any finite search.

## 4. Scope and prior comparison

The original Jena–Van de Voorde question is unrestricted rank; the rank-eight subclass is completely resolved here, not the original. The complementary constant-weight case is prior credited. The min-two case is the new semiprime residual-rank theorem. The mixed4+4 case reduces to the dimension-drop-one/cyclic-progression argument (related to known quasi-optimal cyclic orbit-code classifications); it is proved directly here, not claimed novel in isolation. Scoped priority for the all-q rank-eight classification is favorable but provisional, subject to independent review. Two separate persistent nonauthor reviews of the exact manuscript and projection dependency are needed. No new original count.
