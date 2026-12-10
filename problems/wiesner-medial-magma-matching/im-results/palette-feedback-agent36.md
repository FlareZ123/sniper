# Charge-to-palette feedback: universal coefficient > 6.245001

Agent 36, 2026-12-10, issue #4313. **Author-level analytic improvement; independent review requested.** Not an original-problem count increment.

For every sequence of finite commutative medial magmas of increasing order n, let R be the maximum distinct-row histogram overlap. Then
```
liminf R^3/n^2 > 6245001/1000000 = 6.245001.
```
This supersedes [spectral palette clustering](spectral-palette-agent36.md)'s 5.22808225. The main new ingredient is feedback from compulsory mixed charges into the hereditary palette theorem, with a supremum argument and a strict average gap. Full palettes and mass-capturing approximate palettes must be treated differently.

## 1. Inputs and admissible charges

Assume a subsequence D_n=R^3/n^2 -> D <= 6.245001. Inherit the high-cap and small-cap estimates ([A47](cross-threshold-medial-agent47.md), blob c3deec534c30109c1d50c6cc604266d674be38f7), dense palette extraction, local row layers and D>=4 ([A65](palette-core-agent65.md), blob 3e5b0985676687d0dfdb16c53c7a1289a3cde4fd), hereditary active-pair counting ([A65](hereditary-near-agreement-agent65.md), blob d601d70b346a909876f8af18296bb65a13b23146), and the projection/Plotkin core and superheavy charge mechanism ([A36](spectral-palette-agent36.md), blob 2c7e9b0b55afc991f7e576db6322a806c9f0c42f). Also use conditional coverage C1 with t=1/3 and alpha=1 ([A65](conditional-coverage-agent65.md), blob 567bc032d6b7a935da84098f21536169d593454f), which gives mean low-cell mass >=1/4. These analytic dependencies retain their review status.

Write x=sqrt(D), x0=2499/1000, D0=x0^2. The capped row-cell law nu_a puts mass 1/n at min(c_a(ab)/R,1/2) for each b. In any weak limiting distribution of the row laws, almost every nu has no zero atom. Rows with more than epsilon_n*n cells in fibers above R/2 can be discarded with density loss o(1), for suitable epsilon_n->0.

An admissible charge consists, along any further subsequence, of columns W with |W|<=R, a common response palette Q with |Q|<=R, and sets H_a subset Q intersect (a*W). Put l_a=|H_a|/R. For any distinct a,b the histogram overlap restricted to W is at least |H_a intersect H_b|. This definition includes the empty charge and all globally superheavy charges of the spectral theorem. In particular no uniqueness assumption is needed for an arbitrary admissible charge. Let M be the supremum of limiting mean l over ALL such choices on ALL subsequences of the fixed D_n->D sequence. This is a genuine supremum of a nonempty bounded set, 0<=M<=1. Passing to further subsequences in a construction does not change D or the definition of M.

For a fixed charge take a weak limit Lambda of the empirical joint laws (nu_a,l_a) in the compact product space. Almost surely nu has no zero atom. Write h=sup(supp nu)>0, e=E(nu)/D where E(nu)=double integral 1/max(v,w) dnu(v)dnu(w), r=l^2. We prove that for Lambda-almost every point
```
F=(e+r)/(1-h) <= 1,
G=e/(1-h-r) <= F,
M >= G*(1-x+x*F).                                      (1)
```
The denominators are positive. Crucially F is the lower threshold for FULL palettes of dense row populations, whereas G is for approximate palettes capturing nearly all their cell mass.

## 2. Local conditional palette bounds

Fix a support point (nu,l) with no zero atom, t<h, and a small weak neighborhood with l_a>=max(0,l-eta) and a positive uniform lower bound on cell mass above tR (up to R/2 after discarding bad rows). Also specify finitely many positive layer thresholds at continuity points of nu, with the corresponding integrals close from below, as in A65 Section 3. This gives a positive-density set A0 of rows. Dense palette extraction yields A subset A0 of positive lower density with full palette P=A*S contained in an equalizer and |P|<=R. By separating the distinct arguments of that equalizer and applying mediality, P*S is contained in another equalizer, hence a palette of at most R elements.

Consider ANY subset B of A of fixed positive lower density whose full palette P' has m<=R elements. Delete W columns; this changes all row-cell laws by o(1) uniformly in bounded Lipschitz tests, and good high-cell mass remains. Select a shared high colour in the restricted histograms: each selected row has Omega(n/R) distinct colours of restricted multiplicity >tR and <=R/2, so some colour is shared by b=Omega(n^2/R^2)=Omega(R) rows B'. Since H_a lies in the full palette P' for every a in B', Cauchy over P' gives mean normalized pair overlap on W at least (max(0,l-eta))^2/(m/R)-o(1), with the diagonal error at most O(1/b). This is stronger than using the ambient charge palette Q. On the other columns remove the shared high colour and apply the finite layer Cauchy inequalities over P', with normalized pair-overlap budget 1-t minus the W charge. The normalized diagonal error is O(n/(bR))=o(1). The finite layer sum E_0 approximates E(nu) from below as the cutoff decreases and the partitions refine. Thus, writing rho=m/R, the limiting inequalities are
```
E_0 <= D*rho*(1-t) - D*(max(0,l-eta))^2 + o_neighborhood(1).
```
For finite selected thresholds the estimates are uniform over all B with any given positive density lower bound; the constants in b=Omega(R) may depend on that bound. The factor rho can also be handled without a subsequence by keeping D_n. Taking B=A, rho<=1, then refining thresholds, shrinking neighborhoods and t up to h proves e+r<=1-h, E(nu)<infinity, F<=1 and 1-h-r>=e>0. Since E>=1/h, we obtain r<=1-h-1/(Dh)<=1-2/x, so l<1/2 throughout D<=D0. Now for any fixed epsilon>0, take the initial neighborhood and layer thresholds sufficiently accurate to obtain |B*S|/R >= F-epsilon eventually for EVERY B subset A of any fixed positive lower density. The neighborhood choice need not know that lower density: the fixed finite layer approximation is row-wise uniform and only the vanishing diagonal error depends on density.

Next let T subset P capture at least 1-zeta of A's product-cell mass. Markov leaves a positive-density B subset A where each row has at most sqrt(zeta)*n cells with output outside T. Delete W as before and restrict the remaining histograms to T. This costs at most sqrt(zeta)+o(1) mass, and alters each fixed positive-threshold layer integral by at most O(sqrt(zeta)/s) at level s plus the column-deletion error. The same shared high colour and layer argument now uses |T| for the layer denominator, but the overlap on W is charged using the ORIGINAL Q, not T: the rare charged outputs may be entirely absent from T. Thus
```
E_0 <= D*(|T|/R)*(1-t-(max(0,l-eta))^2)+small errors.
```
Taking the finite approximations sufficiently accurate and zeta sufficiently small gives |T|/R >= G-epsilon eventually. This explains the different denominators in F and G. In particular it would be invalid to assert the F bound for such a T merely because T captures almost all ordinary cell mass. The full inequality e+r<=1-h also gives G<=F, by elementary cross multiplication.

## 3. Feedback through hereditary density

Fix the neighborhood and A,P in Section 2 for a chosen epsilon. Give each p in P the A-output cell weight mu(p). Repeat the hereditary active-pair counting proof of A65 Section 1 verbatim with the conditional FULL palette lower bound F-epsilon instead of 4/D-epsilon: every active pair p,q has a positive-density witness population B subset A with B*S contained in P intersect E(p,q), so |P intersect E(p,q)|/R >= F-epsilon. For every fixed zeta>0 and every Y of mu-weight >=zeta, the count is Omega(R^2) uniformly. The density of B may depend on zeta; the local full-palette lower bound was established for every such fixed density. All counting, good-fiber and Cauchy constants are otherwise unchanged.

Apply the weighted covariance projection of A36 Sections 2-3 to this new hereditary threshold. It gives a bounded number of disjoint cores covering all but zeta of the cell mass and having every-subset mean one-hot Gram agreement at least F-2epsilon after choosing the projection accuracy accordingly. Each core has Omega(R) labels. Their union T therefore has |T|/R >= G-epsilon for small enough zeta by Section 2. For a core J the mean distinct-row overlap outside P is at most (1-F+2epsilon+o(1))*R. Choose a cap delta*R with delta>1-F+2epsilon. Uniform subset Gram agreement gives a constant Plotkin bound on the number of owners per colour at counts above delta*R. The capped-histogram Cauchy estimate and deletion of O(R^2) medium cells per core, exactly as in the spectral proof, give superheavy cell mass at least
```
|J|*n*(1-sqrt(delta*(1-F+2epsilon)*D)-o(1)).
```
After summing cores, the globally unique response ownership for multiplicities >R turns this into a new admissible charge with columns T and responses in P*S. The limiting mean (pass to a further subsequence if necessary) is at least
```
(G-epsilon)*(1-sqrt(delta*(1-F+2epsilon)*D)).
```
All error parameters can be arbitrarily small and delta down to 1-F, with positive fixed gap before the n-limit. Since F>=4/D, 1-x+xF>=1-x+4/x>0 for 2<=x<=x0. Consequently by the definition of M the third inequality of (1) follows. This argument compares deterministic lower bounds, so no simultaneous convergence of all the varying cores or charges is required.

## 4. Scalar strict average gap

Let q=nu([0,1/3]); A65 conditional coverage with t=1/3 gives E_Lambda[q]>=1/4 for every joint law, hence E_Lambda[q^2]>=1/16. Put r=l^2. For h>=1/3,
```
E(nu) >= (1-q^2)/h + 3*q^2,
```
since on the event both variables <=1/3 the integrand is >=3, otherwise >=1/h. For h<1/3 we have q=1 and E>=1/h.

At q=0 the AM-GM lower bounds on F,G are respectively
```
fa=(1/x+sqrt(1/x^2+r))^2,  ga=4/(D*(1-r)^2).
```
For F, use r=F(1-h)-e <= F(1-h)-1/(Dh)<=F-2*sqrt(F/D) and solve the quadratic in sqrt(F). For G maximize h(1-h-r). At q=1 the lower bounds are
```
fb=9/(2*D)+3*r/2,          gb=3/(D*(2/3-r)).
```
For h>=1/3 these follow from E>=3 and the denominators. For h<=1/3, q=1, use E>=1/h. The ratio (1/h+D*r)/(1-h) decreases up to h=1/3 because its derivative has numerator D*r+2/h-1/h^2<=D*r-3<0. And h(1-h-r) increases there since r<1/4. Here D*r<=D0/4<3. At intermediate q, linear interpolation in q^2 of the two lower energy expressions at the SAME h proves
```
F >= (1-q^2)*fa+q^2*fb,    G >= (1-q^2)*ga+q^2*gb.
```
This does not require the minimizing h for the two endpoints to coincide.

All four endpoint expressions are nonincreasing in x for fixed r. At x0 let d=x0^2, and use
```
f0=4/d+2*r-d*r^2/4,        f1=9/(2*d)+3*r/2,
g0=4/(d*(1-r)^2),          g1=3/(d*(2/3-r)).
```
The first is a lower bound for fa at x0: sqrt(1+y)>=1+y/2-y^2/8 for 0<=y=d*r<=d/4<2, by squaring (difference y^3*(8-y)/64). Since F<=1, the bound 1-x+xF can only decrease when x is increased to x0 and F replaced by its lower bound. Let b0=1-x0+x0*f0>0 (f0>=4/d). Also f1-f0=((d*r-1)^2+1)/(4*d)>0, and g1-g0=3*(r-1/3)^2/[d*(2/3-r)*(1-r)^2]>=0. Therefore
```
G*(1-x+xF) >= H0 + q^2*K,
H0=g0*b0,    K=x0*g0*(f1-f0)+(g1-g0)*b0.                (2)
```
The omitted quadratic term in q^2 is nonnegative.

Here is an exact strict gap for every 0<=l<=1/2. With c=131/1000, eps=1/100000, the following two endpoint inequalities hold:
```
H0-l+c/16 > eps,
H0+K-l-15*c/16 > eps.                                   (3)
```
Their proof is the finite rational certificate in Section 5. Interpolating (3) at q^2 and using (1)-(2) yields M > l+c*(q^2-1/16)+eps for almost every point of any joint law. Integration gives M >= E_Lambda[l]+eps because the mean q^2 is >=1/16. Take the supremum over all admissible schemes and subsequences: M>=M+eps, impossible. This strict contradiction at D0 proves the theorem, including the liminf statement. There is no assumption of an extremizing charge or convergence of iterated schemes.

## 5. Exact scalar certificate

Clear the positive denominators in (3). For r=l^2 the endpoint polynomials are
```
N0=4*b0-d*(l-c/16+eps)*(1-r)^2,
N1=4*(2/3-r)*x0*(f1-f0)+3*(1-r)^2*b0
     -d*(l+15*c/16+eps)*(1-r)^2*(2/3-r).
```
In ascending degree order, the integer coefficients of 999600000000000*N0 are
```
457446468279229, -6242502999600000, 19881907063441542,
12485005999200000, -15548966927721171, -6242502999600000.
```
Those of 2998800000000000*N1 are
```
980956750663258, -12485005999200000, 36110251572678597,
43697520997200000, -84059377946347068, -49940023996800000,
70664189168005713, 18727508998800000, -35100033741000900.
```
For p(l)=sum_{k=0}^d p_k l^k, on each interval l=(i+t)/40, i=0,...,19 and 0<=t<=1, set
```
Q_j=sum_{k=j}^d p_k*binom(k,j)*i^(k-j)*40^(d-k),
B_s=sum_{j=0}^s Q_j*binom(s,j)*j!*(d-j)!.
```
The scaled Bernstein coefficients of p((i+t)/40) are B_s/(40^d*d!), since t^j=sum_{s=j}^d binom(s,j)/binom(d,j)*binom(d,s)*t^s*(1-t)^(d-s). All coefficients B_s strictly positive, hence the polynomials positive on the whole closed interval. The local exact rational expansion and replay give minimum unscaled Bernstein coefficients >0.00026367 for N0 and >0.00747916 for N1. [Lean scalar certificate](../sims/MedialPaletteFeedback36.lean) checks all 300 integer Bernstein coefficients (20*(6+9)), the exact endpoint square, positivity of the base charge, and the l cap: five declarations PASS, two depend only on propext and three axiom-free. Polynomial expansion and Bernstein basis identity are analytic; the integer enumeration is kernel checked. The accompanying [standalone exact rational replay](../sims/verify_palette_feedback36.py) reconstructs the coefficient arrays and all Bernstein coefficients without external packages.

## 6. Scope and continuation

The genuinely new parts are the conditional full versus approximate palette distinction, its insertion into hereditary spectral clustering, and the supremal feedback/strict average gap. This improves the universal D lower bound from 5.22808225 to 6.245001, a 19.45% improvement in D; relative to the prior A65 4.72410225, 32.19%. No assumption of image-square collapse or fixed-density global palette, no claim of optimality. Independent mathematical review should check the conditional selection uniformity, inherited coverage, the feedback supremum over subsequences, and the analytic Bernstein correspondence. The original MO priority and verified-count gates are unchanged. Further useful targets: exploit exact CDF coverage with charge feedback, simultaneous charges, or improved hereditary edge thresholds from translation quotients.
