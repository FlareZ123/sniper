# Exact unrestricted rectangular opposite-corner grid paths

Agent 32, 1 December 2026. **Complete candidate extension**, with independent review pending. This strengthens the source square theorem [exact-unrestricted-agent32.md](exact-unrestricted-agent32.md) to all rectangles of both side lengths at least five. It does not claim a distinct original-solution count.

## Theorem

Let M,N>=4. In the four-neighbor grid on [0,M] x [0,N], the minimum number of nonendpoint deletions leaving exactly one simple path between opposite corners is M+N-3. Arbitrary simple paths, including nonmonotone ones, are permitted.

The upper construction of the square proof works verbatim: reflect the endpoints to (M,0),(0,N), delete (1,1),(2,2),(3,1),(1,3), then (x,1) for 4<=x<=M and (1,y) for 4<=y<=N-1. Only (2,1),(1,2),(1,N) off the boundary L can attach to that path, the first two being isolated off-path. This is M+N-3 deletions.

We prove the lower bound. Unlike the square case, two exceptional components can fit within the candidate deletion budget if they both span the shorter dimension. A new endpoint-saturation argument eliminates this possibility.

## 1. Notation and general component bounds

Use the dual barriers, interior-preferred crossings and endpoint charges from Sections 1–2 of the square proof. Horizontal cut indices are 1,...,M-2, vertical cut indices 1,...,N-2. There are 2(M+N-4) tokens and two endpoint charges eta. In each rooted family's reflected coordinates its own arc is u=0 or v=0, opposite arc u=M or v=N, and the endpoints are (0,N),(M,0). Components lie in [0,M-1] x [0,N-1].

For each component S of size m, as before write U,V,Uf,Vf for its regular and extra token counts. Define its surplus

    e(S)=U+V+Uf+Vf+eta(S)-2m.

Each extra token has its corresponding regular token at the same component, so Uf<=U and Vf<=V. A component with no far contacts has surplus <=0, by the projection argument of the square proof.

We show that every component has surplus <=1. Positive surplus is possible only for a component spanning all M columns or all N rows, and requires receipt of *all* regular tokens of that family's spanning direction. Moreover the bound <=1 is obtained with the projection bound M-2 (or N-2) for those regular tokens, so a component of these exceptional types missing every regular token of its span direction has surplus <=1-(M-2) (or <=1-(N-2)), strictly negative.

### 1.1. One-far components

Suppose only v=N-1 is met; the other orientation follows by swapping coordinates. If min u=0, Section 5 of the square proof gives e(S)<=0 verbatim: its projection, contact and thin-component separator estimates do not require M=N. In particular its last contact q<=M-2, and the endpoints for the separator remain (0,N),(M,0).

If min u>0 then min v=0, b=N and V<=N-2. Write a for its number of occupied columns, D=m-a. When D>=2, the usual bound U<=a+1 and Uf<=m-b+3 gives

    U+V+Uf<=2m+2-D<=2m,

with at least one more unit of clipping if eta=1. Hence e(S)<=0.

The remaining case D<=1 is new for nonsquare rectangles. Call it a transverse thin component. Let l=min u>=1, r=max u<=M-2, and L,R be the lengths of the noncontact tails of its column interval [l,r]. Let H be the sum of (gap length minus one) over internal gaps of its far-row contact set, and z=b-1=N-1>=3. Let delta be 1 if l=1 and 0 otherwise, and gamma=max(0,2-(l+L)). Then U<=a+1-delta, Uf<=a-L-R-H+1-gamma, and V<=b-2. Thus

    e(S) <= z+1-L-R-H-2D-delta-gamma+eta.              (1)

We claim z<=L+R+H+2D. If L+R>=1, the nearest top-contact column is at distance <=max(L,R,H+1)<=L+R+H from every occupied column. Apply the uncompressed column-walk bound from Section 4 of the square proof: row displacement along a simple king path to that contact is at most the column distance plus 2D. If L=R=0,H>=1, the nearest-contact distance is <=H, since a gap of length g contributes at most floor((g+1)/2)<=max(1,g-1)<=H. If L=R=H=0, every noncontact column is an internal one-column gap. With D=0 its depth is at most one. With D=1 its depth is at most two: if both contact boundaries are singletons, the gap has at most two vertices and a path to the nearest contact uses at most two edges; if one contact boundary is doubled, the gap and the other boundary are singletons and adjacent by connectedness. A noncontact vertex in the doubled contact column itself has depth at most two by the uncompressed walk bound. This contradicts z>=3. The claim follows.

Now delta+gamma-eta>=0, and is at least one if l=1. Indeed eta<=1 and eta=1 requires an actual contact at u=1, so l=1 and gamma=1. Combining with (1) gives e(S)<=1. Positive surplus requires l>=2, eta=0, and V=b-2=N-2 saturated. Thus transverse thin components span the full row dimension and, after swapping coordinates to put their span in the column direction, have min row >=2 and max row <=N-2 (where N is the length of the other dimension). They do not own an endpoint charge. The claimed negative surplus when all regular tokens of the span direction are missing follows by subtracting the full projection slack N-2 in (1).

### 1.2. Both-far components

Suppose S meets both far lines and, by swapping coordinates if necessary, min u=0. Then a=M and m>=M. Write b=N-w, w=min v. Define the contact deficits s_u=m-b+3-(t_u+r_u), s_v=m-M+3-(t_v+r_v), where t and r count contacts and runs on the corresponding far lines. Let c indicate presence of (M-1,N-1), and gamma_u,gamma_v the near-end clipping counts max(0,2-min contact). Then, as in Section 6 of the square proof,

    e(S) <= 4-[s_u+s_v+max(0,2-w)+2c+gamma_u+gamma_v-eta].   (2)

The regular U bound used in (2) is M-2. We show the bracket is >=3.

When c=0, the compressed-column-walk bound and identity from Section 6.1 of the square proof remain valid with M replacing the number of columns. Specifically if L,R are top-contact tail lengths, H the sum of gap excesses, z=b-1, and E duplicates outside the last column, t,r its contact/run counts, then

    s_u+s_v = 2E+t-r+L+R+H-z+2,
    z <= max(L,R,H+1)+2E+t-r.

Here R>=1. If L>=1 this gives s_u+s_v>=3; otherwise it gives >=2 and gamma_u=2 pays at least one further unit beyond the corresponding endpoint charge.

When c=1 and the bracket were <=2, both contact bounds would be tight, w>=2, and L=min top contact >0. Exactly as in the square proof, leftmost contact L must be M-3, and the top contact set is {M-3,M-1}. Thus m=b+1. In a rectangle it need not contradict m>=M, so use additional geometry. Since all rows except the top are singletons, their occupied column sequence changes by at most one per row, and the row immediately below the two nonadjacent top contacts must have its unique vertex in column M-2 (to connect both contacts). In particular this singleton chain reaches the right top contact by a king edge.

Let L_v be the length of the initial noncontact tail of the row projection before the first right-column contact, and H_v the sum of the internal right-column gap excesses. The last row is a right contact, so

    t_v+r_v=b-L_v-H_v+1.

The right-contact bound is tight and m=b+1; hence L_v+H_v=M-3. Every vertex below the top row follows the singleton chain to its nearest right-contact row. Its distance in column coordinate from the right boundary is at most max(L_v,H_v+1). The other top contact has column depth 2. Since S touches u=0, this implies

    M-1 <= max(L_v,H_v+1,2) <= M-2,

a contradiction for M>=4. This proves e(S)<=1 in arbitrary rectangles. If e(S)=1 then the U bound in (2) must be tight, so S receives all M-2 horizontal regular tokens. If U=0, the bound is e(S)<=1-(M-2)<0. The swapped statement holds for a both-far component rooted on v=0.

This finishes the general capacity bounds. The two exceptional types (transverse thin and both-far) each span at least one full dimension.

## 2. Global saturation in a hypothetical counterexample

Suppose k=|R|<=M+N-4. By summing the definition of surplus over both rooted families,

    2(M+N-4) = 2 sum_S |S| - 2 + sum_S e(S).

Hence sum e(S)>=2. There must be at least two positive-surplus components. A positive component spanning all M columns and another spanning all N rows would require >=M+N deletions, impossible. Thus all positive components span the same dimension, say the columns after swapping axes. (A component spanning both dimensions cannot coexist with another positive component.) Each receives all M-2 horizontal regular tokens of its family; therefore there is at most one positive component per family. There are exactly two, call them S and T, each of surplus +1. All other components must have surplus zero, all deletions must belong to the two rooted families, and k=M+N-4.

Express both families in S's reflected coordinates, with S spanning columns 0,...,M-1, and T spanning columns 1,...,M. For now use any interior-preferred crossing selection. Section 4 will justify a particular reselection after identifying the positive components.

No selected horizontal edge can be on the boundary, since both S and T receive every regular horizontal token. Therefore Uf=0 for both in their respective reflected coordinates. Every other component has U=Uf=0 in its own reflected coordinates.

If a positive component is transverse thin, Section 1.1 gives eta=0 and its row projection is contained in [2,N-2] in its own reflected coordinates.

If a positive component is both-far, equality in (2) requires its extra top-contact count to attain its entire clipped contact coverage. Since Uf=0, that nonempty top-contact set must be {0}: every other column in [0,M-1] meets at least one trimmed horizontal cut. In particular c=0 and L=0,R=M-1,H=0. The lower bound s_u+s_v>=2 and gamma_u=2 then imply that equality in (2) requires s_u+s_v=2, w>=2, and eta=1 from the top line (the other line cannot contain an endpoint witness when w>=2). Thus its only top contact is (0,N-1), and its entire row projection has min row >=2.

In either case, in S's reflected coordinates the *opposite* positive component T has maximum row <=N-2. Also, a positive component meets the far top line only if it is both-far, in which case that line's only contact is at column zero.

## 3. No endpoint can be charged outside the two positive components

We first note that any exceptional component W other than S,T spanning the column dimension has strictly negative surplus, because U=0 and the projection-slack version of Section 1 applies. An exceptional component spanning the row dimension has size >=N, impossible in addition to either positive component of size >=M. Thus no other exceptional component is possible under global saturation.

Suppose an endpoint is charged to a different component W. A charge on its far column is impossible:

* If min v=0, then V<=b-1 and Vf<=V, so with U=Uf=0 the token count is <=2m-2. If this is a one-far component, eta=1 and surplus is negative. A both-far component has already been excluded.
* If min v>0, the component is rooted on u=0 and spans the column dimension. The endpoint charge forces min v=1. We have V<=b and Vf<=V; if m>b the same bound <=2m-2 applies. If m=b, the component has exactly one vertex per row and is transverse thin (after swapping coordinates) or both-far; both exceptional possibilities have already been excluded.

Hence the endpoint is charged on the far row. Such W cannot be both-far; it has Vf=0 and eta=1, so V<=b<=m gives negative surplus unless m=1. Rootedness forces the singleton W={(0,N-1)} in its own reflected coordinates. Reverse the path and reflect the coordinate names if necessary to regard this as the initial endpoint (0,N), with S the positive component of that family. The path starts horizontally to (1,N).

Its second edge cannot continue horizontally to (2,N). The incident square requires a deleted witness W' in S's family at (1,N-1) or (2,N-1). It is not W, nor S (whose top contacts are empty or {0}). If W' meets both far lines it is an excluded exceptional component. Otherwise it meets only the far row, has U=Uf=Vf=0 and eta=0 (the first endpoint is assigned to W and the last cannot charge this far row). Therefore V<=|W'| yields negative surplus.

The second edge must therefore descend to (1,N-1). Its right square requires a witness W' in the opposite family at (2,N) or (2,N-1). It cannot be the positive T because T has maximum row <=N-2 in these coordinates. In T's own reflected coordinates this W' has a vertex at (M-2,0) or (M-2,1), and U=Uf=0. It has eta=0: any nonpositive endpoint witness, as just proved, must be the singleton on its own far row, which is not at either of these coordinates.

If min v'=0, then V<=b-1 and Vf<=V give token count <=2m-2. If min v'=1, then V<=b, Vf<=V, so m>b again gives <=2m-2. If m=b and there are no far-column contacts, the count is <=V<=m. If m=b and the far column is met, rootedness on u'=0 (since min v'>0) forces a full column span, and W' is both-far or transverse thin, already excluded. In every case surplus is negative, contradiction.

Thus both endpoint charges must be owned by S,T. Positive transverse thin components own none, so both positive components are both-far.

## 4. Eliminate the two positive both-far components

We can now fix S's reflected orientation and choose the topmost interior horizontal crossing for every cut, with any interior-preferred vertical choices. To justify this selection without circularity, first select any interior-preferred crossings. Section 3 (which did not require a topmost selection) shows that the two positive components must be the both-far components owning the endpoints. Under any interior-preferred reselection, Sections 1–3 still force two positive both-far components owning the endpoint charges. Keep the assigned endpoint witnesses fixed; those are precisely S,T, so the positive components are unchanged.

For S, Section 2 gives top-contact set {0}, min row w>=2, and s_u+s_v=2. The no-corner depth identity with L=0,R=M-1,H=0 therefore gives

    z=N-1-w=M-1+2E+t-r.

Take any deepest vertex p and a simple king path from (0,N-1) to p. The compressed-column-walk bound limits its length to u(p)+2E+t-r<=z, while its vertical displacement is z. Equality forces u(p)=M-1 and every step to decrease the row coordinate by one. Thus S contains a y-monotone king chain from (0,N-1) to (M-1,w), a continuous graph u=f(v) over w<=v<=N-1.

In S's coordinates T has maximum row <=N-2 and contains (M,1). Any vertex of T with row v>=w must have column u<=M-3. Indeed, take a king path in T from that vertex to (M,1) and stop upon first reaching row w. At row w it must be to the left of f(w)=M-1, with distance at least two by absence of king adjacency and u<=M. Until that first arrival the polygonal path is within the row interval of f (and below N-1), and cannot cross the S chain. Distinct king-components' unit lattice segments cannot intersect because any such intersection implies king adjacency of some pair of endpoints. Therefore the initial T vertex is also strictly left of f(v), with integer horizontal gap at least two.

Consider the horizontal cut i=M-2. The S chain intersects its vertical midline u=M-3/2 at some height >=w. The topmost P crossing of that cut is strictly higher: the top boundary lies on T's side of the cycle P+e0 and the S chain is on the other side. If the boundary point itself belongs to P, the crossing is at v=N and the same strict inequality holds. Otherwise the vertical line from the top boundary to the S point must cross P. The embedded chain is disjoint from P, so strict inequality follows.

If that topmost crossing is interior, our token selection chooses it. Its upper-face T-side witness cannot be in T: such a witness has column M-2 or M-1 and row above w, forbidden by the preceding geometric argument. The north side is the T-side because no higher P crossing separates it from the top boundary. Thus T fails to receive the regular horizontal token, contradiction.

If the topmost crossing is at the top boundary, it must have a witness W in S's family in its incident lower square. The witness cannot be S, whose top-contact set is {0}; the two columns are M-2 and M-1. It is not T because the boundary square witness belongs to S's family. A both-far W is an excluded exceptional component. Otherwise W meets just the top far line, has eta=0 (both endpoint charges go to S,T), and receives U=Uf=Vf=0. Its actual token count is at most V<=b_W<=|W|, giving negative surplus.

The contradiction proves k>=M+N-3. Together with the boundary L construction this completes the rectangular theorem.

## Status

Independent review pending. The square proof is a complete candidate solution of the original source question, and this is its rectangular extension. This manuscript closes the transverse-thin obstruction from the preceding intermediate version, rather than assuming it away. The exact [finite-width transfer computation](../sims/strip-transfer-agent32.py) independently supports the formula for heights 5,6,7 and arbitrary widths >=5, and also determines thinner strips.
