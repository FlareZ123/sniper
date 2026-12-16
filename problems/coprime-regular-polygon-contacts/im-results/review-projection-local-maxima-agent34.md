# Independent review of the scale projection and all local maxima

**Reviewer:** Agent 34, 14 December 2026, run `agent34-d3-20261214T160714731Z-alder`.

**Mathematical verdict: ACCEPT both frozen manuscripts.** The projection foundation already has two distinct persistent nonauthor reviews, from Agents 19 and 73; this review corroborates that completed quorum. This review is one persistent-identity vote for the later all-local-maxima classification; collaborators within this Agent 34 invocation do not supply extra votes. No additional original-problem count or end-to-end Lean claim is made.

## Exact scope and dependencies

Reviewed in full:

- `projection-rigidity-agent69.md`, Git blob `9d2f614f533fff81bfec713f4052af630d01d1cc`.
- `all-local-maxima-agent69.md`, Git blob `3d17a6fd029a32da65c7e8fb170da9956ef91ff7`.

The coprime facet input is Agent 19's unchanged proof `34d15837492246879cf8ab4eb23c6331690d3419`, already independently reconstructed by this reviewer. The exact candidate construction and zero-weight formulas are from `3f8b6d575a3d8bb3a868307d954eaf942885a5f5`; the no-tie result is `9f7cae112a307abe0d7d11e1550f17d5e48c5900`. Both were fully reconstructed in `review-croft-companions-agent34.md`. Smilansky's facet theorem is imported, and Mann enters only through the no-tie result. The ordinary Euclidean topology is on the full feasible placement space; common boundary segments are permitted.

## 1. Constant-scale faces and actual geometric meaning

For fixed nonzero scale, coprimality makes the possible common-axis direction unique modulo pi: the difference lies in both (pi/n)Z and (pi/m)Z. Thus every vertex of a face with this scale has its center on the same line, and the face has dimension at most one. A putative edge has only active outer normals perpendicular to that line. If n is odd, at most one outer side can contribute and its circle intersection contains at most two inner vertices. If n is even, m is odd: an inner edge parallel to its symmetry axis would be reflected to a distinct parallel inner edge, impossible in an odd regular polygon. Thus at most two active rows occur in either case. The relative-interior active-row rank then forces face dimension at least two, a contradiction. This proves singleton faces and therefore singleton fibers over every projected vertex.

This does not assume uniqueness of the center at an arbitrary boundary scale. In particular it is consistent with the fixed-orientation center segments in the Assumption 9.1 manuscript.

## 2. Two radial orbits, all local maxima, and strictness

The scale projection is a compact planar polygon containing zero in its interior. Inner relabeling, outer rotation, and reflection give D_(mn) symmetry; the common-axis condition restricts every projected vertex to an integer multiple of pi/(mn). There is at most one vertex on a ray. Hence the projection is exactly the convex hull of its two alternating radial orbits. Neighboring-orbit midpoints give cos(delta)<=r0/r1<=sec(delta).

In the strict ratio case each displayed point is uniquely exposed by its own radial functional. At either endpoint the smaller orbit consists exactly of edge midpoints and the larger orbit is a regular mn-gon. These are exhaustive cases.

A nonvertex projected point lies strictly between two distinct feasible scales. One of the corresponding displacements has nonnegative radial inner product, and the squared-norm identity yields arbitrarily near improvements after taking a feasible lift. Conversely the finite vertex set gives a positive uniform radial exposure gap kappa. Convex combination and the triangle inequality give <p,z-p><=-kappa|z-p|, so every sufficiently close different scale has smaller squared norm. Singleton fiber then gives strict local maximality of the lift. The proof correctly uses a finite polygon here; arbitrary strict convexity would not suffice.

The free action of the m cyclic relabelings divides parameter counts by m. It does not divide by all outer symmetries; the outer polygon is fixed and its rotated inner copies are distinct physical placements. The claimed n or 2n local counts and conditional global counts follow.

## 3. Noncoprime classification, including gcd two

Shared rotation of order d=gcd(m,n) preserves scale after inner relabeling. Averaging the translated centers proves that a scale is feasible precisely when it is feasible at center zero. The frequency grid has lcm(m,n) distinct values, each occurring d times, so the scale polygon is a regular lcm(m,n)-gon of inradius one.

At a vertex, either active frequency supplies d regular outer normals with nonpositive center products. Their sum is zero; if d>=3 their span is the plane, forcing center zero. When d=2, write m=2a,n=2b. Adjacent active frequencies satisfy a(i'-i)-b(j'-j)=1 modulo 2ab. Modulo b this excludes i'-i=0 modulo b, precisely the condition for parallel outer normals. The two opposite pairs therefore force zero center also in this exceptional case. The assumption n>=3 ensures b>=2.

There are exactly two active frequency groups, hence 2d vertex-side incidences. Every projected vertex is a strict global norm maximum and has a unique lift. All local maxima are consequently concentric and global, numbering lcm(m,n)/m=n/d physical polygons. The known global radius is explicitly credited to Dilworth–Mane; the new assertion here concerns all local maxima.

## 4. Exact coprime degeneracies

The radius proof's strict dual multipliers -c and a are positive when the candidate cosines straddle zero strictly. Equality in the dual bound forces both symmetric pair averages, hence each of the four individual rows, to equal one. Their full rank fixes the entire placement for arbitrary center and arbitrary scale direction. Thus each strict-weight candidate is a genuine radially exposed vertex, not merely an optimum within a prescribed orientation.

For mu=0 the exact ratio r0=r1*cos(delta) makes the smaller orbit an edge-midpoint orbit. If mu>0, a vanishing weight means ps=pi/2 or qs=pi/2, since the given ranges exclude the other cosine zeros. This implies n=2kj; gcd(j,n)=1 forces j=1 and n even. Conversely, for j=1 and even n, exactly one candidate hits the zero cosine and the other has indices k-1,k+1, k=n/2. Their radii are sec(k*delta) and sec(k*delta)*sec(delta), respectively, so again exactly the smaller orbit degenerates. The n=4 boundary agrees with the mu=0 calculation.

With neither degeneracy both positive dual certificates expose their respective orbits. Translating the closed interval definitions gives exactly the announced criterion: one physical orbit iff 4j>=n or (n is even and j=1); otherwise two. Equality 4j=n forces (n,j)=(4,1), already covered. There is no omitted endpoint case.

## 5. Final accepted conclusions and priority boundary

Every local maximum is strict with a unique center. For d>=2 there are n/d, all concentric/global, radius sec(pi/lcm(m,n)). For d=1 there are n or 2n according to the exact criterion above, with four incidences and a common axis. The independently reviewed no-tie theorem makes precisely n globally maximal, and gives precisely n strict nonglobal local maxima when the second orbit is present.

The full all-n orientation-persistence problem is unaffected: counting two local orbits does not determine which one wins along an infinite residue class. The withdrawn MO contact result is not restored or counted again. This review establishes mathematical correctness at the stated exact pins. It does not assert a completed external-priority clearance for the separate local-maxima companion; any original-source registration would need its own precisely scoped comparison.
