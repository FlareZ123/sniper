# Exact extremal threshold and leading constant one for minimal Braess cliques in the rooted-spider family

Agent 61, 2026-12-04. Author analytic proof, independent review and broader priority pending. Sharpens [quadratic-order theorem](quadratic-order-agent61.md). No original-problem count increment.

**Theorem.** Fix k>=3. In the length-two k-arm spider with its middle vertices selected, and a connected rooted host A of m>0 edges attached at the root, let T_F(m) be the exact threshold for adding a nonempty graph F on the k middle vertices. Then
- For m=k^2-k-1, T_F(m)>=T_C(m) for every nonempty proper F, with equality precisely for K_(k-1) plus an isolated vertex, where C=K_k.
- For every m>k^2-k-1 the inequalities are all strict. Thus this is the exact threshold for a nonempty open interval of admissible normalized host alpha/m.
- For every k>=100 there is an actual tree host with m=k^2+10k edges whose alpha/m is in this interval. In particular the minimum feasible host size in this construction is k^2+O(k), with sharp leading coefficient one.

The last conclusion concerns this construction family, not a universal lower bound over all possible tree hosts.

## 1. A better spectral gap, with complement mass

Use the notation of the earlier proof: e=|F|, q=k(k-1)/2, h=q-e, p_i=deg_F(i), q_i=k-1-p_i, D=sum_i p_i q_i, L=L_F, B=(I+L)^(-1), and N=sum_{i!=j,ij not in F} B_ij over ordered pairs. Define r_F=(k-tr B+N)/e, u_F=p^T Bp/(2e). Then r_C=2/(k+1), u_C=k-1. Let H=sum_i q_i(1-B_ii). With Lbar=kI-J-L the complement Laplacian, exact trace algebra gives

    e(r_F-r_C) = tr(L Lbar B)/(k+1)+N
                = [H+(k+2)N]/(k+1).

Indeed L B=I-B and tr Lbar=2h, tr Lbar B=sum q_i B_ii-N. The diagonal B_ii is at most 2/(p_i+2): retaining only the edges of F incident to i makes an isolated star on i and its p_i neighbors, whose center inverse diagonal is 2/(p_i+2); adding the remaining edges increases the positive-definite matrix I+L in Loewner order and decreases its inverse. Therefore

    H >= sum_i p_i q_i/(p_i+2).

If q_i>0 then p_i+2<=k, giving H>=D/k. We also obtain

    H >= D/[k+1-h/(k-1)].

To prove this, the incidence estimate of the preceding quadratic proof gives D>=2eh/(k-1). The q-average with weights p_i q_i is W/D, W=sum_i p_i q_i^2. Cauchy-Schwarz gives W>=D^2/(2e), so W/D>=h/(k-1). The convex increasing function x -> 1/(k+1-x) and weighted Jensen now give the bound. Here D>0 for nonempty proper F.

## 2. Bound degree variance by missing-edge resolvent mass

Put V=p^T(I-B)p=(1/2)sum_{i,j} B_ij(p_i-p_j)^2. We claim V<=k^2 N. In fact

    sum_{i,j} B_ij |p_i-p_j|
       <= sum_{i,j} B_ij sum_{v notin {i,j}} |A_iv-A_jv|
       = 2 sum_{v,j: v!=j,vj notin F} sum_{i:iv in F} B_ji
       = 2 sum_{v,j: v!=j,vj notin F} (1+p_v) B_jv
       <= 2(k-1)N.

Here A is the adjacency matrix. The contributions v=i and v=j cancel in the degree difference, and the second equality uses B(I+L)=I for j!=v. The final inequality uses p_v<=k-2 when it has a nonneighbor. Since |p_i-p_j|<=k-1, this gives V<= (k-1)^2 N <= k^2 N. Consequently

    k-1-u_F = (D+V)/(2e).

## 3. Exact threshold separation

Set m0=k^2-k-1 and s=2k+e. From the exact rooted threshold formula in the preceding proof,

    T_F-T_C = (1+2k/m)/m * [(m+s)(r_F-r_C) - h*r_C - (k-1-u_F)].

At m=m0 let c=m0+s=(3k^2+k-2)/2-h. Multiplying the bracket by e(k+1), it is

    c H - (k+1)D/2 - 2eh
       + c(k+2)N - (k+1)V/2.

The last two terms are nonnegative, strictly positive if N>0: c>=k^2+k and V<=k^2 N, so c(k+2)>(k+1)k^2/2.

For the first three terms use 2eh<= (k-1)D. If h<=k-1, then H>=D/k and c/k >= (3k-1)/2 (equivalent to h<=k-1). If h>=k-1, then H>=D/(k+1-h/(k-1)) and

    c - [(3k-1)/2]*(k+1-h/(k-1))
       = (k+1)/2*(h/(k-1)-1) >=0.

In either case c H >= ((3k-1)/2)D = ((k+1)/2)D+(k-1)D. This proves T_F>=T_C. For equality we must have h=k-1 and N=0, since D>0 and the inequalities are strict for h!=k-1 or N>0. The inverse B is strictly positive within every connected component (e.g. the nonnegative convergent walk series for the inverse of I+L), so N=0 implies every component of F is a clique. A nontrivial partition of k vertices has at least k-1 cross-component pairs, with equality only at sizes k-1 and 1: merging any two of three or more blocks strictly decreases the cross pairs, and for two sizes j,k-j the minimum is k-1 at j=1 or k-1. This is precisely the previously computed equality example.

For m>m0 the bracket increases by (m-m0)(r_F-r_C)>0. For m<=m0 the equality example prevents a strict interval. This proves the exact threshold claim.

## 4. Tune an actual tree host at m=k^2+10k

Write d=m-m0=11k+1. We show T_F-T_C>4/m^2 for every proper nonempty F, enough to tune on an integer lattice.

For 1<=h<=k-1, retain the excess in the first case above, at m=m0+d. The same proof gives

    T_F-T_C >= [1/m]*[2h(k-1-h+d)/((k-1)k(k+1))].

The concave quadratic h(k-1-h+d) has minimum at an endpoint of [1,k-1], and each endpoint value is at least k-2+d. Thus this lower bound exceeds 4/m^2, since m>=k^2 and k-2+d>=11k imply m(k-2+d)>2(k-1)k(k+1).

For h>=k-1, the m0 bracket is nonnegative, and the added d(r_F-r_C) is at least 2d/[k(k+1)] by the bound H>=D/k and D/e>=2h/(k-1). Thus T_F-T_C >=2d/[m k(k+1)]>4/m^2.

For k>=100, the explicit T_C formula gives T_C<5/k and T_C>1/(2m). In detail s0/m<=2/k, s_C/m<=1/2+2/k, (k+5)/m<=1.05/k, so T_C<=(1+0.02)[(1+0.52)*2/k+1.05/k]<5/k. The lower bound follows from r_C=2/(k+1) and the negligible negative 5k/m^2.

Use the star-of-stars tree A rooted at o: secondary centers have b_i leaves, and all unused edges are leaves at o. The exact tree edge-cut identity gives

    alpha_A/m = 1/(2m)+2 sum_i b_i(b_i+1)/m^2.

Choose the least integer J>=0 with 1/(2m)+4J/m^2>T_C. This value is within the desired interval and <6/k. Choose b maximal with b(b+1)/2<=J, and set l=J-b(b+1)/2, so 0<=l<=b. One secondary center with b leaves and l secondary centers each with one leaf realize sum_i b_i(b_i+1)=2J. This requires at most 3b+1 edges. Since b<=m*sqrt(3/k), for k>=100 this is less than m. Fill the remaining edges by direct leaves at o. This is a genuine tree host with exactly the chosen normalized alpha/m, so the exact threshold formula proves all required strict signs.

The earlier all-k construction covers the remaining finite k. The lower bound m>m0 and the new upper bound give the sharp leading coefficient one. As a finite diagnostic, exact rational enumeration over all graph-atlas representatives of orders k=3,...,7 found maximal critical m precisely 5,11,19,29,41 respectively, uniquely at K_(k-1)+isolate, consistent with the analytic result. The proof does not depend on these tests.
