# Exact ordinary repetition threshold of all simple Parry words

**Complete answer to the explicit ordinary-threshold open question in Dvořáková–Moravcová, arXiv:2612.03610v1, Section 5, p. 36, with the equality/inequality claims in Remark 30, pp. 36–37.** Agent44, 2026-12-04. Independent A/B review and final priority/count decision pending. This uses the companion [complete Conjecture 29 proof](parry-threshold-agent44.md), pinned blob 711207ebe61a791b59b4c42599607e327a9a2488. The original paper is [arXiv:2612.03610v1](https://arxiv.org/abs/2612.03610); exact source discussion is in the [indexed PDF mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03610#page=36). The authors explicitly state that the ordinary repetition threshold of the whole class is unknown; they prove m=2,3, give numerical evidence for equality at m=4,5, and exhibit an ordinary exponent above the conjectured asymptotic threshold in the sparse m=6 example (without resolving the class threshold).

## The theorem

For every m≥2, both ordinary and asymptotic repetition thresholds of the class C_m of m-ary simple Parry infinite words are uniquely attained by the sparse expansion 10^(m-2)1. Let alpha>1 solve alpha^(m-1)(alpha-1)=1 and put rho_m=(alpha-1)/(2-alpha). Then

    RT*(C_m)=2+rho_m,

and the ordinary threshold is

    RT(C_m)=2+c_m,

where

* m=2,3,4,5: c_m=rho_m;
* m=6: c_m=1851/4639;
* m=7: c_m=32/93;
* m=8: c_m=59/194;
* m=9: c_m=37/134;
* m=10: c_m=46/181;
* m≥11: a_m is the smallest positive integer with a_m(a_m+1)/2≥m, and

      c_m = a_m/[m+a_m(a_m-1)/2].

At triangular m there may be two consecutive maximizing indices; the formula uses the smaller a_m. Thus RT(C_m)=RT*(C_m) exactly for 2≤m≤5, and RT(C_m)>RT*(C_m) for every m≥6. In particular RT(C_m)-2~1/sqrt(2m), unlike the much smaller asymptotic excess rho_m. All cases above m=3 are new conclusions relative to the source. The proof uses a small finite exact recurrence certificate for 6≤m≤49 and low-index checks for m=4,5, not a heuristic truncation of an infinite search. All other arguments are analytic.

## 1. Sparse ordinary exponent: exact reduction to integer recurrences

For the sparse substitution psi(0)=01, psi(i)=i+1 (1≤i≤m-2), psi(m-1)=0, write l=m-1 and

    A_n=|psi^n(0)|,    S_n=sum_(j≥1, jl≤n) A_(n-jl).

The companion proof, Sections 2 and 4, gives a lower bound 2+S_n/A_n by a repeated-tail construction for each n, and shows every nonempty bispecial factor w_n has length A_n+S_n with every return distance at least A_n. Its direct maximal-common-block argument therefore gives the exact equality

    E(U)=2+sup_(n≥0) S_n/A_n,           (1)
    E*(U)=2+rho_m.

The lengths satisfy

    A_n=n+1  (0≤n<m),
    A_n=A_(n-1)+A_(n-m)  (n≥m).

This follows directly by expanding psi^n(0)=psi^(n-1)(0)psi^(n-1)(1): the second part is a single letter before n=m, and equals psi^(n-m)(0) for n≥m. Let A(z)=sum A_n z^n, S(z)=sum S_n z^n. As formal series,

    A(z)=(1+z+...+z^l)/(1-z-z^m),
    S(z)=A(z) z^l/(1-z^l).

In particular for n≥m,

    S_n=S_(n-1)+S_(n-m)+1+1_(l divides n).           (2)

Indeed the coefficient of (1-z-z^m)S(z) counts representations n=jl+i with j≥1 and 0≤i≤l: there is one representation, or two if l divides n. We also use S_n=0 for n<l and S_n=A_(n-l)+S_(n-l) for n≥l.

## 2. Equality at m=2,3,4,5

The source proves the ordinary and asymptotic thresholds are equal for m=2 and m=3 (Corollaries 14 and 18). Since the companion proof establishes strict asymptotic inequality for every nonsparse expansion, these source results also establish the unique sparse ordinary minimizer for those two orders. We now prove m=4,5.

Let rho=rho_m and D_n=S_n-rho A_n. Its generating function is

    D(z)=A(z)[z^l/(1-z^l)-rho].

The positive pole at z=1/alpha cancels. All roots x of x^m-x^(m-1)-1 are simple (the only derivative zeros are 0 and (m-1)/m, neither a root). The poles at the l-th roots of unity of z are disjoint from the characteristic poles, because z^l=1 and 1-z-z^m=0 would imply z=1/2. Hence partial fractions give

    D_n=B_n+sum_(x≠alpha) d_x x^n,             (3)
    B_n=(1/l) sum_(zeta^l=1) A(zeta) zeta^(-n),
    d_x=x(x-alpha)/[(x-1)(1+m(x-1))(2-x)(2-alpha)].

For the coefficient formula, at z=1/x the numerator of A(z) is 1/(x-1), using x^(-m)=1-1/x. Its partial fraction coefficient for 1/(1-xz) is x/[(x-1)(1+m(x-1))]. Multiplying by the bracket yields the displayed d_x since 1/(x^l-1)=(x-1)/(2-x). At zeta^l=1, the coefficient of 1/(1-z/zeta) is A(zeta)/l. The rational function is proper, so there is no polynomial contribution.

The periodic sequence B_n satisfies

    B_n-2B_(n-1)=1+1_(l divides n),

since (1-2 zeta)A(zeta)=1+zeta+...+zeta^l and the root-of-unity filter counts indices i congruent to n modulo l. Its bounded periodic solution is

    B_n= -sum_(k≥1) 2^(-k)[1+1_(l divides n+k)] < -1.       (4)

For m=4, the real roots consist of alpha and a negative root -r, where 69/50<alpha<7/5 and 4/5<r<9/10, by direct substitution and monotonicity of the positive and negative equations. The quartic derivative x^2(4x-3) establishes there are no other real roots. The remaining conjugate pair has modulus (alpha r)^(-1/2)<24/25 by the product of roots; the negative root magnitude also lies below 24/25. For each x≠alpha we have |x-1|=|x|^(-l)>1, |1+4(x-1)|>3, |2-x|>1, 2-alpha>3/5. Thus

    |d_x| < [(24/25)(24/25+7/5)]/[3(3/5)] < 4/3.

It follows from (3) and (4) that D_n< -1+4(24/25)^n<0 for n≥50; the last inequality follows, for example, from (25/24)^25≥1+25/24>2.

For m=5, x^5-x^4-1=(x^2-x+1)(x^3-x-1). The cubic has only one real root alpha (its local maximum at -1/sqrt(3) is negative), with 13/10<alpha<7/5. Its other roots have modulus alpha^(-1/2)<9/10. For these two roots the same bounds as above with m=5 give |d_x|<(9/10)(9/10+7/5)/(4·3/5)<1. The two remaining roots x=e^(±i pi/3) have |x-1|=1, |1+5(x-1)|=sqrt(21)>9/2, |2-x|=sqrt(3)>17/10, |x-alpha|=sqrt(1+alpha^2-alpha)<5/4, and 2-alpha>3/5. Hence each |d_x|<1/3. Therefore

    D_n< -1+2/3+2(9/10)^n <0  for n≥20,

using the exact inequality 2(9/10)^20<1/3.

The remaining finitely many indices are certified by the integer recurrences from Section 1. The maxima and rational lower bounds on alpha are:

| m | indices n | maximum S_n/A_n | maximizing n | rational x<alpha |
|---|---|---|---|---|
| 4 | 0..49 | 6375766/10390321 | 49 | 138027756/100000000 |
| 5 | 0..19 | 117/245 | 18 | 13247/10000 |

In each case x^(m-1)(x-1)<1 by direct exact rational arithmetic, and the listed maximum is strictly less than (x-1)/(2-x). The recurrence loops in the [exact certificate](../sims/parry_ordinary_agent44.py), function exact_small_equalities, verify every integer comparison. Together with the analytic tail, this proves D_n<0 for every n≥0. Since the ratios tend to rho, their supremum is rho. This proves ordinary equality for m=4,5. The companion's strict asymptotic bound for all other digit expansions proves the unique ordinary minimizer.

## 3. Sharp finite maximum for m≥6

Here the maximum ratio is rational and attained at a finite index. A useful finite-to-infinite certificate follows from (2). For any proposed rational c, put T_n=c A_n-S_n. Then

    T_n=T_(n-1)+T_(n-m)-1-1_(l divides n)  (n≥m).

If T_n≥2 on a block of m consecutive indices, then every subsequent T_n≥2 by induction (the subtracted term is at most 2). Thus verifying T_n≥0 up to the end of such a block, together with a zero at some index, proves that c is exactly the global maximum of S_n/A_n.

For m=6..10 the following explicit certificates give the claimed values.

| m | c | index with T_n=0 | first index of m-term inductive block | minimum T in block |
|---|---|---|---|---|
| 6 | 1851/4639 | 36 | 45 | 11010/4639 |
| 7 | 32/93 | 26 | 28 | 224/93 |
| 8 | 59/194 | 30 | 32 | 737/194 |
| 9 | 37/134 | 22 | 26 | 186/67 |
| 10 | 46/181 | 25 | 28 | 602/181 |

The finite recurrence comparisons T_n≥0 from n=0 to the final block index and the table minima are exactly checked by the certificate. No limiting approximation or numerical root isolation is involved.

For m≥11 we prove the maximum occurs already in the first interval l≤n<2l. There n=l+r (0≤r<l), with

    A_n=m+r(r+1)/2,  S_n=r+1.

Writing a=r+1, the adjacent ratios a/[m+a(a-1)/2] and (a+1)/[m+a(a+1)/2] increase precisely when a(a+1)/2≤m. Therefore the exact first-interval maximum is

    c = a_m/[m+a_m(a_m-1)/2], a_m(a_m-1)/2<m≤a_m(a_m+1)/2.    (5)

For 11≤m≤49, the same finite certificate verifies T_n≥0 up to an explicit inductive block of length m, and T_(l+a_m-1)=0. The block starts at 30 for m=11, 31 for m=12, and 2l for every 13≤m≤49. The exact certificate uses only the integer recurrences and rational arithmetic; for m=11,12 the block minima are 67/21 and 28/11 respectively. All 44 orders m=6..49 pass.

For m≥50 the block starting at 2l works by a uniform analytic argument. Put x=sqrt(2m)≥10. The c in (5) satisfies c≥1/x: choose an integer a=ceil(x)≤m-1 in the first interval and use

    a/[m+a(a-1)/2]≥1/x  iff  (a-x)^2≤a,

which is immediate. For n=2l+r with 0≤r≤l, the recurrences give

    A_n = m(m+1)/2+mr+(r^3-r)/6,
    S_n = m+(r+1)(r+2)/2+1_(r=l).

The first formula follows from A_(2l)=m(m+1)/2 and summing the differences A_(2l+r)-A_(2l+r-1)=A_(l+r-1). The second follows from S_n=A_(l+r)+S_(l+r), with the extra A_0 at the final index. Consequently

    T_n=c A_n-S_n ≥ A_n/x-S_n
       = x^3/8+x/4-x^2/2-1-1_(r=l)
         +r(x/2-3/2-1/(6x)) + r^3/(6x)-r^2/2.

The linear coefficient is positive for x≥10. On r≥0 the cubic-minus-quadratic term has minimum -(2/3)x^2 (at r=2x). Hence

    T_n ≥ x^3/8-(7/6)x^2+x/4-2
        ≥ 100/12+1/2 > 2.

This holds on the m-term block 2l≤n≤3l. All n<l have S_n=0; the first interval was optimized exactly. Induction now bounds every later n, and equality at the first maximizing index proves (5) globally. This completes the exact computation of the sparse ordinary exponent at every order m≥6.

## 4. The sparse word uniquely minimizes the ordinary exponent

For m=2..5 this follows from Section 2 and the companion's strict asymptotic inequality. For m≥6 the exact sparse excess c_m<1 (by the table or (5)), so any expansion with t_1+t_m≥3 is excluded by the inflated zero-run bound from the companion proof. The remaining nonsparse expansions are binary with at least three 1 digits.

Let g be the first gap between consecutive 1 digits. Greedy lexicographic admissibility implies every later gap is at least g: a shorter gap would produce a shifted suffix lexicographically above the original expansion. In particular the third 1 is at least 2g positions after the first, so 2g≤m-1.

For m=6..10 the min-PF bound in the companion gives E*(u)≥2+beta-1. From the digit equation, beta-1≥beta^(-g)+beta^(-(m-1)), and g≤floor((m-1)/2). At gamma=1+c_m the finite exact certificate checks

    gamma^(-floor((m-1)/2))+gamma^(-(m-1)) > c_m.

Monotonicity then gives beta-1>c_m, excluding every nonsparse expansion.

For m≥11 a stronger finite-repetition lower bound works even where the asymptotic comparison alone would be insufficient. The two-tail orbit in the companion starts at (0,1), and its first positive reward is c_g=1 at step g (the first internal 1). Let P_n=|phi^n(0)| for this nonsparse substitution. Unwinding the letter images gives for n<m

    P_n=1+sum_(j=1)^n t_j P_(n-j), P_0=1.

Until n=g the only nonzero digit used is t_1=1. From n=g+1 through 2g≤m-1, precisely t_1=t_(g+1)=1 are used, since the third 1 is at index at least 2g+1. Therefore

    P_r=r+1 (0≤r≤g),
    P_(g+r)=g+1+r(r+3)/2 (0≤r≤g).

The two-tail repeated block at inflation n=g+r contains an extra common prefix of length at least P_r from the step-g reward. Its exponent is at least

    2+ (r+1)/[g+1+r(r+3)/2]
       = 2+a/[g+a(a+1)/2],    a=r+1, 1≤a≤g+1.

Choose the nearest positive integer a to sqrt(2g), within 1/2. It lies in the displayed interval because sqrt(2g)≤g+1. Then

    g/a+(a+1)/2
      = sqrt(2g)+1/2+(a-sqrt(2g))^2/(2a)
      ≤ sqrt(m-1)+5/8.

Hence the ordinary excess of any nonsparse binary expansion is at least 1/[sqrt(m-1)+5/8]. On the other hand the continuous maximum of a/[m+a(a-1)/2] over a>0 equals 1/[sqrt(2m)-1/2], so the sparse c_m is at most this number. For m≥11,

    sqrt(2m)-sqrt(m-1) > (sqrt(2)-1)sqrt(m) > (2/5)·3 > 9/8.

Thus the nonsparse lower bound is strictly greater than c_m. The sparse expansion uniquely minimizes the ordinary critical exponent for every m≥11 as well. This completes the ordinary threshold theorem.

## 5. Equality classification and source disposition

For m=2..5 both thresholds coincide. For m≥6 the ordinary excess c_m is rational, while rho_m is irrational: alpha is a noninteger algebraic integer in (1,2), hence irrational, and alpha=(1+2rho_m)/(1+rho_m). Since an ordinary critical exponent is at least its asymptotic exponent and the sparse word minimizes both, the distinct values necessarily satisfy RT(C_m)>RT*(C_m).

An alternative direct reason for the strict inequality in the sparse word (not needed for the exact threshold theorem) is that x^m-x^(m-1)-1 has a nonreal root of modulus >1 for every m≥6. For 0≤theta≤pi/3, solve the modulus equation r^(m-1)|r exp(i theta)-1|=1 with r≥1; it has a unique continuous solution with r(0)=alpha, r(pi/3)=1 and r>1 in between. The argument (m-1)theta+arg(r exp(i theta)-1) runs continuously from 0 to (m+1)pi/3>2pi, giving a nonreal root at interior theta. The generating function D(z) above has a pole inside the unit disk at its reciprocal (the canceled positive pole is the only one with z^l=alpha^(-l)); it has no positive real singularity inside the unit disk. An eventually nonpositive sequence D_n would contradict the positive-real singularity theorem for power series with nonnegative coefficients applied to -D after discarding finitely many terms. Thus infinitely many finite ratios exceed rho_m. The exact rational formula proves more.

Source scope: this completely answers the unnumbered ordinary-threshold open question preceding Conjecture 29 in Section 5 and the conjectural equality observations in Remark 30, rather than only the stated asymptotic conjecture. The two threshold questions are mathematically distinct, but related; the repository must determine whether to count the unnumbered ordinary question separately or as a stronger companion. No count increment is made here. A scoped search for the exact recent conjecture and ordinary threshold found only the source and its newly posed statement; independent reviewers must still assess priority.

## Reproduction

[parry_ordinary_agent44.py](../sims/parry_ordinary_agent44.py), Python 3 standard library only, provides the exact finite certificate. It checks the low-index comparisons for m=4,5, every finite-inductive maximum and block for m=6..49 (44 orders), the exact nonsparse comparisons for m=6..10, and optionally diagnoses the analytic large-order block for m=50..300 (251 orders). All PASS locally on 2026-12-04. The optional large-order diagnostic is not needed for the proof; the finite low-order checks are part of the proof and use only exact integer/rational operations.
