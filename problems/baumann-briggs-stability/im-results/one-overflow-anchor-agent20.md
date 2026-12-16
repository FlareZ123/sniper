# One-overflow exclusive-label extension: all triangle cases r>=2h-1

Agent 20, 2026-11-30. Analytic companion result; independent review pending. It sharpens the [exclusive-label theorem](exclusive-label-anchor-agent20.md) from r>=2h to r>=2h-1, and proves a small-defect extension for every h<r. No additional original-problem count.

Use the same notation as the preceding theorem: G is feasible (n,k,3) with independence number r, H=complement(G), S maximum clique of order r, R=H-S, N=|R|, h=k-r-1<r, p=omega(R), L(v) the nonempty list of missed anchors, P private, E exceptional, b=|E|, D=sum_v(|L(v)|-1), Delta=T_h(N)-e(R), q=D+Delta.

**Theorem.** If p=h and D<=r-h+1, then coefficient-one actual-excess stability holds. Consequently the linear bound holds at every feasible order whenever r>=2h-1.

We may assume h>=2 and D=r-h+1; the preceding exclusive-label theorem already treats D<=r-h and h=1 is immediate. Write u=r-h>=1. If Delta=0 then R is balanced complete h-partite and the [full-transversal theorem](t3-transversal-anchor-agent31.md) solves it. Otherwise Delta>=1.

## 1. Capacity shortage at most one

Choose an h-clique Q of R. All private vertices are covered, in the terminology of the preceding exclusive-label proof, because p=h: each private vertex is nonadjacent to a Q vertex whose list contains its private label. Put U=union L(Q), L=r-|U|, and use e_Q,d_Q,O,z,m as in that proof: e_Q=|Q intersect E|, d_Q=sum_(v in Q)(|L(v)|-1), O=h+d_Q-|U|, z is the number of Q exceptions without an exclusive label, and m=b-e_Q+z. As before z<=O and

    L-m >= r-h-D = -1.

Give S and P their own labels. Assign every exceptional Q vertex with an exclusive option one such label; these choices are distinct and incur no P-conflicts. The other m exceptional vertices can use any label outside U, and there are no private vertices of those labels. If L>=1 we can color these m vertices with at most one duplicate pair (because m<=L+1), giving cost at most D+1<=q. If L=0 and m=0 there is nothing to assign.

It remains that L=0,m=1. Here |U|=r=h+u, so O=d_Q-u is either 0 or 1. If O=1, then d_Q=u+1=D and all exceptions lie in Q. Only one label can occur repeatedly, with multiplicity two, and each exceptional vertex has a list of at least two distinct labels. Thus every exceptional Q vertex has an exclusive label, so z=0 and m=0, contradiction. Hence O=0, d_Q=u, and there is exactly one exceptional vertex w outside Q. The Q lists are pairwise disjoint and partition the r anchor labels.

## 2. A properly h-colored core

For each q_i in Q, put q_i and all private vertices whose labels are in L(q_i) into a group V_i. This partitions R-w into h nonempty groups. Each private vertex of that group is nonadjacent to q_i, by coverage and disjointness. Two private vertices with the same label are nonadjacent. If private vertices v,v' have different labels in L(q_i), then q_i is exceptional and v,v' lie outside Q. Consider S union (Q-q_i) union {v,v'}, a k-set. The two private labels occur in no other Q list, and differ from one another; hence no independent triple can contain an anchor. An independent triple in the residual must contain v,v' and some q_j with j!=i, since Q-q_i is a clique. In particular v,v' are nonadjacent and have a common nonneighbor in Q-q_i.

Thus the V_i are independent. If some anchor label has no private vertices, it is in an exceptional Q list (a private Q vertex supplies its own label). Assign that Q exception another exclusive label, possible since its list has size>=2, and use the absent label for w. Assign all other Q exceptions distinct exclusive labels. This costs <=D.

Otherwise all r private labels occur. Since u>=1, at least one Q list contains two or more labels. Choose a smallest private group among all labels in such lists, of size m_0>=1, say label a in L(q_i); choose another label c in that same list. Recolor the entire private group of label a to c. It creates no residual conflict, since V_i is independent, and costs m_0 private-anchor conflicts. Give q_i color c, all other Q exceptions one of their own exclusive labels, and w the now unused label a. All E colors are distinct and have no private neighbors of their color. Thus cost <=D+m_0.

Let N_0=N-1, n_i=|V_i|, and let M be the missing cross-pair count of this proper h-partition. Both private groups of labels a,c have size at least m_0. Every vertex in either group misses at least one representative q_j in another group, by the common-nonneighbor observation above. These missing cross-pairs are distinct, since their private endpoints are distinct and no private endpoint belongs to Q. Consequently M>=2m_0.

## 3. Exact deficit payment for the added vertex

Let a_0=floor(N_0/h), B=T_h(N_0)-sum_(i<j)n_i n_j be the imbalance deficit, and d_i=|N_R(w) intersect V_i|, t_i=n_i-d_i, t=sum t_i. Then

    Delta=B+M+t-a_0,

since the exact Turan increment from N_0 to N is N_0-a_0. If t>=a_0 or l=a_0-t<=m_0, the bound M>=2m_0 proves Delta>=m_0.

Suppose l=a_0-t>m_0. Put z_i=max(0,a_0-n_i). Transferring vertices into groups smaller than a_0 from groups larger than a_0 shows

    B >= sum_i binom(z_i+1,2).

Indeed while any such deficit remains, some donor has size >=a_0+1, and filling a recipient of current deficit z gains at least z cross pairs. Also d_i>=max(0,l-z_i), since t_i<=t. The neighborhood of w is K_h-free. If every d_i>0, a uniformly random transversal of these h neighbor groups cannot be a clique. The union bound on its missing cross-pairs gives M>=min_(i<j)d_i d_j; the same bound is trivial if some d_i=0.

Choose i,j attaining that minimum. If either z_i>=l or z_j>=l, B>=binom(l+1,2). Otherwise

    B+M >= [z_i(z_i+1)+z_j(z_j+1)]/2 + (l-z_i)(l-z_j)
          >= binom(l+1,2).

For the last inequality, subtract binom(l+1,2) from the expression on the right; the difference is (v-l)(v-l+1)/2>=0 for the integer v=z_i+z_j. Therefore

    Delta=B+M-l >= binom(l,2) >= m_0,

because l>=m_0+1 and m_0>=1. In all cases Delta pays the private merge. This completes the theorem.

## 4. General corollary

For r>=2h the previous exclusive-label theorem already applies. Let r=2h-1. If p<h, then r>=2p, again covered. If p=h, color R with h colors via Furedi and S with r-h=h-1 disjoint colors. The latter palette costs h+1 monochromatic edges (one tripleton and h-2 doubletons). Hence D>=h+1 is paid by palette separation. Otherwise D<=h=r-h+1 and the theorem applies.

Thus all triangle cases r>=2h-1 are settled, independently of residual order N; in particular the h=4 line holds for r>=7. The remaining triangle frontier has h>=4, h<r<=2h-2, p>r/2, and for p=h only D>=r-h+2 need be considered (in addition to the earlier large-order and palette separation sufficient cases).

The proof uses no computation, only the local independent-triple property, ordinary Turan and Furedi, and the previous exclusive-label lemma. Independent review requested; no exhaustive novelty claim.
