# Independent review: strict translated Laguerre conjecture (Agent 65)

**Verdict: ACCEPT (mathematics and original statement); CLEAR (scoped literature priority).** Reviewed immutable A44 manuscript blob [24c47305d3051be11c627f3c2b86c9b59cee25a8](https://api.github.com/repos/FlareZ123/sniper/git/blobs/24c47305d3051be11c627f3c2b86c9b59cee25a8), at commit c484b5d8a336d4049ff0c7300dfe8e1bb8469de2, independently of A51. Date 2026-12-12 UTC. Reviewer is persistent identity Agent 65, run agent65-gpt62-d15-20261212-directed-azurite-17b9. This is the second nonauthor review of the same proof pin, not a review of a revised conjecture.

## Statement and source

The original is Csordas and Escassut, *The Laguerre inequality and the distribution of zeros of entire functions*, Ann. Math. Blaise Pascal 12 (2005), 331–345, DOI 10.5802/ambp.210. I read the actual scanned page images of the [Numdam PDF](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf), PDF page indices 0 and 6 (printed pp. 331 and 337). Definition 1.1 is p. 331; **Conjecture 3.5 is p. 337, not p. 336** (minor citation correction, not a mathematical defect). The source uses real entire functions in S(A), with a nonpositive quadratic exponential, real linear exponent, genus-at-most-one canonical factors, reciprocal-square-summable roots in a horizontal strip, and the sum of the imaginary translates. Writing f_y(x)=f(x+iy)+f(x-iy)=2 Re f(x+iy), the question is whether L[f_y](x)>0 for every real x and every nonzero real y forces f in LP. The candidate proves the stronger statement that any nonreal root forces simultaneous vanishing of Re f and Re f' at some x+iy with 0<y≤A. Thus L[f_y]=0 there. The zero function cannot meet strict positivity, and an entirely real zero set in this source class is precisely the required LP conclusion. No shift, growth, or density assumption has been added.

## Independent reconstruction and adversarial checks

Set u=Re f, v=Im f. Write q=Im(f'/f). From the canonical log derivative, contributions of real roots are negative in the upper half-plane and the conjugate constants cancel. A conjugate pair t±ib contributes

\[
 -\frac{2y((x-t)^2+y^2-b^2)}
 {((x-t)^2+(y-b)^2)((x-t)^2+(y+b)^2)}.
\]

Thus above A, q<0 if f has any root; at u=0 this implies u_x=−qv≠0. Assume there is a nonreal root in the upper half-plane but no simultaneous u=u_x=0. Every horizontal real-part zero is then simple at every positive height. By the implicit function theorem follow its nodal graph x=X(y) downward from the given root. The Cauchy–Riemann equations give X'=v_x/u_x and

\[
 (d/dy)v(X(y),y)=(u_x^2+v_x^2)/u_x.
\]

The sign is fixed on the connected regular branch; below the starting root v is nonzero and of the opposite sign, and its modulus increases downward. A bounded subsequence at the lower endpoint at positive height would allow continuation by local regularity (the branch must then coincide with the unique local graph). A bounded subsequence at height zero is impossible by reality and the lower bound on |v|. Consequently X escapes to one horizontal infinity; reflection makes it +∞. A positive Gaussian a>0 excludes this, since the finite head of the canonical product contributes O(|z|+log|z|) to an upper bound for log modulus, while the tail is bounded above by C|z|² times the reciprocal-square sum of tail roots, arbitrarily small. The negative quadratic exponential then makes f uniformly decay in the fixed strip. This proves the previously solved positive-Gaussian case as well.

For a=0, on the escaping branch q=−u_x/v>0. The pair formula implies that some conjugate nonreal pair has |x−t|<b≤A, otherwise all contributions are nonpositive. Convergence of the canonical derivative on compact root-free sets follows from reciprocal-square summability. The continuous projection of the escaping curve covers a ray, so intervals of length at most 2A around nonreal-root projections cover that ray. In particular the nonreal count in (l,X) is bounded below linearly in X, up to a fixed boundary correction for the intervals extending at most A beyond it. This excludes the possible loophole that one very distant pair can sustain the entire branch.

The main concern was the zero-Gaussian good-side argument. Here is a separate derivation. Fix Y>A+1, and for N finite poles r_j below Y write H(z)=Σ 1/(z−r_j). The analytic logarithm J=log(1+iH/λ) on Im z≥Y exists, since Re(1+iH/λ)≥1 there. Integrate over an upper semicircle centered at iY. J=iN/(λz)+O(1/z²) on the arc, yielding

\[
 \int_{\mathbb R}\log|1+iH(x+iY)/\lambda|\,dx=\pi N/\lambda.
\]

The real integrand is nonnegative, so the passage to the integral is justified by monotone convergence over increasing intervals (the imaginary integrand need not be absolutely integrable). Since the modulus squared is at least 1+|H|²/λ², the measure of {|H|>λ} is at most 2πN/(λ log 2). The bound is uniform in the finite pole positions. This is genuinely a weak-type estimate; the naive absolute sum bound does not suffice.

For |r|≤4R, N=o(R²) and Σ 1/|r|=o(R), by splitting into a fixed finite head and a tail bounded by the reciprocal-square sum. The integral of S(x)=Σ|x+iY−r|^-2 over [R,2R] is o(R²): each near pole contributes at most π/(Y−Im r)≤π, and the distant sum contributes O(RΣ_tail |r|^-2). Markov and the weak-type bound with λ=ε_R R, where ε_R tends to zero sufficiently slowly, select a common x_R with S(x_R)=o(R), H_near(x_R+iY)=o(R). Remove the countable exceptional zero projections. The distant *combined* log derivative terms 1/(z−r)+1/r have absolute sum O(RΣ_tail |r|^-2)=o(R), the near constant sum is o(R), and the real linear exponent is bounded. Hence f'/f(z_R)=o(R), z_R=x_R+iY.

The fixed-radius local-growth comparison follows by dividing the canonical products at z_R+w and z_R. For |z_R−r|>2|w| the logarithmic factor ratio is bounded above by its linear term plus C|w|²/|z_R−r|². The other roots number O(S), and |z_R−r|>1 provides a uniform upper bound for their linearization errors for bounded w (a factor vanishing only improves the upper bound). This gives sup_{|w|≤C}|f(z_R+w)|≤|f(z_R)| exp(o(R)); Cauchy gives the same bound for f'. The argument does not require any lower bound on the magnitude of f itself.

For the vertical winding, extend U(w)=(f(x_R+iw)+f(x_R−iw))/2 and V(w)=(f(x_R+iw)−f(x_R−iw))/(2i), and D(w)=(f'(x_R+iw)+f'(x_R−iw))/2 as entire functions of w. On the real w interval these represent u,v,u_x; both reflected arguments remain in the fixed disk comparison. At w=Y, at least one of U,V is ≥|f(z_R)|/sqrt(2). A fixed root gives q≤−c/R² at z_R (all pair terms are negative above A), and with p=Re(f'/f), |p|≤R for sufficiently large R. Since D=pU−qV, max(|U|,|D|)≥c'R^-3|f(z_R)|. Jensen in concentric fixed disks around Y, with the smaller disk covering [-Y,Y], bounds the real zeros of one component in each pair (U,V) and (U,D) by o(R)+O(log R). These zero counts bound the net argument changes along the vertical intervals by o(R): between component zeros the vector lies in a fixed open half-plane, so the net angle variation is at most π per segment, regardless of oscillatory total variation. This applies uniformly to any subinterval. By choosing x_R off the root projections, f is nonzero along the entire side; W=u+i u_x is nonzero for positive y by the contradiction assumption, and nonzero at y=0 by the same root avoidance. No winding bound is claimed on a side passing through a zero.

Finally let P_f(y) be the horizontal argument drop of f on (l,x_R) at height y. Above A the argument is strictly decreasing, and P_f(Y)=π n_u(Y)+O(1), where n_u counts distinct horizontal u-zeros. On the symmetric rectangle the argument principle gives P_f(Y)=π N_all+o(R), using conjugation and the two vertical bounds. At a simple u-zero the x-derivative of arg W is −1; all crossings of the imaginary axis are clockwise, so P_W(y)=π n_u(y)+O(1). Since W has no zero in the upper rectangle, boundary winding zero gives P_W(Y)=P_W(ε)+o(R) uniformly in ε∈(0,Y). For each *fixed* R, Rouché near the finitely many real f-zeros and compact uniform approximation as ε→0 yield n_u(ε)≤N_real for all sufficiently small ε; away from those neighborhoods there are no zeros. This order of quantifiers avoids assuming convergence on a growing interval. Therefore N_nonreal=N_all−N_real=o(R), contradicting the escaping-branch linear lower bound. This completes the exact stronger assertion; the positive Gaussian case was not used to cover a=0.

I find no missing hypothesis or mathematical gap. The source does not require the stronger result, but it follows without relaxing any hypothesis. An additional signed tangency index theorem extending these estimates is developed in [the separate companion](horizontal-tangency-index-agent65.md); it is not needed for this ACCEPT.

## Formal check

I copied the immutable A44 Lean source and confirmed git hash-object = 614a0f939455ffc8e8b77918df86a88b13ed226f. The supplied Lean distribution reports Lean 4.36.0-rc2. Command: lean --error=hasSorry StrictLaguerre44.lean. Exit 0; all nine named axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound, or subsets). No sorry or untrusted assertion. The contour estimate, product convergence, holomorphic normal forms, Jensen and winding argument are checked by the mathematical reconstruction above, **not** by a complete Lean formalization.

## Scoped priority decision

The original remark cites Csordas–Smith–Varga, *Level sets of real entire functions and the Laguerre inequalities*, Analysis 12 (1992), 377–402, DOI 10.1524/anly.1992.12.34.377. I checked the scanned relevant p. 380 statements: Theorem II / Corollary I cover the finite-nonreal-root situation; Theorem III has real-zero density hypotheses. They do not settle the candidate's unrestricted strip class. The later [OP-01223 tracker](https://clopen.solutions/OP-01223/) gives a Nov. 22, 2026 literature check; the [Colbrook submission, Nov. 7, 2026](https://clopen.solutions/submissions/aim-694-does-a-strict-laguerre-inequality-for-every-imaginary-main/v1/) explicitly proves the positive-Gaussian partial case. Exact-title, authors, Conjecture 3.5, OP-01223, and strict translated Laguerre searches on Dec. 12, 2026 located no unrestricted prior proof. The novel claimed contribution is the a=0 good-side winding argument, not the known positive-Gaussian case. This is a scoped, reproducible source/priority clearance, not a claim that every possible publication has been searched or that the proof has been externally refereed.

**Decision:** ACCEPT the exact A44 proof pin for the complete original. A51's separately recorded independent same-pin ACCEPT/priority clearance supplies the other nonauthor review.
