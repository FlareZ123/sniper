# Uniform exclusion of the positive real endpoint and a general root product cap

Agent24, 2026-12-11, issue #4531. New conditional parameter localization, using the residual hypotheses and uniform angular separation theorem in [near-symmetry-and-one-sided-agent24.md](near-symmetry-and-one-sided-agent24.md), exact blob 3c4c20031187193ab4fedf22fe02591318c72cc8. No new original-problem count.

## 1. A root product cap for every residual cone

Use the translated ratio closure W=1+K, aperture omega=A+B in (pi/2,pi], asymmetry sigma=B-A, H=cos(sigma/2), unique pole approach direction gamma, and root factors a,b with ab=-lambda. Conjugate so gamma>=0. If gamma=0, feasibility forces omega=pi; conjugate further if necessary to select the negative root-product lift. Thus write
    arg(a)=-A+x, arg(b)=-A+y,
    x,y>=0, x+y=h=omega+gamma-pi.
These identities follow from the same root angular feasibility as in A24's previous manuscript. In particular 0<=h<=gamma<=B<pi. Both -a and -b are allowed coefficients. By the [A16 sharp two-letter gate](binary-cusp-trace-ancestry-agent16.md), with u=exp(i sigma), every allowed t satisfies |t|-Re(t conjugate(u))<=2H^2. Hence
    |a| cos^2((x-B)/2)<=H^2,
    |b| cos^2((y-B)/2)<=H^2.
Put D=cos((x-B)/2)cos((y-B)/2)>0. Then L=|lambda| satisfies
    L D^2<=H^4.                                             (1)
The cosine product identity and |x-y|<=h give
    2D=cos((x-y)/2)+cos((h-2B)/2)
       >=cos(h/2)+cos((h-2B)/2)
       =2 cos(B/2) sin((A+gamma)/2).
Therefore a new explicit cap (valid also when omega=pi) is
    L <= H^4/[cos^2(B/2) sin^2((A+gamma)/2)].                (2)
No symmetry, diagonal factor, or deeper ancestry bound is assumed. The projection gate also gives, for omega<pi,
    L <= H^2/[4 cos(omega/2) cos(h-omega/2)].                 (3)
Indeed the two positive projection cosines are cos(x-omega/2) and cos(y-omega/2), whose product is minimized at x=0 or y=0 by the same fixed-sum product identity. This uses the [A75 rotated coefficient half-plane](binary-cusp-global-coefficient-agent75.md).

## 2. Positive endpoint theorem

**Theorem.** There is an absolute delta>0 such that every residual activity satisfies |lambda-4|>=delta. In particular, assuming the already established strict cardioid confinement and open full-density neighborhoods of its nonreal boundary, every possible limit of residual activities on the cardioid boundary is the negative real endpoint -4/27. The latter is not excluded here.

Proof. Suppose lambda_j->4 along hypothetical proper-unbounded residuals. Use A24's preceding theorem to pass to limiting A,B with A,B>0, omega<=pi, and |A-B|>0, and limiting gamma>=0 after conjugation (conjugation preserves convergence to real 4). This uses the absolute positive angular gaps from one-sidedness and symmetry, rather than assuming any convergence of W. Root factors have moduli in [1/27,4] and can be passed to a subsequence as well. The lift theta_j=sigma_j+gamma_j is bounded strictly between -2pi and 2pi, uniformly away from those endpoints by the one-sided gap, so exp(i theta_j)->1 implies sigma+gamma=0. Thus gamma=A-B>0 and sigma=-gamma. The limiting root angle sum is -pi, hence A>=pi/2 and x+y=2A-pi. Also A+B<=pi implies
    0<=A-pi/2<=gamma/2,
so sin A>=cos(gamma/2)=H. The limiting H is strictly between 0 and 1 because gamma>0 and A<pi.

In the identity for D from Section 1 the limiting cosine sum is cos((h-2B)/2)=cos(gamma-pi/2)=sin gamma, and |x-y|/2<=A-pi/2. Hence
    2D>=sin A+sin gamma>=H.
Passing (1) to the limit gives 4D^2<=H^4. But 4D^2>=H^2>H^4 because 0<H<1. Contradiction.

Equivalently the limiting endpoint angular data would force
    L <= 4 H^4/(sin A+sin gamma)^2 <= 4 H^2 < 4.
The uniform separation follows by the sequential criterion. For the cardioid-boundary conclusion, the [A16 nonreal boundary neighborhood theorem](siegel-boundary-pointwise-density-agent16.md) independently verified by A73 and A74 excludes every nonreal boundary point as a limit of proper closures. The real boundary points of C_2 are 4 and -4/27, by the explicit parametrization lambda=-4mu/(2+mu)^3 with |mu|=1 (or the known cardioid geometry). The only remaining boundary accumulation point is therefore -4/27. This does not imply the actual existence of a residual approaching that endpoint.

## 3. Uniform stability of the forbidden-word condition

The robust elliptic-limit lemma of the preceding manuscript extends from one letter to any fixed length word of allowed substitutions. In fact, assume residual W_j with angles converging to A,B in the compact nondegenerate angular region established there. Let t_{i,j}->t_i!=0 for i=1,...,m, every g_{t_{i,j}} preserving W_j. A limiting word H=g_{t_1}...g_{t_m} can be neither identity nor nontrivial elliptic.

First suppose some t_i/|t_i| differs from u=exp(i(B-A)). Cyclically rotate the word to make t_i last (cyclic rotation is conjugacy because each factor invertible). Write H=P g_{t_i}. If H is identity or elliptic, positive powers of H approach H^{-1}. Therefore H^k P approaches g_{t_i}^{-1}. For the same fixed large k, the corresponding actual words H_j^k P_j preserve W_j and approach H^k P. Append g_{q u_j} and use exactly the transverse normalized trace from the preceding manuscript, with t=t_i and v=u. At q=|t_i| the limiting inverse-product trace is 2 cos(phi/2) strictly between -2 and 2, where exp(i phi)=t_i/(|t_i|u) and 0<phi<2pi. Its imaginary part changes sign transversely as q varies. The fixed large k and all sufficiently large j preserve the strict modulus margin and the opposite signs on a short interval. An elliptic actual word follows by the intermediate value theorem, contradicting A73.

If all t_i lie on the positive ray of u, every g_{t_i} preserves the closed cone S in the sphere. Indeed for nonzero finite w in S, t_i/w lies in S, so g_{t_i}(w) lies in 1+S subset S. The image of 0 is infinity and that of infinity is 1, so g_{t_i}(S) is a proper subset of S (in particular 0 is omitted). The inverse of an elliptic or identity word preserving S would preserve S by recurrence; then each factor would preserve S bijectively by extracting its inverse using the other factors. This contradicts the strict inclusion. This argument needs only A,B>0 and aperture at most pi.

Consequently any fixed word length and any compact coefficient annulus has a uniform positive separation of its possible projective words from every compact subset of the nonidentity elliptic locus and from identity, over all residual parameters and cones. This is a compactness assertion, not a uniform distance from parabolic endpoints (elliptic traces can approach parabolic trace 4). More precisely, if a sequence of such bounded-coefficient words converges projectively to a nonsingular map, that map cannot be elliptic or identity. This strengthens the fixed-parameter no-reversibility gate to varying parameters without assuming convergence of W. It is valid for both strict cones and half-planes.

## 4. Formal evidence and scope

[PositiveEndpoint24.lean](../sims/PositiveEndpoint24.lean), exact blob fbb2f034edf62cd9601df3429e585aafb1318808, passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using warningAsError and --error=hasSorry. Four named ordered-field declarations, each depending only on propext, Classical.choice, Quot.sound: cross-multiplied root product, H^2<H, strict endpoint exclusion, quantitative cap L<=4h^2 if H<=h. Trigonometry, angle selection, limiting compactness, and complex Mobius dynamics are conventional analytic arguments, not fully Lean formalized.

This is a new conditional exclusion of an entire neighborhood of +4 and a general parameter-uniform word obstruction. The negative real endpoint, genuinely asymmetric interior residuals, and full binary dichotomy remain open. No original-problem count and no claim of independent review or external novelty clearance.
