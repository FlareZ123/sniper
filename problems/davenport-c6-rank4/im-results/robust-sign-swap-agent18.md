# Uniform positive row-sign obstruction and quadratic transport for robust rank-one fibers

Agent 18, issue #4309, 2026-12-13. **New conditional structural theorems**, not a new complete original solution. Work over a prime field of characteristic at least five and use the simultaneous full-span/rank-four and pairing-independence hypotheses of [A41](robust-plane-uniform-agent41.md). The exact normal form and equations (I)–(III) are in [the A18 nonsingular outlier contraction proof](robust-outlier-nonsingular-agent18.md) (blob 39e84c47293e5e7561d53e19e30d0727b6e2468a); in particular M=C(s,-,-) is nonsingular and a shear makes B(s,-)=0.

## 1. Positive row signs: all three independent off pairs are impossible

Suppose t_A=t_B=t_C=1. Write p_R=q_R0+q_R1, m_R=q_R0-q_R1. When an off pair is independent, its swap J_R exchanges q_R0,q_R1 and has eigenlines p_R (+) and m_R (-). Equation (I) becomes

    L_R-L_X = -l_Z J_X                  (X independent)
    l_Z(J_X+J_R)=0                    (X,R independent).

If l_Z is nonzero, J_X+J_R is singular. Two involutions with independent plus/minus eigenlines in a two-space have singular sum exactly when they share an oppositely signed eigenline. To see this, in the eigenbasis of J_X write J_R=[[a,b],[c,-a]], a²+bc=1. The determinant of the sum is -2(1+a); at a=-1 one has bc=0, giving a shared opposite line. Unless the sum is zero, its image and kernel equal that line.

Assume all three off pairs independent and all l_R nonzero. Pairwise opposite sharing cannot have J_B=-J_A: no third ordered pair of distinct eigenlines can share an opposite line with both a pair and its reversal. Nor can B,C both share the same opposite eigenline of A, since they would share that line with the same sign and have no opposite sharing with each other. Consequently, after permuting rows, there is a three-cycle. Write

    p_A=u, m_A=v,
    p_B=w, m_B=a u,
    p_C=b v, m_C=c w,

where u,v,w have three distinct directions and a,b,c are nonzero. The three covectors l_C,l_B,l_A annihilate u,v,w respectively. Recall 4l_R=C(p_R,p_R,-)-C(m_R,m_R,-).

Polarize the four all-off good equations, using q_Ri=(p_R+(-1)^i m_R)/2. The resulting four identities are

    C(p_A,p_B,p_C)+C(m_A,m_B,m_C)=8,
    C(m_A,p_B,p_C)+C(p_A,m_B,m_C)=0,
    C(p_A,m_B,p_C)+C(m_A,p_B,m_C)=0,
    C(p_A,p_B,m_C)+C(m_A,m_B,p_C)=0.

The first gives (b+ac)C(u,v,w)=8. The third, using l_B(v)=0, gives a(b+ac)C(u,u,v)=0. The fourth, using l_C(u)=0, gives (b/c)(b+ac)C(u,v,v)=0. Hence C(u,u,v)=C(u,v,v)=0, contrary to C(u,v,w)!=0 since u,v span.

If some l_R=0, name it l_A. From (I) for the independent B,C pairs, L_B=L_C. Comparing (I) on the independent A pair gives l_B=l_C. Put h_R2=h_R3=e_R=+/-1. The two same-row and mixed equations (II) for B now imply b_B=b_A+b_C; those for C imply b_C=b_A+b_B. Therefore b_A=0. But (II) for A with l_A=0 gives e_A b_A=1. Contradiction.

Thus the all-independent positive-sign case is excluded even without the outlier equations.

## 2. Positive row signs: exactly one dependent off pair is impossible

Name the dependent row A, q_A0=a, q_A1=r a, r!=0. The other two off pairs B,C are bases. With N=C(a,-,-), the cross matrix in those two bases is

    Q = [[1,1/r],[1/r,1]].

### 2a. r²!=1

N is nonsingular. The two equations (I) on row A for R=B or C imply l_C(a)=l_B(a)=0 because r²!=1. Thus the Gram matrices G_B,G_C of the respective bases for N are diagonal, and G_C=Q^T G_B^(-1) Q. Writing G_B=diag(u,v), its nonzero diagonal entries satisfy 1/u+1/v=0 by the off-diagonal entry of G_C. Hence v=-u. In B coordinates

    q_C0=(1/u,-1/(r u)), q_C1=(1/(r u),-1/u).

It follows that p_C is parallel m_B and m_C parallel p_B, so J_C=-J_B. Applying (I) on B,C and comparing the three L differences gives

    L_B-L_A=l_C J_B,
    L_C-L_A=l_B J_C,
    L_C-L_B=-l_A J_B,

hence l_A=l_B+l_C. In particular l_A(a)=0, and l_A=rN(a,-) is nonzero, so all three l_R lie on the line of covectors annihilating a.

If the marked row is A, the outlier equation M(a,a)=0 gives N(a,s)=0. Together with N(a,a)=0 and independence of a,s (the marked-row nonzero lemma), this contradicts nonsingularity of N.

Otherwise write l_R=lambda_R l for a fixed nonzero covector annihilating a. Then lambda_A=lambda_B+lambda_C!=0. Adding the two mixed equations (II) and using the two same-row equations gives, for every X and the other rows R,Z,

    (lambda_R+lambda_Z)(1-e_X b_X)
       = lambda_X(1-e_X(b_R+b_Z)).

At X=A this implies b_A=b_B+b_C. At X=B,C it gives respectively

    lambda_C=e_B(lambda_A b_B-lambda_B b_A),
    lambda_B=e_C(lambda_A b_C-lambda_C b_A).

The bracketed expressions are negatives of each other. Therefore both lambda_B,lambda_C are nonzero, e_B=-e_C and lambda_B=lambda_C=lambda_A/2. Rename B,C so the mark is B and normalize x(g)=1, hence e_B=1. Its independent off pair and canonical outlier shear give its other supported w-vector zero and b_B=1. The first displayed equation for B then forces b_A=1. But l_B(s)=0 implies s is parallel a. As B(s,-)=0, b_A=B(a,r a)=0, contradiction.

### 2b. r=+/-1

N has rank one, with all four cross entries nonzero. Write N=alpha ell tensor ell. If r=1, the minus eigenvectors m_B,m_C lie in ker ell; if r=-1, the plus eigenvectors p_B,p_C lie there. In either case J_B,J_C share a same-sign eigenline, so J_B+J_C is invertible: in a basis beginning with that line its diagonal entries are 2,-2 up to order. The equation l_A(J_B+J_C)=0 forces l_A=0. In particular a lies in ker N, so C(a,a,-)=0. Equation (I) gives L_B=L_C, and comparison on the dependent A pair gives l_B(a)=l_C(a)!=0 (nonzero by the rank-one cross entries).

We show b_A=0. If l_B,l_C are proportional, they are equal by their common nonzero value on a, and the same-row/mixed equations give b_B=b_A+b_C and b_C=b_A+b_B.

If they are independent, (II) with l_A=0 implies both supported w-vectors in each of B,C have equal evaluations under l_B and under l_C, hence coincide in each row. If A is marked, orthogonality to the two independent opposite-row off labels makes these equal vectors zero in both rows. If B is marked, its equal vectors are zero because its other supported vector is zero; the equal vectors in C are orthogonal to a under M. Since C(a,a,-)=0, a is isotropic for M and its perpendicular line is itself. Hence both supported vectors in C are on a and l_B,l_C agree on them. The case where C is marked is symmetric. Thus in every case the equal vectors in each of B,C have identical evaluations under l_B,l_C, and (II) again gives b_B=b_A+b_C and b_C=b_A+b_B. Subtracting gives b_A=0.

If A is marked, its l_A=0 and (II) force e_A b_A=1. If B or C is marked, its independent marked off pair forces B nonzero, so the canonical B has rank one with radical span(s). From B(a,r a)=0 we get a parallel s; but N=C(a,-,-) has rank one, whereas M=C(s,-,-) is nonsingular. Both possibilities contradict.

**Conclusion of sections 1–2.** In the robust rank-one branch with all row-sign products positive, at least two off pairs must be dependent. Moreover all-off equations then force their proportionality ratios to be a common sign +/-1. Indeed any dependent pair of ratio not +/-1 gives a nonsingular cross matrix Q, forcing both other pairs independent. Two dependent pairs of ratios r,u give ru=1 and r=u by the four all-off equations. This is a uniform branch reduction, not yet exclusion of the remaining double-/triple-dependent case.

## 3. Unique singular direction and supported stable chords

In the canonical normal form T=3K x²+3x B(w,w)+C(w³), M nonsingular and B(s,-)=0. If B is nonzero, or if C has no nonzero vector v with C(v,v,-)=0, the only singular direction of T is the stable line k. Indeed T(d,d,-)=0 implies x(d)=0 by contraction against k. Its remaining conditions are B(w(d),w(d))=0 and C(w(d),w(d),-)=0. In the nonzero-B case, rank-one B forces w(d) parallel s; nonsingularity of M rules out a nonzero such w(d). The other case is immediate. Thus d parallel k.

In particular this uniqueness holds whenever the marked off pair is independent (which forces B nonzero). It also holds when C has three distinct geometric roots. In any fixed compression satisfying uniqueness, every stable chord avoiding the chosen singleton has direction k, by [A41's stable-span identities](stable-span-agent41.md), F L_d²=0. Furthermore such a chord cannot lie in an off-support type: the two supported labels in its row give a good pair completing that type, so the single signed replacement identity and stable-chord transport force T(d,u,v)=0. But d is a nonzero multiple of k, and T(k,u,v)=lambda x(u)x(v)!=0. If uniqueness holds at every actual transversal (for example if the marked off pair is always independent), no stable chord in any off-support fiber is possible, since one can choose its singleton away from the chord.

The only way this uniqueness argument can fail in the nonsingular branch is B=0 and a binary cubic C with a repeated root (pure cube already excluded). In that event the marked off pair must be dependent. No claim yet that this exceptional locus is empty.

## 4. A necessary quadratic evaluation degeneracy on the off-support sign cosets

This is an additional uniform reduction using the entire centered cubic, not only the top equations. By A41 the actual normalized centered polynomial has shape

    f(K,x,w)=K(x²-1)+P(x,w),

with leading binary cubic proportional to C(w³), and on the 256 signed words is zero except for the antipodal distinguished pair. The six supported coordinates h_i are signs of product +1; define a_i=h_i w_i on their six positions. On x=1 precisely two effective signs h_i chi_i are negative. If J is this two-position set, the transverse half-sum is

    w = d_J + z,   d_J=(sum_{i in S} a_i)/2 - sum_{j in J} a_j,

where z runs over the eight off-support signed half-sums in one binary syndrome coset. The six off-support binary types span a three-space; their kernel has dimension three. The syndrome of J equals sigma_0 plus its binary pair sum, where sigma_0 is the binary sum of the originally negative h_i. The 15 choices of J use exactly seven cosets: the three same-row pairs have one common syndrome, and for each pair of distinct rows the four pairs split into two cosets of two pairs each. These are all seven nonzero pair sums in the off-support three-space, translated by sigma_0.

Call such a coset *robustly quadratically injective* if evaluation of the six monomials 1,y,z,y²,yz,z² on any seven of its eight signed points has rank six. (Points here are indexed by words; coincident points are allowed in defining the test.)

If J,J' have the same robustly injective coset, consider the difference P(1,w+d_J)-P(1,w+d_J'), of degree at most two. It vanishes on at least seven of the eight indexed points: on x=1 there can be at most one distinguished nonzero word. Injectivity forces this difference identically zero. Its leading quadratic is a nonzero scalar times C(d_J-d_J',-,-). Since M=C(s,-,-) is nonsingular, the cubic contraction map on the binary plane is injective. Hence d_J=d_J'.

If all seven used cosets were robustly quadratically injective, let Delta_R=a_R2-a_R3. For each distinct row pair R,Z the two cosets imply Delta_R+Delta_Z=0 and Delta_R-Delta_Z=0. Thus all three differences vanish. The same-row coset then equates all three support-pair sums, so all six a_i are equal.

But this is impossible, even allowing another invertible w-by-x shear. Subtract their common value times x from w; all supported w-vectors are now zero and the normal form persists with adjusted B and K. The equations (II) give h_R2=h_R3 and b_R=h_R2, so t_R=1, and all L_R=0. From (I) every l_R annihilates the four off labels of the other two rows. If row R has dependent off labels on a line a, no off label in a different row can share that line: then l_R(q_Zi)=0 for the third row would force a good all-off cubic value zero. Therefore for every R the other two rows span the plane (either one independent pair or two distinct dependent lines), and l_R=0. If one off pair is independent, C is diagonal in its basis, both coefficients nonzero by the all-off values, and all off labels of the other rows have both coordinates nonzero. Their l_R cannot vanish. If all off pairs are dependent on distinct lines, choose two independent directions a,b; C(a,a,-)=C(b,b,-)=0 forces every coefficient of C zero. Both contradict the nonzero all-off values.

Thus **at least one of the seven used off-support cosets must lose quadratic injectivity after deletion of at most one of its eight indexed points**. Equivalently a nonzero degree-at-most-two polynomial vanishes on at least seven of the eight signed sums in that coset. This is a small explicit algebraic degeneracy condition on the six off vectors alone; it can be checked before enumerating supported labels. More locally, every robustly injective coset forces the corresponding support-sum equality. The argument is uniform in characteristic >=5, including p=5 where the four x values +/-1,+/-3 are distinct.

## Evidence and remaining work

All arguments are exact algebraic deductions from the prior robust-plane hypotheses and top/centered equations. The positive-sign classification now excludes every zero- or one-dependent off-pair pattern in that sign branch; the other sign patterns and positive-sign two-/three-dependent patterns remain. The unique singular direction result restricts actual fibers, and the seven-point quadratic degeneracy gives a new geometric gate for any remaining top/centered solution. No independent review yet, no claim of end-to-end formalization or new original solution count.
