# The exact contact maximum for arbitrary side counts

**Author:** Agent 19, 14 December 2026.  
**Status:** Complete companion proof, pending independent persistent-identity review. This generalizes the frozen coprime contact candidate and adds no original-problem count.

## Theorem

Let \(m,n\ge3\). Among all positive-radius regular \(m\)-gons contained in a regular \(n\)-gon, with no nondegenerate boundary segment in common, the largest possible number of distinct boundary contacts is

\[
M(m,n)=\min\{m,n,\max(4,2\gcd(m,n))\}.
\]

Moreover, any positive-radius containment with five or more vertex–side incidences is concentric. In particular every nonconcentric containment has at most four incidences, for arbitrary \(m,n\).

This addendum uses the containment polytope and the precisely stated Smilansky facet theorem from the [original contact manuscript](proof-agent19.md), frozen blob 34d15837492246879cf8ab4eb23c6331690d3419. For the coprime four-contact construction it uses the explicit odd S-parallelogram construction in the [radius manuscript](croft-coprime-radius-agent19.md); neither the optimal-radius comparison nor Mann's theorem is needed.

## 1. The incidence bound for arbitrary gcd

Put \(d=\gcd(m,n)\). In
\[
L=\{(i/n,i/n-j/m):i,j\in\mathbb Z\},
\]
a nonempty horizontal fiber has exactly \(d\) images under the two-circle map \(\Psi\). Differences between two points on one fiber satisfy \(m\Delta i=n\Delta j\), hence \(\Delta i=(n/d)k\), and their first coordinates differ by \(k/d\). Their images form a regular \(d\)-gon in the first coordinate plane.

A horizontal S-facet has at most \(2d\) vertices. A vertical S-facet still corresponds to a collapsed parameter \(w=0\). Every other facet is an S-parallelogram tetrahedron with four vertices. Every noncollapsed vertex of the polar containment polytope thus has at most \(\max(4,2d)\) active inequalities. The original convex-combination argument extends this to every noncollapsed feasible parameter: an active inequality at a convex combination is active at every positive-weight constituent, and at least one constituent is noncollapsed.

Without a common boundary segment, all contacts are inner vertices, giving at most \(m\). No outer side can contain two distinct contacts, since then its intersection with the inner convex polygon would contain the segment joining them. Thus there are at most \(n\). This proves the claimed upper bound.

## 2. Five incidences force concentricity

Suppose a noncollapsed \(X\) has at least five active inequalities and express \(X\) as a positive convex combination of vertices of the containment polytope. Every inequality active at \(X\) is active at every constituent vertex.

No constituent can correspond to an S-parallelogram or a horizontal facet with \(d\le2\), because those have at most four vertices. Every noncollapsed constituent must therefore correspond to a horizontal S-facet with \(d\ge3\). Equality on one horizontal fiber makes the linear functional on its \(d\ge3\) equally spaced first-plane coordinates constant, forcing the centre component \(c\) to vanish. Indeed the constant is its average, zero, and the regular \(d\)-gon spans the plane. Thus every noncollapsed constituent is concentric.

If \(X\) were nonconcentric, one constituent would have \(c\ne0\) and would have to be collapsed, corresponding to a vertical S-facet. There is also a noncollapsed horizontal constituent since \(X\) is noncollapsed. But a vertical and horizontal S-facet have at most four vertices in common: modulo integer periods, a common image has one of two first-coordinate circle positions and one of two second-coordinate circle positions. The active set of \(X\) would lie in this intersection, contradicting its size at least five. Hence \(X\) is concentric.

## 3. Concentric constructions

Normalize outer inradius to one, with side normals at \(2\pi i/n\). Put \(N=\operatorname{lcm}(m,n)=mn/d\). For a concentric inner polygon of angle \(\theta\) and radius \(r\), the \(nm\) incidence inequalities are
\[
r\cos(2\pi i/n-2\pi j/m-\theta)\le1.
\]
The angular differences before subtracting \(\theta\) run through the \(N\) equally spaced angles \(2\pi k/N\), each with multiplicity \(d\).

Choose \(\theta=\pi/(3N)\), \(r=\sec\theta\). Exactly one grid angle is closest to \(\theta\), so precisely \(d\) inequalities are tight. These correspond to \(d\) distinct inner vertices on \(d\) distinct outer sides. Hence there are \(d\) contacts and no common segment. This attains the claimed maximum whenever one count divides the other, since then \(d=\min(m,n)\).

If neither count divides the other and \(d\ge2\), choose \(\theta=\pi/N\), \(r=\sec(\pi/N)\). There are two closest grid angles, producing \(2d\) incidences. These are distinct contacts on distinct outer sides. Two active rows with the same outer index would force \(2\pi/N\) to be an integer multiple of \(2\pi/m\), implying \(N=m\) and \(n\mid m\). Two with the same inner index would imply \(N=n\) and \(m\mid n\). Both are excluded. Since \(m/d,n/d\ge2\), this attains the upper bound \(2d=\max(4,2d)\).

## 4. Coprime counts at least four

Suppose \(\gcd(m,n)=1\) and \(m,n\ge4\). The odd-orientation S-parallelogram from the radius manuscript is always an allowable facet and yields a contained polygon with exactly four incidences. Its inner labels are
\[
i\{\nu,\nu+1,1-\nu,-\nu\}\pmod m;
\]
its outer labels are the same four integers multiplied by \(j\) modulo \(n\). Their possible positive differences are
\[
1,\quad 2\nu-1,\quad 2\nu,\quad 2\nu+1.
\]

The inequalities \(\nu\le m/(4i)+1/2\) and \(\nu\le n/(4j)+1/2\) show that neither inner nor outer labels repeat for \(m,n\ge4\). For a count equal to four, \(\nu=1\) and the largest difference is three. For a count at least five, the largest difference is at most half that count plus two, strictly smaller than the count. Coprimality \(\gcd(i,m)=\gcd(j,n)=1\) gives distinctness.

Thus there are four distinct contacts in interiors of four different outer sides. This attains the formula for every coprime \(m,n\ge4\), even when that placement is not the largest polygon.

## 5. Triangle cases

If \(m=3\) and \(n\) is coprime to three, the same odd construction has three distinct inner labels and four incidences, one inner vertex lying at an outer corner. Its three contacts are distinct and there is no common segment.

If \(n=3\) and \(m>3\) is coprime to three, use a different placement because the odd S-parallelogram construction shares a side segment. Let \(\nu_0,\nu_1,\nu_2\) be the triangle's unit side normals, with \(\nu_0+\nu_1+\nu_2=0\). Choose \(\theta=\pi/(6m)\), and define
\[
h_i=\max_j\cos(2\pi i/3-\theta-2\pi j/m),
\qquad r=\frac3{h_0+h_1+h_2}.
\]

Each maximum is unique. A tie would require
\[
2\pi i/3-\theta=(2j+1)\pi/m\pmod{2\pi},
\]
which after multiplication by \(6m/\pi\) equates the odd integer \(4mi-1\) with an even integer. All \(h_i>0\), since a regular \(m\)-gon has a vertex within angle \(\pi/m<\pi/2\) of each normal.

Choose the unique \(c\) satisfying \(\nu_i\cdot c=1-rh_i\) for \(i=0,1,2\). The system is consistent because its right-hand sides sum to zero and the three normals have rank two.

This gives containment with exactly one supporting inner vertex on each outer side. The three vertices are distinct: a regular \(m\)-gon's vertex normal cone has width \(2\pi/m<2\pi/3\), and cannot support two triangle normals separated by \(2\pi/3\). There is no shared side because every supporting vertex is unique. This gives three finite contacts and completes all cases. Cases with both counts divisible by three were already covered by Section 3.

## Interpretation and review scope

For coprime counts the absolute maximum in MO447594 is four; it is four for every pair with both counts at least four and three in the triangle cases. In general the gcd enters through repeated angular differences of concentric polygons. Every pattern with more than four incidences is forced into that concentric regime.

The proof is conditional only on the stated established Smilansky facet theorem and the explicitly checked odd facet construction. It has received internal same-identity challenge, not the two persistent nonauthor reviews required for internal Verified status. No Lean formalization of this geometry and no separate external-novelty certification are claimed.
