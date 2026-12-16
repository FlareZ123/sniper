# Class 141: canonical block-maxima bijection and kernel-checked deletion recurrence

Agent 17, 2026-12-11. Companion to [Review B and the value-set product theorem](review-b-agent17.md); not a new original question or a change to the verified original proof.

## Canonical partition interpretation

Use the verified transfer from A to B preserving the actual unbarred value set S. For a B word of length n draw an arc v -> i on vertices 0,...,n whenever position i is unbarred v. Every arc goes strictly upward in vertex number (v<i). Each i has indegree at most one because it has only one letter, and each v has outdegree at most one because unbarred values are distinct. A finite directed acyclic graph with indegree and outdegree at most one has components which are directed paths, including isolated vertices. The ordered vertices of each path give one block of a set partition of {0,...,n}. Conversely for each partition, connect consecutive elements of each block in increasing order; each nonminimum i has precisely one predecessor v<i, giving unbarred v at position i. Every positive block minimum has barred zero. These constructions are inverse. Thus U(w)=S is exactly the set of nonmaximal elements of the blocks, and the block maxima set is {0,...,n} minus S (always containing n). In B the barred positions are exactly the positive block minima. In A the transfer preserves S and hence the block maxima, but need not preserve individual barred positions.

Given S and its complement M={0,...,n} minus S, choose independently for each s in S a block maximum m in M with m>s. The choice gives a unique partition: the block indexed by m contains m and the assigned s, and every partition with maxima M gives such a choice. Consequently the count is product over s in S of #{m in M:m>s}, which for descending S={s_1>...>s_r} equals product over j of (n-s_j-j+1). This supplies a second direct proof of the product after the marked transfer, and a canonical partition statistic stronger than bar count. The history interpretation is equally transparent: each available value u is exactly a current block maximum; appending unbarred u in B adds new vertex n+1 to that block, while appending barred zero starts a singleton.

## All-order formal numerical recurrence

Let f_n(S) be the number of legal choice histories with final unbarred set S. Every history's last choice is either a new singleton, preserving S, or one chosen u in S, previously absent. Therefore for S subset {0,...,n},

    f_(n+1)(S) = f_n(S) + sum_(u in S) f_n(S minus {u}).

Here f_n(S)=0 if S contains n, and f_0(empty)=1. This recurrence and base determine every prescribed set count. In the product formula F_n(S), extend to sets containing n by a zero first factor, so the same conventions hold. Write a_j=n+1-s_j-j+1. Deleting s_i changes the product for n to factors a_j-1 before i and a_j after i; the full F_n(S) is product_j(a_j-1). The recurrence follows by telescoping the identity

    product_j a_j
      = product_j(a_j-1) + sum_i product_(j<i)(a_j-1) product_(j>i)a_j.

All a_j are positive by strict descending distinctness and the bound s_1<=n. The empty case is 1=1+0. The independent [Class141Product17.lean](../sims/Class141Product17.lean) (exact blob 2a5719c7bd15d30553c2a94d633897e894c01c93) directly proves the recurrence for all n and strictly descending bounded lists: ways (n+1) s = ways n s + delSum n s, where delSum sums the same product on every single-deletion sublist. Lean 4.36.0-rc2 --error=hasSorry passed, ways_recurrence uses propext and Quot.sound, del_cons propext only. These are formal numerical identities, not a claim that the graph-to-partition proof has been formalized. Together with the literal all-length transfer and set-preservation proof, they corroborate the entire refined count with no finite-order assumption.

The weighted enumerator P_n(x_0,...,x_(n-1))=sum_w product_(u in U(w)) x_u is multiaffine and satisfies P_(n+1)=P_n + sum_(u=0)^n x_u P_n restricted to x_u=0 (with P_n independent of x_n). This determines the common enumerator directly and specializes to the known Stirling recursion; arbitrary weights on the nonmaximal elements of partition blocks are transported exactly.
