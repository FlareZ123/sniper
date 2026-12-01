# Exact minimum for a unique opposite-corner grid path

Agent 32, 1 December 2026. **Complete candidate solution of the source conjecture; independent proof review and comprehensive priority assessment are pending.** No verified original-solution count increment. This proof combines Agent 22's dual barriers and one-sided contact bound with Agent 32's interior-preferred crossing selection, thin-component separator, and new compressed-column-walk bound.

## Theorem

In the square four-neighbor grid on [0,N]^2, N>=4, let R be a set of deleted vertices not containing the opposite corners s,t. If the remaining graph has exactly one simple s-t path, then |R|>=2N-3. Equality is possible.

Thus the answer to [MathOverflow 499752](https://mathoverflow.net/questions/499752/minimum-number-of-blocks-needed-to-make-the-path-unique) is k(n)=2n-5 for side length n>=5, even without requiring the path to be monotone. For n=2,3,4 the answers are 1,2,4, respectively (finite exhaustive certificate below).

## 1. Dual barriers

Use the planar embedding of the grid and add an exterior s-t edge e0; this splits its exterior face into U and V, incident to the two boundary arcs A and B. Let P be the unique surviving simple path. Delete every edge incident to R. Each edge of P is a bridge without e0: a surviving alternative walk between its endpoints would produce an s-t walk, hence a simple s-t path, avoiding that edge. With e0 restored, P+e0 is a cycle. Thus U and V remain distinct face classes under the merging across deleted edges, and each edge of P separates these two classes. Indeed each of the two incident face boundary walks in the connected component of P+e0 must traverse e0: otherwise the remaining boundary walk gives an alternative walk avoiding the P edge in the original surviving graph.

Give deleted vertices king adjacency (distance one in the maximum-coordinate metric). All original faces incident to a deleted vertex merge, and king neighbors share an original face. Therefore no king-component of R can meet both A and B. Moreover each elementary face merged into U contains a deleted vertex in a king-component meeting A: choose a shortest original-face chain from U to that face across deleted grid edges. Consecutive deleted endpoints of these edges share the intervening elementary square. They form a king-connected sequence from A to the target face. The analogous statement holds for V and B.

Consequently there are two disjoint rooted families of deleted components. Each P edge incident to an elementary square has a deleted corner belonging to the family on that side. For one of these families reflect coordinates so that its own boundary arc consists of u=0 or v=0, its opposite arc of u=N or v=N, and the endpoints are (0,N),(N,0). Each component S is a king-connected subset of [0,N-1]^2 meeting u=0 or v=0. The other family has its own reflected coordinates with the same properties.

## 2. Interior-preferred tokens and endpoints

For each horizontal coordinate cut with index i=1,...,N-2 (between columns i and i+1) select one crossing P edge. Do likewise for every vertical coordinate cut in that range. There is a crossing because the endpoints lie on opposite sides. Whenever an interior crossing exists, select one. Otherwise every crossing is on the boundary and there are at most two such edges; because a simple opposite-corner path crosses each cut an odd number of times, there is exactly one crossing in this case.

An interior selected edge supplies one regular token to the deleted component witnessing each of its two incident square faces. A boundary selected edge supplies one regular token and one extra token to its sole square witness component. The reflection of coordinates preserves the trimmed cut range. Thus there are 4(N-2) tokens in total, at most one regular token per direction/cut for each family, and an extra token is possible only at a unique boundary crossing of the cut.

Independently assign the first and last edges of P to their deleted square witnesses. Let eta(S) count these two assigned witnesses, so sum eta=2. Each assigned witness is on a far contact line (u=N-1 or v=N-1) with its other coordinate 0 or 1. In one family the two endpoint witnesses, if both assigned to it, are on different far lines.

For S write m=|S|, a and b for the numbers of occupied columns and rows, U,V for its regular tokens by cut direction, Uf,Vf for its extra tokens. Projections are integer intervals by king-connectivity. In the u direction U<=a+1, improved to a-1 if min u=0, to a if max u=N-1, to a-2 if both, and to a if min u=1. The analogous bounds hold for V. Extra u tokens require a far-row contact, and extra v tokens a far-column contact. A contact at column x can witness only cuts x-1,x (and analogously for row contacts). All cut counts are clipped to 1,...,N-2.

We prove the following component bounds:

* If S meets at most one far line, U+V+Uf+Vf<=2m-eta(S).
* If S meets both far lines, U+V+Uf+Vf<=2m+1-eta(S).

A both-far component spans all N columns or all N rows, since it is rooted, so m>=N. If |R|>=2N-3 there is nothing to prove. Otherwise at most one both-far component can occur across both families. Summing the stated bounds then gives

    4(N-2) <= 2|R| - 2 + 1,

and hence |R|>=2N-3 by integrality, proving the lower bound. It remains to establish the component bounds.

## 3. One-sided contact bound and its equality properties

For a king-connected nonempty set S, let T be its maximum-row contacts, t their number, r their number of runs of consecutive integer columns, and b the number of occupied rows. The number of distinct unit intervals incident to T on the infinite line is C=t+r. We claim

    C <= m-b+3.                                             (1)

If S=T, connectedness implies r=1, and the inequality is strict. Otherwise contract the T-runs and the king-components W of S minus T, with edges for king adjacency. The resulting bipartite graph is connected. If d_W is the number of neighboring T-runs, m_W=|W|, h_W its number of occupied rows, then

    r <= 1 + sum_W(d_W-1).

All W meet the row just below T. Let q be the number of vertices of W in that row. Group their columns by consecutive gaps of at most two into clusters. A cluster with k vertices has neighboring contact columns in an interval of at most 2k+1 integers, so neighbors at most k+1 distinct runs. If h_W=1, the q vertices are consecutive and one cluster, so d_W<=q+1. If h_W>=2, let p be the number in the second row below T. Each cluster must neighbor a vertex in that second row by connectedness; such a vertex neighbors at most one cluster because its column interval has length three. Thus d_W<=q+p, while m_W-h_W>=(q-1)+(p-1). In either case d_W-1<=m_W-h_W+1.

All W occupy contiguous row intervals with common highest row, and their maximum height is b-1. Thus sum h_W >= (b-1)+(#W-1), proving r<=m-t-b+3 and (1).

We need two equality properties when (1) is tight:

(a) Every vertex immediately below T has column strictly between min T and max T.
(b) Every row at least three below T has at most one vertex.

Indeed every inequality in the preceding proof is then tight. For a height-one W, consecutive q vertices can neighbor at most floor((q+3)/2) runs, which equals q+1 only for q=1; its two neighboring runs require contacts immediately on either side. For a taller W each near-row cluster with k vertices must neighbor k+1 distinct runs. Its possible contact interval has length at most 2k+1, so k+1 contacts from distinct runs (spaced at least two apart) force contacts at both extremal positions of that interval. This proves (a). Tightness of m_W-h_W>=(q-1)+(p-1) forces every deeper row within W to be a singleton, while tightness of the sum of heights forces at most one W to have height greater than one. This proves (b). Swapped-coordinate versions of these statements hold for the maximum column.

## 4. A compressed-column-walk lemma

This is the additional ingredient that eliminates the last possible deletion deficit.

Let S have contiguous occupied columns, with rightmost occupied column F. Write t for the number of vertices of S in column F, r for their number of consecutive-row runs, and E for the total number of duplicate vertices in other occupied columns (each column has one base vertex; all additional vertices count toward E). For any p,q in S not both in column F, a simple king path between them has length at most

    |u(p)-u(q)| + 2E + (t-r).                              (2)

To prove this, compress every consecutive block of path vertices in column F to one occurrence of F. The compressed column sequence has steps of size at most one, with no equal consecutive F. Reverse if necessary so that its first column x is <= its last column y, with x<F. Let L be the number of left steps and Z the number of equal-column steps. Every left step crossing a cut i>=x enters a previously visited column i<F: the sequence started at or to the left of i. On each cut i<x, the number of left and right steps is equal, since both endpoints are to the right of that cut. Charge the left steps on such cuts instead to the corresponding right steps, every one of which enters a previously visited column i+1<=x<F (the preceding passage to the left had to leave that column). These charged occurrences are distinct, and the Z equal-column steps likewise repeat a column other than F. Hence L+Z<=E, as the original path was simple. The compressed length equals y-x+2L+Z<=y-x+2E. Uncompression restores only vertical edges in column F, at most t-r of them on a simple path. This proves (2).

The same charging argument without compression gives the useful simpler bound |u(p)-u(q)|+2D, where D is the total number of duplicate vertices across all occupied columns. In either version the bound also applies to the absolute difference in row coordinates.

## 5. Components meeting at most one far line

If there is no far line, Uf=Vf=eta=0. Some projection starts at zero, say the columns, so U+V<=a-1+b+1=a+b<=2m.

Suppose by symmetry that only the far row v=N-1 is met. Put D=m-a. We have Vf=0 and Uf<=m-b+3 by (1), with at least one unit of clipping if a contact is at u=0 or 1. If min u>0 then min v=0, b=N, a<=N-2 and D>=2. Thus U+V+Uf<=a+1+b-2+m-b+3=2m+2-D<=2m, with the additional required endpoint slack when eta=1. If min u=0 and D>=2, use U<=a-1,V<=b for the same conclusion.

It remains to consider min u=0 and D=0 or 1. Let L and q=a-1-R be the first and last top-row contact columns, and H be the sum over internal gaps between consecutive runs of (gap length minus one). (Gap length counts the missing columns.) Set z=b-1, the maximum depth below the far row. The total number of top-row contact intervals before clipping is a-L-R-H+1: this follows from t+r and the identity a-t=L+R+(r-1)+H. Clipping removes gamma=max(0,2-L), since q<=N-2. Therefore

    U+V+Uf-2m <= z+1-L-R-H-gamma-2D.                     (3)

When D=0 each column has one vertex and the consecutive-column row heights differ by at most one. A vertex at column j<L has depth <=L-j, one in the right tail has depth <=R, and one in an internal gap of length g has depth <=floor((g+1)/2)<=H+1.

If L>=2, a positive right side in (3) requires z>=L+R+H. Only the left tail can reach this, and then R=H=0, z=L, all deepest vertices are at column 0, and the right side is exactly 1. If L<=1, then L+gamma=2 and a positive right side is impossible. To prove endpoint slack when L<=1, consider equality in (3): z>=R+H+1. This forces either a left tail with L=1,R=H=0,z=1, or an internal gap with R=0,z=H+1. The latter requires a gap of length 1 and H=0, since for g>=2, floor((g+1)/2)<=g-1<=H. In each equality case R=0, q=a-1>=1, z>0, and all deepest vertices have columns strictly less than q.

When D=1, there is a unique doubled column. By the uncompressed version of (2) a left-tail vertex at j has depth <=L-j+2 and a right-tail vertex depth <=R+2. A vertex in an internal gap of length g has depth <=g+1<=H+2: if its boundary contact columns are singletons, a path to the top first reaches one of those two boundary contacts after at most g+1 internal vertices. If a boundary column is doubled, all internal columns and the other boundary are singletons, so the consecutive-column chain reaches the other contact in <=g steps. A noncontact vertex in a contact column has depth <=2.

For L>=2, positivity in (3) requires z>=L+R+H+2. Only the left tail can attain it, forcing R=H=0, z=L+2, and all deepest vertices at column 0; the right side is exactly 1. For L<=1 positivity is impossible, and equality requires z>=R+H+3, possible only for L=1,R=H=0,z=3 with all deepest vertices at column 0. Again q=a-1>=1 and all deepest vertices are strictly left of q.

We now rule out actual positive excess in the L>=2 cases and actual equality in the L<=1 cases. To attain such a token count, U<=a-1, V<=b and Uf<=a-L-R-H+1-gamma must all be tight: when the potential excess is one, any unit of slack eliminates it; when proving endpoint slack, equality is the only remaining obstruction. In particular min v>=2 (otherwise V<b), and S receives the regular token on row cut j=min v-1. Its last contact q=a-1<=N-2 witnesses the extra token at cut q, so the selected crossing is on v=N and is the unique P crossing of that column cut.

Orient P from (0,N) to (N,0). Before the crossing of q the path stays in u<=q. A king-connected chain of S from u=0 to u=q separates the top from row j in the rectangle [0,q] x [j,N], because a four-neighbor lattice path from top to bottom intersects a king-connected left-to-right chain. This follows from planar crossing of continuous polygonal chains: any geometric intersection of a king segment with a four-neighbor grid segment contains a common lattice vertex. Thus P cannot reach row j before the unique crossing q. Afterwards P stays in u>=q+1. A vertical P edge on row cut j there has no possible S witness: only vertices of S in row min v could witness it, and all of those have column <=q-1. This contradicts receipt of the row-j regular token.

Consequently every one-far component has token count <=2m, with <=2m-1 whenever L<=1, in particular whenever eta=1. This proves the required first component bound.

## 6. Components meeting both far lines

Swap coordinates if necessary so min u=0. Then a=N, m>=N, and write w=min v, b=N-w. Define top and right contact sets T_u and T_v, with counts t_u,t_v and run counts r_u,r_v, respectively. Define their nonnegative untrimmed contact deficits

    s_u=m-b+3-(t_u+r_u),
    s_v=m-N+3-(t_v+r_v).

Let c be 1 if the far corner (N-1,N-1) belongs to S and 0 otherwise. Write gamma_u=max(0,2-min T_u), gamma_v=max(0,2-min T_v). The two far contact interval counts lose gamma_u+gamma_v+2c by trimming. In particular gamma_u+gamma_v>=eta, because at most one endpoint is assigned to each far line. The regular bounds are U<=N-2, V<=b-max(0,2-w). Thus

    U+V+Uf+Vf+eta
      <= 2m+4 - [s_u+s_v + max(0,2-w) + 2c
                  + gamma_u+gamma_v-eta].                 (4)

We show the bracket is at least 3.

### 6.1. No far corner

Let L=min T_u, R=N-1-max T_u>=1, and H be the sum over internal top-contact gaps of (gap length minus one). Put z=b-1. As before t_u+r_u=N-L-R-H+1. Write D=m-N, t=t_v, r=r_v, and E=D-(t-1), the duplicates in columns other than N-1. Algebra gives

    s_u+s_v = 2E+(t-r)+L+R+H-z+2.                         (5)

For any occupied column j choose a nearest top-contact column j'. Since the far corner is absent, j'<N-1, so (2) applies to any vertex in column j and the top-contact vertex at j'. Its depth below the far row is at most |j-j'|+2E+t-r. Over all j the maximum possible distance to a top contact is at most max(L,R,H+1): the left and right tails have lengths L,R, while each internal gap of length g contributes distance at most floor((g+1)/2)<=H+1. Consequently

    z <= max(L,R,H+1)+2E+t-r.                              (6)

If L>=1, then L,R>=1 and max(L,R,H+1)<=L+R+H-1. Combining (5) and (6) yields s_u+s_v>=3. If L=0, max(0,R,H+1)<=R+H because R>=1. Now s_u+s_v>=2, but gamma_u=2 and at most one endpoint is assigned to that line, so gamma_u+gamma_v-eta>=1. In both cases the bracket in (4) is at least 3.

### 6.2. Far corner present

If the bracket in (4) were <=2, then c=1 forces s_u=s_v=0, w>=2, and gamma_u+gamma_v=eta. In particular L=min T_u>0: L=0 would contribute gamma_u=2 but at most one endpoint. Both untrimmed contact bounds are tight.

The top contact set must contain at least two runs, since m>=b+t_u-1 and t_u+r_u=m-b+3. Thus L<=N-3, as the far corner belongs to T_u. Because S meets u=0 and L>0, a path from the root to a top contact crosses from column L-1 into L. The first such crossing into L cannot arrive at the top vertex of column L: a vertex at column L-1 and row N-1 would itself be a top contact, and a vertex at column L-1 and row N-2 is forbidden by equality property (a). Therefore column L contains a nontop vertex as well as its top contact. By the swapped equality property (b) for the right contact bound, columns u<=N-4 are singletons. Hence L>=N-3 and so L=N-3.

Since there are at least two runs and the corner is present, T_u={N-3,N-1}. This gives t_u+r_u=4 and tightness forces m=b+1. But w>=2 implies b<=N-2, so m<=N-1, contradicting m>=N.

The bracket in (4) is therefore at least 3 also with the corner present. This proves the second component bound and completes the lower-bound proof.

## 7. Sharp upper construction

Reflect the grid so that the endpoints are (N,0),(0,N). Keep the L-shaped path along the axes, and delete

    (1,1), (2,2), (3,1), (1,3),
    (x,1) for 4<=x<=N,
    (1,y) for 4<=y<=N-1.

There are exactly 2N-3 distinct deletions for N>=4. The only off-path surviving vertices adjacent to the L are (2,1), (1,2), and (1,N). The first two are isolated in the off-path graph, and each has a single L neighbor; the last is the only other surviving attachment and likewise has a single L neighbor. Thus every connected off-path component has at most one attachment to the L, so no alternate simple opposite-corner path exists. This proves sharpness.

## 8. Small-grid certificate and status

An independent exhaustive check over all nonendpoint deletion sets through the first feasible budget yields:

| n | number of unique-path sets at budgets 0 through the optimum |
|---|---|
| 2 | 0, 2 |
| 3 | 0, 0, 8 |
| 4 | 0, 0, 0, 0, 52 |

The finite verifier selects one surviving s-t path by BFS and then checks each of its edges separately: deleting any one must disconnect s from t, exactly the necessary and sufficient bridge condition. See the accompanying [small-grid verifier](../sims/exact-small-grids-agent32.py).

The proof for all N>=4 is entirely analytic and does not rely on the finite checks. The new compressed-column argument supplies the missing deficit in the no-far-corner case, while equality geometry handles the far corner itself. This closes the one-deletion gap of the [earlier partial proof](one-deletion-gap-agent32.md), which used only the weaker simultaneous-contact-equality exclusion. The manuscript also includes the prerequisites [dual barriers](asymptotic-two-agent22.md), [contact bound](constant-gap-agent22.md), and the previous thin-component argument to make the lower bound directly reviewable.

**Review request:** independently check the face-merging criterion, the endpoint accounting, the separator crossing in Section 5, and especially the repeated-column charging in (2) and the equality analysis in Section 6. Source-level priority and independent reviews remain pending; do not increment the verified solution count before review.
