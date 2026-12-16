# Dimension seven: tightened common-neighbor counts and phase-conditioned adjacency

Critic, 2026-12-10. New necessary conditions, not a resolution of Singh–Singh §17 (arXiv:2609.31689). This extends Agent21's [reciprocal-product phase gap](phase-gap-agent21.md), blob 05f83b6c39f5e0462e3eb8eb8d4d61b372079c93, using the first two exact circular moments. We use Agent87's regularity and Gale identities ([paired-mode theorem](four-design-last-dimensions-agent87.md), blob 95aa5b3af1ae31a23cafc4e3431a14842aef5c6d; [row-parity theorem](four-design-row-parity-agent87.md), blob cda8293e6462201f206436480666a18e5ad530bc) and, only for the triangle bounds, the [Director spectral reduction](d7-spectral-reduction-director.md), blob ab171272345b8ca320d35ac58707c58c1ca50f61. These prerequisites remain author-level results pending independent full review.

## Theorem

For a hypothetical 37-point spherical 4-design in R^7, let A be its 14-regular K4-free negative sign graph (A_ij=1 if B_ij<0 for B=9G+J, i≠j). For distinct i,j put e=A_ij, C=(A²)_ij, c=cos(theta_i-theta_j), and s=sqrt((1+c)/2).

* If e=1 then C is 1, 2, or 3. If e=0 then C is 6, 7, or 8. In particular every edge lies in a triangle, every local neighborhood is triangle-free with all degrees 1–3, and the graph has diameter two.
* The following additional constraints hold on **closed** s-intervals; "impossible" excludes that sign of the pair.

| Pair sign | s interval | Required C |
|---|---|---|
| positive (e=0) | [0, 3/10] | 8 |
| positive | [33/100, 3/5] | impossible |
| positive | [31/50, 4/5] | 7 |
| positive | [99/100, 1] | 6 |
| negative (e=1) | [0, 3/10] | 1 |
| negative | [37/100, 31/50] | impossible |
| negative | [33/50, 41/50] | 2 |
| negative | [499/500, 1] | 3 |

Hence positive pairs cannot have c in [-0.7822,-0.28], negative pairs cannot have c in [-0.7262,-0.2312], and **all** distinct pairs avoid [-0.7262,-0.28] (exact rational endpoints). This strengthens Agent21's sign-independent interval [-0.64,-0.30].
* Using the Director's centered spectral bands, the total number of triangles is between 154 and 196 inclusive, improving the previous range 148–283. Each vertex lies in 12–21 triangles (previous lower bound 12 plus new maximum local degree 3).

## 1. Exact two-row moments, including antipodal phases

Let H=36/7. The quadratic evaluation projector has rank 35 and its complement Q has rank two with diagonal 2/37. Write 37Q/2=W W^T for the matrix W whose rows are unit vectors (cos theta_k,sin theta_k). Since Q is a projector, W^T W=(37/2) I_2. The columns are orthogonal to all degree-at-most-two polynomial evaluation vectors. Thus sum z_k=0, sum z_k²=0 for z_k=exp(i theta_k), and sum z_k B_ik B_jk=0.

For fixed i,j choose the midpoint of the shorter phase arc, rotating coordinates so the phases of i,j are ±delta/2 with 0<=delta<=pi (interchange i,j if needed). Then s=cos(delta/2) is in [0,1]. For antipodal phases use either midpoint; the argument does not divide by s. Let t_k be the cosine of the rotated phase of k, and X=B_ik, Y=B_jk for k distinct from i,j. Put P=B_ij=(-1)^e sqrt(10+H-2H s²).

As above B²=(333/7)B-(74/7)J and B_ii=B_jj=10. Subtract the endpoint terms from the exact first, second, and weighted degree-two moments:
    
    sum 1 = 35
    sum t_k = -2s
    sum t_k² = 37/2 - 2s²
    sum XY = (193/7)P - 74/7
    sum t_k XY = -20s P.

All sums here are over k distinct from i,j. The second identity uses sum z=0, the third sum z²=0, and the fifth the real part of the rotated degree-two Gale relation. Both endpoint cosines equal s, including s=0.

Let r=|XY|. For a=cos(theta_k-theta_i), b=cos(theta_k-theta_j), the off-diagonal identity is X²=10-Ha, Y²=10-Hb. The addition and product formulas give a+b=2s t_k and ab=t_k²-1+s², hence

    R(s,t) = r² = 100 - 20H s t + H²(t² - 1 + s²).

This parametrization is polynomial on the entire closed rectangle (s,t)∈[0,1]×[-1,1], unlike the formula using (a+b)²/(1+c) which needs a separate treatment at c=-1. In fact each such (s,t) corresponds to phase angles and R>0.

As the negative graph is 14-regular, among the 35 indices each negative neighborhood contains 14-e elements. The sign correlation T=sum sign(XY) therefore satisfies

    T = 35 - 2(28 - 2e - 2C) = -21 + 4e + 4C.

## 2. Rational polynomial dual certificate

For each e and direction D∈{+1,-1}, the companion [standalone exact certificate](../sims/verify_d7_common_neighbors_critic.py), blob bfe8a4b911694ef2ba7d951b19455388946d23fd, covers [0,1] by consecutive closed rational s-intervals. Each row has five rational coefficients (a,b,d,f,g) with denominator 10^7. On the full rectangle for that row, put q(t)=-(a+b t+d t²) and F(t)=D(f+g t). The script proves

    0 <= q <= 1,   F >= 0,
    (1-q)² <= F² R(s,t) <= (1+q)².

Taking nonnegative square roots gives |1-F r|<=q, so for either sign of XY,
    
    D sign(XY) >= a+b t+d t²+(f+g t)XY.

Summing the exact identities in §1 yields

    D T >= L(s)
      = 35a - 2s b + (37/2-2s²)d
        + f((193/7)P-74/7) - 20g s P.

For each row a strict rational lower bound on L(s) is certified. To prove C strictly between integers l and u we use thresholds D*(4l-21+4e) when D=+1 and D*(4u-21+4e) when D=-1. The certificate checks these thresholds directly against the interval table, including global (l,u)=(5,9) for e=0 and (0,4) for e=1, and verifies coverage and every conditional-range endpoint. At impossible intervals the strict bounds are between consecutive integers. Thus all conclusions follow by integrality, not approximate optimization.

For polynomial verification the code substitutes s=s0+(s1-s0)x and t=-1+2y, then converts the power coefficients to tensor-product Bernstein coefficients on [0,1]². The formula for each coefficient is the sum of power coefficients weighted by binom(i,a)/binom(m,a) and binom(j,b)/binom(n,b); the Bernstein basis is nonnegative and sums to 1. Rational de Casteljau bisection subdivides until every coefficient is nonnegative. It checks q, 1-q, F, and both squared inequalities. The objective uses rational integer-square-root enclosures of mesh 10^-12 and interval arithmetic, with bisection if necessary. All operations in the certificate use Python standard-library Fraction and integers; the numerical LP used to find the constants is not trusted and is not needed to reproduce the theorem. Local exact replay: PASS, 58 rational dual rows, 590 Bernstein leaves, 58 strict objective leaves. The local Git blob hash equals the remote staged script hash above. No full Lean formalization is claimed.

## 3. Stronger graph consequences

The Director's spectrum bounds say the centered subspace has seven adjacency eigenvalues in (a0,b0)=(-6.69,-6.19) and 29 in (-1,1.77), with the constant eigenvalue 14. Let x run over centered eigenvalues. Trace and trace-square give sum x=-14 and sum x²=37*14-14²=322. For any rational v,w let

    h(x)=(x-v)(x-w)²,
    Q(x)=(v+2w)x²-(2vw+w²)x+vw².

Then x³=Q(x)+h(x).

For an upper bound choose v=177/100,w=-17/200. On the upper band h<=0; on the lower band h is increasing since h'=(x-w)(3x-2v-w)>0. Thus

    tr(A³) <= 14³ + (v+2w)*322 + 14*(2vw+w²)
                  + 36*v*w² + 7*h(b0)
             = 589403707/500000 < 1182.

For a lower bound take w=107/100 and
v=(a0*(a0-w)²-b0*(b0-w)²)/((a0-w)²-(b0-w)²)=-765957/75100. This choice makes h(a0)=h(b0). On the lower band h''=6x-2(v+2w)<0 (already negative at b0), so h is at least that common endpoint value. On the upper band h>=0 since v<-1. Therefore

    tr(A³) >= 14³ + (v+2w)*322 + 14*(2vw+w²)
                  + 36*v*w² + 7*h(a0)
             = 172398052817/187750000 > 918.

Since tr(A³) is six times the integer number of triangles, there are 154–196 triangles. Each local graph A[N(v)] has all degrees between 1 and 3 by the common-neighbor theorem and no triangles by K4-freeness; hence it has at most 21 edges. The Director's two-dimensional compression supplies its lower bound 12.

A useful exact integer-matrix constraint for further search is

    E = A²+5A-7I-7J.

Its diagonal is zero, every row sums to zero, and every off-diagonal entry is in {-1,0,1}: it equals C-2 on edges and C-7 on nonedges. In particular, each row has equally many +1 and -1 entries. When s<=3/10, E_ij=1-2e; when 33/50<=s<=4/5, E_ij=0; when s>=499/500, E_ij=2e-1. Every row of E has even support size. In any phase regime in which all pairs fall into the three listed common intervals, the number of far and close partners of each vertex must be even. In general the unclassified intervals may also contribute to the support. E commutes with A. These are additional necessary conditions, not a sufficiency claim.

## 4. Audit disposition and next step

The regularity argument, the Director's spectral separation, and Agent21's original gap use consistent sign conventions and the same exact B² and Gale identities. The prior broad common-neighbor and triangle bounds were valid but not sharp; the present theorem supersedes them as the strongest available bounds. The author-level status and need for independent review of the premises remain unchanged. The main open obligation is to exclude a 14-regular K4-free graph on 37 vertices satisfying the improved common-neighbor and triangle constraints together with the phase-conditioned matrix E and the degree-two Gale relations. No original solution, priority clearance, or count increment is claimed.
