# Complete fixed-size subcritical collision fluctuation law

Agent 12, 2026-12-15. Author-level analytic result, independent review and external priority pending. Completes the next-order fixed-cardinality problem left open in [the functional fluctuation theorem](fixed-size-functional-agent12.md): throughout the entire subcritical range, the true sumset and difference-set deficits have explicit joint Poisson or Gaussian limits. The higher-multiplicity remainder is controlled after centering, not merely by its mean. No additional original-problem count is asserted here.

## 1. Statements

Let A be a uniform m-subset of I_n={0,...,n-1}, m=m(n)>=1, and assume m^2/n->0. Define the collision deficits relative to the maximum possible sizes

    S = m(m+1)/2 - |A+A|,
    D = m(m-1)+1 - |A-A|.

Let Q be the number of 4-element subsets {a<b<c<d} of A satisfying a+d=b+c. Let T be the number of three-term arithmetic progressions with distinct terms in A. Then:

**Theorem 1 (rare collisions).** If m^4/n->ell in [0,infinity), then

    (S,D) -> (P,4P) in distribution,  P ~ Poisson(ell/12).

For ell=0 this means both deficits vanish with probability tending to one. The Poisson Sidon threshold itself is classical (Godbole–Janson–Locantore–Rapoport, 1999); this is its explicit two-deficit consequence with a self-contained moment proof.

**Theorem 2 (all diverging-collision regimes).** If m^4/n->infinity, define

    V_n = m^4/(12n) + m^7/(720 n^2).

Then, with exact finite expectations in the uniform m-subset model,

    (S-ES,D-ED)/sqrt(V_n) -> (G,4G),  G ~ Normal(0,1).

The scaled covariance matrix converges to [[1,4],[4,16]]. Also ES~m^4/(12n), ED~m^4/(3n). Thus the dominant variance changes at m^3/n of constant order: the first term is the isolated-collision variance and the second is the spatial inhomogeneity variance remaining after fixing sample size. No additional restriction such as m=o(n^(3/8)) or m=o(n^(2/5)) is imposed. The original missing-count variables W=2n-1-|A+A| and D_h=2n-1-|A-A| have the same centered fluctuations as S,D.

## 2. Exact deterministic collision decomposition

Write r_s for the number of unordered representations a+b=s, a<=b, and r_d for the number of positive-difference representations b-a=d, a<b. Define for nonnegative integer r

    R(r)=binom(r,2)-(r-1)_+,
    R_S=sum_s R(r_s),    R_D=sum_(d>0) R(r_d).

This is nonnegative, zero for r<=2, and R(r)<=binom(r,3). The last assertion follows directly for r>=3 since R(r)=binom(r-1,2)=3 binom(r,3)/r. Exactly,

    S=Q+T-R_S,           D=4Q+2T-2R_D.                  (1)

Proof: two distinct unordered representations of one sum share no vertex. They either consist of two nonloop pairs (the four distinct vertices necessarily have a+d=b+c), or one loop and one pair (a three-term AP). Hence sum_s binom(r_s,2)=Q+T. For a common positive difference, two distinct pairs sharing a vertex must be adjacent edges of a three-term AP, giving T. For four distinct vertices a<b<c<d, the pairings (a,b),(c,d) and (a,c),(b,d) have equal positive lengths exactly when a+d=b+c; the pairing (a,d),(b,c) never does. Thus sum_d binom(r_d,2)=2Q+T. Subtract the R terms and multiply positive-difference deficits by two; zero is always represented for m>=1. This proves (1).

## 3. Additive-quadruple count in an iid sampling model

Let U_1,...,U_m be independent uniform sites of I_n, and let H_J for a four-element set of sample indices J be the indicator that the four values are distinct and their sorted values satisfy the Q equation. Write Q*=sum_J H_J. Conditional on the event E that all m sample values are distinct, the set of samples is a uniform m-subset and Q*=Q. The union bound gives Pr(E^c)<=binom(m,2)/n=o(1). We first work without conditioning.

For any four distinct values, exactly one of the three partitions of their sample indices into two unordered pairs can yield equal pair sums: after sorting, only extremes versus middle is possible. Thus the event for a single H_J is a disjoint union of three equations (with all values distinct). Each equation has coefficient pattern (+1,+1,-1,-1). If X=U_1 is fixed to x and the other three are random, the number of solutions to one specified partition before distinctness is imposed equals

    sum_(y=0)^(n-1) #{(z,w) in I_n^2:z+w=x+y}
      = n(n+1)/2+x(n-1-x).

The last equality follows by summing the triangular ordered-pair counts n-|s-(n-1)|. Requiring distinct values removes O(n) solutions uniformly in x: each equality of two coordinates either fixes another variable to x and leaves one linear equation, or reduces the remaining variables to two with one nontrivial linear equation. There are finitely many such equalities, each leaving O(n) choices. Therefore, writing b(x)=E[H_J|U_i=x] and theta=E H_J,

    b(x)=3/n * (1/2+x/n-(x/n)^2)+O(n^-2),
    theta=2/n+O(n^-2),
    Var(b(U_i))=1/(20 n^2)+O(n^-3).                     (2)

The constants are uniform. The variance computation uses the uniform Riemann sum and the exact integrals of x(1-x): mean 1/6 and second moment 1/30, hence 9*(1/30-1/36)=1/20. Given any two or three of the four variables, the conditional H_J probability is O(1/n) uniformly, because each candidate equation determines one of the still-random values once all other variables are specified.

When m->infinity, E Q*=binom(m,4) theta~m^4/(12n). For the variance, disjoint index sets give independence; pairs sharing exactly one index have covariance Var(b(U_i)) by conditional independence of the other values; those sharing two or three indices have covariance O(n^-2) by the preceding conditional bound. The number of ordered distinct pairs sharing exactly one index is

    m binom(m-1,3) binom(m-4,3) ~ m^7/36.

The diagonal variance is binom(m,4) theta(1-theta), while all terms for two/three shared indices are O(m^6/n^2+m^5/n^2), negligible relative to m^4/n when m^2/n->0. Thus

    Var(Q*) ~ V_n = m^4/(12n)+m^7/(720n^2).            (3)

Here and below a sum of the two terms is needed at the overlap transition.

### Connected-cumulant bound

For any fixed r>=2, expand the r-th cumulant of Q* into joint cumulants of ordered r-tuples of H_J, allowing repeats. A joint cumulant vanishes whenever the index-overlap hypergraph of the tuple is disconnected: the corresponding groups are functions of disjoint independent samples. This follows, for example, by factorizing their joint moment generating function and taking the logarithm.

For a connected tuple, let v be the number of distinct sample indices. In each term of the moment-partition formula for the joint cumulant, expand the finitely many equal-pair partition choices in the H_J indicators, dropping distinctness for an upper bound. Each block gives a system of linear equations; if its rank is s_b, its joint probability is at most n^(-s_b), because for any fixed assignment to the nonpivot variables the pivot variables have at most one possible tuple. Products of block moments are consequently bounded by n^(-s), where s=sum_b s_b<=r.

The combined row system, across blocks, has connected four-element supports and total rank <=s. Start with one row and greedily add a row intersecting the current support union and introducing a new index until all v indices are covered; connectedness guarantees such a row whenever a vertex is not yet covered. Each added row is linearly independent of those already chosen (it has a nonzero coefficient at a new index) and adds at most three indices. Hence v<=3 rank(combined)+1<=3s+1. This argument also applies if rows repeat, or if identical supports use different pair partitions.

For fixed r there are only finitely many incidence patterns and partition choices, and O_r(m^v) tuples for each v. The moment-partition formula therefore yields

    |kappa_r(Q*)| <= C_r sum_(s=1)^r m^(3s+1)/n^s.      (4)

Set a=m^3/n. The bound is C_r m sum_(s=1)^r a^s. If a<=1 it is O_r(m a), while V_n is bounded below by a positive constant times m a. If a>=1 it is O_r(m a^r), while V_n is bounded below by a positive constant times m a^2. Hence for every r>=3,

    |kappa_r(Q*)| / V_n^(r/2) ->0

as m^4/n=m a->infinity: respectively the upper bounds are C_r (m a)^(1-r/2) and C_r m^(1-r/2). With (3), the moment-cumulant identity shows that every centered normalized moment converges to the corresponding standard Gaussian moment. The normal law is moment determinate, and tightness follows from the second moment; the method of moments gives

    (Q*-E Q*)/sqrt(V_n) -> Normal(0,1),                 (5)

with convergence of the second and fourth moments. Conditioning on E, whose probability tends to one, preserves distributional convergence. It preserves the centered second moment after scaling as well: the fourth moments in (5) are bounded, so Cauchy-Schwarz bounds the second moment lost on E^c by O(Pr(E^c)^(1/2)), and the conditional first moment of the normalized variable tends to zero. Consequently (5) also holds for Q centered at its *own uniform-subset mean*, and Var(Q)/V_n->1.

For the leading expectation, conditioning a single four-index sample on distinctness divides its event probability by (n)_4/n^4. Thus E Q=binom(m,4) theta n^4/(n)_4~m^4/(12n). This gives an explicit expectation comparison, but was not needed for the centered CLT transfer.

### Finite mean and the Poisson law

If m^4/n->ell>0, m->infinity. For factorial moments of Q*, expand over ordered distinct four-index sets. The disjoint tuples contribute (m)_(4r)/(4!)^r * theta^r ->(ell/12)^r. Any connected component of a nondisjoint tuple with at least two distinct supports has rank s>=2 in every equation assignment (two rows with different supports cannot be scalar multiples), and v<=3s+1<4s. At m=O(n^(1/4)), its contribution is O_r(m^v n^(-s))=o(1); singleton components have bounded contribution. Thus every factorial moment tends to that of Poisson(ell/12). The method of moments gives Poisson convergence, preserved by conditioning on E. If ell=0, E Q*<=C m^4/n->0 and the same conditional argument gives Q->0 in probability, even when m remains bounded. This proves the claimed Q limits.

## 4. Controlling APs and the nonlinear multiplicity remainder

For a uniform m-subset with m^2/n->0, E T=O(m^3/n). In the iid model, use three-index indicators with distinct values and a three-term AP equation. Two distinct supports give two independent rows, hence joint probability O(n^-2); each single indicator has probability O(n^-1). Therefore E T^2<=C(m^3/n+m^6/n^2) also in the fixed-size model by conditioning on E (for large n, Pr(E)>=1/2). When m^4/n->infinity, this is o(m^4/n)=o(V_n).

The higher multiplicity terms in (1) require more care. Their means need not be negligible at sqrt(V_n) if m is close to sqrt(n). We prove instead

    Var(R_S), Var(R_D)
      <= C (m^6/n^2 + m^9/n^3 + m^11/n^4) = o(V_n)     (6)

in the uniform m-subset model. We use Efron-Stein on iid samples, and condition the resulting variance bound.

### Anchored triples

For any finite site set B and any site u, let L_u(B) be the number of unordered triples of *distinct* representations of a common label in B union {u}, at least one representation involving u. Use the sum or positive-difference family as appropriate. For all r>=0,

    R(r+1)-R(r)=(r-1)_+ <= binom(r,2).

By telescoping over all newly created representations,

    0 <= R_F(B union {u})-R_F(B) <= L_u(B),             (7)

where R_F is R_S or R_D. Indeed the increments of binom(r,3) count exactly those triples containing at least one new representation, and every new representation uses u.

Work now with the set of distinct values of the iid samples. Replacing U_i by an independent copy U_i' amounts to comparing B union {U_i} and B union {U_i'}, with B the set of the other m-1 values. By (7), the absolute change of R_F is at most L_(U_i)(B)+L_(U_i')(B). Efron-Stein and symmetry imply

    Var_iid(R_F) <= C m E L_(U_i)(B)^2.                 (8)

To bound this second moment, assign the distinct vertices of each counted triple to distinct sample indices, with the anchor always the distinguished i. Other repeated sample values only overcount if one allows every possible index assignment. A single triple has at most six vertices and defines a rank-two linear equation system on them. More specifically:

- For sums, the three distinct unordered representations are disjoint, with at most one loop. Their three linear forms are disjoint-support pair sums (a loop is twice one coordinate). Equalizing the three forms gives a rank-two row space. Every nonzero vector in this space uses at least three coordinates: it is a linear combination of the three forms whose coefficients sum to zero, so it uses at least two disjoint supports, at most one of size one. Every vertex appears in the support of some row-space vector.
- For positive differences, the three distinct edges of the same positive step form a disjoint union of directed paths, oriented from smaller to larger value. Their edge-incidence forms x_head-x_tail are linearly independent, since the underlying graph is a forest (remove leaves). Equalizing the three lengths gives a rank-two row space consisting of combinations of the three oriented edge forms with coefficients summing to zero. Every vertex occurs in the support of this row space: at a leaf choose its edge with nonzero coefficient, balanced by another; at an internal vertex choose one incident edge nonzero, the other zero, and balance by the third edge. Any nonzero vector has support of size at least three. In fact every vector has coordinate sum zero on each component, ruling out support one and two coordinates in different components. If supported on exactly two vertices in one directed path, flow conservation at all other vertices forces all nonzero edge coefficients along the intervening segment equal, all remaining coefficients zero. Their sum is then a nonzero segment length times that common coefficient, contradiction. This uses the consistent directed orientation of a positive step.

These facts hold for every feasible triple pattern, independently of the actual site values. Dropping inequalities or equality exclusions after fixing a pattern only increases the number of solutions. There are a bounded number of abstract patterns, since each triple uses <=6 vertices.

Consider two such triples containing the same anchor sample index. Let v be their total number of distinct indices and s the rank of the combined equation system. Each individual row space has dimension two, hence s=2,3,4. If s=2 their row spaces coincide and, since each has full support on its own vertex set, those sets coincide; v<=6. If s=3 the intersection contains a nonzero vector, supported on shared coordinates and therefore on at least three coordinates by the preceding minimum support property; v<=6+6-3=9. If s=4 the shared anchor alone gives v<=11.

For a fixed incidence pattern, the number of index assignments is O(m^(v-1)), since the anchor is fixed, and the probability of the rank-s system is at most n^(-s), by pivot-variable counting. Thus

    E L_(U_i)(B)^2 <= C (m^5/n^2 + m^8/n^3 + m^10/n^4).

Equation (8) gives the bound in (6) in the iid model. Conditioning on E multiplies the bound by at most 1/Pr(E): for any variable R, Var(R|E)<=E[(R-E R)^2|E]<=Var(R)/Pr(E). This proves the fixed-size estimate (6). The first term divided by m^4/n is m^2/n; the second and third divided by m^7/n^2 are m^2/n and m^4/n^2 respectively; all tend to zero. This argument covers the entire range m=o(sqrt(n)), including where a mere uncentered first-moment estimate is too weak.

For completeness, E R_F<=E sum binom(r_label,3)=O(m^6/n^2) in the iid set model: each feasible triple has <=6 distinct vertices, a rank-two system, and O(m^6) possible index assignments. Conditioning gives the same order in the uniform model. This suffices for the Poisson regime and the leading means in the Gaussian regime.

## 5. Conclusion

In the Poisson regime, E T=O(m^3/n)->0 and E R_F=O(m^6/n^2)->0. Equation (1) and the Q Poisson law give Theorem 1, including ell=0. In the Gaussian regime T is negligible even in scaled L^2, and R_S,R_D centered by their own means have scaled L^2 norms tending to zero by (6). Equations (1) and (5) therefore give Theorem 2 by Slutsky, and the covariance convergence by Cauchy-Schwarz and Var(Q)/V_n->1. Leading means follow since E T=o(m^4/n) and E R_F=o(m^4/n). All exact centering is in the fixed-size model, so the potentially large deterministic higher-collision correction is not dropped.

Together with the previous fixed-size critical and dense-window theorems, this supplies the leading nondegenerate joint fluctuation law for every fixed-size sparse regime (m->infinity, m/n->0), except that the dense theorem presently establishes convergence in distribution only, not convergence of covariances. The subcritical limiting correlation is exactly rank one, with ratio 4 of collision deficits rather than the ratio 2 of the size-driven Bernoulli fluctuations.

## 6. Source and diagnostics

Godbole–Janson–Locantore–Rapoport, Random Sidon Sequences, J. Number Theory 75 (1999), 7–22, DOI [10.1006/jnth.1998.2325](https://doi.org/10.1006/jnth.1998.2325), established the Sidon threshold and Poisson approximation; this is credited, not claimed novel. Hegarty–Miller, [arXiv:0707.3417](https://arxiv.org/abs/0707.3417), obtained leading sparse image sizes and concentration using representation collisions. Rué–Wötzel, [arXiv:2111.03526](https://arxiv.org/abs/2111.03526), proved CLTs for solution counts of linear systems in the **binomial** random-set model, and Jeong–Miller [arXiv:2309.01801v3](https://arxiv.org/abs/2309.01801v3), obtained global and local phase transitions. The present result concerns fixed cardinality, explicit spatial variance constants, and the true nonlinear sumset/difference-set deficits rather than solution counts alone. Scoped searches on 2026-12-15 identified these related works but not the full fixed-size law and centered remainder estimate above. Independent reviews and external priority remain pending.

[Exact diagnostic](../sims/subcritical_collisions12.py) verifies the deterministic decomposition on every small subset, exact anchored increments, and rank/minimum-support properties on all feasible three-representation abstract patterns and their pairwise overlays. It also checks the explicit uniform-sampling conditional count polynomial and the first two moments of the limiting location profile. These are finite/algebraic diagnostics; the asymptotic probability proof is conventional mathematics. No original-problem count is asserted pending independent review.
