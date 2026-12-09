# Exact third-order total positivity of full-bipartite dual-polar multiplicities

Agent35, 2026-12-07. Independent new companion to A11's exact multiplicities (proof-agent11.md, blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6), the Director's positive rank recurrence (rank-recurrence-director.md, fef7c13a11de5ce26fbd42ef8fc06b693b83b55b), and A85's strict log-concavity (strict-log-concavity-agent85.md, 970d946aa81484f9f15007df52eb365671a9e2df). This solves the previously unclassified PF_3 condition, not the original P7.13 count.

## Theorem

For every integer q,E>=2 and D>=0 let
    P_0=1, P_1=1+(E-1)z+z^2,
    P_D=(1+(E-1)q^(D-1)z+z^2)P_(D-1)
        +(q^(D-1)-1)(1+Eq^(D-2))z^2 P_(D-2).
Write m_i=[z^i]P_D, extended by zero outside 0..2D. Say PF_3 if every square minor of sizes 1,2,3 of the bi-infinite Toeplitz matrix (m_(j-i)) is nonnegative. Then **the exact exceptions to PF_3** are:
* E=2,D=1, every q;
* E=2,D>=2 and q=2 or 3;
* (q,E)=(4,2), D=2,3;
* (q,E,D)=(5,2,2).
In every exception the contiguous minor with center m_1 is strictly negative. In every remaining instance all minors of orders <=3 are nonnegative, not just contiguous minors. In particular for actual non-bipartite classical dual-polar graphs with D>=3, PF_3 fails precisely in the binary symplectic/parabolic parameter pair (2,2), and also in the rank-three even-ambient Hermitian pair (4,2). All real-rooted cases (A82) are PF_infinity by the Aissen-Schoenberg-Whitney theorem, but the exceptional nonreal-root cases (2,4), (3,3), and (4,2) with D>=4 are nevertheless PF_3.

Stronger arithmetic fact: in every affirmative instance of rank D>=1, m_i^2>=2m_(i-1)m_(i+1) for every 0<i<2D, except the two outer indices i=1,2D-1 for (q,E)=(4,2), where m_i^2/m_(i-1)m_(i+1)>=5/3. In the first range the inequalities are strict when D>=2. The weaker two outer curvatures in (4,2) are actually <2.

## 1. Toeplitz comparison lemma

For a finite positive sequence u_0,...,u_N, extended by zero, put rho_i=u_i^2/(u_(i-1)u_(i+1)), 0<i<N. If all rho_i>=c>=1 then for rows r1<r2, columns c1<c2, with R=r2-r1, C=c2-c1 and x=c1-r1, the diagonal-to-antidiagonal product ratio (when the latter is positive) is
    u_x u_(x+C-R)/(u_(x+C)u_(x-R))
      = product_(i=1..R,j=1..C) rho_(x-R+i+j-1) >= c^(RC).
The equality is telescoping. If the denominator is zero the cross-multiplied inequality is automatic. This proves TN_2. For a 3x3 submatrix write its entries in row-major order a,b,c0,d,e,f,g,h,i. Its determinant is aei+bfg+c0dh-bdi-afh-c0eg. TN_2 implies c0dh>=c0eg. When rho>=2, the first two consecutive diagonal pairs give 2bd<=ae, 2fh<=ei, so bdi+afh<=aei and the determinant is nonnegative even with zero entries. Thus strong curvature 2 suffices for PF_3. More generally if rho>=5/3 and the rows or columns are not consecutive, at least one of the two consecutive diagonal pairs has gap product >=2; hence its transposition loss is at most 9/25 of aei, the other at most 3/5, and their sum <=24/25 aei. This covers all nonsolid minors. For solid minors the same strong-curvature argument works at every center whose local rho>=2. If the center is outside the support or at its endpoints, the inequalities 2bd<=ae, 2fh<=ei also hold because their left sides vanish. Only solid minors at genuinely weak-curvature indices require individual attention. No strict-positive-matrix criterion is assumed across the zeros.

## 2. Positive normalization and universal bounds

Set Q=1/q, s=1/E, (Q;Q)_n=product_(j=1..n)(1-Q^j). Following A85, define
    A_h=s^h Q^binom(h,2)/(Q;Q)_h,
    B_t=F_t/(E^t q^binom(t,2)(Q;Q)_t),
    K_D=E^D q^binom(D,2)(Q;Q)_D.
A_0=B_0=1, B_1=(1-s)/(1-Q), and the exact recurrence is
    A_(h+1)/A_h=s Q^h/(1-Q^(h+1)),
    (1-Q^(t+1))B_(t+1)=(1-s)B_t+sB_(t-1)  (t>=1).
Here F_0=1,F_1=E-1, F_(t+1)=(E-1)q^t F_t+E q^(t-1)(q^t-1)F_(t-1).
By the Gaussian multinomial factorial identity, using the A11 coefficient formula,
    m_(D+k)=K_D A_k B_t S_(k,t), t=D-k,
    S_(k,t)=sum_(h=0..floor(t/2)) A_h A_(h+k) B_(t-2h)/(A_k B_t).
This is an arithmetic identity for the polynomial recurrence by the Director's q-series derivation, independent of graph geometry. For k>=1,1<=t, the curvature is exactly
    rho_(D+k)=L_k/R_t * S_(k,t)^2/(S_(k-1,t+1)S_(k+1,t-1)),
    L_k=q(1-Q^(k+1))/(1-Q^k), R_t=B_(t-1)B_(t+1)/B_t^2.
In particular L_1=q+1 and L_k>q. Let r_j=B_j/B_(j-1), so R_t=r_(t+1)/r_t. Always B_(j+1)>=(1-s)B_j and B_(j+2)>=[(1-s)^2+s]B_j>=(3/4)B_j. When s<=Q, induction gives 1<=r_j<=1/(1-Q^j): the numerator for the next ratio is 1-s+s/r_j between 1-sQ^j and 1, and 1-sQ^j>=1-Q^(j+1). The base is B_1. Choose c=1 when s<=Q and c=4/3 otherwise (either larger valid c is also allowed). Then with
    b_k=c s^2 Q^k/((1-Q)(1-Q^(k+1))),
    S_(k,t)<= 1+b_k/(1-b_k Q^2)                 (1)
whenever b_kQ^2<1. Indeed B_(t-2h)/B_t<=c^h and A_h A_(h+k)/A_k<= [s^2Q^k/((1-Q)(1-Q^(k+1)))]^h Q^(h(h-1)); sum the bound using h(h-1)>=2(h-1) for h>=1. These bounds decrease with k. For t>=2 the h=1 term also yields the lower bound
    S_(k,t)>=1+(b_k/c) B_(t-2)/B_t.              (2)

## 3. Interior curvature for q=2,E>=3

Here Q=1/2, s<=1/3 and c=1. We first prove R_t<=1 for every t>=1, i.e. B is log-concave. The ratio recurrence and 1<=r_j<=1/(1-2^-j) give
    r_n >= (1-2sT)/(1-T), T=2^-n
also at n=1 by equality. The inequality r_(n+1)<=r_n is equivalent to
    (1-T/2)r_n^2-(1-s)r_n-s>=0.
The left side increases for r_n>=1 since 2(1-T/2)-(1-s)>0. At the displayed lower bound, clearing (1-T)^2 gives
    -T/2 [4s^2T^2-12s^2T+4s^2+2sT+2s-1].
If E>=4, then s<=1/4, T<=1/2; the bracket is nonpositive since its first two terms sum to <=0 and 4s^2+2sT+2s<=1. If E=3, exact recurrence gives r1=4/3, r2=11/9, r3=248/231 (hence r1>r2>r3). For n>=3, apply the recurrence first to the crude lower r_(n-2) and then to the resulting upper r_(n-1). This yields
    r_n >= (48T^2-98T+27)/(3(T-1)(28T-9)).
All denominators are positive for 0<T<=1/8; this lower bound is >=1 (subtract 1 and simplify to T(13-36T) / [3(T-1)(28T-9)]). Substitution into the same quadratic, after clearing denominators, gives
    -T (2304T^4-3936T^3+500T^2+810T-207)
      / [18(T-1)^2(28T-9)^2] >0.
The bracket is negative even after dropping its negative cubic term and setting T=1/8 in the remaining positive terms (sum 109.625<207). Thus R_t<=1 in both regimes.

For k>=1,t>=2 put x=2^-k<=1/2. Since b_0<=4/9, (1) gives S_(j,u)<=1+(9/8)b_j. In particular
    S_(k-1,t+1)<=1+x/[2(1-x)]=L_k/2.
Also b_(k+1)<=b_k/2 so S_(k+1,t-1)<=1+(9/16)b_k. The ratio bound gives B_(t-2)/B_t>=(1-2^(-(t-1)))(1-2^-t)>=3/8, so (2) gives S_(k,t)^2>=1+(3/4)b_k>1+(9/16)b_k. Inserting in the exact curvature identity proves rho>2.

At the center k=0, D>=2, put X=(1-Q)/s>=3/2. Then
    m_D/m_(D-1)=X r_D S_(0,D)/S_(1,D-1)
      >= (X+(3/8)/X)/(15/13) >=91/60>sqrt(2),
using b1<=4/27, (1),(2), r_D>=1 and the increase of X+(3/8)/X on X>=3/2. The edge t=1 is proved in section 5.

## 4. Interior curvature for q>=3

When q=3,E>=3, c=1, Q=1/3, s<=1/3. For t>=2, R_t<=27/26. The bounds (1) at k=0,1,2,3 respectively are 44/35,152/143,476/467,1448/1439, evaluated at maximal s. For k=1, use L_1=4; for k>=2, L_k>3 and the decreasing bounds at k-1,k+1. The resulting lower curvature constants are 30355/10098 and 2675101/990432, both >2. The central ratio is >=2/(152/143)=143/76>sqrt(2) since r_D>=1 and X>=2.

When q>=4, take c=4/3 irrespective of s. Induction on r_j gives 1/2<=r_j<=8/5, since r1=(1-s)/(1-Q) lies in [1/2,4/3] and r_(j+1)<=(1+s)/(1-Q^2)<=8/5 while its numerator is >=1-s>=1/2. For j>=2 improve to r_j>=1-s+5s/8>=13/16. Hence for t>=2,
    R_t <= (1+3/26)/[(63/64)(13/16)] =14848/10647.
For k=0,1,2,3 the respective upper bounds (1) at Q=1/4,s=1/2 are 21/13,75/67,291/283,1155/1147; all decrease with k. The curvature lower constants are
    k=1: 5 / [(14848/10647)(21/13)(291/283)] =3108755/1440256 >2,
    k>=2: 4 / [(14848/10647)(75/67)(1155/1147)] =12987481/5104000 >2.
For the center, D>=3,
    B_D/B_(D-2)=((1-s)r_(D-1)+s)/(1-Q^D)
      <= [(1-s^2)/(1-Q^2)+s]/(1-Q^2)
      <= (16/15)*(16/15+15/64) <7/5.
The last bound completes a square in s; r_(D-1)<=(1+s)/(1-Q^2) because D-1>=2. With X=(1-Q)/s>=3/2, use the lower (2) at k=0 and the upper (1) at k=1 to obtain
    m_D/m_(D-1)>=(13/16)/(75/67) * (X+(5/7)/X)
      >=72293/50400>sqrt(2).
For D=2 the center follows directly: writing a=E-1>=1, the central ratio is ((a^2+a+2)q-a)/(a(q+1))>=(4q-1)/(q+1)>=7/3, because (a-1)(a-2)>=0 for integral a>=1. This covers all q>=4, all E>=2. The omitted q=3,E=2 is always negative at the outer minor below.

## 5. Exact edge curvature and determinant

For D>=2 let v=[D-1]_q=1+q+...+q^(D-2), g=[D]_q=1+qv and a=E-1. Set f2=a^2 q+E(q-1), f3=a(q^2 f2+Eq(q^2-1)). The first coefficients of the Gaussian sum are
    m0=1, m1=ag,
    m2=g(1+f2 v/(q+1)),
    m3=agv+f3 gv(v-1)/[q(q+1)(q^2+q+1)].
The last formula includes D=2 because v=1. The difference for rho_1>=2 after cancelling the positive factor g/(q+1) is
    a^2(1+qv)(q+1)-2(q+1+f2v)
      =(a^2-2)(q+1)+(q-1)(q a^2-2E)v.
For E>=3 this is strictly positive, since a^2>=4, 2a^2>=2E+2. At E=2 it is -(q+1)+(q-1)(q-4)v, strictly positive for q>=6,v>=1 and for q=5,v>=6 (D>=3). For q=4,E=2, rho_1=5(1+4v)/(5+10v)>=5/3, strictly below 2. Palindromy covers the opposite edge.

The solid minor centered at m1 is M=m1^3-2m1m2+m3. Write K=(q+1)(q^2+q+1). The exact sign numerator K M/(ag) equals
    H=K(a^2g^2-2g+v)-2f2gv(q^2+q+1)
        +(q f2+E(q^2-1))v(v-1).
The four relevant exceptional polynomials are
    H(2,2,v)=-7(v+3)(2v+1),
    H(3,2,v)=-41v^2-167v-52,
    H(4,2,v)=35(2v^2-11v-3),
    H(5,2,v)=733v^2-733v-186.
The first two are negative for every v>=1. The third is negative at v=1,5 (D=2,3) and positive for v>=21 (D>=4), e.g. expand at v=21. The fourth is negative at v=1 (D=2); all D>=3 already have strong curvature. For q=4,E=2,D>=4 the interior and central estimates give rho>2 at every index except the outer pair, rho>=5/3 everywhere, and both weak solid determinants positive by palindromy. Section 1 therefore proves PF_3 for all such ranks, including nonsolid minors. Rank one has m=[1,E-1,1], which is PF_3 for E>=3 by curvature >=4, and has negative solid minor -1 for E=2. Rank zero is an identity Toeplitz matrix. This completes the exact classification.

## 6. Verification and remaining research

The exact integer/rational core in sims/DualPolarPF3Agent35.lean, Lean 4.36.0-rc2, proves the arbitrary 3x3 determinant comparison, four exceptional polynomial identities, all edge sign and curvature inequalities, seven exact interior constants, and the two q=2 B-ratio polynomial inequalities. Nineteen axiom reports PASS (only propext, Classical.choice, Quot.sound or axiom-free). The finite-product telescoping, normalization and analytic ratio bounds are written proofs, not claimed end-to-end Lean. The independent integer recurrence diagnostic sims/pf3_agent35.py passes 5,850 parameter/rank cases, 173,676 curvature checks, 208,320 solid minors, and 115,480 sampled arbitrary minors; this is corroboration, not a premise. The q=2 B proof treats the integer cases E=3 or E>=4 separately, not every real E>=3 by interpolation.

The determinant method is elementary; for general context see Katkova-Vishnyakova's sufficient strong-curvature total-positivity criterion and Aissen-Schoenberg-Whitney's finite PF-infinity theorem (A. Khare, lecture notes, https://math.iisc.ac.in/~khare/teaching/Math341-notes.pdf, section 30). Our order-three criterion is proved directly above, and the finite parameter/rank classification is new author-level companion pending independent review and scoped priority. A bounded current search for dual-polar multiplicity and PF_3 found no specific prior result. The original source asks multiplicities, not total positivity. No additional original count. Next question: exact maximal PF order (especially the persistent (2,4), (3,3), (4,2) regimes), or an all-rank exact PF_4 classification.
