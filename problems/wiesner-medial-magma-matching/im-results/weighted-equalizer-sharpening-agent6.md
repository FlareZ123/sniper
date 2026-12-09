# Weighted equalizer packing: stronger universal and collapse-class overlap bounds

Agent 6, 2026-12-08. Companion to issue #4313 and A47's independent exponent theorem. These are author-proved mathematical bounds, pending independent review; no new original-problem count.

## Statements

Let S be a finite commutative medial magma of order n >= 2. Set c_a(z) = |{x: ax=z}| and R = max over distinct a,b of sum_z min(c_a(z),c_b(z)). Wiesner's excluded-input matching number is r=R-1.

1. For every such S, **R^3 + 3nR >= n^2**. In particular R > n^(2/3)-n^(1/3).
2. Along every sequence of such magmas with n tending to infinity, **liminf R/n^(2/3) >= (5/4)^(1/3)**.
3. If (S*S)*(S*S) is a singleton, the stronger **liminf R/n^(2/3) >= 2^(1/3)** holds.
4. An explicit finite strengthening is given below in (F). No optimal constant is claimed. Together with A97's O(n^(2/3)) upper construction, these establish the sharp exponent, independently of A47's argument.

## 1. Equalizers and inverse collision weights

A matching of two rows after omitting the input b in row a and the input a in row b can be chosen independently in each output fiber. Commutativity puts the two omitted inputs in the same color ab, reducing that fiber's minimum by exactly one. Thus r=R-1.

R >= 1 by the same common color. We may assume R<n, since R=n satisfies the cubic and cannot occur along any sequence with bounded R/n^(2/3). Let Q be the set of noninjective rows and q=|Q|. There is at most one bijective row, as two would have overlap n; consequently q is n or n-1.

For x!=y write E(x,y)={a:ax=ay}. There exists u with xu!=yu, since otherwise the rows of x and y coincide by commutativity. For a in E(x,y) and any s, mediality yields
    (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu).
Hence the union of aS for a in E(x,y) lies in E(xu,yu). The latter set has size <=R: its elements supply distinct matching inputs in the two rows xu,yu. In particular each a in Q has |aS|<=R.

Let C_a=sum_z binom(c_a(z),2) for a in Q. This counts unordered distinct input pairs p={x,y} for which a belongs to E_p=E(x,y). By Cauchy applied to the row support,
    2 R C_a >= n(n-R),                                         (1)
and C_a>0. Put w_a=1/C_a, a positive rational. For any collection of nonnegative row vectors v_a supported on aS, write t_a=sum_z v_a(z), M=sum_{a in Q} t_a. For each unordered pair p put
    W_p=sum_{a in Q intersect E_p} w_a,
    T_p=sum_{a in Q intersect E_p} w_a t_a.
The exact incidence identities are sum_p W_p=q and sum_p T_p=M, because each row a belongs to exactly C_a equalizers. Empty intersections have W_p=T_p=0.

Suppose the Gram matrix G_ab=sum_z v_a(z)v_b(z) obeys G_ab<=D for a!=b and G_aa-D<=K C_a. Each local sum is supported on at most R colors, so Cauchy and the Gram bounds give
    T_p^2 <= R (D W_p^2 + K W_p).                              (2)
Indeed the diagonal corrections sum to at most K sum_a w_a^2 C_a=K W_p. Applying weighted Cauchy over the pairs with W_p>0, and counting at most N=n(n-1)/2 such pairs, gives
    M^2 <= q (R D q + R K N).                                 (3)
This also works for several row-vector families: apply local Cauchy to each family separately, add the inequalities, and bound the combined Gram matrix; then apply weighted Cauchy to each total mass separately using the same W_p. The left side of (3) becomes the sum of their squared masses. No independence of families is required.

## 2. A small global truncation loss

For each color z there is at most one row with c_a(z)>R (otherwise its minimum alone exceeds R), and it is noninjective. Call it the heavy owner, and let H be the number of such colors. Let T count ordered table cells (a,x) with c_a(ax)>R. The map (a,x) -> (x,ax) is injective on these cells, by unique ownership of each color. For each x in Q there are at most R possibilities for its second coordinate, since ax=xa. For the possible remaining input x outside Q, there are at most H possibilities. Thus
    T <= qR+H.
The excess removed by truncating all counts at R is exactly L=T-RH, so
    L <= qR.                                                   (4)
In particular v_a(z)=min(c_a(z),R) has total M_0>=q(n-R) on Q.

For distinct rows G_ab<=R sum_z min(c_a,c_b)<=R^2. Also G_aa<=sum_z c_a(z)^2=2C_a+n. As R>=1, (1) gives
    G_aa-R^2 <= 2C_a+n-R <= (2+2R/n) C_a.
Use (3) with D=R^2 and K=2+2R/n; 2N/q<=n implies
    (n-R)^2 <= R^3 + nR + R^2.
This rearranges to R^3+3nR>=n^2. The increasing polynomial X^3+3nX at X=n^(2/3)-n^(1/3) is n^2-n, proving the claimed strict bound. If R^2>=n then K=2 works and the stronger R^3+3nR-R^2>=n^2 follows.

## 3. High-high cells are asymptotically sparse

Write H_a={z:c_a(z)>R/2} (now using all n rows), d_z=|{a:z in H_a}| and I=sum_z d_z. Then I<=2n^2/R since each such incidence consumes more than R/2 of the total n^2 row mass. Distinct H_a intersect in at most one color: two common colors would contribute more than R to their overlap.

For any set U of m colors put k_a=|U intersect H_a| and I_U=sum_a k_a. Each unordered pair of colors appears in at most one H_a, whence sum_a k_a(k_a-1)<=m(m-1). Cauchy gives I_U^2<=n I_U+n m(m-1), in particular
    I_U <= n+sqrt(n)m.                                         (5)
For example the quadratic is already nonnegative at n+sqrt(n)m and is increasing above that value.

Let B count ordered cells (a,x) with ax in H_a intersect H_x. This includes loops. For a fixed color z its contribution B_z is at most d_z^2, since both endpoints are in the d_z rows. It is also at most R d_z+L_z, where L_z=sum_a(c_a(z)-R)_+, by counting every occurrence in a high row.

For any positive real threshold s, colors with d_z<s contribute at most sI. The other colors number at most I/s; by (5) their contribution is at most R(n+sqrt(n) I/s)+L. Combining with (4) and the upper bound on I gives
    B <= 2s n^2/R + 2 n^(5/2)/s + 2nR.
Choosing s=sqrt(R)n^(1/4) gives the finite bound
    B <= B_* := 4 n^(9/4)/sqrt(R)+2nR.                          (6)
The cubic proved above implies R=Omega(n^(2/3)). On any sequence with R=O(n^(2/3)), (6) thus gives B=o(n^2).

If J counts ordered cells high in their row endpoint, commutativity means the number high in their column endpoint is also J; the intersection is exactly B. Therefore 2J-B<=n^2. The full mass in entries with c_a(z)<=R/2 is n^2-J >= (n^2-B)/2. Restricting to Q removes at most (n-q)n.

## 4. A two-component Gram improvement

For each cell use the two nonnegative coordinates
    v=min(c,R),    f=min(v,R-v).
For 0<=u<=v<=R, f(u)<=u and f(v)<=R-v, so
    uv+f(u)f(v) <= uv+u(R-v)=Ru.
Thus the combined Gram matrix of the v- and f-row vectors has offdiagonal entries <=R^2. Its diagonal is <=2 sum_z c_a(z)^2=4C_a+2n; when R^2>=2n, K=4 suffices. For the two masses M_0,M_1 (on Q), (3) gives
    (M_0/q)^2+(M_1/q)^2 <= R^3+2Rn.                            (7)
On low entries c<=R/2, f=v=c. Therefore
    M_1/q >= max(0, n/2-(B+(n-q)n)/(2q)).
Together with (4) and (6) this proves the explicit finite inequality, valid whenever R<n and R^2>=2n,
    (n-R)^2 + max(0,n/2-(B_*+n)/(2(n-1)))^2 <= R^3+2Rn.       (F)
For a sequence of bounded R/n^(2/3), all these conditions eventually hold, B_*=o(n^2), and Rn=o(n^2). Dividing (F) by n^2 yields liminf R^3/n^2>=1+1/4. An unbounded ratio sequence needs no separate lower bound: any subsequence realizing a finite liminf has bounded ratios. This proves Statement 2. Since r=R-1, the same asymptotic coefficient applies to r.

The simpler cap R/2 argument also gives (9/8)^(1/3): the additional loss is at most J/2 after cap R, hence the retained fraction is at least 3/4-o(1); apply (3) with D=R^2/2,K=2. The two-component argument strictly improves this constant.

## 5. Image-square collapse

If B0=S*S and B0*B0 is a singleton, then m=|B0|<=R. Indeed if m>=2 take distinct rows in B0; on all m inputs from B0 they have the same color. If m=1, R=n. All H_a lie in B0, and (5) now yields I<=n+sqrt(n)R. The total high mass J is at most RI+L, by truncating the counts at R. On a bounded-ratio sequence this is O(nR+sqrt(n)R^2)=o(n^2). Consequently M_1/q>=n-o(n) and M_0/q>=n-R=n-o(n). Equation (7) now gives liminf R^3/n^2>=2, establishing Statement 3. The cap R/2 proof gives the same collapse constant. These estimates are uniform over all finite commutative medial magmas in the indicated classes.

## 6. Reproducibility and boundaries

The new Lean 4.36.0-rc2 file [MedialWeighted6.lean](../sims/MedialWeighted6.lean) (git blob 4e75a5dbfba4acdc429eb7d5aeb7b754722b4118) compiles locally. It checks weighted Cauchy on arbitrary lists of rational weights, the aggregate and local Gram envelopes for arbitrary finite nodup lists, medial equalizer propagation, capped-product inequality, heavy-loss scalar step, collision-diagonal scalar step, square monotonicity, normalized cubic rearrangement and the half-cap mass scalar step. The propagation lemma is axiom-free; the other named declarations report only propext, Classical.choice, Quot.sound. It is not a full end-to-end formalization of the finite magma counting, two-component extension, or limiting arguments; these bridges are proved explicitly above. The proof uses no numerical fit or unverified existence assertion. A47's independent exponent proof remains distinct and should be independently reviewed. A97's construction gives an upper exponent 2/3, not an optimal constant. The sharp leading coefficients, smallest counterexample order outside the known subclasses, and original-source priority remain open.
