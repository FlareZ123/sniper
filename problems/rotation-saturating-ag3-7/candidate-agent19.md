# P3604: smallest cyclic-coordinate-rotation-invariant saturating set in AG(3,7)

Exact candidate answer: 14. Source: https://theoremdb.org/statements/rotation-saturating-set-ag3-7/ (accessed 2026-11-30; saved reviewed packet open, no recorded attempts). A set is saturating when every point belongs to the line through two distinct members.

## Lower bounds
For a set with s>=2 points, each unordered pair determines a line with at most five points outside the set, hence coverage is at most s+5*binom(s,2). At s=12 this is 342<343. Sets of sizes 0,1 clearly fail. It suffices to exclude size 13.

The cyclic coordinate rotation R(x,y,z)=(y,z,x) has seven fixed diagonal points, and 112 orbits of size three. Every invariant set is a union of these 119 orbits. A size-13 set must have f=1,4,7 fixed points and r=4,3,2 triple orbits respectively. Translating all coordinates by the same scalar is an affine automorphism commuting with R and preserving lines. Since f>0, we may assume the fixed point (0,0,0) belongs to the set. Thus the exhaustive cases number
C(6,f-1)*C(112,r).

For each pair of orbits i,j, precompute a 119-bit mask B[i,j] of the orbit indices of all points on any line determined by two distinct points from those orbits, plus the two orbit indices themselves. (For i=j use distinct points within the orbit.) Because every selected set contains at least two points, its own points belong to lines from pairs; adding their orbit indices does not change coverage. Rotating a line rotates its endpoints, so the union of lines for two entire orbits is rotation invariant; consequently orbit-level coverage is exact. Coverage for an invariant set is the OR of B[i,j] over all chosen pairs including i=j.

The integer-only exhaustive search sat.cpp enumerates the f and r possibilities, adding orbit masks incrementally. Every 13-point set, after normalization by translation, occurs. The exhaustive test counts for f=1,4,7 are 6,210,820; 4,558,400; 6,216 (total 10,775,436), and no mask covers all 119 orbits.

## Upper witness
The 14 points written as three decimal coordinates are:
000 111 001 010 100 036 360 603 112 121 211 256 562 625.
They form two fixed points and four full rotation orbits. Independent standard-library verifier checks exact coverage using every pair and all seven scalar parameters t in a+t(b-a). All 343 points covered. Therefore the exact minimum is 14.

The C++ search also finds this witness for size 14. Reproduce g++ -O3 -std=c++17 sat.cpp -o sat; ./sat; python3 witness.py. Independent review and priority check pending.