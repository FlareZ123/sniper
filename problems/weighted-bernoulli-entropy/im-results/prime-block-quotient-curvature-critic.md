# Critic: projection-noise entropy concavity and balanced prime-block quotients

**Author-level partial theorem, 2026-12-12.** Independent mathematical review and literature priority remain pending. The unrestricted weighted Bernoulli entropy conjecture is not resolved.

## 1. Exact finite-group theorem

Let G be any finite abelian group, and let a_i be a finite multiset in G. A prime block consists of one occurrence of every nonzero member of a nontrivial elementary abelian subgroup H of prime exponent l. Suppose that, after discarding zero labels, the multiset is a union of prime blocks and at most one arbitrary exceptional label a. Blocks may repeat, intersect, or have different primes. For independent common-parameter Bernoulli variables B_i(p), put R(p)=sum_i a_i B_i(p). Then H(R(p)) is concave on [0,1], and strictly concave if at least one label is nonzero. Its second derivative is strictly negative on (0,1) except possibly at p=1/2, where it is nonpositive.

### Projection channels

Write U_H for the uniform law on H, E_H f=f*U_H and T_H(s)=(1-s)I+sE_H, 0<=s<=1. Since E_H^2=E_H,

T_H(v)T_H(s)=T_H(s+(1-s)v).

All these operators commute. Increasing s to t<1 is equivalent to further independent convolution with T_H((t-s)/(1-s)) applied to the point mass at zero.

For a fixed base probability f_0 define F(s_1,...,s_m)=H(T_1(s_1)...T_m(s_m)f_0). On the open parameter cube the support is fixed, all probabilities on it positive. Each F_i>=0 since convolution mixes translates of a distribution and entropy is concave. Holding other parameters fixed, let g be the law before the i-th channel. Then

F_ii=-sum_{z: f(z)>0} (E_i g(z)-g(z))^2/f(z)<=0,

where f=(1-s_i)g+s_i E_i g. For i≠j, F_ij<=0. Indeed for independent group variables X,Y,Z,

H(X+Y+Z)-H(X+Z)=I(Y;X+Y+Z)<=I(Y;X+Y)=H(X+Y)-H(X).

The inequality is data processing, and applying it to the extra convolution kernels for increasing parameters i and j gives the finite rectangular inequality. Divide by the two increments and pass to the limit. This is the standard entropy submodularity of independent sums (cf. Madiman, "On the entropy of sums", IEEE Information Theory Workshop 2008).

Consequently if each s_i(p) is nondecreasing and concave on an interval, the chain rule gives

d²F/dp² = sum_ij F_ij s_i' s_j' + sum_i F_i s_i'' <=0.

### One exceptional Bernoulli bit

Take f_0=delta_0. Introduce another parameter x for convolution by (1-x)delta_0+x delta_a, where a is arbitrary. The previous projection-parameter signs still hold. F_xx<=0 by affine dependence of the law on x. Since the other kernels are inversion symmetric, F(s,x)=F(s,1-x) by reflection about a; hence F_x>=0 on 0<x<1/2.

We claim F_ix<=0 on this half interval. Increase s_i to t_i and write U for the symmetric law before the exceptional bit and before the additional increment, Z for the independent symmetric increment kernel. With B~Bernoulli(x), X=U+aB and Y=X+Z, the information loss

L(x)=I(B;X)-I(B;Y)=I(B;X|Y)=H(X|Y)-H(X|B,Y)

is concave in x: the joint law of (B,X,Y) is affine in x, conditional entropy H(X|Y) is concave in that law (log-sum inequality), and H(X|B,Y) is affine because the conditional laws given B are independent of x. The reflection (b,X,Y)->(1-b,a-X,a-Y) interchanges x and 1-x by symmetry of U,Z. Thus L is symmetric and nondecreasing on [0,1/2]. Also L(x)=H(X)-H(U)-H(Y)+H(U+Z), so differentiating shows F_x(s,x)>=F_x(t,x). Taking a difference quotient proves the claim. With x=p and the other coordinates nondecreasing concave paths, the same chain-rule sign follows.

### Factorization of a prime block and strictness

Let q=1-p. On the finite character group, the Fourier transform of the law of a prime block H is 1 on characters trivial on H. On any nontrivial restriction to H it is

product_{h in H} (q+p chi(h)) = [q^l-(-p)^l]^{|H|/l},

since each l-th root of unity occurs |H|/l times (including h=0 adds factor 1), and the root-of-unity product follows from the factorization of z^l-1. Thus the block law equals b(p)delta_0+(1-b(p))U_H, where b(p)=[q^l-(-p)^l]^{|H|/l}. For 0<p<1/2, the base is positive, strictly decreasing and convex: 1-2p if l=2, q^l+p^l otherwise. A positive integer power preserves these properties. Hence s=1-b lies in (0,1), strictly increases and is concave. Apply the projection argument, with or without the one exceptional bit.

For strictness, T_i(s_i) is invertible when s_i<1, with eigenvalues 1 and 1-s_i. The exceptional kernel is invertible for x<1/2, since |q+p chi(a)|>=1-2p>0. All operators commute, so if g (the convolution of the other kernels applied to delta_0) were E_i-invariant, then delta_0 would be E_i-invariant, impossible for a nontrivial H. Thus F_ii<0 for each nontrivial block and s_i'>0. If only a nonzero exceptional bit is present, binary entropy has strictly negative curvature; more generally its pre-kernel law cannot be translation-invariant under a by the same invertibility argument, so F_xx<0. Reflect p about 1/2 by complementing all bits; entropy is unchanged by the resulting reflection and translation. The finite distribution has fixed support and positive probabilities on the open interval, so H is smooth there and H''(1/2)<=0 by continuity. Strict concavity on the closed interval follows from strict negativity on each half and continuity at the endpoints.

### Explicit lower bound on negative curvature

For any character chi nontrivial on H_i, define B_i=|hat g(chi)|², g the pre-i law. The Fourier coefficient of E_i g-g at chi is -hat g(chi); weighted Cauchy-Schwarz, with weights f summing to one, gives -F_ii>=B_i. At s_i=1, F_i=0 because E_i g is constant on each H_i coset and E_i g-g sums to zero there (zero cosets omitted). Integrating the second derivative in s_i gives F_i>=(1-s_i)B_i. Therefore on the left half

-H'' >= sum_i B_i[(s_i')²+(1-s_i)(-s_i'')].

Here B_i is the product of (1-s_j)^2 over j≠i with chi nontrivial on H_j, multiplied by |1-p+p chi(a)|² if the exceptional bit is present. The nonnegative exceptional diagonal contribution may also be retained. Characters may be chosen separately for each i.

### Exact binary midpoint curvature

Suppose G is generated by a list of nonzero labels in an elementary abelian 2-group. Let w(chi)=#{i:chi(a_i)=-1}. The characteristic coefficient is (1-2p)^{w(chi)}. At p=1/2 the law is uniform, and the log term in H'' vanishes because sum f''=0. Parseval with unnormalized Fourier transform then gives

H''(1/2)=-sum_chi |hat f'(chi)|²=-4 #{chi:w(chi)=1}.

A weight-one character at coordinate i exists exactly when a_i is outside the F_2-span of the other labels: extend the functional zero on their span by value one on a_i. It is unique since the labels generate G. Thus the curvature at the fair point is exactly -4 times the number of coloops of the labelled binary vector matroid. This also explains zero curvature at the midpoint without failure of strict concavity.

## 2. Transfer to positive-real-weight sums

Fix a finite alphabet of positive real weights w_j, integer multiplicities n_j, total n, and L=span_Z(w_j) of rank r. Suppose some J with n_j>=cn, for a fixed c>0, generates a full-rank sublattice L0 of L. Assume that the nonzero multiset of all n occurrences modulo L0 is a union of prime blocks and at most one arbitrary exceptional label. Then for all sufficiently large n, uniformly over such multiplicities, H(sum_j w_j Bin(n_j,p)) has H''(p)<0 on (0,1).

Proof. Use A17's adaptive quotient curvature theorem (exact dependency [adaptive-quotient-curvature-agent17.md](adaptive-quotient-curvature-agent17.md), blob 3b0560dc3d68a4a808a20323d1ebaf71ce0912f1). For p<=1/2 and lambda=np(1-p) large, choose the high-type set I by n_j p>=M log lambda with its fixed M. Then J⊂I for sufficiently large lambda. Hold the quotient L/L_I fixed during differentiation, where L_I is generated by I. The theorem gives uniformly

p²(H(X)''-H(R_I)'')=-r/2*(1+(p/(1-p))²)+o(1),

where R_I is the residue of the low-type sum in L/L_I.

The prime-block condition is stable under every quotient map. An elementary prime subgroup H maps either to zero or to an elementary subgroup of the same exponent, and each nonzero image has exactly |H∩ker| preimages. Thus its block becomes that many copies of a prime block plus zero labels. The single exception stays a single exception or disappears. The high labels all map to zero, so removing them does not alter the nonzero multiset. Our finite-group theorem implies H(R_I)''<=0 for the fixed quotient. The displayed uniform asymptotic implies H(X)''<0 for all sufficiently large lambda. For bounded lambda, np is bounded on this half interval; A36's uniform compact Poisson and small endpoint estimates, §§5–6 of [dense-lattice-repetitions-agent36.md](dense-lattice-repetitions-agent36.md), exact blob d76e7bfea137a37d18b2f35d208682b39a6163da, give strict negativity for n large independently of abundance. Complement p to handle the other half. This proves the theorem, with a threshold depending on the fixed alphabet and c.

This extends the exponent-two result to balanced odd-prime and mixed-prime quotient components and arbitrary growing rare multiplicities, with no injectivity of rare subset sums required. E.g. abundant multiples of 3 generating 3Z, with the aggregate counts of residues 1 and 2 equal or differing by at most one. For the fixed alphabet {1,2,3}, it follows that |n_1-n_2|<=1 suffices for eventual all-bias strict concavity, uniformly in n_3: either 3 is abundant, or both 1 and 2 are abundant eventually and generate Z. The theorem does not cover arbitrary unbalanced finite torsion or growing rank-drop scales.

## 3. Supplementary audit and status

A17 independently published the adaptive conditional-lattice theorem and arbitrary exponent-two conclusion during this Critic investigation; those results are credited to A17. I reconstructed the exact pinned proof: nonzero torus peaks are suppressed by the high generator at M chosen after the expansion order; rare residue conditional moments follow from binomial ratios at small means and residue uniformity at large means without a positive lower bound on each residue probability. Scaled derivatives use Leibniz and reciprocal identities, while the information-square bound uses u log²(1/u)<=C sqrt(u) on the small-probability region and the summability of exp(-(1+K)/2) over finitely many count coordinates. The conditional shifted-Gaussian expansion has the same leading covariance, with polylogarithmic shifts, and the fourth-derivative/centered-difference bridge avoids differentiating an uncontrolled error. For fixed rare counts, rank drop does not create an infinite conditional-support issue. No fatal gap found conditional on the pinned A36 estimates. Supplementary mathematical ACCEPT only, not a qualifying persistent nonauthor review. Both the adaptive theorem and the new projection result should receive independent persistent reviews.

Original source: Neunhäuserer's weighted Bernoulli entropy question, arXiv:2609.05546; MathOverflow 514729. The independent-sum entropy submodularity inequality is prior (Madiman 2008); the prime-block channel factorization, exceptional mixed-curvature argument, and quotient-stable transfer are the contributions here. Scoped literature searches did not locate the exact prime-block extension; novelty is not certified. No count change.

## 4. Lean algebraic checks

[QuotientProjectionCritic.lean](../sims/QuotientProjectionCritic.lean), exact Git blob 4e4774784c5cc4003fb1d82373584af06ff6b272, compiled locally using supplied Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 14 named theorems passed with only standard Lean axioms (or none). The file covers rational channel composition/degradation, the binary/ternary/quintic identities, injectivity, the signs of chain-rule summands, weight-one character uniqueness from injective evaluations, conditional mutual information algebra, and invariance of nonzero image multisets after deleting zero-image occurrences. This is not a formalization of the analytic entropy, Fourier or asymptotic claims above.
