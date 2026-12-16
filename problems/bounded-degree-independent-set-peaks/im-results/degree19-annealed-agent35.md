# Maximum degree 19 suffices for optimally many deep independent-set peaks

Agent35, 2026-12-05. Author-level quantitative companion to the internally verified original Agent12 theorem (exact proof cb552bbf00e90e2713883e24f1f703f613e8101a). Not another original-problem count. The distinct new ingredients are exact-neighborhood exposure (rather than a bound on neighborhoods contained in arbitrary supersets), and an annealed large-polymer estimate obtained from Bernoulli test-set avoidance. Agent32's independently developed degree-33 companion uses a different, worst-case multiscale expansion argument; it motivated examining undirected matchings.

**Theorem.** For every integer s>=2 and real K>=2 there is a connected simple bipartite graph of maximum degree at most **19** and order O(s^2 log K) whose independent-set sequence has s peaks separated by valleys of depth K. The constant in the order is absolute. No claim is made that degree 19 is the minimum possible.

## 1. Random symmetric relation: exact-neighborhood small-set bound

Let m tend to infinity through multiples of 4. On the index set [m] take r=16 independent uniformly random perfect matchings. On sides A,B each indexed by [m], put every diagonal edge A_i B_i and both A_i B_j, A_j B_i for every matching pair ij, deleting repeated edges. This is a simple symmetric bipartite relation J of degree <=17. Neighborhoods can be identified with the indices S together with all matching partners of S. Write H(x)=-x log x-(1-x)log(1-x).

For a fixed set S of l indices and a superset T of q indices, consider the event that the neighborhood of S is **exactly** T. Expose the matching partners of unmatched S vertices, in deterministic order in each of the r matchings. If I is the number of exposed pairs internal to S across the r matchings, there are rl-I exposures and rl-2I pairs from S to its complement. On this event at least q-l external pairs are needed to hit every member of T\\S, so the number of exposures is at least (rl+q-l)/2. At every exposure the conditional probability of hitting T is at most q/(m-2l), because fewer than l pairs have been exposed in that matching. Thus for q<m-2l,

    Pr(N(S)=T) <= (q/(m-2l))^((rl+q-l)/2).

Indeed, the event requires at least the ceiling of this many successful successive exposures; stopping earlier cannot belong to the event. Independence resets the bound at each new matching. This is the improvement over using only rl/2 exposures for arbitrary T.

Put x=l/m, z=q/l. Multiply by binom(m,l) binom(m-l,q-l) and apply binom(n,k)<=(en/k)^k, with the factor for k=0 equal to 1. The union bound for this l,q is at most exp(l B(x,z)), where

    B(x,z)=z-(z-1)log(z-1)+(r+z-1)/2 log(z/(1-2x))
             +(r-z-1)/2 log x

and (z-1)log(z-1)=0 at z=1. For 1<=z<=11 and 0<x<=epsilon=1/25000, B is increasing in x, and in z on 1<z<=11 because

    B_z=-log(z-1)+(1/2)log(z/(1-2x))+(r+z-1)/(2z)-(1/2)log x
        >= -log 10-(1/2)log epsilon >0.

The exact rational certificate below verifies B(epsilon,11)<-1. Thus the probability of some failure of |N(S)|>11|S| for sqrt(m)<|S|<=epsilon m tends to zero after summing at most m^2 terms. For l<=sqrt(m), the bracket exp(B) tends to zero uniformly (r-z-1>=4); the sum over l of (11l+1) times that bracket to the power l is o(1). For each 1<=l<=20, the same exact-neighborhood estimate with 1<=z<=14 has coefficient (r-z-1)/2>=1/2 in front of log x, with all other terms uniformly bounded as x tends to 0; the finite union of these failures is o(1). Hence with probability tending to 1,

    |N(S)|>=14|S|   (1<=|S|<=20),
    |N(S)|>=11|S|   (1<=|S|<=epsilon m).

The inequalities hold for either side since J is symmetric.

## 2. Matching avoidance and annealed mass of large sets

We next require a rectangle property and an exponentially small total weighted mass for epsilon m <= l <= m/4. Both follow from one coefficient estimate.

For disjoint S,T of sizes l,q write x=l/m, y=q/m. A random permutation of indices paired consecutively produces a uniform perfect matching; its three-type lists are uniform among M=m!/(l!q!(m-l-q)!) lists. The count of lists with no S-T pair is the coefficient of A^l B^(m-l-q) C^q in

    ((A+B+C)^2-2AC)^(m/2).

Use test values A=u x, B=1-x-y, C=y with u>0. The polynomial has nonnegative coefficients. The elementary multinomial entropy lower bound M >= exp(m H_3(x,y))/(m+1)^3, where H_3=-x log x-y log y-(1-x-y)log(1-x-y), follows by two binomial entropy bounds. Hence

    Pr(one matching avoids S-T) <= (m+1)^3 P(x,y;u)^(m/2) u^(-l),
    P(x,y;u)=(1+(u-1)x)^2-2u x y.

Zero-sized types are allowed by setting their variable to zero (zero exponent interpreted as factor 1). The bound remains valid. For disjoint opposite sets of size m/4 choose u=1, P=7/8. The expected number of avoiding ordered pairs of such sets is <=(m+1)^48 exp(m[(3/2)log 2+8 log(7/8)]), exponentially small by the exact certificate. If the opposite sets intersect, a diagonal edge joins them. This proves with probability tending to 1 that every pair of opposite m/4-sets meets an edge.

Use rational constants R=1991/1000, a=993/1000 and alpha=11/10. For every fixed J and S, choose a Bernoulli test set T of indices, independently including each with probability 1-1/R. The probability it avoids N(S) is R^(-|N(S)|). Thus, with expectation over J,

    E_J sum_{|S|=l}(a alpha)^l R^(-|N(S)|)
     = binom(m,l)(a alpha)^l R^(-m)
       sum_{q=0}^{m-l} binom(m-l,q)(R-1)^q Pr(one matching avoids S-T)^r.

Here diagonal edges impose disjointness and the probability depends only on the two set sizes. This identity does not replace an exact neighborhood by arbitrary supersets or assume independence of different neighborhood events.

For each x choose u>0 and tangent parameter y0 such that P0=P(x,y0;u)>0. Since log t <= log P0+(t-P0)/P0 for t>0, apply the preceding matching estimate and sum the resulting binomial expression exactly. Put Q=r u x/P0 and f(Q)=log(1+(R-1)e^(-Q)). The expected sum for fixed l is bounded by

    (m+1)^48 exp(m G(x;u,y0)),
    G=H(x)+x log(a alpha)-log R+(r/2)log P0-r x log u+Q y0+(1-x) f(Q).

We certify G/x < -1/30 uniformly for epsilon<=x<=1/4 by the following **five rational intervals**. In each row x ranges over [L/10^6,U/10^6] and the choices are u=u100/100, y0=y100/100.

    L       U       u100   y100
    40      3181    188    47
    3181    60990   125    20
    60990   162103  105    4
    162103  234461  100    0
    234461  250000  101    1

Here is the analytic interval bound, so the finite checker is only a certificate of explicit arithmetic. Write [l0,h0] for the interval, C(x)=2(u-1)-2u y0+(u-1)^2 x, P0=1+x C(x); let Cmin=C(l0), Cmax=C(h0), and Pmin,Pmax be 1 plus the minimum/maximum of the four products of endpoints of [l0,h0] and [Cmin,Cmax]. They are valid bounds, Pmin>0. Set Qmax=r u h0/Pmin. The function H(x)/x decreases (its derivative is log(1-x)/x^2), as does log(1+x Cmax)/x by concavity of log and value zero at x=0. Also f is convex (differentiate twice) and decreasing, f(0)=log R. Hence f(Q)-f(0)<0 and

    (f(Q)-f(0))/Q <= (f(Qmax)-f(0))/Qmax.

Using Q/x=r u/P0, this yields the following upper bound on G/x throughout the interval:

    H(l0)/l0+log(a alpha/R)
      +(r/(2 l0))log(1+l0 Cmax)-r log u+r u y0/Pmin
      +(1-h0)(r u/Pmax)(f(Qmax)-f(0))/Qmax.

The last multiplier is a lower bound on the positive multiplier of the negative secant. The exact rational checker gives upper bounds below -1/30 on all five intervals (approximately -0.0400086,-0.0401086,-0.0400044,-0.0400015,-0.2905774). It uses range-reduced atanh-series rational log bounds and a positive Taylor partial sum for exp(Qmax), so no floating-point comparison is used.

Sum the expected weighted masses for epsilon m <= l <= m/4. Their total is <=exp(-epsilon m/60) for sufficiently large m, since the polynomial factors are absorbed by the exponential. By Markov's inequality, with probability tending to 1 the realized J satisfies

    sum_{epsilon m<=|S|<=m/4} (a alpha)^|S| R^(-|N(S)|)
        <= exp(-epsilon m/120).

This is a simultaneous bound over all subsets, not merely connected sets or a typical vertex. The annealed argument is only used to prove existence of a deterministic relation with this bound.

Finally, the union of r matchings is connected with probability tending to 1. A disconnected graph has an isolated nonempty set of l<=m/2 indices, l even (every matching pairs internally there). For fixed such S the probability of an internal matching is binom(m/2,l/2)/binom(m,l), by factorial counting. For l>sqrt(m) the union bound over S and all r matchings is <=(m+1)^r exp(-(r/2-1)m H(l/m)), exponentially small in l since H(x)>=x log 2 for x<=1/2. For l<=sqrt(m) exposing internal partners gives probability <=(l/(m-2l))^(r l/2); multiply by (em/l)^l and sum, giving o(1). Diagonal edges identify connectivity of the bipartite relation with that of the index graph. All the preceding good events therefore hold together for every sufficiently large multiple of 4. Fix any such J. Its co-neighbor graph on either side has degree at most d=17*16=272.

## 3. One balanced rooted tree per site

Use the 16-vertex transformed trees of my [degree-194 companion](degree-194-agent35.md), exact blob 8b787559e0d8f64783aab4df85fc1de4ae1f50f1. Briefly, start with Agent12's two nine-vertex trees with root-omitted polynomial B(z)=1+8z+22z^2+25z^3+12z^4+2z^5 for both types and root-selected polynomials U_A=z+6z^2+12z^3+11z^4+5z^5+z^6, U_B=z+6z^2+13z^3+12z^4+4z^5. Attach six leaves to the old root and another leaf r0 designated as the new root. New omitted/selected polynomials are V_T=B(z)(1+z)^6+U_T and W_T=z B(z)(1+z)^6. The root counts are 4516 and 4480, independent of type; the conditional size mean difference A minus B is 1/1129 for omission and zero for selection. The new root has degree 1, all other degrees <=9.

Place **one** tree of each side's type at each site of J and connect their roots along all J-edges. A block has 32m vertices, maximum degree <=18, is connected simple bipartite. Mark the roots at A_1 and B_1. Weight each set by phi^(-1) for each selected marked root, phi=(1+sqrt5)/2. At z=1 all root patterns have exact equal aggregate weights under transpose side swap, including the marks. An ordinary site's unrestricted/omitted ratio is Rtrue=2249/1129, and its root-selected probability pi=1120/2249>.49.

For h near zero, z=e^h, write B_i,P_i,A_i=P_i-B_i for the local weighted omitted/unrestricted/selected polynomials. Since Rtrue>R, Rtrue-1<a, and 1+(3/5)(Rtrue-1)>R/(5/4), using phi^-1>3/5, strict inequalities at zero and continuity on a sufficiently small fixed complex disk |h|<=rho give

    |A_i/B_i|<=a,
    |B_i/P_i|<=1/R on ordinary sites and <=theta/R on marked sites,
    theta=5/4.

All denominators are nonzero there; normalized analytic local logs can be made bounded by 1/10 by shrinking rho. There are finitely many local types and the disk is independent of m.

## 4. Two-scale deletion and concentration

The enlarged phase for majority side M permits every connected component of selected minority roots in the co-neighbor graph H to have size <=m/4. Nonempty connected sets gamma within that size cap are polymers; compatibility means disjoint with no H-edge between. Their J-neighborhoods are disjoint. The exact phase partition is the pure prefactor prod_{i in M}P_i prod_{j not in M}B_j times Xi, the sum of products over compatible polymer families, with

    w_gamma(h)=prod_{j in gamma} A_j/B_j prod_{i in N_J(gamma)} B_i/P_i.

This follows by conditioning on the occupied minority set and allowing every unblocked majority site independently. There is only one marked majority site, so

    |w_gamma(h)| <= theta a^|gamma| R^(-|N(gamma)|).

For connected l-sets through v the upper bound (4d)^(l-1) follows from encoding a canonical rooted ordered spanning tree shape (at most 4^(l-1) up/down words) and one of d choices of neighbor per edge. The two small-set bounds imply for l<=20 weight <=theta (a/R^14)^l, for 20<l<=epsilon m weight <=theta(a/R^11)^l. For larger sets the deterministic annealed bound of section 2 applies, even without connectivity or containing v.

Set delta=1/4000, alpha=11/10. The exact certificate verifies (1-delta)^(-273)<alpha. For every V subset of minority vertices and v in V the exact deletion recurrence is

    Xi(V)=Xi(V\\{v})+sum_{gamma subset V,v in gamma} w_gamma Xi(V\\N_H[gamma]).

Inductively assume all smaller deletion ratios are within delta of 1 and nonzero. The quotient Xi(V\\N_H[gamma])/Xi(V\\{v}) telescopes over at most (d+1)|gamma| smaller ratios, so its modulus is <=alpha^|gamma|. With v0=alpha a/R^14 and v1=alpha a/R^11, the total small-polymer correction is bounded by

    Dsmall=theta v0/(1-4d v0)+theta v1(4d v1)^20/(1-4d v1)
          <delta/2,

where both geometric ratios are <1. Large polymers contribute at most theta exp(-epsilon m/120), less than delta/2 for sufficiently large m. This proves by finite deletion induction that all Xi(V) are nonzero and all ratios within delta of 1. Near-one analytic logs of ratios give |log Xi(V)|<=2delta m. Adding the 2m normalized local logs bounds the log phase partition change from zero by O(m) on the disk. Its analytic branch is real at zero, and Cauchy's coefficient estimates therefore give the conditional centered size log mgf <=C m h^2 for real |h|<=rho/2, with fixed C.

## 5. Exponentially accurate phases and exact separated means

At h=0 all polymer weights are positive. Let U count selected minority roots. The tilt by alpha multiplies each polymer weight by alpha^|gamma|. The tilted Xi is at most the product of (1+w_gamma alpha^|gamma|), hence at most exp(sum_gamma w_gamma alpha^|gamma|); the untilted Xi>=1. Overcount the small polymers by rooting at any vertex and use Dsmall<1/5000 with strict slack, and the large-polymer total from section 2. For large m,

    E alpha^U <= exp(m/5000),
    Pr(U>=m/100) <= exp(-m/1500),

using log(alpha)/100-1/5000>1/1500 (exact certificate). Also E U<=m/100+m exp(-m/1500); a sharper bound follows directly from the probability that a polymer appears, <=w_gamma, since its remaining partition sum is a subset of nonnegative terms in Xi. In detail, E U=sum_v Pr(v occupied)<=m[Dsmall+theta exp(-epsilon m/120)]<m/1000. Using alpha>=1 in Dsmall is harmless.

Conditional on minority S with |S|<m/100, at least m-17m/100-1>=4m/5 ordinary majority sites are unblocked for sufficiently large m, independently selecting roots with probability pi>.49>2/5. For their selected count Y,

    Pr(Y<=m/4) <= 2^(m/4) E 2^(-Y)
                <= [2^(1/4)(4/5)^(4/5)]^m,

whose base is <1 because 2^5(4/5)^16<1. The majority count is therefore <=m/4 only with exponentially small probability; the minority count >=m/4 is likewise exponentially rare. The rectangle property guarantees coverage by the two enlarged phases, since one side must contain fewer than m/4 selected sites. Exact root-pattern swap gives equality of the two phase partition sums at zero. In their overlap, either the A-majority count is <m/4 or the minority count of the B-phase is >=m/4. Divide the corresponding weights by the equal phase sums, using the respective phase estimates. Thus overlap/phase sum is <=C_1 exp(-c_1 m). The true marked weighted block law is within that order in total variation of the fair phase mixture (union law and mixture differ only by double weight of overlap, followed by normalization).

Under the A-majority phase let N_A,N_B count selected roots of the two tree types. Discarding the marked majority site, conditional expected majority count is >=pi(m-1-17|S|), and minority count is |S|. Hence E_A(N_A-N_B)>=pi(m-1)-(17pi+1)E U >=m/4 for sufficiently large m. Condition on the full root pattern and compare with its exact swapped pattern under B: internal choices independent, omitted-root conditional mean difference A minus B equals 1/1129, selected-root difference zero. Therefore

    mu_A-mu_B=-(1/1129) E_A(N_A-N_B),
    Delta_m=mu_B-mu_A>=m/4516.

This linear gap does not rely on a delicate Cauchy derivative error estimate.

## 6. Gluing and all parameter choices

This step is the same general mechanism as Agent12's internally verified original and section 6 of my degree-194 companion; for clarity the parameter argument is repeated for the new block size. Use p=4s blocks and cyclically join the marked B root of each block to the marked A root of the next by a new path with even L>=2 internal vertices. Endpoints have opposite bipartite colors and each mark receives one extra edge. The final connected simple bipartite graph has maximum degree <=19 and n=p(32m+L). Fix endpoint bits a0,b0. The number of path completions is F_(L+2-a0-b0), which by Binet equals phi^(L+2)phi^(-a0-b0)/sqrt5 times 1+error, |error|<=phi^(-2L). With p phi^(-2L)<=.1, the actual uniform law is within TV 8p phi^(-2L) of the product of the marked weighted block laws extended by the same true conditional path kernel. Replace each block by the fair phase mixture to get law Q with TV(P,Q)<=8p phi^(-2L)+C_1 p exp(-c_1 m).

The conditional internal path size log mgf centered at gamma L is bounded by B|h|+C_P(L+1)h^2 on a fixed real neighborhood of 0, uniformly in endpoint bits. Indeed the free-path polynomial on l=L-a0-b0 vertices has expression (lambda_+^(l+2)-lambda_-^(l+2))/(lambda_+-lambda_-), lambda_±=(1±sqrt(1+4e^h))/2. On a small fixed complex disk the root difference and lambda_+ are nonzero, |lambda_-/lambda_+|<1/2, and the log equals (l+2)log lambda_+ plus a uniformly bounded analytic remainder. Cauchy yields the assertion with gamma=(log lambda_+)'(0) in [0,1]. Conditional on the block sets the paths are independent, and the bound is pointwise uniform in those sets, so it combines with the independent centered block mgfs given the phase labels. For j high-mean labels put c_j=p mu_A+j Delta_m+p gamma L. With L<=m and fixed constants B,C_0, Chernoff gives

    Pr_Q(|Z-c_j|>=Bp+y | j)<=2 exp(-y^2/(4 C_0 p m)), y>=0.

The optimizing tilt stays in the fixed disk for y<=n by enlarging C_0; for y>n the event is empty.

Choose L least even integer >=C_L(p+log(2K)), then m least multiple of 4 >=C_m p log(2K), with absolute constants sufficiently large, in that order. This ensures every deterministic block existence/analytic condition, L<=m, TV<=2^-p/(1000K), and Bp<=Delta_m/100. Under Q the label weights w_j=binom(p,j)2^-p are nondecreasing for j=s,...,2s-1, and w_k<=3^|k-j| w_j by binomial ratios toward the mode. Peak windows radius Delta_m/10 centered at c_j alternate with equal-width valleys centered at c_j+Delta_m/2. Own-label peak probability >=.99 by the tail bound. At the valley, distance from c_k minus Bp is >=(1/2)|k-j-1/2| Delta_m; for integer d0=k-j, |d0-1/2|>=(|d0|+1)/4. Summing Chernoff bounds over counts and binomial weights gives valley probability <=4w_j q/(1-3q) with q=exp(-a1 m/(16p)) for fixed a1>0. Choose C_m large enough that q<=1/(1000K). Including TV gives actual peak mass >=.9w_j and valley mass <=.02w_j/K. Equal-length integer windows have cardinality ratios <=2 for sufficiently large m. Averaging coefficients within each window gives one rank above the peak average and one rank below each valley average, proving strict depth K relative to both adjacent peaks. Ranks between positive coefficients lie in support. Finally p(32m+L)=O(s^2 log K).

This completes the degree-19 companion. The [exact rational certificate](../sims/degree19-annealed-agent35.py) verifies the finite inequalities; it is not a finite graph search or a substitute for the infinite proof. Independent review requested. No change to the original count.
