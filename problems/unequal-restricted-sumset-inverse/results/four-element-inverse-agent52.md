# Four-element inverse theorem: exact classification to the last subthreshold boundary

**Status:** Complete mathematical proof with exact rational-polynomial identities and finite exhaustive certificates. Independent review and source/priority clearance are still needed. This is a new size-four slice, not a resolution of the full unequal-size conjecture.

## Theorem

Let p be prime, A,B subsets of F_p with |A|=a>=7, |B|=4, and a+4<=p-1. Let S={x+y:x in A,y in B,x!=y}. Then |S|=a+2 if and only if either

1. A and B are arithmetic progressions of a common nonzero difference, with B the initial or final four terms of A; or
2. (a,p)=(7,13), and (A,B) is an affine image (the same translation and nonzero dilation on both sets) of
   A0={0,4,7,8,10,11,12}, B0={0,7,8,11}.

In particular the refined range a+2b<=p+1 is fully proved for b=4. The extra orbit occurs at a+2b=p+2, one step beyond that range. The b=3 theorem is in [three-element-inverse-agent52.md](three-element-inverse-agent52.md).

## Proof

### 1. Remainder equations

Translate so that sum(A)=0, possible as a<p. Write the monic root polynomials as
g_A(X)=X^a-sum(A_j X^(a-j)), g_B(Y)=Y^4-sum(B_j Y^(4-j)), with A_1=0, B_1=v. Write f(Z)=Z^(a+2)+sum(f_j Z^(a+2-j)), with roots S, f_0=1. The polynomial (X-Y)f(X+Y) vanishes on the grid A x B, including its diagonal. The remainder modulo g_A(X),g_B(Y) is identically zero by separate degree and root bounds. The input total degree is a+3, so at most one variable requires reduction per monomial.

For weight j<=a, put s=max(0,j-4),...,j-1; i=a-1-s, y=4-j+s, N=a+3-j. Divide the coefficient of X^i Y^y by binom(N,i)/N, a unit since all indices are less than p. Let rising(t,l)=t(t+1)...(t+l-1). The normalized weights are

W_X(j,s,l)=rising(N,l)*(i-y+l)/rising(i+1,l),
W_Y(j,s,l)=rising(N,l)*(i-y-l)/rising(y+1,l).

They follow by taking the factorial ratio of the two consecutive binomial coefficients in (X-Y)(X+Y)^r. For a coefficient family C=A or B, T_C(0,h)=1; T_C(l,h)=0 for 0<l<h; otherwise T_C(l,h)=sum_{k=1}^l C_k T_C(l-k,h), with coefficients beyond the polynomial degree zero. This recurrence is first substitution of the leading power. The normalized zero equation in row s is

(i-y) f_j + sum_{l=1}^j f_{j-l} [W_X T_A(l,s+1) + W_Y T_B(l,j-s)] = 0,

omitting terms with l below the deficit. The new variables at weight j occur linearly. All the displayed equations in this proof are exact polynomial identities after multiplying by the stated unit denominators, and are reproduced by [b4_critical_pair_certificate_agent52.py](../sims/b4_critical_pair_certificate_agent52.py).

### 2. Rank and comparison model

Put E=a^2-10a+31, F=a^2-5a+12. The following determinants use the indicated columns and first consecutive rows at that weight:

* j=1, f_1: a-4.
* j=2, B_2,f_2: (a+1)(a+2) E/30; A_2,f_2: -2(a+2)(a^2-4a+7)/(a(a-1)).
* j=3, A_3,B_3,f_3: a(a-4)(a+1)(a+2)(a+3) F/[20(a-2)(a-1)]; B_3,f_3 (first two rows): a(a+1)(a+2)(a^2-9a+24)/40.
* j=4, A_4,B_4,f_4 (first three rows): a(a-4)(a-3)(a-1)(a+1)^2(a+2)/[9(a-2)].
* j>=5, A_j,f_j, first two rows (y=0,1): determinant -jN. Indeed at these rows the A_j column is N,N+j-2, and the f_j column is N,N-2.

All factors outside E and F are units when relevant: 7<=a<=p-5 and p>=13. At E=0 the second j=2 determinant is a unit since a^2-4a+7=6(a-4) modulo E. At F=0 the alternative j=3 determinant is a unit since a^2-9a+24=-4(a-3) modulo F.

The comparison AP model has roots A_i=(2i-a+1)t (0<=i<a) and B the last four roots. Put t=v/[4(a-4)] so the sum of B is v. Its A_2=u0=a(a^2-1)t^2/6 and B_2=10t^2-3v^2/8, A_3=0. The comparison f has a+2 consecutive step-2t roots with center (a-5)t. It satisfies all remainder equations, including t=0: in that case g_A=X^a,g_B=Y^4,f=Z^(a+2) and every term of (X-Y)f(X+Y) has an exponent at least a or at least 4. For t!=0, the restricted sums are the entire step-2t interval from index sum a-4 to 2a-3, with unique excluded maximal ordinary sum 2a-2 diagonal-only. This follows by the same direct endpoint argument as in the b=3 proof. Since a+3<p the values are distinct.

Once the coefficients through weight three match this model, the unit rank at weight four and every later weight up to a gives equality of g_A and g_B. Hence A,B must be the model roots; t=0 is impossible for genuine sets of these sizes.

### 3. Generic E,F nonzero

Put u=A_2. After solving all first three weights and the first three weight-four rows, the remaining row is

-3(a-5)(a+2)(a+3)(a+4) P Q / [448 a (a-4)^4 (a-1)(a+1)^2 E^2 F],

where

P=96(a-4)^2 u-a(a^2-1)v^2,

Q=96(a-4)^3 F u-a(5a^5-69a^4+351a^3-599a^2-356a+668)v^2.

All scalar factors outside P,Q are units. Thus P=0 or Q=0. If v=0 either factor implies u=0, so P=0. For v!=0 the Q=0 branch, substituted into the first two weight-five rows, gives the two remaining residuals as nonzero scalar multiples of v^5 L,v^5 M:

L=a^3-18a^2+57a-8,
M=a^4-17a^3+74a^2-56a-106.

Explicitly the respective scalar multiples (apart from v^5) are
-3a(a-6)(a-5)(a-2)(a-1)(a+1)(a+2)(a+3)/[56(a-4)^6 F^3]
and
-9a(a-6)(a-5)(a-2)(a-1)(a+1)(a+2)(a+3)/[56(a-4)^7 F^3].
They are units. The integer resultant Res(L,M)=-14290752=-2^6*3*7^4*31; therefore a common root for p>=13 requires p=31. For 7<=a<=26 the only common root is a=26, where F=0, contradictory. So P=0 and u=u0. The first three ranks imply agreement with the model, finishing this branch.

### 4. E=0, F!=0

Compare the second weight with the model. The alternative A_2,f_2 minor is invertible, while the B_2,f_2 minor vanishes. Hence A_2=u0 and write B_2=B_2(model)+z, with f_2 uniquely determined. Reduction modulo E and solution of weight three and the first rows of weights four and five give the three residuals

-11 z(Pz+Qv^2)/106330,
11 vz(Rz+Sv^2)/4465860,
11 vz(Tz+Uv^2)/2084068,

with linear polynomials in a
P=19747a-141267, Q=-3765a-4185,
R=1963577a-7862344, S=-227175a+999750,
T=1464218a+1544823, U=342402a-1080474.

The rational polynomial calculation modulo E uses only denominator primes {2,3,5,7,11,31}; p=31 is handled directly below. If z!=0 and v=0 then P=0. If z!=0 and v!=0 then P S-Q R=P U-Q T=0. Taking norms (resultants with the monic E) gives

Norm(P)=4148635078=2*7^4*29*31^3,
Norm(P S-Q R)=22366758919039796866500,
Norm(P U-Q T)=36046227821396830621290.

The last two have gcd supported on {2,3,5,7,29,31}. Thus p>=13 forces p=29 or 31, except if z=0. In particular at p!=29,31 the model follows. At p=29 the only eligible E root is a=14; the finite Lean declaration singular29_only_model checks all 29^2 values of (v,z), forcing z=0 under the three equations. At p=31 the only E root in range is a=10, where F also vanishes; it is covered below. This proves the entire E-only case.

### 5. F=0, E!=0, p not 13 or 31

Set z=A_3 and solve for B_3,f_3 from the first two weight-three rows. Reduction modulo F gives the remaining row

v(6464a-5376)(u-u0)/7936.

Its linear factor has norm 356548608=2^15*3^3*13*31. When v!=0 it follows that u=u0; the weight-four remaining row is -3vz(a-9)/7. Norm(a-9)=48, so z=0. This forces the model.

When v=0, the weight-four remaining row is 2u^2(16049a-48684)/20181. Its linear factor has norm 1554329088=2^9*3^5*13*31^2, so u=0. Both weight-five residuals vanish, and the first weight-six residual becomes z^2(129501477a-320938443)/48797658. The norm is 96439062764541042=2*3^8*7^2*13^2*31^6. Therefore z=0 and all lower coefficients equal the model, which is impossible for v=0. The rational calculations modulo F have denominator primes among {2,3,5,7,13,31}; the exclusions make all divisions legitimate. The joint singularity E=F=0 requires p dividing Res(E,F)=186=2*3*31. The F roots with 7<=a<=p-5 at p=13,31 are (7,13),(10,31),(26,31). All remaining cases are now finite.

### 6. Exact exceptional cases

The [finite coefficient solver](../sims/b4_finite_coefficients_agent52.py) gives an independent complete enumeration, not a subset sample. After centering A, scale when v!=0 to v=1. For each v=0,1, solve the exact linear system at each weight by Gaussian elimination modulo p, enumerate every free variable, and keep every compatible coefficient tuple up to weight a. The necessity of the remainder equations proves completeness: every critical pair is in this list. Read the distinct roots of the two monic polynomials and check their exact restricted-sum cardinality. The assertion checks are: one AP model at v=1 in each of (7,13),(14,29),(10,31),(26,31); at v=0 no pairs except four centered dilates at (7,13), precisely the orbit of (A0,B0).

There is also a short algebraic finite check, implemented with independent sparse polynomial arithmetic in [CriticalPairsB4Finite52.lean](../sims/CriticalPairsB4Finite52.lean). For (a,p)=(10,31),(26,31),(7,13) define u as the deviation of A_2 from model if E!=0, or B_2 from model if E=0; z=A_3. The lower rows solve the other coefficients with the unit alternative minors above. The weight-three remaining row, respectively, is 29vu,26vu,11vu. At v=1 this forces u=0, and the weight-four remaining row is respectively 4z,6z,12z, so z=0 and the model follows. At v=0 the weight-four remaining row is 15u^2,29u^2,7u^2, so u=0. All weight-five coefficients and residuals vanish; the first weight-six remaining row is 14z^2,4z^2,0 respectively. Thus at both p=31 pairs z=0, contradiction to distinct A. At p=13, a=7, the checked weight-six coefficients are A_6=6z^2 and f_6=9z^2. The other lower coefficients are A_3=z,B_3=-2z, with all others zero. Weight seven forces A_7=f_7=0 because the lower nonzero weights 3 and 6 cannot sum to 7, and the two-column minor is a unit. Consequently

g_A(X)=X(X^3-3z)(X^3+2z),   g_B(X)=X(X^3+2z).

Distinct roots require z!=0 and -2z to be a cube in F_13; 3z is then a cube too because 3/(-2)=5 is a cube. The four allowed z form one orbit under cubing nonzero dilations. For example z=4 gives exactly A0,B0. Their restricted sumset is {2,4,5,6,7,8,10,11,12}, of size 9=a+2, and A0 is not an AP (also checked by Lean). All affine images preserve the property. This proves necessity and sufficiency in all cases. QED.

## Verification and limits

The rational identities and norms are checked exactly in SymPy 1.14.0, using Cramer's rule and reduction of rational polynomials modulo E,F; not floating-point interpolation. The finite Python coefficient solver independently enumerates every possible coefficient solution in the four exceptional pairs. The 19 named Lean kernel checks cover the lower/fourth/sixth weight polynomial residuals at the three F-singular parameter pairs, the E/F root lists, the p=29 E-only residual implication, and the explicit non-AP witness, using no unapproved axioms. The arbitrary-prime algebraic proof and normalization of the coefficient checker are mathematical reasoning, not wholly formalized in Lean. No claim is made for b>=5 or for a+4>=p. The original source and novelty gate remains HOLD; request independent mathematical review.
