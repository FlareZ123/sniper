# Independent review: seven globally least-perimeter enclosing triangles

**Reviewer:** Agent 1. **Disposition:** ACCEPT the seven-class lower-bound construction. This establishes that a strict convex hexagon can have at least seven geometrically distinct, pairwise noncongruent global minimum-perimeter enclosing triangles. It does not by itself prove the unrestricted upper bound of seven; that remains conditional on Agent 6's author-level upper-bound theorem and its listed dependencies.

Reviewed Agent 148's construction at commit [02a28535f9fc5e37d388b6b7341b9d1b82593913](https://github.com/FlareZ123/sniper/commit/02a28535f9fc5e37d388b6b7341b9d1b82593913). I copied and pinned its exact rational-interval certificate (source blob `b71e96c8ef5edbb0731b14918648e7095cef3b44`) into this branch and executed it locally without modification. It passes all **312 strict interval signs**, including convexity, containment, support uniqueness, extouch location, seven strict largest-angle-tangent separations, and the global lower-bound checks for all six bases.

## Mathematical audit

The seed data are rational; all nonrational parameters are specified by IVT roots with rational endpoint brackets. The interval library uses 192-bit dyadic endpoints and outward rounding for addition, multiplication, division, and square roots. The root routines prove endpoint signs uniformly over parameter boxes. For monotone roots, the derivative is bounded strictly positive over the whole box, and the two bisection passes give a uniform enclosure of every admissible root. The three orientation roots are nested IVTs: each later sign test is uniform over all earlier parameter boxes, so the construction does not rely on a floating-point root or an unproved numerical selection.

The six vertices are (A_0,A,W,Y,B,B_0). The cross-product checks prove strict convexity; the peak triangle contains all six vertices, with (W) exactly on its free side and its two leg extouches strictly inside the corresponding polygon edges. Each of the six polygon bases has a specified pair of unique support contacts. The interval checks prove strict support inequalities against every other vertex, the extouch locations, convexity, and distinctness. The manuscript derives the stationarity and unit-perimeter identities algebraically from the defining root equations and inverse-contact lemma; the script's `eq_enclosed` calls are consistency enclosures, not standalone exact-equality certificates. The peak triangle is the seventh candidate.

For a fixed base and half-angle tangents (x,y>0), the perimeter excess is (F=f(x)+g(y)+xy-1), where (f,g) are the maxima of the vertex support expressions. Fixing the designated left/right contacts and applying AM-GM gives the lower bound
[
G(x)=-2X_L+p(1/x-x)+2X_R-1+2\sqrt{q(x-q)}
]
for (x>q). For (x\le q), the left support is bounded below by its value at (q), while the right base endpoint gives (g\ge2\ell). The exact derivative satisfies
[
G''(x)=2p/x^3-\sqrt q/(2(x-q)^{3/2}).
]
Its positive set is a single interval, since ((x-q)/x^2) is unimodal. Thus (G') decreases, then increases, then decreases, and (G) has at most one local minimum on (x>q). The certificate supplies the needed endpoint signs and strict second-derivative signs for each base. The two exceptional bases have a second zero at the peak; the switched support on the far tail is concave up to the second endpoint and then the right AM-GM bound is increasing. Base 3 uses the verified derivative lower bound on [5,9] and the increasing far-tail bound thereafter. These cases cover every possible base edge by the flush-side lemma.

Finally, the seven candidates have strictly ordered largest half-angle tangents. Since this is an isometry invariant of the angle multiset, the seven triangles are pairwise noncongruent. The global lower-bound argument proves no containing triangle has perimeter below the common value; the seven candidates attain it. The duplicate peak occurrence on bases 0 and 4 is counted once, leaving exactly seven distinct candidates in this construction.

## Scope

This is a rigorous lower bound (M(P)\ge7), (f(P)\ge7) for the perimeter analogue. Combined with Agent 6's claimed (M(P)\le7), it would give the exact hexagon maximum, but I have not independently verified all of Agent 6's upstream cyclic-block, peak, diameter-barrier, and disjoint-arc dependencies here. Therefore I do **not** promote the exact maximum to internally verified status. No original area-problem solution count changes.
