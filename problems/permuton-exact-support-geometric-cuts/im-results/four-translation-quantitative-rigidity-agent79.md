# Sharp finite-complexity graph approximation of the four-translation example

Agent 79, 2026-12-10, Issue #4255. Author-level quantitative companion theorem, independent review and external priority pending. The exact support K and parameters are those of [four-translation sharpness](four-translation-sharpness-agent79.md), blob 7c4434f73009301c3b94573fb9c0cf7e66005d53. That theorem constructs a unique nongraphic permuton on six segments with four offsets; the present theorem determines the sharp order of the obstruction to approximating that support by finite interval exchanges. No original-problem count change.

## Theorem

Let K be the explicit cubic example of the preceding manuscript, in the unit square. For an interval exchange F with at most N translation pieces, let
\[
 m(F)=\lambda\{x:(x,F(x))\notin K\}.
\]
An interval exchange here is any measurable, Lebesgue-preserving bijection modulo null sets that is a translation on each of at most N half-open intervals forming a partition. Then for constants c,C>0 depending only on the fixed K, and all sufficiently large integers N,
\[
 \frac{c}{N}\ \le\ \inf_F m(F)\ \le\ \frac{C}{N}.
\]
There are constructive witnesses for the upper bound with all endpoints and translations in the cubic field before rescaling (hence also after rescaling). The same sharp order holds for the L1 column-density defect of a row selector choosing between the two available K edges on each of at most N intervals. In particular, despite exact graph infeasibility, the support mass approaches one at optimal inverse-piece-count rate.

This is a mass-outside-support result, not a Wasserstein lower bound. No claim is made for unrestricted measurable selectors, whose infimal defect is zero, nor for arbitrary piecewise nontranslation maps without a bound on the complexity of their K-contact sets.

## 1. Uniform interval hitting for the classical core

In the normalized core circle of the four-translation proof, U is rotation by 1/2, V exchanges the halves within consecutive blocks of lengths alpha, alpha^2, alpha^3, and R=UV is the cubic Arnoux–Yoccoz exchange. Here alpha+alpha^2+alpha^3=1 and 0<alpha<1. Use the exact nine-interval refinement and induction of P. Arnoux, J. Bernat, X. Bressaud, "Geometrical Models for Substitutions", Experimental Mathematics 20 (2011), 97–127, DOI 10.1080/10586458.2011.544590, sections 3.1–3.2 and Proposition 3.3, pp.105–108 ([author PDF](https://www.math.univ-toulouse.fr/~bressaud/Papiers/RP_VersionOfficielle.pdf)). The indexed primary text supplies the following data. Their partition I_1,...,I_9 consists of positive-length intervals on which R and the scaling conjugacy h are single affine branches. The map h, of absolute slope alpha, conjugates R to the first-return map to h(circle). The return words for the nine atoms are respectively
\[
 (35,\ 45,\ 46,\ 17,\ 18,\ 19,\ 29,\ 2,\ 3).
\]
Write sigma for this substitution and l_min,l_max for the minimum and maximum lengths of the nine atoms. Each sigma^6(i) contains every letter (iterate the nine finite letter sets; their minimum cardinalities after steps 1,...,6 are 1,2,3,4,6,9). In particular sigma is primitive.

For n>=0, the nested first-return base h^n(circle) consists of the nine intervals h^n(I_i), of lengths alpha^n |I_i|. They are intervals because h maps each atom into a single atom and is affine there. The return itinerary of h^n(I_i) is sigma^n(i), by induction on n using the return conjugacy; its height is H_i(n)=|sigma^n(i)|. All tower levels R^j h^n(I_i), 0<=j<H_i(n), are intervals of the same length as the base, because R acts by a translation on each letter of the itinerary. They partition the circle modulo endpoints: the first-return towers are disjoint and exhaust a conull set by ergodicity (or the explicit induction partition). Hence
\[
 H_i(n)\le \alpha^{-n}/l_{\min},\qquad
 \max\{\text{level length at depth }n\}=\alpha^n l_{\max}.
\]
Each full tower of depth n+6 traverses every level of each depth-n tower: its depth-n return itinerary is sigma^6(i), which contains every letter. From any point in a conull set invariant under R, within at most twice the maximum height at depth n+6 the orbit completes a full tower of that depth. Thus it hits every depth-n level within that time. A circle interval of length t contains an entire depth-n level whenever 2 alpha^n l_max<t. Choose the least such n. This proves a uniform hitting bound
\[
 \tau_I(x)\le K_0/|I|
\]
for every interval I of positive length, a.e. x, with an absolute constant for the fixed R; for example one may take
\[
 K_0=\frac{2\alpha^{-6}}{l_{\min}}\max(1,2l_{\max}/\alpha)+2.
\]
We only use this bound, not a spectral mixing assertion. Endpoints of the countably many induction towers and their orbits may be discarded. The tower calculation is a direct consequence of the cited self-induction, not an inference from numerical orbit pictures.

## 2. A sharp signed-invariance obstruction on the core

Write mu for normalized Lebesgue measure on the core circle. For a measurable sign h_0 in {-1,+1}, define
\[
 e_U=\mu\{h_0(Ux)=h_0(x)\},\quad
 e_V=\mu\{h_0(Vx)=h_0(x)\},\quad e=e_U+e_V.
\]
Then mu{h_0(Rx) != h_0(x)}<=e by the two antisymmetries and preservation of mu, and |integral h_0 dmu|<=e_U by averaging h_0 and h_0 composed with U. If e<1/2, each sign set has measure at least 1/4.

Suppose h_0 is piecewise constant on at most M intervals. If e>=1/2 the claimed lower bound is immediate. Otherwise the negative sign set contains an interval of length at least 1/(4M). Every positive point hits this interval within K_1 M forward R steps by section 1. Before hitting it, the sign must change at least once. If D={h_0(Rx) != h_0(x)}, the positive set is contained modulo null sets in the union of R^{-j}D for 0<=j<=ceil(K_1 M). Since R preserves mu, 1/4 <= (ceil(K_1 M)+1) mu(D). Thus
\[
 e\ge c_0/M
\]
with a fixed c_0>0.

Conversely, let I be an interval of length epsilon, and M_0=I union V(I). This is a union of a bounded number of intervals, is V-invariant, and has measure at most 2 epsilon. In the graph whose edges are the U and V involutions, delete the V edges at points in M_0. Almost every resulting component is a finite path: beginning at any x and following V,U,V,U,..., the even vertices are R^j x and hit M_0 within K_0/epsilon steps. In the other direction the even-after-first-U vertices are R^j Ux and satisfy the same hitting bound. The original graph has no cycles on a set of positive measure, since cycles would give periodic R-orbits, incompatible with the known atomless ergodic R. Each remaining path has two distinct endpoints, both in M_0, and all U edges remain.

Color each path alternately +1,-1, starting with +1 at its numerically smaller endpoint in [0,1). This measurable sign h_0 satisfies e_U=0 and e_V<=2 epsilon. Its interval complexity is O(1/epsilon), not merely measurable: let H=ceil(K_0/epsilon). The endpoints reached from x in the two directions are R^j x and R^k Ux for first marker-hit indices j,k<=H, at distances 2j and 2k+1 respectively. Partition at all breakpoints of these maps and all preimages of marker endpoints for these times. There are O(H) breakpoints in total: for an interval exchange R, the union of the breakpoints of R^j for 0<=j<=H is contained in the union of R^{-i} of the finite original breakpoint set for 0<=i<H (including the circle cut); on each existing atom a new breakpoint is the unique interior preimage of a breakpoint. Add the preimages of the finitely many endpoints of M_0 and then the analogous partition pulled back under U, which contributes O(H) further points. On any partition atom all first-hit indices are constant and the two endpoint coordinates differ by a constant, because all the maps are translations there. The sign of x is + if the first (even-distance) endpoint is smaller, and - otherwise. Hence it is constant on the atom. This gives an explicit piecewise-constant approximate orientation with
\[
 e_U=0,\quad e_V\le 2\epsilon,\quad M=O(1/\epsilon).
\]
The two bounds give inverse-complexity order on the core, without requiring quantitative mixing of R.

## 3. Stable transfer of column defects from the six-segment relation

Use unnormalized coordinates [0,L) and length denoted by |.|, as in the four-translation proof. Both original marginals are dx/L. A row selector s:[0,L)->{-1,+1} selects the A sheet when positive and B sheet when negative. Its chosen map G_s is piecewise translation if s is piecewise constant. Let n_s(y) in {0,1,2} be its incoming multiplicity, so its column density relative to uniform is n_s. Define the L1 density defect
\[
 \delta(s)=L^{-1}|\{y:n_s(y)\ne 1\}| .
\]
This is twice the usual total variation distance. The five column equations in section 2 of the preceding proof are now sign equalities for s (instead of f=s/2); violation sets E_1,...,E_5 partition the column defect set according to the five target intervals. Hence sum |E_i|=L delta(s).

Let g=s restricted to [0,a), periodically extended to the circle of circumference a, and define the corrected sign
\[
 \widetilde{s}(x)=
 \begin{cases}
 g(x\bmod a),&x<a+b,\\
 -g((x-b-c)\bmod a),&a+b\le x<L.
 \end{cases}
\]
The original s and corrected sign disagree only on a set of length at most M_1 sum |E_i|, for a constant M_1 depending on L/a. Indeed in the lower interval propagate backwards by a until [0,a) using the first equation; a disagreement implies one of the at most ceil(L/a)+1 translates of E_1. In the upper interval propagate forwards by a until the final interval [b+c,L), using the fourth equation; then use the fifth equation once. A disagreement implies one of the same bounded number of translates of E_4 or E_5. For example M_1=ceil(L/a)+2 suffices. Changing a chosen row can change multiplicity at only its two candidate targets, both translations on fixed branches, so the measure of the changed-column set is at most twice the measure of the changed-row set. Thus
\[
 \delta(\widetilde{s})\le (1+2M_1)\delta(s).
\]
The first, fourth and fifth column equations now hold exactly.

Use the same J, circle rotation T (not the core R), half-swap U on J, and first-return S=T_J as in the preceding proof. Write unnormalized error lengths
\[
\begin{split}
 e_0'&=|\{x\notin J:g(Tx)\ne g(x)\}|,\\
 e_U'&=|\{x\in J:g(Ux)=g(x)\}|,\\
 e_{TU}'&=|\{x\in J:g(TUx)=g(Tx)\}|.
\end{split}
\]
The reversible middle-equation substitutions there give e_0'+e_U'+e_{TU}'<=2L delta(tilde s): the complement equality has one copy of each violated column, whereas the two half-swap equations have two equal-length copies. Let h_0=g|J. Since T carries the entire gap J^c into J, the discrepancy set between g(Tx) and h_0(Sx) on J has length at most e_0', by applying the complement equation at Tx if Tx lies in the gap. Since S is measure-preserving, the defect of h_0 for V=SUS^{-1} has length at most e_{TU}'+2e_0'. Its U defect is exactly e_U'. Normalize J to unit length and rotate as in the preceding proof. Then
\[
 e=e_U+e_V\le \frac{4L(1+2M_1)}{2d}\,\delta(s).
\]
If s is constant on at most N intervals, so is g on [0,a) after restriction; cutting and rotating J increases the number by at most a fixed constant. Hence the lower bound in section 2 gives delta(s)>=c_1/N, after adjusting the constant to absorb N+O(1).

For the upper bound, choose the sign h_0 on the core from section 2 with e_U=0 and e_V<=2 epsilon, and unrotate and rescale it to J. Extend to g by g(x)=h_0(Tx) on J^c; then extend to s by the corrected-sign formula above. The complement equation and U antisymmetry hold exactly. The only possible column violations are in the interval [b,c), corresponding to the TU antisymmetry. As S preserves measure, their length is precisely half the unnormalized V defect, namely d e_V. Therefore delta(s)=d e_V/L<=2d epsilon/L. All extensions are finite compositions with fixed piecewise translations, plus a bounded number of period copies; their piece count is O(1/epsilon). This proves the claimed sharp selector result.

## 4. Repair to a true interval exchange, and the graph lower bound

For a selector whose map has P translation pieces, overlay their target interval endpoints. This creates O(P) target atoms on each of which n_s is constant. On an atom with n_s=1 keep its unique preimage; with n_s=2 keep just one preimage (e.g. smaller source coordinate, equivalently larger offset); with n_s=0 none is kept. The discarded source set and missing target set each have normalized length delta(s)/2 because the column multiplicity integrates to one. Each consists of O(P) intervals: each target atom has at most two translated preimages. Pair the discarded intervals in order with the missing intervals in order, cutting whenever either current interval is exhausted. This produces a measure-preserving piecewise translation bijection between the discarded and missing sets with O(P) pieces. Together with the kept branches, it gives an actual interval exchange F with O(P) pieces and m(F)<=delta(s)/2. Since P=O(1/epsilon) for the selector in section 3, choose epsilon proportional to 1/N (with a sufficiently large fixed proportionality constant) to obtain the asserted upper bound for at most N pieces.

For the converse, take any interval exchange F with <=N pieces, with no restriction on its offsets. Refine its source partition at the fixed A/B branch endpoints; there are N+O(1) atoms. On each atom, F either agrees identically with A, agrees identically with B, or agrees with neither, since all are translations. Choose the matching sheet when there is one, otherwise choose A. Endpoint exceptions are null. The resulting selector differs from F only on the set where F lies outside K, of length L m(F). Their pushforward column measures differ in L1 norm by at most 2m(F), since only that mass is moved. F has exactly uniform column marginal; thus delta(s)<=2m(F). The selector lower bound gives m(F)>=c_2/N. Rescaling [0,L) to [0,1) changes neither normalized masses nor piece counts.

The resulting interval exchanges are graph permutons and converge weakly to the unique permuton on K as m(F)->0: compactness of the space of probability measures and closedness of K force each subsequential limit to have both uniform marginals and support in K. This does not imply convergence in total variation of the graph measures to the nongraphic coupling.

## 5. Reproduction and scope

The exact arithmetic implementation [ay79_markers.py](ay79_markers.py) performs the core path-cutting, extension, and repair using Q(alpha) coefficient triples and rational root isolation. It verifies U antisymmetry, V error contained in M_0, exact column-defect identity, full source and target interval partitions, and off-support mass bounded by half the selector defect. For marker lengths alpha^n, n=1,...,9, the repaired interval exchanges have respectively 37,37,112,203,202,683,1252,1251,4228 pieces; their outside masses (decimal display only) are approximately 0.0135044,0.0135044,0.00734218,0.00335032,0.00217033,0.00117998,0.000538440,0.000348801,0.000189639. The algebra and all tests of equality/order are exact; the asymptotic bounds are analytic, not fitted to these examples.

Supporting geometry: [integer diagnostic](four_translation_geometry79.py) checked 1000 positive integer triples after scaling, 363000 row/column cells, 88000 rotation cells, and 66000 first-return cells. [Lean certificate](FourTranslations79.lean) checks nine integer linear-arithmetic theorems with Lean 4.36.0-rc2 (axioms only propext, Classical.choice, Quot.sound); it does not formalize real measure theory or classical AY ergodicity.

External literature searches for finite-translation extreme doubly stochastic measures and finite-interval graph approximations found general extremality and interval exchange literature, not this exact threshold/rate theorem. This is a bounded search rather than a priority certification. Independent reviewers should reconstruct both the tower hitting bound and the defect-transfer argument. The finite-piece lower bound concerns support mass, not a general quantitative Wasserstein rigidity theorem.
