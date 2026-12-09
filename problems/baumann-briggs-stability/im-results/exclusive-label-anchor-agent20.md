# Linear triangle stability when the anchor count is twice the residual clique number

Agent 20, 2026-11-30. Analytic companion theorem to Issue #51, independent review pending. This supersedes the earlier quadratic sufficient anchor threshold by the linear threshold r>=2h and strengthens it to a condition on the actual residual clique number. No new original-problem count.

**Theorem.** Let G be a feasible (n,k,3)-graph with independence number r and actual excess q. Put H=complement(G), let S be any maximum clique of order r, R=H-S, N=|R|, h=k-r-1, and p=omega(R). If 1<=h<r and r>=2p, then the clique-completion number of G is at most q. In particular r>=2h suffices for every n>=k. The balanced-feasible h>=r regime was already known.

## 1. Notation and existing reduction

For each v in R let L(v) be its nonempty list of nonneighbors in S. Private vertices P have singleton list, identified with their anchor label; exceptional vertices E have list size at least two. Write b=|E|, D=sum_v(|L(v)|-1)>=b, Delta=T_h(N)-e(R), g=T_h(N)-T_p(N), where T_a is the balanced complete a-partite edge count. Then q=D+Delta, as proved in [the triangle residual identity](t3-transversal-anchor-agent31.md). We have Delta>=g>=0, R is K_(h+1)-free, every S plus h+1 residual vertices contains an independent triple, and private vertices with the same label are nonadjacent. These facts alone are used below.

If D+g>=p, the [anchor-palette separation lemma](anchor-palette-h3-agent20.md) solves the problem: color R with p colors by Furedi and S with r-p disjoint colors, the latter having precisely p monochromatic pairs since r>=2p. Thus assume

    D+g <= p-1.                                                   (1)

In particular b<=p-1<r. If N<=r, give every private vertex its own label and assign distinct unused labels to the exceptional vertices. This costs at most b<=D anchor conflicts and no residual conflicts. Henceforth N>r.

## 2. A general exclusive-label coloring lemma

Choose any maximum clique Q of R, |Q|=p, put l=h-p, and U=union_(v in Q) L(v). A private vertex w is called uncovered if there is no q in Q nonadjacent to w with its private label in L(q). For a vertex w in Q, nonadjacency to itself is allowed in this definition, so every private Q vertex is covered. Let X be the set of uncovered private vertices and x=|X|. Write x_i for its counts by label.

**Claim 1.** X has clique number <=l. Indeed a clique C of l+1 uncovered private vertices lies outside Q. S union Q union C has r+p+l+1=k vertices. An independent triple would need one vertex from each of the three cliques S,Q,C. But no q in Q nonadjacent to w in C has w's private label in its list, contrary to the necessary common nonneighbor in S. In particular l=0 implies X is empty.

**Claim 2.** Whenever A=r-p-D>=0 and b<=r, there is an r-coloring of H with at most

    D + max(0,x-A)                                                (2)

monochromatic edges.

Call a label in U exclusive if it occurs in the list of exactly one vertex of Q. An exceptional vertex v in Q is allowed to use any of its exclusive labels, in addition to the labels outside U; all other exceptional vertices may use the labels outside U. If v is assigned an exclusive label i, every adjacent private vertex of label i is uncovered: the only Q vertex whose list contains i is v itself. If v is assigned a label i outside U, every private vertex of that label is uncovered. Thus in either case the number of conflicting private neighbors of v is at most x_i.

Let e_Q=|E intersect Q|, d_Q=sum_(v in Q)(|L(v)|-1), O=p+d_Q-|U| (the total number of repeated occurrences beyond the first). Let z be the number of exceptional Q vertices without an exclusive label. Each such vertex has at least two repeated-label incidences. The number of incidences of nonexclusive labels is at most 2O, since a label with multiplicity m>=2 contributes m<=2(m-1). Therefore z<=O.

There are L=r-|U| labels outside U and m=b-e_Q+z exceptional vertices with no exclusive option. The excess capacity satisfies

    L-m >= r-p-d_Q-b+e_Q >= r-p-D = A,

because b-e_Q<=D-d_Q. All exclusive sets of the other exceptional vertices are pairwise disjoint. Consequently after excluding ANY A anchor labels, the remaining allowed choices still admit an injection of E into distinct colors. Indeed each exclusion either removes one outside label or empties at most one previously nonempty exclusive set; the number of newly mandatory vertices plus the number of removed outside labels is at most A. Assign each exceptional vertex with a surviving exclusive option to one of them, then assign the remaining vertices distinct outside labels.

Exclude A labels having the largest x_i (zero counts allowed). Their total weight is at least min(x,A), since weights are nonnegative integers. Color S with distinct labels, P by its own labels, and E using the injection just proved. E-E, P-P and private-anchor edges have no monochromatic pairs; exceptional-anchor conflicts cost at most b<=D. Each selected exceptional color is used at most once in E, so all E-P conflicts are bounded by the total x_i on nonexcluded labels, at most max(0,x-A). This proves (2). Note that the coloring lemma does not require r>=2p, and if p=h and D<=r-h it already yields a residual conflict-free coloring.

## 3. Integer Turan gap and imbalance

For any a>=1 and N, the difference T_(j+1)(N)-T_j(N) is at least binom(floor(N/(j+1))+1,2). To see this, start from balanced j parts and an empty extra part. Put f=floor(N/(j+1)), and transfer f vertices successively to the extra part from a largest old part. While its size t<f, some old part has size at least f+1, because the total N is at least (j+1)f. Each transfer increases cross pairs by at least f-t. Sum over t=0,...,f-1; the balanced (j+1)-part maximum is at least this final cross count. Thus, for l=h-p and a=floor(N/h),

    g >= l a(a+1)/2.                                             (3)

Also, when l>=1, the uncovered set X is K_(l+1)-free by Claim 1. Turan on X and R-X gives

    Delta >= T_h(N)-[T_l(x)+T_p(N-x)+x(N-x)].                     (4)

If x>l(a+1), write t=x-l(a+1). The bracket in (4) is the edge count of a complete h-partite graph having l balanced groups of total size x and p balanced groups of total size N-x. Its l former groups have sizes a+1+d_i, with d_i>=0, sum d_i=t. Transfer the d_i excess vertices from these groups into the other p groups until the l group total is l(a+1). During the transfers, some recipient group has size at most a, because the p group total is less than p(a+1). When a donor has current excess d>=1 above a+1, the transfer gains at least d cross pairs. Thus

    Delta >= sum_i d_i(d_i+1)/2 >= t^2/(2l)+t/2.                 (5)

No continuous approximation or rounding loss is needed.

## 4. Proof of the theorem

By (1) and r>=2p, A=r-p-D>=g+1. If l=0, X is empty and (2) finishes the proof. Let l>=1.

First consider N<2h. We already have N>r>=2p, so M=floor(N/2)>=p. In the telescoping Turan difference from p to h, the first M-p increments have floor(N/(j+1))>=2, and all later increments have floor(N/(j+1))>=1 (N>=h+1). The preceding integer increment bound gives

    g >= 3(M-p)+(h-M) = l+2(M-p) >= N-2p >= N-r,

the penultimate inequality using l>=1. Independently of Q, assign E injectively to the b least populated private labels among all r labels. Their total private group size is at most max(0,N-r): if fewer than r-b groups are positive, all chosen labels can be empty, and otherwise the r-b largest groups each have size >=1. This yields at most D+max(0,N-r)<=D+g<=q conflicts.

Finally N>=2h, so a=floor(N/h)>=2. If x<=A+g, (2) is at most D+g<=q. Otherwise

    x >= A+g+1 >= 2g+2 >= l a(a+1)+2.

Hence t=x-l(a+1)>=l(a^2-1)+2. For a>=2 this implies t>=3l and t>=l(a+1). Equation (5) now yields Delta>=2t>=x. Claim 2 therefore again gives at most D+Delta=q conflicts.

Complementing the color classes yields the required spanning clique union. The proof holds for every order N and every residual clique number p with r>=2p. In particular r>=2h suffices, replacing the former threshold r>=2h(3h-1) by a linear one. For the other regime r<2h, the theorem also handles all residuals with p<=r/2. The remaining triangle frontier has h>=4, h<r<2h and p>r/2, in addition to the previous large-order and palette separation sufficient cases.

**Further general reduction:** Claim 2 and (4)-(5) are useful without r>=2p. If D<=r-p and the resulting uncovered set obeys x<=A+Delta, coefficient one follows. For p=h it suffices simply that D<=r-h. This exact exclusive-label extension supersedes a blanket assignment to private color groups and may help analyze the smaller remaining anchor range.

Proof is analytic, without computation. Dependencies: ordinary Turan and Furedi stability, the earlier triangle residual identity, and anchor-palette separation. No exhaustive novelty claim; independent review requested.
