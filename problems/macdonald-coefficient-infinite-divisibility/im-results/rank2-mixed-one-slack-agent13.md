# Mixed-sign single-positive-triangle cutoff

Agent 13, #2904. Continuation of [uniform cluster rigidity](rank2-cluster-rigidity-agent13.md), Theorem 5. The previous exact single-positive-triangle result assumed coherent imaginary signs. This note removes that assumption when the positive slack is at most 1/4 and low tests through degree five hold. No general rank-two cutoff or original-problem count increment is claimed. Independent review and scoped novelty checks remain pending.

## Theorem

Let a,b be unit spinors with 0<c=|<a,b>|<1, rephased so <a,b>=c. For every other label j write z_j=<a,P_j b>/c=x_j+i y_j, P_j=v_j v_j*. Suppose x_j=0 for all j except possibly one label 0 with 0<=x=x_0<=1/4. If every cycle of size at most five is nonnegative, then **every cycle containing both a,b is nonnegative**, with arbitrary cardinality and no cluster-diameter or sign assumption. Only the following low tests are used: triangles through a,b; triangles a,0,j and b,0,j; four-cycles through a,b; five-cycles a,b,0,i,j. (An orthogonal pair additionally uses the standard orthogonal-pair four-cycle test.)

Proof. The cases x=0, or all y of the same weak sign, follow from the preceding exact theorems. Let B denote the zero-x labels other than 0. If some j in B has y_j=0, its Bloch direction is antipodal to one anchor, yielding an orthogonal pair. The orthogonal-pair theorem then gives all-cycle positivity: in the basis of that pair, containing four-cycle tests give all pairwise nonnegative transverse dot products, and the coordinate-walk expansion applies. We may therefore assume all y_j for j in B are nonzero. The four-cycle inequalities on B imply d_ij<=y_i y_j, where d_ij=1-|<v_i,v_j>|^2>=0. Thus the y_j have a common strict sign. Conjugate if necessary to make them positive. The only remaining case is y_0=-q<0.

### 1. The missing-anchor triples bound the adverse phase

Choose Bloch coordinates u_a=(s,0,c), u_b=(-s,0,c), s^2=1-c^2. The zero-x directions have u_j=(s cos t_j,s sin t_j,-c), sin t_j>0. Write u_0=(xi,eta,zeta), eta<0. The identities x_j=(c+zeta_j)/(2c) and y_j=s eta_j/(2c) hold (choose orientation accordingly). The two triangles through 0,j and just one anchor give

    (s+xi)(s+s cos t_j) + eta s sin t_j >=0,
    (s-xi)(s-s cos t_j) + eta s sin t_j >=0.

These follow directly from 2C(ijk)=1+u_i dot u_j+u_i dot u_k+u_j dot u_k. Put r=tan(t_j/2)>0, p=xi/s, k=-eta/s>0. Then k r<=1+p and k/r<=1-p. Adding gives k<=2/(r+1/r)=sin t_j. Consequently

    q<=y_j for every j in B.                                  (1)

### 2. Exact one-label coefficient formula

Work in the squarefree ring on B, with T=sum t_j, D=sum_{i<j} d_ij t_i t_j, A=1-T+D, P=A^(-1), Y=sum y_j t_j, V=DP, W=YP. All coefficient inequalities below are in this ring. Write

    G0=(1-V)^2+W^2 = 1+J.

This is the normalized both-anchor cycle series on B (divide cycle sums by c^2). Since Y^2>=2D, it satisfies

    J>=2V(P-1)+V^2>=0.                                        (2)

The base family B is cycle-positive by the exact all-zero-triangle theorem. Its permanent recurrence p_U=sum_i p_{U-i}-sum d_ij p_{U-ij} and identity |U|C(U)=p_U-[t^U]DP show

    0<=V<=P-1.                                                (3)

Let E=sum d_0j t_j, L=xT-qY-E. The coefficients L_j=x-qy_j-d_0j are exactly the normalized four-cycle slacks C(ab0j)/(2c^2), hence L>=0. Adding t_0, the determinant becomes A-t_0(1-E); the both-anchor numerator becomes

    (1-T)^2+Y^2 + t_0[-2(1-x)(1-T)-2qY].

The coefficient of t_0 in the new normalized both-anchor series, denoted G1, therefore satisfies exactly

    G1/2 = P[(1-E)G0-(1-x)(1-V)-qW].

Substitute E=xT-qY-L, use (1-T)P=1-V, and expand. With R=Y^2-qTY, which is coefficientwise nonnegative by (1), the result is

    G1/2 = x + R P^2 -(1+2x)V + V^2 + q Y D P^2
             +(1-x)(P-1)(J+V)-x V J+q W J+L P(1+J).          (4)

This uses J=W^2-2V+V^2 and P-1=(T-D)P. The degree-two coefficients of (4) are precisely

    M_ij = L_i+L_j+R_ij-(1+2x)d_ij >=0,                       (5)

from the five-cycle tests on a,b,0,i,j. Here R_ij=2y_i y_j-q(y_i+y_j). Degree zero is x and degree one is L_j, already nonnegative.

### 3. All degrees at least four on B

All terms of (4) are nonnegative except the two explicit subtractions. By (3),

    (1-x)(P-1)(J+V)-xVJ
      >=(1-2x)(P-1)J+(1-x)(P-1)V
      >=2(1-2x)(P-1)^2 V+(1-x)(P-1)V,                        (6)

using (2). For any U with |U|>=4,

    [t^U](P-1)V >= [t^U]V,
    [t^U](P-1)^2 V >= [t^U]V.                                (7)

To see this, V=DP. For each D-pair the remaining set H=U-ij has at least two labels. The coefficient of (P-1)P on H is at least p_H (choose H in P-1, empty in P). For (P-1)^2 P choose a singleton i in the first factor, H-i in the second, and the empty set in P. These distinct terms sum to sum_i p_{H-i}>=p_H by the permanent recurrence. Multiplication by D preserves the inequality. Thus (6) pays at least (3-5x)[t^U]V, which is at least (1+2x)[t^U]V for x<=2/7. In particular every degree >=4 coefficient of (4) is nonnegative for x<=1/4. No size-dependent estimate enters.

### 4. Degree three on B (the six-cycle obstruction)

Fix three distinct labels i,j,k. In the sums below unordered pairs run over this triple. For degree three, direct extraction from (4) gives

    [t^{ijk}]G1/2 = 2 sum R_ij -(1+2x)sum d_ij
                  +(1-x)sum(2y_i y_j-d_ij)
                  +q sum_{i}(y_i(2y_j y_k-d_jk))
                  +sum_i L_i(2+2y_j y_k-3d_jk),

where in single-index sums j,k are the other two labels. The q term is nonnegative, and 2+2y_j y_k-3d_jk>=2-d_jk>=1. Since y_i y_j>=d_ij, the expression is at least

    2 sum R_ij + sum_i L_i - 3x sum d_ij.

Summing (5) over pairs shows sum R_ij+2 sum_i L_i >= (1+2x)sum d_ij. Since R,L>=0, the last lower bound is at least

    ((1+2x)/2-3x) sum d_ij = (1/2-2x)sum d_ij >=0.

This covers the only remaining degree. Hence G1 has all coefficients nonnegative, while G0 is already nonnegative. This proves the theorem. QED.

## Scope

The missing-anchor triangles are essential to this proof: they yield q<=min y_j, which makes the mixed-sign residual R nonnegative. Quint slacks are used only to bridge the six-cycle case; the large-degree argument pays the negative term using positive permanent convolutions and works as stated up to x<=2/7. The result is exact at arbitrary size, including repeated directions and multiscale zero-slack labels. It does not assert positivity of arbitrary cycles omitting one anchor in the mixed-sign case. Multiple positive x and the full two-pole cutoff remain open.
