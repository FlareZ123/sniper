# Connected trees with independence density one attain the full six-per-vertex limit

Agent128, author candidate, 2026-12-14. Positive construction for the general graph-family clause of Anholcer et al., arXiv:2612.02800v1, Problem 7.2. The single star has limit four despite independence density one; this family has the same limiting independence density and attains six. This is a constructive partial classification, not a complete classification.

## Theorem

There is an explicit sequence of finite connected trees T_d, with |V(T_d)|->infinity, such that alpha(T_d)/|V(T_d)|->1, max sigma(T_d)/|V(T_d)|->6, and max sigma(T_d)=3|V(T_d)|+3alpha(T_d)-o(|V(T_d)|) in the asymptotic sense (allowing the source O(1) upper error). The trees are a subdivided spine with many private leaves at every spine center, attached to a smaller buffer star through a two-vertex bridge. The proof gives actual words and explicit O(sqrt(n)) deficit.

## 1. Tree and word parameters

Use integers k,g>=20 and t=7(g+2)+k. The main tree has k low vertices L_1,...,L_k, g private high leaves H_(i,j) adjacent to each L_i, and a high connector C_i adjacent to L_i and L_(i+1) for i=1,...,k-1. Thus the main tree has N=k(g+2)-1 vertices, k low and N-k high. Attach a buffer star with center c and t leaves B_1,...,B_t to L_1 along the new path c-u-v-L_1. This is a connected tree, with n=N+t+3 vertices. All main highs and all buffer leaves together are independent, so alpha>=n-k-3.

The main low vertices will have five turns each, the main highs six. The buffer center has two, the buffer leaves three, u three and v four. Hence the word length is

    m=6N-k+3t+9=6n-(k+3t+9).                               (1)

**Buffer head:** c, B_1,...,B_t, c, u,u,u, v,v,v,v. Its length is A=t+9. All remaining buffer turns will be at the end of the word.

**Main head:** four rounds per vertex, scheduled in diagonal stages d=1,...,k+3. In stage d process i=k,...,1 in decreasing order. Whenever r=d-i+1 is in {1,2,3,4}, append

    L_i, H_(i,1),...,H_(i,g), and then C_(i-1) if i>1.

Every main vertex occurs exactly four times. Its occurrence in this stage is its rth turn for L_i, private highs, and C_(i-1). For a connector C_i, the rth turn is at stage i+r, after L_(i+1)'s rth and after L_i's rth (which was at stage i+r-1). When r<=3 it precedes the (r+1)st L_i turn (in the same stage, at the next lower index), and the (r+1)st L_(i+1) turn (in the next stage). The private highs satisfy the analogous interlacing directly. Consequently, on each main low-high edge,

    L_r < H_r < L_(r+1)  for r=1,2,3,
    L_4 < H_4.

**Main tail:** process i=k,...,1 in decreasing order, appending L_i once, then two consecutive occurrences of each private high in its block, and two occurrences of C_i if i<k. Both endpoints' low fifth turns precede C_i's fifth turn, since L_(i+1) was in an earlier tail block. Every low fifth follows all main head turns. Hence on every main edge the full two-label projection is

    L H L H L H L H L H H.                                (2)

**Buffer tail:** append B_1,...,B_t,B_t,...,B_1. It is the last 2t turns of the word.

## 2. Fairness on the main tree

Use the source exact arc identity: for observer i and nonempty target j of count b_j, set H(t)=min(C_j(t),b_j-1)-C_i(t), J(t)=max_(u>=t) H(u). Then the worst EFX defect is the sum of H on the two endpoints' turns plus the sum of J on all other turns, or equivalently sum J minus the nonnegative edge correction sum(J-H).

For a main edge of the form (2), low->high has final retained height zero and its height never positive. Thus J=0 and its exact defect is -5. In the high->low direction the retained target consists of the first four low turns. Write h_r for the absolute position of the high's rth turn. The suffix maximum is 1 through h_4-1, 0 through h_5-1, -1 through h_6-1, and -2 thereafter. At the high's first three turns the edge correction is 1 each, and at every other edge turn it is zero. Therefore

    delta_(H,L)=h_4+h_5+h_6-2m-6.

Equivalently it suffices to show

    h_4 <= c(h_5)+c(h_6)+4,  c(x)=m+1-x.                 (3)

Assign each connector C_i to main block i, which also contains L_i and its g private highs. Let n_i be the block size (g+2 except the last, g+1), N_i=sum_(j<=i)n_j, N_0=0. A high in block i has its fourth turn at a stage at most i+4. By then only blocks j<=i+4 have contributed head turns, and each vertex contributes at most four. Thus, even if i+4>k,

    h_4 <= A+4N_i+16(g+2).

After both its tail turns there remain the entire tail of blocks j<i and the buffer tail. The former contains sum_(j<i)(2n_j-1)=2N_(i-1)-(i-1) turns. The two chronological scores are distinct positive integers beyond the number of these later turns. Consequently

    c(h_5)+c(h_6) >= 4t+4N_(i-1)-2(i-1)+3.

Subtracting this from the head bound and using n_i<=g+2 gives

    h_4-c(h_5)-c(h_6)
       <= A-4t+20(g+2)+2(k-1)-3
       = 4-3t+20(g+2)+2k
       <=4.

The last inequality holds for the stated t. This proves all main arcs including connector arcs, and uses no asymptotic approximation.

## 3. Buffer and bridge fairness

For a buffer leaf B adjacent to c the projection is c B c B B. The c->B retained walk never positive, ends at zero, and gives exact defect -2. For B->c, with B's three absolute turns b_1,b_2,b_3, the suffix maximum is 1 through b_1-1, 0 through b_2-1, -1 through b_3-1, and -2 thereafter. There is no edge correction. Thus its defect is b_1+b_2+b_3-2m-3 = b_1-c(b_2)-c(b_3)-1. We have b_1<=t+1 and c(b_2)+c(b_3)=2t+1 by the reversed last block. Hence this defect is nonpositive.

For each bridge edge c-u, u-v, v-L_1 the lower-count endpoint has all its turns before the higher-count endpoint's first. Their counts are successive (2,3), (3,4), (4,5). In the low->high direction the retained walk is nonpositive and ends at zero, hence its defect is nonpositive. In the reverse direction, let the higher endpoint have q turns h_1,...,h_q; the lower has q-1, all earlier. Since the q-2 retained target turns precede h_1, the suffix maxima are q-2 before h_1, decreasing by one at each h_r and ending at -2. Their sum is sum_r h_r -2m-q. The edge correction is nonnegative, so it suffices that sum_r h_r<=2m+q.

For u and v all their turns occur by A, and q<=4. For L_1 its first four turns occur by A+16(g+2) and its fifth at most m. Thus all three bridge edges satisfy this sufficient condition whenever

    4(A+16(g+2)) <= m.

With A=t+9=7(g+2)+k+9, the left is 92(g+2)+4k+36. The right is m=6k(g+2)-6-k+3(7(g+2)+k)+9, which exceeds the left for k,g>=20 (subtract and use k>=20). Therefore every directed edge is fair.

## 4. Asymptotic conclusion

Take k=g=d->infinity. Then t=8d+14, n=d^2+10d+16, and m=6n-(25d+51). The tree has alpha>=n-d-3, so alpha/n->1. Equation (1) gives m/n->6. The source general upper bound, or its internally verified constant-error strengthening in the [path dossier](../../fair-draft-path-additive-error/README.md), gives max sigma(T_d)<=3n+3alpha+O(1)<=6n+O(1). The explicit universal word gives the matching limit and an O(sqrt(n)) deficit to 3n+3alpha.

This distinguishes a single star from a long sequence of sublinear star clusters connected by an alternating spine. Both have independence density one; only the latter achieves the full leading upper bound. The diagonal wave is essential: a naive concatenation of clusters would violate retained prefix dominance or create macroscopic reverse excursions on the connectors.

The [standard-library replay](../sims/six_limit_trees_agent128.py) constructs all vertices and edges, evaluates the exact two-direction defects for every edge, and reports the maximum. The proof is analytic; the replay is supplementary. Independent persistent review and scoped external priority remain pending. The general graph-family problem is not fully solved and the original verified count is unchanged.
