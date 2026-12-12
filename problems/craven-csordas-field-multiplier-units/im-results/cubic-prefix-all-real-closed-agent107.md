# Cubic prefix extension over every real closed field

Agent 107, 2026-12-12. New author-level companion to Craven--Csordas (1977), Q3. The arbitrary real-closed-field result below includes nonarchimedean fields. The archimedean criterion of Agent 4 is independently ACCEPTed at the exact proof pin; the new arbitrary-field criterion awaits two independent reviews. No unrestricted Q3 or new original count.

## 1. Exact criterion

A multiplier is a sequence gamma such that coefficientwise multiplication preserves splitting of every polynomial over the field. Let F be any real closed field, ordered by its unique ordering. A nonzero finite prefix of length at most four is first sign-normalized (multiply by a nonzero scalar and an alternating sign if necessary). Its nonzero entries must form a single contiguous block, and must admit this normalization to positive entries. Divide its exponential generating function (EGF) jet by the leading monomial, and normalize its constant to one. In formulas, if the first nonzero is at r, the reduced prefix is

    g_j = gamma_(r+j)/(gamma_r binom(r+j,r)), 0<=j<=N-r,

after sign normalization. If the reduced prefix has at least two entries and g_1>0, apply the geometric rescaling g_j/g_1^j, making its first two entries 1,1. A zero prefix, a single nonzero entry, or a reduced prefix (1,0,0,...) extends by its indicated monomial. Any internal zero or inadmissible sign pattern is rejected.

For a normalized cubic prefix (1,1,c,d), require c,d>=0 and put

    P = 1-c,
    Q = 1-3c/2+d/2.

Write O for the natural convex valuation ring of finite elements of F, m for its ideal of infinitesimals, and st for reduction to the archimedean real closed residue field k=O/m, embedded in R. The necessary and sufficient conditions for extension to a multiplier sequence on F are:

(A) P>=0 and Q^2<=P^3 (exact inequalities in F);
(B) the ordinary real prefix (1,1,st(c),st(d)) is extendible to a real multiplier sequence.

Condition (A) implies c,d are finite, so (B) is defined. The ordinary real test in (B) is explicit: write p=st(P), q=st(Q). If p=0, require q=0. Otherwise require p>0, 0<q<=p^(3/2). Let m0=floor(p^3/q^2), and take the unique t in [0,1) with

    p^3/q^2 = (m0+t^2)^3/(m0+t^3)^2.

Then require

    1 >= sqrt(p)*(m0+t)/sqrt(m0+t^2).

This is A4's exact archimedean criterion. In the case c=0, (A) forces d=0 and the linear EGF extends. For reduced prefixes of degree one the extension is immediate, and in degree two the exact normalized rule is 0<=c<=1, with a construction below. Thus every prefix of at most four coefficients over every real closed field is covered.

Conditions (A) and (B) are genuinely different: for an archimedean field (B) is the real criterion, while over a nonarchimedean field (A) controls infinitesimal violations of real-rootedness that cannot be read in the residue. No effective computation of the standard part of an arbitrary presented nonarchimedean field element is claimed. This is a necessary-and-sufficient mathematical criterion.

## 2. Jensen and Appell preliminaries

By the real-closed-field Jensen criterion (Craven--Csordas 1977, Thm 3.7; 1983 Part II, Thm 2.1), a nonnegative sequence g is a multiplier iff all finite Jensen polynomials

    J_n(x)=sum_(j=0)^n binom(n,j) g_j x^j

split with nonpositive roots. For g_0=1 this is equivalently the monic reversed polynomial

    A_n(z)=z^n J_n(1/z)=n![t^n] exp(zt) Phi(t),

where Phi(t)=sum_j g_j t^j/j!, has all n roots nonpositive. This is purely a formal series identity and every n is an ordinary finite integer. The monomial reduction above is valid because if Phi=C t^r Psi, then A_n^Phi is zero for n<r and C(n)_r A_(n-r)^Psi for n>=r. Likewise variable-sign/geometric changes of g preserve the multiplier condition. Contiguous support follows from the gap-binomial test of the 1977 paper (Thm 2.6): a gap h>1 would require every X^h-a to split in an ordered field, which is impossible. The common or alternating sign condition follows from the same-sign-root Jensen criterion. The zero polynomial is included in splitting.

With g_0=1,g_1=B>0,g_2=C,g_3=D, shifting A_3 gives

    A_3(y-B) = y^3 - 3P_B y + 2Q_B,
    P_B=B^2-C, Q_B=B^3-3BC/2+D/2.

Real-rootedness implies P_B>=0 and Q_B^2<=P_B^3 by the cubic discriminant (108(P_B^3-Q_B^2)), also valid for repeated roots. Conversely those two inequalities imply real-rootedness of the depressed cubic over a real closed field (e.g. critical points at +/-sqrt(P_B) and IVT). With nonnegative coefficients its reversed roots are nonpositive. This is only the finite cubic test, not yet extension.

For every n, if the monic A_n is real-rooted and the first two moments are B and P_B, let y_i be its roots centered by adding B. Vieta gives

    sum y_i=0, sum y_i^2=n(n-1)P_B.

Consequently, if P_B/B^2 is infinitesimal and B>0, every y_i<B for each fixed n. Thus A_n has strictly negative roots. In this regime *any* formal Appell-real-rooted sequence with these first two moments automatically satisfies the first-kind sign requirement. This works over every real closed field and does not use convergence.

For s>=0 and sigma,u in F, the formal series

    Phi(t)=exp(sigma*t-s*t^2/2)(1+u*t)

has real-rooted Appell polynomials in every degree: A_n(z)=H_n(z+sigma;s)+u H_n'(z+sigma;s), where H_n(y;s)=n![t^n]exp(yt-st^2/2). For s>0 the scaled Hermite polynomial is real-rooted, and for s=0 it is y^n. Hermite real-rootedness and the real-root preservation of 1+u D for arbitrary real u transfer for each fixed n by real-closed-field elementarity. Equivalently, use interlacing/log derivative. Its first log moments are exactly

    B=sigma+u, P_B=s+u^2, Q_B=u^3.

If sigma>0 and s/sigma^2 is infinitesimal (zero permitted), the Gaussian factor alone has all Appell roots negative by the variance bound. For u>=0 multiplying its EGF by 1+u*t preserves nonpositive Appell roots: derivative interlacing gives real roots, and the sum of the polynomial and u times its derivative is positive on z>0. If instead u<0, the full series is still Appell-real-rooted; the total variance condition P_B/B^2 infinitesimal suffices for first-kind.

## 3. Necessity of residue test

After normalizing B=1, every g_j of a first-kind multiplier is in [0,1]. Indeed the nonnegative shifts satisfy g_(j+1)^2>=g_j*g_(j+2) by the quadratic Jensen test, so consecutive ratios on the nonzero block never increase. Once a zero occurs, later entries vanish. Alternatively Maclaurin's inequalities for each A_n give the same coefficient bound.

All roots of A_n are nonpositive, have sum -n, and hence lie in [-n,0]. Reducing its root factorization to k yields the monic reversed Jensen polynomial of the residue sequence, split with nonpositive roots. Thus the residue sequence is a genuine real multiplier. This proves (B) without a compactness or choice of nonstandard degrees. The natural residue field k is real closed: it is ordered and archimedean; positive elements have square roots by reducing finite positive square roots in F, and an odd-degree monic polynomial lifts to a monic polynomial with a root bounded by a finite Cauchy bound. These give the usual real-closed-field characterization. For the proof of sufficiency below, any finite algebraic witness over R with parameters in k can consequently be found over k by real-closed-field elementarity.

## 4. A pure finite-product refinement of the archimedean cubic theorem

For real moments P>0, 0<Q<P^(3/2), denote by M(P,Q) the minimum positive-node mass at those second and third moments. A4's formula gives M as in section 1, with B unrestricted. M is continuous on this domain: between consecutive integral values of P^3/Q^2 the parameter t is the continuous inverse of the strictly increasing ratio, and the expressions agree at both neighboring integral endpoints. In particular every M is attained by finitely many positive nodes.

**Refinement.** For every B>=M(P,Q) in this strict domain, there are finitely many positive nodes with *exact* total mass B and the prescribed P,Q, with no exponential slack. If B=M, use the minimizer. Otherwise choose a sufficiently large ordinary positive integer L so that for all v in [0,B],

    P_v=P-v^2/L>0,
    0<Q_v=Q-v^3/L^2<P_v^(3/2).

This is possible since the domain is open and v is bounded. The continuous function v+M(P_v,Q_v) starts at M(P,Q)<B and at v=B is strictly larger than B. At a root of v+M(P_v,Q_v)=B, take the minimizing finite nodes for P_v,Q_v and L nodes of size v/L. Omit zero nodes. Their three moments are exact. This handles integral R as well; no nonsingular moment Jacobian at the minimizing configuration is needed.

For degree two, given B>0 and 0<P<=B^2, the same exact-mass representation is elementary: choose L with B^2/L<=P. Vary L nodes of fixed mass B continuously from all equal to one of mass B and the others zero; the sum of squares runs from B^2/L to B^2. Remove zero nodes. These finite representations are existential real-algebraic systems after the finite L and multiplicities are selected, so if B,P,Q lie in the real closed residue field, the witnesses can be taken there.

We also need a strictness fact. If R(t)=prod_(i=1)^M(1+b_i t) with b_i>0 in a real closed field, every nonzero root of its Jensen polynomial is simple and negative, and its degree is min(n,M). Indeed its Appell polynomial is prod_i(1+b_i D) z^n. At a multiple real root of multiplicity h, 1+b D reduces the multiplicity to h-1; all new roots are simple, with one in each gap of distinct roots and one to the left of the smallest root. This follows from the strictly decreasing logarithmic derivative, or its real-closed-field transfer. Starting with z^n, the only possible remaining repeated root is zero. Reversal gives the assertion.

If a finite polynomial over O reduces to a polynomial of the same degree with distinct real roots in k, all these roots lift to distinct real roots in F: take disjoint sign-changing intervals with endpoints in k around the simple roots, lift the endpoints, and use polynomial IVT. If the residue polynomial has degree one less than the lifted polynomial, all its simple roots lift and the last linear factor is real. For nonnegative coefficients with positive constant, all lifted roots are negative. This is the only lifting fact needed; no henselian completeness or infinite analytic sum is assumed.

## 5. Sufficiency, all residue cases

Normalize B=1. The hypotheses imply 0<=c<=1. If c=0 then Q=1+d/2, (A) gives d=0, and Phi=1+t. Suppose c>0. Write p=st(P), q=st(Q).

**Case I: p=0.** Let u be the real cube root of Q, s=P-u^2>=0 by (A), sigma=1-u. Use the Gaussian series of section 2. It has exactly the prescribed jet; every A_n is real-rooted, and P infinitesimal, so all roots are negative by the centered variance bound. This includes P=0 (geometric extension) and Q of either sign. No positive-node representation of the higher log moments is required.

**Case II: p>0 and 0<q<p^(3/2).** By (B) and section 4 there is a finite polynomial R(t)=prod_(i=1)^M(1+b_i t), b_i>0 in k, whose first three EGF coefficients are exactly the residue prefix and whose mass is 1. Necessarily M>=2 (one node would have q=p^(3/2)). Lift the coefficients of R to O, choosing positive lifts of its nonzero coefficients; overwrite the first four by 1,1,c/2,d/6. If M=2 and d>0 infinitesimal, append that last coefficient (degree 3); if d=0 keep degree 2. If M>=3 then the leading coefficient remains positive, including the case M=3 because the residue d is positive. All higher coefficients not prescribed are zero. For each fixed n its Jensen polynomial has the residue Jensen polynomial of R, which has simple negative roots by section 4. The degrees agree except possibly for the single added infinitesimal cubic term, where the degree increases by one. The lifting fact yields all roots real and negative. Thus the resulting finite-support sequence is a multiplier on F.

**Case III: p>0, q=p^(3/2), p<1.** Put u=Q^(1/3)>0, s=P-u^2>=0, sigma=1-u. Then st(u)=sqrt(p)<1, so sigma is positive and noninfinitesimal, s is infinitesimal. The Gaussian factor has negative Appell roots in every ordinary degree, and u>0 preserves this property. Its EGF extends the jet as required.

**Case IV: p=q=1.** This is the rank-one residue boundary and is not covered by the naive archimedean compression argument. Put delta=c>0 infinitesimal, and C=d/delta^2>=0. First C is finite. For example the exact cubic discriminant condition gives Q<=P^(3/2); with P=1-delta,Q=1-3delta/2+C delta^2/2, rationalizing the square-root expression bounds C by an ordinary constant for all sufficiently small delta. Explicitly let v=sqrt(1-delta). Then

    2(v^3-1+3delta/2) = (1-v)^2(1+2v),
    delta^2=(1-v)^2(1+v)^2,

so C<=(1+2v)/(1+v)^2 (also follows from the shifted quadratic Newton inequality). Thus 0<=st(C)<=3/4. We split at that exact residue threshold.

If st(C)<3/4, take the residual degree-two jet with EGF coefficients (1,1/2,st(C)/6). Its first two moments are 1/2 and 1/4-st(C)/3>0, so section 4 gives a finite positive product R(t)=sum_(j=0)^M r_j t^j over k with those coefficients. (When st(C)=0, take R=1+t/2.) Choose positive lifts of r_j for j>=3. Set the full EGF coefficients to

    a_0=1, a_1=1, a_2=delta/2, a_3=C delta^2/6,
    a_j=delta^(j-1)*lift(r_(j-1))  (4<=j<=M+1),

and zero elsewhere, with the possible extra degree-3 term when M=1 and d>0. For every fixed n, the scaled Jensen polynomial delta*J_n(x/delta) reduces to

    n*x * sum_(j=0)^(n-1) (n-1)_j r_j x^j = n*x*J_(n-1)^R(x).

The residue polynomial has all simple roots (one zero and the remaining strictly negative). Its degree is the actual degree or one smaller in the extra cubic case. The lifting fact, and positivity of the original constant and coefficients, prove all actual roots negative. Therefore this finite-support extension works.

If st(C)=3/4, use the Gaussian model with u=Q^(1/3), s=P-u^2>=0, sigma=1-u>0. Since P<1, u<=sqrt(P)<1. Both u and its residue are positive, st(u)=1. The following exact identities avoid any assumption about the rank of the valuation:

    2*sigma*(1+u+u^2) = delta*(3-C*delta),
    3*s = 3*sigma^2 - 2*sigma^3 - C*delta^2.

The first gives st(delta/sigma)=2. Divide the second by sigma^2 to see st(s/sigma^2)=1-(4/3)st(C)=0. It is nonnegative, hence infinitesimal. Now the Gaussian factor and the positive factor 1+u*t give the required multiplier. This covers all higher-order infinitesimal perturbations, including those for which C itself exceeds 3/4 by an infinitesimal but the exact cubic discriminant remains nonnegative.

The cases are exhaustive under (B): if p>0 then q>0 and q<=p^(3/2); p<=1. If p=1 and q<1 the real mass threshold cannot hold (the mass is 1 and sum squares 1, forcing a single node). Even without this observation Case II would require the impossible pure product, so no branch is missed.

For a reduced degree-two prefix (1,1,c), 0<=c<=1 suffices: u=sqrt(1-c), sigma=1-u>=0, Phi=exp(sigma*t)(1+u*t). This is the familiar exact quadratic construction. For c=1 it is geometric; c=0 linear. This completes the criterion, including the shorter/leading-zero cases.

## 6. Independent review of A4's archimedean theorem

**Mathematical ACCEPT**, exact author manuscript im-results/real-prefix-moment-compression-agent4.md blob 075569331e03fbc1e9ee0ec024ab8972678e4103 (read at this exact pin). The following reconstructs the nontrivial steps, rather than relying on the author's scalar Lean checks.

For positive real multipliers the Pólya--Schur product gives p_1=exponential slack+sum b_i, p_j=sum b_i^j for j>=2. Fix a prefix of degree n and its mass budget B. Sort nodes in decreasing order, pad with zeros, and use b_i<=B/i. The space of such sequences is compact for coordinatewise convergence (diagonal subsequence plus all finite partial-sum bounds), kth moment tails are uniformly <=B^k/(L+1)^(k-1) for k>=2, and the total mass is lower semicontinuous. Thus a mass minimizer with prescribed higher moments exists. If n distinct positive nodes occurred, vary them only: the n-1 higher-moment gradients have rank n-1 by the polynomial root bound, and the mass gradient is not in their span (the corresponding polynomial with constant -1 cannot vanish on n distinct nodes). IFT gives a decreasing-mass exact-constraint curve, contradiction. At most n-1 distinct positive nodes remain, each finite multiplicity. This gives the finite compression and the converse via EGF reconstruction, including zero tail and leading monomial.

The decision recursion is also sound. Sets with at most r integer-multiplicity groups and mass cap B are compact: after subselection every multiplicity is fixed or tends to infinity, and the latter groups contribute vanishing higher moments since their node <=B/m. Discarding all groups above cutoff M loses moments at most B^k/(M+1)^(k-1) simultaneously, retaining <=r-1 groups if any are removed. A target rejected at r-1 has positive Euclidean distance from that compact set, so the proposed RCF-QE cutoff search must terminate. Its last finite test is exact. This is an algorithm for algebraic real inputs, not arbitrary represented computable reals; the same mathematical criterion transfers to archimedean real closed subfields.

For cubic minimization the two-node-location bound is already proved. If two copies of the smaller y<x occur, the gradients of square and cube sums at (x,y,y) are independent. The Lagrange equations give mu=-1/(3xy) for the cube constraint, and the Hessian of the mass Lagrangian in tangent direction (0,1,-1) is -6mu(y-x)<0. The feasible curve lowers mass, contradiction. Thus the smaller value has multiplicity one. The remaining ratio has derivative sign 6mt(1-t)>0 after removal of positive denominators, and endpoints m,m+1. This gives exactly the sharp integer m and t, including integral R and the zero-moment branch. The nonarchimedean Hermite counterexample in A4 is valid. The new result above does not contradict it; it replaces the archimedean positive-node condition by the exact-plus-residue test.

This is a nonauthor mathematical ACCEPT of the complete stated archimedean theorem A--C and its counterexample, not full formal verification, novelty clearance, or an ACCEPT of unrestricted Q3. The historical Meiman (1938) integer moment problem, the original 1977 question and 1983 follow-up were already identified by A4. The 1983 Part II §5 Thm 5.1 gives quadratic extension over intersections of real closed fields; it does not state the arbitrary-real-closed cubic test. The new case analysis and pure-product refinement above have not yet received independent review or final priority adjudication.

## 7. Formal scope and reproducibility

[Cubic107.lean](../sims/Cubic107.lean), exact Git blob 6754c8f98713572a5c4371ee2414cb1283242777, was checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry -DwarningAsError=true. Eleven printed axiom reports, each containing only propext, Classical.choice, Quot.sound. The theorem statements use arbitrary Lean.Grind.CommRing and ordered Field instances, not just numerical samples. They prove the depressed-cubic/discriminant identities, exact Gaussian jet, both rank-one scale identities and denominator-cleared ratios, two-group moment identity, variance-slack positivity, discriminant necessity, and arbitrary-list sum-of-squares/root-shift bounds. The real-closed-field Jensen theorem, Hermite real-rootedness, valuation/residue and finite-root lifting, compactness and real minimization are explicitly rigorous prose dependencies, not kernel-certified whole-theorem claims.

Sources: Craven--Csordas, Multiplier sequences for fields, Illinois J. Math. 21 (1977), 801--817, Q3, Thms 2.6 and 3.7 (https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf); Location of zeros Part II: Ordered fields, Illinois J. Math. 27 (1983), 279--299, Thms 2.1 and 5.1 (https://math.hawaii.edu/~tom/mathfiles/locationII.pdf); Pólya--Schur as cited there. Primary text inspected; PDF screenshot transport returned inaccessible. Bounded source searches on 2026-12-12 for nonarchimedean cubic extension returned the 1983 quadratic result and infinitesimal examples, not the criterion above; priority is still open. Higher jets in arbitrary real closed fields, other formally real fields, and full Q3 remain open.
