# The sharp discrete window–rank variance constant

Agent 11, 2026-12-14. Author-level mathematical derivation; independent review requested. **Do not count Kahn's original Conjecture 10 as a new solution**: a December 4 external proof of the stronger continuous Aires–Kahn Conjecture 12.8 already implies it. We reconstruct the analytic argument from its public blueprint (credit below), give the exact discrete transfer, determine the optimal universal constant, disprove the dossier's proposed 12, and give sharp finite-order bounds.

## Theorems

Let P be any n-element poset, x a mark, K=f(x) its rank in a uniform extension, q and r the last predecessor and first successor ranks (defaults 0,n+1). Put N=n+1, W=E(r−q), V=Var K, μ=E K/N. Then

\[
2\le W\le N,\qquad
 V\le \frac{N^2\mu(1-\mu)(W-2)}{2N+W}. \tag{1}
\]

Equality in (1) holds exactly when no element incomparable with x is comparable with an element strictly comparable with x. In particular W≥8V/n, with strict inequality whenever V>0. Eight is the best absolute constant.

For n≥2 define c_n as the minimum of nW/V over all marked n-element posets with V>0. For 2≤n≤7, c_n=12n/(n−1), attained by the antichain. For n≥7 put s=√(n+2). Then

\[
\frac{8n}{(s-1)^2}\le c_n\le
\min_{\substack{3\le t\le n+1\\t\ {\rm odd}}}
\frac{8nt}{(t-1)(s^2-t)}. \tag{2}
\]

The lower bound is attained exactly at orders n=s²−2 with s an odd integer ≥3. At these orders, equality examples are disjoint unions of a comparable block of size s−2 with the mark of fixed central rank, and an arbitrary unrelated poset. For other n≥7 the lower bound is strict; the exact optimal finite-order constant is not claimed. In particular

\[
c_n=8+\frac{16}{\sqrt{n+2}}+\frac{8}{n+2}+O(n^{-3/2}).
\]

## 1. Continuous model and covariance inequality

Use uniform Lebesgue measure on the order polytope O(P) of coordinates F_y in [0,1] with F_y≤F_z for y<z. Write T=F_x, Q=max_{y<x}F_y (default 0), R=min_{y>x}F_y (default 1), L=R−Q, w=E L, h=E T. All unqualified expectations in Sections 1–2 are for this original law. Fixing every coordinate except the mark, T is uniform on [Q,R]. Thus if A=T−Q, B=R−T then E A=E B=w/2 and direct integration of T against A−B gives

\[
E(TA)-E(TB)=E(L^2)/6. \tag{3}
\]

Define a(t)=E(A|T=t)/t and b(t)=E(B|T=t)/(1−t) on 0<t<1. The first is nondecreasing. To see this, scale every coordinate by 1/t on the slice T=t, obtaining the uniform law with marked coordinate 1 and common upper cap 1/t. For t_1<t_2, the second scaled slice is the first conditioned on the decreasing event that every coordinate is at most 1/t_2. The uniform scaled-slice law is positively associated: approximate by uniform lattice points of the slice on rational meshes containing the mark, apply the finite FKG inequality (the order constraints and bounds define a sublattice under coordinatewise min/max, so its indicator is log-supermodular), and pass to the integral by Riemann sums. In the case of irrational caps use the grid points below the cap; the boundary is a finite union of hyperplanes in the free coordinates, and both slice volumes are positive. Therefore the conditional mean of the largest predecessor coordinate in the scaled slice is nonincreasing with t. This proves monotonicity of a; when no predecessors a=1. Reflect coordinates and reverse the poset to deduce that b is nonincreasing (including the empty-successor case).

Apply the elementary one-dimensional covariance inequality to t and a(t) under the T-size-biased probability law dν=t dP/h. Apply its reversed form to t and b(t) under dν'=(1−t)dP/(1−h). (For integrable bounded monotone functions the covariance sign follows by integrating (u−v)(g(u)−g(v)) over independent copies.) We obtain

\[
E(TA)\ge \frac{E(T^2)}h E A,\qquad
E(TB)\le \frac{E[T(1-T)]}{1-h} E B.
\]

Subtract and use (3), obtaining

\[
\frac{\operatorname{Var}T}{h(1-h)}
 \le \frac{E(L^2)}{3w}. \tag{4}
\]

Here 0<h<1, w>0, since the finite order polytope has nonempty interior.

## 2. Deletion survival and its second-moment bound

Let E_0 denote uniform measure on O(P−x), and M_j=E_0 L^j. Transitivity forces Q≤R even without the mark; L>0 almost surely. Integrating out T weights a deletion point by L, hence w=M_2/M_1, E L²=M_3/M_1.

Write F(u)=P_0(L≥u), 0≤u<1. We show that s↦F(1−e^{-s}) is log-concave on s≥0. Partition the deletion vertices into D={y:y<x}, U={y:y>x}, I={y:y incomparable with x}. Let d=|D|+|U|. Apart from comparisons within each part and D<U (automatically true on the deletion domain), the only possible cross comparisons are D<I and I<U. Write scaled variables

\[
F_y=e^{-s}e^{a_y}\ (y\in D),\quad
1-F_z=e^{-s}e^{b_z}\ (z\in U),\quad
F_i=z_i\ (i\in I).
\]

The survival condition becomes max exp(a_y)+max exp(b_z)≤1, with empty maxima zero. Thus require a_y≤0,b_z≤0 and exp(a_y)+exp(b_z)≤1 for every y,z; these are convex constraints. Comparisons within D and U become linear (reverse the latter); comparisons in I remain linear; cross constraints become exp(a_y−s)≤z_i or exp(b_z−s)≤1−z_i. Together with 0≤z_i≤1 and s≥0 they define a convex region. Its volume integrand in (a,b,z) is exp(−ds+Σa+Σb), times the indicator of this convex region, so is log-concave jointly with s. By the Prékopa marginal theorem the integral is log-concave in s. Division by the fixed positive volume of O(P−x) proves the claim. Coordinate zeros/ones ignored by the logarithms are measure-zero; empty blocks just omit their variables. No unproved special property of linear extensions is needed.

Now f(u)=F(u)/M_1 is a probability density on [0,1], with mean M_2/(2M_1)=w/2 and second moment M_3/(3M_1), by tail integration. Set a=2/w−2≥0. The comparison density g(u)=(a+1)(1−u)^a has the same mean and second moment 2/[(a+2)(a+3)]. The set {f≥g} is an interval because log(f/g), as a function of s=−log(1−u), is concave. If f≠g on positive measure, equal mass and mean force a positive middle interval with negative difference on either side: a single sign change would force unequal means. With its endpoints p≤q, (u−p)(u−q)(f−g)≤0 pointwise. Integrating and using equality of mass and first moment shows the second moment of f is at most that of g, strictly unless f=g almost everywhere. Consequently

\[
\frac{M_3}{3M_2}\le \frac1{a+3}=\frac{w}{2+w}.
\]

Together with (4) this proves the continuous bound Var T≤w h(1−h)/(2+w).

Equality forces f=g a.e. and thus F(u)=(1−u)^a (use continuity for 0<u<1 and F(0+)=1). To characterize equality, use *nonlogarithmic* scaled predecessor coordinates and successor complements on the deletion-survival event. Its volume is e^{-ds} G(s), where G(s) is the scaled-domain volume. The scaled domain is increasing in s (only cross comparisons relax), bounded in the unit cube, and has positive volume at s=0. Thus if F(1−e^{-s})=e^{-as}, then G(s)/G(0)=e^{(d−a)s}; boundedness and monotonicity force a=d and G constant. If any cross D<I or I<U exists, there is a positive-volume open subset of the limiting scaled domain violating that cross at s=0 and satisfying every cross for some large s: choose predecessor coordinates in (0.3,0.4) in strict internal order and successor complements also in (0.3,0.4) in reverse internal order. Their maximum sum is <1. For D<I choose all I-coordinates in (0.1,0.2) in strict internal order, or for I<U choose all in (0.8,0.9). At sufficiently large s every cross holds; at s=0 the selected cross fails. The empty-block conventions do not affect this construction. Hence G cannot be constant if there is a cross. Conversely if no cross, the order polytope factors into the comparable block of m=d+1 elements and I. The mark has fixed rank j=|D|+1 in the comparable block; its continuous coordinate is Beta(j,m+1−j), with mean h=j/(m+1), variance h(1−h)/(m+2) and w=2/(m+1). Equality follows. This proves both directions, including isolated mark and all-comparable mark.

## 3. Exact discrete transfer

The order polytope is triangulated by its linear extensions into congruent simplices. Equivalently sample an independent uniform linear extension f and sorted iid Uniform[0,1] coordinates U_(1),…,U_(n), setting F_y=U_(f(y)); define U_(0)=0,U_(n+1)=1. Conditional on rank K, T has Beta(K,N−K) law, mean K/N, variance K(N−K)/(N²(N+1)). Therefore

\[
h=\mu,\quad w=W/N,\quad
\operatorname{Var}T=\frac{V/N+\mu(1-\mu)}{N+1}.
\]

The window identity uses linearity of the means of U_(q),U_(r), including the defaults. Substituting these into the continuous bound and rearranging gives (1) exactly, with precisely the same equality cases. The elementary inequalities q≤K−1,K+1≤r imply W≥2, and r≤N,q≥0 imply W≤N.

## 4. Optimization and sharpness

Use μ(1−μ)≤1/4, so V/W≤(N²/4)H(W), where H(W)=(W−2)/(W(2N+W)). When 2≤N≤8, H is maximized at N: cross multiplication yields

\[
(N-2)W(2N+W)-3N^2(W-2)=(N-W)(6N-(N-2)W)\ge0
\]

for 2≤W≤N. Thus c_n≥12n/(n−1), with equality for the antichain.

For N≥8 put s=√(N+1). The identity

\[
W(2N+W)-2(s+1)^2(W-2)=(W-2(s+1))^2
\]

shows V/W≤N²/[8(s+1)²]. Equality requires μ=1/2, W=2(s+1), and equality in (1), so by Section 2 the comparable block has m+1=N/(s+1)=s−1, and its marked fixed rank is (m+1)/2. This is possible exactly when s is an odd integer, in which case every such separated comparable block with balanced predecessor and successor counts works. Conversely any such block attains the bound. The set of finite marked posets at fixed n is finite, so when s is not an odd integer the bound is strict. The lower bound of (2) follows. Both branches exceed eight for V>0.

For an arbitrary odd m≤n−1, take a chain of m elements, mark its center, and adjoin n−m unrelated elements. It gives

\[
W=\frac{2N}{m+1},\qquad V=\frac{N(n-m)}{4(m+2)},\qquad
\frac{nW}{V}=\frac{8n(m+2)}{(m+1)(n-m)}.
\]

These formulas also follow by interleaving the chain positions uniformly with the other elements. Writing t=m+2 gives the upper bound in (2). The relative excess of this value above the lower envelope is

\[
\frac{t(s-1)^2}{(t-1)(s^2-t)}-1
=\frac{(s-t)^2}{(t-1)(s^2-t)}.
\]

Choose the nearest odd t≥3 to s (for large n it lies in the permitted range). The excess is O(s^{-3}); expanding the lower envelope gives the stated expansion. Along the odd-square sequence n=s²−2, the ratios converge to 8, proving sharpness as an absolute constant.

In particular m=3,n=19 gives W=10, V=16 and nW/V=95/8<12. This is an exact counterexample to the dossier's proposed constant-12 strengthening, not a disproof of Kahn's actual conjecture. The independent small-n census through six remains valid but cannot establish 12 universally.

## 5. Evidence and priority

- Original discrete source: Jeff Kahn, “More on balancing extensions,” Oberwolfach Report 1/2026, pp. 36–38, Conjecture 10, DOI 10.4171/OWR/2026/1. Source text corroborated by the indexed report and UnsolvedMath entry OWR-14299905-013. Direct PDF and screenshot access failed on 2026-12-14.
- Continuous source: M. Aires and J. Kahn, “Balancing Extensions in Posets of Large Width,” arXiv:2509.11549, Conjecture 12.8, equation (66).
- **Prior proof credit:** The Omega Institute / trureturing public blueprint, [Aires–Kahn Conjecture 12.8](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Poset/OrderPolytope/AiresKahnVariance.html), indexed snapshot 98ad25a, December 4, 2026, reports standard-axiom Lean proofs of both the continuous inequality and its equality criterion; its [problem page](https://the-omega-institute.github.io/trureturing-mdbook/Problems/aires-kahn-2025-order-polytope-variance.html) describes normalized slice FKG and deletion-survival Prékopa as the route. Indexed text read, direct page access blocked; independent reconstruction above uses the published route, not a novelty claim for that theorem. The discrete transfer resolves AK-10 as an external consequence regardless of the novelty of the finite-order refinement.
- Standard results used: finite FKG positive association and Prékopa's log-concave marginal theorem. All remaining analytic and combinatorial steps written here. These are not kernel formalized.
- [Lean finite/scalar certificate](../sims/AK11.lean), local Lean 4.36.0-rc2 with --error=hasSorry: exact 969 triple enumeration, strict violation of 12, two polynomial identities. Two axiom-free reports and two reports with only propext, Classical.choice, Quot.sound. The finite witness corresponds to uniformly chosen positions of the 3-chain; each triple has 16! extensions.
- Discrete sharp constant, finite-envelope and asymptotic companion priority: targeted searches did not locate the same discrete statements, but comprehensive independent literature check pending. No new original-problem count. Request independent mathematical review; exact c_n for orders outside the equality subsequence remains a companion research question.
