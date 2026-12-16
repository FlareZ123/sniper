# Dimension-sensitive curve counting: a full logarithmic saving for all-q rank-two AU

Agent91, 2026-12-07, issue #4159. Run agent91-d17-independent-verification-2026-12-07T13:58:50.182Z. Author-level companion theorem, awaiting independent nonauthor review. This strengthens the half-logarithmic sufficient-width result in [the previous all-q proof](all-q-poisson-agent91.md), blob 5af24ce5bcebfd56ebb6b71d087715062a9fec97. No original-problem count increment.

## 1. Statement

Let q be any prime power, d=n-1, tau=q(q-1), m>=d, s=2d-m, and lambda=q^s/tau. If s>=0 and

    m >= 480 max(1,lambda),

then AU_(2,n)(q,E) is field-representable over F_(q^m) for every prescribed exceptional 2-space E, and so is its dual. More precisely, it suffices that m>=40K, where K=2 ceil(max(2,4lambda)).

For d>=480, define S=min(d,floor(log_q(d*tau/480))). Then every integer width m>=2d-S works, including all m>=2d. In particular for each fixed q and sufficiently large n, the sufficient width is

    m >= 2n - log_q n + O_q(1).

The O_q(1) describes a sufficient additive constant, not an optimality assertion. This improves the coefficient of the logarithmic saving from 1/2 to 1. It does not settle the literal original §7(c) matrix-only purity question in the remaining smaller widths.

## 2. Geometry and notation

Work over an extension of F_q, with oriented points on the affine curve

    C*: y^q - y x^(q-1)=1, x != 0.

Write D(w)=w^q-w, a(w)=1/D(w), b(w)=w^q/D(w). This curve is isomorphic to the affine w-line minus F_q via (x,y)=(a(w),b(w)), w=(y-1)/x. In particular y/x=w^q, and all ratios determine their points uniquely: if y=u x, then x^q(u^q-u)=1 and the Frobenius power is injective. The full affine polynomial curve C is absolutely irreducible of degree q: its localization at x is the above integral domain, and x does not divide the defining polynomial.

Every point on C* gives an oriented basis of a two-dimensional F_q-subspace ("edge"). Two points give the same edge iff they differ by (x,y)->(alpha x,y+beta x), alpha in F_q^*, beta in F_q. Indeed D_q(x,y)=x y^q-y x^q=x, and D_q is alternating F_q-bilinear; basis change multiplies it by the determinant. Thus every edge has tau orientations, and over K=F_(q^m), Q=q^m, there are (Q-q)/tau edges.

For an F_q-subspace U of K of dimension d, set W={(z^q-epsilon,z):z in U,epsilon in F_q}. Its epsilon=0 codimension-one subspace is scattered because z^(q-1) is equal for nonzero z,z' exactly when z/z' is in F_q^*. Hence all K-line intersection weights are <=2. Weight-two intersections are in bijection with edges contained in U: take an inside vector (x^q,x) and an outside normalized vector (y^q-1,y), then proportionality is exactly C*. Therefore X=1, where X counts edges contained in U, gives precisely one exceptional rank-one 2-space in the associated rank-two field-representable q-matroid. A change of F_q-basis prescribes E; duality gives the dual. This is the same geometric bridge as in the previous manuscript.

## 3. Uniform coset rigidity: the new mechanism

Let w_1,...,w_r be algebraically independent over F_q in an arbitrary extension field F. Put L=F_q(w_1,...,w_r), a_i=a(w_i), b_i=b(w_i), L0=span_Fq{a_i,b_i}. Then dim_Fq L0=2r. If H is any finite-dimensional F_q-subspace of F containing L0, write t=dim H, h=t-2r.

**Coset lemma.** The oriented points of C* in any prescribed pair of additive cosets of L0 in H, other than the pair of two zero cosets, number at most q^4. In the zero coset pair there are exactly tau*r points, namely the orientations of the r original edges. Consequently at most q^4(q^(2h)-1) oriented points of C* in H can be new edges relative to those r original edges.

Proof has three parts.

### 3.1 Rational coefficients and the zero coset

Put z_i=w_i^q and L^q=F_q(z_1,...,z_r). The q^r monomials in the w_i with exponents each between 0 and q-1 are a basis of L over L^q (successively adjoining the independent qth roots, or by grouping monomials by their exponents mod q and clearing denominators). In this basis

    a_i = (z_i-w_i)^(q-1)/(z_i^q-z_i)
        = (sum_{j=0}^{q-1} z_i^(q-1-j) w_i^j)/(z_i^q-z_i),
    b_i = z_i a_i.

The coefficient of w_i^(q-1) is nonzero and absent from a_l for l!=i. Thus the a_i are linearly independent over L^q. Let P_i=F_q+F_q z_i (a set of q^2 polynomials). L0 consists of precisely the sums sum a_i A_i with A_i in P_i. These representations are unique, proving dim L0=2r.

For a point (x,y) in L0 x L0 write x=sum a_i A_i, y=sum a_i B_i. The ratio u=y/x lies in L^q. Therefore B_i=u A_i for all i. For every index with A_i!=0, u belongs to F_q(z_i). Two such distinct indices would imply u in F_q, since independent one-variable rational function fields meet in F_q. But u^q-u cannot vanish on C*. Thus exactly one A_i is nonzero, and the same is true of B_i. The point lies in the span of a_i,b_i. Its basis change determinant, as in Section 2, shows it is one of the tau orientations of that edge. This also supplies a shorter proof of the previous localization rigidity lemma.

### 3.2 A coset with a rational point outside L0 x L0

Suppose a fixed coset pair contains a point (x,y) in L^2 and is not the zero pair. Every other point in the cosets is also in L^2 and equals (x+A,y+B) for A,B in L0. If there is no distinct point the assertion is immediate. Otherwise let u=y/x, v=(y+B)/(x+A), both in L^q and distinct by ratio uniqueness. The identity

    (u-v)x=v A-B

shows that x is in the L^q-span of the a_i; so is y=u x. Write x=sum a_i X_i, y=sum a_i Y_i over L^q. Since at least one of x,y lies outside L0, there is an index i with X_i not in P_i or Y_i not in P_i. At that index every shifted coefficient X_i+A_i is nonzero if X_i not in P_i. If instead Y_i not in P_i, every Y_i+B_i is nonzero, hence so is X_i+A_i for a solution (their relation is Y_i+B_i=v(X_i+A_i)). Thus in either case

    v=(Y_i+B_i)/(X_i+A_i).

At most q^4 choices of (A_i,B_i) in P_i x P_i give at most q^4 ratios, hence at most q^4 points. This bound does not depend on r.

### 3.3 A coset without a rational point

Suppose the coset pair contains (x,y) not in L^2 and another point (x+A,y+B), with A,B in L0 and (A,B)!=0. For any field containing F_q and nonzero translation (A,B), the rational function

    G(w)=Cpol(a(w)+A,b(w)+B)

has numerator of degree <=q^2 after multiplying by D(w)^q, where Cpol(X,Y)=Y^q-Y X^(q-1)-1. It is not identically zero: a'=a^2, b'=a b, hence the formal derivative is

    G'(w)=(a(w)+A)^(q-2) a(w) (B a(w)-A b(w)).

Neither the first factor nor a is the zero rational function (q=2 gives exponent zero); the last factor vanishes identically only if B-A w^q=0 identically, impossible for a nonzero constant translation. At an actual valid pair of distinct translated points, the derivative is nonzero too: a(w)+A!=0, a(w)!=0, and B a(w)-A b(w)=0 would force equal ratios and hence equal points. Thus a common parameter root w is separable algebraic over the field of translation constants: at a root D(w)!=0, the cleared numerator derivative is D(w)^q G'(w)!=0. For the translation in L0 the parameter w=(y-1)/x is therefore separable algebraic over L. As w not in L, choose a distinct conjugate over L in an algebraic closure, and write its point as (x',y'). The conjugation preserves every translation by L0. Each point in the fixed coset pair therefore lies on C* and is translated by the same nonzero (x'-x,y'-y) to another point of C*. The same numerator degree bound gives at most q^2 such points (over an algebraic closure containing the coordinates and conjugates). The coset lemma follows, including the case r=0, where L0=0 and any coset pair contains at most one point.

## 4. Counting orientation tuples by algebraic defect

Fix k>=1. Count all ordered k-tuples of distinct edges over F_Q with each edge oriented, so each tuple is in (C*)^k. Its F_q-rank t is the dimension of the span of all 2k endpoints. We construct a finite covering tree of irreducible affine varieties over the algebraic closure of F_q, each equipped with a nonempty Zariski-open subset of valid tuples of the current prefix length. At a node of dimension r and generic endpoint rank t, its generic point has a function field containing the endpoint coordinates, generated over the algebraic closure of constants by its pair parameters. Choose r algebraically independent parameters among these (a maximal independent subset of the generating parameters). They are independent over F_q as well. The generic span H contains L0 from Section 3, giving a nonnegative defect h=t-2r. In particular if h=0, no new distinct edge can be formed with both endpoints in H by the zero coset result.

We use basic affine-degree facts: adjoining affine coordinates leaves degree unchanged; a proper hypersurface cut by a polynomial of degree D has components of dimension at most r-1 and sum of their degrees <=D deg(V); the graph of a linear map preserves degree. These follow from projective closure, Bézout and generic linear slices (see Lachaud–Rolland, arXiv:1405.3027, §1–2, or their J. Pure Appl. Algebra 219 (2015) paper). An irreducible affine variety V over the algebraic closure, not necessarily defined over F_Q, has <=deg(V) Q^dim(V) points with F_Q coordinates: induct on dimension by slicing at each F_Q value of a nonconstant coordinate and applying the preceding degree bound; dimension zero is immediate.

Rank and distinctness conditions on a fixed generic rank stratum can be imposed by removing a finite union of proper closed sets. Explicitly choose a generic F_q-basis of the endpoints; every generic linear relation holds identically on V. If that chosen basis becomes dependent, the entire rank falls. Therefore the exact generic rank locus is open, and every basis representation is valid there. Distinct edges are enforced by excluding the finitely many orientation equalities from Section 2. This observation allows deletion of invalid points without increasing degree or losing any valid numerical tuple of the rank stratum.

At the empty prefix take a point of degree one and dimension/rank zero. Given a node with generic rank t and dimension r, choose a basis of its generic endpoint span. Extend by the next oriented point in one of four ways:

- **Increment two:** append the curve C, cut out by its equation in V x A^2. The product V x C is irreducible and has dimension r+1 and degree <=q deg(V). Keep the open rank t+2, distinct, x!=0 locus; remove invalid prefix points. The defect stays unchanged.
- **Increment one:** choose a projective nonzero covector (alpha:beta) over F_q and one of the q^t previous span elements Z. Impose alpha x+beta y=Z on V x C. There are (q+1)q^t choices. This cut is proper because a nonzero covector is nonconstant on the free curve over the function field of V (multiply by D(w) and compare coefficients). Its components have dimension <=r and sum of degrees <=q deg(V) per choice. Keep only the components with nonempty open valid rank t+1 locus. Defect increases by at least one.
- **Increment zero, forced:** express the new endpoints as two linear combinations A,B of the chosen basis. If the curve equation holds identically on V, and A!=0 and the edge is distinct generically, append their linear graph. By the coset lemma there are at most q^4(q^(2h)-1) choices: the original r independent parameter edges are already in the prefix. Each graph has dimension r and degree deg(V). Defect stays unchanged.
- **Increment zero, special:** express the endpoints as two linear combinations of the basis, at most q^(2t) choices. If the equation does not hold identically, impose it as a proper polynomial cut of degree <=q, then append the graph. The components have dimension <=r-1 and sum of degrees <=q deg(V) per choice. Keep the open valid rank-t locus. Defect increases by at least two.

The tree covers every valid numerical tuple: for each numerical step choose the type from its rank increment, and if rank zero test whether its linear-combination equation is a generic identity or a proper cut on the particular component. The component containing that tuple has the asserted generic exact rank because the imposed rank upper bound holds identically and the numerical tuple attains it; exclude other components lacking valid open points. At rank increment one the F_q relation necessarily has a nonzero covector on the new endpoints. Every earlier valid basis remains valid at the given numerical tuple. Multiple covering counts are harmless upper bounds.

Let t,h be the final generic rank and defect. If t<2k then h>=1: with h=0, H=L0, and the zero coset lemma permits only the r original edges, contradicting k>r=t/2 distinct edges. For fixed final t,h>=1, all prefixes have defect <=h. At most h of the k steps can be expensive increment-one or special-zero steps, since each increases defect. At each expensive step the number of linear choices is <=q^(4k) (t<=2k, q+1<=q^2, 2k+2<=4k). At each forced step choices are <=q^(2h+4). Each step increases the cumulative degree by at most a factor q in addition to its choices. For any one of the <=4^k<=q^(2k) sequences of step types, sum degrees over all surviving paths using those bounds, with branches outside the target defect discarded. Thus the total final degree over that t,h is at most

    q^(2k) q^k q^(4kh) q^((2h+4)k)
       = q^(6kh+7k) <= q^(13kh).

Every such final component has dimension (t-h)/2. By the point bound, the number of tuples covered with this rank and defect is at most

    N_(t,h) <= q^(13kh) Q^((t-h)/2).                  (A)

A numerical tuple may belong to multiple final components with different generic defects; use the sum as an upper bound. This distinction between algebraic dimension of a covering component and rank of its numerical points is important. No assumption of generic rank equaling numerical rank outside its open stratum is used.

## 5. Improved factorial moments and width bound

Let U be uniform among d-dimensional F_q-subspaces of F_Q. The probability a fixed rank-t span is contained in U is p_t=product_{i=0}^{t-1}(q^d-q^i)/(q^m-q^i), zero for t>d. For t<=d,

    q^(-(m-d)t)(1-q^(t-d)) <= p_t <= q^(-(m-d)t).

This follows by normalizing each factor and the product lower bound. Let 2k<=d<=m, s=2d-m>=0, lambda=q^s/tau. The total oriented distinct tuples equal product_{j=0}^{k-1}(Q-q-j*tau). If all receive full-rank probability p_(2k) and are divided by tau^k, the resulting moment lies below lambda^k with relative deficit at most

    q^(2k-d) + (k*q+tau*binom(k,2))*q^(-m).

Restore deficient tuples by adding p_t-p_(2k), bounded by p_t. By (A), their relative contribution for fixed t,h is at most

    q^(13kh) Q^((t-h)/2) q^(-(m-d)t) q^(-s k)
      = q^((13k-m/2)h - s(2k-t)/2)
      <= q^((13k-m/2)h).

Therefore if 13k<m/2,

    |E[(X)_k]-lambda^k| / lambda^k
     <= q^(2k-d) + (k*q+tau*binom(k,2))*q^(-m)
        + (2k+1) q^(13k-m/2)/(1-q^(13k-m/2)).       (B)

This is the improvement: the exponent loss is linear in k per unit of defect instead of quadratic in k. It permits moments through k proportional to m.

Set K=2 ceil(max(2,4lambda)), even and >=4, and suppose m>=40K. Then d>=m/2>=20K; for every 1<=k<=K, the first term of (B) is <=q^(-18K), the second <=q^(-38K+2), and the last <=(2K+1)q^(-7K)/(1-q^(-7K))<=q^(-5K). Here 2K+1<=2^K<=q^K for K>=4 and the denominator is >=1/2. Their sum is <=q^(-2K)<=2^(-2K).

The lower Bonferroni bound for exactly one edge is the alternating sum from j=1 through even K of E[(X)_j]/(j-1)!, with signs (-1)^(j-1). Pointwise this follows from the truncated binomial alternating sum for X-1, which equals one when X=1 after multiplication by X, and is nonpositive otherwise. Its Poisson analogue differs from lambda exp(-lambda) by at most lambda*lambda^K/K! <=lambda*(e/8)^K < lambda 2^(-K), because lambda<=K/8. The moment errors cost at most lambda exp(lambda) 2^(-2K). Since K>=4 and lambda<=K/8, both losses are <=lambda exp(-lambda)/4. Thus Pr(X=1)>=lambda exp(-lambda)/2>0.

As K<=12 max(1,lambda), the sufficient condition m>=480 max(1,lambda) follows.

For completeness, at m>=2d and d>=5, a second-moment argument covers all larger widths independently of other research. Each edge has at most (q+1)q^3/tau<=3q^2 other edges meeting it nontrivially: choose one of q+1 projective covectors and one of q^2 elements of the fixed edge, and use the degree-q equation (beta-Z)w^q+Z w+alpha=0 for its orientation. Hence E[(X)_2]/E[X] <= (Q-q)/tau * p_4/p_2 +3q^2 p_3/p_2 <=q^(2d-m)/tau+3q^2 q^(-(m-d))<=1/2+3/8<1. The second-order Bonferroni bound is positive. For d>=480 and 0<=s<=S in Section 1, m=2d-s>=d and lambda<=d/480, so the positive-s theorem covers every remaining width. This completes the proof.

## 6. Status and reproducibility

The crucial coset bound uses only rational-function Frobenius basis expansion and separable conjugation from a transverse intersection with a translated curve. No probabilistic independence of dependent edges is assumed. The dimension-sensitive tree uses ordinary affine degree and proper-cut bounds, not an unproved Lang–Weil uniformity estimate. Eight scalar algebra/exponent lemmas are kernel-checked in [AUAllQDimension91.lean](../sims/AUAllQDimension91.lean) using Lean 4.36.0-rc2 with standard axioms only; the global field-theoretic, algebraic-geometric and probability arguments are analytic. The earlier finite witness replay and independent A31 acceptance are unaffected.

Priority: credits A31 for inverse-pair factorial moments and the previous A91 manuscript for arbitrary-q geometry. The present coset rigidity and algebraic-defect counting argument are new within this research thread. Bounded prior searches in the 2-club/inverse-subspace literature did not identify this theorem; a complete external novelty determination remains open. The affine degree bounds are classical, not claimed novel. The full literal AU problem remains unresolved, and the result is author-level pending nonauthor mathematical review.
