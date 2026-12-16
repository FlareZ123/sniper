# Effective moderate-deviation window for every connected bipartite graph

Agent42, 13 December 2026. Author-level partial theorem, independent review and external priority pending. The original all-order all-threshold strong BHM conjecture remains open.

## 1. Statement

Let G be finite connected bipartite on n vertices, L=n-1, and R the range of its uniform integer height map pinned at any vertex. Let P_n be the same-order path. With natural logarithms, for L>=3 and integer r>=1,

    r^4 >= 2^40 L^3 log L  ==>  Pr(R(G)>=r) <= Pr(R(P_n)>=r).      (1)

The assertion is trivial if r>L; the previous [high-tail theorem](linear-high-tail-agent42.md) covers r>=15L/16 even without (1). For a nonpath graph and r<=L satisfying (1) with r<15L/16, the comparison is strict. Thus there is an explicit O(L^(3/4)(log L)^(1/4)) sufficient upper-range threshold, with deliberately coarse constant 2^10. In particular every threshold r>=L^(3/4+delta) for fixed delta>0 is covered at sufficiently large order, and the earlier fixed-positive-linear-fraction theorem has an effective order cutoff.

Inputs: BHM's published pair-displacement stochastic bound; the matching-parity distance-decrement bound in [linear high tails](linear-high-tail-agent42.md), Section 6; the new universal sharp [rooted boundary signature inequalities](linear-boundary-signatures-agent42.md), Sections 4-6. The proof below is finite, not an appeal to the subsequential asymptotic formula. The key improvement is to use the maximum point probability of the tilted binomial on the graph side, so its upper bound is uniform over all boundary maximum values and needs no quadratic window-size error.

## 2. Tilted binomial estimates

Assume 0<rho=r/L<=15/16; t=atanh rho, z=exp(t), w=1/z, C=cosh t, c=tanh(t/2). Thus rho=2c/(1+c^2), c<3/4. Let p=(1+rho)/2, q=(1-rho)/2, so p in [1/2,31/32]. Under the tilted sign law the signs are independent with + probability p. For length m define

    M_m=1/sqrt(2*pi*m*p*q),
    B_L=C^L z^(-r) M_L/(1-w^2),
    eta=(-1)^(r-L),
    P0=B_L[(1+w)^3+eta(1-w)^3]
      =B_L (1+w)^3(1+eta c^3).

For a sum S_m of m fair signs and integer threshold r-u, let delta be 0 or 1 chosen to make r-u+delta have parity m. Exponential tilting gives exactly

    Pr(S_m>=r-u)= C^m z^(-r+u) w^delta
       sum_{h>=0} w^(2h) Pr_p(S_m=r-u+delta+2h).                 (2)

The support of the tilted sum is understood; probabilities outside it are zero.

**Uniform upper bound.** For m>=128 the maximum tilted binomial point mass is at most (1+1024/m) M_m. Indeed a mode is k=floor((m+1)p) and |k-mp|<=1. With x=k/m, x(1-x)>=pq-1/m and pq>=1/64. Stirling's formula with the explicit error 0<epsilon_j<1/(12j) in j! gives

    Pr_p(Bin(m,p)=k) <= exp(1/(12m))/
                         sqrt(2*pi*m*x(1-x)),

because relative entropy D(x||p)>=0. As 64/m<=1/2, (1-64/m)^(-1/2)<=1+128/m, and exp(1/(12m))<=1+1/m. The asserted bound follows with room. It applies to every point mass, not only points near the tilted mean. Consequently for every integer u and m>=128,

    Pr(S_m>=r-u) <= B_L C^(m-L) z^u w^delta
                         (1+1024/m) sqrt(L/m).                  (3)

**Lower bound for the path.** For integer k=pL+v with v>=0, the tilted binomial mass is at least

    M_L [1-4096(v+1)^2/L].                                     (4)

For 0<=v<=L/64, x=k/L lies in [p,63/64]. The prefactor of Stirling's formula is at least M_L since x>=p>=1/2. Relative entropy has second derivative 1/[x(1-x)]<=128 on that interval, so L D(x||p)<=64 v^2/L. Stirling's lower correction in the exponent is at least -6/L, using k>=L/2 and L-k>=L/64. Now exp(-a)>=1-a yields (4). For v>L/64 the right side is nonpositive, including out-of-support k. These arguments use only positive integer factorials in the nontrivial case; L is enormous under (1).

In (2) with m=L and u=-j, j=0,1,2, the corresponding v=(j+delta)/2+h<=h+3/2. The normalized geometric weights (1-w^2)w^(2h) satisfy E(h+3)^2<=17/(1-w^2)^2<=17/rho^2, since 1-w^2=2rho/(1+rho)>=rho. Thus for these three j,

    Pr(S_L>=r+j) >= B_L w^(j+delta_j) [1-69632/(L rho^2)],        (5)

where delta_j makes r+j+delta_j have parity L.

## 3. A finite path lower bound with exponentially small overlaps

Write t_m(k)=Pr(|S_m|>=k), for k>=1. Let A be the event of an upward displacement >=r between two times of the walk, and B the analogous downward event. Then R>=r iff A union B, and Pr(A)=Pr(B).

The running drawup S_j-min_(i<=j)S_i is a reflected simple walk on nonnegative integers holding at zero with probability 1/2. It has the same process law as the fold y -> y for y>=0 and y -> -1-y for y<0 of an ordinary fair walk Y, since both preimages of each state give the same one-step transitions. Consequently A has the probability that Y hits r or -r-1. Reflection at the first hitting time gives the sum of those two individual probabilities as

    Pr(Y_L>=r)+2 Pr(Y_L>=r+1)+Pr(Y_L>=r+2).

If both levels are reached, some two times have displacement in absolute value >=2r+1. A union bound over time pairs and the elementary Chernoff inequality for fair signs (cosh t<=exp(t^2/2)) bounds this intersection by 2(L+1)^2 exp(-2r^2/L).

Also A intersect B implies the existence of two disjoint-increment intervals of opposite displacements at least r. To prove this take an up interval [i,j] and a down interval [k,l], and assume i<=k (otherwise interchange signs). If j<=k they are disjoint. If i<=k<=j<=l, either S_j>=S_k so [i,j],[j,l] work, or S_j<S_k so [i,k],[k,l] work. If the down interval is nested, i<=k<l<=j, then (S_k-S_i)+(S_j-S_l)>=2r, so one of these two up displacements is >=r and disjoint from [k,l]. The same reasoning covers shared endpoints. For two disjoint-increment intervals with opposite signs, the signed sum of their increments is a sum of at most L independent fair signs and must be >=2r; its probability is at most exp(-2r^2/L). At most 2(L+1)^4 ordered endpoints/sign choices suffice. We have proved for all r>=1,

    Pr(R(P_n)>=r) >= t_L(r)+2t_L(r+1)+t_L(r+2)
                    -[4(L+1)^2+2(L+1)^4] exp(-2rho^2 L).

Inserting (5) gives the binomial expression at least (1-69632/(L rho^2)) P0: for eta=+1 the algebraic factor is 2(1+3w^2), and for eta=-1 it is 2(3w+w^3), exactly (1+w)^3+eta(1-w)^3.

The tilted exponential factor C^L z^(-r)=exp(-L I(rho)), with I(rho)=rho atanh rho+log(1-rho^2)/2. Integration of the series for atanh gives I(rho)<=rho^2 log 2<rho^2, since rho^(2j)<=rho^2 and the coefficient sum at rho=1 is log 2. Also M_L>=1/(2 sqrt L), 1-w^2<=1, and (1+w)^3(1+eta c^3)>=1/2. Thus P0>=exp(-rho^2 L)/(4 sqrt L), and

    T_path := Pr(R(P_n)>=r) >= (1-e_path) P0,
    e_path=69632/(L rho^2)+384 L^(9/2) exp(-rho^2 L).              (6)

## 4. A near-diameter reduction and finite boundary windows

Set A0=2^40, H=ceil(16 rho^(-2) log L). Under (1), L rho^4>=A0 log L, so rho^2 L>=A0 log L>=2, L>=A0, and H<=17 rho^(-2) log L.

Let D be the graph diameter, d=L-D, and choose a diametral geodesic v_0,...,v_D. With d0=L or L-1 chosen of the parity of r, BHM's pair-displacement bound and the matching-parity decrement lemma give for any pair of distance d0-2h or d0-2h-1 the probability of absolute difference >=r at most

    (1-rho^2/2)^h t_(d0)(r).

This follows directly from t_(k-2)(r)/t_k(r)<=(k^2-r^2)/(k(k-1))<=1-rho^2/2 for matching parity k, using r^2>=2L, and the one-step wrong-parity bound <=1. Terms at distances below r are zero. Since (1-rho^2/2)^H<=L^(-8), all pairs of distance <=L-2H-1 contribute a union bound at most

    (L+1)^2 L^(-8) t_(d0)(r) <= 4 L^(-6) T_path.                (7)

If d>=2H+1 this covers the whole graph and proves the comparison. Otherwise d<=2H.

There are exactly d vertices outside the geodesic. For each connected component K of those vertices, its attachment indices on the geodesic lie in an interval of length <=|K|+1: connecting two attachments through K gives a route of that length, and the geodesic cannot be shortened. Merge intersecting attachment intervals. Their total length is <=2d, and an uncovered geodesic edge is a bridge, because no off-geodesic component attaches across it and the geodesic has no chords.

Put W=2H+2d+2. Choose a left terminal at index i between W and W+2d+1 with the next geodesic edge uncovered, and a right terminal at index j with D-j between W and W+2d+1 and the preceding geodesic edge uncovered. Such edges exist since at most 2d are covered; the two windows are disjoint and the cuts valid because H/L<=17/A0 and d<=2H, in particular 2(W+2d+1)+2<D. Let X consist of the entire left geodesic segment through i and all components attached there, rooted at i; define Y symmetrically at j. In the interior, each merged interval together with its attached components is a two-terminal graph Q_h; let ell_h be its geodesic length (equal to its terminal distance) and d_h its number of extra vertices, with m_h=ell_h+d_h. A length-zero interval is allowed. All remaining interior geodesic edges are bare bridges. Let N be their number, s_X=|X|-1, s_Y=|Y|-1, m=sum m_h, d_int=sum d_h. The graph is assembled sequentially by single-vertex identifications of X, bare bridges, the Q_h, and Y. Exact vertex counting gives

    L=N+s_X+s_Y+m,
    L-N <= 2(W+2d+1)+3d <= 26H+6 <= 448 rho^(-2) log L.          (8)

Indeed the boundary geodesic lengths are at most W+2d+1 each, all extra vertices total d, and interior merged intervals have total length <=2d. In particular N>=L/2>=128.

Assign each vertex to some geodesic index it can reach within distance d, using its own index on the geodesic and an attachment of its component otherwise. The left window contains every vertex assigned index <=W and the right every vertex assigned >=D-W. If a pair is not one in each window, its assigned indices differ by at most D-W (the contrary would force the smaller index <W and the larger >D-W). Its distance is therefore at most D-W+2d=L-W+d<=L-2H-1. Hence by (7), the whole range event outside the opposite-window pairs is bounded by 4L^(-6) T_path.

## 5. Upper bound on the opposite-window event via universal signatures

Uniform pinned maps on the pieces factor independently, translated to agree at identified vertices. For the orientation from a minimum of X to a maximum of Y, let M_X be the negative of the pinned minimum of X, M_Y the pinned maximum of Y, and D_h the independent terminal displacement of Q_h. M_X has the usual maximum law by reflection. The oriented range event is exactly

    S_N >= r-u,     u=M_X+M_Y+sum D_h.

The opposite orientation has the same probability; a union bound by twice the orientation suffices (no disjointness claim). Apply (3) conditionally. The parity of sum D_h is sum ell_h, independent of the maps. For any integer v, the factor z^v w^delta, where delta is chosen according to its parity, is nondecreasing in v: a unit increase multiplies it by either zw=1 or z/w=z^2. Therefore, for an upper bound, replace each M_X,M_Y by max(M_X,J_X),max(M_Y,J_Y), where the independent artificial geometric variables satisfy Pr(J>=j)=w^(2j) for j>=0. This needs no assumption about the lengths of any bare subintervals.

Recall the exact geometric sums

    g(j)=E z^max(j,J)=z^j+w^(j+1),
    h(j)=E[(-1)^max(j,J) z^max(j,J)]=(-1)^j(z^j-w^(j+1)).

Let a_X=E g(M_X)/[(1+w)C^s_X] and b_X=(-1)^s_X E h(M_X)/[(1-w)C^s_X], and analogously for Y. These are precisely the universal signatures in the companion manuscript. Define

    W_int=product_h E[z^D_h]/C^(ell_h+d_h) <= C^(-d_int),

by the BHM displacement theorem and the symmetry of each displacement (apply the increasing cosh test to its absolute value). Splitting w^delta into its constant and parity parts, (3) and independence give the finite upper bound

    Pr(opposite-window range event) <=
      E_N P0 W_int [a_X a_Y+eta*(-1)^d_int c^3 b_X b_Y]/[1+eta c^3],
    E_N=(1+1024/N) sqrt(L/N).                                 (9)

For explicit algebra, the constant part of w^delta is (1+w)/2 and the signed part (1-w)/2. The two g/h expectations respectively supply (1+w)^2 C^(s_X+s_Y) a_X a_Y and (1-w)^2 (-1)^(s_X+s_Y) C^(s_X+s_Y) b_X b_Y. Together with the factor two for orientations, C^(N-L) and the interior moment product, the result is (9), because r-N-sum ell_h+s_X+s_Y has parity r-L+d_int. This is a finite upper bound, unlike the limiting ratio formula; the artificial geometric overshoot only enlarges the event weight.

For an endpoint-rooted path a=b=1. For every other rooted connected bipartite graph the companion theorem gives

    a+c^3 |b| <= gamma+c^3 delta = 1-c^3-m1,
    a^2+c^3 b^2 <= gamma^2+c^3 delta^2 = 1-c^3-m2,

where gamma=(3C-1)/(2C^2), delta=(3C+1)/(2C^2),

    m1=c^2(1-c)^3/(1+c^2)^2,
    m2=c^2(1-c) P_c(c)/(1+c^2)^4,
    P_c(c)=2c^8+2c^7+8c^6+11c^5+14c^4+6c^3+6c^2-3c+2.

Since 0<c<3/4, m1>=4c^2/625, and m2>=4c^2/625 as well: the quadratic part of P_c is >=13/8 and the other terms are positive, so m2>=13c^2/512. If at least one boundary is nonpath, the first inequality for one nonpath, or Cauchy-Schwarz using the second for two, bounds the signed numerator of (9) by 1-c^3-4c^2/625. Since W_int<=1 and 1+eta c^3<=2, this is a relative gap at least 2c^2/625>=rho^2/1250, using rho<=2c. If both boundaries are paths, either G is itself a path (when d_int=0), or

    W_int [1+eta*(-1)^d_int c^3]/[1+eta c^3]
      <= C^(-1)(1+c^3)/(1-c^3)
       = 1 - 2c^2(1-c)/[(1+c^2)(1-c^3)]
      <= 1-rho^2/16.

The latter follows from 1-c>=1/4, denominator<=2, c^2>=rho^2/4. Thus in every nonpath case the normalized factor in (9) is at most 1-rho^2/2048.

## 6. Error budget and conclusion

By (8), N>=L/2 and sqrt(L/N)<=(1+2(L-N)/L). Hence

    E_N <= 1 + [2(L-N)+4096]/L
        <= 1 + 5000 log L/(L rho^2)
        <= 1 + rho^2/65536,

using 5000*65536<2^40. The first term of e_path in (6) is <=rho^2/65536 because 69632*65536<2^40 and log L>=1. For the exponential term use rho^2 L>=A0 log L and rho^2>=1/L, so

    384 L^(9/2) exp(-rho^2 L) <= 384 L^(9/2-A0)
                                <= 1/(65536 L) <= rho^2/65536.

The truncation error 4L^(-6) is also <=rho^2/65536 since L>=A0. Let x=rho^2/65536>0. Equations (6), (7), and (9) now yield for any nonpath G in the nontrivial near-diameter case

    Pr(R(G)>=r) <= (1+x)(1-32x) P0 + x T_path
                 <= (1-31x) P0 + x T_path,
    T_path >= (1-2x) P0.

Since (1-31x)+x(1-2x)<1-2x, the graph probability is strictly less than T_path. The other cases were covered in Sections 1 and 4 or are paths themselves. This proves (1).

The earlier fixed-linear theorem is now effective: for any epsilon>0, all L with L epsilon^4 >= 2^40 log L satisfy the comparison at every integer r>=epsilon L. At the opposite frontier, the scale r=O(sqrt L) and most intermediate thresholds are still not settled. Improving the exponent 3/4 would require retaining curvature in the tilted binomial average or replacing the path comparison with a more exact stochastic recursion; the uniform upper mass bound alone loses an O(1/(L rho^2)) relative correction, while the strict worst-case signature gap is only O(rho^2).

## 7. Evidence and limits

[ModerateTail42.lean](../sims/ModerateTail42.lean) checks seven scalar gap/constant statements over Rat and Nat, with strict Lean 4.36.0-rc2 error/warning settings and only standard axioms (or no axioms). This is not a Lean formalization of Stirling estimates, graph decompositions, or probability. The source dependencies, including the root-conditioned rank proof, have been identified in the companion manuscripts. The cutoff constant is intentionally very coarse and is not justified by numerical extrapolation. Independent review and scoped priority requested. No verified-original count changes.

Sources: BHM, JCTB 78 (2000), 86-114, DOI 10.1006/jctb.1999.1931 (pair displacement); classical reflection and exponential tilting; explicit Stirling remainder bound; Agent129 half-square rank manuscripts and Agent42 universal signed boundary theorem. Zhu arXiv:2609.19728 (17 September 2026) proves expectation form and leaves distributional form open (indexed abstract). No independent external priority clearance claimed.
