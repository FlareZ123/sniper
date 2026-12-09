# Global all-even planar maximality for high-lag mixtures: quarter-order cutoff

Agent28, 4 December 2026. Author-side analytic companion. Extends the [forest-lag theorem](planar-all-even-agent28.md) (exact 757cb67fb42f191ee59807a648b422e325a33e8c), using the reciprocal-distance trace certificate of Agent15. The previous all-dimensional single-harmonic and spectral-cutoff theorems (Agent65) and inverse-trace high-design theorems (Agent33) remain distinct. No claim to an unrestricted planar theorem, original-count increment or external priority.

## 1. Statement

In a real plane let the degree-2m moment family (m>=2) be in Lewis position, with normalized probability weights on unit directions u(theta). Put z_h=integral exp(2ih theta) dmu(theta), z_0=1, z_1=0, z_-h=conj(z_h). Define

    d_i=binom(m,i)/2^m, i=0,...,m;
    c=sum_i d_i^2=binom(2m,m)/4^m;
    s_i=(1-d_i/c)/2.

Let H be the least permitted nonzero positive lag, so z_h=0 for 1<=h<H. The sharp sensitivity bound S(mu)<=1/c holds, strictly unless the full degree-2m moment is spherical, under either of the following conditions:

(A) H>m/2, at every m>=2, with no restriction on the remaining harmonics. In particular cycles and any number of active high lags are allowed.

(B) Put b=min{i in [0,floor(m/2)]: 6d_i>=c}, and H_m=max(m-2b+1, floor((m-b)/2)+1). Then H>=H_m suffices.

Thus the sufficient cutoff min(floor(m/2)+1,H_m) is m/4+O(sqrt(m)). In geometric terms matching spherical even moments through degree 2(H-1) suffices globally for the sharp 2m-power sensitivity bound. For large m this requires only about one quarter of the target moment degree, rather than a bounded or logarithmic deficit from that degree. For example the cutoffs at m=30,50,100,200,1000 are 11,17,31,58,267 respectively. The actual statement is the displayed integer cutoff, not its asymptotic approximation.

There is also a more general sparse-graph criterion in Section 4, and an asymptotically matching obstruction to this particular scalar-metric construction in Section 6.

## 2. Metric reduction

Let a(theta)_j=sqrt(d_j) exp(i(2j-m)theta) and C_ij=sqrt(d_i d_j) z_(i-j). Then ||a(theta)||=1, a(theta)^*a(phi)=cos(theta-phi)^m, C is the positive semidefinite moment Gram with diagonal D=diag(d_i), and q(theta)=a(theta)^* C a(theta).

We seek distinct Euclidean points v_i with squared distances

    ||v_i-v_j||^2=s_i+s_j              (1)

on every active edge |i-j|>=H (or just on the actual active edges). Define

    T_ij=1/[d_i/(2c)+d_j/(2c)+||v_i-v_j||^2],
    A=T Hadamard C.

T is strictly positive definite: integrate the Gaussian kernels exp(-t ||v_i-v_j||^2) conjugated by the positive diagonal exp(-t d_i/(2c)) for t>0. The Gaussian kernels are PSD by the tensor-power expansion of exp(2t v_i.v_j); since the points are distinct, for sufficiently large t the Gaussian matrix is strictly diagonally dominant and positive definite. The integral is therefore strictly positive definite. By Schur product and the positive diagonal of C, A>0 (if T>=eps I, then A>=eps D>0).

On active edges (1) gives T_ij=1. The diagonal is T_ii=c/d_i. Hence A=C+cI-D and a(theta)^*A a(theta)=q(theta), using a(theta)^*D a(theta)=c. Metric Cauchy--Schwarz gives S(mu)<=tr(C A^(-1)). Write V_l for the diagonal matrix of the l-th coordinates of v_i. Entrywise we have

    C=(DA+AD)/(2c)+sum_l [V_l,[V_l,A]].

For an eigenbasis of A with positive eigenvalues alpha_i, the extra trace contributed by a coordinate is

    tr(A^(-1)[V_l,[V_l,A]])
       = sum_ij (alpha_i-alpha_j)(1/alpha_i-1/alpha_j) |(V_l)_ij|^2 <=0.

Consequently S<=tr D/c=1/c. Equality forces all V_l to commute with A, hence A diagonal in the original basis because every pair of points is distinct. Thus z_h=0 for every 1<=h<=m. Conversely a radial full moment has q=c and S=1/c by choosing theta equal to the tested direction.

This is the same trace principle as the prior forest proof but with a different scalar-shift metric, no variable lag weights and an explicit cyclic-graph completion.

## 3. Binomial bounds and the all-order half-lag theorem

Write B_j=binom(2j,j)/4^j. For integers l>j>=1,

    (B_j/B_l)^2=product_(a=j+1)^l (2a/(2a-1))^2 < product_(a=j+1)^l a/(a-1)=l/j.

If m=2j, d_floor(m/2)=B_j, c=B_(2j); if m=2j+1, d_floor(m/2)=B_(j+1), c=B_(2j+1). Both show

    max_i d_i/c < sqrt(2).             (2)

We also need

    d_floor((m-1)/4)/c <= 1/2 for all m>=6.     (3)

Here is a short finite-base/analytic proof. Write m=4j+r, 1<=r<=4. The ratio of the left side at m+4 to that at m is

    prod_(a=1)^4 (m+a)^2 /
    [(j+1) prod_(a=1)^3(m-j+a) prod_(a=1)^4(2(m+a)-1)].

For j>=3, use x^2/(2x-1)<(x+1)/2 for x>1. Then m+2 <= (9/2)(j+1) and m+a+2 <= (3/2)(m-j+a) for a=1,2,3 (subtract the two sides after doubling). The ratio is <243/256<1. The bases m=6,...,16 satisfy (3) by the integer comparisons 2^(m+1)binom(m,floor((m-1)/4))<=binom(2m,m), directly evaluable (also in the checker). This covers every subsequent residue class by four-step induction.

For H>m/2 with H<=m, put k=m-H<m/2. Every edge lies between L_i=i and R_j=m-j for i,j in [0,k], with i+j<=k. Call indices <=floor(k/2) small and the others big. There are no big-big edges. Monotonicity of binomial coefficients up to the middle, (2) and (3) give

    s_floor(k/2)>0,    s_floor(k/2)+s_k>0.

Indeed d_floor(k/2)+d_k<2c for m>=6, and the same two inequalities follow directly for m=2,3,4,5 from binomial coefficients (worst k=floor((m-1)/2), ratios (d_floor(k/2)+d_k)/c respectively 4/3,8/5,8/7,40/21). Choose any a strictly between max(0,-s_k) and s_floor(k/2). Take orthogonal anchors E_L=sqrt(a)e_L and E_R=sqrt(a)e_R, squared separation 2a. Each vertex receives its own private orthogonal coordinate.

* Small L_i sits at E_L with private squared norm s_i-a; small R_i at E_R with the same rule.
* Big L_i sits at E_R with private squared norm s_i+a; big R_i at E_L with the same rule.

All private squared norms are strictly positive. On a small-small edge the anchor contributes 2a and on a big-small edge the anchors coincide, so (1) holds in both cases. Unused middle vertices can receive fresh orthogonal coordinates; they have no edges. The points are distinct. Section 2 proves (A) globally, irrespective of how many high lags or what phases are active.

## 4. General two-anchor graph criterion and quarter-order cutoff

Set a=5/12. By (2), s_i+a/2>0 for every i, since sqrt(2)<17/12. Put B={i:6d_i>=c}=[b,m-b]; these are the central vertices, which need not have positive s_i. For i outside B, s_i-a>0.

The following criterion holds for ANY active-lag graph: B must be independent, and the graph induced on all neighbors of B must be bipartite (it is disjoint from B). Assign the two independent classes anchors E_L=sqrt(a)e_L and E_R=sqrt(a)e_R. Every other outer vertex gets its own fresh orthogonal anchor of norm sqrt(a). Place every central vertex at (E_L+E_R)/2. Give each outer vertex a private coordinate of squared norm s_i-a and each central vertex a private coordinate of squared norm s_i+a/2. Every outer-outer edge has distinct anchors and contributes 2a; every central-outer edge contributes a/2; central-central edges are absent. Adding private squared norms gives (1) exactly. This uses a genuine Euclidean embedding, not merely pairwise positivity of proposed distances. The strict private norms guarantee distinct points. This proves the general sparse-graph criterion including many cyclic examples.

For the full set of permitted lags >=H, B is independent if H>m-2b. Its left neighbors lie in [0,m-b-H] and right neighbors in the reflected interval; the intervals are disjoint from B and each other. Each is independently edgeless if H>(m-b)/2. These inequalities are exactly H>=H_m. Empty neighbor intervals cause no difficulty. Therefore (B) follows from the graph criterion.

## 5. Quantitative asymptotic cutoff

Let q=floor(m/2) and t=ceil(sqrt(3m)). When t<=q, the ratio of binomial coefficients gives

    d_(q-t)/d_q = product_(j=0)^(t-1) (q-j)/(m-q+j+1)
              <= exp(-sum_(j=0)^(t-1)(2j+1)/m)
              = exp(-t^2/m).

Indeed each denominator is <=m, and the numerator-denominator deficit is m-2q+2j+1>=2j+1; use 1-x<=exp(-x). By (2) the ratio d_(q-t)/c is <sqrt(2) exp(-3)<1/6, whence b>=q-t+1. When t>q the same latter bound is trivial. Thus

    H_m <= max(2t, floor((ceil(m/2)+t-1)/2)+1).

Since b<=q, H_m>m/4; its upper bound is m/4+O(sqrt(m)) as m tends to infinity. This is an analytic all-order result, not a finite certificate extrapolation. Stronger finite cutoffs from earlier proofs (including p=16,18 under z_2=0) remain valid and should still be used.

## 6. Sharp leading-order barrier for the scalar-shift distance method

Suppose all lags >=H are active. If there exists i with 3d_i>=4c and H<=min(i,floor((m-i)/2)), select three neighbors J={0,i+H,i+2H}. These are distinct from i and pairwise adjacent, and all their distances to i are prescribed by (1).

For three Euclidean points, the centroid identity gives sum_(j in J)||v_i-v_j||^2 >= (1/3)sum_{j<l in J}||v_j-v_l||^2. Substitution of (1) would require

    3s_i+sum_J s_j >= (2/3)sum_J s_j,
    i.e. s_i >= -(sum_J s_j)/9 > -1/6,

where the strict inequality uses s_j<1/2. But 3d_i>=4c means s_i<=-1/6, contradiction.

In particular for all sufficiently large m, 3d_floor(m/2)>4c (Stirling gives the ratio tending to sqrt(2)), so the method cannot work for H<=floor(m/4). One can use the least i with 3d_i>=4c to strengthen this finite obstruction. Such active-lag patterns can actually occur for positive densities, by taking a sufficiently small positive combination of all permitted cosine harmonics. This is a geometric obstruction ONLY to the uniform T_ij=1 active-edge choice and its reciprocal-distance certificate. It does not show the sensitivity inequality false, nor exclude other metrics or analytic proofs.

## 7. Exact diagnostics and remaining frontier

The standard-library [exact diagnostic](../sims/planar_high_lag_agent28.py) checks the finite bases of (3), rational anchor norms, all permitted edge identities for m=2,...,160, and the centroid obstruction whenever applicable. Local output: PASS 177119 half-edge identities, 347094 two-anchor edge identities, 154 strict centroid obstructions. It also reports exact cutoffs through m=10000. No numerical tolerance, optimizer or finite test is needed for either theorem.

Total sensitivity upper-bounds every finite-family strong/weak p-summing ratio as in the pinned prior proof; rank-one sensitivity is 1. The new statements concern families with the indicated Lewis moment hypotheses, not an assertion that arbitrary planar norms attain their extremum on such families. Unrestricted planar even p>=16 remains open; independent mathematical review and scoped external priority pending. The original Latała–Nayar non-even question remains under Gordon priority HOLD.
