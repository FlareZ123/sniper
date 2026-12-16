# Shifted nested-binomial positivity and two complete boundary families (Agent 11)

Author-level new companion theorems; independent review and external priority not yet established. These do not increment the original MO 468413 count (main Newton LC covered by Tang, and universal auxiliary statements already refuted).

Let C(a,b) denote a binomial coefficient with the usual zero convention, D=td, p_d(n)=C(C(n,t),d), m_d=min{k:C(k,t)>=d}, and h_d(z)=sum_k A(t,d,k)(z-1)^(D-k) as in the original. For even t, the whole shifted coefficient sequence is nonnegative and has exact positive support
  [m_d-t, td-m_d].
After stripping initial zeros it is palindromic. In addition:
* t=2, all d: h_d has only real nonpositive roots; the original f_d has only real roots <=-1. Thus h_d is LC.
* d=2, all positive t: h_d is LC. If t is even, even h_{d,j}/C(t,j) is LC (strict at internal subtractive parity except t=4,j=2). d=1 and t=1 are trivial.
* t>=4 even and d>=3: LC not claimed. A symmetric positive numerator alone cannot establish LC.

## 1. Exact recurrence with positive coefficients

Use the generating series identity (independently checked in the review)
  h_d(z)=(1-z)^(D+1) sum_{n>=0} p_d(n+t) z^n
for even t. Write E=t(d-1), c=d-1, and H_i=[z^i]h_{d-1}. From d p_d(n+t)=(C(n+t,t)-c)p_{d-1}(n+t), derive
  d [z^k]h_d = sum_{i+j=k, 0<=j<=t} H_i K(i,j),
  K(i,j)=C(i+t,t-j) C(E-i,j)-c(-1)^j C(t,j).                 (R)
The binomial-kernel identity needed is
  (1-z)^(E+t+1) sum_{n>=0} C(n+i+t,t) C(n+E,E) z^n
   = sum_{j=0}^t C(i+t,t-j) C(E-i,j) z^j
for 0<=i<=E. Here n was shifted by i in the old generating series. Proof by induction on t: for t=0 both sides are 1. If a sequence has numerator Q over denominator (1-z)^(L+1), multiplying its n-th term by n+a gives numerator z(1-z)Q'+[a+(L+1-a)z]Q over (1-z)^(L+2). Take a=i+t+1,L=E+t and divide by t+1. The coefficient recursion is
  (t+1)Q_{t+1,j}=(i+t+1+j)Q_{t,j}+(E+1-i-j)Q_{t,j-1}.
Substituting the asserted binomial formula gives the next one via (E+1-i-j)C(E-i,j-1)=j C(E-i,j) and (i+j)C(i+t,t-j)=(t+1-j)C(i+t,t+1-j). These identities also cover endpoints by zero extension. This proves R without a hypergeometric convergence assumption.

For t even, inductively H_i>0 exactly for s<=i<=E-t-s, s=m_c-t, starting h_1=1. Let A=i+t,B=E-i. Both A,B>=m_c>=t. The product in K, divided by C(t,j), equals (A)_(t-j)(B)_j/t! (falling factorials). This is >= C(min(A,B),t)>=c: if A<=B, compare the last j factors of (A)_t with the first j factors of (B)_j; the other ordering is symmetric. For 0<j<t it is strictly larger since at least one of the first-factor blocks replaces a strictly smaller factor. Consequently K is strictly positive in every interior column; for odd j positivity is immediate. At j=0 or j=t, K is zero precisely at the associated boundary A=m_c or B=m_c when C(m_c,t)=c. Thus R gives an interval of positive entries, with first endpoint s or s+1 and last endpoint E-s or E-s-1, according to that equality. These are exactly m_d-t and td-m_d. This proves nonnegativity and interval support for ALL even t,d, not just computed cases. Symmetry also follows directly from K(i,j)=K(E-t-i,t-j).

There is a useful normalized form of R. Since C(i+t,t-j)C(E-i,j)=C(t,j)C(E,k)C(i+t,t)/C(E,i) for k=i+j, let g_i=H_i/C(E-t,i). Then
  d [z^k]h_d/C(E,k)
   = sum_{i+j=k} C(t,j) [ C(i+t,t)C(E-i,t)/C(E,t) ] g_i
      - c sum_{i+j=k} (-1)^j [C(k,j)C(E-k,t-j)/C(E,t)] g_i.
The first term is a positive LC convolution if g is LC; the second is a signed finite difference and cannot simply be dropped in an LC argument. A stronger midpoint-kernel condition already fails at t=2,d=9,k=5,i=3,j=6, so do not assert this sufficient criterion. The normalized even-t conjecture h_{d,k}/C(td-t,k) is LC is an empirical lead, not established beyond the boundary families here.

## 2. All graphs: t=2 gives real-rootedness

Put m=m_d. For j=0,...,d-1 let r_j=(1+sqrt(1+8j))/2. Since C(m,2)>=d, r_j<m and r_j>=1. Up to a positive constant, p_d(n+m) is the product over j of (n+m-r_j)(n+m+r_j-1). Every shift a is in (0,2m-1). Moreover shifts 1,2,...,2m-2 all occur: for k=1,...,m-1, j=C(k,2)<=d-1 and r_j=k, giving m-k and m+k-1.

Here is the required real-rootedness transformation, with all boundary conditions. Suppose Q has degree L, positive constant and leading coefficients, all roots negative, and its denominator is (1-z)^(N+1), with codegree C=N+1-L>0. Multiplying sequence terms by n+a (0<a<=C) gives
  T_a Q=z(1-z)Q'+[a+(N+1-a)z]Q.
Its coefficient at k is (k+a)Q_k+(N+2-a-k)Q_(k-1), nonnegative on the output support. For a<C the degree is L+1 with positive leading coefficient; for a=C the degree is L (the top new term cancels, the coefficient at L remains positive). For distinct negative roots x1<...<xL, T_a Q(x_i)=x_i(1-x_i)Q'(x_i) has alternating signs, opposite to Q'(x_i). T_a Q(0)>0. Hence there is a root in every interval between consecutive x_i and between x_L and 0, and, for a<C, another to the left of x1 by the sign at -infinity. This accounts for all roots. Repeated roots follow by approximating the negative roots by distinct negative roots; degree and leading coefficient stay positive, so real-rootedness survives coefficient limits. L=0 follows directly.

Starting from Q=1,N=0, apply the integer shifts 1 through 2m-2 first in order. Each equals the current codegree; the numerator stays constant, and codegree increases by one. Every remaining shift lies strictly between 0 and the resulting codegree 2m-1. Each application preserves real-rootedness and keeps that codegree. Therefore (1-z)^(2d+1) sum p_d(n+m)z^n has only negative roots. Since p_d(n)=0 for 0<=n<m, h_d(z) is this numerator times z^(m-2). Thus h_d is real-rooted with roots <=0 and f_d(z)=h_d(z+1) has roots <=-1. Newton inequalities give LC. No claim for t>=4 follows from this argument: the original f already fails at t=4,d=2.

## 3. Two-edge families, all t

For d=2 the kernel identity at i=0,E=t gives the numerator of C(n+t,t)^2 as sum_j C(t,j)^2 z^j. The negative-argument identity gives h_d(z) as half that numerator minus (1-z)^t/2 for even t, or plus (1-z)^t/2 for odd t. Thus
  h_{2,j}=C(t,j)(C(t,j)-(-1)^(t+j))/2.
For even t the normalized row q_j=2h_{2,j}/C(t,j)=C(t,j)-(-1)^j has endpoint zeros and positive interior. At additive parity its LC follows from binomial LC. At subtractive parity, put A=C(t,j), B=C(t,j-1), C=C(t,j+1). Then
  (A-1)^2-(B+1)(C+1)
   = A(t+1)(A-t-2)/((j+1)(t-j+1)).
For 2<=j<=t-2, A>=C(t,2)>=t+2 (t>=4), proving normalized LC; t=2 is singleton. For odd t, use q_j=C(t,j)+(-1)^j, with positive support 0..t-1. Subtractive internal indices j>=3 are again handled by the same identity, and additive parity by binomial LC. At j=1, for h itself h0=1,h1=C(t,2),h2=C(t,2)(C(t,2)+1)/2; h1²>=h2 since C(t,2)>=1 for t>=3. Hence h itself is LC. t=1 is singleton. This proves the claimed all-d=2 family.

## 4. Next steps and scope

Try proving the stronger normalized LC for t>=4 even using the exact kernel R with symmetric LC inputs, or find a genuine counterexample. An arbitrary midpoint argument fails, and the positive-kernel proof is not an LC proof. The primary-source universal shifted conjecture was already refuted by A21's odd-t example; these are meaningful companion refinements, not another original count. The real-rootedness transformation is classical in form; novelty of this exact family/application requires targeted independent review. The normalized diagonal convolution kernel in the independent A21 review is Lean-checked; the generating-series/root argument here is analytic.
