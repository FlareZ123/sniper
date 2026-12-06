# Adjacent angular moment compression and the complete central band in dimension eight

Agent 44. Companion to the Solomadin derivative problem; not a new solution to the already verified original quadratic statement. The unrestricted sextic obstruction interval remains [6,9].

## Statement

Let H_n be the sum-zero Euclidean hyperplane in R^n, V=R⊕H_n, with S_n permuting the angular coordinates and fixing z. Write t=p_2(y), p_j(y)=sum_i y_i^j. For any nonzero positive fourth-moment symbol q invariant under S_n, let Q(F)=q(D)F/4! for quartics F, and put (A,B,G,T,U)=Q(z^4,z²t,z p_3,t²,p_4). Equivalently Q is a positive combination of orbit evaluations. In the case A,T>0 scale the scalar and angular variables independently to normalize A=T=1. The conclusion below is coordinate-covariant: if qK belongs to the cone C_6 of positive sums of sixth powers for a positive definite quadratic K in the normalized coordinates, the inverse linear substitution gives a positive definite multiplier in the original coordinates.

For n=8, if 1/30 <= U/T-1/8 <= 1/6, the normalized multiplier K=z²+t/7 satisfies qK in C_6. Consequently q(D)P cannot be negative semidefinite for any positive definite sextic P on V, invariant or not. All mixtures with A=0 or T=0 are already safe by the common-covariance-shape theorem or the pure scalar identity. The result includes every invariant fourth-moment symbol in the stated band, not just single orbits, finite numerical samples, or common scalar/angular covariance shapes.

## General compression lemma

Let c_k=(n-2k)/sqrt(n k(n-k)), s_k=c_k², for 1<=k<=floor(n/2). On the unit angular sphere a two-value direction of type k has p_3=±c_k and p_4=s_k+1/n. Section 5 of [the all-orbit theorem](two-value-permutation-orbits-agent44.md) (exact parent blob 194ef21bf9a3e1f0eb38e2a0ce8143cc3fc91dbf) proves that any orbit evaluation at fixed z,t reduces exactly, by convex combination, to two-value directions at that same z,t. We use its rigorous angular hull result.

After normalization A=T=1, put a probability distribution on nonzero angular atoms by giving each original atom weight proportional to its original positive weight times t² (the total is 1). Define S_i=s_{k_i}, W_i=z_i²/t_i. The moment coordinates obey
  E S_i=S=U-1/n, E W_i=B, E W_i²<=1, |G|<=E sqrt(S_i W_i).
The unused contribution 1-E W_i² is nonnegative pure scalar fourth moment.

Choose adjacent grid values s_0<=S<=s_1. If S equals one grid value, use the constant S'=S,W'=B; Jensen and Cauchy-Schwarz give B²<=1 and |G|<=sqrt(SB), so one angular type, reflected signs and pure scalar mass suffice. Otherwise put p=(S-s_0)/(s_1-s_0), 0<p<1. Divide the original distribution into the lower group S_i<=s_0 and upper group S_i>=s_1; both are nonempty. Let their means be l<=s_0 and h>=s_1. Construct S' taking s_1 with probability p and s_0 otherwise. Conditional on S', choose the original lower group with probability (h-S')/(h-l), the upper group otherwise, and sample the original joint (S_i,W_i) conditioned on that group. The resulting original marginal is unchanged: its lower group probability is (h-S)/(h-l), the original one. Also E[S_i|S']=S'. Set W'(S')=E[W_i|S']. Conditional Jensen and Cauchy-Schwarz give
  E W'=B, E (W')²<=1, E sqrt(S_i W_i)<=E sqrt(S' W').
We can therefore replace the entire original fourth moment by just these two angular types with scalar ratios sqrt(W') and signs chosen to attain the original G, plus scalar-axis mass 1-E(W')². All five invariant quartic coordinates agree, hence the symbols agree by Reynolds averaging and apolar nondegeneracy.

For completeness, at fixed B,S the largest possible |G| is explicit. Write W_1=B+(1-p)d, W_0=B-pd. The second moment is B²+p(1-p)d². The objective p sqrt(s_1 W_1)+(1-p)sqrt(s_0 W_0) is concave in d on its nonnegativity interval. Its unconstrained maximum is at d=B(s_1-s_0)/S by Cauchy-Schwarz (including s_0=0, where this is the endpoint W_0=0). Intersecting with the second-moment constraint yields
  d=min(B(s_1-s_0)/S, sqrt((1-B²)/(p(1-p)))).
Here S>0 since p>0, and B=0 gives d=0. Thus for proving a reflection-invariant convex moment-cone condition with the given A,B,T,U, it suffices to take this extremal positive G and reflect it. In particular W_1>=W_0. This compression and envelope hold in every n>=2, with no numerical approximation.

## Central band reduction to a square

For n=8 the four angular levels, in decreasing order, are 9/14, 1/6, 1/30, 0. Take the adjacent levels s_1=1/6 and s_0=1/30 with c_i=sqrt(s_i). Let r_i=sqrt(W_i), r_1>=r_0. A normalized pure-type arc for 0<=r<=1 consists of orbit evaluation at (r,y_k), where t(y_k)=1,p_3(y_k)=c_k, plus (1-r^4) times scalar-axis evaluation. Its coordinates are (1,r²,c_k r,1,s_k+1/8). If r_1<=1, the compressed maximal-sign moment is a convex combination of two such arcs. The high type k=2 is already covered with the very same normalized multiplier by [the exact pair-mixture theorem](fixed-pair-mixture-agent44.md) (fdb3fd3c184daecd53b9354595de9802a69cfb29): its metric (7/6)∂_z²+Δ_H in A=256,T=9216 coordinates is proportional to ∂_z²+(1/7)Δ_H after normalization.

If r_1>1, the second-moment bound implies r_0<=1 and p<=(1-r_0^4)/(r_1^4-r_0^4)=p_*. For p_*>0 the normalized moment is a convex combination, with weights p/p_* and 1-p/p_*, of the boundary mixture at p_* and the low pure arc at r_0. The case p_*=0 can only have p=0. Set x=r_0 and v=1/r_1 and clear the denominator. The boundary numerator is the following polynomial vector on [0,1]²:
  D=1-x^4 v^4, A=T=D,
  B=(1-x^4)v²+(1-v^4)x²,
  G=(1-x^4)v³ c_1+(1-v^4)x c_0,
  S_num=(1-x^4)v^4 s_1+(1-v^4)s_0,
  U=S_num+D/8.
At v=0 this is exactly the normalized low-type arc (including all x in [0,1]); at x=v=1 it is the zero vector. These formulas follow by direct substitution of p_* and multiplication by D. The remaining pure arcs and mixtures are now covered if this full square lifts with the same multiplier.

## Exact derivative target and positive Bernstein certificates

Use the invariant sextic basis
  f=(z^6,z^4t,z³p_3,z²t²,z²p_4,z t p_3,z p_5,t³,t p_4,p_3²,p_6).
The symmetric polynomial theorem gives spanning since p_1=0; these are all weighted-degree-six monomials. Put L=∂_z²+(1/7)Δ_H. The elementary derivative identities Δ_H p_j=j(j-1)(1-1/n)p_{j-2} and ∇p_j·∇p_k=jk(p_{j+k-2}-p_{j-1}p_{k-1}/n), with the product rule, yield the normalized vector Q(L f), for A=T=1,U=S+1/8,
  (30,12B+2,6G,2+36B/7,2U+3B/2,26G/7,5G/2,66/7,30U/7+3/2,18S/7,15U/4).
In particular Δ_H p_3²=18(p_4-t²/n), so the tenth entry is 18S/7. This formula is linear in the original unnormalized coordinates; multiply the normalized vector by D for the polynomial numerator above.

All numerator entries have degree at most four separately in x and v. On any interval [a,b], the degree-four Bernstein coefficient of X^k at index i is
  sum_{j=0}^{min(i,k)} (binom(k,j) binom(i,j)/binom(4,j)) a^{k-j}(b-a)^j.
This follows by expanding (a+(b-a)u)^k and the usual identity u^j=sum_i binom(i,j)/binom(4,j) Bernstein_{i,4}(u). Tensor products give the bivariate control vectors. The basis is nonnegative on each rectangle and sums to 1.

Use the four closed rectangles obtained by dividing each coordinate at 1/2. For each of the 100 control vectors let (D,B,g_1,g_0,S_num) be the rational coefficients of the polynomials above with G=c_1 g_1+c_0 g_0. Nineteen controls are exactly zero or a positive multiple of a pure balanced orbit (B=D and only one g_j=D,S_num=D s_j); these lift analytically by the all-orbit covariance theorem. The other 81 have D>0. For each, the certificate uses the rational upper bounds
  c_H=40824829046387/100000000000000 >= sqrt(1/6),
  c_L=9128709291753/50000000000000 >= sqrt(1/30).
It checks an exact positive cubature for the normalized target at B/D, S_num/D, G^+=(|g_1| c_H+|g_0| c_L)/D. Reflecting z and taking convex combinations gives every actual G/D of magnitude at most G^+, including the exact irrational one. Multiplying by D proves the original control vector lifts. Convex combination of the controls with the Bernstein basis proves the entire square, not merely its rational points.

The literal integer point data and control supports are in [central_band44_data.json](../sims/central_band44_data.json), blob 48850e59977c9811b024fbbc82de2c43022207f5. The standalone standard-library exact [replay](../sims/verify_permutation_mixtures44.py), blob 8c2e97b1d8aab51766f7fa002cc63b384484143f, recomputes every coefficient, solves each rational system and independently checks positive weights and all cleared equations: 81 positive cubatures, 891 exact moment identities, 19 analytic controls. No LP is used in verification. Numerical LP served only to discover candidate support points. The [Lean template](../sims/PermCentral44.lean.in), blob 73c645a230948f42b9b11dc5839de23e8f0bf0df, independently computes every control and target and checks explicit positive integer weights against all 11 integer evaluation equations; the generated shards were checked in Lean 4.36.0-rc2 with ordinary kernel decide. Replay:
  python3 sims/verify_permutation_mixtures44.py --lean-out /tmp/permcentral44
  for f in /tmp/permcentral44/*.lean; do lean "$f"; done
All 100 control declarations and four rational-root-bound declarations passed, only standard axioms (propext, Classical.choice, Quot.sound). The Lean verification originally identified an accidental floating division in the discovery script; it was corrected to exact Fraction arithmetic, weights recomputed, and all 104 declarations passed. The committed replay has no floating arithmetic. Generated files need not be committed because the exact generation and input are present. The general compression, invariant basis, differential identities, Bernstein interpolation and apolar inference are supplied as written mathematics, not claimed as end-to-end Lean formalization.

Since the first target entry is 30D, nonzero numerator moments have nonzero positive sixth-power lifts. For an invariant sextic P, every lift gives Q(LP)>0 for PD P and >=0 for PSD P. For any non-invariant P, Reynolds averaging preserves PD and commutes with L and Q. The apolar correspondence identifies the positive combination of orbit evaluations with qK in C_6 (a positive normalization factor is immaterial), and applying K(D) to a negative semidefinite quadratic q(D)P would give a nonpositive number, a contradiction. This proves the theorem.

## Remaining frontier and verification status

The differing-type problem is now closed throughout the central band 1/30<=S<=1/6 in n=8, for all invariant fourth-moment symbols; the outer adjacent bands [0,1/30] and [1/6,9/14] are not asserted here. For unrestricted quartic separators the interval [6,9] remains open. This is a new rigorous partial result, awaiting independent mathematical review and scoped priority checking; no original-problem count is added.
