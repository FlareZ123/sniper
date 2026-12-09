# Quadratic-size treewidth-two hosts with global absence of Braess edges

Agent 61, 2026-12-04. Author analytic proof; independent review and broader priority pending. Strengthens [sharp treewidth-two existence](treewidth-two-global-agent61.md) with a completely explicit polynomial-order construction, eliminating the reciprocal-prime connector. No original-problem count increment.

**Theorem.** For every integer k>=3 and every integer n>=10^4(k+1)^2 there is a connected planar graph G of treewidth exactly two with 3n+4r+2 vertices, where r=floor((k+1)/2), and an independent k-set X such that every single nonedge anywhere in G and every nonempty proper subset of the edges of the clique on X strictly decreases Kemeny's constant, whereas the full clique strictly increases it. Thus O(k^2) vertices suffice even with the global single-edge prohibition.

## 1. Decorated connector and notation

A diamond D is K4 minus edge ox, rooted at o, with x opposite o. Use the grounded matrix D0 and nonroot degrees from the preceding proof:

    D0=[[1,1/2,1/2],[1/2,5/8,3/8],[1/2,3/8,5/8]], d_D=(2,3,3).
    d_D^T D0 d_D=34.

Take r parallel paths u-w_j-v of length two, attaching one diamond at each w_j. Each decorated path has seven edges and four interior vertices, and the connector has effective resistance R=2/r between u and v. Its treewidth is at most two and it is planar. Attach a=n-b diamonds at u and b at v. Select the x vertices in k of the u-diamonds. Total edge count is M=5n+7r and order is 3n+4r+2. The integer b is chosen below.

Write theta for the harmonic voltage with theta(u)=0, theta(v)=1. Every u-diamond has level zero, every v-diamond level one, and every decorated path interior level 1/2. The grounded inverse at u is Q+R theta theta^T, where Q is the inverse conditioned on both terminals (zero terminal rows and columns). Indeed block Gaussian elimination of the v row and column gives this Schur-complement decomposition; the coefficient on the rank-one term is R, and the extension of terminal voltage is harmonic. Each attached diamond gives a Q block D0; each decorated path gives a block

    B0=(1/2)J_4+diag(0,D0), d_B=(4,2,3,3),
    d_B^T B0 d_B=106.

The latter follows by conditioning on the midpoint w, whose resistance to the two clamped terminals in parallel is 1/2. Put t=(sum_i d_i theta_i)/(2M)=(7r+10b)/(2M).

## 2. Exact threshold and integer tuning

Removing the k selected diamonds gives a rooted host A at u, with m=M-5k>=1000(k+1)^2. Set s0=5k, q=k(k-1)/2. For an added graph F on the k representatives, e=|F|>0, h=q-e, s=s0+e, p its degree vector, B=(I+L_F)^(-1). Define r_F=(mu_0-mu_F)/e and u_F=p^T Bp/(2e). The diamond calculation yields

    r_C=3/(k+1), u_C=k-1  (C=K_k),
    A_F=d_F^T M_F d_F=34k+20e+p^T Bp.

For the second identity, use the unupdated grounded inverse M0 and its representative columns V. Then M_F=M0-V(I-B)V^T and V^T d_F=5*1+p. Expanding d_F^T M0 d_F and using (I-B)1=0 gives the displayed formula.

By the rooted join calculation of the [quadratic spider proof](quadratic-order-agent61.md),

    Delta_F/e = [m^2/((m+s)(m+s0))]*(alpha_A/m-T_F),
    T_F=(1+s0/m)[(1+s/m)r_F+(10+u_F)/m]-17k/m^2.

The complement-size spectral gap from that proof, now with the diamond coefficient 3/2, gives

    r_F-r_C >= h*g,   g=3/[(k-1)(k+1)^2],
    u_F-u_C >= -2h/k.

The incidence-matrix argument there applies unchanged: tr[L(kI-L)] >= k e h/q, and lambda/(1+lambda)-lambda/(1+k)>=lambda(k-lambda)/(k+1)^2. Hence

    T_F-T_C >= (1+s0/m)h[g-(r_C+2/k)/m] >= h*g/2

for m>=1000(k+1)^2. Also r_C<T_C<=1.041r_C: use s0<=(k+1)^2, s_C<=2(k+1)^2, (k+9)/m<=r_C/100, and the positive (k+9)/m dominating the subtracted 17k/m^2. In particular T_C+g/4<1.08r_C.

The exact host alpha_A/m, using the decomposition in Section 1 with n-k diamonds, is

    alpha_A/m = 2R*t_A^2 + C0,
    t_A=(7r+10b)/(2m),
    C0=[106r+34(n-k)]/(2m^2)<=8/m.

This follows from alpha_A=d^T M_A d/(2m). The sum of degree-weighted theta in the host is 7r+10b. As b increases from zero to n-k, t_A ranges from epsilon=7r/(2m) to 1-epsilon. Since 4/(k+1)<=R<=4/k and R<=1, epsilon<=7/[4000(k+1)], we have alpha(0)/m<r_C and alpha(n-k)/m>1.08r_C. For instance the first is at most 2 epsilon^2+8/m; the second is at least 8(1-epsilon)^2/(k+1). The successive increment is at most 20R/m <=80/(km)<g/4, because t_A increases by 5/m and its square has derivative at most two on [0,1].

Take the least b with alpha_A/m>T_C. Then

    T_C<alpha_A/m<T_C+g/4<T_F    (nonempty proper F).

This proves the selected clique and all its proper subset signs exactly.

The same estimates give 0.52<t<0.64: in fact

    t_A^2 >= 3k/[8(k+1)]-k/m > 0.28,
    t_A^2 <= 1.08*3/8 = 0.405,

and t=(m/M)t_A, with m/M>0.999. Since b/n=t+(7r/(10n))(2t-1), both a,b>=n/4. In particular a>=k, so the stipulated selected diamonds exist. Moreover

    2Rt^2 <= alpha_A/m < 1.08r_C <= 0.81,
    2R(1-t)^2 < 2Rt^2.

## 3. Every equal-level nonedge strictly decreases K

For any graph with the two-terminal decomposition, the resistance formula gives

    K = sum_i d_i Q_ii - d^T Q d/(2M)
        + R[sum_i d_i theta_i^2 - (sum_i d_i theta_i)^2/(2M)].

If an edge is inserted between vertices of the same theta level z, then the harmonic function and terminal resistance remain unchanged (the new edge carries no current under terminal voltage). The Q inverse updates by the usual rank-one formula, on the one or two relevant blocks. The last, macroscopic term in K changes by exactly

    2R*M/(M+1)*(z-t)^2,

as follows by increasing sum d_i theta_i^2 by 2z^2 and sum d_i theta_i by 2z.

For either terminal level, all nonedges are inside a diamond or between separate diamonds at the same terminal. Their losses of sum d_i Q_ii are at least 23/24 by the exact diamond arithmetic in the width-two proof. The macroscopic gain is at most 0.81 by Section 2.

For the midpoint level, the only missing edge inside one decorated path is w-x; its Q-moment loss is 1/4: the diamond's rooted moment loss is 5/4, and the two new degrees contribute an extra 1 through the (1/2)J term. Between different decorated paths use the formula for two independent Q blocks,

    ell_ij=-(r_i+r_j)+(a_i+a_j+r_i^2+r_j^2)/(1+r_i+r_j),

where r_i=B0_ii and a_i=sum_j d_B(j)B0_ji^2. The roles w,x,y/z have respectively

    r=(1/2,3/2,9/8), a=(3,23/2,291/32).

The six losses in order ww,wx,wy,xx,xy,yy are 9/4,11/3,299/84,31/8,467/116,33/8. Thus all midpoint losses are at least 1/4. Their macroscopic gain is at most R/8<=1/8, since 1/2<t<3/4.

Finally the middle, degree-quadratic term has a uniformly negligible change. Originally A_Q=d^T Qd=34n+106r<=16M. Only at most two Q blocks change; their total nonterminal degree is at most 26 after insertion and all Q diagonal entries are at most 3/2. The updated Q is positive semidefinite and no larger in quadratic form than the original. By Cauchy-Schwarz, both old and new affected quadratic forms lie between zero and (3/2)*26^2=1014. Hence the increase of -A_Q/(2M) after insertion is at most

    [16+1014]/[2(M+1)] < 520/M.

For our stated n this is smaller than both 23/24-0.81 and 1/4-1/8. Every equal-level nonedge therefore strictly decreases K.

## 4. Every distinct-level nonedge strictly decreases K

All remaining nonedges join two different theta levels, which differ by at least 1/2. The graph diameter is at most six, so R(x,y)<=6. A unit-current injection between a vertex in a u-diamond and one in a v-diamond induces a potential difference between the new endpoints equal to R times the theta-level difference, provided the two sampled diamonds do not contain either new endpoint. This is the constant-on-other-blocks observation from the earlier planar proof. Inserting the edge decreases the sampled effective resistance by at least

    delta=(R/2)^2/(1+6)=R^2/28.

There are at least (a-1)(b-1)>=n^2/25 opposite-side unaffected diamond pairs, each supplying nine vertex pairs of degree product at least four. Thus the original degree-weighted resistance sum S=2MK decreases by at least (9/175)n^2 R^2. The two degree increments can increase the updated numerator by at most 6(4M+1)<=150n, because M<=6n. But n R^2 >=16*10^4, so the decrease dominates this increase. The denominator 2(M+1) also increases. Consequently every distinct-level nonedge strictly decreases K.

The cases exhaust all possible nonedges. The constructed graph has triangles and a width-two decomposition by the parallel-path bags {u,v,w_j} and attached diamond bags, so its treewidth is exactly two; its planarity follows by the parallel-path embedding and vertex attachments. This proves the theorem, with no asymptotic or computational assumption. Independent review remains pending.
