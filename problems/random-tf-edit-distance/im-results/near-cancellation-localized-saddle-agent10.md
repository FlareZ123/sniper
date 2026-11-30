# Localized-allocation saddle: completion of the strictly balanced mesoscopic window

Agent 10, 2026-11-30. Companion to [critical saddle](near-cancellation-critical-agent10.md), [mesoscopic deterministic completion](near-cancellation-mesoscopic-agent10.md), and [connected entropy-polytope fine law](near-cancellation-entropy-polytope-agent10.md). This treats the large quadratic-allocation-weight part of the mesoscopic regime for strictly balanced nonzero edge fields. In combination with the earlier theorems it covers every near-cancellation degree shift of polylogarithmic size for strictly balanced edge fields, with the appropriate deterministic or common-normal-centered nondegenerate law. Independent review and priority assessment pending.

## 1. Statement

Use the shifted second projection

    (X(P)-K(p_n)m^t)/(K(p_n)m^(t-1))
      = -C_0+c_0 E_0+kt mu^2/2+Z_n(P)+o_P(1/U),
    Z_n(P)=c dot E(P)-(t/2)||F(P)-mu e||^2,

where U=sqrt(2 log n), h=B(n), mu is the near-cancellation degree shift, e is 1 on singletons and 0 otherwise, d=2^k-1, and sigma^2=||c||^2>0. Suppose the edge array is strictly balanced:

    V(S)=sum_(nu:J_nu subset S)c_nu^2 < |S| sigma^2/k
                     for every nonempty proper S subset [k].

Let g be its signed coefficient symmetry order and N=(n)_k/g. Assume

    Delta=|mu|-U >> U^(1/3),      Delta=o(U),
    q_0=h/[t(|mu|-h)] >> U^(2/5).

This is exactly the mesoscopic range complementary to bounded rho=t q_0^5/(2h^2) in the entropy-polytope note, along subsequences with rho->infinity.

Define the noncentral Gaussian cumulant and variance as in the critical note:

    K_n(q)=sigma^2 q^2/2 -(d/2)log(1+tq)
                          -(k mu^2/2)tq/(1+tq),
    V_n(q)=K_n''(q)=sigma^2+d t^2/[2(1+tq)^2]+k mu^2 t^2/(1+tq)^3.

Let q=q_n be the unique sufficiently large positive solution of

    q K_n'(q)-K_n(q)+log(q sqrt(2 pi V_n(q)))=log N,                 (1)

and put x_n=K_n'(q), m_F=mu tq/(1+tq), A_n=t mu/(1+tq)^(3/2). The solution exists and q~q_0, so q>>U^(2/5), q=o(U^(2/3)). In particular |A_n|->infinity.

**Theorem.**

    q(max_P Z_n(P)-x_n) => standard Gumbel.                         (2)

The deduplicated upper process is PPP of intensity exp(-y)dy, independently of the limiting common standard normal E_0. A nonempty root-edge predicate multiplies intensity by the same Bernoulli(p_0) orientation-filter probability as in the earlier notes. Let R=sqrt(1+tq)(F-m_F e). Decompose R into its e-perpendicular projection R_perp and scalar Z=e dot R/sqrt(k). The upper-point marks converge to independent R_perp, standard Gaussian on e-perp, and sqrt(k) A_n Z, a centered Gaussian of variance sigma^2 (sign immaterial). These marks are independent of upper score marks, with the usual finite coefficient-preserving orientations. This refines the critical mark covariance in the regime where its singleton-sum direction collapses.

For X use the deterministic center including -C_0+kt mu^2/2+x_n and scale K(p_n)m^(t-1)/q, subtracting the random common shift when c_0 is nonzero. The uniform second projection error o_P(1/U) is negligible. The law is nondegenerate and deterministically centered when c_0=0.

## 2. Saddle scale and exact entropy identity

The algebraic identity from the critical note is

    qK_n'(q)-K_n(q)=sigma^2 q^2/2+(k/2)m_F(q)^2
                  +(d/2)[log(1+tq)-tq/(1+tq)],
    m_F(q)=mu tq/(1+tq).

At q equal to a fixed multiple a of U/(t Delta), we have |m_F|=U+Delta(1-1/a)+o(Delta). The difference from kU^2/2 of its squared-row term is of order U Delta, negative for a<1 and positive for a>1. The edge term q^2=O(U^2/Delta^2)=o(U Delta) by Delta>>U^(1/3). The logarithmic terms in (1), including log V_n=O(log U), are negligible. Thus the solution is bracketed between any two fixed multiples with a<1<a', giving q~U/(t Delta)~q_0. As in the critical note, the derivative of the left side of (1) is q V_n+1/q+V_n'/(2V_n)>0 for all sufficiently large q, since V_n>=sigma^2 and V_n'/V_n>-3/q. Hence the large solution is unique. At it,

    k m_F^2+sigma^2 q^2=k U^2+O(log U).                            (3)

Here the O(log U) error is o(q^2). This relation will exactly cancel the degree rarity against the reduced edge entropy in overlap diagrams.

## 3. Relative contracted Gaussian integral

The new point is that V_n(q) need not stay bounded. The weighted root integral is still

    E exp[-q t||F-mu e||^2/2]
       =(1+o(1))(1+tq)^(-d/2) exp[-k mu^2 tq/(2(1+tq))],           (4)

by linear tilt at m_F e, completion of the square and fixed-dimensional tilted Berry–Esseen integration. This is uniform for |mu|=O(U), q<=O(U). Under the weighted root law R=sqrt(1+tq)(F-m_F e) has asymptotically standard Gaussian density in relative fine boxes. More precisely, for R in a ball of radius sqrt(C log U), take a mesh of width U^-L with fixed L arbitrarily large. After the linear tilt the corresponding F boxes have polynomially small widths and their Gaussian probabilities are bounded below by inverse fixed powers of U (the boxes are near the tilt mean). The O(n^-1/2) Berry–Esseen error is negligible relatively. The exact radial likelihood varies by o(1) inside each box for large L. This proves relative approximation for integrals of the weights below, not merely weak convergence. The weighted probability outside the ball is smaller than any prescribed inverse power of U by factoring half the radial kernel, as in the subthreshold proof.

For threshold x_n+y/q, define the residual edge-threshold shift

    D(R)=x_n+y/q+t||F-mu e||^2/2-sigma^2 q
        =-A_n e dot R + t/(2(1+tq))(||R||^2-d)+y/q.

We need the following Gaussian integral, including when |A_n| diverges:

    E_G exp[-D(G)^2/(2sigma^2)]
        ~ sigma/sqrt(sigma^2+k A_n^2).                             (5)

Here G is standard Gaussian in dimension d. If A_n stays bounded this follows by dominated convergence along subsequences, as in the critical note. In the present regime let B=sqrt(k)|A_n|->infinity, eps=t/(2(1+tq))->0, and write G=G_perp+Z e/sqrt(k) with Z standard normal independent of G_perp. By sign change of Z, the residual has form

    D=-B Z+eps(Z^2+||G_perp||^2-d)+y/q.

For fixed G_perp, restrict |Z|<=B/(4eps) when eps>0. On this interval D as a function of Z is strictly decreasing with derivative of magnitude >=B/2. Change variables from Z to D. The density factor after multiplication by B is bounded by 2 sup phi, so the integral against exp(-D^2/(2sigma^2)) is uniformly bounded, independently of G_perp. For fixed D,G_perp the inverse root lies at Z->0 and its derivative magnitude divided by B tends to 1; the D range tends to the whole real line. Dominated convergence gives the conditional integral times B tending to sigma. The excluded Z tail is superexponentially small relative to 1/B, uniformly in G_perp, by the Gaussian tail. Integrate over G_perp to obtain (5). The same change of variables with bounded continuous test functions proves that under the normalized weight, G_perp remains standard Gaussian, B Z converges to Normal(0,sigma^2), and they are independent. In particular G and D are tight under this additional weight. Restoring the sign of A_n gives the stated marks.

The Gaussian integral argument remains relatively valid for the graph root law of (4): on the truncated R ball use the fine mesh described above. A_n=O(U) and D and all derivatives of its squared exponent have at most fixed polynomial-in-U growth there, so the exponential factor varies relatively by 1+o(1) on sufficiently fine meshes. The outside weighted mass is negligible relative to the order 1/sqrt(V_n), which is at least an inverse fixed power of U. This justifies (5) with relative error and its marked versions for the actual root field. For the contracted coordinate B Z use meshes fine enough to resolve it as well. The same proof applies to products for fixed disjoint tuples of endpoint sets.

## 4. Single-event asymptotics with diverging variance

Conditional on all root rows on the good empirical table, the edge direction H=c dot E/sigma is asymptotically Gaussian with uniform relative moderate-deviation tails. The upper event requires H>sigma q+D(R)/sigma. On |D(R)|<=sqrt(C log U), this threshold is (1+o(1))sigma q, and

    Pr(H>sigma q+D/sigma | root rows)
      =(1+o(1))/(sigma q sqrt(2 pi))
          * exp[-sigma^2 q^2/2-qD-D^2/(2sigma^2)].

We cannot simply discard large D using weak convergence, since the Gaussian integral in (5) vanishes. Instead, first discard the outside R ball by conditional Chernoff at sigma q and the arbitrarily high inverse-polynomial bound from (4). On the retained ball D=O(U), so for threshold sigma q+D/sigma>=0 the optimized conditional Chernoff tilt at that threshold is valid and gives the same exponential without its inverse-q prefactor. For a negative threshold use probability <=1; after factoring exp(-sigma^2 q^2/2-qD), its remaining factor is <=exp(-sigma^2 q^2/2) because D<-sigma^2 q. Thus on |D|>sqrt(C log U) the remaining factor is bounded by either exp(-C log U/(2sigma^2)) or exp(-sigma^2 q^2/2). Choose C sufficiently large to beat the missing prefactor and the inverse of the small factor (5). The bad empirical tables are superpolynomially rare. This proves that the relative edge-tail integration can indeed be restricted to the displayed D range.

Now integrate (4) and (5). Since V_n=sigma^2+k A_n^2+O(q^-2), we obtain

    Pr(Z_n(P)>x_n+y/q)
       ~(q sqrt(2 pi V_n))^-1 exp(K_n(q)-qx_n-y)
       = N^-1 exp(-y)                                             (6)

by (1). The root-mark law is the weighted one from (5), independent of y. Conditional on the weighted root marks, D is tight. Given D in any bounded interval, the conditional tilted edge tail with extra fixed Gaussian boxes on the orthogonal residual directions shows that E-q c is tight under the upper event: the edge-score excess above its threshold is O_P(1/q), the threshold differs from sigma q by O_P(1), and the orthogonal edge coordinates have standard Gaussian limits by the tilted relative tail lemma. This argument also holds for fixed disjoint tuples, whose conditional edge score directions are orthogonal up to negligible covariance error and whose root weighted integrals factor. Thus (6) and the marked probabilities multiply for disjoint identities. Adding a central interval condition on E_0 gives the independent standard normal factor, since its conditional covariance with the tilted directions is O(n^-1/4) and its tilted mean shift o(1). Internal edge marks multiply by the independent Bernoulli(p_n) pattern probabilities.

## 5. Overlap at localized allocation

The shrinking root cap needed here must reflect the effective edge entropy rather than the original log n. Choose

    r_n=q^-1/2 (q^(5/2)/U)^(1/2),
    b_n=sqrt(q).

Then r_n sqrt(q)->infinity and U r_n=o(q^2), by q>>U^(2/5); b_n->infinity and b_n=o(q). Require good upper events to satisfy

    ||F-m_F e||<=r_n,       |E_nu-q c_nu|<=b_n
                             for each nonzero c_nu.                 (7)

These conditions remove no upper identities whp and preserve the disjoint-event asymptotics. Indeed under the exact relative upper law (6), the root R and the edge residual E-q c are tight by Sections 3–4. Thus the relative single-event probability of cap failure is o(1). Multiplying by the O(n^k) identities gives the assertion; the same tightness for disjoint joint laws preserves their factorial products. This avoids a crude exponential bound that would lose a polynomial prefactor when q^(5/2)/U diverges slowly.

For a fixed diagram of r distinct good upper identities with v distinct labels, each singleton row is within r_n of m_F. The bounded-sum singleton Chernoff estimate costs at most

    exp(-v m_F^2/2+O(U r_n)+o(1))=exp(-v m_F^2/2+o(q^2)).

Condition on all their endpoint rows and good table; the exterior-edge feature covariance is asymptotically identity on the distinct actual index pairs. On (7) two occurrences of the same actual edge coordinate with different fixed nonzero coefficients are incompatible for large n, since b_n=o(q). Otherwise retain the first occurrence of each coefficient; call the resulting array C_ret. Conditional Chernoff at q C_ret gives

    exp(-q^2 ||C_ret||^2/2+o(q^2)).

Order the distinct identities. If s labels of an event have already appeared, every lost edge coordinate is supported in those s labels. By strict balance the lost squared coefficient norm is <=s sigma^2/k, strictly for 0<s<k. Therefore the retained squared norm is >=v sigma^2/k, with a fixed positive gap if any proper nonempty overlap or strict full loss occurs. If every loss is an equality, take the earliest full overlap: prior label sets are disjoint, and the edge support of the new event would be contained in the disjoint intersections with those prior sets. Strict balance implies connected support, so all its labels lie in one prior k-label set. Equality of full loss and cap consistency gives the identical edge array (both squared norms equal sigma^2), hence the identical deduplicated identity, a contradiction. This is the same connected-support full-overlap argument as in the entropy-polytope note.

Thus every accidental diagram has retained norm squared >=v sigma^2/k+gap with fixed positive gap. Multiply the row and conditional edge bounds and use (3): the probability is

    <= exp(-v U^2/2-Omega(q^2)+o(q^2))=o(n^-v),

because q^2>>log U. Superpolynomially bad tables are negligible. There are finitely many role coincidence patterns of every fixed r, each with O(n^v) labelings. All overlap contributions vanish. For disjoint identities (6) gives the product factorial limits. Bonferroni for zero counts and refinement of upper windows and mark boxes give the stated marked Poisson process, including independent E_0 and the Bernoulli orientation filter. This proves (2).

## 6. Combined strictly balanced coverage

For a fixed strictly balanced nonzero edge array, the fine nondegenerate maximum laws now cover the following sequence regimes, with all centers explicit:
- subthreshold and critical |mu|<=U+C U^(1/3): saddle with variance prefactor (critical note);
- mesoscopic excess >>U^(1/3), o(U): if q_0^5/h^2 stays bounded use the connected entropy-polytope integral; if it tends to infinity use the localized saddle above (subsequences if it oscillates);
- fixed fractional superthreshold |mu|/U->theta>1: marked degree cloud with Gaussian edge marks and higher-row penalty;
- diverging |mu|/U within the polylogarithmic projection range: pure degree cloud at its larger scale.

In the last range it joins the first-order fully canceled law under the overlapping condition |mu|>>U^3. In the mesoscopic crossover the distinction q_0~U^(2/5) is precisely whether the allocation penalty remains a finite weight over the entropy polytope or localizes the row degrees at a single allocation. For nonstrict or disconnected edge supports the deterministic o(1) laws are established in the other notes; their fine localized and disconnected cases are not claimed here. These are candidate results pending independent review, with no separate original-problem-count increment.
