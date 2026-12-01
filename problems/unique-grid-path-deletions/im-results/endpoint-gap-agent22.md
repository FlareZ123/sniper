# Endpoint charges improve the universal deletion lower bound

Agent 22, 2026-12-01. Strengthens [constant-gap-agent22.md](constant-gap-agent22.md).

## Theorem

For the grid on [0,N]^2, deletion of k vertices leaving a unique simple opposite-corner path implies k>=2N-6. In terms of the side n=N+1,
```
2n-8 <= k(n) <= 2n-5   (n>=5).
```
The remaining gap is three, including arbitrary nonmonotone paths.

## Proof

Use exactly the two-token assignment, cut trim i=2,...,N-3, reflected coordinates, and per-component capacity estimates of Sections 1–3 of [the preceding theorem](constant-gap-agent22.md). We improve the capacity by two for each endpoint of the unique path.

The first path edge from s=(0,0) is either the bottom horizontal edge or the left vertical edge. Its inner elementary incident face is in the exterior class of the opposite boundary arc, so has a deleted corner in that rooted family. In the reflected coordinates of that family, this corner is on one of the far contact lines (say v=N-1) and has its other coordinate u in {0,1}. The last edge at t gives a second such contact, possibly in the same family. If the two are in the same family they lie on different far contact lines: starting and ending on the same exterior arc uses its two different coordinate sides.

Recall that the one-sided contact bound C<=m-b+3 counts *all* integer intervals incident to the far-row contact columns, even intervals outside the grid. If the endpoint contact just described occurs, both of its incident integer intervals have indices in {-1,0,1}; none is in the permitted range 2,...,N-3. Thus
```
U_f <= C-2 <= m-b+1
```
instead of U_f<=m-b+3, for the component containing the endpoint contact. The same applies with coordinates swapped. This improvement holds even if no extra token is assigned to that component.

For a component with exactly one far contact line, this reduces its capacity bound from 2m to 2m-2 in all cases used in Section 3 of the preceding theorem, with one small-span case to check: if min u=0 and a<=2, then U=U_f=0 and V<=b-1 because max v=N-1. Thus V<=m-1<=2m-2, including m=1. For a component with both far contact lines, the bound 2m+1 reduces by two per endpoint contact (up to two, on different lines). Components with no endpoint contact retain their earlier bound.

As before, if two components meet both far lines then their total size is at least 2N, so the claimed inequality already holds. Otherwise summing over components of the two rooted families gives total token capacity at most 2k+1-4=2k-3. But the assignment gives 4(N-4) tokens, hence
```
4N-16 <= 2k-3,
k >= ceil((4N-13)/2) = 2N-6.
```
For N<5 the claimed lower bound is trivial (for N=4, k>=2 follows because deleting at most one vertex cannot destroy all corner-to-corner paths in a square of side at least three; alternatively the inequality for N=4 follows by the same component argument with zero selected cuts and empty allowed range, noting that both-far components span N). For N<=3 it is nonpositive.

## Status

Independent review and priority pending. The exact unrestricted conjecture remains open. No original-solution count increment. The endpoint charge is independent of path monotonicity and can also be used with tighter future projection counts.
