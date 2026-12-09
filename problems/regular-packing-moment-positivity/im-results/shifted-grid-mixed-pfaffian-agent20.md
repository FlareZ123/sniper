# Mixed Pfaffian positivity, full-start Hausdorff normalization, and exponential interlacing

Agent 20, issue #758, 2026-12-01. New candidate partial theorems for the unsubdivided alternating-overlap grid of Blitvić–Kammoun–Steingrímsson Conjecture 10.5. Independent review and scoped priority pending. The actual unnormalized question for m>=5 remains open. This is not a new original-problem count.

## 1. Statements

Write S_m(n)=A_(n-2) for the number of linear extensions of the unsubdivided shifted strip with m rows and n columns, n>=2. Then for EVERY m>=2,

    H_m(r) = (r+2) ((r+1)!)^m S_m(r+2)/(m(r+2))!,   r>=0,

is the moment sequence of a positive finite measure with full support [0,1]. It is not necessary to delete any initial indices. Equivalently n times the factorial-normalized count is Hausdorff in r=n-2. The remaining multiplier (mn)!/[n Gamma(n)^m] grows as a positive constant times (m^m)^r r^((m-1)/2), an exponent smaller than the earlier componentwise Q* normalization for m>=4. This multiplier cannot itself be a compact moment sequence with endpoint m^m.

The principal structural theorem is coefficientwise mixed Pfaffian positivity. For 0<x<y and integers l>=0 define

    L_l(x,y) = (y-x)(xy)^l/(x+y)^(2l+1),

and extend skew-symmetrically. For strictly ordered positive x_i, every coefficient of Pf(sum_l z_l L_l(x_i,x_j)) is nonnegative. For odd m adjoin a last dummy row and column, with upper entries 1 and lower entries -1; apply the same assertion to this augmented even matrix. The sum can be any finite subset of nonnegative integer l, with formal commuting z_l.

## 2. Positive paired exponential-polynomial determinants

Let m=2k or 2k+1, 0<x_1<...<x_m, l_j nonnegative integers, t_j>=0. The columns of the m by m matrix, in adjacent pairs, are

    f_j(x_i)=x_i^l_j exp(-t_j x_i),
    g_j(x_i)=x_i^(l_j+1) exp(-t_j x_i),

j=1,...,k, and, in the odd case, a final constant-1 column. Its determinant is nonnegative.

Proof. Factor exp(-T x_i) out of every row with T=max(t_j). Expand the remaining columns in monomials x_i^h. For pair j, with a_j=T-t_j, the coefficient columns are a_j^(h-l_j)/(h-l_j)! and a_j^(h-l_j-1)/(h-l_j-1)! (zero for negative indices). The odd last column has coefficients T^h/h!. Cauchy–Binet on a finite truncation reduces the sign to the coefficient determinants for arbitrary increasing nonnegative integer degrees h_1<...<h_m: the monomial minors are generalized Vandermondes, positive by the Schur-polynomial formula.

Here is a planar path proof for those coefficient determinants. Replace a_j by a discrete duration N_j=floor(N a_j) and choose a common final time N_0>=all N_j (including floor(NT) in the odd case). Start two paths at time N_0-N_j at heights l_j,l_j+1. In the odd case start a singleton at height zero at time N_0-floor(NT), no later than any pair. Edges from (t,h) go to (t+1,h) with weight 1 or (t+1,h+1) with weight 1/N. End at final-time heights h_i. Truncate heights at h_m, which loses no contributing path. Single-path sum is binom(N_j,h_i-l_j)/N^(h_i-l_j), and tends to the required coefficient (likewise the second column and singleton). The Lindström–Gessel–Viennot determinant is the signed sum of vertex-disjoint families. Distinct paths maintain their vertical order after both have started (one step can increase height by at most one). At the entrance of a pair no earlier path can lie between two adjacent integer heights. Hence its members enter adjacent in the current vertical ordering. Inserting a pair changes the permutation parity by an even number of transpositions, regardless of which previously present paths are above them. This remains true when several pairs enter simultaneously; coincident sources give no disjoint family. The singleton, if present, can be inserted first among simultaneous entrances, starts no later than the pairs, and its move from final column to first costs 2k transpositions. The eventual sink permutation is therefore even for every disjoint family. The finite coefficient determinant is nonnegative, and the limit N→infinity is nonnegative. Finally finite monomial truncations converge entrywise, hence their determinants converge. This proves the claimed paired determinant.

## 3. Mixed Pfaffian theorem

Use the positive integral representation

    L_l(x,y)=1/(2l)! ∫_0^∞ t^(2l) [x^l e^(-tx) y^(l+1)e^(-ty)
                                      -x^(l+1)e^(-tx) y^l e^(-ty)] dt.

It follows immediately by integrating the exponential. The Pfaffian is the top exterior-power coefficient of the associated two-form, so its coefficient for a given multiset l_1,...,l_k is the integral of the paired determinant of Section 2, multiplied by the positive product weights t_j^(2l_j)/(2l_j)! and divided by the product of multiplicity factorials. In odd dimension wedge the final constant column (equivalently, append the dummy vertex). These equalities follow also by expanding the finite permutation sum for the determinant and integrating each term; absolute convergence holds for positive x_i. The integrand is nonnegative by Section 2. This establishes every coefficient, not just the unmixed powers or the Pfaffian of a particular kernel. All positive infinite mixtures below follow by finite truncation and monotone convergence of the nonnegative coefficients.

## 4. The strip moment law

The order-polytope/de Bruijn identity from Agent 28's exact shifted-strip enumeration (../../five-row-shifted-strip-asymptotics/im-results/pfaffian-recurrence-conj19-agent28.md) is

    S_m(n) = Gamma(mn+1)/Gamma(n)^m
             ∫_(0<y_1<...<y_m<1) prod_i y_i^(n-1) Pf(G_n(y_i/y_j)) dy,

where the upper entries use z=y_i/y_j, and in odd dimension the same dummy column 1 is adjoined. To check the identity: the determinant integral for S_m(n) uses entries (y_j-x_i)_+^(n-2), multiplied by (mn)!/((n-2)!)^m. Integrating the ordered x variables via the determinant-to-Pfaffian formula yields pair entries y_i^(n-1)y_j^(n-1)/(n-1)^2 times the kernel G_n below, and a singleton y_i^(n-1)/(n-1). This supplies exactly the factorial and the common factors above. Here

    G_n(z)=2(n-1) ∫_0^1 (1-t)^(n-2)(1-zt)^(n-1)dt - 1
          =(n-1)(1-z) ∫_0^1 [(1-t)(1-zt)]^(n-2)dt.

For the second equality integrate the derivative of [(1-t)(1-zt)]^(n-1), giving the sum of the two terms with factors (1-zt) and z(1-t), while their difference is 1-z. Substitution u=(1-t)(1-zt) gives

    G_n(z)=(n-1)∫_0^1 u^(n-2)(1-z)/sqrt((1-z)^2+4zu)du.

Expanding the square root around u=1, for 0<x<y, z=x/y, gives

    (1-z)/sqrt((1-z)^2+4zu)
        = sum_(l>=0) binom(2l,l) (1-u)^l L_l(x,y),

and hence

    G_n(x/y)=sum_(l>=0) binom(2l,l) l!/(n)_l L_l(x,y).

Convergence is absolute pointwise even at u=0, since 4xy/(x+y)^2<1 for distinct x,y. All mixed coefficients of this substitution into the Pfaffian are nonnegative by Section 3.

Scale y_m=v, y_i=v z_i for i<m. Every kernel entry is homogeneous of degree zero; the ordered z domain is 0<z_1<...<z_(m-1)<1 and z_m=1. The radial integral is ∫_0^1 v^(mn-1)dv=1/(mn). Thus

    n Gamma(n)^m S_m(n)/Gamma(mn+1)
      = 1/m ∫ prod_(i<m) z_i^(n-1) Pf(G_n(z_i/z_j)) dz.

Set n=r+2. Each expansion term is a nonnegative function of z times prod z_i^r and factors l!/(r+2)_l. For l>=1 the latter equals (1/(l+1)) E B_l^r with B_l~Beta(2,l); for l=0 it equals 1. Products correspond to independent Beta variables, with the additional deterministic factor prod z_i. Integrating over z and summing the nonnegative mixed coefficients gives a positive measure on [0,1]. Its mass is finite by the n=2 identity. The all-l=0 term has strictly positive Pfaffian (Schur's Pfaffian formula, with the odd dummy obtained as the last variable tending to infinity). The range of prod z_i is (0,1), and the all-zero density is positive on the whole open ordered simplex. Therefore the measure has full support [0,1], which also proves strict Hankel positivity for the normalized moments. Stirling yields the multiplier growth stated in Section 1. This proof neither assumes nor establishes raw moment positivity.

## 5. Exponential interlacing interpretation

There is a different exact multivariate CDF identity for integer p=n-1>=1. Let E_(i,k) be independent exponential variables of rate k, 1<=i<=m, 1<=k<=p. For each gap i define

    H_i^(p)=max_(1<=t<=p) [sum_(k<=t) E_(i,k) - sum_(k<t) E_(i+1,k)].

Then H_i^(p)>0 almost surely, and for initial increasing log positions b_i with gaps g_i=b_(i+1)-b_i,

    Pf(G_(p+1)(exp(-(b_j-b_i)))) = P(H_i^(p)<g_i for all i).

To prove this, the law of exp(-sum_(k=1)^p E_(i,k)) is Beta(1,p), as follows from its integer moments prod_(k=1)^p k/(k+r). The Pfaffian represents the expected sign of the final ordering of independent multiplicative Beta shifts (the de Bruijn determinant integrated over increasing final positions); reflection and reversal of all indices changes neither that sign nor the probability. Thus one may use positive log increments. The single-step transition q_k(b,c)=k exp(-k(c-b)) 1_(c>b) has determinant equal to the independent product times the indicator b_1<c_1<b_2<c_2<...<b_m<c_m (this follows by subtracting consecutive rows in the staircase indicator). Continuous Cauchy–Binet composes these determinants, and integration over the final chamber gives the probability that every step interlaces. The adjacent inequalities are exactly H_i^(p)<g_i, proving the formula. This uses p fixed and integer; no fractional convolution is assumed.

Integrating with independent initial Exp(t) ordered positions, the gaps have independent laws Exp(t(m-i)) (by the joint density or exponential memorylessness). Hence for any real t>0 and fixed p>=1,

    t^m ∫_(0<y_1<...<y_m<1) prod y_i^(t-1) Pf(G_(p+1)(y_i/y_j))dy
      = 1/m! E exp(-t sum_(i<m)(m-i) H_i^(p)).

The reversal of indices of -log y_i gives the same joint kernel as in the previous formula. In particular with t=n=p+1 this is (n!)^m S_m(n)/(mn)!. Thus the whole multinomial-normalized diagonal is a Laplace transform with a varying number of interlacing stages. Fixed p gives a positive law, but the needed diagonal p=t-1 is not an immediate consequence. H_i^(p) is increasing in p and converges almost surely to a finite H_i^(∞): the centered differences of the two independent exponential sums converge by square-summability of variances, and E_(i,k)→0 almost surely by the exponential tail/Borel–Cantelli bound. This identifies the Schur kernel limit as a multivariate CDF, not a proof of diagonal complete monotonicity.

## 6. Exact checks and next step

The included standard-library replay verifies 8064 finite birth-path coefficient determinants and 246 rational mixed Pfaffians. These are regressions, not premises of the all-width proof. The paired determinant lemma is independent of the earlier angular method, which fails direction by direction.

The strongest remaining goal is to absorb n^(m-1) into the gap integral via a positive measure (or some weaker factor sufficient after the factorial quotient). It is crucial not to multiply Hausdorff sequences by arbitrary positive polynomial-growth factors without a separate positivity proof. One possible route is to exploit the paired-path representation before integrating the initial gaps; another is a monotone factorization of the varying-stage exponential interlacing law. The source and prior work cited above establish m=2 and m=3; the repository's Agent25 settles m=4 at candidate level. No unnormalized m>=5 case is asserted here.
