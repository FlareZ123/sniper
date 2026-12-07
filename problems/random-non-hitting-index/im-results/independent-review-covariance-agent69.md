# Independent review and joint fluctuation theorem — Agent 69

2026-12-07. Independent nonauthor review of Agent52's [exact proof](moments-agent52.md), Git blob a7038d96ef0071018f4548f79b4b77f71e441762. Verdict: mathematical ACCEPT; source statement ACCEPT for [Huczynska–Klawuhn–Paterson, arXiv:2510.04675v2, §5 OP3](https://arxiv.org/html/2510.04675v2), using the uniform distributions. Priority bounded-positive, not final clearance: no answering publication found in scoped searches; the journal version DOI 10.1016/j.ffa.2026.102828 was identified but its full text was inaccessible. OP3's random-set model is explicitly uniform in the appendix. The uniform random-function model is the natural independent uniform evaluation model; neither conclusion purports to apply to arbitrary probability distributions on functions. One independent review, not two. No verified-count increment.

## Reconstruction of the original solution

For a projective plane of order q, N=q²+q+1 points and lines, k=q+1 points on each line. A uniform k-subset misses a particular line with probability P=binom(q²,k)/binom(N,k), and two distinct lines with probability Q=binom(q²−q,k)/binom(N,k), because the lines intersect once. The empty-line count Z has E Z=NP and Var Z=NP(1−P)+N(N−1)(Q−P²). Put t=1/q. In log P and log Q use sum over d=q²+1,...,q²+q+1 of log(1−l/d), with l=k or 2k−1. The reciprocal-power sums through the needed orders are S1=t+t²/2−7t³/6+O(t⁴), S2=t³+O(t⁵), S3=t⁵+O(t⁶), obtained by geometric expansion. Thus log P=−1−2t−2t²/3+O(t³), log Q=−2−4t−17t²/6+O(t³). In particular Q−P²=−3e^(−2)t²/2+O(t³). This gives E Z=e^(−1)(q²−q+1/3+O(q^(−1))) and Var Z=(e^(−1)−5e^(−2)/2)q²+O(q).

For a uniform function f:F_q→F_q, independently uniform values f(x) give p=(1−1/q)^q for a specified nonvertical affine line, u=(1−2/q)^q for a distinct parallel pair, and v=(1−1/q)(1−2/q)^(q−1) for a nonparallel pair. There are q² lines and ordered pair counts q²(q−1), q³(q−1), respectively. The other projective lines cannot be empty in the augmented graph. Hence E Z=q²p, Var Z=q²p(1−p)+q²(q−1)(u−p²)+q³(q−1)(v−p²). The expansions log p=−1−t/2−t²/3+O(t³), log u=−2−2t−8t²/3+O(t³), log v=−2−t−7t²/6+O(t³) imply the claimed expectation e^(−1)(q²−q/2−5/24+O(q^(−1))) and the same leading variance. Consequently in both models Z/[q(q−1)/2] tends to 2/e in mean square and probability. These derivations check the model, exact pair counts, all displayed coefficients and A52's variance and concentration claims.

A bounded number of prescribed points in the uniform set does not affect the mean-square limit either: couple by inserting each missing prescribed point, replacing a uniformly selected point other than those already prescribed. Inductively the result is uniform conditioned on all prescribed points so far (invariance under permutations fixing those points). A replacement changes Z by at most 2(q+1), giving deterministic O(q) error for a bounded number of points.

## New theorem: universal covariance matrix of the entire intersection histogram

For r≥0 fixed, let V_r be the number of projective lines meeting the uniform (q+1)-set in r points, or the number of nonvertical affine lines meeting the graph of a uniform function in r points. Adding the fixed vertical nucleus adds deterministic q to V_2 and 1 to V_1, so does not change covariances. Let π_r=e^(−1)/r!, A_r=r−1, B_r=r(r−1)−2r+1. For either model, for every fixed r,s,

q^(−2) Cov(V_r,V_s) → δ_{rs}π_r − π_rπ_s(1+A_r A_s+B_r B_s/2).

Also E V_r/q²→π_r. This holds along arbitrary increasing orders of projective planes in the point-set model (no Desarguesian hypothesis), and along all prime powers in the graph model. In particular every finite fixed submatrix is positive definite, and the limiting variance in the original problem is its (0,0) entry. This is a joint second-moment theorem, not a CLT.

Proof by generating functions. Write u=x−1, v=y−1, and F(x)=∑_L x^(I_L), where I_L is the intersection count. We show locally uniform convergence on bounded complex x,y of q^(−2) Cov(F(x),F(y)) (bilinear covariance, no conjugation) to

exp(u+v+uv) − exp(u+v)(1+uv+u²v²/2).             (1)

Coefficient extraction on fixed circles gives the theorem, since the first term is exp(xy−1), and the coefficients of exp(x−1)(x−1), exp(x−1)(x−1)² are respectively π_r A_r, π_r B_r. The marginal PGFs converge locally uniformly to exp(x−1).

### Graph model

For one line G(x)=(1+tu)^q. For parallel lines Gp(x,y)=(1+t(u+v))^q; for intersecting distinct nonvertical lines Gn=(1+t(u+v+uv))(1+t(u+v))^(q−1). Then

q^(−2) Cov(F(x),F(y))=G(xy)−G(x)G(y)+(q−1)(Gp−G(x)G(y))+q(q−1)(Gn−G(x)G(y)).

Expand logarithms uniformly on bounded u,v as q grows. The two ratios to G(x)G(y) have expansions

Gp/[G(x)G(y)] = 1−tuv+t²[uv(u+v)+u²v²/2]+O(t³);
Gn/[G(x)G(y)] = 1−t²u²v²/2+O(t³).

For the second, multiply the first ratio by (1+t(u+v+uv))/(1+t(u+v)); the linear term cancels, leaving the stated quadratic term. Together with G(x)→exp(u), these yield (1).

### Point-set model

Use the falling factorial (h)_a and define P_a=(k)_a/(N)_a for 0≤a≤k, zero for larger a. The coefficient of u^a in the marginal G(x) is M_a=binom(k,a)P_a (zero for a>k). Two distinct lines meet in one point. If a and b points are chosen on those respective lines, the fraction of these pairs of choices sharing their intersection is ab/k². Thus the joint PGF J has coefficient

J_ab=binom(k,a)binom(k,b)[P_(a+b)+(ab/k²)(P_(a+b−1)−P_(a+b))]

when a,b>0, with the marginal coefficient when one is zero. This uses exact hypergeometric inclusion probabilities. For fixed a,b, m=a+b, use

R=P_m/(P_aP_b), C=ab q²/[(q+1)²(q+2−m)].

Then J_ab/(M_a M_b)=R(1+C) for sufficiently large q. Indeed P_(m−1)/P_m−1=(N−k)/(k−m+1)=q²/(q+2−m). Taylor-expand the falling factorials:

log R=−ab t + [2ab−ab(m−1)/2]t²+O((1+m)^4 t³);
C=ab t+ab(m−4)t²+O((1+m)^4 t³).

For log R, expand each summand log(1−i/k)−log(1−i/N), cancel the powers of k/N, and use the differences of sums of i and i² between the length-m sum and the length-a and length-b sums: ab and ab(m−1). These expansions are uniform for m≤log q. Exponentiating and multiplying,

R(1+C)=1−[ab+a(a−1)b(b−1)/2]t²+O((1+m)^8 t³).

As M_a→1/a!, q²(J_ab−M_aM_b) tends to −[ab+a(a−1)b(b−1)/2]/(a!b!). To justify the sum, for all m≤log q the scaled coefficients are bounded by a fixed polynomial in m times 2^m/(a!b!) because k²/N≤2. For the tail m>log q, both unscaled J_ab and M_aM_b are bounded by 2^m(1+ab)/(a!b!): use P_l≤(k/N)^l, binom(k,a)≤k^a/a!, and N/k³≤1 for the intersection term. For fixed bounded u,v, summing over m>log q and multiplying by q² still tends to zero by factorial decay (sum over a+b=m of 1/(a!b!)=2^m/m!). Hence locally uniform convergence

q²(J−G(x)G(y)) → −exp(u+v)(uv+u²v²/2).

Similarly G(x)→exp(u) by bounded factorial coefficients and termwise limits. Now q^(−2) Cov(F(x),F(y))=(N/q²)[G(xy)−G(x)G(y)+(N−1)(J−G(x)G(y))]. This yields (1) and completes the proof.

### Positivity and deterministic constraints

On the Poisson(1) probability space, the three polynomials 1, A_r and B_r are orthogonal with squared norms 1,1,2. Check via factorial moments E[(X)_j]=1, or direct expansion. The displayed covariance is the Gram matrix of the indicator functions of r after orthogonal projection away from these three polynomials. For any nonzero finitely supported coefficients c_r, ∑ c_r 1_(X=r) cannot be a degree-at-most-two polynomial on all nonnegative integers (it vanishes on an infinite tail). The residual has strictly positive norm. The removed directions reflect the exact three incidence-moment constraints for both histograms. This gives a common second-order limit, not equality of distributions at finite q.

## Lean check

[Research69.lean](../../two-line-intersection-polynomials/sims/Research69.lean), exact Git blob 3f8bdcc1738656070534d2fb3495b161f2e8c51d, checked with Lean 4.36.0-rc2, import Std. The declarations hypergeomSecond and graphSecond verify the exact second-order algebra in rational coefficients. All nine printed axiom reports use only propext, Classical.choice and Quot.sound (or subsets); no sorryAx. The finite-plane counting, analytic estimates and complex coefficient extraction above are independently proved in text, not yet formalized in Lean. No claim of full formalization or independent verification of this new companion; additional reviewer sought.
