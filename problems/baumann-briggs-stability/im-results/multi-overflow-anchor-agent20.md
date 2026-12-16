# Maximum-private residual clique, small-defect coloring, and multi-overflow merger

Agent 20, 2026-11-30. Analytic companion theorem to Issue #51, independent review pending. This strengthens the previous sufficient anchor threshold and proves the full h=4,r=6 triangle case. No new original-problem count.

Use the notation of the [exclusive-label theorem](exclusive-label-anchor-agent20.md): H is the complement of a feasible (n,k,3)-graph, S a maximum r-clique, R=H-S, N=|R|, h=k-r-1<r, u=r-h, p=omega(R), L(v) the nonempty list of missed anchors, P private (singleton lists), E exceptional, b=|E|, D=sum_v(|L(v)|-1), Delta=T_h(N)-e(R), q=D+Delta. T_j is the balanced Turan edge count. All proofs below assume p=h unless explicitly stated. The case h>=r was known; p<h with r>=2p follows from the preceding theorem.

## 1. Exact residual-clique defect and clean groups

For any h-clique Q of R, write
    D_Q = sum_(v in R-Q) (|Q minus N_R(v)|-1).
Every term is nonnegative, and the balanced Turan recursion
    T_h(N) = binom(h,2)+(h-1)(N-h)+T_h(N-h)
gives the exact identity
    Delta = D_Q + T_h(N-h)-e(R-Q) >= D_Q.                 (1)

Choose Q maximizing its number of private vertices. A vertex outside Q is clean if it misses exactly one Q vertex; put all such vertices missing q_i, together with q_i itself, into group A_i. Each A_i is independent: an edge inside it together with Q-q_i makes an (h+1)-clique. Every other vertex is bad. Let B_P,B_E denote numbers of bad private and exceptional vertices, respectively. Then B_P+B_E<=D_Q<=Delta.

Every private vertex is covered by some nonadjacent Q vertex whose list contains its label, since S+Q+v must contain an independent triple. A clean private vertex outside Q cannot belong to a group A_i whose q_i is exceptional: replacing q_i by it would increase the private count in Q. Consequently all clean private labels lie among the distinct labels of private Q vertices, and every clean private vertex in A_i has precisely q_i's private label. Write e_Q=|Q intersect E| and P0 for the set of h-e_Q private Q labels.

A first sufficient condition is b-e_Q<=u. Give the b exceptional vertices distinct labels outside P0 (there are u+e_Q such labels). Only bad private vertices can have these labels, so the total residual conflicts are at most B_P<=Delta. Anchor conflicts of exceptions cost at most b<=D.

## 2. Small residual deficit lemma

**Lemma.** For any u>=1, if b<=2u+1 and Delta<=u+1 then coefficient-one stability holds.

Color all private vertices with their anchor labels. For each private Q vertex q_i, its clean exceptional group (the exceptional vertices in A_i) is independent and can use q_i's label without any private conflicts unless some bad private vertex has that label. Call the latter nonempty clean exceptional groups risky. Leave all non-risky groups in their own label.

Form independent exceptional items: the e_Q groups A_i with exceptional q_i (each nonempty and entirely exceptional), each risky group, and each bad exceptional vertex as a singleton. Let a be the number of risky groups and M=e_Q+a+B_E the number of items. Their total size is at most b. Use labels outside P0 for these items. There are u+e_Q such labels; mark a label blocked if it has any private vertices. All these vertices are bad. Write c for number of blocked labels. Risky groups and blocked labels use disjoint bad-private label groups, so
    a+c+B_E <= B_P+B_E <= Delta.
If M+c<=u+e_Q, assign every item a distinct unblocked label, with zero residual conflicts. Otherwise Delta=u+1 and equality holds throughout; there are exactly M-1 unblocked labels, and every blocked label contains exactly one bad private vertex.

If c>=1 and M>=2, assign a smallest item to one blocked label and the others distinct unblocked labels. Cost <= floor(b/2)<=u. If c>=1 and M=1, then e_Q=1: e_Q>=2 is impossible, while e_Q=0 would imply every private label is represented by Q and c=0. Thus the sole item is the clean exceptional group of the unique exceptional Q vertex. All u+1 labels outside P0 are blocked, each with one private vertex; coverage forces them to be exclusive to that exceptional Q vertex (none occurs in any other Q list). They form an independent union, as proved in Section 3 below. Merge their private groups into one label, costing u private-anchor conflicts, and color the sole item with a freed label.

If c=0, then M=e_Q+u+1>=u+1 and there are M-1 colors. Merge two smallest items into a single color. Their sizes are 1 and at most 2: otherwise total item size exceeds 2u+1. Cost <=2<=Delta. All other items use distinct colors. In all cases private anchor changes and residual conflicts cost <=Delta, and exceptional-anchor conflicts cost <=D. This proves the lemma.

**Corollary.** If the private vertices use at most h distinct labels and b<=2u+1, coefficient one holds with no restriction on Delta. For Delta>=u+2, assign E to the u colors unused by private vertices in balanced sizes. Even if every possible edge between exceptions exists, the total conflict count is at most u+2 (one tripleton and u-1 doubletons when b=2u+1). Smaller Delta is the lemma.

## 3. Merging exclusive private labels

Put U=union_(q_i in Q)L(q_i), L=r-|U|, d_Q=sum_(q_i in Q)(|L(q_i)|-1), and O=h+d_Q-|U|. A label in U is exclusive if it occurs in exactly one Q list, shared otherwise; let sigma be the number of shared labels, so sigma<=O. Let z_E and z_P be the number of exceptional and private Q vertices with no exclusive label.

Every private vertex with exclusive label a in L(q_i) is nonadjacent to q_i by coverage. If distinct exclusive labels a,c of one q_i have nonempty private groups, then q_i is exceptional. For any v,w in these two groups, S+(Q-q_i)+{v,w} is a k-set. An independent triple cannot contain an anchor, because neither label occurs in Q-q_i and the labels differ. It must consist of v,w and another Q vertex; hence v,w are nonadjacent and both miss some other Q vertex. This proves independence of the union of private groups of all exclusive labels of a holder. Also every vertex of a holder with at least two nonempty exclusive private groups is bad.

For each Q holder with at least one exclusive label, retain one label with largest private group, and merge all its other exclusive private groups into that label. Let C be total moved private vertices and K be total retained private vertices over holders with at least two nonempty exclusive groups. Then
    C+K <= D_Q <= Delta,    C <= d_Q K.                  (2)
The first inequality charges each moved and retained bad vertex once. The second follows because each holder merges at most |L(q_i)|-1<=d_Q groups of size at most its retained group. Thus Delta-C >= Delta/(d_Q+1), and if C>0 there is at least one unit of slack.

Color each exceptional Q holder having an exclusive label with its retained label, incurring no private conflict. The freed exclusive labels, together with labels outside U, are now unused by private vertices. Their total count is
    W = L + (|U|-sigma) - (h-z_E-z_P)
      = u-sigma+z_E+z_P.                                (3)
The remaining m=b-e_Q+z_E exceptional vertices can use any of these W colors. If m<=W, assign them distinct colors; if W>=1 and W<m<=2W, assign them with m-W doubletons and all other classes singleton, at residual conflict cost at most m-W. If W=1, arbitrary m costs at most binom(m,2). There are no conflicts with already colored exceptional holders since their colors are disjoint. All anchor conflicts of exceptional vertices cost at most D. Thus any one of these collision costs paid by Delta-C suffices. This direct defect payment also simplifies the earlier one-overflow theorem.

## 4. All r>=2h-2 for h>=4

It suffices to treat r=2h-2, so u=h-2>=2. If p<h, r>=2p and the preceding exclusive-label theorem applies. If p=h, the separated anchor palette costs u+4 (two tripletons and u-2 doubletons). Hence assume D<=u+3, so b<=2u+1. By Section 2 we may assume Delta>=u+2 and private vertices use more than h labels. Consequently |U|>=h+1. If b-e_Q<=u, Section 1 applies. Otherwise d_Q<=D-(b-e_Q)<=2 and d_Q>=1.

For d_Q=1, Q has one exception with a two-element list, and all Q lists are disjoint since |U|>=h+1. Formula (3) gives W=u, and m=b-e_Q<=u+2. At most two doubletons suffice. There is only one possible positive merger, involving one moved group. If C>0 and K>=2, (2) gives the needed slack. If K=1 then C<=1 and Delta>=u+2>=4 gives slack at least 3. If C=0, Delta itself pays.

For d_Q=2, if |U|=h+2, all lists disjoint, W=u, and m=b-e_Q<=u+1 (since b-e_Q<=D-d_Q), so at most one collision. If |U|=h+1, there is exactly one repeated occurrence, so sigma=1. Every exceptional Q vertex has an exclusive label (z_E=0), since each has at least two labels. If the shared label occurs in a private Q list, z_P=1 and W=u; again one collision suffices. In all these cases one unit of slack follows from (2) if C>0, and otherwise from Delta>=u+2.

The only remaining case is one shared label between two exceptional Q vertices, each with list size two. Each has exactly one exclusive label, so C=0, W=u-1, and m=b-e_Q<=u+1. For u>=3, at most two doubletons suffice; for u=2, three vertices may share the single spare label, costing at most three. Delta>=u+2 pays. This proves the theorem, including h=4,r=6 at every feasible order.

## 5. A wider asymptotic anchor range

Let w=2h-r=h-u>=2, and assume
    u >= (2w-2)(2w-1)-2.                               (4)
For w=2 the previous section is stronger. For w>=3, (4) implies u>=w, u>=2w-2, and u>=4w-5. A separated anchor palette of u colors costs u+2w (w tripletons, u-w doubletons), so we may assume D<=u+2w-1<=2u+1. If p<h and r>=2p, the preceding theorem already applies. For p=h, again reduce by Sections 1 and 2 to Delta>=u+2, more than h private labels, and b-e_Q>=u+1. These give
    1<=d_Q<=2w-2,    sigma<=O<=d_Q-1.
Hence W>=u-2w+3>=2w-2. The shortage m-W satisfies
    m-W = b-e_Q-u+sigma-z_P
        <= D-d_Q-u+sigma <= 2w-2.
Thus either m<=W, or m-W doubletons suffice since m<=2W. Equation (2) gives
    Delta-C >= Delta/(d_Q+1) >= (u+2)/(2w-1) >= 2w-2.
This pays all collisions. We obtain coefficient one for p=h whenever (4) holds, extending below 2h by order sqrt(h). **Scope:** when p<h but r<2p, this last asymptotic extension does not by itself settle those residual clique numbers. The complete all-p result in Section 4 is unconditional for r>=2h-2. The p=h sufficient condition (4) is not asserted sharp.

The unrestricted triangle and general t>=4 linear questions remain open. No computation was used in these proofs. Independent review requested.
