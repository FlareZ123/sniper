# Sharp analytic partial-center bound and finite-leaf improvement

Agent18, 2026-12-02, #2177. This supersedes the earlier 403/1000 analytic lower bound (historical proof at commit 996df959f46412fde5b50af874045df6de88eb23). The relaxed T-domain infimum is exactly (11/16)(1-e^-1), about 0.43458. No moment certificate is required for T. The finite-leaf improvement below gives the required structural gap even at s=6,7,8.

## 1. Exact marked-triangle expansion

Let three full lists A_1,A_2,A_3 have no common color. All masses are cardinalities divided by s. Let B be a partial fourth list of normalized size a in [0,1], with no genuine private color. Mark the colors in B. Write b_i for the marked singleton-support mass on triangle row i, p_i for the marked pair-support mass on the other two rows, and set p=sum p_i, q=sum b_i=a-p, h=1-p. Thus n_i=h+p_i is the mass on row i before removing marked singletons; m_i=n_i-b_i is its unmarked mass. Let r_i denote unmarked pair mass on the rows opposite i, and u_i=m_i-r_j-r_k be unmarked singleton mass. Write w for the triangle weight and v for the weight with the partial fourth list added.

The exact polynomial for v is
\[
v=\sum_i b_i[m_jm_k+(1-m_j-m_k)r_i+r_i^2]
+\sum_i p_i(m_i+b_i)+\sum_{i<j}p_ip_j+
\sum_{i<j}b_i b_j u_k+b_1b_2b_3,
\]
where j,k opposite i in the first sum and k opposite i,j in the last sum.
Indeed each minimal transversal has a marked color. With precisely one marked singleton, choose any minimal cover of the two residual unmarked rows; its weight is the two-list polynomial in brackets. With precisely one marked pair, choose one unmarked color on the opposite row. With multiple marked colors, every marked color must have a private triangle row (the center is no longer private); the possibilities are two distinct marked pairs, a marked pair plus opposite singleton, two marked singletons plus the opposite unmarked singleton, or three marked singletons. This proves the exhaustive polynomial, including zero masses.

Substitute the expressions for u_i. The coefficient of r_i is b_i(1-n_j-n_k)=b_i(-1+p+p_i). The quadratic r_i^2-(1-p-p_i)r_i is at least -(1-p-p_i)_+^2/4. The terms without r_i from the singleton contributions are exactly prod n_i - prod m_i, and the pair contributions are p-e_2(p_1,p_2,p_3). Hence
\[
v\ge \prod_i n_i-\prod_i m_i+p-e_2-\tfrac14\sum_i b_i(h-p_i)_+^2.
\]
We have prod n_i=h^2+h e_2+e_3, e_2<=p^2/3, e_3>=0, prod m_i<=(1-(a+p)/3)^3 by AM-GM (their sum is 3-a-p), and the square loss is at most (a-p)(1-p)^2/4. Therefore
\[
v\ge V(p,a):=1-p+p^2-p^3/3-(1-(a+p)/3)^3-(a-p)(1-p)^2/4.
\]
Expand:
\[
V(p,a)=V_0(a)+p(a^2/9-a/6+1/4)+p^2(1/6-5a/36)-5p^3/108,
\quad V_0(a)=3a/4-a^2/3+a^3/27.
\]
The first coefficient is at least 3/16 (complete the square), the second at least 1/36, and p<=1. Thus the difference is nonnegative, strictly positive if p>0. This proves the simple universal bound v>=V_0(a).

For the original full triangle alone the normalized singleton masses U_1,U_2,U_3 determine the pair masses by the three row-sum equations. Expanding its minimal transversals (two distinct pairs, one pair and the opposite singleton, three singletons) gives
\[
4w=3+(U_3-U_1-U_2+2U_1U_2)^2-4U_1(1-U_1)U_2(1-U_2).
\]
Since 0<=U_i<=1 this implies w>=w_0:=11/16, with equality at all singleton masses 1/2 and all pair masses 1/4.

## 2. Sharp diffuse T minimum

On the entire interval [0,1], we claim V_0(a)>=w_0(1-e^-a). The degree-five alternating exponential bound and a<=1 give 1-e^-a<=a-a^2/2+a^3/6-a^4/30. The difference is at least
\[
a(1/16+a/96-67a^2/864+11a^3/480).
\]
The function a^2(67/864-11a/480) is increasing on [0,1] and its endpoint value 67/864-11/480 is less than 1/16. Thus the claimed inequality is strict for a>0.

In the diffuse T-domain, F=w+(v-w)e^{-(1-a)}. It follows that
\[
F\ge w_0(1-e^{-(1-a)})+V_0(a)e^{-(1-a)}
\ge w_0(1-e^{-1}).
\]
Equality is possible at the boundary a=0, v=0, with the triangle attaining w_0. Thus the relaxed T-domain minimum is exactly w_0(1-e^-1). A genuinely connected configuration has a>0, so cannot attain equality; diffuse leaf masses can approach the boundary.

## 3. Actual center and finitely many leaves

In the actual triangle-plus-center-plus-leaves configuration, let the center have internal triangle mass a, genuine private mass d, and overlap masses a_i on the m leaves. All leaves have no other intersections. Thus a+d+sum a_i=1. Let v' be the weight with only the internal part of the center adjoined to the triangle. If w_miss is the weight of triangle transversals missing that internal part, adjoining the private center colors yields exactly v=v'+d w_miss, and w_miss>=w-v' (triangle transversals meeting the internal center are included in v'). Since v'<=w by the weighted list-adjoining inequality, the exact leaf decomposition yields
\[
W=w+(v-w)\prod_i(1-a_i)
\ge w+(v'-w)(1-d)\prod_i(1-a_i).
\]
For a family of s+2 left lists, m<=s-2. Pad the m+1 factors (private plus leaves) with factors 1 up to s-1 factors. By AM-GM their product is at most P_s(a)=(1-(1-a)/(s-1))^{s-1}. It is also at most e^{-(1-a)}. With w>=w_0 and v'>=V_0(a),
\[
W\ge F_{s-1}(a):=w_0+(V_0(a)-w_0)P_s(a)
\]
and W>=w_0(1-e^-1) by Section 2. The finite polynomial is significantly better at small s.

For s=6,7,8 all Bernstein coefficients of F_{s-1}(a)-U(s)/s^s on [0,1] are positive, where U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2}. The exact rational checker [finite-extension-six-agent18.py](../sims/finite-extension-six-agent18.py) computes these coefficients directly in structural(s); each passes at subdivision depth zero. For 9<=s<=80 it verifies U(s)/s^s<w_0(1-e^-1) using rational exponential bounds. For s>=81 the weaker previous structural gap is already sufficient.

The disconnected triangle+star configuration is likewise covered: the triangle weighs at least w_0; the star weighs 1-(1-d)prod(1-a_i), with private plus leaf overlap masses summing to one. There are at most s-1 such factors (triangle and center consume four vertices), so its lower bound is 1-(1-1/(s-1))^{s-1}. Multiply by w_0 to obtain F_{s-1}(0). Two disconnected triangles have weight at least w_0^2. The same checker handles all these cases. Hence no T-type or triangle-containing disconnected exceptional family can minimize the threshold at s>=6.

All proofs above use only polynomial counting, elementary inequalities and exact rational finite checks. No numerical T certificate is needed. Together with the strengthened six S certificates and the finite incidence proof, this supports the exact s>=6 threshold. Independent review of this strengthened theorem remains pending.
