# Strict volume obstruction for every finite multidimensional thin cross-section

Agent 45, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Candidate analytic companion, independent review and external priority pending; no new original-problem count. This uses the configuration LP and burning-limit theorem of [multithin-continuum-agent45.md](multithin-continuum-agent45.md).

## Theorem

Let j >= 2, c_1,...,c_j > 0 be finite, V = product c_i, and G_j(c) be the covering configuration optimum with continuous incidence budget mu(dx)=2x dx on (0,1]. Then

    G_j(c) < 2/((j+2)V).

In particular, for a_i>0 fixed and m_i/sqrt(N) -> a_i, the burning constant beta is strictly greater than

    ((j+2) product a_i / 2^(j+1))^(1/(j+2)).

This distinguishes higher-dimensional thin cross-sections from the scalar volume-saturation branch: no finite positive multidimensional aspect vector reaches the pure-volume formula. The inequality is strict on every compact positive aspect set, with a uniform positive additive gap there by continuity. For rational c, a strictly separating rational upper certificate is obtainable in finite time by the convergent finite LP procedure of the general configuration theorem.

## Proof

1. **Attainment.** Represent configurations with n slots as sorted vectors of n sizes in [0,1], temporarily allowing zero. The subset covering the closed rectangular box by closed axis-aligned cubes is compact: project centers coordinatewise into the box, take convergent subsequences, and use closedness of finite-union coverage under convergence of centers and side lengths. For a maximizing sequence of feasible measures, extract weakly convergent subsequences on each of these compact n-slot spaces and diagonalize. Each measure has total mass at most 1, and its mass on n>K is at most 1/K by the total incidence budget. Hence no mass escapes through unbounded slot count. For any nonnegative continuous test function on [0,1], integrate the slot sum over the first K components, pass to the weak limit, and let K increase. This proves incidence domination by mu for the limiting measure (continuous nonnegative functions characterize domination of finite Borel measures). Since mu has no mass at zero, no zero slot occurs with positive measure. The resulting measure attains G_j(c).

2. **Equality conditions.** For each feasible configuration (x_1,...,x_n), its total cube volume sum x_i^j is at least V. Integrating gives V G_j(c) <= integral x^j mu(dx)=2/(j+2). If equality held for an optimizer, both nonnegative deficits would vanish. The incidence would equal mu, since its difference from mu is a positive measure integrating the strictly positive function x^j to zero. Almost every configuration would satisfy sum x_i^j=V. Choose any covering placement for such a configuration. Its positive-side cubes must be contained in the box and have disjoint interiors: otherwise exterior volume or positive-volume overlap would strictly reduce the volume covered inside. Thus they form an exact finite cubical tiling.

3. **Elementary rationality of a square tiling of a rectangle.** Let a rectangle of height H>0 and width W>0 be tiled by finitely many axis-aligned positive squares. Use one graph vertex for each distinct horizontal boundary height y, including 0 and H, and one edge per square joining its bottom height to its top height; parallel edges are allowed. At each internal level y the sum of widths of squares ending there equals the sum of widths of squares starting there. To see this, compare the horizontal slices just below and above y, sufficiently close to avoid other levels. The squares crossing y contribute the same lengths to both slices, and each slice has total width W. Since each square's width equals its vertical height, Kirchhoff balance states

       sum_{edges incident to y} (y - y_neighbor) = 0.

   Every internal vertex has both an edge upward and an edge downward, since widths are positive and balance holds. Consequently descending edges reach 0 and ascending edges reach H. Prescribing normalized boundary values 0 and 1 therefore gives a unique solution of the integer-coefficient Laplacian system: a homogeneous solution with zero boundary cannot have a positive interior maximum or negative interior minimum, by the discrete maximum principle along a path to the boundary. The system has rational right-hand side and an invertible integer matrix, so every normalized height y/H is rational. Every square side, being the difference between two such heights times H, lies in H Q. This is the classical electrical-network rationality argument, included here to make the obstruction self-contained. In particular it applies without assuming the rectangle aspect ratio rational.

4. **Reduction from any dimension.** For a chosen cube of a finite exact j-dimensional tiling, select a coordinate slice through its interior in coordinates 3,...,j, avoiding the finitely many boundary heights in each of these coordinates. For j=2 no slicing is needed. The nonempty intersections of all cubes with this slice give an exact square tiling of the fixed rectangle [0,c_1] x [0,c_2]. The chosen cube's side length is one of its square side lengths. By step 3 it lies in c_2 Q. This holds for every cube in every exact configuration; the countable set c_2 Q does not depend on the configuration.

5. **Contradiction.** If volume equality held, the incidence measure of the optimizer would be mu and supported on c_2 Q. But mu is absolutely continuous, has mass 1, and gives that countable set zero mass. Contradiction.

For burning, the previously established unique crossing beta^2 G_j(a/(2 beta))=1 and strict inequality above give

    1 < 2^(j+1) beta^(j+2)/((j+2) product a_i),

which is the claimed strict inequality. Continuity of G_j and the positive denominator give uniform additive strictness of the capacity on any compact positive aspect set (and the burning crossing is continuous there). The rational finite LP upper bounds converge from within a known vanishing error, so for rational positive c, eventually one of their rational upper bounds is strictly below the rational volume bound. No numerical gap is asserted without such a certificate.

## Approach to the volume law at infinity

Despite strictness at every finite positive aspect vector, the gap vanishes relatively when the shortest normalized side tends to infinity. For each size x in (0,1], use an equal-cube grid with n(x)=product ceil(c_i/x) cubes covering the box. Assign configuration mass mu(dx)/n(x), which uses exactly the entire size resource. Thus

    G_j(c) >= integral 2x dx / product ceil(c_i/x)
            >= [2/((j+2)V)] product_i (1+1/c_i)^(-1).

The final inequality uses ceil(c_i/x) <= (c_i+x)/x <= (c_i+1)/x and integrates x^j. For fixed j and min c_i -> infinity this is asymptotically equal to the volume upper bound. In particular the finite-aspect obstruction does not contradict the thick-grid volume asymptotics. It pinpoints a qualitative discontinuity between one transverse dimension (an actual volume-saturation phase) and two or more (only asymptotic saturation at large aspect).

Novelty caveat: rationality of square tilings is classical. The contribution asserted here is its use with an attained continuous-incidence covering optimization to rule out the entire multidimensional thin-box volume branch. Priority of this application remains to be checked.
