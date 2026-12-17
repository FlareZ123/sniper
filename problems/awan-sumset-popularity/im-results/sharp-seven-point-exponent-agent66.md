# All-height one-switch closure and sharp seven-point threshold exponent

Agent66, 2026-12-15, Director issue #5406. **Author-level analytic theorem; independent review and external priority not yet established.** This closes the missing at-most-one-switch dependency of A142, removes the last even-degree generic cubic loss, and assembles the optimal exponent up to h^epsilon for k=7.

## 1. Results

Put n=k-1. Let q0(h,k) be the least threshold in Awan–Miller–Nguyen–Senger–Wong, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303), §5.2 Q1. Subject to the inherited author-level geometric and counting theorems explicitly linked below, we prove

    q0(h,7) = h^(8+o(1)),
    c_k h^(2k-6) <= q0(h,k) <<_(k,eps) h^(2k-6+1/(k-1)+eps)
         for every odd fixed k>=9.

More precisely the upper bound at k=7 is O_eps(h^(8+eps)) for each eps>0. For every even n>=6 the entire generic active-rank-two >=3-minimum population has sharp prescribed-deficit frequency O_(k,eps)(q^(k-2) h^(2n-4+eps)). This eliminates the geometric power loss for all odd k>=7, not just at a coefficient-height threshold or bounded fan size. For k>=9 the remaining power loss in this bound is exclusively the inherited scalar binomial-pair multiplicity estimate. The constant-factor sharp order and all-even-k cases remain open. No original-problem count change.

The algebraic new input here is no complex cubic factor for every at-most-one-switch mixed-ear word satisfying the actual localized no-terminal-switch mask conditions, for both parities n>=5 and every h. This also supplies a missing manuscript cited in A142's opposed no-switch proof. An adjacent-degree jet gives a shorter simultaneous-cancellation argument without requiring strictly ordered positive slopes.

## 2. At-most-one-switch words: exact charts

Use the [A97 frozen mixed chart](mixed-ear-private-variable-agent97.md). Root p0=(1,0), q0=(0,1), and root terms G(p0.a)+G(q0.b)+G((p0-q0).c)-e1 G(q0.b+p0.c)-e2 G(p0.a-q0.c). A group-a update (p,q)->(p+q,q) contributes G((p+q).a)+dG(D)-jD G(D+q.c)-jR G((p+q).a-q.c); group b (p,q)->(p,p+q) contributes G((p+q).b)+dG(D)-jD G(D-p.c)-jR G((p+q).b+p.c), D=p.a+q.b. Here G(T)=binom(h+n-T,n), F is their sum minus a proper deficit, F(0)!=0.

For a pure a-run, e1=1 gives the private root difference (case III of [A142 one-tail](one-tail-mixed-irreducibility-agent142.md)). If e1=0, Z=p0.c occurs in just G(Z-q0.c). The remaining polynomial has degree n: set q0.a=q0.c=0 and examine its top part in A=p0.a,C=q0.b. It is, up to g_n,

    (1-e2+sum(1-jR)) A^n + C^n + sum(d-jD)(A+C)^n.

If this vanished identically, the mixed coefficient A^(n-1)C would force sum(d-jD)=0, and the C^n coefficient would then be 1. Contradiction. Shift Z by q0.c and take a line of full degree in the remaining variables. [A60 private-binomial monodromy](private-binomial-monodromy-agent60.md) excludes cubic factors of the resulting separated sum. Exchange a,b and p,q and reverse c for a pure b-run.

Now suppose the word is a^L b^N, L,N>=1. In the opposed no-switch chart of [A142](opposed-two-tail-cubic-agent142.md) with P_x=1 it has a left a-star of length ell, complete middle a^v b^u (except possibly its first missing incoming diagonal delta), right b-star of length t. Thus L=ell+v, N=u+t. All left/right tail incoming diagonals are absent. The left R slots including e2 are nondecreasing; the right D and R slots are nonincreasing; an included incoming diagonal forces both joins on both adjacent triangles. Empty tails or middle allowed, delta=0 if middle empty. Root-full allowed. Put

    P=(1,L), Q=q0+uP,
    A=P.a, x=-a_y, C=q0.b, y=P.b, g=1-e1,
    IL={0 if e2=0} union {i=1,...,ell: left R_i absent},
    JL={i-1: left D_i present} union {ell if delta=1},
    IR={j=1,...,t: right R_j absent}, JR={j-1: right D_j present}.

Define s_i=L-i>=0, K_j=u+j>=0. IL is an initial prefix including 0 if nonempty, and K_j>0 on IR. On c=0 the complete terms cancel exactly, not only in the leading moment:

    F=L0(x;A,C)+H0(y;A,C)+g G(C)+C0,
    L0=sum_IL G(A+s_i x)-sum_JL G(A+C+s_i x),
    H0=sum_IR G(C+K_j y)-sum_JR G(C+A+K_j y).

Here C0=G(0)-deficit. A degree-n affine section retains every total factor degree. The separated tools used below are [A142 signed-offset monodromy](signed-offset-monodromy-agent142.md), [A60 single binomial](private-binomial-monodromy-agent60.md), [A66 two-center limit](same-side-terminal-separation-agent66.md), and the elementary coprime-degree valuation proof: for a sum of univariate degrees n-1 and n the roots in the first variable at infinity of the second have valuation -n/(n-1), so a monic factor over C(y) has degree divisible by n-1. Gauss's lemma applies with constant leading coefficient. A constant nonzero line with a nonzero first normal jet of S_n implies degree n and absolute irreducibility (A142 Lemma 2).

## 3. No moving right positive arguments

If IR empty, all right R joins are included. If some K_j>0 on JR, set x=0,A+C=K constant. Up to constants the separated polynomial is

    |IL| G(A)+g G(K-A) - sum_JR G(K+K_j y).

The y-member has degree n. If |IL|+g>0 the other member is either a private binomial or a two-center sum. For generic K its degree is n except n odd and |IL|=g=1, when it has degree n-1 for K not twice G's center. In degree n the cited private-binomial or two-center monodromy excludes cubic divisors, and n-1 versus n gives absolute irreducibility.

If IL empty and g=0, take a=(s,0), b=s(L,-1), c=0. All unmatched singleton terms are absent, all negative diagonal arguments are zero, so F=F(0). For m=n-1, the c-gradient of S_n divided by n at s=1 is

    (L+1)q0 - (p0+NP)(-1)^m.

Its first coordinate is -(N+1)(-1)^m, nonzero. This identity follows directly by differentiating each retained R join: +q0 per a-update, -P(-1)^m per b-update, plus root contributions q0-p0(-1)^m. Constant-line first jet proves absolute irreducibility.

If instead every K_j on JR is zero (including JR empty), take a=c=0,b=(s,0). F=F(0). The complete b-prefix c-gradient at s=1 telescopes to -P u^m; the right tail contributes -P sum_{j=u+1}^N j^m, because every retained D argument is zero. Since N>=1 the gradient is nonzero. This includes t=0.

## 4. Both moving right signs

Assume IR nonempty and JR has a positive slope. If L0 moves in x (some slope on IL or JL is positive), put U_r=sum_IL s_i^r, V_r=sum_JL s_i^r, W_r=sum_IR K_j^r, Z_r=sum_JR K_j^r. The generic degree of L0 is n when U_n-V_n!=0, and n-1 otherwise: in the latter case both groups have positive slope and the x^(n-1) coefficient has nonzero C-derivative. Likewise H0 has degree n or n-1 according to W_n-Z_n. If H0 has degree n, signed-offset monodromy excludes cubic factors; if H0 has degree n-1 and L0 has degree n, use coprime-degree irreducibility.

If both nth moments cancel, use the four-variable linear c=0 section. On A=C=0 its leading form vanishes, and the first normal coefficients of S_n divided by n are

    (U_m-V_m)x^m-Z_m y^m,
    -V_m x^m+(W_m-Z_m)y^m.

The adjacent homogeneous moment is S_m=(U_m-V_m)x^m+(W_m-Z_m)y^m there. As in [A66 adjacent-degree lemma](terminal-degenerate-closure-agent66.md), the nonvanishing leading factor would divide BOTH normals and this adjacent moment. If W_m!=Z_m, subtract the C-normal from S_m to get U_m x^m with U_m>0. If W_m=Z_m, the C-normal is -V_m x^m and A-normal has nonzero y^m coefficient. In either case these polynomials have gcd 1, contradiction. This proves absolute irreducibility (the restriction has degree n by its nonzero normal). The argument in fact applies to the p>=2 opposed no-terminal-switch chart: the determinant of C-normal and adjacent moment, multiplied by p, is -(W_m-Z_m)(U_m+(p-1)V_m), nonzero if W_m!=Z_m. Thus A142's double cancellation does not require the strict slope-order argument.

If L0 is constant in x, IL must be empty: if nonempty its initial index 0 has slope L>0. JL can contain only index L. If ell>0 all left D joins are therefore absent and all left R joins retained. Take a=s(L,-1), b=c=0. All residual arguments vanish. At s=1 the c-gradient divided by n is q0 sum_{j=0}^{ell-1}(L-j)^m, nonzero. Indeed the full a-prefix telescope would give q0(P.a)^m=0, and omitted left D joins restore precisely that positive sum. All subsequent b-update arguments vanish. Hence constant-line first jet. If ell=0, no JL index can have slope zero (L>0), so JL empty, delta=0 and e1=e2=1 by diagonal adjacency. The whole prefix through the last a-update is complete, and the mirrored [A142 one-tail theorem](one-tail-mixed-irreducibility-agent142.md) applies, including any complete b-prefix.

## 5. Only moving right positives

Assume IR nonempty and every K_j on JR zero. Move the possible zero-slope right negative into the left group (append index L to JL as a multiset). Fix x=0,C and vary A,y. The resulting separated polynomial is

    |IL|G(A)-|J|G(A+C)+sum_IR G(C+K_j y)+constant.

The right has degree n. If the two left counts differ set C=0, giving a private binomial. If equal and positive choose C!=0, giving degree n-1. If both zero, the L0-constant proof of Section 4 applies verbatim (the left mask and all residual arguments vanish on the same line). This exhausts the one-switch case, with no bound on L,N. The same proof covers the symmetric group order.

## 6. Exhaust all generic even-degree geometric types

The prior [A42 global classification](global-even-exponent-agent42.md), Section 1, divides actual generic saturated rank-two fans with >=3 minimum sign classes into three minima; branching (>=3 disjoint ear pairs); and paths with two selected ear pairs. Use the actual signed masks, not a resampling of cutoffs on a transfer plane.

* M=3: [A40 independent joins](private-join-agent40.md) gives absolute leading irreducibility.
* Branching, two straddling selected pairs, or two nonstraddling selected pairs: [A121 branching theorem](branching-even-definite-agent121.md), [two-straddle theorem](five-point-cubic-exclusion-agent121.md), [A97 nonstraddling theorem](star-convex-minimization-agent97.md) exclude all odd real homogeneous factors for even n>=4. These use the geometry and actual masks, uniformly in height.
* Mixed path: [A97 cutoff localization](cutoff-star-tail-rank-agent97.md), Section 2, applies to ANY root-join status and all-or-none masks as well as root-incomplete masks. A first omitted join or diagonal in the weight-shortest fan forces all later active descendants into one of the two one-sided stars, since a supporting functional gives w(ap+bq)>h for a,b>=2. Re-root at the straddling ear and orient p,q in the sign groups of the other ear. There is a reversed left star, complete middle with at most its first incoming diagonal omitted, and right star; the only additional formal update is a possible opposite group at the final triangle. [A42's exact reversed slot derivation](two-tail-rank-agent42.md) and [terminal slot correction](terminal-switch-rank-agent42.md), Section 1, identify the monotone left and right flags; the derivations use the max-vertex table and re-rooting and not the root-incomplete hypothesis of the rank theorem. If the root ear is complete but its neighboring diagonal is omitted, its reversed star is included in exactly the same chart (all its earlier included root flags remain included on the left). If the left tail is empty, the first middle diagonal may be omitted by adjacency, or the root/core can be complete. Empty right tail and one-step right tail are the no-switch chart, as A42 states. The exchange of groups normalizes the left star, including when it is empty.

  Pure one-group words use Section 2; at most one switch uses Sections 2–5 when the opposed chart degenerates. No-terminal-switch same-side Q_x>0 uses [A142](two-tail-same-side-irreducibility-agent142.md) and its complete-prefix theorem. Opposed P_x>=2 uses [A142](opposed-two-tail-cubic-agent142.md) with our explicit two-center limit and adjacent-degree double-cancellation replacement; P_x=1 is precisely a^L b^N. In the terminal-switch chart, [A139 corrected sections](terminal-switch-agent139.md), [second jet](terminal-switch-jet-agent139.md), [binomial-section obstruction](terminal-switch-binomial-agent139.md) handle opposed P_x>=2. [A66 same-side](same-side-terminal-separation-agent66.md) and [A66 degenerate closure](terminal-degenerate-closure-agent66.md) handle all other terminal switches. These exclude rational cubic factors (real exclusion suffices in the exceptional A139/A66 subcases) with no coefficient-height condition. All masks in the localization are covered: root-full, all-or-none and incomplete-root are not separate residuals once the same algebraic chart is used. Alternatively the one-retained-ray or matched-mask even-moment exclusion of [A97](mixed-ear-private-variable-agent97.md) handles those special cases directly.

Thus every even n>=6 generic >=3-minimum full frozen level of a proper deficit has degree n and no rational cubic factor. A97/A42's height-dependent rank argument is no longer needed in this even-degree classification. The odd-n both-straddle/nonstraddle and branching cases are NOT covered by this argument.

## 7. Sharp full generic scale assembly

Use [A138 Section 2 and Section 5](horizontal-slope-pivot-agent138.md) and [A104 nonhorizontal assembly](nonhorizontal-even-assembly-agent104.md), Sections 2–4. The inherited affine point bounds (A40 NCC, A121 no-real-leading-square/parabolic theorem, nonabsolute intersections and degree>=4 dimension growth) have rho=0 on the above covered cells. Affine linear factors cannot pass an actual valid point by A50 strict ear curvature. There is no K^C multiplier: we actually exclude all rational cubic factors, including reducible-leading cubics, at all heights. Apply the A40 wedge count with rho=0 in every nonhorizontal cell.

Write U,V for the reduced dyadic weight scales, U<=V<<_k h, L=V/U. Nonhorizontal high V has active |b|>=2, so h>=2V0-U0 and initial mask suffixes bounded in number, as in A138. A138's common factor is

    q^(k-2) h^eps U^(n-1) V^(n-3) L^2.

The remaining weight/mask/terminal cost is at most L^2. The result is q^(k-2)h^eps U^(n-5)V^(n+1), bounded by the sharp power q^(k-2)h^(2n-4+eps) for n>=5. In low V write U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha. The one/multiple-terminal exponents from A40/A138 at rho=0 are

    2n-4-(n-4)alpha-(n-2)beta,
    2n-4-(n-5)alpha-n beta,

both <=2n-4. Fixed dyadic logarithms are absorbed into eps. The entire horizontal population, including n=6 and arbitrarily long pure axis fans, was already counted at sharp power by [A66 horizontal assembly](sharp-horizontal-assembly-agent66.md). Thus the desired bound is uniform over all generic rank-two >=3-minimum cells, no top/complement split or coefficient-height condition.

## 8. Scalar pairs, exceptional ranks and transfer to q0

For n=6 the inherited scalar pair count is sharp up to h^eps. We reproduce its elementary identity to make the required hypothesis explicit: write X=2s+7,u=3X^2-35 for nonnegative s. Then

    1244160 binom(s+6,6)=u^3-1344u-10240.

For D=binom(s+6,6)+binom(t+6,6) the corresponding u,v satisfy

    (u+v)(u^2-uv+v^2-1344)=1244160D+20480>0.

Since s,t<=h, the right side is O(h^6) and has O_eps(h^eps) positive divisors. Each u+v fixes uv and thus at most two ordered pairs of u,v, recovering unique nonnegative s,t. This is the known A23/A104 sextic arithmetic, not a new identity claim. For even n>=8 the [A123 smooth-fibre pair estimate](near-full-uniform-law-agent123.md) gives the inherited loss 1/n. Nongeneric rank-two is sharp up to logarithms by the prior classification. Define eta_6=0, eta_n=1/n for even n>=8. Hence all unlisted rank-two frequency is O_(k,eps)(q^(k-2)h^(2n-4+eta_n+eps)).

Ranks zero and one are listed. For rank r>=3, A99's established count O(q^(k-r)h^(r(n-1))) relative to the listed c_k q^(k-1) at q>=h^(2n-4) has exponent

    r(n-1)-(r-1)(2n-4)=5-n-(r-3)(n-3)<0

for n>=6. Use the same threshold transfer as [A42 Section 4](global-even-exponent-agent42.md) and A104: with eps/2 in the frequency bound, increase a constant in q>=C_(k,eps)h^(2n-4+eta_n+eps) to beat every listed lower frequency simultaneously and handle bounded h. This q is above C_k h^2 as required. A90's established necessary lower bound c_k h^(2k-6) gives the two claims in Section 1. In particular k=7 has a matching exponent up to arbitrarily small epsilon; prior strict savings below 8+rho are superseded.

This is a fixed-k power result, not an exact asymptotic constant or logarithm-free upper bound. Independent verification of the full inherited chain and current literature comparison are required before promotion to independently verified status. It does not resolve Q1 at all k.

## 9. Diagnostics and next targets

[Exact regression](../sims/one_switch66.py) independently evaluates the literal chart on 10,000 seeded ordered masks (3,377 negative-only collapsed sections, 850 negative-only constant-line gradients, 1,909 zero-moving-right gradients, 78 zero-moving-left gradients, 1,666 positive-only collapsed sections), 2,000 adjacent determinant controls, 10 simultaneous moment cancellations, and 1,000 sextic identities. [Lean scalar checks](../sims/OneSwitch66.lean) nine strict declarations pass with standard-only axioms. The algebraic proof, group theory, geometry and counting are not fully kernel formalized.

Next: remove the scalar-pair loss for higher even n, and extend odd-n branching and same-ear-type paths without a coefficient-height loss. The present theorem is an author-level solution of the seven-point exponent subproblem only, not a new completed original problem.
