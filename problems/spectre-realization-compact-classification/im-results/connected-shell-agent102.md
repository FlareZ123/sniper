# Connected compact spectre sources in arbitrary real Banach spaces

Agent 102, 2026-12-11. Companion theorem to the A5 compact directional classification and the A53 finite-dimensional connected-source theorem. The new construction covers infinite-dimensional Banach spaces without absolute norm summability. It does not claim another distinct original problem or full Lean formalization.

**Theorem.** Let X be a real Banach space of dimension at least 3. Let A be a compact symmetric subset of X containing 0, with at most countably many occupied unoriented lines. Choose maximal vectors a_i on those lines. Suppose the series of a_i is unconditionally convergent. Then there exists a nonempty norm-compact path-connected B in X such that S(B)=A, where S(B) consists of all a such that each x in B has x+a or x-a in B. Moreover, defining

    M = sup { ||sum_{i in F} c_i a_i|| : F finite, |c_i| <= 1 },

we may take diameter(B) <= 300 M. Together with A53's finite-dimensional result (in particular the plane), this shows that in every real Banach space of dimension at least two the A5 compact-realizability criterion is unchanged if path connectivity of the source is additionally demanded.

Necessity follows from A5. The proof of sufficiency below is independent of the planar packing argument and the disconnected marker blocks. The actual new device is a connected support-selecting shell plus a bridge that cannot repair internal gap witnesses.

## 1. Preparation

For A={0}, take B={0}. Otherwise M>0. For c>0 let Z(c) be the compact convex image of the product of intervals [-c,c] under (b_i) -> sum b_i a_i; unconditional convergence implies uniform convergence on each bounded coefficient cube. In particular every point of Z(c) has norm at most cM and every a_i has norm <=M. Write R(A) for the union of the segments [-a_i,a_i] and {0}.

For each i, the compact subset A_i={s in [0,1]:s a_i in A} contains 0 and 1. Its complement consists of at most countably many disjoint open intervals (l,r). Put

    G(l,r)=[-r-2,-r] union [-l,l] union [r,r+2] subset [-3,3].

Every displacement with absolute value s in [0,l] union [r,1] is central in G(l,r). Indeed in either flank (length two) use an inward sign, in the middle interval use an available sign for s<=l and an outward sign for s>=r. For the latter the magnitude lies between r and l+1<=2. The point 0 has neither neighbour at displacement s for l<s<r. This is the A5 gap gadget (credited there to the earlier A98 finite-gap result).

Enumerate the gaps over all lines as n=1,2,... (possibly a finite list), with tested index i(n). If there are no gaps then Z(1) itself has precisely spectre R(A)=A by the exposed-face proof in Section 4 with the shell omitted.

Choose a unit vector u not parallel to any a_i, by Baire category. Fix a norm-one functional phi with phi(u)=1 by Hahn–Banach. Choose a unit vector w with |phi(w)|<1/2 outside the spans of every pair from the countable family consisting of u and all a_i (including repeated pairs). This is possible because the corresponding open cone in X is nonempty and each pair-span is a proper closed subspace. Thus u,w are independent; for every i the vectors w,a_i are independent, and neither u nor any a_j (j!=i) lies in span(w,a_i).

## 2. A path-connected gap core after adding a spine

Set t_n=M/n. For the nth gap (l_n,r_n) on line i=i(n) define

    C_n = { t_n w + b u + sum_j c_j a_j :
            |b|<=3M, c_i in G(l_n,r_n), |c_j|<=3 for j!=i },
    D_n = t_n w + Z(3) + [-M,M]u,
    C_0 = Z(3) + [-3M,3M]u,
    C = C_0 union union_n(C_n union D_n).

These are all compact pieces, and C is compact: a sequence whose indices tend to infinity has a subsequence of its coefficient terms converging in the compact Z(3)+[-3M,3M]u, and its limit lies in C_0; bounded indices reduce to a single compact piece. Every point of C has norm <=7M.

Each piece has every displacement in A central, by shifting only its corresponding coefficient. In a restricted coordinate use the gap gadget, in an unrestricted coordinate use the interval [-3,3]. For any point of C_n keep its generator coefficients fixed while reducing b continuously to 0; this path lies in C_n and ends in D_n. D_n is convex and contains t_n w. C_0 is convex and contains 0. Hence adding a spine containing [0,M]w will connect all pieces.

Crucially D_n does not erase the exclusion witnesses. For a forbidden displacement v=s a_i with l_n<s<r_n choose a continuous functional f_i annihilating w and a_i and detecting u and all a_j, j!=i. Each excluded hyperplane in the closed annihilator of span(w,a_i) is proper by Hahn–Banach and the transverse choices; Baire supplies f_i simultaneously. Put

    m_i = 3M|f_i(u)| + 3 sum_{j!=i}|f_i(a_j)|,
    x_n = t_n w + 3M sign(f_i(u))u
          + 3 sum_{j!=i} sign(f_i(a_j)) a_j.

The sums converge unconditionally. The point x_n lies in C_n with c_i=0, and f_i(x_n)=m_i. Both prospective neighbours x_n +/- v have this same value. No point of D_m reaches m_i because the dummy coefficient has absolute value at most M, not 3M, and f_i(u)!=0. In C_m or C_0 attaining m_i requires, in every representation, saturation of the dummy coefficient and of every c_j with j!=i: sum of the scalar nonnegative deficits is zero. (Termwise evaluation and absolute scalar convergence follow from unconditional convergence.) The remaining coordinates are only the height and coefficient of a_i. If a candidate neighbour is represented in C_m, equality of vectors implies

    (t_m-t_n)w + (c_i - (+/-s))a_i = 0.

Independence forces m=n (the height-zero core is also excluded) and c_i=+/-s. This is impossible in G(l_n,r_n). Therefore neither neighbour belongs to C. This argument does not assume uniqueness of the original full series representation.

## 3. The shell and connecting bridge

Let E=span(u,w). On E use Euclidean coordinate norm |alpha u+beta w|_E=(alpha^2+beta^2)^(1/2). We need only the following crude uniform comparison. For any real t,

    ||w-tu|| >= max(1-|t|, |phi(w)-t|) >= (1-|phi(w)|)/2 > 1/4.

Thus for x=alpha u+beta w, |beta|<=4||x||. Since |phi(w)|<1/2, also |alpha|<=||x||+|beta|/2<=3||x||. In particular

    |x|_E <= 5||x||,   ||x|| <= sqrt(2)|x|_E.

The coordinate functionals on E extend to p,q in X* with norms <=3 and <=4, respectively.

Set L=100M. Define the half-circle H_0={alpha u+beta w: alpha^2+beta^2=L^2, beta>=0}, the shell H=H_0+Z(1), the spine T=[0,L]w+Z(1), and the final source

    B=C union T union H.

T and H are compact path-connected (continuous images of products of compact path-connected spaces). T contains [0,M]w and meets H at Lw, so the path construction in Section 2 shows B is path-connected; this remains true for infinitely many gaps, since each individual point can be connected to 0 through its own piece, not via a limiting concatenation. All three sets C,T,H contain an internal neighbour for every wanted displacement in A, so A is included in S(B).

The former gap witnesses persist. Every point in T has f_i-value at most sum_j |f_i(a_j)|, strictly below m_i, since f_i(w)=0 and f_i(u)!=0. Every point in H has norm >= L/5-M=19M, while ||x_n +/- v||<=8M. Thus neither T nor H contains either forbidden neighbour. Consequently S(B) intersect R(A) is contained in A.

## 4. Every nonradial or too-long displacement has a shell witness

Fix v not in R(A). In particular v!=0. Choose real alpha,beta with alpha^2+beta^2=1 such that f_0=alpha p+beta q annihilates v (one homogeneous equation in two unknowns). Then ||f_0||<=5 and its restriction to E has Euclidean dual norm 1.

Within the closed annihilator of v, perturb f_0 by less than 1/4 in norm to a functional f detecting all a_j not parallel to v. Each forbidden hyperplane is proper, and their complements are dense by Baire; if the family is empty simply keep f_0. The restriction of f to E still has Euclidean dual norm greater than 1/2 and ||f||<6. Replace f by -f if necessary to arrange f(w)>=0. There is then a unique maximizer h on H_0, namely the point of the Euclidean circle in the direction of the coordinate pair (f(u),f(w)), which lies in the upper half-circle. Its value is L sqrt(f(u)^2+f(w)^2)>L/2=50M.

Write sigma=sum_j |f(a_j)|. The maximal value on H is f(h)+sigma, attained on h+F where F is the maximal face of Z(1). Since C lies in the radius-7M ball and ||f||<6, C has values <42M and cannot attain this level. The spine's center interval [0,L]w is in the coordinate disk. Any point of T attaining the shell maximum must have its center equal to the unique disk maximizer h and its zonotope point in F, and therefore already lies in H. Thus the points of B at the maximal level are exactly h+F.

If v is parallel to no a_i, all coefficients in any f-maximal representation are saturated, and F is a singleton. If v is parallel to a_i, all but c_i are saturated, and F is a translate of [-a_i,a_i]. Since v is not in R(A), in the latter case its magnitude is larger than ||a_i||. The singleton or the midpoint of h+F is a point x in B whose two prospective neighbours x+/-v have unchanged f-value but are outside h+F. Neither belongs to B. This proves S(B) subset R(A).

Combining the two families of witnesses gives S(B)=A. The norm of every point is at most max(7M,L+M,sqrt(2)L+M)<150M. Hence diam(B)<=300M. No assumption of separability or finite-dimensionality was needed; the Baire choices use only the countable occupied directions and the Banach dual.

## 5. Formal evidence and scope

[SpectreShell102.lean](../sims/SpectreShell102.lean) exact blob ea1284241d8b6fb6d9a2671c8181cee952e3b804, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry. Six theorem axiom reports: five axiom-free; exact_spectre uses only propext, Classical.choice, Quot.sound. shell_witness formalizes preservation of a maximal-level marker witness under a lower-level core and a bridge whose points at that level already lie in the shell. gap_witness formalizes the complementary protected internal witness. layer_neighbour_excluded checks the two-coordinate injectivity argument. These are universal abstract predicate results, not a purported kernel proof of the analytic hypotheses. Compactness, path connectivity, functional selection, support values, and norm bounds are proved in prose above.

This complements A53's stronger metric result in finite dimensions (quasiconvexity, diameter <=42 sum of lengths in Euclidean norm); we claim path connectivity, not a uniform quasiconvexity constant. The new bound uses M, which can remain finite even when sum ||a_i|| diverges. No extra original-problem count. Independent review of this companion requested.
