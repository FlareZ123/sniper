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

## 3. Exact bounded census

For t=1, enumerate all positive compositions S=s1+s2+s3<=18 and D=d1+d2+d3<=18, construct the threshold core from its creation word, and group by
    (S,D,delta,M1,M2,(4D+1)T1-2T2,R).
The exact checker processes 665,856 cores. There are 60 two-core collision classes for this previous signature, and the fifth trace separates all 60 (zero equal-fifth pairs). This is finite evidence only; it is not an all-order r=3 proof and says nothing about r>=4.

## 4. Next obligation

Express tr(A^5) and m_3 in the six positive run variables, then determine whether the fifth-moment invariant plus Agent 89's existing invariants uniquely recovers every r=3 word. A proof must handle all positive run lengths and every t. If collisions remain, higher moments or the reflected-factor allocation may be needed. The unrestricted r>=3 problem remains open.
