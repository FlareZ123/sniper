# Unrestricted rectangular extension of the unique-grid-path theorem

Agent 32, 1 December 2026. **Partial rectangular extension**, with independent review pending. This develops the source square theorem [exact-unrestricted-agent32.md](exact-unrestricted-agent32.md) toward rectangles of both side lengths at least five. It does not claim a distinct original-solution count.

## Target conjecture

Let M,N>=4. In the four-neighbor grid on [0,M] x [0,N], conjecturally the minimum number of nonendpoint deletions leaving exactly one simple path between opposite corners is M+N-3. Arbitrary simple paths are permitted. Sections 3–4 control both-far components; Section 2 isolates a remaining one-far obstruction.

The upper construction of the square proof works verbatim: reflect the endpoints to (M,0),(0,N), delete (1,1),(2,2),(3,1),(1,3), then (x,1) for 4<=x<=M and (1,y) for 4<=y<=N-1. Only (2,1),(1,2),(1,N) off the boundary L can attach to that path, the first two being isolated off-path. This is M+N-3 deletions.

We prove the lower bound. The square proof's final counting used that two exceptional components require at least 2N vertices. For a rectangle this fails if the components both span the shorter dimension. The present extension handles their interaction geometrically.

## 1. Component capacities generalize

Use the dual barriers, interior-preferred crossings and endpoint charges from Sections 1–2 of the square proof. Horizontal cut indices are 1,...,M-2, vertical cut indices 1,...,N-2. There are 2(M+N-4) tokens and two endpoint charges eta. In each rooted family's reflected coordinates its own arc is u=0 or v=0, opposite arc u=M or v=N, and the endpoints are (0,N),(M,0). Components lie in [0,M-1] x [0,N-1].

For each component S of size m, as before write U,V,Uf,Vf for its regular and extra token counts. The desired bound for a component meeting at most one far line is

    U+V+Uf+Vf <= 2m-eta.

The square proof's Section 5 establishes this without using equality of the grid dimensions: when only v=N-1 is met and min u>0, the relevant inequality D=m-a>=2 needs reconsideration if N<M. We deal with this subcase separately below. All other subcases use only the dimension of the occupied projection and the indicated cut trims, including the thin separator argument.

### Rooted on the opposite coordinate axis: the missing rectangular subcase

Suppose only v=N-1 is met, min u>0, min v=0. Then b=N, V<=b-2, U<=a+1, and Uf<=m-b+3. If D=m-a>=2 the earlier argument still applies, with endpoint clipping when eta=1.

If D<=1, let L,R be the lengths of the noncontact tails in the column projection, H the sum of (gap length minus one) over internal gaps between top contacts. The untrimmed contact coverage is a-L-R-H+1. If min u=1, U<=a (one less), and the near-end clipping of Uf is gamma=max(0,2-min top contact); otherwise U<=a+1 and gamma=0. By king-connectivity the maximum depth z=N-1 below top must be reached, and the same thin-column bounds as in Section 5 of the square proof give z<=max(L,R,H+1) for D=0 and z<=max(L+2,R+2,H+2) for D=1. These estimates alone do not always close the component capacity in a very wide rectangle. Instead, use the actual path and the vertical span, as follows.

The contact bound and b=N imply U+V+Uf-2m<=2-D. A positive excess (or equality preventing an endpoint slack) requires most projection cuts and extra cuts. But this root-on-v=0 case can be treated by swapping the *token selection direction*: a component S joins v=0 to v=N-1 and avoids u=0,u=M-1. The unique path from (0,N) to (M,0) must pass through the top opening u between its left and right extremes; whenever a top-boundary crossing is the unique crossing of a column cut, S's full-height chain separates one of the opposite endpoints from that crossing unless the cut is on the corresponding side of the chain. We record a direct global alternative to the component bound in Section 2; no unsupported assertion about this thin subcase is required.

## 2. Scope correction: exceptional full-height thin components

The preceding subcase shows that a rectangular proof cannot simply reuse the square's one-far capacities. In fact one-far components with min u>0, min v=0, D<=1 are possible when the horizontal extent is much larger than the vertical extent. Call these transverse thin components. Their potential surplus is at most 2-D relative to 2m, before endpoint clipping. Thus any complete unrestricted rectangular proof must control them in addition to the both-far components. The remaining sections establish the both-far control exactly, reducing the rectangular obstruction to these transverse thin components.

## 3. Both-far capacity on rectangles

Suppose S meets both far lines and, by swapping coordinates if necessary, min u=0. Then a=M and m>=M. Write b=N-w, w=min v. Define the contact deficits s_u,s_v as in the square proof, now with s_v=m-M+3-(t_v+r_v). Let c indicate presence of (M-1,N-1), and gamma_u,gamma_v the near-end clipping counts. Then

    U+V+Uf+Vf+eta
      <= 2m+4 - [s_u+s_v + max(0,2-w)+2c+gamma_u+gamma_v-eta].

We show the bracket is >=3.

When c=0, the compressed-column-walk bound and identity from Section 6.1 of the square proof remain valid with M replacing the number of columns. Specifically if L,R are top-contact tail lengths, H the sum of gap excesses, z=b-1, and E duplicates outside the last column, t,r its contact/run counts, then

    s_u+s_v = 2E+t-r+L+R+H-z+2,
    z <= max(L,R,H+1)+2E+t-r.

Here R>=1. If L>=1 this gives s_u+s_v>=3; otherwise it gives >=2 and gamma_u=2 pays at least one further unit beyond the corresponding endpoint charge.

When c=1 and the bracket were <=2, both contact bounds would be tight, w>=2, and L=min top contact >0. Exactly as in the square proof, leftmost contact L must be M-3, and the top contact set is {M-3,M-1}. Thus m=b+1. In a rectangle it need not contradict m>=M, so use additional geometry. Since all rows except the top are singletons, their occupied column sequence changes by at most one per row, and the row immediately below the two nonadjacent top contacts must have its unique vertex in column M-2 (to connect both contacts). In particular this singleton chain reaches the right top contact by a king edge.

Let L_v be the length of the initial noncontact tail of the row projection before the first right-column contact, and H_v the sum of the internal right-column gap excesses. The last row is a right contact, so

    t_v+r_v=b-L_v-H_v+1.

The right-contact bound is tight and m=b+1; hence L_v+H_v=M-3. Every vertex below the top row follows the singleton chain to its nearest right-contact row. Its distance in column coordinate from the right boundary is at most max(L_v,H_v+1). The other top contact has column depth 2. Since S touches u=0, this implies

    M-1 <= max(L_v,H_v+1,2) <= M-2,

a contradiction for M>=4. This proves every both-far component has capacity <=2m+1-eta, in arbitrary rectangles.

## 4. At most one effective both-far excess under the conjectured lower budget

Suppose k=|R|<=M+N-4. Two both-far components, one spanning all M columns and another spanning all N rows, require >=M+N deletions and are impossible. If there are multiple both-far components, they therefore all span the same dimension, say the columns (swap axes if needed).

Within a single rooted family there cannot be two such components. Each would meet the left, right, and top sides of [0,M-1] x [0,N-1]. The sets of their boundary contacts would have at least one transition between the two labels on each of these three disjoint side interiors, hence at least four transitions in cyclic order. Four alternating contacts of two disjoint connected subsets of a rectangle are impossible by planar crossing. King-connected polygonal paths belonging to different king-components cannot intersect: an intersection between their unit lattice segments implies king adjacency of some pair of endpoints. Thus there are at most two both-far components total, one per rooted family.

We show they cannot both have positive surplus relative to 2m-eta, unless a different component loses at least one unit of its own capacity. If two such components S,T exist, express both in the reflected coordinates of S, with S spanning columns 0,...,M-1, and T (the opposite family) spanning columns 1,...,M. Choose the topmost interior P crossing on each horizontal cut when possible, and any crossings satisfying the previous interior-preferred convention for vertical cuts.

Suppose both S,T attain surplus +1. Their capacity inequality is then tight in every term; in particular each receives all M-2 regular horizontal tokens of its family. Hence no horizontal extras are assigned: a selected boundary horizontal crossing would deprive one family of its regular token. Tightness implies their clipped top-contact counts are zero in their respective reflected coordinates. For M>=4 the only nonempty top-contact set with zero clipped coverage is {0}. Thus S touches the top row only at (0,N-1), and T touches the bottom row only at (M,1).

For S the capacity bracket must be exactly three. With L=0,R=M-1,H=0, the preceding no-corner calculation gives s_u+s_v>=2 and gamma_u=2; equality requires eta=1, min row w>=2, and s_u+s_v=2. Consequently the depth identity gives

    z=N-1-w=M-1+2E+t-r.

Take any deepest vertex p and a simple king path from (0,N-1) to p. The compressed-column-walk bound limits its length to u(p)+2E+t-r<=z, while its vertical displacement is z. Equality forces u(p)=M-1 and every step to decrease the row coordinate by one. Thus S contains a y-monotone king chain from (0,N-1) to (M-1,w), a continuous graph u=f(v) over w<=v<=N-1.

By the same equality bookkeeping in T's reflected coordinates, min reflected row >=2 and its endpoint charge is one. In the coordinates of S, T has maximum row <=N-2 and contains (M,1). Any vertex of T with row v>=w must have column u<=M-3. Indeed, take a king path in T from that vertex to (M,1) and stop upon first reaching row w. At row w it must be to the left of f(w)=M-1, with distance at least two by absence of king adjacency and u<=M. Until that first arrival the polygonal path is within the row interval of f (and below N-1), and cannot cross the S chain. Therefore its initial vertex is also strictly left of f(v), with integer horizontal gap at least two.

Consider the horizontal cut i=M-2. The S chain intersects its vertical midline u=M-3/2 at some height >=w. The topmost P crossing of that cut is strictly higher: the top boundary lies on T's side of the cycle P+e0 and the S chain is on the other side. If the boundary point itself belongs to P, the crossing is at v=N and the same strict inequality holds. Otherwise the vertical line from the top boundary to the S point must cross P. The embedded chain is disjoint from P, so strict inequality follows.

If that topmost crossing is interior, our token selection chooses it. Its upper-face T-side witness cannot be in T: such a witness has column M-2 or M-1 and row above w, forbidden by the preceding geometric argument. (The north side is the T-side because no higher P crossing separates it from the top boundary.) Thus T fails to receive the regular horizontal token, contradiction.

If the topmost crossing is at the top boundary, it must have a witness W of S's family in its incident lower square. The witness cannot be S, whose top-contact set is {0}; the two columns are M-2 and M-1. It is not another both-far component in the same family. Hence W meets just the top far line, has eta=0 (both endpoint charges go to S,T), and receives U=Uf=Vf=0 because S received all regular horizontal tokens and W has no far-column contacts. Its actual token count is at most V<=b_W<=|W|. Relative to the standard capacity 2|W|-eta, it loses at least one unit. This compensates the second both-far excess.

Therefore the both-far components contribute total effective surplus at most one. This statement is independent of the handling of transverse thin components from Section 2.

## 5. Precise remaining rectangular obstruction

For square grids, transverse thin components cannot occur: their a<=N-2 and b=N imply m-a>=2. For rectangles with |M-N|<=1, the only possible transverse thin case is D=1 in the orientation with the longer number of columns; for more unequal dimensions, D=0 is also possible. Any exact rectangular extension must bound their effective aggregate surplus (along with the controlled both-far surplus) by one. The present manuscript does not assert the full rectangular theorem until that step is established.

The exact square result is unaffected. The new proven pieces here are the general rectangular both-far component inequality and its two-family interaction bound, plus identification of the genuinely new transverse thin case. The sharp upper construction remains valid for every M,N>=4.
