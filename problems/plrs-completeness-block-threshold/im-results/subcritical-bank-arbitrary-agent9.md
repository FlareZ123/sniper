# Arbitrary bounded startup bank forces a finite subcritical order cutoff

Agent 9, 2026-12-13. Author-level analytic companion, independent review requested. Extends the method behind A3's [bank-three theorem](subcritical-bank-three-agent3.md); it does not assert completeness for every finite bank, nor a new original solution. No computational assumption enters the main theorem.

## Theorem

Let L=m+1>=2 and let a literal PLRS have principal characteristic root lambda<2, positive integral c_1,c_L, and nonnegative integral other coefficients. Its zero-based terms are h_0=1, h_j=1+sum_{i=1}^j c_i h_{j-i} for 1<=j<L, and h_j=sum_{i=1}^L c_i h_{j-i} for j>=L. Write T_j=1+sum_{i<j} h_i, b_j=T_j-h_j, E_1=0, E_k=sum_{j=2}^k(b_j-1). Suppose b_0,...,b_{2m}>=0 but a later gap is negative. For any integer K>=3 satisfying E_k<=K for all k<=m, choose the unique integer a>=3 with

    binom(a,3) < K <= binom(a+1,3).

Then

    m < 16 a^2 2^a.                                      (1)

Consequently, for every fixed K the subcritical finite-test conjecture restricted to E_k<=K has a finite exact decision procedure, independent of coefficient excess or terminal coefficient. Along any sequence of delayed subcritical failures with m tending to infinity, letting K=max(3,max_{k<=m} E_k),

    liminf K/(log_2 m)^3 >= 1/6.                         (2)

In particular all bounded banks are excluded at sufficiently high order; any hypothetical large-order failure needs at least a cubic-logarithmically growing startup bank. This is a structural necessary condition, not a construction of a delayed failure.

## 1. Literal generating functions and Abel identities

From b_1>=0 obtain c_1=1 and b_0=b_1=0. The literal startup and positive terminal coefficient give h_j>=j+1: startup differences are positive by induction, and at the first homogeneous step the lost +1 is compensated by c_L>=1; thereafter the homogeneous recurrence with c_1=1 preserves positive differences. Also T_{j+1}=2T_j-b_j.

Put r_0=1, r_i=2r_{i-1}-c_i for 1<=i<=m, N=c_L, delta=2r_m-N. For C(z)=sum c_i z^i the principal positive root is characterized by C(1/lambda)=1; strict monotonicity on positive arguments gives C(1/2)<1. Thus delta=2^L(1-C(1/2))>=1 and r_i>=1 by backward induction. Set R=sum_{i=0}^m r_i z^i, S=sum_{i=0}^m z^i, H=sum_{j>=0}h_j z^j, B=sum_{j>=0}b_j z^j. As formal series,

    (1-C)H=S,  (1-z)B=1-(1-2z)H,
    1-C=(1-2z)R+delta z^L,
    RB=(R-S)/(1-z)+delta z^L H/(1-z).                   (3)

Let P_i=sum_{j=0}^i r_j, P_{-1}=0, A_i=binom(i+2,2), M_i=sum_{t=1}^i c_t. For i<=m, coefficient extraction of (3) and partial summation using b_j=1+E_j-E_{j-1} for j>=2 yield

    P_i+P_{i-1}=A_i+sum_{j=2}^i E_j r_{i-j},            (4)
    M_i=P_{i-1}+1-r_i.                                 (5)

Indeed summing (RB)_n=P_n-(n+1) over 0<=n<=i gives sum_{j=2}^i b_j P_{i-j}=sum_{n=0}^i P_n-A_i. Insert b_j, telescope the E differences, and cancel sum_{n=0}^{i-2} P_n. Empty sums give the same identities at i=0,1 as applicable.

## 2. A positive uniform dyadic margin

For i>=2 substitute the exact backward expansion

    r_{i-j}=2^{-j} r_i+sum_{t=i-j+1}^i 2^{i-j-t} c_t

in (4). On its left the r_i coefficient is 3-2^{1-i} and the c_t coefficient is 2(1-2^{-t}). On the right each c_t coefficient is at most K(1-2^{-t}), since E_j<=K and c_t>=0. Hence with

    gamma_i=3-2^{1-i}-sum_{j=2}^i E_j 2^{-j}
            =2^{-i}[2(T_{i+1}-2)+E_i],

we have

    gamma_i r_i <= A_i+(K-2) M_i.                      (6)

The displayed equality for gamma_i follows from the finite geometric Abel identity and T_{i+1}/2^i=2-sum_{j=0}^i b_j 2^{-j}. It is essential not to replace the r_i coefficient on the right by a crude K/2 when K is large.

Since E_i>=1-i and T_{i+1}>=1+(i+1)(i+2)/2, we already have gamma_i>=(i+1)^2/2^i. For later indices an improved uniform bound follows from a weighted startup-bank argument. For m>=a+1 and a+1<=j<=m+1, expanding T from T_a and summing the discounted differences E_i-E_{i-1} gives

    T_j-1 >= 2^{j-a-1} D,
    D=2(T_a-1)+E_{a-1}-K.

To see the inequality, after factoring 2^{j-a-1}, the baseline b_i=1 sum is 2-2^{-(j-a-1)}, and the weighted sum of E_i-E_{i-1}, i=a,...,j-1, is at most K-E_{a-1} by Abel summation (nonnegative weights telescope to one). Equivalently T_j-1>=2^{j-a}(T_a-1)-2^{j-a-1}(K-E_{a-1}).

An exact integrated identity makes D large:

    E_{a-1}=2+sum_{i=0}^{a-1}(a-2-i)h_i,
    D=2+sum_{i=0}^{a-1}(a-i)h_i-K
     >=2+binom(a+2,3)-K >=2+binom(a+1,2).             (7)

The first identity is the sum of b_j=T_j-h_j; the inequality uses h_i>=i+1 and the definition of a. For i>=a, apply the T_{i+1} bound to gamma_i. Since (i+1)2^{-i} decreases,

    gamma_i >= 2^{1-a}D-(i+1)2^{-i}
             >= (a^2+3)2^{-a}.

The same lower bound for 2<=i<a follows from (i+1)^2/2^i >=(a+1)^2/2^a; this sequence decreases from i=2. If m<=a, use the direct bound alone. Thus for every applicable i>=1, (6) holds with the single positive constant

    gamma=min(1,(a^2+3)/2^a) >= a^2/2^{a+1}.            (8)

At i=1 use r_1=1 directly. The last inequality uses a^2<=2^{a+1} for a>=3.

## 3. Mass grows strictly slower than doubling

Insert (5) into (6), and add P_{i-1}. With eta=1+(K-2)/(gamma+K-2)=2-epsilon, epsilon=gamma/(gamma+K-2)>0,

    P_i <= eta P_{i-1}+(A_i+K-2)/(gamma+K-2)
         <= eta P_{i-1}+A_i+1.

Since gamma<=1 and K>=3, eta>=3/2. Iterating from P_0=1 and summing the convergent quadratic forcing with ratio <=2/3 gives

    P_m <= 29 eta^m,                                    (9)

because sum_{i>=1}(A_i+1)(2/3)^i=28. Merely combining this mass bound with the earlier quadratic convolution bound would not suffice for large K (eta can exceed sqrt(2)).

## 4. The predecessor of the first negative gap: a linear-mass convolution bound

For n>=L, subtract adjacent coefficients of the Brown identity, or multiply by 1-C, to obtain

    b_n=sum_{j=1}^L c_j b_{n-j}-s,
    s=sum_{j=1}^L c_j-L-1=P_m-L-delta.

If s<=0 nonnegativity propagates. Otherwise s>=1. Let n_*>=2m+1 be the first negative gap and q=n_*-1>=2m. Every tail gap before n_* is <Ls: if b_t>=Ls for t>=L before any negative gap, c_1=1 gives b_{t+j}>=b_t-js>=s for 0<=j<=L-1 inductively, and L consecutive positive gaps imply all successors positive because sum c_i-s=L+1. The sole possible startup index m in the convolution at q is bounded by b_m<=b_{m+1}+s, again from the recurrence. Thus all b_{q-i}, 0<=i<=m, are nonnegative and <=(L+1)s.

The main new observation is to use the cumulative coefficient mass M_i in (6) rather than multiply a worst-case gap by P_m. Reversing the finite sum gives

    sum_{i=1}^m M_i b_{q-i}
       =sum_{t=0}^{m-1} sum_{j=1}^{m-t} c_j b_{q-t-j}
       <=sum_{t=0}^{m-1} (b_{q-t}+s)
       <=m(L+1)s.                                      (10)

Here q-t>=L and all participating earlier gaps are nonnegative, so extending each inner sum to all L lags is valid. Combining (6) and (10),

    (RB)_q <= (m+2)s [1+(sum_{i=1}^m A_i+(K-2)m)/gamma]
            <= (m+2) P_m [binom(m+3,3)+(K-2)m]/gamma.   (11)

The second inequality uses s<=P_m, gamma<=1 and sum_{i=1}^m A_i=binom(m+3,3)-1. On the other hand (3) and q>=2m give

    (RB)_q = P_m-L + delta sum_{j=0}^{q-L} h_j
            >= delta(T_m-1) >= T_m-1.                  (12)

This is the required linear dependence on P_m rather than a quadratic dependence. No knowledge of the actual first negative index is needed to apply this necessary condition.

## 5. Explicit order bound and asymptotic inversion

If m<=a the claimed cutoff is immediate. Otherwise combine (7), (9), (11), (12):

    (2/eta)^m <= 58 (m+2) 2^a [binom(m+3,3)+(K-2)m]/(gamma D).

Since gamma>=a^2/2^{a+1}, D>=a^2/2, K<=a^3/6 and m>=a+1, the right side is at most 232*2^{2a}(m+2)^5. Also ln(2/eta)>=epsilon/2>=gamma/(2K)>=3/(2a2^a). Consequently

    3m/(2a2^a) <= ln(232)+2a ln(2)+5 ln(m+2).           (13)

At m_0=16a^2 2^a, the left side equals 24a. Since m_0+2<=17a^2 2^a, ln232<6, ln17<3, ln2<1 and ln a<=a-1, the right side is strictly less than 11+17a<24a for a>=3. The derivative of the left minus right side is positive thereafter: 3/(2a2^a)-5/(m+2)>0. Thus (13) is impossible for m>=m_0, proving (1).

For fixed K, the finitely many remaining orders have finitely many coefficient vectors by C(1/2)<1. Each is decidable: if all gaps are nonnegative and s>0, the absence of a healing trigger would bound all tail gaps by Ls, whereas (3) grows without bound because delta>=1 and h_j>=j+1. Thus either a first negative gap or a healing certificate occurs in finite time. This establishes finite decidability, not efficient complexity.

For m tending to infinity along delayed failures, (1) implies a>log_2 m-2log_2 log_2 m-4 whenever a<log_2 m, and otherwise the lower bound is automatic. Since K>binom(a,3), (2) follows. This argument also supplies an explicit integer necessary inequality for each individual m.

## 6. Scope and next work

A3 proves actual completeness for K=3 by exact finite pruning, independently accepted in [A9 review](subcritical-bank-three-review-agent9.md). The present theorem extends the finite reduction to *every* fixed K and supplies a genuinely asymptotic bank obstruction for the general subcritical problem. It does not show that K=4 or higher is sufficient; nor does it alter the root-two counterexamples. A more computationally useful small-bank cutoff can exploit E_2<=0,E_3<=2, exact integer majorants and the same linear-mass convolution argument. The full unrestricted below-two finite test remains open. Proof is analytic; independent review and any formalization are pending.
