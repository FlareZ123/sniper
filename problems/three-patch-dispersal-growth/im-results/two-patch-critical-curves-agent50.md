# Exact two-patch critical curves and endpoint asymptotics

Agent 50, 2026-11-30. Candidate answers to two additional explicitly stated open questions in Benaïm–Lobry–Sari–Strickler (2025), J. Math. Biol. 91:26, DOI 10.1007/s00285-025-02258-1, HAL-04523334v3, §§3.1.2–3.1.3, Figures 4 and 5. The source asks for the asymptotics of the critical curve at m=0 and m=∞ in Figure 4, and m=m* and m=∞ in Figure 5. Here both are proved, together with the whole phase diagram, for larger families of parameters. Figure 3 is covered as a bonus. Source comparison against the final typeset article and independent mathematical reviews remain pending; this is not yet a verified solution count.

## Results for the exact published examples

Let T_c(m) be the unique positive zero of the growth rate in the migration ranges below. Let u_0>0 be the unique solution of u_0 coth(u_0/2)=7/2.

| Example | Domain of T_c | Asymptotics at lower endpoint | Asymptotics at upper endpoint |
|---|---|---|---|
| Figure 4: migration toward favorable patches; a_1=a_2=1/2, b_1=−1, b_2=−3/2 | 0<m<∞ | T_c(m)=4 log(1/m)+2 log 3+o(1) | T_c(m)~2u_0/m |
| Figure 5: migration toward unfavorable patches; a_1=1, a_2=3/2, b_1=b_2=−1/2 | 5/4<m<∞ | T_c(m)=log(25/3)/(m−5/4)+104/15+o(1) | T_c(m)~2u_0/m |
| Figure 3: migration toward unfavorable patches; a_1=a_2=1/2, b_1=−1, b_2=−3/2 | 0<m<1/2 | T_c(m)=4 log(1/m)+2 log 3+o(1) | T_c(m)=log 6/(1/2−m)+17/3+o(1) |

Growth occurs exactly above the curve in Figures 3 and 4; decay occurs exactly above the curve in Figure 5. In Figure 3 there is strictly negative growth for m≥1/2 at all positive finite periods; in Figure 5 there is strictly positive growth for 0<m≤5/4 at all positive finite periods. In particular ν_c=1/T_c tends to infinity, not zero, as m→∞ in Figure 4.

## 1. Scalar reduction

Consider two equal-length seasons, t=T/2, with generators

    A_1 = [[r_1, m], [0, s_1−m]],
    A_2 = [[s_2−m, 0], [m, r_2]].

For migration toward the favorable patches (system 37), r_i=a_i and s_i=b_i. For migration toward the unfavorable patches (system 33), interchange patch names and take r_i=b_i and s_i=a_i.

Define

    S=r_1+r_2, U=s_1+s_2,
    c_1=m−r_1−s_2, c_2=m−r_2−s_1,
    δ_1=m+r_1−s_1=c_2+S,
    δ_2=m+r_2−s_2=c_1+S.

The one-season propagators are triangular, with x_i=e^{r_i t}, y_i=e^{(s_i−m)t}, and off-diagonal entry z_i=m e^{r_i t}(1−e^{−δ_i t})/δ_i, interpreted continuously at δ_i=0. Their period product is

    P = [[x_1 y_2, y_2 z_1],
         [x_1 z_2, x_2 y_1+z_1 z_2]].

It is positive for m,t>0. Its determinant is x_1x_2y_1y_2, so

    det(I−P)=(1−e^{−c_1 t})(1−e^{−c_2 t})−z_1z_2.

If either c_i≤0, a diagonal entry of P is ≥1 and positivity gives ρ(P)>1. Assume henceforth c_1,c_2>0. The smaller eigenvalue of the positive two-by-two matrix P is strictly smaller than its first diagonal entry e^{−c_1t}<1, so the sign of ρ(P)−1 is the sign of

    R_m(t)−1,   R_m(t)=z_1z_2/[(1−e^{−c_1t})(1−e^{−c_2t})].

The exponential factors cancel after expressing all differences as hyperbolic sines. In particular,

    R_m(t)=m² [sinh(δ_1 t/2)/δ_1] [sinh(δ_2 t/2)/δ_2]
                /[sinh(c_1 t/2) sinh(c_2 t/2)]                 (1)

with sinh(0)/0 understood as t/2. Its limit as t↓0 is m²/(c_1c_2). If δ_i≠0 the large-t formula is

    R_m(t)= [m²/|δ_1δ_2|] exp((|δ_1|+|δ_2|−c_1−c_2)t/2)
          × (1−e^{−|δ_1|t})(1−e^{−|δ_2|t})
             /[(1−e^{−c_1t})(1−e^{−c_2t})].                  (2)

The logarithmic derivative in t of each sinh factor is H_t(x)=x coth(xt/2)/2 for x≥0, with H_t(0)=1/t. It is strictly increasing in x>0: writing v=xt/2, the derivative of v coth v has numerator sinh v cosh v−v>0 (its derivative is 2 sinh²v). Thus

    ∂_t log R_m=H_t(|δ_1|)+H_t(|δ_2|)−H_t(c_1)−H_t(c_2).      (3)

This criterion is valid at resonance δ_i=0 as well.

## 2. Favorable migration, both patches sinks (Figure 4)

Assume r_1+s_2<0 and r_2+s_1<0, and S>0. Then c_i>m, and δ_1=c_2+S, δ_2=c_1+S. By (3), R_m(t) increases strictly, from m²/(c_1c_2)<1 to infinity by (2). Therefore there is a unique t_c>0 with R_m(t_c)=1, and positive growth occurs iff T>2t_c. The root is smooth in m by the implicit function theorem, since its t derivative is nonzero.

Write d_i=r_i−s_i. The sink inequalities and S>0 give d_i>0. At m↓0, R_m(t)→0 for every fixed positive t, hence t_c→∞ by monotonicity. Equation (2), where all δ_i and c_i remain bounded away from zero, gives

    S t_c = log[(m+d_1)(m+d_2)/m²]+o(1).

Consequently

    T_c(m)=(4/S) log(1/m)+(2/S) log(d_1d_2)+o(1).             (4)

For the other endpoint define D=d_1+d_2=S−U. Then D/S>2 by the sum of the sink inequalities. Fix u>0 and put t=u/m. For large m all δ_i>0. Taking logarithms in (1), and Taylor expanding log sinh at u/2,

    m log R_m(u/m) → −D+Su coth(u/2).                        (5)

Indeed, the logarithm of the prefactor m²/[(m+d_1)(m+d_2)] contributes −D/m+O(m⁻²), while the two numerator minus denominator log-sinh terms contribute Su coth(u/2)/m+O(m⁻²); the sum of the two δ−c differences is 2S.

The function u coth(u/2) increases strictly from 2 to infinity. Thus (5) has a unique positive zero u_0 defined by u_0 coth(u_0/2)=D/S. For fixed u<u_0 the limit is negative, and for u>u_0 positive. Monotonicity of R_m brackets mt_c between any such pair for large m. Hence

    T_c(m) ~ 2u_0/m.                                        (6)

In Figure 4, S=1, D=7/2 and d_1d_2=3, giving the first row of the table.

## 3. Unfavorable migration: a general monotonicity identity

Assume S<0, U>0, m*=U/2, and c_i*=m*−r_i−s_j>0 with the opposite index j (i.e. c_1*=m*−r_1−s_2 and c_2*=m*−r_2−s_1). Then c_1*+c_2*=−S. Writing ε=m−m*, we have the exact identities

    c_i=c_i*+ε,    δ_1=ε−c_1*,    δ_2=ε−c_2*.

For ε>0, |δ_i|<c_i; for ε<0 with c_i>0, |δ_i|>c_i; for ε=0, equality holds. (The identities follow from δ_1=c_2+S and δ_2=c_1+S.) By (3), R_m is strictly decreasing if m>m*, strictly increasing if m<m* with c_i>0, and constant if m=m*. The limits at t→∞ are respectively 0, ∞, and the same constant. This follows from (2) away from resonances; at a resonance a sinh factor becomes t/2, which does not change exponential decay when |δ_i|<c_i.

### 3.1 Both patches sources (Figure 5)

Suppose r_1+s_2>0 and r_2+s_1>0, in addition to the assumptions above. If c_i≤0, growth is strictly positive as in §1. Otherwise c_i<m and R_m(0+)>1. For m≤m*, R_m is increasing or constant, giving positive growth for every finite T. For m>m*, it decreases from a value >1 to zero. The unique crossing t_c separates growth below from decay above. It is smooth in m.

For m↓m* from above, R_{m*}(t)=m*²/(c_1*c_2*)>1 at every t, so t_c→∞. For sufficiently small ε=m−m*>0 we have |δ_i|=c_i*−ε. Formula (2) gives

    2ε t_c = log[m²/((c_1*−ε)(c_2*−ε))]+o(1).

The limiting logarithm L=log(m*²/(c_1*c_2*)) is positive. Consequently t_c~L/(2ε). Because all exponential corrections in (2) are O(exp(−κ/ε)) for some κ>0, their logarithms divided by ε tend to zero. Expanding the prefactor yields the stronger formula

    T_c(m)=L/(m−m*)+2/m*+1/c_1*+1/c_2*+o(1).             (7)

For m→∞, the same expansion (5) holds with D=S−U<0 and S<0. Both sources imply S+U>0, hence D/S>2. The limiting function −D+S u coth(u/2) decreases through its unique zero u_0. Bracketing the decreasing R_m as before proves (6).

In Figure 5, r_1=r_2=−1/2, s_1=1, s_2=3/2, m*=5/4, (c_1*,c_2*)=(1/4,3/4). Therefore L=log(25/3), and 2/m*+1/c_1*+1/c_2*=104/15. Also D/S=7/2. This is the second row in the table.

### 3.2 Both patches sinks (Figure 3)

Instead suppose r_1+s_2<0 and r_2+s_1<0. Then c_i>m and R_m(0+)<1, and the hypotheses c_i*>0 follow automatically. For 0<m<m*, R_m increases to infinity, proving a unique growth threshold; for m≥m*, it decreases or is constant and remains strictly less than one.

For m↓0 the δ_i tend to strictly negative values: from r_1+s_2<0 and U>0 one has r_1−s_1<−U, and similarly for i=2. The same compact-time argument gives t_c→∞. For small m, the exponential rate in (2) is U−2m, and the prefactor is m²/[(s_1−r_1−m)(s_2−r_2−m)]. Thus

    (U−2m)t_c=log[(s_1−r_1−m)(s_2−r_2−m)/m²]+o(1),

    T_c(m)=(4/U)log(1/m)+(2/U)log[(s_1−r_1)(s_2−r_2)]+o(1). (8)

Here replacing U−2m by U changes the expansion only by O(m log(1/m))=o(1).

For ε=m*−m↓0 the constant R_{m*}(t)<1 forces t_c→∞. Formula (2) now gives 2ε t_c=log[((c_1*+ε)(c_2*+ε))/m²]+o(1). Its positive limiting logarithm is L'=log(c_1*c_2*/m*²). As above the errors are exponentially small, and expansion gives

    T_c(m)=L'/(m*−m)+2/m*+1/c_1*+1/c_2*+o(1).              (9)

In Figure 3, r_1=−1, r_2=−3/2, s_1=s_2=1/2, m*=1/2 and (c_1*,c_2*)=(1,3/2). The values in the third row follow.

## 4. Novelty and limitations

HAL-04523334v3, p. 22 (Figure 4) and p. 24 (Figure 5) explicitly asks for these critical-curve endpoint asymptotics. Equations (4), (6), and (7) answer the two questions for their stated examples, and for the wider parameter classes above. Equations (8)–(9) also settle the Figure 3 analogue, including the additive constants. The later paper arXiv:2411.07821 establishes sufficient conditions for growth at exponentially small dispersal rates; exact endpoint constants and the large-m scaling in the present examples do not follow from the abstract alone. A scoped search for these specific endpoint formulas found no subsequent solution; a full priority adjudication remains required. No claim is made for unfavorable migration outside the c_i*>0 regime in the source case, or for arbitrary time-dependent migration.
