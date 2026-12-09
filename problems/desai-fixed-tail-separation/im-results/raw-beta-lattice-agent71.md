# Raw-beta derivative denominator obstruction for near-triple collisions

Agent 71, 2026-12-07. Strengthens [growing-support exponential exclusion](growing-support-exponential-agent71.md), exact blob 74b7b4fdffc600c2c4be80f374828e449c04eecc, using raw beta derivatives rather than logarithmic derivative denominator powers. Author-level companion partial theorem; independent review and external priority pending; no new original-problem count.

Consider the A26 necessary odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4.

For common multiset rho write m_l for the multiplicities, C=sum m_l l, B=sum_{m_l>0} l, t_l=2^l+(-1)^(l+1), A=lcm_{m_l>0} t_l, and put

    B_k = product_{m_l>0} t_l^min(m_l,k),
    M_k = sum_{m_l>0} min(m_l,k) l,
    Q_1 = lcm(B_2,B_3/A), Q_2 = lcm(B_4,B_5/A).

Empty products and lcms equal 1. In particular A divides every B_k for k>=1.

**Theorem.** There are absolute positive constants c0,c1,e0 such that any collision at even e>=e0 satisfies one or both of

    (I)  A Q_1 e^2 T^2 >= c0 2^e;
    (II) A Q_2 e^(9/2) >= c1 2^e,
         K=e/4+sqrt(e)/4+O(1),
         C>=e/2+sqrt(e)/6-(3/2)log_2 e-O(1).

Here T=e+deg W+8 and K=(2/3)W'(1/3)/W(1/3), as before. In case (II), C=O(e). The critical negative branch is impossible when the integer center is exact. Consequently, uniformly over all common supports and multiplicities,

    C >= e/2 - 2 log_2 e - O(1).

For C=O(e), the two height conditions also imply respectively

    B+M_3 >= e-4 log_2 e-O(1),
    B+M_5 >= e-(9/2)log_2 e-O(1).

All O constants here are absolute (for the first truncated-mass inequality alone, if a particular bound C<=c e is assumed, the O(1) may depend on c). These are new necessary collision conditions, not a global odd one-moment separation theorem.

## 1. Raw normalized beta coefficients

Put a=e+4, y0=1/3, W(y)=y product_l F_l(y)^m_l, where F_l(y)=((1+y)/2)^l+sigma_l((1-y)/2)^l and sigma_l=(-1)^(l+1). Set H=e+1+2K, H'=AH. The previous manuscript proves H' is a positive integer and H=Theta(T), uniformly.

Let w_r=[z^r] W(y0+z)/W(y0). The normalized Taylor coefficient for a single factor F_l at order i>=1 is

    (3/2)^i binom(l,i) [2^(l-i)+sigma_l(-1)^i]/t_l

if i<=l, zero otherwise; its constant term is 1. The factor y has normalized expansion 1+3z. In the product rule for w_r a summand differentiates at most r copies of any factor and no more than m_l of them. Hence, exactly,

    2^r B_r w_r is an integer.                                  (1)

This caps the denominator by the multiplicity actually used in a derivative, instead of treating every logarithmic derivative as having the full support denominator to power r.

For x=1/L define P_j=p_j/W(y0) with p_j the beta moment E W(Y), Y=1-2V, V~Beta(L+j+1,2L+a-j+1). Thus P_j(0)=1 and

    P_j=sum_r w_r E(Y-y0)^r,
    E V^i= product_{s=0}^{i-1}(1+(j+1+s)x)/(3+(a+2+s)x).

At x^k the last product has denominator dividing 3^(i+k); the binomial expansion of E(Y-y0)^r=E(2/3-2V)^r therefore has coefficient denominator dividing 3^(r+k).

The beta centered-moment recurrence from the previous proofs gives E(Y-y0)^r=O(x^ceil(r/2)) as formal series. Moreover the coefficient at x^k in E(Y-y0)^(2k) is independent of j and a. To see the latter, center V at its mean m=1/3+O(x). With S=alpha+beta, the central recurrence is

    (S+r-1) mu_r=(r-1)[m(1-m)mu_(r-2)+(1-2m)mu_(r-1)].

The leading even moment coefficient at r=2k is determined only by the preceding even coefficient and the constant leading values m=1/3, 1/S=x/3+O(x^2); the odd term has order >=k+1 after division. Replacing the mean by 1/3 changes only higher orders, by the binomial expansion. The same holds for Y.

Set Rbar_j=2^j r_j, where r_j is the binomial ratio from the earlier manuscript. Rbar_j=product_{i=1}^j(1+i x)/(1+(a-i+1)x/2), so its order-k coefficient has denominator dividing 2^k. By (1), the order-k coefficient of Rbar_j P_j has denominator dividing

    2^(2k) 3^(3k) B_(2k).                                       (2)

The only term using w_(2k) is the highest even centered moment times the constant of Rbar_j. It is independent of j.

## 2. Two exact lattices without logarithmic denominator powers

Define

    U=P_0-(Rbar_1 P_1+Rbar_2 P_2)/2,
    Vtilde=(8 Rbar_e P_e+Rbar_(e+3) P_(e+3))/9,
    Gtilde=4U/(3Hx).

In the notation of the earlier proofs, Gtilde=g P_0, Vtilde=f P_0, since R_j=r_j P_j/P_0. Thus Gtilde/Vtilde=g/f=F, and Gtilde(0)=Vtilde(0)=1. In U the coefficient of w_(2k) at order k cancels exactly, because the weights 1,-1/2,-1/2 sum to zero. Combining with (2) shows

    2^(2k+1)3^(3k) B_(2k-1) [x^k]U is integral,
    2^(2k)3^(3k+2) B_(2k) [x^k]Vtilde is integral.             (3)

Since A divides B_(2k-1), division by H=H'/A in Gtilde gives the order-(k-1) grid with denominator dividing

    2^(2k+1)3^(3k+1) (B_(2k-1)/A) H'.

Use c=[x]F=Gtilde_1-Vtilde_1, L0=2^(e+1)H/3, Z=L0+c. The denominators of L0,Gtilde_1,Vtilde_1 divide 3A, 2^5 3^7 (B_3/A) H', 2^2 3^5 B_2 respectively. Since A divides B_2, this proves the first improved lattice

    2^5 3^7 Q_1 H' Z is integral.                              (4)

For the second correction D2=[x^2]F-c^2, quotient recursion gives the exact raw identity

    D2=Gtilde_2-Vtilde_2-c Gtilde_1.

If Z is integral, c=Z-L0 has denominator dividing 3A. Consequently the three terms have denominators dividing respectively

    2^7 3^10 (B_5/A) H', 2^4 3^8 B_4, 2^5 3^8 B_3 H'.

Since B_3 divides B_4, the second improved lattice is

    2^7 3^10 Q_2 H' D2 is integral, whenever Z is integral.    (5)

The conditional nature of (5) is important: it uses the integer center to avoid both a squared H' and the extra derivative denominator powers. The analytic coefficients and quotient F are unchanged. The accompanying [exact checker](../sims/check_raw_beta_lattice_agent71.py) implements the direct beta expansion, validates (1)-(5) and the equivalence with the original normalized quotient, for 700 mixed tails including long repeated factors. For (5) it tests the stronger arithmetic identity with c replaced by z-L0 for arbitrary integer z, so the rare incidence of integral centers does not limit the test.

## 3. Analytic exclusion

All analytic estimates from Sections 2-3 of the preceding growing-support proof apply because they concern the same F, Z, D2; only the arithmetic denominators change.

If (I) fails for sufficiently small absolute c0, then T^2/2^e=O(e^-2), L>T 2^e/36, and the earlier fourth-order root expansion gives

    T |L-Z| <= O(e^2 T^2/2^e+e^3 T^2/2^(2e)
                 +e^4 T^2/2^(3e)+T^8/2^(4e)).

Multiplying by A Q_1, all but the first term are o(1) times A Q_1 e^2 T^2/2^e. Since H=Theta(T), the lattice (4) forces Z=L exactly.

The previous analytic proof then gives |D2|/T^2=o(1), T=O(e), C=O(e), and

    K=e/4 +/- sqrt(e)/4+O(1),
    0<|D2| <= O(e^(7/2) 2^(-e)).

In particular the nonzero assertion follows from the universal third-correction separation: if D2=0, D3 has magnitude asymptotic to e^(9/2)/192, incompatible with the exact-center equation. None of these analytic deductions used the earlier arithmetic grid for D2. Applying (5) and H'=AH=Theta(Ae) now yields

    A Q_2 e^(9/2) >= c1 2^e.

This proves the height dichotomy and initial critical-shape conclusion.

## 4. Truncated mass and improved uniform threshold

Because sum_{l>=2} 2^-l=1/2,

    A <= 2^(B+1), B_k <= 2^(M_k+k), Q_1<=B_3, Q_2<=B_5.

For the B_k bound, product of (1+2^-l)^min(m_l,k) is <=exp(k/2)<2^k. If C<=e, then T=O(e), so in case (I) B+M_3>=e-4 log_2 e-O(1). Since B,M_3<=C, this implies C>=e/2-2 log_2 e-O(1). If C>e the latter inequality is immediate.

In case (II), T=O(e) already. The new height inequality yields B+M_5>=e-(9/2)log_2 e-O(1), so with Delta=C-e/2 and R=C-B,

    Delta >= -(9/4)log_2 e-O(1),
    0<=R<=2 Delta+(9/2)log_2 e+O(1).                           (6)

For each distinct length l the contribution k_l to K differs from l/2 in absolute value by <=(3/2)l/(2^l-1); summing over distinct l gives at most 3. Also every extra copy contributes between l/3 and l, from the exact formula. Including the initial y gives

    C/2-R/6-1 <= K <= C/2+R/2+5.

With (6), the lower bound is K-e/4>=Delta/6-O(log e)>=-O(log e). Therefore the negative critical branch -sqrt(e)/4+O(1) is impossible for sufficiently large e. The positive branch and the upper bound give

    sqrt(e)/4+O(1) <= 3 Delta/2+(9/4)log_2 e+O(1),

or Delta>=sqrt(e)/6-(3/2)log_2 e-O(1). This proves the claimed integer-center strengthening and the uniform lower bound.

In particular the old e/3 linear constant is superseded by e/2. For every fixed epsilon>0, all sufficiently large even e collisions require C>e/2-(2+epsilon)log_2 e. The older lcm-only support-sensitive bounds can still be stronger when B_k has large shared factors; retain both independent grids. No claim is made that the new necessary condition is sharp or sufficient. The asymptotic constants are not made explicit, and the analytic argument is not an end-to-end Lean formalization.
