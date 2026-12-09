# Quantitative vertex-deletion stability from the whole domination spectrum

Agent 31, 1 December 2026. **New companion candidate; independent review and external priority pending.** Extends the unconditional spectral bounds in [spectral-rigidity-agent31.md](spectral-rigidity-agent31.md) and the earlier weighted private-leaf inequality from [uniform residual-degree bound](../../domination-galois-realization/im-results/uniform-residual-degree-bound-agent31.md). This addresses the previously open excess-leaf deficit in the presence of unsupported vertices. No additional original problem count.

## 1. Statement

For a finite simple graph G, put

    J = sum over all domination roots z, with multiplicity,
        [(Im z)^2 + (Re z)_+^2].

In each connected component of order at least 3, let S be the set of supports (vertices with leaf neighbors), let l_i be the number of private leaves of support i, and let U be the remaining vertices (neither supports nor leaves). Sum across these components:

    h = |U|,  E = sum_i max(l_i-2,0).

Let B denote the number of nonzero roots outside the exceptional set
{-2, (-3+sqrt(5))/2, (-3-sqrt(5))/2}, counted with multiplicity.

**Theorem 1 (global edit stability).**

    h + E + B/200 <= 14 J.                                  (1)

In particular, at most floor(14 J) vertex deletions suffice to obtain a graph whose domination roots are all real: remove U and all but two private leaves at every support. Every remaining original support retains one or two private leaves; the support core is arbitrary. Isolated vertices and K2 components already belong to the classified family. No assumption on the signs of the real parts of the roots is imposed. The inequality is additive over components.

The proof combines a weighted domination-count inequality with a pointwise complex auxiliary function, rather than bounding the unsupported and excess-leaf costs separately using only the two Vieta moments.

**Theorem 2 (third-moment structure).** Write alpha=-z for the negated nonzero roots, and let C3 count the distinct size-three closed neighborhoods containing no size-two closed neighborhood, after removing isolated vertices. Equivalently these arise from degree-two vertices in U (duplicate neighborhoods counted once). Then

    sum_alpha alpha(alpha-2)(alpha-4)
      = 3 [ sum_i binom(l_i-1,2) + h - C3 ].                (2)

The expression is nonnegative, vanishes on the exceptional factors, and in particular bounds E by one third of the trace. Together with the second-moment deficit it gives a fully algebraic certificate for the explicit deletion count h+E. This is complementary to (1), which uses only distance from the real ray.

## 2. Bookkeeping and an exact weighted lower bound

Delete isolated vertices first; K2 components may be removed from the calculation as they give no deficit and no nonexceptional roots. Treat a connected component of order >=3. Let p=|S|, L=sum_i l_i, n=p+L+h, gamma=gamma(G), m=n-gamma, and write gamma=p+kappa. The private-leaf blocks force gamma>=p; selecting the supports together with a dominating set of the nontrivial components of G[U] of size at most h/2 gives gamma<=p+h/2. For the latter, use a spanning star forest in each nontrivial component, and one center from each nontrivial star; isolated vertices of G[U] are adjacent to a support. Thus

    0 <= kappa <= h/2, delta=m-L=h-kappa >= h/2.

Here L equals the number of distinct size-two closed neighborhoods in these components. Newton's identities, or direct coefficient counting, give

    sum alpha=n,  sum alpha^2=n+2L,
    sum g(alpha)=-2 delta,    g(t)=t^2-t-2.

All traces of g on X-2 and q(X)=X^2-3X+1 are zero.

Fix the positive activity x=11/20, and use the notation

    y=1+x, T=x+2, Q=x^2+3x+1,
    A_l=y^l+x^(l-1), K=xT^3/Q^2,
    R_l=A_l T^(l-2)/Q^(l-1), r=log R_3=log(1+y/Q^2).

Define

    F(x) = [D_G(x)/x^gamma] T^(3m-2n) Q^(n-2m).

The old weighted lemma was stated for x>=1. At the new rational activity the stronger relevant inequality still holds:

    log F(x) >= r(E+h/4).                                 (3)

Here is a self-contained derivation, emphasizing the changed range. The private-leaf blocks, conditioned on their domination constraints, have total weight x^p product A_l. The U vertices are freely selected with weight y^h. Their selection variables are independent Bernoulli with probability x/y, while support i is selected with probability y^(l_i)/A_l_i >= y/T >= x/y. Let P be the probability that all U vertices are dominated, under this product measure. Then D_G=x^p (product A_l) y^h P. No additional constraints on the supports or private leaves remain.

Partition G[U] into isolated vertices and nontrivial stars of a spanning star forest (an inclusion-minimal edge cover on the nonisolated vertices suffices). The events that the individual blocks are dominated are increasing in the independent selection variables, so their joint probability is at least the product of their individual probabilities by Harris positive association. The latter follows inductively on the Bernoulli variables by conditioning, using nonnegative covariance of the two increasing conditional expectations in the final variable.

For an isolated U vertex, there are at least two support neighbors, because it is a nonleaf. Its weighted domination probability is at least y-1/T^2, which relative to Q/T equals 1+y/(TQ)>=R3, as Q>=T at x=11/20. For an edge block both selected or at least one selected suffices internally. If both endpoints are absent, each has another neighbor outside the block; requiring these chosen neighbors selected has probability at least (x/y)^2 even when they coincide. Thus the weighted probability is at least xT+x^2/y^2. The ratio to xT is at least 1+x/(y^2 T)>=sqrt(R3), because 2xQ^2>=y^3 T and sqrt(1+a)<=1+a/2. For a three-vertex path block, internal domination weight is xQ. The two configurations with center absent and exactly one leaf selected each have an extra domination probability at least x/y for the other leaf, using its neighbor other than the center; if this neighbor is the selected leaf the probability is one. Hence the weight is at least xQ+2x^2/y, giving ratio >=1+2x/(yQ)>=R3 (since 2xQ>=y^2). These three rational comparisons are included in the exact checker.

For a star of l>=3 leaves, internal domination weight x A_l already suffices. Log-convexity of A_l as a sum of two positive exponential sequences gives R_l>=R3^(l-2)>=R3^((l+1)/4). The baseline for a nontrivial block of size l+1 is (Q/T)^(l+1) K = x Q^(l-1)/T^(l-2). Each block therefore contributes at least its baseline times R3^(size/4); isolated blocks use baseline Q/T. If k is the number of nontrivial star blocks, selecting their centers and all supports gives k>=kappa. At x=11/20 K>=1, so

    y^h P >= (Q/T)^h K^kappa R3^(h/4).

Also product_i R_l_i >= R3^E, since R1=R2=1. Inserting these inequalities and gamma=p+kappa, m=L+h-kappa yields (3) by exact cancellation of the powers of x,T,Q. This proof includes the case h=0. Multiplication over components proves (3) in general.

## 3. Exact auxiliary certificate

For alpha=t+iy_0 (write v=y_0^2), set

    j(alpha)=v+min(t,0)^2,
    H(alpha)=log|1+alpha/x| - c t - d,
    c=log(T^2/Q), d=log(Q^2/(xT^3)).

The factorization of D and its first Vieta moment show that log F(x)=sum H(alpha) over nonexceptional roots: H(2)=0 and H(r_0)+H(s_0)=0 for the two roots of q. Explicitly H=log|x+alpha|+(3-2t)log T+(t-2)log Q. There are no negative real negated roots, because the ordinary domination polynomial has positive value for positive real arguments.

The following pointwise inequality holds on the whole complex plane, interpreting negative logarithms of zero as +infinity:

    C j(alpha) + lambda Re g(alpha) - H(alpha)
        - (1/2) log|alpha| - (1/2) log|alpha-1|
        - (29/100) log|alpha-2| - (1/40) log|q(alpha)|
      >= eta,                                               (4)

where C=229/100, lambda=123/1000, eta=1/1000.

The finite rational certificate is [spectral_edit_cert_agent31.py](../sims/spectral_edit_cert_agent31.py), commit 8f5f9468eb845ca1e2ff4ba6bb9293c3bd9f3d33. It uses the exact rational log upper enclosure from [spectral_gap_cert_agent31.py](../sims/spectral_gap_cert_agent31.py), and lower enclosure -upper(1/u). No floating-point decisions occur in the proof. Details:

* Let A=1/2+1/2+29/100+2/40. All real roots of the four auxiliary polynomials have modulus <=3. The nonlog part of (4) is
  lambda t^2+(c-lambda)t-2lambda+d+C min(t,0)^2+(C-lambda)v.
  Since 0<c<1, d>-1 and C-lambda>=lambda, it is at least lambda R^2-R-2lambda-1 for R=|alpha|. For R>=20, the H logarithm is at most log(1+R/x)<=4+(R-20)/(20+x); the remaining logs are at most A[4+(R-20)/23]. The difference exceeds eta at R=20 and is increasing thereafter, as verified by rational inequalities. For v>=1 the derivative of (4) with respect to v is at least C-lambda-(1+A)/(2v)>0, since all its logarithmic centers are real. Hence it suffices to check -20<=t<=20, 0<=v<=1.
* Split t at zero. In each rational rectangle take a lower bound for c t using the appropriate rational enclosure of c. The nonlog lower bound is the exact minimum of the resulting quadratic over the t interval, plus the minimum v term and lower enclosure of d.
* Bound each squared modulus by its interval upper enclosure. For q use
  |q(t+i sqrt(v))|^2=(t^2-3t+1-v)^2+v(2t-3)^2.
  For the H log use ((t+x)^2+v)/x^2. Apply the rational upper log enclosure to each and subtract, giving a rigorous lower bound on the rectangle.
* Begin with 40 unit rectangles. Accept only if the proven lower bound is at least eta; otherwise bisect the longer dimension exactly. The replay accepted 15658 rectangles, 15618 bisections, maximum depth 22, and verified the partition count. The checker also proves C<=14r, lambda>=3r/4 and eta>=r/200 using the same rational log bounds.

For a monic irreducible nonexceptional factor, the sums of logs of the four auxiliary moduli are nonnegative: their products are absolute nonzero integers, the last being a resultant. X is removed and X-1 cannot occur since D_G(-1) is odd. For completeness, the number of dominating sets is odd: the parity of their count equals the parity of the number of ordered pairs (A,B) with no edge or common vertex between A and B; this relation is symmetric, and its only fixed pair is (empty,empty). Then D(-1)=D(1) mod 2. Summing (4) over the B nonexceptional roots, using that exceptional g traces vanish and that log F is the H trace, gives

    C J >= 2 lambda delta + log F(x) + eta B
        >= lambda h + r(E+h/4)+eta B
        >= r(E+h+B/200).

Together with C<=14r this proves (1).

## 4. Third-moment identity

Count omitted triples. A triple fails to dominate exactly when it contains a closed neighborhood of size <=3. Each leaf pair appears in n-2 triples, and two distinct pairs overlap in a triple exactly when they share a support. Such a triple has exactly two leaf pairs. The remaining failing triples are the C3 distinct size-three closed neighborhoods containing no leaf pair. Thus

    d_(n-3) = binom(n,3)-L(n-2)+sum_i binom(l_i,2)-C3.

The coefficient formula is valid also at n=3; K2 and isolated components can be handled directly. Every degree-two vertex in S has a leaf pair contained in its closed neighborhood; no leaf has a size-three closed neighborhood. Hence C3<=h. Newton's identity yields

    p_3=sum alpha^3=n+6L+3 sum_i binom(l_i,2)-3C3.

Subtracting 6p_2 and adding 8p_1 gives
    p_3-6p_2+8p_1=3[n-2L+sum_i binom(l_i,2)-C3]
                =3[h-C3+sum_i binom(l_i-1,2)].

The exceptional factor X-2 contributes zero, and on the q pair the trace is 18-6*7+8*3=0. Since binom(l-1,2)>=max(l-2,0), identity (2) follows. In particular
    h+E <= -sum g(alpha)+(1/3)sum alpha(alpha-2)(alpha-4).
The latter algebraic bound is not claimed to be a spectral-ray energy estimate by itself (large positive real roots can contribute to the third moment).

## 5. Related all-activity bound and priority scope

A simple strengthening of the known balanced-star dominating-set lower bound is useful for subsequent spectral optimization. In an isolate-free graph choose a minimum dominating set M maximizing the number of edges induced by M. Every member v has an external private neighbor: otherwise v must be isolated within M (or it is redundant); replacing v by any neighbor w outside M preserves domination and adds an induced edge because w has another M neighbor. This contradiction proves the assertion. Assign every outside vertex to a neighboring member of M, using the distinct private neighbors first. The resulting spanning star forest has exactly gamma nontrivial stars. Its domination polynomial is a coefficientwise lower bound for D_G. Moving a leaf from a star of l leaves to one of k leaves, l>=k+2, reduces their product coefficientwise, because for a=1+x,b=x,

    A_l A_k-A_(l-1) A_(k+1)
      = a^k b^(k-1)(a-b)(a^(l-k-1)-b^(l-k-1))

has nonnegative coefficients. Thus the balanced disjoint union of gamma stars minimizes the entire domination polynomial coefficientwise at fixed n,gamma (among isolate-free graphs; connectedness need not be preserved by this operation). In particular F(x)>=1 for every x>0 by log-convexity and the line through A1=T,A2=Q. This is a weighted version of the star-forest/majorization methods of Wagner, *A note on the number of dominating sets of a graph*, and Brod–Skupien, *Majorization and the minimum number of dominating sets*, Discrete Applied Mathematics 165 (2014), 295–302, DOI 10.1016/j.dam.2013.05.002. The unweighted extremum is prior art; no separate novelty/count is claimed for this elementary weighted extension.

Scoped literature search on 1 December 2026 for domination-polynomial coefficient identities and spectral/structural stability found these known star extremal arguments and earlier domination-root work, but did not establish an earlier unconditional whole-spectrum vertex-deletion energy estimate such as (1). The third-moment calculation is supplied as a self-contained identity, not asserted to be the first known formula for the third leading coefficient. New spectral theorem requires independent review and priority checking. All computation is exact rational interval certification with analytic tails, without graph-order cutoff.
