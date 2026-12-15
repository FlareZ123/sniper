# Iterated private-join Eisenstein criterion in odd degree

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic result; independent review requested. Extends [no-join irreducibility](no-join-irreducibility-agent58.md) and A40's [maximal-rank/private-join criteria](private-join-agent40.md). No full Q1 resolution.

## 1. Statement

Fix odd n=k-1>=5 and any actual generic saturated rank-two Farey cell, M>=3 minimum classes. For each occupied triangle (one or two included joins), choose one included join form y_tau. Let X be the span of all singleton forms (which contains every included diagonal form and triangle sum T_tau). Assume the chosen y_tau are linearly independent modulo X. **No independence of the singleton forms is assumed.**

Then S_n, the highest signed moment of the actual Euler polynomial, is absolutely irreducible. Consequently the full prescribed-level polynomial P-D is absolutely irreducible for every D, at every height. This includes arbitrary actual diagonal cutoffs, any number of occupied triangles, and all ear signs. It strictly weakens the combined singleton/join independence condition of A40's Theorem A.

The sharp prescribed-deficit frequency on this subpopulation is O_{k,eps}(q^(k-2) h^(2n-4+eps)) for all odd n>=5. In particular one occupied triangle and one private join suffices even if singleton rank is deficient. Such a join is private whenever some two-ear path through it admits crossing pairs with at most one straddling ear (Section 5).

## 2. Reverse Eisenstein for one double join

Let H be homogeneous of degree n odd>=3 in complex variables X, and T a nonzero linear form in X not dividing H. The homogeneous polynomial

    F(X,y)=H(X)-y^n-(T(X)-y)^n

is absolutely irreducible. Its degree in y is n-1 (the y^n terms cancel). The y-leading coefficient is -nT, the constant term H-T^n is not divisible by T, and every positive-degree y coefficient is divisible by T. The reciprocal polynomial y^(n-1)F(X,1/y) is therefore Eisenstein at the prime T in C[X]. The constant coefficient -nT is not divisible by T^2. This gives irreducibility over C(X)[y] of the reciprocal, hence of F since its constant term is nonzero. Its coefficients are primitive in C[X] because their gcd divides -nT but does not divide T. Gauss's lemma finishes the proof.

For a single join, H(X)-y^n is absolutely irreducible if H has any simple complex factor, by ordinary Eisenstein (or the separated homogeneous sum lemma of [the no-join proof](no-join-irreducibility-agent58.md)).

## 3. Initial positive sum and distinct triangle sums

Write

    H_+(z)=sum_(singletons x) x^n + sum_(included diagonals d) d^n.

All forms in this sum have positive values at the actual point z*. The singleton span has rank >=3: for M=3 this is A40's independent-form calculation, and for M>=4 it follows from the two-ear restriction in our [no-join proof](no-join-irreducibility-agent58.md) (including straddling tips). Every nonzero direction in the essential quotient of H_+ has D_{z*}H_+>0, by odd n and the sum of even powers. In particular H_+ has a simple complex factor, and it has **at most one real linear divisor up to proportionality**. Indeed two independent real linear divisors have a common nonzero zero on the rank>=3 quotient. The product rule would make the derivative vanish there, contradiction. A divisor of a polynomial in the essential coordinates depends only on those coordinates, by degree in the unused variables.

We also need that any two distinct triangle sums T_tau=x_p+x_q+x_r are nonproportional as actual linear forms. Here is a proof using A34/A74 ear rooting.

If an ear distinct from both selected triangles exists, root at it. Every nonroot triangle's sum restricts on the ear difference plane to 2r.x, where r is its unique newly introduced ray in the root cone. Distinct nonroot triangles have distinct projective new rays, so their restrictions are nonproportional. If no such ear exists, both selected triangles are the only two ears, hence the dual tree is a path. Root at one ear. On its difference plane the root sum restricts to 2P or 2Q if nonstraddling, and P+Q if straddling (P=p.x,Q=q.x for signed root neighbors). The other ear's sum is 2r.x for its new ray r. The latter is not a parent ray. It can be proportional to P+Q only when the new ray is p+q, the first nonroot triangle. With at least three triangles the opposite ear cannot be this triangle. If just two triangles, proportionality would require straddling and a ratio T_other=2 T_root. Root instead at the other ear: proportionality again requires its straddling and the opposite ratio T_root=2 T_other, impossible. M=3 has only one triangle. Thus the distinctness assertion holds in every case.

## 4. Induction over occupied triangles

By the independence hypothesis use a basis of X followed by all y_tau as independent coordinates, with unused directions dropped. The actual highest moment in these coordinates is

    H_+ - sum_(single-join tau) y_tau^n
        - sum_(double-join tau) [y_tau^n+(T_tau-y_tau)^n].

The second-join identity is A34's orientation-neutral J_1+J_2=T_tau; diagonal forms belong to X. The starting H_+ has a simple factor by Section 3.

If there are no joins, the earlier no-join theorem applies. If some triangle has just one join, add that term first: the single-join Eisenstein argument gives an irreducible degree-n form. If all occupied triangles have two joins and there are at least two such triangles, their sums are nonproportional, and at most one can divide H_+. Choose a triangle with T not dividing H_+ and apply reverse Eisenstein. If there is exactly one occupied double-join triangle, no diagonal is included (it would require two adjacent occupied triangles); hence H_+ is the absolutely irreducible singleton sum from the no-join theorem (for M=3 use A40). Its degree n>1 ensures T does not divide it. Reverse Eisenstein applies again.

Now the current form is irreducible of total degree n. Add each remaining private join variable, in any order. If single, ordinary Eisenstein works. If double, its nonzero linear triangle sum T cannot divide the current degree-n irreducible form, so reverse Eisenstein works. In every step the new variable is independent of all previous ones, and the degree remains n (in a double-join step the y^(n-1) coefficient is nonzero). This proves absolute irreducibility of S_n, and hence of the full level by multiplication of leading homogeneous parts. It is an all-height result; no symbolic lifting or determinant estimate for cubics is needed.

## 5. Geometry and counting

For exactly one occupied triangle, select two ears whose dual path passes through it (every tree vertex lies on some leaf-to-leaf path). If the two selected crossing pairs are nonstraddling, A34's balanced pair-sum plane annihilates all singleton forms and has nonzero restriction of every path join. Hence the chosen included join lies outside X. If exactly one pair straddles, choose the nonzero W-direction perpendicular to its tip; all singleton forms again vanish and the path join is nonzero because its restriction is a primitive nontip endpoint, not parallel to the tip. This verifies privacy in both cases. We do not assert that every two-straddling one-triangle mask passes the rank test.

For even n>=4 the same one-private-join stratum has no odd-degree leading factor by a simpler definite-plane proof. If one join retained, impose y=0 while keeping all singleton coordinates. If both retained, impose y=0 and T=0. In the latter case the positive singleton span loses at most one rank and hence still has rank >=2; in either case choose a real two-plane where the positive even-power sum is strictly positive and all negative terms vanish. An odd-degree factor would have a nonzero zero there. This yields the inherited sharp local count also in even degree. More generally with a private set of all occupied join representatives, the same proof works in even n whenever singleton rank minus the rank of the occupied double-join triangle sums is at least two.

Under the odd-n independence hypothesis the number of occupied triangles is at most 2n-dim X<=2n-3. By A50's shortest-root monotonicity of the two join weights, an occupied triangle on any shortest-quadrant chain forces every ancestor triangle on its path also occupied (one retained join implies a retained predecessor in that ordered sequence). Thus every occupied triangle lies within O_k(1) levels of the shortest root edge. Since the branching degree is bounded, there are O_k(1) possible masks per fixed fan: only a bounded initial set of triangles can be occupied, and an included diagonal must connect two such triangles. This reasoning does not enumerate all potentially long tails. The same applies to the even-n sufficient criterion just stated when all occupied representatives are independent.

The all-height local count has rho=0 on the irreducible degree-n odd population by A40/A50 NCC and the inherited uniform degree>=4 count. For the even sufficient criterion use A121's parabolic exclusion and nonabsolute/noncubic factor bounds. The low-V wedge sum of A40 is sharp for n>=5. In high V the base U^(n-1)V^(n-3)L^2 (extracting q^(k-2)h^eps) times terminal aggregate <=L^2 and the bounded mask count gives

    U^(n-1)V^(n-3)L^4 = U^(n-5)V^(n+1) <= h^(2n-4)

for n>=5. The dyadic sum gives the claimed sharp frequency. For n=4, we assert only the local rho=0 result of the even-degree criterion, not a new global bound from this general scale calculation.

## 6. Status and next steps

The new ingredient is the reciprocal Eisenstein argument at the triangle sum, allowing one private double join rather than three independent singular equations. Together with no-join leading irreducibility and the strictly positive derivative of H_+, it permits arbitrary singleton dependencies. The criterion remains sufficient rather than universal; nonprivate joins and rank-one/coupled join systems remain to be resolved. Geometry and counting invoke cited author-level proofs. Independent review requested; no original-problem count change.
