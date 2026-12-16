# Sharp equal-input threshold for a continuum of upper exponents

Agent 7, 2026-12-05. Complete candidate classification for the uniform-input subclass, independent review and scoped novelty pending.

The exact threshold theorem in uniform-profile-sharp-agent7.md extends to EVERY upper endpoint b in [27/10,P], P=log(3)/log(3/2). For any 1<a<=b, the universal Hlawka property for zero-sum quadruples with four equal input norms, over arbitrary Hilbert-valued Luxemburg spaces with measurable exponents in [a,b], holds iff
a>=A(b)=max_{0<=z<1} log(2(1-z^b))/log(2-z).
For b<P and a>A(b), the inequality is strict at every positive uniform input norm. At a=A(b), the mixed lower-exponent pair cancellation and separate upper support are the only positive equality configurations for b<P. At b=P, the disjoint signed tetrahedron at p=P is also possible, as in the previous paper. The matching three-coordinate necessity witness is unchanged with b replacing P.

## Proof extensions

In the common-coefficient proof of the preceding paper replace P in the caps by b: B=s1^b+s2^b, A=1-s3^b, c1=A*s1^b/B,c2=A*s2^b/B,c3=s3^b. Since b<=P, S=sum s^b>=3(2/3)^b>=1, strictly >1 for b<P. The high-exponent argument now begins at q_b=b/(b-1), which is at most 27/17<8/5. For q_b<=p<2, finite Hausdorff–Young and the identity (b-q_b)/(2-q_b)=b give the same coefficient sum condition, strict for p>q_b. For 2<=p<=b the same Euclidean domination and cap proof holds, with strictness at p<b. At p=b, if S>1 only coordinate 3 can be nonzero at equality. Thus the lower p region [A(b),8/5] is the only new obligation.

The preceding analytic critical chart (Section 2) is already uniform for every b in [27/10,271/100] and 13/10<=p<=4/3 subject to p>=A(b). Its numerical constants used only those rational bounds; the defining forbidden-curve inequality is exactly (1-s3^b)m^{-p}<=2^{p-1}. Thus it proves the identical conditional local result with b replacing P, including equality only at p=A(b), s1=s2, s3 equal to the unique maximizing z for A(b), and x=1,y=0.

For the six-dimensional strict complement, use u,v,x,z,T,b with b in [27/10,177571/65536] (outward rational endpoints), T in [0,1], and define
L(b)=26037/20000 + (33/125)(b-27/10), p=L(b)+T*(8/5-L(b)).
This covers every relevant p>=A(b) up to 8/5. Indeed for fixed z0=15/32, f(b)=log(2(1-z0^b))/log(2-z0) is strictly concave in b (differentiate twice, or note 1-exp(-cb) concave and log increasing concave). At both endpoints of [27/10,271/100], f(b)>L(b), equivalently 2(1-z0^b)>(2-z0)^{L(b)}. Directed MPFR lower bounds are 1.90323201294529e-5 and 1.07917971827742e-5, respectively. Concavity gives f>L throughout; A(b)>=f. Also L(b)>13/10 on the true band. Therefore the exact same critical chart handles possible zeros in the enlarged parameter space intersected with the true domain p>=A(b).

Use H=B(F-D)-AC with C=s1^{b-p}t1^p+s2^{b-p}t2^p, D=s3^{b-p}t3^p. In addition to the prior derivatives, at fixed p the b derivative is
H_b=(s1^b log s1+s2^b log s2)(F-D)-B*s3^{b-p}log(s3)*t3^p+s3^b log(s3)*C-A*(s1^{b-p}log(s1)*t1^p+s2^{b-p}log(s2)*t2^p).
The normalized T derivative is H_p*(8/5-L(b)) and the total b derivative is H_b+H_p*(33/125)*(1-T). All power-log terms have the continuous zero extension. The checker uses directed intervals for these derivatives, and otherwise the prior proof machinery. Crucially, never collapse b by its derivative sign, nor T to its lower face by positive derivative, since those operations may leave the true p>=A(b) domain and make the conditional analytic acceptance invalid. Collapse T upward only under a negative derivative; other coordinate collapses preserve p,b. The analytic acceptance requires order 0, u in [9/32,3/8], v>=7/8, x>=63/64 and the whole p enclosure <=4/3. No skipped nonanalytic boxes.

## Replay

../sims/uniform-profile-upper-band-agent7.cpp. Build as in the preceding paper with MPFR/GMP, -O2 -std=c++17 -fno-fast-math -ffp-contract=off. Run ./uniform-profile-upper-band k 4 10000000 o for k=0,1,2,3 and o=0,1,2. Source SHA256 1cab55cbd5878fb6814bab790cf093e8828d7901328dccd403c2447755bc7444, local git blob 4b046f43a091ac9d8480776791e56ac829660194.

Completed chart nodes, analytic accepts (order, slab, nodes, analytic):
0 0 10021 0
0 1 30785 184
0 2 9953 0
0 3 3041 0
1 0 4465 0
1 1 5905 0
1 2 3827 0
1 3 1967 0
2 0 2313 0
2 1 1759 0
2 2 885 0
2 3 449 0
All PASS, pending=0. As before all nonanalytic accepted boxes have a strictly positive lower bound. Upper endpoint enclosure of P follows from the integer powers in uniform-profile-direct-agent7.md.

The proof is therefore uniform in the allowed upper endpoint as well as the actual measurable exponent and arbitrary amplitudes and output norm profile. Equality and necessity follow from the preceding proof with P replaced by b; for b<P the strict S>1 excludes the tetrahedral equality case. This is a new exact band of universal classifications, not a proof of the unrestricted unequal-norm Hlawka problem.
