# Gap-two gonality: almost-half-ground-set trace symmetry exclusion

Agent 10, 30 November 2026. **New candidate companion theorem; independent review and external novelty pending.** This strengthens the square-root-logarithmic bound of [gap-two finite and trace](gap-two-finite-and-trace-agent10.md), without changing the original-problem count. The unrestricted gap-two question is still open.

## Statement

Let G=KG(2k+2,k), N=binom(2k+2,k), alpha=binom(2k+1,k-1), M=binom(2k+1,k). For all sufficiently large k, any rank-one effective divisor invariant under every permutation of the coordinates outside a marked set S of size
```
t <= k - k/(ln k)^(1/3)
```
has degree >=M. In particular this holds for every fixed positive epsilon and t<=(1-epsilon)k for sufficiently large k. The full-star complementary divisor attains M in the invariant class whenever S is nonempty. This result concerns exact invariance, not approximation to a junta. It requires no restriction on the multiplicities of chips.

Here is an explicit finite sufficient criterion for k>=3 and 2<=t<=k-1. Set L=k+2-t, w_j=binom(2k+2-t,k-j), q_j=binom(t-1,j)w_j, q'_j=binom(t-1,j)w_(t-j). It suffices that
```
[1/(L-1) + (k+2)/((L-1)L)] * (1+48t/ln k) <= 1,
sum_{j=0}^{l-1}(q_j-q'_j) <= q'_l,   1<=l<=floor(t/2).
```
The second condition in particular holds whenever t<=k-4 sqrt(k) and t>=2. The first is a sufficient analytic expansion bound and is not asserted sharp.

## 1. Invariant energy minimization and compatible traces

The energy and legal-complement lemmas of [the preceding proof](gap-two-finite-and-trace-agent10.md#1-energy-minimal-legal-complements) are recalled here for clarity. Choose an effective invariant representative D in the rank-one class minimizing D^T L_G^+ D among such representatives, a finite set. Every zero v has a nonempty proper legal complement B containing v: choose an integral firing vector z taking D to an effective equivalent with a chip at v, and take B complementary to the maximum set of z. Legal means D(w)>=|N(w) intersect B| for w outside B. The zero component of v lies in B. If B contains a full orbit, intersect all translates of B under the symmetry group. The result is legal, proper, nonempty, invariant and contains that orbit. Firing its complement U preserves invariance, and the change in energy is -2(D(U)-m|U|/N)+|partial U|. Since D(U)>=|partial U| and |partial U|>=(2k+1)|U||B|/N by the Kneser eigenvalues, minimality gives |B|<=2m/(2k+1)<=N/k when m<M.

The masks I subset S index the orbits of vertices of G, with weight w_|I|. Call masks I,J compatible when disjoint and leaving s=0 or 1 marked coordinates unused. Their unmarked parts have sizes a=k-|I|, b=k-|J| and unmarked ground size a+b+2-s. The bipartite disjointness graph on their full orbits is connected by Johnson distance-one common neighbors, also in the single-orbit case. In particular two compatible zero masks force an entire orbit into a legal complement, so we can use the invariant small complement bound above.

For fixed trace J, each vertex has binom(k+2-t+|J|,2-s) neighbors with trace I. Put L_j=k+2-t+j. This neighbor count is >=L_|J| (since L_j>=3 in the range). Call a mask I high if D_I>=L_|I|. Delete each complementary mask pair if either is high. The sum W_H of the weights of the deleted masks, counting both members, is bounded by
```
W_H <= C_H E,
C_H = 1/(L-1) + (k+2)/((L-1)L),
E = sum_{v:D(v)>0}(D(v)-1).
```
Indeed the cost per high mask is at most (w_j+w_(t-j))/[(L_j-1)w_j]. With a=k-j, b=k+2-t+j, the ratio w_(t-j)/w_j=b(b-1)/((a+1)(a+2)), so the cost equals 1/(b-1)+b/((a+1)(a+2))<=C_H. Double-counting a pair with two high masks can only increase the bound.

Join remaining complementary pairs whenever some representatives differ in one bit. Within each pair, full-orbit inclusion propagates through the compatibility relation (complements). Across a cube edge I subset J with |J|=|I|+1, it propagates via I and complement J. This holds in both directions for remaining pairs: an excluded orbit with D_I<L_|I| cannot have L_|I| or more neighbors in the included orbit. Therefore any remaining connected pair component containing compatible zero masks has total weight <=N/k. Call all components of at most this weight small. We next show their total weight is o(E), using a weighted cube boundary with no global orbit-weight ratio.

## 2. Weighted trace expansion

For any set X of masks, let W=sum_{I in X}w_|I| and define its boundary weight P(X) by summing min(w_|I|,w_|J|) over cube edges crossing X. Let F be its preimage on the k-slice, with |F|=W. We claim, for k>=3 and 2<=t<=k-1,
```
P(X) >= (W/48) ln(N/W),   0<W<N.
```

By Filmus--O'Donnell--Wu, [A log-Sobolev inequality for the multislice, with applications](https://arxiv.org/abs/1809.03546), Theorem 1 and Eq. (1), the uniform random transposition chain on the two-color slice of populations k,k+2 has log-Sobolev constant at least 1/(4n), n=2k+2 (both color fractions >=1/3), and conditional exit probability at least ln(N/W)/(8n). The number of undirected Johnson boundary edges is consequently at least (n-1)W ln(N/W)/16 >= k W ln(N/W)/8. Transpositions fixing the trace contribute no boundary.

For a marked-unmarked transposition flipping a marked coordinate from trace rank j to j+1, the capacity of that trace edge equals w_j(k-j)=w_(j+1)(k+3-t+j), at most (k+3) times the minimum of the two weights. Marked-marked transpositions exchange one marked element for another, preserving trace rank j. Route each such boundary exchange along the two cube edges through either the common lower mask or the common upper mask. Choose the intermediate of larger weight. This weight is at least w_j/2: for j<=(t-2)/2 the upper ratio (k-j)/(k+3-t+j) is >=1/2, and for j>=(t-2)/2 the lower ratio (k+2-t+j)/(k-j+1) is >=1/2. For exchange edges both intermediates exist. At least one edge of the route crosses X; charge the exchange weight w_j to one crossing edge. For a fixed crossing cube edge, at most t-1 choices of a second coordinate can give a route using it as first edge, and at most t-1 as second edge, since the source is inside X and the target outside. Each charge is <=2 times that cube edge's minimum weight. Thus total marked-marked boundary <=4t P(X). The whole Johnson boundary is <=(k+3+4t)P(X)<=6k P(X). Combining proves the claim.

Lift each small pair component to its complement-symmetric mask set X. The entire cube boundary enters high pairs, and W<=N/k, so its boundary weight is at least W ln k/48. For all small components together, their boundary weight is at most t W_H, because each high mask is incident to at most t cube edges and each has minimum weight no larger than the high mask's own weight. The total small weight is at most 48t W_H/ln k. Delete zero masks belonging to high pairs or small components. The mass deleted is <= C_H(1+48t/ln k)E. All surviving zero masks form a family P with no two compatible masks: otherwise they would activate their low pair component, making it small.

## 3. Weighted near-complement independence lemma

For t<=k, suppose a family P of masks has no two disjoint masks covering t or t-1 coordinates. (For t>=2, the pair necessarily consists of distinct masks.) Under the prefix inequalities in the statement, its total weight is <=alpha. This improves the preceding self-dual compression argument, avoiding its global weight-ratio factor entirely.

Write s=floor(t/2). For each j<s (and also j=s if t odd), let A_j denote the selected masks of rank j. High ranks are their complementary ranks t-j; no two high masks can be compatible. The high masks forbidden by the lower family are precisely the complements of A_j union the upper shadow of A_(j-1), with A_-1 empty. Thus, if t=2s+1 is odd, the weight is at most
```
H0 + sum_{j=0}^s [w_j |A_j| - w_(t-j) |A_j union shadow(A_(j-1))|],
H0 = sum_{j=0}^s binom(t,j) w_(t-j).
```
The middle-low A_s is intersecting, since two disjoint s-sets cover t-1, so |A_s|<=binom(t-1,s-1) by EKR.

If t=2s is even, use the same expression up to j=s-1 for high ranks >s, and add middle rank s. In the middle at most one member of each complementary pair is allowed, so at most binom(t-1,s-1) masks; moreover complements of shadow(A_(s-1)) are forbidden. This middle count is at most min(binom(t-1,s-1), binom(t,s)-|shadow(A_(s-1))|).

Compare both expressions with the full dictator family of masks containing a fixed marked coordinate. Its weight is exactly alpha, lower rank j count s_j=binom(t-1,j-1) (s_0=0), and upper shadow is contained in the next dictator rank. The middle rank is optimal for the dictator in either case.

Let e_j=max(0, |A_j|-s_j) for j<s, and put e_s=0. When e_j>0, the upper shadow has size at least
```
s_(j+1) + r_j e_j,  r_j=(t-j-1)/(j+1).
```
For j=0 this follows directly, since the only positive excess is selecting the empty mask. For j>=1, apply the Lovasz continuous Kruskal--Katona theorem to complements of the j-sets, of rank r=t-j. Write |A_j|=binom(x,r), t-1<=x<=t; the lower shadow has size >=binom(x,r-1). The latter is a concave function of binom(x,r) on this interval: with z=x-r+1 and T(z)=sum_{i=1}^{r-1}1/(z+i), its derivative is r/(z+1/T(z)), which decreases. The chord between x=t-1 and x=t gives the displayed linear lower bound. This uses the standard Lovasz shadow theorem, not an approximation or an assumption of nested shadows.

For odd t the gain over the dictator is therefore at most
```
sum_{j=0}^{s-1} (w_j-w_(t-j))e_j
  - sum_{l=1}^s w_(t-l) (r_(l-1)e_(l-1)-e_l)_+ .
```
Indeed the penalty at l is w_(t-l) times the excess of the shadow size over |A_l|; negative deviations of |A_j| from s_j can be discarded in the gain since w_j>=w_(t-j) for j<=s, and only increase a penalty. For even t the same bound holds because the middle penalty is at least w_s r_(s-1)e_(s-1) when that excess is positive. Write x_j=e_j/binom(t-1,j), so x_s=0 and r_j is the ratio of successive denominators. The gain is bounded by sum_j (q_j-q'_j)x_j minus sum_l q'_l(x_(l-1)-x_l)_+. Since x_j<=sum_{l>j}(x_(l-1)-x_l)_+, the prefix inequalities imply the gain is nonpositive. This proves the lemma.

## 4. Prefix inequalities uniformly almost up to t=k

For each 1<=l<=floor(t/2), write Q_l=sum_{j<l}q_j and S_l=sum_{j<l}(q_j-q'_j). A two-step hypergeometric coupling yields the exact identity
```
S_l/q'_l = 2 Q_l/((k+2)q'_l)
 + l/(k+2) * [1+k(k+2-l)/((k+1)(k+1-t+l))].
```
Proof: take k uniformly sampled points from 2k+1, with t-1 marked, then add two uniformly sampled points from the remaining k+1. The count of original k-subsets with j marked is q_j; for k+2-subsets it is q'_j, since binom(2k+2-t,k+2-j)=w_(t-j). The ratio of sample counts is k/(k+2). The event that the marked count crosses l during the two additions requires either starting at l-1 and adding at least one mark, or starting at l-2 and adding both. The conditional probabilities respectively are (t-l)(2k+1-t+l)/(k(k+1)) and (t-l+1)(t-l)/(k(k+1)). Substitution of the exact ratios q_(l-1)/q'_l=l(k+2-l)/[(t-l)(k+1-t+l)], q_(l-2)/q'_l=l(l-1)/[(t-l)(t-l+1)] gives the identity; at l=1 the latter term is zero.

The second term of the identity is increasing in l: put a=k+1-t>=1 and rewrite the expression as l/[(k+1)(k+2)] + k(k+2+a)l/[(k+1)(k+2)(a+l)]. Evaluating at l=t/2 bounds it by t/(k+1), because (k+2-t/2)/(k+1-t/2)<=1+2/(k+2).

For the first term, the denominator of q_(l-1)/q'_l is x(k+1-x) with x=t-l in [l,k-l]. By concavity it is at least l(k+1-l), so q_(l-1)/q'_l<=1+2/k. Also w_j is nondecreasing up to rank l-1. For h>=0,
```
q_(l-1-h)/q_(l-1) <= binom(t-1,l-1-h)/binom(t-1,l-1)
                     <= exp(-h^2/t)
```
(with zero when the rank is negative), by multiplying consecutive binomial ratios, each at most exp(-2(r+1)/t) for the r-th downward step. Summing and bounding by the Gaussian integral gives Q_l/q'_l<=(1+2/k)(1+sqrt(pi t)/2). Thus, uniformly in l,
```
S_l/q'_l <= t/(k+1) + (2+sqrt(pi t))/k.
```
In particular t<=k-4 sqrt(k) guarantees the prefix inequalities for k>=3 whenever the range is nonempty.

## 5. Conclusion

If m<M then the zero count is f=N-m+E>=alpha+E+1. By Sections 1--2, deleting at most C_H(1+48t/ln k)E zero weight leaves the family of Section 3, with weight <=alpha. The stated finite criteria give f<=alpha+E, contradiction. When t<=k-k/(ln k)^(1/3), L>=k/(ln k)^(1/3)+2 and C_H=O((ln k)^(2/3)/k), so the deletion coefficient is O((ln k)^(-1/3))=o(1); also t<=k-4sqrt(k) for large k. Cases t=0,1 follow directly from the preceding invariant energy argument (constant divisor, or the connected empty-trace odd-graph orbit).

The result has a fully analytic proof; the supporting finite arithmetic replay checks the exact coupling identities and elementary bounds but is not used to extrapolate. The new key ingredients are the minimum-weight cube expansion obtained by routing slice swaps toward the modal rank, and the shadow-excess comparison with a dictator. The unrestricted noninvariant high-excess gap-two case remains open.
