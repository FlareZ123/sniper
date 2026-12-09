# Sharp universal lower threshold for uniform input profiles at P

Agent 7, 2026-12-05. Complete candidate classification for the uniform-input subclass, independent review and scoped novelty pending. Not a solution of the general unequal-input-profile problem or an additional original-problem count.

## Statement

Put P=log(3)/log(3/2), q=log_2(3), and define
A(P)=max_{0<=z<1} log(2(1-z^P))/log(2-z).
For 1<a<=P, the universal Hlawka property for zero-sum quadruples with four equal input norms, over ALL Hilbert-valued Luxemburg spaces with measurable exponents in [a,P], holds if and only if a>=A(P). In particular the previously known forbidden three-coordinate family is sharp for this entire subclass. Rigorous bracket: 1.30437<A(P)<1.3045; indicative numerical value 1.3043767380785 (not used in proof).

At a>A(P), the only nonzero equality configurations, after normalizing the input norms to 1, are disjoint equal half-pair vectors of norm 2/3 supported where p=P. At a=A(P) there is one more type described in Section 5.

Necessity: the explicit witness from full-range-paired-and-forbidden-agent7.md, with exponents (a,a,P), has half-pair vectors (t,t,0),(t,-t,0),(0,0,z), where t=(1-z^P)^(1/a)/2. Its four even-sign sums have unit norm; the sum of the three half-pair norms is 2^(1/a)(1-z^P)^(1/a)+z, which exceeds 2 precisely when 2(1-z^P)>(2-z)^a. The maximum in A exists in (0,1), and the maximizer z_* is unique: at a=A(P), the strictly concave function 2^(1/a)(1-z^P)^(1/a)+z reaches maximum 2 at exactly one interior z. The case a=1 is also excluded by taking any exponent strictly between 1 and A(P) in the allowed range.

## 1. Optimized common modular coefficients

Normalize the four input norms to 1 and denote the three complementary half-pair vectors by X_j; each norm is <=1. For a strict violation choose s_j=2N(X_j)/sum N(X_k) so s_j<=1, sum s_j=2, all positive, s_j<N(X_j). For equality choose s_j=N(X_j). Sort s1>=s2>=s3. Put B=s1^P+s2^P, A=1-s3^P, and
c1=A*s1^P/B, c2=A*s2^P/B, c3=s3^P.
All c>=0, sum c=1, and c_j<=s_j^P because B+s3^P>=3(2/3)^P=1. The novelty over the proportional certificate is to saturate the smallest cap, distributing the remaining mass proportionally over the two larger caps. We prove
F_p(x)>=sum_j c_j |x_j/s_j|^p  (1)
for p in [A(P),P], where F_p is the scalar average of the four even-sign p powers (explicit formula in uniform-profile-direct-agent7.md). Zero coefficient terms are omitted. Integration gives the norm-sum theorem, because each selected normalized modular is >1 in a strict violation. At equality the inequalities hold pointwise with equality a.e. Hilbert-valued extension follows by the Gaussian scalarization preserving all modulars in scalarization-six-coordinate-reduction-agent7.md.

For q<=p<2, Hausdorff–Young gives F_p(x)>=||x||_{p'}^p; weighted Holder yields (1) provided sum (c_j/s_j^p)^{1/(2-p)}<=1. At p=q this follows from c_j<=s_j^P and (P-q)/(2-q)=P, so each term is at most c_j. For larger p<2, the expression s_j*(c_j/s_j^2)^{1/(2-p)} decreases, strictly for at least one positive c_j: if s3>0 its ratio is s3^{P-2}<1, otherwise s1=s2=1 and c1=c2=1/2. Thus (1) is strict at nonzero x for q<p<2. For 2<=p<=P, F_p(x)>=||x||_2^p>=sum |x_j|^p, and every d_j=c_j/s_j^p<=1. For p<P each positive s has d<1 (s3<=2/3; if s1 or s2 equals 1 then B>A and c_j<s_j^P). At p=P, equality at nonzero x requires a single nonzero coordinate with saturated cap; if S=B+s3^P>1, this is only coordinate 3. If S=1 all s_j=2/3.

## 2. Analytic critical chart for the low exponents

Let A(P)<=p<=4/3, r=P-p. In this section 27/10<P<271/100 and 13/10<p<=4/3. Write s1=m+e, s2=m-e, s3=2-2m. Assume 3/4<=m<=4/5, 0<=e<=1/16, and x=(1,x,y), with 63/64<=x<=1, 0<=y<=x. We prove (1) on this whole chart without any interval lower-bound acceptance at its equality locus.

Set d1=A*s1^r/B, d2=A*s2^r/B, d3=s3^r, K=2^{p-2}, delta=1-x. By definition of A(P),
A*m^{-p}=(1-s3^P)/((2-s3)/2)^p<=2^{p-1}=2K.  (2)
We have d1+d2<=A*m^{-p}-e^2. To see this, s2>=2/3, s1<=7/8, r in [41/30,141/100], and
B-m^p(s1^r+s2^r)>= [P(P-1)s2^{P-2}-m^p*r(r-1)s2^{r-2}]*e^2>=2e^2.
This is the symmetric second-order Taylor bound; the bracket exceeds (27/10)*(17/10)*(2/3)-(3/5)*(3/2)>2. Moreover A>=3/4, m^{-p}>=5/4, B<=49/32, so A*m^{-p}*2/B>1. Also
0<=d1-d2<=2r*e/B<=4e,
using B>=2(3/4)^3=27/32 and r<3/2. Consequently
d1+d2*x^p <= K(1+x^p)-(9/10)e^2+(8/3)e*delta.  (3)
Indeed (1+x^p)/2>=9/10 and 1-x^p<=p delta.

For nonnegative a,b let M_p(a,b)=(|a+b|^p+|a-b|^p)/2. Convexity yields M>=a^p and M>=b^p. Scalar Clarkson gives M>=K(a^p+b^p): apply (u+v)^p+(u-v)^p<=2(u^p+v^p), u>=v>=0, to u=a+b,v=|a-b|; the latter inequality follows by integration from (u+v)^{p-1}-(u-v)^{p-1}<=(2v)^{p-1}<=2v^{p-1}. Averaging the lower bounds M>=K(a^p+b^p) and M>=b^p, we get
F_p(1,x,y)>= (1+x)^p/2+K*delta^p/4+(1+K)*y^p/4.
Here K>3/5 since 2^7<(5/3)^10, and d3<=2^{-41/30}<2/5 since 2^71>5^30. The Jensen gap on [x,1] gives (1+x)^p/2>=K(1+x^p)-delta^2/4: second derivative of t^p is <=1 for t>=63/64 and p<=4/3; apply midpoint Taylor and 2^{p-1}<2. Thus
F_p(1,x,y)-d1-d2*x^p-d3*y^p
>= (3/20)delta^p -(1/4)delta^2 +(9/10)e^2 -(8/3)e*delta + (2/5-d3)y^p
>= [(3/20)-(1/4+160/81)/16]*delta^p +(2/5-d3)y^p>=0.
The second inequality completes the square and uses delta^{2-p}<= (1/64)^{2/3}=1/16. Both displayed coefficients are strictly positive. If delta=y=0, the d-sum estimate forces e=0 at equality, then (2) forces p=A(P) and s3=z_*. This proves the analytic local inequality including exact equality.

## 3. Exhaustive strict interval complement

Use the same sorted profile parameterization and amplitude chart as uniform-profile-direct-agent7.md:
s1=(2+u)/3, s2=(4+u(3v-1))/6, s3=(4-u(1+3v))/6, u,v,x,z in [0,1]; sorted amplitudes (1,x,y=xz).
Because d1>=d2, the worst ordering is one of t=(1,x,y), (1,y,x), (x,y,1). The checker proves strict positivity of H=B*(F_p(t)-s3^{P-p} t3^p)-A*(s1^{P-p} t1^p+s2^{P-p} t2^p) for all three orderings except the analytic chart. The analytic chart is used ONLY for order 0, u in [9/32,3/8], v>=7/8, x>=63/64, p<=4/3. These bounds imply the m,e conditions in Section 2 (m=2/3+u(1+3v)/12, e=u(1-v)/4). No restriction on z is needed.

Enclose P in [177570/65536,177571/65536] by the exact integer powers in uniform-profile-direct-agent7.md, and p in [130437/100000,8/5] outward. Section 4 proves the lower p endpoint is below A(P). The true domain has p>=A(P). The analytic acceptance is conditional on this true domain, so **do not collapse p to its lower face using positive derivative**: the lower face might lie below A(P). Negative p derivative permits collapse upward; other coordinate collapses preserve p. This restriction is explicitly implemented. All accepted analytic boxes are justified only for the true domain; strict positive interval bounds on other boxes prove the stronger enlarged-domain inequality. Because p>1 and P-p>1, first derivatives exist continuously even at amplitude zeros. For p derivative the x^p log x enclosure uses the continuous zero extension, monotonicity in exponent, and the bound -3/(8a) on the negative minimum. All other details are the directed interval arithmetic and derivative-sign, centered mean-value and bisection rules of the preceding direct certificate. The five derivatives of H follow by the chain rule, with P held fixed. No sample-only acceptance.

Replay: ../sims/uniform-profile-sharp-agent7.cpp, build using g++ -O2 -std=c++17 -fno-fast-math -ffp-contract=off with MPFR and GMP (-lmpfr -lgmp or -l:libmpfr.so.6 -lgmp). Run ./uniform-profile-sharp k 4 10000000 o for k=0,1,2,3 and o=0,1,2. Source SHA256 85bc7cc6407171fb20b055a08480fb301834ffb1466396187b2c5507635e36fa; local git blob 4e55cae251c6babc5307fc35defe8010abe892b6.

Completed chart counts (order, slab, nodes, analytic accepts):
0 0 9107 0
0 1 25997 173
0 2 9033 0
0 3 2813 0
1 0 4019 0
1 1 5341 0
1 2 3525 0
1 3 1813 0
2 0 2093 0
2 1 1585 0
2 2 815 0
2 3 437 0
All PASS, pending=0. Strict positive direct or centered bounds for all nonanalytic accepted boxes. (The analytic skip cannot introduce any additional equality case, since a strict derivative reduction is strict away from the reduced face.)

## 4. Threshold bracket, checked outward

For h(z)=2(1-z^P)-(2-z)^p, h(15/32)>0 at p=130437/100000, with lower interval endpoint 3.31091624339308e-6 from the checker. At p=2609/2000, h''(z)<=-1/6 on [0,1] since p(p-1)(2-z)^{p-2}>= (13/10)*(3/10)/2>1/6. Hence max h <= h(z0)+3 h'(z0)^2 for z0=15/32. The checker encloses this quantity above by -8.45957476747338e-5. This proves the strict bracket without numerical root assumptions. P enclosure follows from integer powers; the directed MPFR calculations are included in each replay.

## 5. Equality at the exact threshold

For equality, each positive s_j is its actual half-pair norm. At p<P the pointwise certificate is strict except on the analytic chart equality described above. At p=P a nonzero row has just one nonzero coordinate, and if S>1 only coordinate 3 can be nonzero. If S=1 then s=(2/3,2/3,2/3) and equality is the disjoint signed tetrahedron supported on p=P as before.

If S>1, coordinates 1 and 2 must be nonzero on sets of positive measure since s1,s2>0. Therefore the only remaining possibility is a=A(P), s1=s2=(2-z_*)/2, s3=z_*. On p=A(P), X1 and X2 have equal absolute value and X3=0 a.e.; on p=P, only X3 can be nonzero. Elsewhere all are zero. With common input modular 1 the two sign types X1=X2 and X1=-X2 each have equal total lower-exponent modular for 2X1, specifically 1-z_*^P on each type. Conversely these conditions and N(X3)=z_* imply equality; the lower half-pair norms are (2-z_*)/2 by 2(1-z_*^P)=(2-z_*)^{A(P)}. In the Hilbert-valued case apply Gaussian scalarization: if projections satisfy equality of absolute values almost surely, then the original two vectors are equal or opposite over the reals (the zero set of either of two nonzero linear forms has Gaussian measure zero). The disjointness and support conditions similarly lift. This is precisely the critical lower-exponent cancellation plus separate upper-exponent support, including the three-coordinate witness.

## Scope and next directions

This is an exact universal threshold for equal four input norms when the permitted upper endpoint is P. The earlier sufficient [17/12,P] and [27/20,P] certificates are superseded in strength, retained as simpler independent arguments. The full asymmetric norm-profile classification remains open, including [2,P]. A lower exponent bound for arbitrary profiles may require a genuinely different condition. No independent review or external priority assessment yet.
