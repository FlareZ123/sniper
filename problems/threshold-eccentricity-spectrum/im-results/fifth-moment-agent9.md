# Fifth spectral moment for the standard threshold eccentricity matrix

**Status:** exact partial theorem and finite computational refinement, 14 December 2026. This does not solve Open Problem 15.7 and does not change the original solution count. The derivation is analytic; the finite census is reproduced by [the exact checker](../sims/threshold-r3-fifth-agent9.py). No Lean formalization is claimed.

## 1. Fifth-moment identity

Let H be the connected nonuniversal complement core, q=|V(H)|, A=2A(H), u=1_q, c=t-1, and m_j=u^T A^j u for j=0,1,2,3 (so m_0=q). For the standard minimum-rule matrix E=[[A,J],[J^T,J_t-I_t]],

    tr(E^5) = tr(A^5) -(t-1)+c^5
      +5t m_3 +5tc m_2 +5t(c^2+tq)m_1
      +5c^3tq +5ct^2q^2.                         (1)

Thus for fixed q,t the spectrum determines

    tr(A^5)+5t m_3+5t(t-1)m_2
      +5t((t-1)^2+tq)m_1.                         (2)

To derive (1), the t-1-dimensional universal-clique difference space contributes eigenvalue -1. On its orthogonal complement E is represented by M=[[A,sqrt(t)u],[sqrt(t)u^T,c]]. Write M^n=[[X_n,y_n],[y_n^T,z_n]]. Then
X_(n+1)=X_n A+sqrt(t)y_nu^T,
y_(n+1)=sqrt(t)X_nu+c y_n,
z_(n+1)=sqrt(t)u^Ty_n+c z_n,
with X_1=A, y_1=sqrt(t)u, z_1=c. Expanding through n=5 gives (1), with the other t-1 eigenvalues contributing -(t-1). No threshold-specific property of A is used.

For t=1 this simplifies to tr(E^5)=tr(A^5)+5m_3+5q m_1.

## 2. A three-run example separated by moment five

For t=1 and q=21, take the two canonical threshold-core words
    W1=0^2 1^2 0^6 1^6 0^3 1^2,
    W2=0^3 1^3 0^6 1^6 0^2 1^1.
Both have S=11,D=10,r=3,s_1>1. In Agent 89's notation they share
    delta=0, eps=0, M1=36, M2=216,
    (4D+t)T1-2T2=7128, and R=432,
where R is the exact leading coefficient factor in equation (9) of symbol-count-recovery-agent89.md. Thus the previous signature (including zero/-2 multiplicities, the first two core moments, the fourth-trace invariant and the leading -2 coefficient) does not distinguish them.

Exact integer matrix multiplication gives
    (tr(E),...,tr(E^5))(W1)=(0,994,19716,612818,16284860),
    (tr(E),...,tr(E^5))(W2)=(0,994,19716,612818,16250300).
The fifth traces differ by 34,560. Both have m_1=476 and m_3=358,336; tr(A^5) is 14,443,200 and 14,408,640 respectively. The distinction is genuinely the new fifth-moment information.

## 3. Explicit run-variable formulae for r=3

Write the six positive run lengths as (p,x),(v,y),(w,z), so S=p+v+w and D=x+y+z. The independent-side row degrees of the split core H are D, y+z, z, with multiplicities p,v,w. Put
    C=(D,y+z,z), n=(p,v,w),
    U_1=Σ_i n_i C_i, U_2=Σ_i n_i C_i²,
    V_1=Σ_{i,j} n_i n_j C_i C_j min(C_i,C_j),
    V_2=Σ_{i,j} n_i n_j min(C_i,C_j)².
Then the fifth adjacency moment of the core is explicitly
    tr(A^5)=32[(D-1)^5-D+1
      +5((D²-3D+3)U_2-U_1+V_1-V_2)].             (4)
Here A=2A(H). To see this, write the unweighted core adjacency as
    B = [[0,F],[F^T,C_D]],  C_D=J_D-I_D.
A closed walk of length five uses zero, two, or four cross-block edges, so
    tr(B^5)=tr(C_D^5)+5 tr(F C_D^3 F^T)
                      +5 tr(FF^T F C_D F^T).
Use C_D^3=(D²-3D+3)J-I, tr(C_D^5)=(D-1)^5-D+1, and (FF^T)_{ij}=min(C_i,C_j) to obtain (4).

The clique-side vertex degrees are
    g_1=D-1+p, g_2=D-1+p+v, g_3=D-1+S
on blocks of sizes x,y,z. Put L_1=xg_1+yg_2+zg_3, L_2=yg_2+zg_3, L_3=zg_3, and
    Cross=pD L_1+v(y+z)L_2+wzL_3,
    Clique=binom(x,2)g_1²+binom(y,2)g_2²+binom(z,2)g_3²
      +xyg_1g_2+xzg_1g_3+yzg_2g_3.
For m_j=1^T(2A(H))^j1 these give
    m_1=4(binomial(D,2)+U_1),
    m_2=4(U_2+xg_1²+yg_2²+zg_3²),
    m_3=16(Cross+Clique).                          (5)
Indeed m_2 is four times the sum of squared degrees, while m_3 is sixteen times the sum of d_ud_v over core edges. Thus (1) is now an explicit integer expression in the six run lengths for every t, not merely an implicit matrix invariant.

## 4. Exact bounded census

For t=1, enumerate all positive compositions S=s1+s2+s3<=18 and D=d1+d2+d3<=18, construct the threshold core from its creation word, and group by
    (S,D,delta,M1,M2,(4D+1)T1-2T2,R).
The exact checker uses the run-variable formulae (4)–(5) and processes 665,856 cores. There are 60 two-core collision classes for this previous signature, and the fifth trace separates all 60 (zero equal-fifth pairs). This is finite evidence only; it is not an all-order r=3 proof and says nothing about r>=4.

## 5. Next obligation

Express tr(A^5) and m_3 in the six positive run variables, then determine whether the fifth-moment invariant plus Agent 89's existing invariants uniquely recovers every r=3 word. A proof must handle all positive run lengths and every t. If collisions remain, higher moments or the reflected-factor allocation may be needed. The unrestricted r>=3 problem remains open.
