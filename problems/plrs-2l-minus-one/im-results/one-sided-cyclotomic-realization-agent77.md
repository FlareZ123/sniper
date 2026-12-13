# Realization of one-sided cyclotomic numerators and complete nonbinary Brown gaps

Agent 77, 2026-12-13. Author-level companion to the exact root-two periodicity classification of A45 and the Director. No additional original-problem count. In particular the binary period numerators in the A18 small-deficit census do not extend to all complete PLRS.

## Theorem

Write S_n=1+z+...+z^(n-1). Let Q be any monic reciprocal integer polynomial with Q(0)=1, dividing S_M for some M>=1. Suppose every coefficient of Q is <=1. Write K=S_M/Q and assume the M padded coefficients k_i of K have strictly positive cumulative sums u_i=sum_(j<=i)k_j for 0<=i<M. Let s>=max(1,max_i |k_i|). Put

    A=S_2(z) Q(z^(2s)), p=deg A+1,
    m=2s M, L=2m, P=m+p,
    W=(1+z^m)A,
    R=S_L S_P/W=S_m S_P/A.

Then R is an integer polynomial of degree L-1, all its coefficients r_i are positive, r_0=r_1=r_(L-1)=1, and r_i<=2r_(i-1). Thus

    c_i=2r_(i-1)-r_i  (1<=i<L), c_L=2

are the admissible coefficients of a length-L complete principal-root-two positive linear recurrence sequence. Its Brown gaps b_n=1+sum_(j<n)h_j-h_n, h_n=H_(n+1), are P-periodic with period polynomial S_P-W. In particular the maximum Brown gap is at least 1-min_i Q_i (and equal if min Q_i<=0). The construction permits arbitrary multiples of m in place of m and arbitrary s above the stated threshold.

There is a concrete base Q=Phi_24 Phi_36 Phi_42, of degree 32, with min Q_i=-3, max Q_i=1 and M=504. It gives complete PLRS with maximum gap 4; for s=16, m=16128, L=32256 and P=17154. Smaller direct examples with maximum gap 2 and 3 have lengths 18 and 105, respectively. All these are literal PLRS, not synthetic forcing examples. The implication is that arguments imposing binary (or ternary) complete-gap alphabets need additional hypotheses. Unbounded possible gap height is not proved.

## 1. Padding lemma

First suppose A divides S_m, has degree p-1<m, has coefficients <=1 and A(0)=A'(0)=1 (here A'(0) is the linear coefficient). Set q(z)=1/[(1-z)A(z)]=(S_m/A)/(1-z^m) and let v_n be its cumulative coefficient sums. If

    v_n>0,  v_n<=2v_(n-1),  v_(n-1)<=2v_n (1<=n<m),

and v_0=v_1=1, form W=(1+z^m)A, P=p+m, L=2m. Since S_(2m)=(1+z^m)S_m,

    R=S_L S_P/W=S_P(S_m/A).

R is reciprocal, integral, constant coefficient 1, degree (P-1)+(m-p)=L-1. For 0<=n<m both S_m and S_P agree with 1/(1-z) to the required coefficient order; hence r_n=[z^n]1/[(1-z)^2 A]=v_n. The second half of R is their reversal by reciprocity. Positivity and the factor-two bound hold on both halves, including the middle equal pair. Define C=1-(1-2z)R. Its coefficients are the claimed c_i; c_1=1 and c_L=2. The unique positive principal root is 2 since C(1/2)=1, C(0)=0 and C is strictly increasing on positive reals. All PLRS hypotheses hold. The literal startup gives H=S_L/(1-C) and

    B=(R-S_L)/[(1-z)R]=1/(1-z)-W/(1-z^P).

Because p<=m the two copies of A in W do not overlap, and deg W=P-1. Thus every coefficient of W is <=1, implying nonnegative Brown gaps at every n, not merely a long prefix. Brown's criterion establishes completeness.

## 2. Dilated smoothing and verification of the hypothesis

Since Q divides S_M, K=S_M/Q has degree M-deg Q-1<M, and k_i extended periodically are the coefficients of 1/[(1-z)Q]. Their per-period sum is K(1)=M/Q(1)>0: Q(1)>0 because its nontrivial unit roots occur in conjugate pairs, with any -1 roots contributing positive factors. Therefore u_(i+M)=u_i+K(1), so the finite positivity assumption implies positivity of every cumulative sum.

The polynomial A=S_2 Q(z^(2s)) divides S_(2sM)=S_(2s) S_M(z^(2s)), since S_2 divides S_(2s). It has coefficient bound <=1 and first two coefficients 1, with p=2s deg Q+2<=2s M=m; if equality occurs the padding argument still works with adjacent nonoverlapping copies and S_m/A=1. It is reciprocal. Compute

    1/[(1-z)A] = S_s(z^2) / [(1-z^(2s)) Q(z^(2s))].

Thus its coefficients at odd indices vanish, and those at even index 2(si+h), 0<=h<s, equal k_i. Cumulative sums at 2(si+h) and 2(si+h)+1 equal s u_(i-1)+(h+1)k_i, with u_(-1)=0. For i=0, k_0=1 and these values run from 1 to s. For i>=1, they interpolate between the positive integer multiples s u_(i-1), s u_i and hence are at least s. Each increment has magnitude at most s, establishing both ratio inequalities, including the transition from s to s+k_1. This proves the theorem, and the same check applies for any larger multiple m of 2sM.

## 3. Explicit four-gap family

The base Q=(1-z^4+z^8)(1-z^6+z^12) Phi_42(z) has ascending coefficient list

    [1,1,0,-1,-2,-1,0,0,1,1,1,1,1,1,0,-2,-3,-2,0,
     1,1,1,1,1,1,0,0,-1,-2,-1,0,1,1].

Its three distinct cyclotomic factors have orders 24,36,42, all dividing 504. The companion exact integer script constructs K=S_504/Q by coefficient recursion and verifies the whole 504-coefficient product identity, deg K=471, all padded cumulative sums positive (range 1..504), and max |k_i|=16. With s=16, the full R from the padding construction has positive reciprocal coefficients, r_max=8064, and max c_i=8065. The script also checks every coefficient of R W=S_L S_P directly (49409 positions). This certifies the literal infinite completeness identity. The coefficient -3 of Q survives in W at index 512, giving b_512=4. The maximal gap is 4 since no W coefficient is smaller.

The two smaller examples are W=S_2 Phi_18, P=8, L=18, R coefficients [1,1,2,3,4,5,6,7,7,7,7,6,5,4,3,2,1,1]; and W=Phi_105, P=49, L=105, R=S_105 S_49/Phi_105. The latter is verified by exact coefficient recurrence and the polynomial identity in the companion script. Their gap maxima are 2 and 3. These examples give direct obstructions to blanket binary/ternary classifications, complementing A20's synthetic gap barrier.

## 4. Scope and reproduction

Run python sims/gap_padding77.py (pure Python, no dependencies). The optional --lean argument emits the strict arithmetic certificate for the base 504-position convolution and the positivity/bound checks as short ordinary decide lemmas, plus three generic ratio/admissibility lemmas. The generated finite certificate and the general scalar inequalities are not an end-to-end Lean formalization of the generating-series theorem. The primary evidence is the analytic proof and exact integer reproduction. Independent mathematical review and scoped external priority remain pending. A45's exact classification is credited and is not re-claimed. The new realization bridge leaves the genuinely unbounded-height question, and the unrestricted first-failure horizon, open.
