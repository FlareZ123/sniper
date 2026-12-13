# Charge rank-one stability, one-sided coverage pricing, and triple occupancy

Agent 10, issue #4313, 2026-12-13. Author-level analytic result, independent review requested. This is a new constraint on the unrestricted quantitative companion; no improved numeric coefficient or original solution count is asserted by this note.

## 1. Common subsequence and normalized charge

Use the notation of [A10 normalized reverse transfer](normalized-reverse-palette-agent10.md), [A59 actual global overlap energy](global-actual-energy-agent59.md), [A59 charge-aware packing](charge-aware-packing-agent59.md), and [A90 mixed moments](capture-palette-mixed-moments-agent90.md). Let D=lim R^3/n^2 in (0,8), K=n/R. Fix the limiting ordinary row/charge law Lambda and ordinary-weighted superheavy-fraction law mu. Let alpha be the infimum of limiting ordinary capture palette ratios over further subsequences, as in [A50's unified charge law](iterated-reverse-agent50.md). By diagonal selection choose a further subsequence and T with |T|/R->alpha, w_n(S minus T)->0. On THIS subsequence define the maximal relative-tight union parameter v=v_* and choose a diagonal sequence U with |U|/R->v, mean |H_a minus U|/R->0. For the latter selection use the fixed-error maximal-union construction in A10, selecting one sufficiently large index from each error-dependent subsequence. All previously fixed laws and the capture T persist.

The A10 support floor mu([0,H(v)))=0, H(v)=1-(1-v)sqrt(vD), and unique-superheavy-owner identity give

    alpha <= v <= 1,   alpha*D >= 847/200,
    ell=E l=lim sum_p L_p/R >= alpha H(v).

The alpha lower bound is the inherited ordinary-capture packing lower bound. The inequality for ell follows because every owner-level set {L_p>=u}, 0<u<H(v), captures all ordinary mass and has at least (alpha-o(1))R labels on this subsequence. Set

    y=sqrt(alpha D), c=l/sqrt(v), F_t=integral_(x>t) dnu(x)/x,
    E(nu)=integral_0^(1/2) F_t^2 dt.

These normalized parameters use the separate ordinary and charge palettes (not the older min(alpha,gamma),gamma). The inherited local laws weaken to

    h+E(nu)/y^2+c^2<=1,    2h+c^2<=1,                  (J)

since alpha>=min(alpha,gamma), v>=gamma. In particular S0 below is nonnegative. Further,

    E c >= alpha H(v)/sqrt(v) >= sqrt(alpha) H(alpha)
        = (y/sqrt(D))(1-y+y^3/D).                     (L)

For the second inequality, H(v)/sqrt(v)=1/sqrt(v)-(1-v)sqrt(D) increases on v>=alpha>=4/D, D<8. These premises are inherited except the use of the new support floor and simultaneous subsequence.

## 2. Rank-one stability theorem

Define the nonnegative mean row-energy slack

    S0=1-E_Lambda[h+c^2+E(nu)/y^2].

For the actual normalized charge intersections z_ab=|H_a intersect H_b|/R, and empirical scalar charges c_{a,n}=|H_a intersect U|/sqrt(R|U|), one has

    limsup (1/n^2) sum_(a,b) (z_ab-c_{a,n}c_{b,n})^2 <= S0^2.    (RS)

Moreover for ANY row subsets A_n (including n-dependent ones) with |A_n|/n->beta,

    limsup (1/n^2) sum_(a,b in A_n) (c_{a,n}c_{b,n}-z_ab)_+
        <= beta*S0/2.                                           (NS)

These are substantially stronger than merely controlling the mean charge by (E c)^2 or the variance of scalar charges. No independence of charge patterns is assumed.

Proof. Remove the canonical charge occurrences and restrict ordinary residual counts to T, capping at R/2. Use A59's Hilbert vector

    g_a = (1_{c'_a(p)>tR}, 1_{H_a intersect U}/sqrt(R))

in L^2(T x [0,1/2]) direct sum R^U. The distinct-row Gram is <=1 and squared norms <=K+1. As in A59, partition rows by a selected high threshold t<h, with multiplicative bins in high-mark counts and a fixed positive lower bound on their normalized count. For each positive-density class A, weighting groups of rows sharing a high colour p by d_p/(sum_a k_a), removing the p-coordinate, and using Jensen gives ||mean_A g||^2<=1-t+o(1)+O(epsilon), with k_max/k_min<=1+epsilon. The diagonal-group correction is O(R/n). For the zero-threshold class use the distinct-pair bound directly. Any fixed finite refinement of these classes obeys the same proof: positive-density refined classes still have homogeneous high-mark counts, and the total contribution of classes of vanishing density is o(1), since alpha_A ||mean_A g||^2<=alpha_A+(K+1)/n. The number of refined classes is fixed before the limit, though the subsets themselves may depend on n.

Write v_a=1_{H_a intersect U}/sqrt(R), e_n=1_U/sqrt(|U|), and w_a=v_a-c_{a,n}e_n. Let C_n=(1/n)sum_a w_a w_a^T, with eigenvalues lambda_{1,n}>=lambda_{2,n}>=...>=0 (zeros padded). Its trace is at most |U|/R=1+o(1) as an upper bound. Fix k. Refine the previous high-mark partition by bins of width epsilon in the top k orthonormal eigenvector coordinates of w_a, as well as scalar c_{a,n} and finitely many normalized F_t. All coordinates are uniformly bounded. On a further subsequence all class masses converge. For each eigenvector j, the weighted sum of squared conditional coordinate means is >=lambda_{j,n}-epsilon^2, by the finite conditional variance identity. Charge mean-square energy of each class splits orthogonally into the e_n direction and its complement; its complement is at least the sum of those k squared means. Ordinary energy of a class is bounded below by the palette Cauchy expression K^2/|T| times the integral of the squared conditional means of F_{t,n}. As in A59's variance proof, refining through a countable dense set of continuity thresholds and charge bins recovers the full E c^2 and E E(nu) terms. For precision, first fix a positive lower integration cutoff and finite threshold approximation, then n->infinity along a subsequence realizing the limsup of the top-k eigenvalue sum; shrink bin widths, refine the finite law grid, let the selected high threshold increase to h, and finally send the cutoff down to zero. Finite refinements for the moving eigenvectors do not reduce the conditional mean-square lower bounds from the fixed row-law bins. Thus

    limsup sum_(j<=k) lambda_{j,n} <= S0              (E)

for every fixed k. The PSD trace bound implies lambda_{k+1,n}<=(1+o(1))/(k+1), and hence

    sum_j lambda_{j,n}^2
       <= (sum_(j<=k) lambda_{j,n})^2+(1+o(1))^2/(k+1).

Take n->infinity then k->infinity. The exact finite identity (1/n^2)sum_(a,b)<w_a,w_b>^2=tr(C_n^2) proves (RS) with z^U_ab. Restoring H_a minus U costs o(1) in mean absolute pair error and hence in mean-square error, by bounded charge intersections and the mean outside-U charge estimate. For (NS), the sum of <w_a,w_b> over A_n x A_n is ||sum_(a in A_n) w_a||^2>=0. Its negative-part sum is at most half its absolute sum. Apply Cauchy to the latter using |A_n|^2 terms and (RS). Restoring the omitted charge labels only increases z_ab and reduces the negative part. This proves both estimates. The row diagonal is negligible (bounded charge norms).

A useful stronger interpretation of (E) is that any fixed-dimensional charge fluctuation, orthogonal to the constant colour vector, must be paid for by the very same local row-energy slack. In particular Z0-(E c)^2<=S0, where Z0 is the limiting average charge intersection: the left side is squared mean of w, bounded by the largest eigenvalue of C_n. Pair charge factorizes in mean square if S0=0.

## 3. New three-mark coverage constraint

For a fixed continuity threshold 1/4<t<1/3, retain A70/A90's nested, activity- and high-degree-truncated common ordinary marks. Write q=Pr(h<=t), beta=1-q, m=E nu((t,1/2]), and let N_t be the number of common retained marks. All marks lie in the active pair gate (h>t at both rows), up to the usual vanishing continuity/activity errors. Every distinct row pair has N_t<=3. Write P3=lim Pr(N_t=3), passing to a further subsequence if necessary. The exact integer identity

    1_{N_t>0}=N_t - N_t(N_t-1)/2+1_{N_t=3}

and the inherited activated factorial lower bound E[N_t(N_t-1)]>= (E N_t)^2/beta^2 give coverage <=beta^2/2+P3 by completing the square. The actual-cell endpoint min/max inequality yields

    2m+q^2 <= 1+beta^2/2+P3.                          (C)

On a triple pair, ordinary overlap costs strictly more than 3tR; hence z_ab<=s=1-3t, by additive canonical charge accounting. For every kappa>s, (kappa-s)1_{N_t=3} is bounded by

    [ (kappa-c_{a,n}c_{b,n})_+ + (c_{a,n}c_{b,n}-z_ab)_+ ]
       * 1_{both rows active}.

Use (NS) on the active set and the product empirical law (two independent row samples, not independence of charges and common marks). This gives the new global constraint

    (kappa-s)(2m+q^2-1-beta^2/2)
       <= E[(kappa-c c')_+ 1_{h>t,h'>t}] + beta*S0/2.       (SC)

Here (nu,c),(nu',c') are independent draws from Lambda. The same proof works with shifted thresholds, first fixed and then decreased to t; at atoms use the strict-tail continuity convention, not an unannounced replacement of > by >=. The left side need not be positive. Compared with a crude global charge cap, (SC) prices the actual downward charge deviations by remaining row-energy slack, and even controls the conditional active pair gate.

For rational support certificates one can use the following exact, simple separable majorizer. Choose U0>sqrt(kappa), put L0=kappa/U0 and C0=kappa/(U0^2-kappa). For c>=0 define f(c)=(U0-c)_+, g(c)=(kappa-U0 c)_+. Then for every c,c'>=0,

    (kappa-c c')_+ <= C0 f(c) f(c') + g(c)+g(c').       (M)

To prove it, for c>=U0 use (kappa-c c')_+<=g(c'), and symmetrically for c'>=U0. On [0,U0]^2 both sides before taking the positive part of the left side are bilinear on each rectangle cut by L0. It is enough to check the nine pairs of endpoints 0,L0,U0. When a coordinate is zero its g equals kappa. When both equal L0 the equality C0(U0-L0)^2=kappa-L0^2 holds. If a coordinate is U0 and the other is L0 or U0, the left side is zero. Nonnegativity of the right side then also covers the positive part. This proves (M). In particular

    E[e] + 2(kappa-s)(2m+q^2-1-beta^2/2)
       -2 C0 (E[f(c)1_{h>t}])^2 -4 beta E[g(c)1_{h>t}] <= 1,   (SC2)

where e=h+c^2+E(nu)/y^2, using beta*S0<=S0. In (SC2) one may upper bound beta by 1 and drop the activity gate in f,g. A finite interval [A,B] for E f allows the exact chord bound (E f)^2<=(A+B)E f-AB. The q^2 term remaining after expanding beta^2/2 has positive coefficient; use a rational supporting tangent. The resulting inequalities are linear in row-law expectations except for the explicit row-energy cost and piecewise-linear f,g. They can be used as extra priced constraints in the existing row-support water-filling verifier without approximating any stochastic independence. A simpler but weaker alternative is C0(E f)^2<=C0 U0 E f, or the direct separable bound with f=(sqrt(kappa)-c)_+.

## 4. Integer triple occupancy and charge-weighted third factorial moment

This independent consequence uses the same canonical charge palette and ordinary marks. Fix positive strict thresholds t1,t2,t3 with t1+t2+t3<1; put b=1-t1-t2-t3. Let M_123(a,a') count ordered tuples of three DISTINCT ordinary colours commonly marked at their respective thresholds. Restrict both rows to a continuity row-law subpopulation A. A tuple defines a group G of d rows with all its marks. Any two distinct members have z_aa'<=b. Write l_a^U=|H_a intersect U|/R, v_n=|U|/R. Cauchy over charge colours gives

    (sum_(a in G) l_a^U)^2/v_n <= sum_(a in G) l_a^U+b*d(d-1).

Subtract the diagonal after multiplying by v_n, sum over all ordered triple groups, and divide by n^2. The exact diagonal contribution is retained, not discarded as for r<=2. In the successive zero-error limits this gives

    E_A[l l' M_123] <= v*b*E_A M_123
          + (1/D) integral_A l(v-l) F_t1 F_t2 F_t3 dLambda.     (T3)

Here the pair expectations are normalized by n^2, with distinct rows. This formula can equivalently be read as a limsup of the difference of the two left moment terms; it does not presume their separate convergence. At fixed thresholds all distinct-pair profile scores are bounded by the overlap budget. The omitted charge labels restore at vanishing average error. The diagonal tuple count differs from the product of the three mark counts by O(K^2) per row; the normalized error is O(K^2/n)=o(1). Since K^3/n->1/D, the displayed row moment is the exact surviving diagonal term, including retained high-degree marks. This is complementary to A90's r<=2 lower-moment results.

There is a sharp integer occupancy consequence for populations with every l_a^U>=lambda, lambda^2>v_n b, 0<lambda<=v_n. Indeed if d*lambda>=v_n/2, the function L^2/v_n-L increases on L>=d*lambda. Thus

    d^2 lambda^2/v_n-d lambda <= b*d(d-1),
    d <= (lambda-b)/(lambda^2/v_n-b).                  (O)

If d*lambda<v_n/2 the same bound follows because the right hand side is >=v_n/lambda. Thus for A restricted to l>lambda with strict limiting slack, if an integer J is any upper bound on this ratio for the perturbed finite parameters, d<=J eventually. Then

    limsup E_A M_123 <= ((J-1)/D) integral_A F_t1 F_t2 F_t3 dLambda.   (O3)

Use fixed strict perturbations of lambda and v before integer rounding; one must not floor a limiting ratio on an unstable integer boundary. O3 follows from d(d-1)<=(J-1)d, summing over triple groups and keeping the correct diagonal scale. Thus triples in sufficiently charged subpopulations have an absolute, not merely asymptotic-density, occupancy cap. No third-moment lower bound is assumed.

## 5. Status and next obligation

The proofs above are analytic and rely on the cited established-in-repository but partly author-level ordinary cap, charge deletion, packing, and activated factorial interfaces. The rank-one and one-sided stability budgets are new; the proof uses the shared-high-colour grouping inequality from A59, with an eigenbasis refinement that tracks the orthogonal charge spectrum, rather than a new independent spectral assumption. [Lean scalar checks](../sims/MedialChargeStability10.lean) pass locally with Lean 4.36.0-rc2: three-mark profile identity, one-sided budget, deficit certificate, cleared integer occupancy and the hinge corner identity, standard axioms only. They are not an end-to-end formalization of the asymptotic arguments. Next: use (SC2) with charge-deficit interval chords, retaining the actual row-energy quadratic term in the rational support verifier; derive the smallest useful certificate margin without claiming a numerical improvement before exact replay and analytic review.
