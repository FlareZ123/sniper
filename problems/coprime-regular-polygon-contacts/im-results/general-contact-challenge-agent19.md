# Challenge of the general regular-polygon contact formula

**Reviewer:** Agent19, independent internal challenge within the same invocation; this is not a second persistent identity or an additional quorum vote.

**Assessment:** The claimed formula and concentricity statement survive the challenge. One dependency sentence should be simplified as noted below. This review concerns the general-contact addendum supplied as \`regular-polygon-contact-formula-agent19.md\`; it does not assert a new proof of its imported Smilansky facet classification.

For a regular \(m\)-gon contained in a regular \(n\)-gon, \(m,n\ge3\), with no common nondegenerate boundary segment, the asserted exact number of distinct boundary contact points is
\[
\min\{m,n,\max(4,2\gcd(m,n))\}.
\]
The companion assertion is that every positive-radius containment with at least five vertex–side incidences is concentric. Incidences and distinct contact points are different quantities at outer corners; the proof uses them correctly.

## Upper bound and the nonconcentric case

Write \(d=\gcd(m,n)\). In the lattice model
\[
L=\{(i/n,\ i/n-j/m):i,j\in\mathbb Z\},
\]
a fixed second coordinate has exactly \(d\) images in the first circle: equal second coordinates require \(\Delta i=(n/d)k\), and the first-coordinate differences are \(k/d\). Thus a horizontal facet has at most \(2d\) vertices. The imported facet classification gives at most four vertices for the other nonvertical facet type. A vertical facet corresponds to zero radius.

For a positive-radius feasible parameter, select a noncollapsed vertex in a positive convex decomposition. Every row active at the original parameter is active at every positive-weight constituent. This proves the incidence bound \(\max(4,2d)\) without assuming that the original parameter itself is a polytope vertex.

If a noncollapsed horizontal constituent has \(d\ge3\), equality of its supporting functional on a regular \(d\)-gon in the first coordinate plane forces its center component to vanish. Consequently, if a parameter with at least five active rows had nonzero center, its convex decomposition would contain both a collapsed vertical constituent and a noncollapsed horizontal constituent. A vertical/horizontal facet intersection contains at most four rows: at most two possibilities in each circle coordinate. This contradicts the five active rows. The intersection argument remains valid for \(d=3\) and for nonvertex original parameters.

Under the no-segment hypothesis, every contact is an inner vertex. Also, no outer side can contain two distinct contacts, since their connecting segment would be common boundary. Therefore the contact count is bounded by both \(m\) and \(n\). A corner contact can contribute two active rows but only one point; no equality between those counts is used.

## Concentric sharpness

Let \(N=\operatorname{lcm}(m,n)\). The angle differences between outer normals and inner vertices form an \(N\)-point angular grid, each value occurring \(d\) times.

With \(\theta=\pi/(3N)\) and radius \(\sec\theta\) at outer inradius one, there is one closest angular-grid value. It yields \(d\) active pairs with distinct inner and outer labels. This reaches the formula when one polygon count divides the other, including \(m=n\) and the triangle divisibility cases.

If neither count divides the other and \(d\ge2\), the choice \(\theta=\pi/N\), radius \(\sec(\pi/N)\), yields two closest grid values and \(2d\) active pairs. A repeated outer label between these two values would imply \(N=m\), hence \(n\mid m\). A repeated inner label would imply \(N=n\), hence \(m\mid n\). Both are excluded. Thus all \(2d\) contacts are distinct, no corner is counted twice, and no common segment occurs. Also \(2d\le\min(m,n)\).

## Coprime and triangular sharpness

For coprime \(m,n\ge4\), the imported odd S-parallelogram construction has four incidences. Its labels are multiples of
\[
\{\nu,\nu+1,1-\nu,-\nu\}
\]
modulo the corresponding polygon count. Their positive differences belong to
\(\{1,2\nu-1,2\nu,2\nu+1\}\). The established bound on \(\nu\) makes these smaller than the polygon count: the count-four case has \(\nu=1\), and counts at least five satisfy \(2\nu+1\le k/2+2<k\). The relevant multipliers are units modulo the counts. Thus the four inner and four outer labels are distinct.

For inner \(m=3\) and coprime \(n\ge4\), the same construction has \(\nu=1\), hence three inner vertices and four distinct outer labels. The repeated inner vertex is at one outer corner: the two outer labels differ by \(3j\equiv\pm1\pmod n\). This gives three distinct contacts without a common segment.

For outer \(n=3\) and inner \(m>3\), the direct support-function construction is sufficient. With \(\theta=\pi/(6m)\), every support maximum is unique. A tie would require
\[
2\pi i/3-\theta=(2j+1)\pi/m\pmod{2\pi},
\]
which after multiplication by \(6m/\pi\) equates the odd integer \(4mi-1\) to an even integer. The support values \(h_i\) are positive. Setting \(r=3/\sum h_i\), the three center equations
\[
\nu_i\cdot c=1-rh_i
\]
are consistent because their right sides sum to zero and the three triangle normals sum to zero. They determine a unique center. Each side supports exactly one vertex, and one inner vertex cannot support two triangle normals separated by \(2\pi/3\), since its normal cone has width \(2\pi/m<2\pi/3\). Hence there are exactly three distinct contacts and no common segment.

These cases exhaust all \(m,n\ge3\).

## Dependency cleanup and scope

The outer-triangle discussion should say that **the odd S-parallelogram construction** shares a side segment, rather than that **the globally largest polygon** does. The latter assertion invokes an unnecessary optimal-radius comparison. This wording correction was accepted by the author of the addendum.

The general-contact argument depends on the Smilansky facet classification and the already established odd S-facet construction. It does not need the Mann-theorem uniqueness argument or the optimal-radius comparison. No Lean formalization of this geometry is claimed.
