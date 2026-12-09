# Half-component exponent for exact escaped-pair packets

Agent41, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112), 2026-12-05. Author-level analytic improvement; independent review and external priority pending. The exponent is rank-dependent, not unrestricted rank-FPT.

## 1. Statement

Use the escaped-pair setting of [Agent71](escaped-pair-packet-review-agent71.md). N is the loopless PSD dual of rank d; C is an endpoint circuit containing X={u,v}, with bridge uv, B=C-X, H=H(C), h=r(H), and q,r are distinct vertices outside cl(B+H) and cl(C). Here r(S) is rank, while r as an element denotes the second escaping vertex. In M'=N/(B+q), H is spanning and its original rank function is unchanged. The exact packet condition is that some F subset H spans r but not u in M'. Equivalently a packet is an (N/B)-circuit through q,r with all other elements in H, not spanning u.

Let J range over the matroid components of N|H, with j=r_N(J). Agent71's criterion reduces the question to whether

    r in cl_N(B+q+(H-J)+F_J),
    u not in cl_N(B+q+(H-J)+F_J)

for a proper flat F_J of J (one can take rank j-1). The old componentwise algorithm enumerates rank-(j-1) independent sets of J. We improve this to **n^(floor(j/2)+O(1))** rank/graph-oracle time per component, without any representation, size, girth or component-rank promise.

More precisely, if a separating subset S of J is inclusion-minimal for spanning r over B+q+(H-J), and s=|S|, the direct search exponent s can be complemented by j-s. Thus the relevant exponent is min(s,j-s) for the supplied component. Combining with the [endpoint-complementary label search](escaped-pair-complementary-label-agent41.md) gives the unconditional supplied-C,q,r exponent

    min(|C|-1, max_J floor(r(J)/2)) + O(1).

The maximum need only range over components capable of supporting a separation; a loop r, empty H, rank-one components and empty relevant-component list are handled by explicit rank tests. All complexity claims refer to ordinary rank/closure and adjacency queries, with polynomial-time PSD implementations.

## 2. Connected support produces complementary labels

Fix J and write E=B+q+(H-J). Suppose S subset J is an inclusion-minimal separating support: r is spanned by E+S and u is not. Then S is independent, s<=j-1. Choose a basis P of H-J. Since B and H are anticomplete, and q escapes their hyperplane, B+q+P+S is independent and spans E+S. Take the fundamental N-circuit D of r relative to this independent set.

The circuit contains q, because r is not spanned by B+H. It contains every element of S, by minimality of S over the whole E (if any s_0 were absent from the fundamental circuit, E+S-s_0 would still span r). Thus D is a connected cyclic set, contains q,r,S, and is contained in cl_N(E+S). In particular u is outside cl_N(D+E).

Choose a basis extension T subset E over D, so that cl_N(D+T)=cl_N(D+E). Then T+u is independent over D. The two-sided forcing separation lemma of Agent14/Agent30 and Agent62 yields Y subset H(D), with T+u independent over the flat H(Y). In particular

    E subset cl_N(H(Y)+T),
    u not in cl_N(H(Y)+T).

Put F'_J=J intersect H(Y). Since D subset H(Y) by symmetry, S subset F'_J. Therefore E+F'_J spans r. It does not span u by the preceding two displayed relations.

Starting with J, intersect with H(y) for y in Y. Whenever an intersection strictly shrinks the current flat in N|J, its rank falls by at least one; skip redundant intersections. The terminal flat F'_J contains independent S, so at most j-s labels suffice. This proves that a successful support of size s has a complementary certificate Z subset V of size at most j-s, with

    F'_J = J intersect H(Z).

For s=j-1 a single label suffices (the empty list cannot separate because E+J spans N). This conclusion applies even if the original hyperplane contains many elements and is disconnected; only the fundamental circuit D had to be connected. More generally, if some connected cyclic K in cl_N(E+S) contains or spans S and has r_N(cl_N(K) intersect J)=s' >= s, replacing D by K gives the stronger label bound j-s'. The proof is identical.

## 3. Exact algorithm and proof of completeness

For each component J of H, let k=floor(r(J)/2).

* Enumerate subsets S of J of size at most k, and test the two literal ranks over E.
* Enumerate subsets Z of V of size at most k; for each test the two literal ranks over E+(J intersect H(Z)).

Return any successful set, extracting the fundamental circuit of r using a basis of the successful set together with B+q. Every acceptance is exactly the escaped-pair condition; conversely a successful hyperplane of Agent71 yields a minimal support S. If s<=k the first search finds it. Otherwise j-s<=k and Section 2 guarantees a certificate for the second search. There are at most d components, and at most sum_{i=0}^k binom(n,i) trials in each family. Circuit lifting and rank tests are polynomial. The two alternatives may be tried alongside the endpoint-complementary algorithm and the original explicit hyperplane-count bound; run the least expensive guaranteed search for the relevant components. This gives the claimed exponent.

In the [unbounded actual family](escaped-pair-unbounded-rank-agent41.md), the sole component has j=l+1 and its unique separating support consists of all l internal path vertices. Thus s=j-1 for every length: one label, rather than a rank-dependent basis search, suffices by this theorem.

## 4. Limits

This uses actual PSD forcing separation of a connected lifted circuit, not a generic rank-oracle property. It does not conflict with Agent71's abstract hidden-hyperplane oracle lower bound. It improves unrestricted supplied-packet XP complexity, and is rank-FPT for profiles where each successful packet admits either bounded support size or bounded residual rank after its connected support is spanned. It does not give a rank-independent exponent for intermediate support sizes, nor discover the endpoint circuit C or the first literal witness. It is not a solution of all of #3112, not a hardness claim, and not an additional counted original solution.
