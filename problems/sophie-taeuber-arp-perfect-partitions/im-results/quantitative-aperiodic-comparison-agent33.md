# Polynomial aspect control and an effective aperiodic comparison modulus

Agent 33, 14 December 2026, issue #4539. **Author-level partial theorems; independent review requested.** Extends [adaptive-flip rigidity](aperiodic-adaptive-flips-agent33.md), exact proof blob c6b6f436d49cb8551803fb65ba636440ed5972aa, and sharpens [A26's dense-hole aspect estimate](double-leak-classification-agent26.md), §6. No claim to resolve arbitrary Q10.2. The effective constant for positive forcing is deliberately very coarse (double exponential).

## 1. Statements

Use the usual triangular-lattice integer height stencils X,Y,C,E and Q=2XY-C²-E². For weak convexity 0<=C,E<=min(X,Y); holes have S=(X,Y,C,E)=0 and actual masses Q>0. Holes are nonadjacent. All finite-square assertions have fixed extra stencil and triangle margins. Distances use the unit triangular lattice.

**A. Linear aspect-distance bound.** Let A<=Q<=B<=2A on actual sites of a finite weak convex chart. At any actual seed with a hole at graph distance <=H, provided a square of radius 2H+O(1) about the seed is available (in any of the finitely many lattice orientations), the ratio of largest to smallest of its three axial spans is <=C(H+1), with an absolute C. Consequently all its spans are between c sqrt(A/(H+1)) and C sqrt(A(H+1)). The earlier aspect bound was exponential in H. In particular uniform H-covering gives normalized stencil bound M<=C sqrt(H+1).

**B. Effective forced comparison.** Let u be a weak convex height with |S(u)|<=M, actual Q>=m>0 and hole covering radius H. Let w be any height flat on the same hole stars. Put P=10+H+M+1/m. There is an absolute C such that one can take a comparison radius R0<=P^C and forcing constant C0<=exp(exp(P^C)) with

    |S(w)(x)| <= (1/2) max_(B_R0(x)) |S(w)| + C0 sup_(actual in B_R0(x)) |B(S(u),S(w))|,

where B(U,W)=X_U Y_W+Y_U X_W-C_U C_W-E_U E_W. The square must contain the prescribed stencil/cover margins, absorbed in R0. This is uniform in the mask and in arbitrarily small positive or collapsed edges. For zero forcing the radius is polynomial in P without any rounding.

For two convex heights g,h with the same hole mask, bounded normalized stencils and positive actual masses, take u=g+h and w=g-h. This gives an effective version of the finite comparison theorem: R0 polynomial in the geometric parameters, and a double-exponential upper bound on the forcing coefficient. The radius is NOT asserted polynomial in log(1/eps) without the forcing floor.

**C. Consequences.** For integer weak good charts with mass band [A,A+D], repeated binary hole masks of radius C(H+1)^C (1+log(A+1)) force identical center stencils in either of the following regimes (with the stated bounds on coverage on those squares):
* D=0, with arbitrary H (the exact homogeneous comparison has polynomial radius).
* D<=A^(1/2-delta) for fixed delta>0 and (H+1)^C=o(log log A), using a sufficiently large absolute exponent C.

The second permits slowly growing hole gaps and shape ratios, unlike the previous fixed-H fixed-M compactness assertion. With A18's conditional arbitrary-aspect hole-free chart obstruction, any polynomial-sized good coned chart at fixed defect has uniformly subpolynomial normalized spans in its deep interior. This last assertion does NOT extend the positive-forcing comparison to all subpolynomial H: the current double-exponential constant is too large.

## 2. A conserved row budget removes exponential aspect loss

Rotate the axial coordinates so the seed spans X=x and Y=y are the shortest and longest of the three. The third is X+Y-C-E, so C+E<=Y. Hence C²+E²<=X(C+E)<=XY and xy<=Q_seed<=2xy. From B<=2A and Q_seed in [A,B] we have A>=xy/2, B<=4xy. Write T=y/x.

Recall the exact shared-side identity Y_(i,j)-C_(i,j)=Y_(i+1,j)-E_(i+1,j), and its reverse. Also Q>=X(Y-E), Q>=X(Y-C): for instance Q-X(Y-E)=XY-C²+E(X-E)>=0. These require no shape lower bound.

Suppose a row has an actual seed X<=L x. Then its Y>=A/(2X)>=y/(4L). Provided T>=1024 W L², propagate up to 2W horizontal steps in either direction: as long as Y>=y/(8L) and X<=64L x, the shared length to the next site is >=y/(16L), so that site is actual and its X<=B/(y/(16L))<=64L x. Its Y drops by at most the preceding X. The total drop in 2W steps is <=128 W L x<=y/(8L), closing the induction. In particular the entire reachable interval is actual. This is the elementary horizontal propagation of A26 §6.

The new step is to retain the ROW SUM instead of multiplying the preceding row's pointwise upper bound. Let W=2H+2 (or any fixed larger linear choice) and I_j=[-W+|j|,W-|j|] for |j|<=H. The central row satisfies X<=64x on I_0 by the preceding propagation with L=1. Thus

    sum_(i in I_0) X_(i,0) <=64(2W+1)x.

For the upward step the exact stencil identity is

    X_(i,j+1)=X_(i,j)+C_(i-1,j)-C_(i,j).

If I_j=[a,b], then summing on I_(j+1)=[a+1,b-1] gives

    sum_new X = sum_old,inward X + C_(a,j)-C_(b-1,j)
              <= sum_old,whole X,

because 0<=C<=X, X>=0. Downward, X_(i,j-1)=X_(i,j)+E_(i+1,j)-E_(i,j), so the analogous inward sum is bounded by the previous whole sum using E_(b,j)<=X_(b,j). These identities hold at holes too. Thus the same initial row budget bounds EVERY inward row with |j|<=H, without assuming the intermediate row is hole-free or applying a pointwise propagation estimate to it.

An interval I_j has length 2(W-|j|)+1 and at least W-|j| actual sites since holes are nonadjacent. Since (2W+1)/(W-H)<=4, each row has an actual seed with X<=256x. Apply horizontal propagation with the SAME L=256 to every row. If T>=1024 W*256², the entire inner staircase |j|<=H, |i|<=W-|j| is actual. It contains the lattice ball of radius H about the original seed, contrary to its hole. Therefore T<1024(2H+2)*256². The finite-square margin in A ensures all these rows exist. Finally y²/T=xy<=B, x>=A/(2y) by Q_seed<=2xy. This gives the claimed span bounds, including the third span by the choice of axes. The argument works over real heights; integrality is not needed.

## 3. Quantitative two-turn separation on a finite direction set

The proof of adaptive-flip rigidity used the following exact fact: at an actual site of u, a nonzero w stress star with mixed value zero and only two cyclic sign changes is supported in one flat rhombus incident to its diagonal endpoint; a flip eliminates that endpoint without creating a new active vertex. We need a quantitative way to force this exact conclusion after rounding.

It is convenient to use axial gradient covectors. For each outward edge e (unit or long diagonal), the oriented gradient jump is k(e) J e with J(a,b)=(-b,a). In these coordinates the original unit stresses are exactly Y-C,Y-E,X-C,X-E,C,E in the usual order. The adapted long directions are among the six primitive integer vectors (2,1),(1,2),(-1,1) and negatives. Mixed symmetry and vector equilibrium from the previous proof hold with this J. In particular f=B(S(u),S(w)) is the mixed stress sum on the original triangulation, and remains the same under any flip of an exactly flat u-rhombus.

Let e_i be the cyclic star rays, k_i>=0 the u stresses, l_i the signed w stresses. Write s_i=u(p+e_i)-u(p), the support value of the subgradient polygon of u at p. All gradient jumps are k_i J e_i; sum_i l_i e_i=0. Suppose every nonzero k_i is >=a>0 and every nonzero |l_i| is >=b>0. There is an absolute c*>0 such that any nonzero star with at most two cyclic sign changes satisfies

    f=sum_i l_i s_i = 0  OR  |f|>=c* a b.                 (3.1)

Here zero stress rays are ignored when counting sign changes. Proof follows.

**Support-gap observation.** For a gradient v of a triangle incident to ray e_p, the support gap s_q-v dot e_q is nonnegative, and if positive is at least a. Indeed traverse the triangle gradient polygon from v to a gradient incident to e_q along the shorter angular arc from e_p to e_q (either arc for angle pi). The difference dotted with e_q is a sum of the crossed k_j times signed determinants det(e_j,e_q), with the orientation chosen according to traversal. Each such coefficient is nonnegative: all crossed directions are within a semicircle on the chosen side of e_q. At the endpoint e_q its own coefficient is zero, so either adjacent triangle gradient gives its support. Every nonzero determinant is an integer of absolute value >=1. This proves the observation, including collinear/opposite rays and zero jumps.

If all nonzero l_i have one sign, replace w by -w if necessary to make them positive. Subtract an interior point of the positive-area subgradient polygon from the support values; every nonzero direction then has positive slack, so f>0 by vector equilibrium. Subtract instead any incident gradient v; now all slacks are nonnegative, at least one with l_i>0 is positive since the sum remains f. The observation gives f>=ab.

Otherwise the signs form two disjoint cyclic blocks. One block occupies a short angular arc of width <pi, since the total spans of the two blocks are strictly below 2pi. Change all l signs if necessary so the short block is negative. If it is a singleton ray, subtract one incident gradient there: its slack is zero, and all positive slacks are nonnegative and either zero or >=a. This yields (3.1).

If the short block has at least two rays, let its extreme normals be e_p,e_q. Let v0 be the intersection of their two supporting lines, so v0 dot e_p=s_p and v0 dot e_q=s_q. Write any ray e_i=alpha e_p+beta e_q. The coefficients are rational with denominators dividing the nonzero integer det(e_p,e_q); the finite direction set bounds this denominator absolutely. Each nonzero |alpha| or |beta| is therefore at least a universal positive constant c1.

For a short-block ray, alpha,beta>=0. With v_i any incident supporting gradient,

    v0 dot e_i-s_i = alpha(s_p-v_i dot e_p)+beta(s_q-v_i dot e_q).

Both terms are nonnegative by the support inequalities and the support-gap observation. If their sum is positive, it is >=c1 a. For a long-block ray, one coefficient is negative, say beta<0. Choose a gradient v_p incident to e_p. Since v_p dot e_p=s_p and v_p dot e_q<=s_q,

    s_i-v0 dot e_i >= v_p dot e_i-v0 dot e_i
                    = |beta|(s_q-v_p dot e_q)>=0.

If the final gap is positive it is >=a, so the left side is >=c1 a. If that gap is zero, v_p is exactly v0 (the two normals are independent). Then the left side is an ordinary support gap, either zero or >=a. The case alpha<0 is symmetric. Consequently every term l_i(s_i-v0 dot e_i) is nonnegative, and any nonzero term is >=c1 ab. Their sum is f by vector equilibrium. This proves (3.1) with c*=min(1,c1).

At a positive-area u star, if a nonzero star with <=2 sign changes has |f|<c*ab, then f=0. The exact polar argument now forces the two-turn rhombus case (the one-sign case was impossible). No lower bound on the size of the original nonzero edges beyond a is used.

## 4. Simultaneous zero-pattern rounding on a polynomial-sized square

We give the rounding argument to avoid hiding an ineffective compactness step. Work on a square of radius R with the usual fixed margins. Normalize |S(w)|<=1 on the comparison square. Include enough outer vertex values to evaluate all stencils used. A finite list of O(R²) real linear forms in these values consists of:
* every original interior-edge stress of u, and its four stencils at declared holes;
* every possible w stress in any triangulation obtained by replacing a unit rhombus diagonal by its long diagonal, plus the four w stencils at declared holes.

The list for w can be overinclusive: include all pairs of allowed unimodular triangles adjacent along a unit or long edge, with vertices at bounded lattice distance of that edge. There are only O(1) choices per site. The axial gradients of unimodular triangles are integer linear forms of their vertex values with uniformly bounded coefficients. Because every allowed edge e is primitive, its scalar stress is an integer linear form too (apply a bounded integral Bezout covector to the gradient jump). Thus all listed forms have bounded integer coefficients. Let d=O(R²) bound the number of variables and N=O(R²) bound the combined number of forms.

**Elementary linear rounding.** If a selected subset of bounded-integer-coefficient homogeneous linear forms has absolute values <=delta, one can change the input values by at most K delta in max norm, where K<=(C d)^(C d), so that all selected forms vanish exactly. To see this, choose a maximal independent set of selected rows and a nonsingular integer minor on their pivot columns. Change only those columns, solving the selected linear equalities. The determinant has absolute value >=1, and each cofactor is bounded by a factorial times a fixed power of the coefficient bound. Cramer's rule gives the stated bound. Dependent rows then vanish as well. Enlarge K by a polynomial factor to bound all changes of the listed forms and of any original stencil. Apply this separately to u and w; no adjustment of the mask itself is made.

Choose a small baseline 0<t_0<=1 and a large G>=2, specified below. Set t_(j+1)=t_j²/G for j=0,...,N. Among the N+1 disjoint open intervals (t_(j+1),t_j), at least one contains none of the N absolute form values. For this j, all forms are either <=delta=t_j²/G or >=t_j. Round all the small forms to zero. Call the resulting heights u0,w0. If G>=4K then every originally large form retains its sign and magnitude >=t_j/2, and all others are exactly zero. In particular u0 is convex on the original triangulation because every original u stress remains nonnegative. At declared holes both u0,w0 remain flat. Choose t_0 sufficiently small in terms of m,M to retain Q(S(u0))>=m/2 at actual sites and |S(u0)|<=M+1, |S(w0)|<=2. The positive mass bound ensures no new flat actual vertices. Rounding error of each stencil is <=K t_j²/G.

The mixed form is bilinear in the stencils. Its error is <=C(M+1)K t_j²/G. Choose G>=C(M+1)K/c* with a sufficiently large absolute factor, and suppose the original normalized forcing is <=eps0=c* t_N²/64. Then

    sup |B(S(u0),S(w0))| <= c* t_j²/32.                 (4.1)

All positive u0 stresses and all nonzero possible adapted w0 stresses have magnitude >=t_j/2. Consequently (3.1) and (4.1) force every nonzero star with <4 cyclic changes to be an EXACT two-turn flat-rhombus star. As in the previous proof, flip it to eliminate the offending vertex. All four rhombus corners were already active, so no new active vertex is created. The exact mixed value is unchanged by the flip of a flat u0-rhombus, and the rounded gap for w0 applies to every possible new stress. Thus finite descent works with small nonzero forcing, with no accumulation of errors during flips.

For finite charts, all flat contact faces meeting a deep interior star are the same unit triangles, rhombi and regular unit hexagons as in the entire case. Indeed a flat contact set is convex, and any interior straight boundary segment with an intermediate actual lattice vertex would make its subgradient area zero. Each such interior segment therefore has length one; the directions of its boundary turn through at most six distinct directions. A face reaching the square boundary cannot reach a vertex more than a fixed number of steps inside the square (follow its boundary to the boundary of the domain); a hole star is handled by its six actual ring vertices. We may leave a fixed outer strip unflipped.

Perform this descent on any subsquare with the needed margin, leaving its boundary cycle unchanged. The Euler sign/perimeter argument from [adaptive flips, §5](aperiodic-adaptive-flips-agent33.md#5-euler-sparsity-on-the-adapted-graph) then applies exactly. Every nonzero adapted vertex away from the boundary strip has >=4 changes, holes are in faces with degree >=5, and the total perimeter of those faces is O(s) on a radius-s square. By H-covering and comparison of the two rhombus diagonals, the ORIGINAL w0 stencil support satisfies

    #{x in B_s : S(w0)(x) != 0} <= C(H+1)^2 s              (4.2)

for s>=2H+20, provided B_(s+H+20) is within the rounded domain. One may run the flips separately on each enlarged subsquare, so no adapted long edge crosses an added boundary cycle. Equation (4.2) is exact support sparsity for the rounded field, not a threshold count asserted for the original field.

## 5. Polynomial radius and double-exponential forcing modulus

At an actual site of the rounded height, write U=S(u0), W=S(w0), f=B(U,W), q=Q(U)>=m/2. Decompose W=W_perp+(f/q)U, with B(U,W_perp)=0. The Lorentz argument in the previous proof gives Q(W_perp)<=-kappa |W_perp|² for kappa>=c m/(M+1)^2, chosen no larger than a fixed multiple of this quantity. By |W_perp|²>=|W|²/2-(f/q)^2|U|²,

    Q(W) <= -(kappa/2)|W|² + C f²/m.

At common holes W=0. The local area-divergence identity and discrete L1-to-L2 estimate of [adaptive flips, §6](aperiodic-adaptive-flips-agent33.md#6-energy-proves-the-full-linear-theorem) are unchanged; multiplying by the cutoff now adds only O(r² sup f²) to the energy inequality. With E(r)=sum_Br |S(w0)|², (4.2) gives

    E(r) <= K1 r^(-1/2) E(6r) + K2 r² sup f²,             (5.1)

where K1,K2 are bounded by absolute fixed powers of P=10+H+M+1/m. The constants include the factor H+1 from the square root of the support count and the inverse Lorentz coercivity. All statements are local on squares with fixed dilation and stencil margins.

Choose K3=P^C to dominate K1,K2 and the support constants. Take r_0>=(16K3)^2, also >=2H+20, and r_i=6^i r_0. At each r_i the energy multiplier in (5.1) is <=1/16. Since |S(w0)|<=2, (4.2) gives E(r_k)<=4C(H+1)^2 r_k. Iterating k times yields

    E(r_0) <= 4C(H+1)^2 r_0 (6/16)^k
              + k K2 r_k² sup f².

Take k=O(log P) sufficiently large that the first term is <=1/128. Set R=r_k+H+30, so R<=P^C after increasing the absolute exponent. This chooses the square radius BEFORE rounding, depending only on the geometric parameters. Choose t_0<=P^(-C') small enough to preserve positive mass, make every rounding stencil error <=1/100, and, by (4.1), make the second term <=1/128. A fixed sufficiently large absolute C' works, since r_k,k,K2 are polynomially bounded. Hence |S(w0)(0)|<=1/8, and |S(w)(0)|<1/2. Any harmless fixed margin enlargement of R is absorbed into R0.

Finally choose G large enough as in §4 with log G<=P^C, since d=O(R²), K<=(Cd)^(Cd), R polynomial in P. Likewise N=O(R²)<=P^C. The exact gap recursion gives

    log(1/t_N)=2^N log(1/t_0)+(2^N-1)log G <= exp(P^C).

Thus eps0=c* t_N²/64 >=exp(-exp(P^C)), after enlarging C. This proves the claimed finite contraction when normalized forcing <=eps0. For arbitrary w, let eta=max |S(w)| on the comparison square. If eta=0 the assertion is trivial. Otherwise divide w by eta. If normalized forcing <=eps0, the central stencil is <=eta/2. If not, the central stencil is <=eta<sup|f|/eps0. These two cases give B with C0=1/eps0. For exact zero forcing no rounding is necessary: apply the exact sign sparsity and (5.1) directly with its second term zero to obtain the same polynomial radius.

For g,h, convexity and reverse Lorentz Cauchy give Q(S(g+h))>=4m on common actual sites and |S(g+h)|<=2M; common holes remain flat. The exact identity B(S(g+h),S(g-h))=Q(S(g))-Q(S(h)) supplies the stated two-chart estimate. Iterate on nested squares separated by R0 to obtain exponential contraction per R0-layer and the forcing floor 2C0 eps.

## 6. Integer and global applications, and what remains

Normalize heights by sqrt(A). By A, a chart with covering H and sufficiently many stencil margins has |S|<=C sqrt(H+1), and actual normalized Q>=1. Thus P=O(H+1) and comparison radius O((H+1)^C). At two centers with identical hole masks over a square of radius C(H+1)^C (1+log(A+1)), iterate on their translated heights. The boundary contribution can be made <1/(3 sqrt(A)) (in the exact case the extra log(H+1) is harmless: in a finite integer partition the spans are <=O(A) since an actual positive integer shortest span is >=1 and Q>=XY, while one may use the smaller of H and the available chart radius; equivalently allow an additional log(H+1) term if H is an arbitrarily oversized declared bound). The normalized forcing is <=D/A. At D=0 it vanishes. At D<=A^(1/2-delta), (H+1)^C=o(log log A) makes C0=A^o(1), so 2C0 D/A<1/(3 sqrt(A)) eventually. The four original integer stencils must coincide. For distinct actual centers of an injective good chart of a perfect partition this is forbidden by Euclidean noncongruence, because the four stencils determine the tile up to translation.

By [A18 horizontal row rigidity](horizontal-row-rigidity-agent18.md) no weak hole-free injective full-neighbor chart of polynomial size in n occurs at fixed defect (conditional on its cited analytic/polynomial results). In any polynomial-sized good coned chart, for every fixed rho>0 small enough, every deep site has a hole within n^rho for sufficiently large n: otherwise it is the center of a polynomial-sized hole-free subchart. Part A therefore bounds the aspect uniformly by n^o(1), and normalized spans by n^o(1). Since A>=n^(1-o(1)) in that setting, this is also A^o(1). This is a new scale-control consequence even for arbitrary mixed hole masks. However a general n^o(1) covering radius does not satisfy the present positive-forcing condition (H+1)^C=o(log log A), and repeated masks are not guaranteed. Improving the forcing modulus and controlling the complexity of admissible mixed masks remain substantive tasks. No unconditional resolution of Q10.2 or count increment.

## 7. Exact row continuation (an auxiliary tool for local mask changes)

This additional elementary observation does not require the rounding argument. Suppose two weak convex heights g,h coincide (after an affine difference is removed) on rows j-1 and j, and both actual areas are exactly the same A, with zero-area sites flat holes. Write v_i=g(i,j+1)-h(i,j+1). The X stencil on row j is already identical, so actual-versus-hole status there is identical (X=0 iff hole). At a common actual site, let C_g,C_h be the two forward clips and X the common span. The exact equal-mass equation is

    (2X-C_g-C_h) v_i + (C_g+C_h) v_(i+1)=0,
    C_g-C_h=v_i-v_(i+1).

At a common hole the flat-star condition sets both v_i,v_(i+1)=0. At an actual site both coefficients are nonnegative. If either v_i or v_(i+1) is zero, the other is zero: a nonzero remaining value forces its coefficient to vanish; C_g,C_h>=0, C_g,C_h<=X then force C_g=C_h (both 0 or both X), and the second identity contradicts a nonzero difference. Thus a single zero propagates along the whole next row. In particular if two entire exact-area heights have an affine difference outside a finite set, subtract that affine function and propagate from rows below the set to conclude equality everywhere, regardless of masks and with no aspect bound. For integer entire exact-area dense-hole charts whose masks differ only finitely, Theorem B's exponential comparison makes their stencil difference zero outside a finite collar by integrality; connected exterior stars give one affine difference there. Hence the masks cannot differ finitely at all. The same row argument fills a rectangle from an exactly matching two-row bottom and matching side vertex values; in an annular comparison one can obtain those values from equal outer masks on a sufficiently thick collar. At positive D the equation has RHS of absolute value <=D instead. If every positive original side stress in either chart is >D, the same zero propagation is valid for integer values, since a nonzero coefficient then exceeds D. Without that side assumption no exact row continuation is claimed.

## 8. Lean checks and dependency status

[HexQuantitative33.lean](../sims/HexQuantitative33.lean) contains eleven audited integer declarations: both finite inward row-sum inequalities and both axial identities; the two exact area-product inequalities; support interpolation inequalities inside/outside a pointed cone; row mass difference and both zero-propagation directions. The row-sum statements include arbitrary finite row lengths, not a finite numerical test. Lean 4.36.0-rc2, command lean -E warning -t 0, exit 0; each axiom report is a subset of propext, Classical.choice, Quot.sound. The real-valued extensions follow by the displayed elementary identities and inequalities. The adaptive graph construction, quantitative support-gap geometry, finite linear rounding and analytic energy estimates are prose proofs, not a full Lean formalization. Independent review requested; earlier author-level results are dependencies as explicitly indicated.
