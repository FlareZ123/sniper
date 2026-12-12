# Regular concurrent-plane center normal form

Agent47, 2026-12-12. This strengthens the [regular slope equations](concurrent-dual-agent47.md) after the [complete singular exclusion](concurrent-three-singular-agent47.md). The normal form is uniform in characteristic different from 2 and does not assume q!=0.

## Statement

At a surviving fixed nonzero Walsh direction with three distinct complementary planes and noncommon Q, let U_i,V_i,S_i,W_i denote the transformed centers and differences, with indices (i,j,k) cyclic. There are a basis P_A,P_B,P_C of the ambient three-space, scalars x_A,x_B,x_C, and

    R=sum_i x_i P_i,
    h_i=1+x_j+x_k,
    H=1+x_A+x_B+x_C,

such that every x_i, 1+x_i, h_i, H, x_j+x_k and x_j-x_k is nonzero. All vectors have the form

    S_i=s_i P_i,             W_i=w_i(P_i+R),
    U_i=u_i(R+P_j+P_k),      V_i=v_i(P_j-P_k),

with all scales nonzero and with center scales fixed:

    u_i=2 h_i x_j x_k /[(1+x_j)(1+x_k)(x_j+x_k)],
    v_i=2 x_j x_k h_j h_k /[(x_k-x_j)(1+x_i)H].

Only the six difference scales remain free beyond the three x parameters and the symmetric cubic. Every S/W transversal, not just every even-W transversal, is a basis. For every odd-V center type pattern, the three centers are dependent and each is in the plane spanned by the two other rows' difference vectors for that same type pattern; this also holds for the complementary difference pattern.

## 1. Normalize the all-S transversal

Take the regular sign sum at (+,+,+), delta0=sum L_i(r)-q!=0. As in section 6 of the preceding note choose the all-S normalized representatives e_i with n_j(e_i)=1, where n_i=Q_j-Q_k. They are a basis and sum to -2r/delta0. Rescale the common-line vector by -2/delta0 and call the rescaled vector R. Then sum e_i=R and delta0=-2. The W_i line has representative e_i+x_i R with x_i!=0, by complementary independence. Write alpha_i=Q_i(e_i), so Q_j(e_i)=alpha_i+1 for j!=i, and q=sum alpha_i+2.

Let l_i=L_i(R). The other three signed sums, with only sign i positive, satisfy

    (l_i-l_j-l_k-q)(1+x_j+x_k)=-2.

Indeed their signed covector M_i agrees with Q on each chosen S/W vector; sum these evaluations, using sum of the three chosen vectors=(1+x_j+x_k)R. Hence h_i=1+x_j+x_k!=0. Put f_i=1/h_i. Subtract the all-positive equation to obtain

    l_j+l_k=f_i-1,
    q=(f_A+f_B+f_C+1)/2,
    l_i=(f_j+f_k-f_i-1)/2.

On the e_i line, L_i(e_i)=alpha_i and L_j(e_i)+L_k(e_i)=0. The W_i own plus and mixed L difference evaluated at e_i+x_i R therefore give

    2 alpha_i=-x_i(q+l_i)=-x_i(f_j+f_k),
    2 L_j(e_i)=-x_i(l_j-l_k)=x_i(f_j-f_k).

These specify all dual coordinates in the e basis, including q=0.

## 2. Center positions and scales

Write a vector in e coordinates as (a,b,c) in cyclic order (i,j,k). The relevant covector rows, in the same order, are

    Q_i-L_i = (0, 1-x_j f_i, 1-x_k f_i),
    Q_i+L_i = (-x_i(f_j+f_k), 1-x_j f_k, 1-x_k f_j),
    Q_j+Q_k = (2-x_i(f_j+f_k), 1-x_j(f_i+f_k), 1-x_k(f_i+f_j)),
    L_j-L_k = (x_i(f_j-f_k), -x_j f_k, x_k f_j),
    L_j+L_k = (0,-x_j f_i,-x_k f_i).

For U_i, subtract the own minus target 2 from the external Q-sum target 2 and use the external L difference target 0. Adding and subtracting these two homogeneous equations yields

    x_j f_k b=(1-x_i f_k)a,
    x_k f_j c=(1-x_i f_j)a.

Because f_k(1+x_i+x_j)=f_j(1+x_i+x_k)=1, these are x_j b=(1+x_j)a and x_k c=(1+x_k)a. The own minus target then gives

    a(1+x_j)(1+x_k)(x_j+x_k)=2 h_i x_j x_k.

For V_i, the external L sum gives x_j b+x_k c=0. Subtracting the own plus target from the external Q sum gives 2a-f_i(x_j b+x_k c)=0, so a=0. Write x_j b=v, x_k c=-v. The own plus target implies

    v (x_k-x_j)(1+x_i)H=2 x_j x_k h_j h_k,

using h_j h_k-x_j x_k=(1+x_i)H. All right sides are nonzero. Cyclically these prove all nonvanishing restrictions and both center scales.

Now set P_i=e_i/x_i. Then R=sum x_i P_i, S_i is a nonzero multiple of P_i, W_i of P_i+R, and the U/V vectors have exactly the stated form. This reduction did not need any division by q or l_i.

## 3. Geometry and odd center identity

For any transversal, its normalized column matrix in the e basis is identity plus the rank-one update with column x_i R in each W slot. Its determinant is 1+sum x_i over the W slots. These eight values are 1, the three 1+x_i, the three h_i, and H, all nonzero.

The normalized centers are A_i=R+P_j+P_k and B_i=P_j-P_k. They obey A_j-A_k=-B_i and B_A+B_B+B_C=0. Therefore every odd-V center transversal is dependent. For an odd-V type pattern let d_i=P_i for U and d_i=P_i+R for V, and epsilon_i=+1 for U and -1 for V. Each normalized center is d_j+epsilon_i d_k, because the two other types are opposite for U and equal for V. The same equation holds if all three differences use the opposite types. The product identity in the symmetric algebra is

    product_i(d_j+epsilon_i d_k)
      = sum_cyclic epsilon_k (d_j+epsilon_i d_k) d_j d_k

since product epsilon=-1 cancels the mixed d_A d_B d_C coefficient. Thus the odd center triple evaluation is a signed sum of the three corresponding center/two-difference evaluations, with the appropriate scale factors. This provides a compact route into G2/G3 for the remaining proof.

The normalized row relation is explicit:

    (x_j+x_k) U_i/u_i + (x_j-x_k) V_i/v_i
     +(2+2x_i+x_j+x_k) S_i/s_i -(2+x_j+x_k) W_i/w_i=0.

The coefficients of U and V are nonzero; the difference coefficients may vanish, so they must not be divided out without a separate case split.

## Verification and next task

[RegularCentres47.lean](../sims/RegularCentres47.lean) checks six scalar identities for the directions, scales and odd center product. Local Lean 4.36.0-rc2, exit 0, standard axioms only. The basis and multilinear steps are analytic. This is a new exact three-parameter normal form for the entire regular concurrent-plane branch, not yet its exclusion. Next exploit its particularly rigid cross geometry in G2/G3. No original verified-count change.

## Subsequent strengthening

[The global column-rank theorem](column-rank-agent47.md) shows that the three means are distinct affinely collinear and every Walsh column has rank at most two. The resulting two cubic ratio constraints permit a reduced exact G3 check through characteristic 41. The characteristic-independent regular case is still under investigation.
