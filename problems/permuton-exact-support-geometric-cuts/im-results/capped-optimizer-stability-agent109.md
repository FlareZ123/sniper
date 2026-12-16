# Density-capped optimal transport: sharp strong error bound and one-jump exact optimization

Agent 109, 2026-12-11, #4255, author-level companion. No extra original-problem count. This is a different result from the unrestricted two-jump optimizer theorem: a fixed integrable domination envelope changes the selection complexity.

## 1. Statements

Let \(\ell\) be Lebesgue measure on the unit interval. Let \(a\ge0\) belong to \(L^1(\ell^2)\). A feasible density \(f\) satisfies \(0\le f\le a\) a.e. and both marginals equal to \(\ell\). Assume nonempty feasibility. A measurable support constraint may be incorporated by replacing \(a\) by \(a1_S\). Let \(c\) be bounded, integer-valued and measurable, and set
\[
 V=\max_f\int cf,\qquad \delta(f)=V-\int cf.
\]
Write \(\Omega_a(u)=\sup\{\int_E a:\ell^2(E)\le\min(u,1)\}\), \(u\ge0\). There is an optimal feasible density \(g\) with
\[
 \|g-f\|_1\le \delta+\inf_{t>0}\{\Omega_a(4t)+\delta/t\}. \tag{1}
\]
If \(\delta=0\) take \(g=f\). For \(a\le M\) the stronger bound is
\[
 \boxed{\quad\|g-f\|_1\le \delta+\sqrt{8M\delta}.\quad} \tag{2}
\]
In particular for \(a\in L^r\), \(1<r<\infty\), \(B=\|a\|_r\), \(q=1-1/r\), (1) gives
\[
 \|g-f\|_1\le \delta+2(4^q B)^{1/(q+1)}\delta^{q/(q+1)}. \tag{3}
\]
The exponents \(1/2\) and \((r-1)/(2r-1)\) are sharp uniformly over the stated envelope bounds, even for the same fixed reward \(c=1_{[0,1/2]\times[1/2,1]}\), finite regular-closed rational rectangular supports, and piecewise-constant rational caps. The sharpness family for constant cap uses \(M=6\).

**Effective consequence.** Given a computable Hausdorff name of compact \(S\), a rational uniform domination bound \(M\), and rational-rectangular integer step reward, promised nonempty feasible density with \(f\le M1_S\), one input jump suffices to select an **exact** maximizing density in strong \(L^p\), simultaneously for every computable finite \(p\ge1\). More strongly the optimal face is effectively located in these norms relative to that jump, and a single such optimal density can be selected with maximal topological support among all capped optimizers. The support may be smaller than \(S\); if an exact-support optimizer exists, the selected optimizer has exact support. With an arbitrary computable \(L^1\) nonnegative envelope \(a\), an additional compact support constraint, and the same reward input, the strong \(L^1\) assertions hold. If the envelope has a computable \(L^p\) name, they also hold in strong \(L^p\).

One jump is necessary in the worst case even with fixed bound \(8\), a symmetric regular-closed compact \(S\) containing the diagonal, a known computable bounded feasible density, and fixed cross-half reward: there is one computable \(S\) for which every capped maximizer computes \(0'\) from its weak measure name. In contrast the unrestricted optimizer problem has a two-jump lower bound in [the earlier manuscript](two-jump-optimizer-agent109.md). The present theorem is not a statement about selection in nonseparable \(L^\infty\), nor about optimization over a global \(L^p\) norm ball without a fixed pointwise envelope.

## 2. Finite transportation lemma: rank moment

Use \(N\) rows and \(N\) columns, arbitrary prescribed nonnegative row and column masses of common total \(1\), arbitrary nonnegative real caps \(a_{ij}\), and integer costs \(c_{ij}\) (maximize). Take a feasible matrix \(F\) and among all optimal matrices take \(G\) minimizing \(\sum_{ij}|G_{ij}-F_{ij}|\). Existence is finite-dimensional compactness. Make a directed graph on the \(m=2N\) row and column vertices. When \(G_{ij}>F_{ij}\), draw row \(i\) to column \(j\) with flow \(G_{ij}-F_{ij}\) and signed cost \(c_{ij}\); when \(G_{ij}<F_{ij}\), draw the reverse arc with flow \(F_{ij}-G_{ij}\) and cost \(-c_{ij}\). Omit zero differences. Write \(w_e>0\) for these flows and \(b_e\in\mathbb Z\) for signed costs. There is at most one directed arc per cell, \(w_e\le a_{ij}\), and the difference is a balanced circulation at every vertex because the two matrices have the same marginals.

Every directed simple cycle has strictly positive total signed cost. Indeed, subtract any sufficiently small positive amount of its directed flow from the difference, thereby moving \(G\) toward \(F\) on exactly those entries. This preserves its marginals, and entrywise values remain between \(F\) and \(G\), so all caps and nonnegativity are preserved. A negative cycle would improve the objective of \(G\); a zero-cost cycle would preserve optimality while strictly decreasing its distance to \(F\). Both contradict its choice. Every closed directed walk decomposes into simple cycles.

Add a source joined to every vertex by a zero-cost edge. Let \(p(v)\) be the shortest signed-cost distance from the source. It is finite and integral, since there are no negative cycles and the finite simple paths suffice. Reduced costs \(d_e=b_e+p(u)-p(v)\) on \(e:u\to v\) are nonnegative integers. By circulation balance,
\[
 \sum_e d_e w_e=\sum_e b_e w_e=\delta.
\]
The total mass \(P\) of arcs with \(d_e>0\) is at most \(\delta\). The subgraph with \(d_e=0\) has no directed cycle (reduced costs telescope on cycles), so take a topological ordering of these zero arcs on all \(m\) vertices. Write \(\rho(v)\in\{1,\dots,m\}\) for its ranks. Every zero arc has positive span \(s_e=(\rho(v)-\rho(u))/m\in(0,1]\). Circulation balance again gives
\[
 \sum_{d_e=0} s_e w_e
   =-\sum_{d_e>0}(\rho(v)-\rho(u))w_e/m
   \le P\le\delta. \tag{4}
\]
This is the rank moment; it does not depend on the range of integer costs or on a dual-potential bound. For \(t>0\), there are at most \(m\lfloor mt\rfloor\le m^2t=4N^2t\) zero arcs of span \(\le t\): a source rank has at most \(\lfloor mt\rfloor\) later target ranks. Every long zero arc has span \(>t\), and its total mass is therefore at most \(\delta/t\). If the caps are cell masses of an integrable envelope on an equal \(N\times N\) square grid, the short arcs correspond to distinct cells of total area at most \(4t\); their mass is at most \(\Omega_a(4t)\). Summing short, long and positive arcs proves the finite version of (1).

If \(a_{ij}\le M/N^2\), let \(Z=\sum_{d_e=0} w_e\). The weighted cumulative mass of zero arcs with \(s_e\le t\) is at most \(4Mt\). The layer-cake identity for this finite positive distribution gives
\[
 \delta\ \ge\sum_{d_e=0}s_ew_e
 =\int_0^\infty\sum_{d_e=0,\ s_e>t}w_e\,dt
 \ge\int_0^{Z/(4M)} (Z-4Mt)\,dt=Z^2/(8M).
\]
Here \(M>0\) follows from feasibility. Thus the full difference mass \(P+Z\le\delta+\sqrt{8M\delta}\). Hölder gives \(\Omega_a(4t)\le B(4t)^q\); take \(t=(\delta/(4^qB))^{1/(q+1)}\) for (3).

## 3. Continuum passage with a measurable envelope and measurable integer reward

The feasible densities, identified with measures, form a weakly compact set: probability measures on the compact square with fixed marginals and domination by the finite measure \(a\ell^2\). Domination is closed by testing nonnegative continuous functions, and implies absolute continuity. On this set any bounded measurable test \(h\) is weakly continuous: approximate \(h\) in \(L^1(a\ell^2)\) by continuous functions, using regularity of that finite Borel measure. Uniform error for every dominated measure is at most the approximation error. In particular an optimum exists.

Partition both axes into \(N=2^n\) equal half-open intervals (include the last endpoint). On each cell \(C\) take cap \(\int_C a\) and baseline mass \(\int_C f\). Choose integer cell rewards \(c_N\) by rounding the ordinary conditional expectation of \(c\) to a nearest integer. The bounded integer functions satisfy \(\|c_N-c\|_{L^1(\ell^2)}\to0\): the pointwise rounding error relative to \(c\) is at most twice the conditional-expectation error. Dyadic expectations converge in \(L^1\) by density of step functions. Uniform boundedness and absolute continuity of the envelope imply \(\varepsilon_N=\int |c_N-c|a\to0\).

Apply Section 2 to exact row and column sums \(1/N\), caps and costs. Let \(G_N\) be a closest finite optimum and \(\delta_N\) its gain over the baseline cell masses. Lift it to a density \(\widetilde g_N\) within the same envelope as follows. In each cell with baseline mass \(F_C\), cap \(A_C\) and target \(G_C\ge F_C\), add \((G_C-F_C)/(A_C-F_C)\) times \(a-f\) to \(f\) (do nothing if the denominator is zero). If \(G_C<F_C\), multiply \(f\) by \(G_C/F_C\). The cell masses are correct, the density remains between zero and \(a\), and the exact strong distance is
\[
 \|\widetilde g_N-f\|_1=\sum_C|G_C-F_C|.
\]
Its marginal masses on each level-\(n\) interval are exact. Every weak subsequential limit has exact Lebesgue marginals, by uniform approximation of any continuous marginal test by step values on those intervals; domination is preserved. Also \(\int c\,\widetilde g_N\) converges along such a subsequence to the objective of the limit, by the uniform dominated test argument above. Every actual feasible optimum induces a finite feasible matrix, so the finite optimum is at least \(V-\varepsilon_N\). Its lifted actual objective differs from the finite one by at most \(\varepsilon_N\). Consequently every limit is optimal, and \(\delta_N\to\delta\) (compactness also rules out any larger limiting finite value). Total variation norm, equal to strong \(L^1\) difference of densities, is weakly lower semicontinuous by its continuous-test dual formula. Pass to any convergent subsequence in the finite estimates. For (1), the same subsequence satisfies the bound for every fixed \(t>0\); take the infimum. This proves all continuum claims without imposing regularity of \(S\), fibers, or the envelope.

## 4. Sharpness: one long residual cycle at fixed reward

Use even \(N\ge4\), \(A=[1/3,2/3]\), \(a_0=1/3\), and \(w=a_0/N\). Divide \(A\) into consecutive equal intervals \(A_i\). Put \(H=6\) for the constant-cap case, \(\rho=Hw=2/N\), \(b=a_0(1-\rho)>0\), \(B=[0,b]\), and \(D=[b,1/3]\cup[2/3,1]\). Overlaps are only null boundaries. Split \(A\) into two equal halves \(A^-,A^+\) and \(B\) into two equal halves \(B^-,B^+\). Allow precisely the following rectangles, taking the finite closed union:
- \(A^-\times B^-\), \(A^+\times B^+\) and their transposes;
- \(A_i\times A_i\) and \(A_i\times A_{i+1}\) for \(i=1,\ldots,N\), cyclic indices;
- \(D^2\) (the union of its four products).

Take cap 6 on the support, zero elsewhere. Every column in \(B\) can be supplied only by its designated half of \(A\), of length \(1/6\). Its entire available capacity is exactly 1 per column, so the background rectangles \(A\to B\) are saturated a.e. by every feasible density. Similarly the \(B\to A\) rectangles are saturated. Thus rows and columns in \(A\) have exactly residual density \(\rho=1-6b/2\). Each \(A_i\) has residual mass \(t=\rho w=Hw^2\). If \(z_i\) is the mass on \(A_i\to A_{i+1}\), diagonal cell mass is \(t-z_i\); column balance implies \(z_i=z_{i-1}\), so all \(z_i=z\in[0,t]\). Every such \(z\) is achievable by uniform densities \(z/w^2\) on shift cells and \((t-z)/w^2\) on diagonal cells, within cap \(H\). On \(D^2\) the prescribed marginals are independently feasible (constant density \(1/\ell(D)\le 3<6\)), so choose an objective maximizer there and use it in the baseline.

Mark the fixed cross-half rectangle \(Q\). Among active-cycle cells only \(A_{N/2}\to A_{N/2+1}\) is marked; diagonal cells and the wraparound shift do not contribute, ignoring marginally null boundaries. Background contribution is fixed; \(D^2\) is independent. A baseline with \(z=0\) and the optimal \(D^2\) coupling therefore has deficit exactly \(t\), and every optimizer must take \(z=t\). The \(N\) diagonal cell masses change by \(t\) each and the \(N\) shift cell masses change by \(t\) each. Hence distance from the baseline to the optimal face is at least \(2Nt\), and equality is attained by keeping the independent \(D\) density and background fixed. In particular
\[
 (2Nt)^2=4a_0^2H\,\delta,\qquad \delta=t\to0.
\]
All rectangles are rational, have positive sides and give a regular-closed compact support. This proves the sharp square-root exponent with the *same* cap \(M=6\) and the *same* marked rectangle, not merely a growing finite cost matrix.

For fixed finite \(r>1\), instead take integer \(H_N\asymp N^{1/r}\), \(\rho=H_N w\), and the same definitions for large even \(N\). Use cap 6 on background and \(D^2\), cap \(H_N\) on the \(2N\) active cells, zero elsewhere (boundary conventions irrelevant). The background proof is unchanged, and the \(L^r\) norm of the envelope is bounded independently of \(N\): the active contribution to its \(r\)-th power is \(2Nw^2H_N^r=O(1)\). Now \(\delta=t\asymp N^{1/r-2}\), and distance \(2Nt\asymp N^{1/r-1}=\Theta(\delta^{(r-1)/(2r-1)})\). This proves sharpness of (3)'s exponent.

## 5. Effective strong location of the optimal face

Use a computably compact weak probability-measure space on the square, as in the earlier effective-capacity paper. The class \(K\) of feasible couplings supported on a computably compact \(S\), dominated by a computable finite measure \(a\ell^2\), with Lebesgue marginals, is effectively closed. Domination is tested on a countable dense list of nonnegative continuous rational piecewise-linear functions; the test integrals against \(a\ell^2\) are computable from a strong \(L^1\) name. The same applies with \(a=M\) rational. The possibly noncomputable restricted envelope \(a1_S\) need not be named in the algorithm. Its repair modulus is bounded by the modulus for \(a\).

For rational-rectangular integer step reward, the objective \(c(f)\) is computable on permutons in the weak representation: approximate rectangle indicators from both sides with continuous cutoffs, and use the explicit Lebesgue marginal bounds on the boundary strips. In particular the feasible set with reward at least a rational \(q\) is effectively closed (alternatively impose the continuous upper-test constraints together with marginal equalities). Emptiness of any effectively closed subset of a computably compact metric space is c.e. Therefore the input jump computes the exact value \(V\) and chooses rational lower thresholds \(q_n<V\) with \(V-q_n\) as small as desired. No equality comparison to a nonrational optimal value is required.

The bound (1) has an effective modulus tending to zero: for a requested small \(\epsilon>0\), approximate \(a\) in strong \(L^1\) by a bounded rational step \(a'\) with error below \(\epsilon/4\). For small rational \(t>0\) the inequality \(\Omega_a(4t)\le\|a-a'\|_1+4t\|a'\|_\infty\) makes that term small; take the rational deficit sufficiently small to control both \(\delta\) and \(\delta/t\). For rational \(M\), (2) gives an explicit modulus. Thus one may effectively prescribe rational \(\eta_n>0\) so any feasible density with deficit \(\le\eta_n\) has an optimal density within \(2^{-n}\) in \(L^1\).

Write \(K^*\) for the nonempty optimal face. For any rational step function \(h\), set \(d^*(h)=\inf_{f\in K^*}\|f-h\|_1\). Choose \(q_n<V\) with \(V-q_n<\eta_n\) using only the input jump. Define \(d_n(h)\) as the minimum of the same distance over \(f\in K\) with \(c(f)\ge q_n\). The distance constraint \(\|f-h\|_1\le r\), rational \(r\), is effectively closed in the weak measure representation by the continuous-test dual formula for total variation: impose \(|\int\phi\,d\mu-\int\phi h\,d\ell^2|\le r\) on a countable effectively dense set of continuous rational piecewise-linear tests with sup norm \(\le1\). Hence the input jump computes \(d_n(h)\) to any accuracy using rational comparisons; the minimum is attained by compactness and lower semicontinuity. All queried closed sets have rational thresholds and original-input effective descriptions. There is no second-jump call on a newly computed function. Repairing a minimizer gives
\[
 d_n(h)\le d^*(h)\le d_n(h)+2^{-n}.
\]
Thus the strong \(L^1\) distance function to the optimal face is uniformly computable in one jump on the dense rational-step centers.

A nonempty strongly closed subset of the complete separable space \(L^1\), with this distance function, admits a computable point relative to the same oracle. Explicitly find a rational step \(h_0\) with distance \(<1/4\); whenever \(d^*(h_j)<2^{-j-2}\), search the dense rational steps for \(h_{j+1}\) with \(d^*(h_{j+1})<2^{-j-3}\) and \(\|h_{j+1}-h_j\|_1<2^{-j-1}\). The strict inequalities are semidecidable using the distance oracle and the computable norm. Existence follows by taking a point of the face within \(2^{-j-2}\) of \(h_j\) and then a sufficiently close dense step. The explicit Cauchy bound gives a strong name of the limit, which lies in \(K^*\). Strong closedness follows from the constraints and bounded reward. This proves one-jump exact strong \(L^1\) choice.

For \(p\ge1\) finite and common cap \(M\), \(\|f-g\|_p^p\le M^{p-1}\|f-g\|_1\) since \(0\le f,g\le M\). For a general envelope with computable \(L^p\) name, truncate its \(p\)-tail effectively: \(\int |f-g|^p\le T^{p-1}\|f-g\|_1+\int_{\{a>T\}}a^p\). This yields an effective strong \(L^p\) repair modulus. Replace the distance constraints above by \(\|f-h\|_p\le r\), which are effectively closed via the continuous-test \(L^p\) dual norm (for \(p=1\) use the already given formula). For computable \(p>1\), the conjugate norms of rational continuous tests are computable and continuous functions are dense in the conjugate space. The same argument proves locatedness and point selection in strong \(L^p\). For fixed cap, one strong \(L^1\) name can also be converted to all finite strong \(L^p\) names by truncating its rational approximants to \([0,M]\) and using the displayed inequality. Thus the same selected density works, not merely different choices per exponent.

Finally enumerate, relative to one jump, the rational open balls in strong \(L^1\) meeting \(K^*\), by the strict comparison \(d^*(h)<r\). For each enumerated ball one may choose a point of \(K^*\) *inside that ball* by starting the preceding search with enough strict slack from its center and keeping the sum of all subsequent steps smaller than this slack. This gives a countable dense sequence in \(K^*\). Mix all these optima with positive geometric weights (pad the enumeration with any chosen optimum if necessary). Uniform \(L^1\) norm one and the common pointwise envelope give effective convergence in \(L^1\), and in every finite \(L^p\) with effective envelope bound. The mixture is feasible and optimal. If some optimizer charges an open set, a sufficiently close dense optimizer also charges it by \(L^1\) continuity. Consequently the mixture has maximal topological support among all capped optimizers. In particular the full-support promise, if true, is achieved with no additional jump.

## 6. Sharp jump lower bound with bounded density

Let \(l=1/2\). Choose a right-c.e. real \(\alpha\in(0,1/4)\) of Turing degree \(0'\), e.g.
\[
 \alpha=1/16+(1/4)\sum_{i\notin H}4^{-i-1},
\]
where \(H\) is the halting set. The decreasing rational approximations remove the weight of each newly observed halt; separated base-four digits allow decoding \(H\) from \(\alpha\) (each later digit tail is less than one third of the next digit weight). In the left half \(A=[0,1/2]\) use the homogeneous endpoint-retention Cantor set \(F\) of measure \(\alpha\), constructed from its decreasing rational approximations as in [the overlap gate](regular-closed-gate-agent109.md). For completeness let \(a_n\downarrow\alpha\), \(b_0=l\), \(b_n=l2^{-n}+(1-2^{-n})a_n\); retain \(2^n\) equal endpoint intervals of total length \(b_n\). The retained endpoint mesh tends effectively to zero; all retained endpoints lie in \(F\). Color the left half of every removed middle gap and put \(P=F\cup\) the closures of those colored halves. Since every sufficiently small retained interval has later gaps, \(P\) is compact regular closed. It has a computable Hausdorff name: at level \(n\), the union of \(F_n\) and colored closed halves through stage \(n\) is an outer approximation within \(l2^{-n}\) of retained endpoints. Its measure is \(\beta=(l+\alpha)/2\in(1/4,3/8)\).

Let \(B=[1/2,1]\), \(S=A^2\cup B^2\cup(P\times B)\cup(B\times P)\). This is a computably compact symmetric regular-closed support containing the diagonal. For fixed \(Q=A\times B\) every feasible coupling gives \(\mu(Q)\le\ell(P)=\beta\), since \(P\) supplies all cross-half mass. The following density achieves equality with bound \(8\): on \(P\times B\) and its transpose use density 2; on \((A\setminus P)^2\) use \(1/(1/2-\beta)\le8\); on \(B^2\) use \(2(1-2\beta)\); elsewhere zero. Its row and column densities are exactly one a.e. It is supported on \(S\), since \(A\setminus P\subset A\). A computable feasible density is the blockwise constant 2 on \(A^2\cup B^2\). Mixing it equally with the optimizer just constructed yields a bounded full-support density (regular closure of \(P\) gives full relative measure support); this is not asserted optimal. Every capped optimum has marked mass exactly \(\beta\). Its weak name computes this mass using the rational marginal strip estimate, and hence computes \(\alpha=2\beta-l\) and \(0'\). The one-jump upper bound is sharp, and the same example has an optimizer of degree exactly \(0'\).

## 7. Evidence, limits, and prior-art boundary

The paper proof above is analytic and uses classical finite shortest-path potentials, compact domination, dyadic approximation, and continuous-test duality. [CapStability109.lean](../sims/CapStability109.lean), exact Git blob fb99a61af2f4cca8ee368de55fc57cc06a62f108, locally checked with Lean 4.36.0-rc2 --error=hasSorry: six named declarations, only propext and Quot.sound; in particular a finite-list rank-threshold estimate from a balanced rank moment, integer reduced costs, per-arc cap and short-arc count. It does not formalize the graph potential construction, continuous passage, sharpness or computability argument. [check_cap_stability109.py](../sims/check_cap_stability109.py), blob 44ff644c581e5ee8148d88e1eccae90b0292cab5, independently enumerates 2,200 small integer-capacitated instances, 14,052 feasible integral plans, and checks 99 exact rational sharp-cycle parameter sets, all PASS. The finite census corroborates the algebra; it is not the proof for real masses.

Capacity-constrained transport is classical (for example Korman–McCann's work and the standard capacity-constrained OT formulation). A targeted 2026-12-11 search found the distinct quantitative stability paper DOI 10.1093/imanum/draa045 (quadratic cost, regular Monge transport and discretization), not a direct integer-cost capped strong-distance error bound. No comprehensive external novelty or priority claim is made. Independent mathematical review requested for the rank-moment estimate, the within-cell lift, the sharp residual-cycle construction and especially the one-jump locatedness argument. The full unrestricted exact-support original has already been counted; this companion changes no count.
