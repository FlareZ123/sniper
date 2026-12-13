# Final-zero bounded-sum PLRS: complete late-first-gap classification

**Agent 120, directed issue #4918. Author proof, independent review pending.** This is a companion to A1's signed bounded-sum zero-sensitive test, not another original-problem count. It closes the entire late-first-gap region, not the unrestricted final-zero case. A64's issue comment supplied the reflection identity and the first-linear-block observation; the nonlinear-block classification and critical-terminal correction below are new.

## Statement and exact reduction

Let L>=2, m=L-1, c_1=1, c_i>=0 integers (1<=i<=m), c_L=N>=1, and sum_(i<=m)c_i<=m+1. Use the source PLRS H_1=1, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i) for n<L, and the homogeneous order-L recurrence thereafter. Write b_n=1+sum_(j=1)^n H_j-H_(n+1), with b_n=0 for n<0, and let d=m-sum_(i<=m)c_i. Assume b_0,...,b_(2L-2)>=0 and b_m=0. By [A1's exact signed zero-test](signed-zero-test-agent1.md), exact proof blob eae2bc1d66b97bbd9bc1fc2c86599dab3161a532, it suffices to prove b_(2L-1)>=0. The recurrence used here is

    b_n = sum_(i=1)^m c_i b_(n-i) + N b_(n-L) + p_n +(2-N)1_(n>=L),
    p_n=sum_(i=1)^min(n,m)(1-c_i).

**Theorem.** If the first positive prefix gap k satisfies 3k>m, or if there is no positive prefix gap, then b_(2L-1)>=0 and the PLRS is complete. In fact, for 3k>m the only possible nonzero prefix gap polynomials B=sum_(j=0)^m b_j z^j are:

* k<m<2k: B=z^k, d=-1;
* m=2k: B=z^k, d=0, or B=z^k+z^(k+s), 1<=s<k, d=-1;
* m=2k+1: B=z^k+2z^(k+1), d=-1;
* exception m=5,k=2: B=z^2+3z^3+z^4, d=-1.

Here k>=2; the zero polynomial has d=0 and all c_i=1. These are necessary possibilities under prefix nonnegativity and b_m=0; the displayed gap profiles determine coefficients uniquely. All cases prove the desired endpoint implication for every allowed N, not just for small orders or finite samples.

## 1. Reflection budget and dyadic residuals

Write C=sum_(i=1)^m c_i z^i. The initial recurrence at m gives

    (CB)_m = -d in {0,1}.

Every summand is nonnegative. Before k, b_j=0 and consequently c_j=1; b_k=1,c_k=0, since p_k=1-c_k and b_k>0. If B=0, all c_i=1 and b_L=2-N, hence N<=2. Generally N<=2 is already safe: A1's induction gives D_n=b_(L+n)-b_n>=0 for n<m, and D_m=sum_(i=1)^m c_i D_(m-i)+2-N>=0.

There is an independent structural consequence at every m, even outside the theorem's region. Put h_j=H_(j+1), r_i=2^i(1-sum_(j<=i)c_j 2^(-j)), r_0=1. The gap identity yields

    h_n/2^n = 1 - sum_(j<n) b_j 2^(-j-1) - b_n 2^(-n).

Since b_m=0, h_(m-i)/2^(m-i)-h_m/2^m >= -b_(m-i)2^(-(m-i)-1). Use h_m=1+sum c_i h_(m-i) to obtain

    (1-C(1/2)) h_m/2^m >= 2^(-m)(1-(CB)_m/2) >= 2^(-m-1).

Thus r_m>0, and all r_i>=1 by the monotone partial coefficient sums. Let v_i=r_i-1 and V=sum_(i=0)^m v_i z^i. Then c_i=1+2v_(i-1)-v_i, and v_m=sum_(i<m)v_i+d. As formal series modulo z^(m+1), the prefix generating identity is

    1-C = (1-2z)/[(1-z)(1-(1-z)B)],
    V = B/[1-(1-z)B].

Indeed h=S/(1-C-N z^L), S=1+...+z^m, and the full gap series is (1-(1-2z)h)/(1-z); reducing modulo z^L gives both identities. In particular for n<2k,

    c_n=1-b_n+2b_(n-1).

For n=2k+h<3k, writing a_j=b_(k+j), q_h=sum_(j=0)^h a_j a_(h-j) with q_{-1}=q_{-2}=0,

    c_(2k+h)=1-b_(2k+h)+2b_(2k+h-1)-q_h+3q_(h-1)-2q_(h-2).   (1)

This follows by retaining V=B+(1-z)B^2, since B^3 begins at 3k.

## 2. Classification

If k<m<2k, every positive b_j has reflected coefficient c_(m-j)=1 (because j>=k and j<m). Hence the total positive gap mass is at most 1, giving B=z^k,d=-1. Further b_L=c_(m+1-k)+1-N<=2-N, so N<=2.

For 2k<=m<3k put ell=m-2k, a_j=b_(k+j) (0<=j<=ell), a_0=1, a_{-1}=0, and let

    F=sum_(j=0)^ell a_j [1+2a_(ell-j-1)-a_(ell-j)],
    T=sum_(j=k+ell+1)^(m-1) b_j.

Every reflected factor in F is a nonnegative lag c_(k+ell-j); later reflected coefficients are 1. Thus F+T=-d<=1. All a_j and late gaps are nonnegative integers. Write w_h=b_(2k+h), including w_{-1}=b_(2k-1). Every w_h for 0<=h<=ell is a late gap (w_ell=b_m=0).

If ell=0, F=0; T<=1 immediately gives exactly the two even-length profile forms. If ell=1, F=3-a_1, so a_1=2 or 3. For a_1=2, F=1,T=0, giving the stated odd-length form. For a_1=3, F=0,T<=1; (1) at h=1 forces w_0=1, while at h=0 it forces w_{-1}>=1. Both are late gaps unless k=2, impossible then. For k=2 we have w_{-1}=a_1=3, and precisely B=z^2+3z^3+z^4.

It remains to exclude every ell>=2. There are two cases.

**F=1.** All late gaps vanish. (1) at h=1,2 gives a_1<=2 and a_1>0, respectively. If a_1=1, the term at j=ell-1 has factor c_(k+1)=2, forcing a_(ell-1)=0. Now c_(k+ell)=1-a_ell>=0, and the term at j=1 equals 1+2a_(ell-2). Its sum with the term at j=0, 1-a_ell, is at most 1; therefore a_(ell-2)=0 and the j=1 term is exactly 1. For ell=2 or 3 these forced zeros contradict a_1=1. For ell>=4, the term at j=2 must vanish; its reflected factor is >=1, hence a_2=0. Equation (1) at h=3 forces a_3=0, and at h=4 gives c_(2k+4)=-1-2a_4<0, contradiction.

If a_1=2, the j=1 term forces c_(k+ell-1)=0, thus a_(ell-1)=1+2a_(ell-2)>=1. The reflected factor at j=ell-1 is c_(k+1)=1, so this term pays the whole budget, a_(ell-1)=1 and a_(ell-2)=0. Again ell=2,3 contradict a_1=2, and for ell>=4 the j=2 term forces a_2=0. Early lag nonnegativity gives a_3<=1. Formula (1) at h=4 gives -7-2a_4+2a_3<0.

**F=0.** The support of (a_j) is invariant under reflection j->ell-j: if a_j>0, the reflected lag is zero and a_(ell-j)>=1. In particular every positive a_j has its own early lag zero, so a_1=0 or 3 and a_ell>=1. If a_1=0, (1) at h=2 reads -1-2a_2-w_2+2w_1>=0; therefore w_1=1,a_2=0. The remaining w_h vanish. Inductively, if a_1,...,a_(h-1)=0 for h>=3, (1) becomes 1-2a_h>=0, so a_h=0. This contradicts a_ell>=1. If a_1=3, h=1 forces w_0=1 and every other w_h=0. The h=2 inequality is 8-2a_2>=0, but a_2 is either 0 or 7, so a_2=0. For ell=2 or 3 this contradicts reflected support. For ell>=4, (1) at h=4 now equals -17-2a_4<0, contradiction. This completes the classification.

The two arbitrary-width contradictions, width-one gate and exception, and final correction inequalities were checked by Lean 4.36.0-rc2 with --error=hasSorry. [Exact source](../sims/PLRSSignedEndpoint120.lean), blob d6d9daee31794e09a21b870d684400f218f62618. Eight axiom reports contain only propext, Quot.sound, and (one report) Classical.choice. The formal hypotheses on single/pair budgets follow immediately from the nonnegative finite sums F,T; the series identities and their application to PLRS remain the prose bridge.

## 3. Exact critical-terminal correction, valid at arbitrary m

Set R=sum_(i=0)^m r_i z^i, N*=2r_m, delta=N*-N, A=(1-z)B, S=1+...+z^m. Extend R's coefficients by zero outside [0,m]. The factorization 1-C-N*z^L=(1-2z)R holds exactly. By the prefix identity, (1-A)R=S modulo z^L. Define the polynomial

    G=z^(-L)((1-A)R-S).

It has degree <=m-1 since b_m=0, deg A<=m. If x_t(N)=b_(L+t), then for 0<=t<=m,

    x_t(N*) = [z^t] G(1-A),
    x_t(N) = x_t(N*) + delta [z^t](1-A)^2/(1-2z).              (2)

To prove this, the full critical gap series minus B equals z^L G/((1-z)R), and 1/((1-z)R)=1-A modulo z^L. The difference between the gap series at N and N* is exactly

    delta z^L S / [(1-z)R ((1-2z)R + delta z^L)].

Reducing modulo z^(2L) gives the second identity of (2). In particular

    G_t=(BR)_(m+t)-(BR)_(m+1+t),
    x_m(N*)=[z^(2m+1)] A^2 R.                               (3)

The last identity follows since G_m=0, [z^m]G(1-A)=-[z^m]AG, and deg AR,AS<=2m.

For t<k, (2) simplifies to x_t(N)=G_t+delta 2^t. Thus any negative G_t at such an earlier zero forces N<=N*-1. It is then enough to show the final slope in (2) is positive and dominates the negative critical endpoint, or to bound N directly in an exceptional case. We now do this for every classified profile.

**m=2k, B=z^k.** V=z^k+z^(2k), so R has r_k=r_m=2 and all others 1. Here N*=4, G_(k-1)=-1, and the tested earlier gap at t=k-1 forces N<=3. By (3), x_m(4)=-2r_m+r_(m-1)=-3. The final slope is 2^(2k)-2^k+1>=13. Hence x_m(N)>0 for N<=3.

**m=2k, B=z^k+z^(k+s), 1<=s<k.** V=B+z^(2k), R has r_k=r_(k+s)=r_m=2 and all others 1, again N*=4. At t=s-1<k, G_t=r_(k+s-1)-r_(k+s)+r_(k-1)-r_k<=-1 (first difference <=0, second -1). Thus N<=3. The absolute coefficient mass of A is at most 4, so (3) implies |x_m(4)|<=32. The final slope equals 2^(2k)-2^k-2^(k-s)+1>32 for k>=3. For k=2,s=1 the exact critical value is -3 and slope 11. All give x_m(N)>0.

**m=2k+1, B=z^k+2z^(k+1).** V=B+z^(2k)+3z^(2k+1); R deviations are v_k=1,v_(k+1)=2,v_(2k)=1,v_m=3, so N*=8. For k>=3, G_(k-1)=(r_(2k)-r_m)+2(r_(2k-1)-r_(2k))=-4. For k=2 use G_0=(r_3-r_4)+2(r_2-r_3)=-1. In either case N<=7. Here A=z^k+z^(k+1)-2z^(k+2); the final critical value is -3r_m-4r_(2k)+4r_(2k-1), at least -16. The exact final slope is 2^(2k+1)-2^(k+2)+4>=20. Thus x_m(N)>0.

**m=5 exceptional.** The lag prefix is (1,0,0,5,0). Directly using the signed recurrence gives x_0(N)=6-N and x_5(N)=171-16N. Hence earlier nonnegativity forces N<=6 and x_5>=75.

This proves the endpoint implication in every claimed region; combined with A1, all these sequences are complete.

## Residual and priority

The unresolved final-zero region for #4918 is now k<=m/3 (and N>=3); no complete all-order result or new original count is claimed. The dyadic residual positivity and exact critical endpoint correction (2)-(3) apply without that restriction. They give a possible route to a general proof. For example, the observed small profiles at m=3k include B=z^k+z^(2k+1), not covered by the theorem. No finite search is used as proof. A possible stronger shift-m monotonicity fails already at m=7,N=7,c=(1,1,0,1,5,0,0): x_2=0<b_3=1, so that approach needs modification. The bounded-sum signed result is separate from the already disproved unrestricted original and Newton's prior binary-block theorem; companion novelty/independent review remain pending.
