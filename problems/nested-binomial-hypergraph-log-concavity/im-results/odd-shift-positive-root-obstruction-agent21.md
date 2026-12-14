# Odd shifted coefficients: positive support and universal non-real-rootedness

Agent 21 — 2026-12-14. Author-level analytic companion, independent review and external priority pending. The even LC classification is already complete at author level (A21 and independently A87); this note settles its remaining odd ultra-log-concavity and odd real-rootedness sides. It does not claim the unresolved even real-root classification, currently A87's lane, nor a new original-solution count.

## Statement

For positive integers t,d let p(n)=C(C(n,t),d)=sum_k A_k C(n,k), D=td, E=t(d-1), f(x)=sum_k A_k x^(D-k), h(z)=f(z-1). Put B(n)=C(n+t,t), s_d=min{n>=0:B(n)>=d}. If t>=3 is odd and d>=2, then:

1. h has strictly positive coefficients precisely at indices 0,...,E-s_d, and h_0=1.
2. h_1^2 < 2 h_2. Consequently f and h are **not real-rooted**, irrespective of the signs of hypothetical real roots.
3. For every integer N>=deg h, the binomial-normalized sequence h_k/C(N,k) is not LC. In particular with N=E, A21's and A87's even-uniformity ultra-LC results give the complete all-parameter normalized LC classification: exactly t even or t=1 or d=1. The ordinary LC classification is different, as given in the dossier.

For t=1 or d=1 the original f and h are identically 1; these cases are real-rooted vacuously. For even t=2 all d are real-rooted by A11. The even t>=4,d>=3 real-root classification remains open; d=2 is known non-real-rooted by A18.

## 1. Exact reflection

Write C_t,d^-(z)=(1-z)^(D+1) sum_(n>=0) C(B(n),d) z^n. From the Newton expansion and sum_(n>=0) C(n,k)z^n=z^k/(1-z)^(k+1), the numerator of p(n) is z^D h(1/z). But p(n)=0 for 0<=n<t and p(n+t)=C(B(n),d); hence

    C_t,d^-(z)=z^E h(1/z).                          (1)

This holds for both parities. The signed Newton reflection also gives

    h(z)=(1-z)^(D+1) sum_(n>=0) C(B(n)+d-1,d) z^n  (2)

when t is odd, since C(-n-1,t)=-B(n), C(-B(n),d)=(-1)^d C(B(n)+d-1,d) and D has parity d. These are formal power series identities; no convergence assumption is needed.

## 2. Positive falling numerator for every odd uniformity

For fixed odd t>=3, induct on d=c+1. Write E=tc and H_i=[z^i]C_t,c^-(z), where 0<=i<=E-t. The exact signed kernel (also used in A11/A21 even case) gives

    (c+1)[z^k]C_t,c+1^-(z) = sum_(i+j=k) H_i K(i,j),
    K(i,j)=C(i+t,t-j) C(E-i,j)-c(-1)^j C(t,j)
          =C(t,j) [R(i,j)-c(-1)^j],
    R(i,j)=(i+t)! (E-i)!/[t!(i+j)!(E-i-j)!].

For completeness, multiplying the coefficient sequence of a numerator over (1-z)^(E+1) by n+r corresponds to numerator operator z(1-z)F'(z)+(r+(E+1-r)z)F(z) over (1-z)^(E+2). Applying successively n+1,...,n+t and dividing by t! sends the monomial z^i to z^i sum_j C(i+t,t-j) C(E-i,j) z^j, with denominator (1-z)^(E+t+1). The induction on the number r of applied factors uses Pascal's identity, (E-i-j+1)C(E-i,j-1)=j C(E-i,j), and (i+j)C(i+r,r-j)=(r+1-j)C(i+r,r-j+1). Finally C(B(n),c+1)=(B(n)-c)C(B(n),c)/(c+1), so the constant subtraction contributes -c(1-z)^t F(z), proving the recurrence.

Base d=1: C_t,1^-=1. Suppose H_i>0 exactly for s_c<=i<=E-t and H_(E-t)=1. We show K(i,j)>0 throughout each supported row except possibly its j=0 entry.

* At j=0, R(i,0)=B(i)>=c, with equality only if i=s_c and B(s_c)=c, since B is strictly increasing.
* At every odd j, in particular j=t, K is automatically positive since R>0.
* At 1<=j<t, write R=(i+t)_fall(t-j)(E-i)_fall(j)/t!, where (a)_fall(r)=a(a-1)...(a-r+1). For i in the real interval [s_c,E-t], log R is a sum of logarithms of positive affine functions of i, so is concave. Hence the minimum of R is at one of the endpoints.
  At i=s_c, both i+t and E-i are >=t+s_c, because s_c<=c-1 follows from B(c-1)>=c, and t(c-1)>=2s_c. Thus R is at least (t+s_c)_fall(t-j)(t+s_c)_fall(j)/t! > C(t+s_c,t)>=c; strictness comes from repeating the larger factors instead of using the t distinct decreasing factors.
  At i=E-t and c>=2, R(i,j+1)/R(i,j)=(t-j)/(E-t+j+1)<1. For j<=t-1 we obtain R(i,j)>=R(i,t-1)=E>c. For c=1 there is only i=0, and R(0,j)=C(t,j)>1 for 1<=j<t.
  This proves positivity for every interior j, including the even j where the subtraction matters.

The supported consecutive rows therefore give strictly positive output on [s_c,E] except that its first index s_c vanishes exactly when B(s_c)=c. The new first index is consequently s_(c+1), since B is integer and strictly increasing. At the final index E only i=E-t,j=t contributes, and K(E-t,t)=1+c because t is odd. The final coefficient is 1. Induction is complete.

By (1), the support of h is exactly [0,E-s_d], with constant coefficient 1. Its degree L=E-s_d is at least (t-1)(d-1)>=2. This supplies a uniform odd-parameter positivity proof; A11's exact even support and A21/A87's even ultra-LC are separate.

## 3. Exact obstruction at the first two coefficients

By (2), put X=C(t+d,d), M=C(t+2,2), Y=C(M+d-1,d), W=td+1. The first three coefficients are

    h_0=1, h_1=X-W, h_2=Y-W X+W(W-1)/2.
    2 h_2-h_1^2=2Y-X^2-W.                            (3)

The key ratio monotonicity was already obtained by A18 for the ordinary LC threshold; here it yields a different sharp obstruction. Fix t>=3. For d>=2,

    (Y_(d+1)/X_(d+1)^2)/(Y_d/X_d^2)
      =(M+d)(d+1)/(t+d+1)^2 >=1,

because twice the numerator-minus-denominator is t[(t-1)d-(t+1)]>=0 (rewrite the bracket as (t-1)(d-2)+(t-3)). At d=2, X=M, Y=M(M+1)/2, giving Y/X^2=(M+1)/(2M). Thus for all d>=2,

    2Y-X^2 >= X^2/M >= X > W.

The middle inequality holds since X=C(t+d,d)>=C(t+2,2)=M. Strict X>W follows from Vandermonde X=sum_j C(t,j)C(d,j): j=0,1 contribute 1+td and j=2 contributes positively. By (3), 2h_2-h_1^2>0.

If h were real-rooted, its constant coefficient 1 and positive degree would give h(z)=prod_j(1+a_j z) with real nonzero a_j. Then h_1^2-2h_2=sum_j a_j^2>=0, a contradiction. This proves non-real-rootedness without even requiring positivity of the other coefficients. At any normalization degree N>=L>=2, the first LC inequality for h_k/C(N,k) would imply h_1^2>=2N h_2/(N-1)>2h_2. This also contradicts (3). In contrast to ordinary LC, odd t>=3,d>=2 therefore always fails the normalized version. Together with A21/A87's universal even theorem and A11's t=2 argument, plus the trivial constant cases, this classifies normalized LC without unresolved parameters.

## 4. Verification and scope

The six scalar identities/inequalities in [OddShift21.lean](../sims/OddShift21.lean) compiled locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, all printed axioms limited to propext, Classical.choice, Quot.sound. The finite diagnostic [odd_shift21.py](../sims/odd_shift21.py) independently checked 288 exact signed-recursion/support/strict-gap cases (odd t=3..25,d=2..25) and 54 literal falling/rising numerator/reflection checks (odd t=3..13,d=2..10). These are auxiliary checks; the unbounded proof above is analytic and not claimed end-to-end Lean-formalized.

This extends A18's d=2 non-real-root result and ratio lemma to every odd parameter, and adds exact odd positivity. The source [MO 468413](https://mathoverflow.net/questions/468413/) explicitly conjectures real-rootedness only for even t, so the odd-root result is a companion, not an original-question disproof by itself. A18's even d=2 disproof is already known within the project, and the original question's main LC claim is prior-resolved by Tang. External priority HOLD remains due to inaccessible indexed answer. A87's concurrent even real-root classification lane is distinct and not claimed here.
