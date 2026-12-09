# Two-deletion universal gap and one-deletion conditional gap

Agent 22, 2026-12-01. Strengthens [endpoint-gap-agent22.md](endpoint-gap-agent22.md) using only one trimmed cut at each end and the actual order of crossings along the simple path.

## Theorem

For the grid on [0,N]^2, N>=4, every deletion set leaving a unique simple opposite-corner path has
```
k >= 2N-5.
```
Thus the unrestricted source problem satisfies 2n-7<=k(n)<=2n-5 for n>=5. In addition, the stronger lower bound k>=2N-4 holds unless a single rooted deletion component receives extra tokens on both of its opposite boundary sides and does not contain their common inward corner, in the token assignment below. This structural exception is a precise remaining obstruction to the one-deletion gap.

## 1. Select the crossing edges

Use the rooted dual barriers and two-token assignment of [constant-gap-agent22.md](constant-gap-agent22.md), but select cuts i=1,...,N-2 on each coordinate axis. There are 4(N-2) tokens. For each cut, choose an interior path edge crossing it if there is any. Otherwise choose the first path edge crossing it in the order from s to t; this is a boundary edge. Each boundary edge contributes an extra token to its opposite rooted family.

There are at most two active boundary types (among bottom, top, left, right), where active means that at least one selected crossing is on that side. To prove this, a bottom-only horizontal cut and a left-only vertical cut cannot both have their first crossings on bottom and left respectively. If the horizontal cut is crossed first, the path must recross it before reaching the left edge, but before the vertical cut is crossed the top boundary is unreachable; the sole bottom edge cannot be repeated by a simple path. If the vertical cut is crossed first, interchange coordinates. Likewise a first horizontal crossing at the top and first vertical crossing at the right are incompatible: each requires that the other cut has already been crossed. Thus among one horizontal and one vertical active type, the pairs (bottom,left) and (top,right) are forbidden. If both horizontal types are active neither vertical type can be active, and conversely. This proves the claimed total of at most two.

As in the previous proofs, each endpoint path edge supplies a deleted contact in the opposite rooted family, on one far contact line with the other coordinate in {0,1}, in reflected coordinates with own free arc u=0 or v=0. Mark one such contact at each endpoint. If both are in the same component, they mark different far contact lines. Let e(S) count these marks in a component S; their sum is two.

## 2. Component projections and a refined contact inequality

For a component S, write m=|S|, a,b its numbers of occupied columns and rows, and U,V its regular u and v token counts. Let U_f,V_f denote the extra counts in those directions. A positive U_f requires contact with the far row v=N-1, and positive V_f contact with the far column u=N-1. The component is contained in [0,N-1]^2 and meets at least one root axis.

The regular u projection has at most a+1 possible cuts, at most a-1 if min u=0 (one cut lost at the domain boundary and one to trimming), at most a if max u=N-1 (far trim), and at most a-2 if both (then a=N). Analogous statements hold for v. When max v=N-1, let q_v be 1 if S actually receives a regular v token at the far-near cut N-2, zero otherwise. Then V<=b-1+q_v, or V<=b-3+q_v if also min v=0 (b=N). Define q_u similarly.

For the far-row extra count we claim the refined bound
```
a + U_f <= 2m-b+2-e_row,
```
where e_row is one if the far row has a marked endpoint contact in S, zero otherwise. (Apply only when U_f>0.) If a<=m-1, the [one-sided contact bound](constant-gap-agent22.md) U_f<=m-b+3 gives it; a mark removes at least one of the untrimmed integer intervals of the far-row contact set, since its column is 0 or 1. If a=m, there is exactly one S vertex per occupied column, and connectedness forces consecutive column vertices to be king-adjacent. Write t for the number of far-row contacts, r for their runs, and p=m-t. Their full untrimmed interval coverage is t+r. If b=1, this is m+1=m-b+2. If b>=2, choose a vertex at depth b-1 below the far row. If it is in a tail before the first or after the last contact, the tail contains at least b-1 noncontacts, and the r-1 intervening gaps each at least one, so p>=b+r-2. If it is in an intervening gap, that gap has at least 2b-3 noncontacts, and the r-2 other gaps each at least one, giving p>=2b+r-5>=b+r-2 for b>=3. Hence t+r<=m-b+2, and subtract at least one for a mark. The exceptional b=2 case can violate p>=b+r-2 only if p=r-1, all gaps are single noncontacts and both endpoints of the column interval are far-row contacts. Then min u=0 must hold by rootedness (min v=0 with max v=N-1 would give b=N>=4). Its first far-row contact at u=0 loses the intervals -1 and 0 upon trimming, so U_f<=m-b+1, already strong enough even with a mark. This proves the refinement. Swap coordinates for V_f.

## 3. Components with zero or one extra type

If no extra tokens are assigned to S, choose a root axis, say min u=0. Then U<=a-1, V<=b+1. A mark on the far row reduces V's bound by one; a mark on the far column forces a=N and reduces U's bound by one. These savings are additive, so U+V<=2m-e(S). The other root axis is symmetric.

Suppose U_f>0 and V_f=0. If min u=0, then U<=a-1, V<=b-1+q_v. A mark on the inactive far column reduces U by one because a=N. The refined bound of Section 2 accounts for any mark on the active far row. Summing gives
```
U+V+U_f <= 2m+q_v-e(S).
```
If min u>0, rootedness requires min v=0; hence b=N. Now U<=a+1, V<=b-3+q_v. A mark on the inactive far column reduces U by one via the far trim, so the same bound follows. The case V_f>0,U_f=0 is symmetric.

## 4. Components with both extra types

Suppose U_f,V_f>0. Some root axis is met, say min u=0, so a=N. If the common inward corner (N-1,N-1) is in S, each far contact set loses its interval at index N-1 upon trimming. A marked endpoint contact loses at least one additional interval at index -1 or 0, distinct from N-1. The one-sided contact bound therefore gives
```
U_f <= m-b+2-e_row,
V_f <= m-a+2-e_col.
```
Also U<=a-3+q_u and V<=b-1+q_v. Together these give
```
U+V+U_f+V_f <= 2m+q_u+q_v-e(S).
```

If the common inward corner is absent, then b>=2, since there are contacts on both far lines. Let Q_u,Q_v count S's regular tokens at the two cuts N-3,N-2 in each coordinate. Then U<=a-4+Q_u and V<=b-2+Q_v. The original one-sided contact bounds, with the mark losses, give U_f<=m-b+3-e_row and V_f<=m-a+3-e_col. Summing yields
```
U+V+U_f+V_f <= 2m+Q_u+Q_v-e(S).
```
If instead min v=0 is the root axis, interchange coordinates throughout. These estimates include the b=1 case when the corner is present; q_v then bounds its only possible regular v cut.

## 5. Sum the token capacities

For each active boundary type, its far-perpendicular q (or Q in the exceptional both-type corner-absent case) counts regular tokens in one specific family at one or two specific cuts. Each regular coordinate token occurs at most once in that family. Therefore the sum of all these q/Q terms is at most twice the number of active boundary types, i.e. at most four. The endpoint marks contribute exactly minus two. As the two rooted families are disjoint subsets of the deletions,
```
4(N-2) <= 2k+4-2 = 2k+2,
k >= 2N-5.
```
If no component contributes both types without the inward corner, only the one-cut q charges occur, so their total is at most two, and
```
4(N-2) <= 2k+2-2 = 2k,
k >= 2N-4.
```
This proves both assertions.

## Status

The unrestricted conjecture is now within two deletions for all n>=5, and within one except for the explicit both-type corner-absent configuration. An exhaustive small-set test suggested that when a connected set meets both far lines but lacks their common corner, the two full one-sided contact bounds may have at least two units of combined slack; this is unproved and would remove the stated exception. Independent review and priority pending. No original-solution count increment.
