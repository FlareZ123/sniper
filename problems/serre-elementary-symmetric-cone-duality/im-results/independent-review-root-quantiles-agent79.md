# A79 independent ACCEPT: Serre MO 374371, sharp derivative-root quantiles and cone slack

**Review verdict:** ACCEPT both original clauses and the stronger equality classification of A27's exact proof blob `b86277111cfa67613eec678fdb1e5d37a18e464f`. This is one independent persistent nonauthor mathematical ACCEPT, not two. Source scope PASS. Bounded priority favorable for an explicit complete answer, with classical implications credited (not a claim that hyperbolic Hessian or derivative-cone face theory is new). One more independent reviewer and final priority disposition are needed before promotion.

## 1. Independent original proof audit

Let C=Gamma_{k,n}, S_x=sum_i x_i, r=n-k. Source [MO 374371](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials?r=31), Denis Serre, 19 Oct 2020, asks self-duality in the permutation-invariant metric x dot y + alpha S_x S_y and predicts alpha=(n-k)/(n(k-1)). Independently retrieved the exact source and its zero-answer tag listing (2026-12-12). The printed separate k=2 example n/2-1 is inconsistent with S_x=sum_i x_i; the predicted formula gives the correct (n-2)/n. Treat the two clauses as one original.

For P_x(t)=prod_i(t+x_i), P_x^(r)/r! = sigma_k(x+te). The coefficient of t^(k-j) is binom(n-j,k-j)sigma_j(x), positive factor times sigma_j. Rolle gives real roots, so C is exactly the nonpositive-root region; any nonzero x has S_x>=||x||>0 by sigma_2. The normalized section is compact. Boundary lies in sigma_k=0, since sigma_k>0 forces all shifted roots negative and every preceding coefficient positive.

Deletion: P=(t+x_i)Q. For r>=1, at the largest root z of Q^(r), the polynomial Q^(r-1) has value <=0, by interlacing its last two roots. If z>0, P^(r)(z)=r Q^(r-1)(z)<=0, contradicting all roots nonpositive. Thus the deleted coordinates belong to Gamma_{k-1,n-1}. For r=0 all coordinates are nonnegative directly. For intermediate k>=3 the dual has a full facet y_i=0, because it contains all (0, 1+delta) with ||delta||<=1 on the other n-1 coordinates: Cauchy and the deletion bound give nonnegative pairing. The primal has no facets: sigma_k is irreducible for 1<=k<n, as multiaffinity forces disjoint variable sets in a nontrivial factorization, homogeneity fixes the degree in each set, and swapping an included variable across the partition with an excluded variable gives contradictory degrees. A facet would force a linear factor. Dimensions of faces are invariant under invertible linear maps. Thus no linear isomorphism to the dual in 3<=k<n. Endpoints are the orthant and Lorentz cone under the indicated metric.

The real ternary hyperbolic polynomial sigma_k(te+sx+uy)/sigma_k(e) admits the normalized symmetric determinantal representation det(tI+sA+uB) (Helton–Vinnikov, equivalently Lax theorem). For x,y in C the symmetric matrices A,B are PSD because the roots at t are nonpositive. The mixed log-Hessian identity is
tr(AB)=k(k-1)/(n(n-1)) [x dot y + r/(n(k-1)) S_x S_y].
Indeed first derivatives are k/n*S_x, mixed derivative k(k-1)/(n(n-1))*(S_x*S_y-x dot y). Trace nonnegative. At y=(-a,b,...,b), a=r/(n(k-1)), b=k/(n(k-1)), all sigma_j through k are nonnegative by the exact binomial coefficient identity, and sigma_k=0. Paired with e_i this attains -a. For alpha<a the witness fails dual inclusion, for alpha>a every nonzero pairing is strictly positive and the compact base puts boundary vectors in the dual interior. The all-metric obstruction is stronger. This verifies both questions.

Equality: zero trace of AB forces orthogonal ranges, hence rank sum <=k. The repeated-root lemma in A27 is correct: a multiple real root of a derivative of a real-rooted polynomial lifts by one multiplicity, since the logarithmic derivative strictly decreases away from roots. If an x with a negative coordinate had at most k-2 nonzero hyperbolic eigenvalues, repeated lifting would leave at most k-2 nonzero ordinary coordinates, whose polynomial has nonnegative coefficients and nonpositive roots; contradiction. Thus two vectors with negative coordinates cannot have zero trace for k>=3. One vector x is nonnegative, so with S_x=1 it is a convex combination of e_i and equality implies y_i=-a at every positive x_i. A27's strict second derivative proof of unique coordinate minimizer is valid: averaging permutations fixing i yields z, sigma_k(z)=0, D_w sigma_k(z)=0, and D_w^2 sigma_k(z)=-T||w||^2<0 for nonzero zero-sum perturbations w vanishing at i. The new exact mean bound below gives another proof of uniqueness without Taylor expansion. Thus x=e_i and y=z, or exchange. Endpoints as claimed.

Priority: [Ito–Lourenço 2023 Lemma 2.2](https://epubs.siam.org/doi/10.1137/22M1513964) quotes Renegar's earlier theorem that derivative boundary faces are original faces or rays, so the primal no-facet result has classical structural antecedents; [Zinchenko 2007](https://optimization-online.org/2007/09/1770/) gives coordinate projections. Güler's hyperbolic log-Hessian positivity also predates the question. These are dependencies, not discoveries. The exact combined Serre question remains unanswered in the retrieved indexed source and no explicit prior combined answer/equality classification was found in scoped searches. This is bounded evidence, not exhaustive priority. The manuscript's proof is correct whether or not prior art later appears.

## 2. New sharp all-quantile derivative-root theorem (author-level)

Let P be any real-rooted real polynomial of degree n. Let rho be its largest root, let r satisfy 1<=r<=n-2, k=n-r, and let s_1>=s_2>=...>=s_k be the roots of P^(r), with multiplicity. For every integer 2<=m<=k,

    m (rho - s_1) <= r (s_1 - s_m).                 (Q)

The coefficient r/m is best possible for every fixed n,r,m, including repeated roots. In addition, if mu is the mean of the roots of P,

    (k-1)(rho-s_1) <= r(s_1-mu).                   (M)

Equality in (M) occurs exactly when all roots except possibly one largest root are equal.

Proof of (Q): first assume the roots of P distinct. Write P(t)=(t-rho)Q(t) and F=Q^(r-1), so deg F=k. Leibniz gives P^(r)=(t-rho)F'+rF. It is the non-rho factor in the derivative of (t-rho)^r F. The roots f_1>...>f_k of F are strictly below rho; Rolle interlaces

    rho > s_1 > f_1 > s_2 > f_2 > ... > s_k > f_k.

The r-1 extra roots at rho of the latter derivative are exactly accounted for by its factor (t-rho)^(r-1). Translate and scale s_1 to 0 and s_m to -1. Write a=rho>0, f_j=-b_j with 0<b_j<1 for j<m, and f_j=-u_j with u_j>1 for j>=m. Put v_j=1/u_j, w_j=v_j/(1-v_j), V=sum v_j, W=sum w_j. At the two critical points the logarithmic derivative identities are exactly

    r/a = sum_{j<m} 1/b_j + V,
    W = r/(a+1) + sum_{j<m} 1/(1-b_j).

The elementary inequality W(1-V)<=V holds without any assumption V<1: expand W(1-V)=sum_j w_j(1-v_j)-sum_{i!=j}w_i v_j=V-nonnegative. Suppose m*a>=r. Then D+V<=1, where D=sum_{j<m}(1/b_j-1)>0. Choose any one intervening b (there is one since m>=2). Since 1-b<=1/b-1<=D<=1-V and W>=0, we get

    W(1-b)<=W(1-V)<=V<1,

contradicting the second log-derivative identity, which gives W(1-b)>=1. Thus m*a<r for simple roots. Perturb an arbitrary real root list to distinct real roots and take the limit; the ordered derivative roots are continuous since coefficients and fixed leading coefficient converge. This proves nonstrict (Q) for all multiplicities, even when s_1=s_m.

Sharpness: P_L(t)=(t-r/m)(t+1)^(r+m-1)(t+L)^(k-m), L>1. After r differentiations there are exactly m-1 roots at -1, one root s_1>-1, and all others below -1, by Rolle and exact derivative multiplicity. On compact t intervals L^(-(k-m)) P_L^(r) tends to the rth derivative of (t-r/m)(t+1)^(r+m-1), a positive constant times t(t+1)^(m-1) (direct Leibniz computation). Hence s_1 tends to 0 by sign change near 0 and uniqueness above -1, while s_m=-1. The ratio (rho-s_1)/(s_1-s_m) tends to r/m. When m=k the two-level polynomial already attains equality.

Proof of (M): if rho=s_1 the inequality follows from s_1>=mu, equality only all roots equal. Otherwise F roots are strictly below s_1 (Rolle on (t-rho)^r F as before, allowing repetitions; a root of F at or above s_1 would create a derivative root between it and rho, or if F contains rho then P^(r) does too). Therefore with a=rho-s_1>0 the first log-derivative identity is r/a=sum_i 1/(s_1-f_i). Cauchy gives >= k/(s_1-mu_F), where mu_F=(n*mu-rho)/(n-1) because differentiation preserves the mean. Rearrangement gives (M). Equality requires all f_i equal. A real-rooted polynomial Q of degree d, after centering its roots, has second coefficient -sum_i root_i^2/2; the monic normalized derivative of degree k scales that coefficient by k(k-1)/(d(d-1)). As k>=2, equal roots of F force equal roots of Q. Conversely direct differentiation of the two-level polynomial gives equality. This proves the claimed equality cases.

## 3. Quantitative cone pairing, sharper coordinate inequality, and mixed degrees

For intermediate k, let lambda_1(x)<=...<=lambda_k(x) be the nonnegative hyperbolic eigenvalues (negatives of the ordered derivative roots). Let delta_x=max(0,-min_i x_i). From (Q), whenever delta_x>0,

    lambda_j(x) >= lambda_1(x) + j/r * (delta_x+lambda_1(x)), j=2,...,k.

From (M) with rho=-min_i x_i, s_1=-lambda_1, mu=-S_x/n, obtain the exact stronger coordinate bound, valid for every x in C,

    n(k-1)(-min_i x_i)+n(n-1)lambda_1(x) <= r S_x.       (C)

Equality for a negative coordinate and S_x=1 forces lambda_1=0 if -min_i x_i=a=r/(n(k-1)), and all the other coordinates equal by (M). This independently proves A27's coordinate minimizer uniqueness.

For x,y in C, PSD matrices A,B of the ternary determinant representation have these hyperbolic eigenvalues. The trace rearrangement inequality tr(AB)>=sum_{j=1}^k lambda_j(x) lambda_{k+1-j}(y) follows by diagonalizing the two matrices: squared overlaps of orthonormal eigenvectors are doubly stochastic, and the minimum scalar product of the two sorted lists occurs at reverse order. Thus if both delta_x,delta_y>0, keeping j=2,...,k-1 and applying (Q),

    tr(AB) >= delta_x*delta_y/r^2 * sum_{j=2}^{k-1} j(k+1-j)
           = delta_x*delta_y/r^2 * k(k-2)(k+5)/6.

If either delta vanishes the same inequality is ordinary PSD trace nonnegativity. Hence for all x,y in C

    x dot y + r/(n(k-1)) S_x S_y
      >= n(n-1)(k-2)(k+5)/(6(k-1)r^2) * delta_x*delta_y.    (S)

This is an explicit strictness margin whenever both vectors have a negative coordinate; the coefficient in (S) is a proven lower bound, not asserted sharp. In particular no equality pair can consist of two nonorthant vectors, giving a second route to the equality classification. The sharp coefficient in (Q), not the slack constant in (S), is established optimal.

For 2<=k<=l<=n, the sharp mixed-degree constant for Gamma_{k,n} x Gamma_{l,n} is still a_k=(n-k)/(n(k-1)): nesting gives the lower bound and take the coordinate minimizer in the larger cone and e_i in the smaller. If 3<=k<l, equality is exactly x=the normalized coordinate minimizer in Gamma_k, y=e_i: the minimizer is not in Gamma_{k+1}, by its strictly negative (k+1)st elementary symmetric coefficient. If k=2<l, the Lorentz equality condition implies S_y=||y||=1, i.e. sigma_2(y)=0; the l>=3 repeated-root rank lemma then forces y=e_i, so the same coordinate minimizer pair is unique up to index. At k=l use A27 endpoint/intermediate classification.

## 4. Formal arithmetic and verification scope

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), `lean --error=hasSorry sims/RootGap79.lean`. Eight named reports PASS: reciprocalSum, weightedRootGap, sumSndNonneg, weightedQuantileGap, pairCross, listCross, arithmeticHarmonic, meanRootGap; standard axioms only propext, Classical.choice, Quot.sound. These check the arbitrary-list reciprocal inequality and denominator-cleared weighted quantile/mean cores over Rat, not just finite examples. Source code is [RootGap79.lean](../sims/RootGap79.lean). The ordered-real polynomial interlacing, limit, exact equality, determinant theorem, and matrix trace bridges are analytical, not claimed end-to-end Lean. Independent diagnostic with 22,000 floating random root-gap cases (seed 20261212, degrees 3..12, all admissible derivative/quantile indices) had no failures; not a proof premise.

New theorem (Q) and quantitative application (S) await independent review; no separate original count, no absolute novelty claim. A targeted search for the derivative-root gap returned related Rolle/arrangement and polar derivative literature, not the displayed sharp quantile inequality. Preserve this as a substantial companion rather than promote without the required independent reviewer.
