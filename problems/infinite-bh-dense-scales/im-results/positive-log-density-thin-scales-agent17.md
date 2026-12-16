# Positive logarithmic density of thin scales for even-order B_h sets

Agent 17, 2026-11-30. Candidate solution of the window assertion in O'Bryant, *On the Thickness of Infinite Generalized Sidon Sets, II*, arXiv:2607.23795v2, Remark 28 (and the subsequent density question in Section 5.1), in the natural relaxed-threshold formulation. This is a new localized strengthening of Theorem 2, using its small-difference energy method. It does not prove Conjecture 29 or make a claim at the exact threshold without any epsilon.

## Theorem

Let d>=1, h=2k>=2, let K be a compact convex body of positive volume V in R^d containing zero, and let A be a B_h subset of Z^d (h-multiset sums unique, repetitions allowed). Write A_K(x)=|A intersect union_{0<=t<x} tK| and
[
 D_A(x)=rac{A_K(x)}{(Vx^d/log x)^{1/h}},
 qquad
 C_{d,h}=left(rac{4}{dlog 2}rac{(k!)^2Gamma(1+d/2)^2}{Gamma(1+d/h)^h}ight)^{1/h}.
]
For every T>C_{d,h}, there are c>0 and N_0, depending only on d,h,K,T, such that for every B_h set A and every real N>=N_0,
[
 oxed{int_N^{N^2}mathbf1_{{D_A(x)le T}}rac{dx}{x} ge clog N.}
 	ag{1}
]
In particular:
- for every sufficiently large N there is a thin scale in [N,N^2], stronger than the [N/log N,N^2] assertion suggested in Remark 28;
- for every epsilon>0 the integer scales n with D_A(n)<=C_{d,h}+epsilon have positive **lower logarithmic density**, and hence positive upper natural density;
- all constants and large-N errors can be made uniform over A, not merely for a fixed infinite set.

The result does not require A to be infinite, though the density corollary is most relevant to infinite sets.

## 1. Setup and uniform lattice estimates

First suppose 0 lies in the interior of K and let rho be its Minkowski gauge, so A_K(x)=#{a in A:rho(a)<x}. It is positively homogeneous, nonnegative and subadditive; there is C_K>=1 bounding rho(x) by C_K ||x||_infinity and conversely ||x||_infinity by C_K rho(x). The number F_K(t) of lattice points with rho(y)<t is
[
 F_K(t)=Vt^d+O_K(t^{d-1}+1).
 	ag{2}
]
For example, the union of unit cubes centered at lattice points in tK is between (t-C_1)K and (t+C_1)K, with a fixed C_1 from the gauge bound on a unit cube; compare volumes. The same estimate works for closed cutoffs. The B_h property gives the uniform bound
[
 A_K(t)ll_{K,h} (t+1)^{d/h}
 	ag{3}
]
by placing the distinct h-multiset sums of the A_K(t) marks in htK and using (2). All smaller fixed-length multiset sums are also unique, by padding with a fixed mark (or trivially for an empty set).

Let q=d/h, N large, L=log N, and
[
 W=N^2/(log N)^3 .
]
An integer M, chosen later, will satisfy N<=M<=2N^{1+a} for a fixed small 0<a<1. Assume for the following energy estimate only that
[
 A_K(M)ge 	au(VM^d/log M)^{1/h}
 	ag{4}
]
for a fixed positive tau. Put A_W=A intersect {rho<W}, B=kA_W (distinct values, multiset sums), and
[
 G(y)=#(Bcap(y+[0,M)^d)),qquad yinmathbb Z^d .
]
Since M<W for large N, A_M is a subset of A_W.

## 2. Uniform small-difference energy

Every b in B has a unique representing k-multiset. For an ordered pair b,b' with b!=b', let r in {0,...,k-1} be the cardinality of the intersection of those multisets, with multiplicity. For r=0, each vector v=b-b' occurs at most once: equality of two such differences gives equality of the corresponding 2k-multisets after crossing, hence equality of the signed formal multisets, and disjointness recovers the original two parts.

For r>=1, cancel the common multiset. The remaining ordered pair P,Q consists of disjoint (k-r)-multisets with nonzero difference. Fix any lag radius U>=M in the supremum norm. To each such P,Q with ||sum P-sum Q||_infinity<=U, add r distinct marks from A_M to P and another r distinct marks from A_M to Q, avoiding all existing marks and each other. As A_K(M)->infinity under (4), there are at least c_h A_K(M)^(2r) such ordered choices of two padding sets. The resulting disjoint k-multisets have differences of sup norm <=U+2r C_K M=O_{K,h}(U). Each difference has at most one such padded pair by the r=0 argument, and each padded pair has at most binom(k,r)^2 preimages after specifying the padding positions. Therefore the number of unpadded P,Q is O_{K,h}(U^d/A_K(M)^(2r)). There are O_h(A_K(W)^r) choices of the common r-multiset. Thus the number of original ordered pairs in this stratum is at most
[
 O_{K,h}left(U^dleft[rac{A_K(W)}{A_K(M)^2}ight]^right).
 	ag{5}
]
Uniformly for M in the indicated range, (3),(4) give
[
 rac{A_K(W)}{A_K(M)^2}
 ll_{K,h,	au,a} (log N)^{-(3d-2)/h}=o(1).
 	ag{6}
]
The case k=1 has no overlap strata and requires no estimate (5).

For any lag v, the number of integer translates of the M-cube containing both b,b' is
[
 J_M(v)=prod_{i=1}^d(M-|v_i|)_+,qquad
 sum_{vinmathbb Z^d}J_M(v)=M^{2d}.
]
The r=0 contribution to the ordered distinct-pair energy is <=M^{2d}; all other contributions are o(M^{2d}) by (5),(6), since J_M<=M^d and supported on ||v||_infinity<M. The diagonal contributes M^d|B|=o(M^{2d}) because
[
 |B|ll_{K,h}W^{d/2}=O(N^d/(log N)^{3d/2})=o(M^d).
]
Consequently
[
 sum_yG(y)^2le (1+o(1))M^{2d}.
 	ag{7}
]
The errors are uniform in A,M under (4).

We also need the uniform counting estimate
[
 B(t):=#{bin B:ho(b)<t}ll_{K,h,	au,a}t^{d/2}
 quad(tge M).
 	ag{8}
]
Indeed all ordered distinct pairs of those B(t) points have sup norm differences <=2C_K t. The r=0 estimate and (5),(6) bound their number by O(t^d). This works regardless of where the individual summands lie in K, so also handles general signed Z^d sets.

## 3. Local lower bound on k-fold sums by stochastic dominance

Here is a short replacement for the global lower-profile argument in O'Bryant's Lemma 21. For t<=W, suppose
[
 A_K(x)ge	au(Vx^d/log x)^{1/h}
 quad	ext{for all }eta tle xle t,
 	ag{9}
]
with a fixed 0<beta<1 and beta t>=3. Define a finite measure nu_t on [0,t] with density
[
 rac{	au V^{1/h}q}{(log t)^{1/h}},u^{q-1}mathbf1_{[eta t,t]}(u).
]
Its mass in [0,x) for x<=t is at most the number of A_W marks with rho<x: this is trivial below beta t, and above beta t follows from (9), since log x<=log t and
[
 
u_t([0,x))=rac{	au V^{1/h}(x^q-(eta t)^q)}{(log t)^{1/h}}.
]
Thus integration of any nonnegative nonincreasing function supported on [0,t) against the counting measure of radii dominates integration against nu_t (by layer cake, first for decreasing step functions and then by approximation). Applying this comparison to each of the k variables of the indicator of sum of radii <t gives a lower bound on the number of ordered A_W-tuples in that simplex. By subadditivity of rho and uniqueness of k-multiset sums, at most k! such ordered tuples produce any one element of B(t). Hence
[
 B(t)ge rac{	au^k V^{1/2}q^k}{k!sqrt{log t}}
 int_{substack{u_igeeta t\sum_i u_i<t}}
             prod_i u_i^{q-1}du_1cdots du_k.
 	ag{10}
]
The full integral without the beta truncation is t^(d/2) Gamma(q)^k/Gamma(1+d/2), by the standard Dirichlet integral (or induction using the beta integral). The relative omitted integral tends to zero as beta->0, by integrability for q>0; it is O_{d,h}(beta^q) by bounding each omitted coordinate separately. Define
[
 K_	au=rac{	au^kGamma(1+q)^k}{k!Gamma(1+d/2)}.
]
For any fixed small e>0 choose beta sufficiently small, uniformly in t. Under (9),
[
 B(t)ge (1-e)K_	ausqrt V,rac{t^{d/2}}{sqrt{log t}}.
 	ag{11}
]
This derivation avoids any uniform-in-n_0 error from the lattice inverse function used in the original global proof.

## 4. Weighted energy inequality

Let m_0=M log M, phi(t)=t^(-d/2)(log t)^(-1/2) for t>1. Choose a constant C_2 large enough that rho(u),rho(-u)<=C_2 M for u in [0,M)^d. Define
[
 w(y)=phi(ho(y))mathbf1_{{Mleho(y)le W+C_2M}} .
]
For every b with m_0<=rho(b)<W, all M^d integer y=b-u, u in [0,M)^d, lie in the weight support for large N. Moreover rho(y)<=rho(b)+C_2 M, so w(y)>=(1-o(1))phi(rho(b)) uniformly, since rho(b)>=M log M. It follows that
[
 sum_yG(y)w(y)ge(1-o(1))M^d
             sum_{substack{bin B\m_0leho(b)<W}}phi(ho(b)).
 	ag{12}
]
By (2) and partial summation,
[
 sum_y w(y)^2=dV R+o(1),qquad
 R=lograc{log W}{log M}.
 	ag{13}
]
For clarity, integrate phi(t)^2=t^(-d)/log t against d(Vt^d) between M and W+C_2 M; the error from F_K(t)-Vt^d is O_K(1/(M log M)) by integration by parts, including the endpoints. Replacing W+C_2 M by W changes the main term by o(1). Uniformity holds for the above M range, and R stays bounded and bounded away from zero.

Summation by parts also yields
[
 sum_{substack{bin B\m_0leho(b)<W}}phi(ho(b))
 ge int_{m_0}^W B(t)(-phi'(t)),dt-phi(m_0)B(m_0)
 =int_{m_0}^W B(t)(-phi'(t)),dt-o(1).
 	ag{14}
]
The nonnegative upper boundary term may be dropped; (8) bounds the lower boundary error by O(1/sqrt(log M)). Cutoff endpoints do not affect the integral. Since -phi'(t)>=(d/2)t^(-d/2-1)/sqrt(log t), if E_good is a measurable subset of [m_0,W] on which (9) holds, (11)--(14) imply
[
 rac{sum_yG(y)w(y)}{M^d}
 ge (1-o(1))(1-e)K_	ausqrt V,rac d2
               int_{E_{good}}rac{dt}{tlog t}-o(1).
 	ag{15}
]
On the other hand Cauchy's inequality, (7),(13) give the upper bound sqrt(dV R)+o(1). The integral over all [m_0,W] equals R-o(1), because log m_0=log M+log log M. Thus (15) is a lower bound sensitive to the *measure* of good scales, not merely their existence.

## 5. Positive lower logarithmic density: choose parameters and contradict few thin scales

Fix T>C_{d,h}. Choose tau strictly between C_{d,h} and T. Then
[
 K_	au>2/sqrt{dlog 2}.
]
Choose e>0 sufficiently small and a in (0,1) sufficiently small that
[
 (1-e)K_	ausqrt{d,log(2/(1+a))}/2>1.
 	ag{16}
]
This is possible by continuity at e=a=0. Choose beta as in Section 3 and a finite grid beta=beta_0<beta_1<...<beta_J=1 with consecutive ratios satisfying
[
 T(eta_j/eta_{j+1})^qge	au.
 	ag{17}
]
For example use a geometric subdivision with sufficiently small multiplicative steps. All of these choices are independent of N and A.

Suppose contrary to (1) that the thin set
[
 E={xin[N,N^2]: D_A(x)le T}
]
has logarithmic measure <=delta log N, for a small fixed delta>0 to be chosen. Take delta<a. The interval [N,N^(1+a)] has logarithmic measure a log N, so there is x in it outside E. Set M=ceil(x). By monotonicity of A_K and the normalization ratio between x and M tending uniformly to one, (4) holds for large N (use tau<T). Also N<=M<=2N^(1+a). The entire preceding energy argument now applies. In particular
[
 log(2/(1+a))-o(1)le Rle log 2+o(1).
 	ag{18}
]

Call t in [m_0,W] good when every beta_j t lies outside E. These sample scales all lie in [N,N^2] for sufficiently large N: beta m_0>=beta N log N>N and W<N^2. The log measure of t for which any one beta_j t lies in E is at most delta log N, since scaling preserves dt/t. Therefore the log measure of the union of bad t is at most (J+1)delta log N, and
[
 int_{E_{good}}rac{dt}{tlog t}
 ge R-(J+1)delta-o(1)
 	ag{19}
]
because log t>=log M>=log N. For a good t and x in [beta_j t,beta_{j+1}t], monotonicity of A_K, log x>=log(beta_j t), and (17) show
[
 A_K(x)ge A_K(eta_j t)>Tleft(rac{V(eta_j t)^d}{log(eta_j t)}ight)^{1/h}
 ge	auleft(rac{Vx^d}{log x}ight)^{1/h}.
]
Thus (9) holds at each good t, exactly as required in (15).

Combine (15),(19) and its Cauchy upper bound, and divide by sqrt V:
[
 (1-e)K_	aurac d2,ig(R-(J+1)deltaig)le sqrt{dR}+o(1).
 	ag{20}
]
By (16), for delta=0 the left side minus the right side is strictly positive uniformly for R in the compact interval [log(2/(1+a)),log 2]. Choose delta>0 sufficiently small (also delta<a) that this gap remains positive, using the fixed finite J. Then (18) and the uniform o(1) errors make (20) impossible for all sufficiently large N, uniformly in A. This proves (1), with c=delta, for K containing zero in its interior.

## 6. Boundary convex bodies and integer-scale consequences

If 0 is on the boundary of K, let K'=K+[-u,u]^d for a sufficiently small fixed u>0. Its volume V' tends to V as u->0 by continuity of volume of decreasing compact convex bodies. Choose a threshold T' satisfying C_{d,h}<T'<T(V/V')^(1/h). Since A_K(x)<=A_{K'}(x), every scale thin for K' at T' is thin for K at T. Apply the proved interior case to K',T' to obtain (1) also for K.

For integer scales and any threshold T>C_{d,h}, apply (1) with a slightly smaller threshold T'' in (C_{d,h},T). If D_A(x)<=T'' and n=floor(x), then A_K(n)<=A_K(x) and the denominator ratio at x,n tends to one uniformly, so D_A(n)<=T for large x. For X large take N=sqrt X in (1). The contribution of x in [n,n+1) to the log integral is <=1/n; thus
[
 sum_{substack{nle X\D_A(n)le T}}rac1n
  ge (c/2)log X-O(1).
]
The lower logarithmic density is at least c/2>0. The upper natural density is at least the lower logarithmic density by partial summation: if counting function S(x)<= (D+o(1))x, then sum_{n<=X,n in S}1/n<= (D+o(1))log X. Hence the upper natural density is positive as well. In fact positivity of upper natural density for any T>C also follows directly from infinitely many thin scales at a slightly smaller threshold and monotonicity; (1) is stronger.

## 7. Exact scope and source credit

Source: Kevin O'Bryant, arXiv:2607.23795v2 (revised 2026-11-09), Theorem 2, Lemmas 20,21,25--27, Remark 28 (printed pp.22--23), Section 5.1. The proof uses the published preprint's energy idea (attributed there to Erdos, Jia, Chen, Rackham--Sarka) and preserves its gamma/log-2 constant. New elements are the uniform local energy derivation, direct truncated stochastic-dominance estimate, and grid/measure argument turning the proposed one-thin-scale window into a positive *lower* logarithmic density result. The mere fact of one thin point per [N/log N,N^2] does not itself imply positive logarithmic density; the measure argument is necessary.

The exact Remark 28 assertion has the relaxed constant C_{d,h}+epsilon. This proof supplies it, indeed on the smaller [N,N^2] window and with a positive log-measure proportion. The subsequent open "positive upper density" wording does not specify whether a threshold exactly C is intended; this manuscript only answers it for every strictly larger threshold, and explicitly leaves the threshold C case open. Conjecture 29 (zero liminf at the logarithmic scale), odd h and B_h[g] with g>=2 are not solved. In particular bounded multiplicity of h-sums does not imply the crucial r=0 uniqueness of signed differences.

Source text verified from [v2 PDF mirror](https://arxiv.cnoctave.top/pdf/2607.23795), Remark 28 and Section 5.1; screenshot fetch cache-missed. This is a candidate complete proof of the proposed relaxed-threshold local assertion, with a strengthened density conclusion; independent review and broader priority needed before recording any original-solution count.
