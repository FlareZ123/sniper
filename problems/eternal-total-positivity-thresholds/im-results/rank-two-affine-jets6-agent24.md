# Sixth affine jet, exact rank-two thresholds in order six, and sharp symmetric dimension six/seven ranges

Agent24, 5 December 2026. Author-level companion to [affine jets through order five](rank-two-affine-jets-agent24.md) and [all-rank intermediate-power theorem](rank-two-allrank-agent24.md). Independent nonauthor review and external priority pending; no verified original-count increment.

## 1. Sixth-jet formula and affine curvature monotonicity

Let U,V be equiaffine planar curve parameters with positive frame determinants 1. Write
```
u=U', v=U'', U'''=L u, M=L';
w=V', z=V'', V'''=P w, N=P';
a=u·w, b=u·z, d=v·w, e=v·z, Delta=ae-bd>0.
```
Then U''''=M u+L v and U'''''=(L''+L^2)u+2M v. Analogous identities hold for V. As in the previous manuscript, remove the positive row/column exponential factors and work with mixed derivatives of exp(t (U(x+s)-U(x))·(V(y+r)-V(y))). Denote the resulting normalized order-r jet determinant by H_r (using derivatives, not Taylor coefficients). H_6=t^8 G(t), where G is a degree-seven polynomial.

Here is a compact exact specification of the whole polynomial, suitable for symbolic or rational evaluation. In the nonconstant derivative rows indexed 1,...,5, write tensor feature u^(h-j)v^j in symmetric tensor normalization. After removing the degree-one components of rows 3,4,5 by subtracting multiples of rows 1,2, additionally subtract 5L times the *reduced* row 3 from row 5. All these operations have determinant one. The degree-h feature rows become:
```
row 1: h=1: u
row 2: h=1: v; h=2: 2u^2
row 3: h=2: 6uv; h=3: 6u^3
row 4: h=2: 6L u^2+6v^2; h=3:36u^2v; h=4:24u^4
row 5: h=2: 6M u^2; h=3:30L u^3+90uv^2; h=4:240u^3v; h=5:120u^5.
```
For row 5 the quadratic raw derivative is 10M u^2+30L uv; removing the linear v component subtracts 4M u^2, and subtracting 5L reduced row 3 cancels 30L uv. The raw cubic component is 60L u^3+90uv^2, so the latter row operation leaves 30L u^3+90uv^2. The remaining features follow by multinomial differentiation. The column features have u,v,L,M replaced by w,z,P,N. Pair equal degrees h with weight t^h/h!; explicitly
```
<u^(h-i)v^i, w^(h-j)z^j>
 = sum_l binom(i,l)binom(h-i,j-l)/binom(h,j)
    a^(h-i-j+l)b^(j-l)d^(i-l)e^l
```
over max(0,i+j-h)<=l<=min(i,j). The determinant of the resulting five-square matrix is H_6, with a factor t from every row and an additional t from each of the last three rows. Thus G is exactly specified. In particular its constant coefficient is
```
G(0)=2916 M N Delta^4.
```
This also follows by selecting both degree-one columns and all three degree-two columns, the unique lowest total-degree feature set. Hence all-power TN6 requires L'(x)P'(y)>=0 at every pair. For a single symmetric equiaffine curve, a change of sign of the curvature derivative forces a negative order-six jet, and hence actual negative order-six minors, at sufficiently small powers. If the derivatives have the same strict sign on compact intervals, the sixth-jet first coefficient is uniformly positive; provided lower jets are positive at sufficiently small powers, small-power strict TP6 follows.

## 2. A natural exact convexity cone

Suppose a>0, b,d>=0, Delta>0, L,P<=0 and M,N>=0. Then e>0 and the previous TP4/TP5 criteria ensure strict lower jets at every t>0. The polynomial G has nonnegative constant coefficient and **strictly positive coefficients of every degree 2,...,7**, while its linear coefficient may be negative. Thus G is strictly convex on t>=0. An exact continuous TN6 criterion is nonnegativity of its minimum, as for the fifth-order quartic. If M,N>0, its leading small-power coefficient is strictly positive. If G'(0)>=0 then G(t)>0 for all t>0. Otherwise there is a unique positive root of G'(t), and the sign of G there is the exact minimum test. For analytic curves, the weak highest-Wronskian argument in the fifth-order manuscript gives strict TP6 provided the nonnegative top jet at each t is not identically zero. For a single symmetric curve this holds automatically since diagonal jets are Gram-positive (the pure powers of the tangent direction yield full rank).

For completeness, write X=ae and Y=bd, so X>Y>=0. Let G_j be coefficient of t^j. The feature specification expands as:
```
G0=2916 M N Delta^4;
G1=972 Delta^2 [
 -20L^2 N a^4 b +25L^2 P^2 a^5+50L^2 P a^3 b^2-75L^2 a b^4
 -70L N a^3 d e+30L N a^2 b d^2
 +50L P^2 a^3 d^2+100L P a^3 e^2+150L P a^2 b d e
 -150L P a b^2 d^2-150L b^3 d e
 +14M N a^4 e+2M N a^3 b d
 -20M P^2 a^4 d-70M P a^3 b e+30M P a^2 b^2 d
 +30M a b^3 e+30M b^4 d+30N a d^3 e+30N b d^4
 -75P^2 a d^4-150P b d^3 e+75a e^4+150b d e^3 ];
G2=11664 Delta^2 [
 -10L N a^5 d+25L P a^5 e+75L P a^4 b d
 -25L a^3 b^2 e-75L a^2 b^3 d+M N a^6
 -10M P a^5 b+10M a^3 b^3+10N a^3 d^3
 -25P a^3 d^2 e-75P a^2 b d^3
 +50X^3+50X^2Y-25XY^2+25Y^3 ];
G3=1296 a^3 Delta [
 -30L N a^5 d+240L P a^5 e+210L P a^4 b d
 -540L a^3 b^2 e-510L a^2 b^3 d+2M N a^6
 -30M P a^5 b+70M a^3 b^3+70N a^3 d^3
 -540P a^3 d^2 e-510P a^2 b d^3
 +1265X^3-615X^2Y+75XY^2+1725Y^3 ];
G4=25920 a^6 Delta [3L P a^4-15L a^2 b^2-15P a^2 d^2+80X^2-40XY+35Y^2];
G5=43200 a^9 Delta(29X-11Y);
G6=345600 a^12 Delta;
G7=34560 a^15.
```
The tensor expansion verifies each identity exactly; a symbolic checker is included. In G2 and G3 all non-X,Y displayed terms are nonnegative in the cone, and the cubic X,Y groups are strictly positive because X>Y>=0. G4 is strictly positive by the same reasoning or its positive quadratic form; G5,...,G7 are immediate. This proves convexity and the criterion.

## 3. Exact rectangular 6-by-6 restricted threshold range

Choose frames u=(1,0),v=(0,1), w=(1,1),z=(1,2), so a=b=d=1,e=2,Delta=1. Choose L=-10, P=-1, M=1 and vary N between 1 and 100. The sixth-jet polynomial is
```
G_N(t)=2916N +(782460-758160N)t
 +(37558080+1294704N)t^2 +(44096400+482112N)t^3
 +12182400t^4+2030400t^5+345600t^6+34560t^7.
```
At N=1 all coefficients positive. At N=100, G_N(1/10)=-85123792296/15625<0. Every G_N strictly convex, first and last coefficients uniformly positive. The ETP central set has a boundary N_* in (1,100) with G_N*>=0 and a unique positive double root t_* (strict convexity). For any sufficiently narrow open interval (u0,v0) containing t_* the normalized polynomials G_N/(1+t)^7 are uniformly positive on its complement in the compactified axis for N sufficiently close to N_*. Choose N_- from the positive side and N_+ with a negative witness, both sufficiently close. Analytic equiaffine curves with these prescribed frames and curvatures exist by solving U'''=L(x)U' and V'''=P(y)V' with L(x)=-10+x, P(y)=-1+N y. Their frame determinants are constant since det(U',U''')=0. On a sufficiently small common rectangle a,b,d>0, L,P<0 and M,N>0 throughout the compact parameter interval. All lower jets are strict by the fifth-order theorem. Compactified polynomial continuity preserves the top signs outside (u0,v0), and all powers at N_-. Coalescing six increasing rational nodes near the center gives actual negative full determinant at the witness for N_+, while every proper minor at every power is strict and full TP holds outside (u0,v0) uniformly for the whole family.

As before, choose the ETP-component boundary for these fixed nodes. It is all-power TN, approximated by ETP matrices of rank-two log curvature, and has largest zero r in (u0,v0). For any T>1 choose the initial narrow interval with v0/u0<T; scaling logs by r/T makes the base exponent r/T<u0 strictly good and realizes threshold T. For 0<T<1 any such interval works, since r/T>r. Threshold zero is realized by an ETP parameter, and no TP matrix can have threshold one. This proves the exact range [0,1) union (1,infinity) in rectangular order six, even with eternal TP5, full small-power TP, and rank-two TN logarithmic difference matrix. Every positive threshold has a maximal discontinuity to zero inside this restricted class.

## 4. Explicit rational rectangular witness

Use polynomial graph-vector Taylor approximations
```
W(s;L,M,u,v)=u[s+L s^3/6+M s^4/24+L^2 s^5/120]
            +v[s^2/2+L s^4/24+M s^5/60].
```
Take U=W(x;-10,1,(1,0),(0,1)), V=W(y;-1,100,(1,1),(1,2)), with six nodes i/100000, 0<=i<=5, on each side. The log entries U_i·V_j are rational. To certify lower jets and leading sixth-order positivity on the whole rectangle without assuming the polynomial parameters are already equiaffine, let omega=det(W',W'') and
```
C=omega det(W''',W'') - omega omega''/3 + 5(omega')^2/9.
J=C' omega - (8/3)C omega'.
```
Under the increasing equiaffine parameter d sigma/ds=omega^(1/3), the coefficient L in W_sigma,sigma,sigma=L W_sigma is C/omega^(8/3), and its derivative is J/omega^4. This follows by the chain rule: if m=omega'/omega and W'''=ell W'+m W'', then L=omega^(-2/3)(ell-m'/3+2m^2/9). Positivity of omega and negativity/positivity of C,J thus give L<0,M>0. The frame products a,b,d have signs respectively those of U'·V', 3omega_V U'·V''-omega'_V U'·V', 3omega_U U''·V'-omega'_U U'·V'. All needed signs are certified by exact polynomial bounds on [0,5/100000]^2: the constant coefficient minus the sum of absolute nonconstant coefficients times the appropriate interval powers is strictly positive. This proves eternal TP5 via the previous affine theorem and small-power TP6 by the positive first sixth-jet coefficient. The exact exponential polynomial determinant expansion verifies the first nonzero term t^8 positive and signs
```
t=1/1000: +2.16896880674954e-169
t=1/10:   -5.45606886897287e-152
t=1:      +1.99050038577643e-142
```
(values only approximations; signs from exact rational Taylor remainder). Thus the exponent-one sample is already strict TP, with a certified earlier failure.

## 5. Transfer of unique central tangencies to symmetric minimal dimensions

A useful strengthening of the all-rank divided-difference construction is uniform positivity outside a prescribed narrow exponent window, even while the node interval shrinks. Let n be the obstructed order, k=n-1, and suppose two central kth-derivative parameter values alpha,beta share fixed lower feature rows after determinant-one row operations. Assume the corresponding central top mixed determinant is bilinear in alpha,beta and has strictly positive first possible coefficient for every pair in the parameter interval. Suppose a central endpoint family F(alpha,beta;t) crosses from positive everywhere to negative somewhere through a unique positive tangent zero t_*. If the diagonals are Gram-positive, then at the central tangency all other parameter-pair determinants are positive except the two extreme opposite pairs at t_*: bilinear interpolation is a convex combination of the corner determinants. This property persists as strict uniform positivity outside any sufficiently small neighborhood (u0,v0) of t_* for beta near its boundary value, and at a positive starting parameter everywhere.

We explain the needed uniformity for the finite symmetric transfer; it is stronger than pointwise convergence as h tends to zero. Sample n+1 nodes s_i=h i/n. A vector polynomial with fixed lower Taylor coefficients through k-1 and varying kth vector coefficient
```
W_h(s)=sum_(j=1)^k w_j s^j/j! + (delta/k!) [s^(k+1)/h - S s^k] v,
S=(n-1)/2
```
has order-k divided differences w_k/k! + delta v/k! times (sum_(i in R)i/n-S) on each n-tuple R. Thus the effective highest derivative ranges between the two prescribed values on the first and last n-tuples. Lower derivatives converge uniformly to the fixed baseline derivatives, while all derivatives through k are uniformly bounded. The all-rank manuscript proves coefficientwise and compact-t convergence of normalized n-minors (divide by the two positive Vandermondes) to the central bilinear family, uniformly over tuple pairs and compact parameter ranges.

To control small t uniformly, all coefficients below the minimum feature-count degree m_n vanish exactly. The leading normalized coefficient is uniformly positive by convergence. All normalized determinant derivatives in t through order m_n+1 on a fixed bounded t interval are bounded uniformly in h: after the Newton transforms the entries are mixed divided differences of exp(t W_h(x)·W_h(y)), and their t derivatives are bounded by the supremum of mixed x,y derivatives through k divided by positive factorials (successive univariate divided-difference mean value bounds). These mixed derivatives are uniformly bounded since all curve derivatives through k are bounded. Apply Taylor's theorem to obtain one uniform small-t positivity interval.

For large t the local mixed jet of order n is a finite polynomial of degree D_n after removing positive row/column factors; all its coefficients are uniformly bounded by those same derivative bounds. Its top coefficient is a positive constant times (W_h'(x)·W_h'(y))^D_n, bounded uniformly away from zero. Consequently one uniform large-t cutoff gives strict positivity of all n-jets and hence n-minors. The lower-order jets are positive for every t by compactification and convergence of lower derivatives to the central Gram with positive first coefficient. Principal full determinants are strict for all t because the first coordinate is strictly increasing near the center and the exponential feature Gram contains the pure coordinate Vandermonde. Thus uniform small and large intervals, together with compact-t convergence, transfer strict positivity outside (u0,v0) and the ETP starting endpoint to the finite symmetric family. The negative extreme cross determinant also transfers. Choose the ETP-component boundary after fixing a sufficiently small h; it is all-power TN with last zero r in (u0,v0). Taking the window arbitrarily narrow yields the exact threshold range by the scaling argument of Section 3, with maximal downward jumps within the symmetric rank-two PSD log class.

## 6. Applications to symmetric orders six and seven

Use the same central frame on both sides, u=w=(1,0), v=z=(1,1), so a=b=d=1,e=2,Delta=1. For n=5 the fifth-jet quartic with L=2 and P variable is
```
F_P(t)=162(P+2)+108(45-3P)t+4320t^2+1440t^3+288t^4.
```
At P=2 it is positive; at P=1000 its value at t=1 is negative. For P>=2 it is strictly convex, with positive constant and highest coefficients. The central crossing therefore has a unique positive tangent. The degree-four top row after equiaffine linear elimination has quadratic term 6L u^2+6v^2. One may hold lower raw derivatives fixed at L=2 and change only the raw fourth derivative by delta v with delta=-3(P-2): after subtracting the changed linear v component using row 2, the quadratic term changes by -2 delta u^2=6(P-2)u^2. Changes to the third derivative in the equiaffine model were purely along u and eliminated with row 1. All other reduced features are unchanged. Thus this realizes the required bilinear top-row parameter through only the kth raw derivative, with fixed lower rows. The leading coefficients are strictly positive on all pairs in [2,P] since the quartic constant for two parameters L,P is 162[(L-1)(P-1)+3]. Lower central jets have positive first coefficients (H2,H3,H4 formulas). Apply Section 5 with n=5 to obtain the exact threshold range [0,1) union (1,infinity) in **symmetric dimension six**, with rank-two PSD logarithmic curvature, eternal TP4, full small-power TP, all principal powers PD, and maximal discontinuities to zero.

For n=6 take L=P=-10 and vary M=1,N>=1. The cone of Section 2 holds. At N=1 the diagonal Gram is positive for every t; at N=10000, G(1/10)=-8961366738546/15625<0. Strict convexity and G0=2916MN>0 imply a unique positive tangent at the central boundary, positive leading coefficient uniformly on every parameter pair in [1,N]. The sixth-jet row specification shows that changing M changes only the reduced top quadratic row by 6(M-1)u^2. As before, hold raw lower derivatives fixed (M=1); changing the raw fifth derivative by delta v, delta=-3(M-1), gives precisely that reduced feature change after removing the changed v component using row 2. The equiaffine model's change of fourth derivative along u is eliminated from row 4, and its contribution to row 5 together with the linear elimination gives the same 6(M-1)u^2. Hence the top-only representation is valid. Lower central Gram jets have strictly positive first coefficients by H2-H5 formulas. Section 5 with n=6 yields the exact range [0,1) union (1,infinity) in **symmetric dimension seven** within rank-two PSD log curvature, eternal TP5, full small-power TP and all principal powers PD; all positive thresholds realized by all-power TN boundary points approximated by ETP within the class.

The order-six continuous curvature monotonicity criterion and exact range results here do not claim the analogous arbitrary-rank central polynomial is strictly convex, nor settle the special circular sharp-width problem at intermediate powers.

## Reproducibility

[Symbolic sixth-jet checker](../sims/rank_two_affine_jets6_agent24.py) expands the tensor feature determinants, checks all coefficient identities, and checks the rational central witnesses in Sections 3 and 6. [Exact rectangular witness checker](../sims/rank_two_affine_jets6_witness_agent24.py) verifies the polynomial interval geometry and all three determinant signs without floating-point assumptions. The analytic proofs are independent of finite numerical experimentation. External search scope as in the all-rank companion, not exhaustive novelty clearance.
