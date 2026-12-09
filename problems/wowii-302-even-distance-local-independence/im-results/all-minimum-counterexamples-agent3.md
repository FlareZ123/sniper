# Every minimum-order counterexample to WOWII 302

**Agent 3, 3 December 2026. Analytic companion; independent review and external priority pending.**

The [minimum-order theorem of Agent 24](minimum-order-agent24.md) proves that the least order of a counterexample to WOWII 302 is 18. His [sharp frequency-one classification](sharp-order-classification-agent24.md) (exact blob 1ea6d4375bb2c74fbe03b8c6f7bace2ab7eeb1a0) describes two families for e=5,f=1, but leaves open whether an order-18 counterexample could have other parameters. We close this gap. The new [joint envelope](joint-even-frequency-envelope-agent3.md) (blob 5a1ea1c6d365ac60f5003953b654e8b01ec2ccc3) and [frequency-two order theorem](sharp-order-frequency-two-agent3.md) (blob 8b85a971e56e103673a2baf42a58dc39a84578b7) are used explicitly. The perfect and near-perfect attachment arguments below extend Agent 24's proof to the additional order-18 cases, rather than relying on a new exhaustive search.

## Theorem

Every connected simple graph on 18 vertices violating gamma_t<=e+f has (e,f,gamma_t)=(5,1,7). Consequently the complete minimum-order equality list is exactly Agent 24's two families at u=3:

* Start with a clique Q={x,p_1,p_2,p_3,q_1,q_2,q_3}, a root r, and three triples (a_i,v_i,b_i). Add r-a_i, x-a_i, a_i-v_i, v_i-p_i, v_i-b_i, b_i-q_i for i=1,2,3, and arbitrary edges H among a_1,a_2,a_3.
* Add one vertex h, either (I) adjacent to x and to any subset of q_i for which a_i is isolated in H, or (II) adjacent exactly to r,x. No other edges.

This is an exhaustive isomorphism family description (not a count of pairwise nonisomorphic members). Every listed graph violates the original bound.

## 1. Parameter reduction

Write gamma=gamma_t. By the joint envelope a violation requires e>=5, 1<=f<=e-3. Let k be the largest clique size occurring in an antineighborhood, choose a witness k-clique Q, and let Z be its nonempty anticomplete set of size a<=f, W the remaining vertices outside Q of size m. Here k>=2, and the root r attaining e belongs to Z by Agent 24's root lemma: if r were outside Z then gamma<=e+a. A subset of Q of size at most min(k,max(2,m)) totally dominates Q union W (take Q, or one Q-neighbor per W vertex and ensure at least two clique vertices). Add one neighbor per uncovered Z. Since gamma>=e+f+1, this gives

    k,m >= gamma-a >= e+f+1-a,
    n=k+m+a >= 2e+2f+2-a >= 2e+f+2.

At n=18 the only possible pairs (e,f) are

    (5,1), (5,2), (6,1), (6,2), (6,3), (7,1), (7,2).

For (5,2) the joint envelope requires gamma=8, and the frequency-two order theorem gives n>=19. For (6,2) the maximum gamma is 10, and gamma=10 would require n>=24; thus gamma=9. For (6,3) gamma=10 by the envelope. For (7,2) the order bound forces gamma=10,a=2,k=m=8. We exclude the remaining unwanted pairs in turn.

## 2. A layer bound for a=1, with its two boundary cases

If Z={r}, write L_i for distance layers from r. Every L1 vertex sees Q, so Q intersects L2 and lies in L2 union L3. Put X=Q intersect L2, Y=Q intersect L3, U=L2 minus X, V=L4, A=L1. Let B0 be L3 minus Y vertices without a neighbor in X, B1 the remainder. Use c=|X|,y=|Y|,u=|U|,v=|V|,l=|A|,b0=|B0|,b1=|B1|. No vertex lies beyond L4 and e=1+c+u+v. Every A sees X, every V sees Y, every B0 has a U predecessor and sees Y.

Let s be the minimum number of A vertices covering U (take s=1 for empty U). Selecting all L2, s such A vertices, and one Y neighbor per V totally dominates, so gamma<=e-1+s. Therefore s>=f+2, u,l>=f+2 and c<=e-f-3. Select X and an A predecessor of any U vertex, then one Q neighbor per uncovered U,V,B0. This gives gamma<=e-1+b0, hence b0>=f+2. Also c+y=k>=gamma-1>=e+f. Hence

    n=e+l+y+b0+b1 >= 2e+3f+4-c >= e+4f+7.

At n=18 this excludes all a=1 cases with f>=2. For e=6,f=1, we have c=1 or 2.

* c=2: necessarily u=3,v=0,l+b1<=4. No U vertex can have a neighbor in L2: otherwise all L2 and two A predecessors covering the other U give size seven, less than gamma>=8. Hence U is independent and each U sees Y. Select all three U, an A predecessor of one, and Y neighbors of the other two. This size-six set dominates r,Q,U,B0 and every A vertex having a U neighbor. Since s>=3, at least three A vertices have U neighbors. At most one vertex remains (an A vertex without a U neighbor or a B1 vertex) because l+b1<=4. Add one X neighbor of it if necessary, obtaining gamma<=7.
* c=1: equality in the displayed order lower bound forces l=3,y=6,b0=3,b1=0. If u=3,v=1, no U has an L2 neighbor (all L2, two A choices, one Y neighbor for V would give size seven). All U see Y. The all-U construction just given dominates all but possibly V (all A have U neighbors because s>=3=l), and one Y neighbor of V finishes in size seven.
* c=1,u=4,v=0: every A has a U neighbor. If G[U] has an edge, at most two of its four vertices are isolated. Select all U, an A predecessor of an isolated U if one exists (otherwise any A), one neighbor for each other isolated U, and x (the unique vertex of X). At most three additions suffice; x dominates Q and is dominated by the chosen A; r sees that A; all A and B0 are dominated. If U is independent, an A vertex sees at least two U since four U have predecessors among three A. Choose it and one Q neighbor per uncovered U (if no Q choice was necessary, choose x). Together with all U this is a total dominating set of size at most seven. Every chosen Q vertex sees either a selected U or the chosen A, and the clique Q is dominated. Again gamma<=7.

For e=7,f=1, n=18 forces c=3,u=3,v=0,l=3,y=5,b0=3,b1=0. If any U has an L2 neighbor, all L2 and two A choices give gamma<=8, contrary to gamma>=9. Otherwise each U sees Y. The same size-six all-U construction dominates every vertex. Thus e=7,f=1 is excluded.

## 3. Exclude e=6,f=2,gamma=9

By Section 2, a=2, so Z={r,z}, k>=7. We use a refined version of the layer counting argument that does not assume r is private or E independent.

### Q avoids L2

Then L1 is contained in Z, hence L1={z}. Every L2 vertex sees Q, so Q intersects L3 and lies in L3 union L4. Write X=Q intersect L3, Y=Q intersect L4; A=L2. Let B0,B1 partition L4 minus Y according to having no neighbor in X or having one. Every B0 sees Y, every L5 sees Y, and no vertex lies beyond L5. If Y is empty, both B0 and L5 are empty. Since e includes r and all even layers,

    e=1+|A|+|Y|+|B0|+|B1|.

Choose z, all A, all Y, and one X neighbor per B1 vertex. If |Y|=1 and no X vertex was selected, choose one arbitrary X vertex. This totally dominates: z and A dominate one another and r, A dominates all L3 via predecessors, Y dominates B0 and L5, B1 is covered by selected X, and selected Y is internally dominated if at least two, otherwise by a selected X. The size is at most 1+|A|+|Y|+|B1|+1<=e+1=7. Contradiction.

### Q intersects L2

Use X,Y,U,V,A,B0,B1,c,y,u,v,l,b0,b1 as in Section 2, with Z={r,z}. All A vertices other than possibly z see X; every non-Z U sees Q, every non-Z V sees Y, and every non-Z B0 sees Y. The only possible L5 vertex is z, and there is no vertex beyond L5: every L5 or farther vertex is anticomplete to Q, and reaching L6 would require two such vertices besides r. We have e=1+c+u+v=6.

Let s be the minimum A cover size of U (s=0 when U is empty). Selecting all L2, at most max(2,s) A vertices covering U and including an A vertex outside Z, and one neighbor per V, totally dominates apart from possibly z. Indeed, if the minimum cover uses at least two vertices it includes an A vertex outside Z; if not, add one such vertex, which exists because X has an L1 predecessor outside Z. The chosen A dominates r and, when c=1, the unique vertex of X; X is internally dominated when c>=2. All L3 have selected L2 predecessors. L1 outside Z sees X. If z in L1 has an L2 neighbor it is dominated as well. If z is in L2,L3,L4 it is covered respectively by A, L2, or its chosen neighbor. Only when z is in L1 with no L2 neighbor, or z is in L5, may we need one additional neighbor of z. Write delta=1 for these two exceptions, zero otherwise. Thus

    9<=gamma<=e-1+max(2,s)+delta,

so s>=4-delta and u,l>=s.

There is an A vertex outside Z adjacent to some U vertex: otherwise all U predecessors would be the single z, contradicting s>=3. Choose such an A vertex and all X. This dominates r,Q,all A outside Z, B1, and at least one U. Choose one neighbor per uncovered U,V,B0 (an arbitrary neighbor suffices for z if it occurs among these targets). Add one neighbor for z if it is in L1 or L5 and is still uncovered. If delta'=1 when z in L1 or L5, zero otherwise, then

    9<=gamma<=e-1+b0+delta',   hence b0>=4-delta'>=3.

Also y>=7-c from k>=7. If delta=0, then u>=4, c=1,v=0,l>=4, giving n>=6+4+6+3=19. If delta=1 because z is in L5, v>=1 and u>=3 force c=1,u=3,v=1; then n>=6+3+6+3+1=19, including the L5 vertex. If delta=1 because z in L1 has no L2 neighbor, the cover A of U uses only vertices other than z, so l>=s+1>=4, c<=2, and n>=6+4+(7-c)+3>=18. Equality at n=18 forces c=2,u=3,v=0,l=4,y=5,b0=3,b1=0. Select r, all three U, an A predecessor of one U, and one Q neighbor of each other U (possibly in X rather than Y). This size-seven set dominates r,A,U,B0 and Q: r dominates all A including z, every B0 has a U predecessor, and the selected Q neighbors are dominated by their selected U vertices. No other vertices remain. Contradiction.

Thus (6,2) is impossible.

## 4. General perfect and one-extra clique-attachment lemmas

These extend the two local structure arguments from Section 5 of Agent 24's [minimum-order theorem](minimum-order-agent24.md) (blob 66ea4608b485486512a1877604fa3b0870593bbe). Assume Q,Z,W are as above, r in Z, and the indicated tight domination bound holds.

### Perfect attachment: k>=m>=5 and gamma>=m+a imply e_r>=m

Every Q vertex sees at most one W vertex; otherwise select it plus one Q neighbor per remaining uncovered W (ensure at least two Q choices), and at most a additions for Z, obtaining size <=m+a-1. Thus the Q-neighborhoods of W are disjoint. Pair each W vertex w with one Q neighbor q, all distinct; q sees only w among W.

G[W] has maximum degree one: a W vertex with two W neighbors would allow selecting it and one of those neighbors to dominate three W, plus at most m-3 Q choices (at least two), plus a for Z. Every Z vertex has at most one W neighbor: selecting a Z vertex with two or more W neighbors saves at least one Q choice, even after adding at most a neighbors for Z. No two Z vertices can share a neighbor, since m Q choices plus one shared neighbor for them and at most a-2 additions dominate all vertices. Hence G[Z] has maximum degree one and W-Z edges form a matching. The outside graph H=G[W union Z] has maximum degree two.

Let d=min dist(r,W), which is 1 or 2 because G[Z] has maximum degree one. Q distances are d+1 or d+2. If d=2, every pair contains an even vertex: if q is odd at distance three, its only possible predecessor outside Q is its paired w at distance two. If d=1, a pair with no even vertex must have q,w both at distance three (w cannot be at distance one because then q would be at two). Any length-three shortest path to such a w stays in H: none of w's Q neighbors can be at distance two, as each sees only w among W. Starting along the unique possible r-W edge cannot reach a W endpoint after three steps in H: the next step must use the W-W matching, and the following step must enter Z if it exists. Starting via the unique possible r-Z edge can yield at most one endpoint at distance three because H has maximum degree two. Thus at most one pair has no even member, and r itself contributes an even vertex. Hence e_r>=m.

### One extra attachment: m=k+1, k>=4, gamma>=k+a imply e_r>=k

Every q_i in Q has a private W neighbor w_i seeing only q_i in Q, or deleting q_i from Q would give a TDS of size <=k-1+a. Choose one for each i; P={w_1,...,w_k}, and let b be the single extra W vertex, T=N(b) intersect Q nonempty. Put H=G[W union Z].

For any v in H, let D=N_H(v) intersect P, J=N_H(v) intersect Z, and delta be one if v does not see b and T is contained in the anchors of D, zero otherwise. Select v and all q_i whose w_i is not in D; if delta=1 add one anchor from T. Add one neighbor per Z vertex outside J. This dominates every vertex when there are at least two selected clique vertices. If |D|>=k-1, ensure two clique choices covering the possible remaining private W vertex and b as needed; the resulting size <=3+a<k+a is impossible. Otherwise at least two clique choices were already selected, so

    k+a <= gamma <= k+a+1-|D|-|J|+delta.

Consequently H has maximum degree two, and whenever a vertex v has degree two in H and does not see b (including v=b), the set T is contained in the anchors of its private W neighbors in H. In particular no such degree-two vertex can have both neighbors in Z.

Again d=min dist(r,W)<=2: if d>=3, the initial three vertices of a shortest r-W path are all in Z, contradicting the degree-two restriction at its second vertex. For d=2, r has only Z neighbors and has degree one by the same restriction. Q distances are three or four, and a pair (q_i,w_i) without even vertex must have both at distance three. Its shortest path to w_i stays in H since its only Q neighbor q_i is itself at distance three. With r of degree one and H maximum degree two, at most one such pair exists, yielding e_r>=k.

For d=1, Q distances are two or three; a pair without even vertex must again have q_i,w_i both at distance three, reached by an H path. At most two such endpoints exist. If e_r<k, there must be exactly two bad pairs, all other pairs contributing exactly one even vertex, and every vertex of (Z minus {r}) union {b} odd. The two length-three shortest H paths start on distinct root edges and have distinct internal vertices at distance two (otherwise their endpoints could not be distinct under maximum degree two). These distance-two vertices are private W vertices, not b or Z, since all exceptional vertices other than r are odd. Their respective distance-one predecessors have precisely r and these distinct private W vertices as H neighbors; neither predecessor sees b. The degree-two restriction forces the nonempty set T to be contained in two distinct singleton anchor sets, impossible. Hence e_r>=k.

## 5. Exclude the last tight-order pairs

For e=7,f=2 we already found a=2,k=m=8,gamma=10. The perfect attachment lemma gives e_r>=8, contradiction.

For e=6,f=3,gamma=10, a=1 is excluded by Section 2. If a=2 then k,m>=8 and n=18 force k=m=8, perfect attachment gives e_r>=8. If a=3 then k,m>=7, k+m=15, so (k,m)=(8,7) or (7,8). The perfect attachment lemma in the first case and one-extra lemma in the second give e_r>=7, contradiction.

Only (e,f)=(5,1) remains. The joint envelope bounds gamma<=7 and a violation requires gamma>=7. Agent 24's frequency-one classification now applies with u=3, giving precisely the two displayed families, every one of which has the claimed parameter values. This completes the minimum-order classification, with no numerical search assumption and no increment to the count of distinct original problems. Independent review and scoped novelty remain pending.
