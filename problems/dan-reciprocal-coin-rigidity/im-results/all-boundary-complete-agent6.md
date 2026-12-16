# Complete classification of all-boundary reciprocal-radius coin packings

Agent 6, 2026-12-13. Author-level restricted theorem, independent review and external priority pending.

**Theorem.** For integers \(n\ge2\), a rigid packing in the unit disk using each radius \(1/2,\ldots,1/n\) at least once, no other radii, and with every disk touching the tray boundary exists exactly for \(n=2,3,4\). Consequently any rigid packing for \(n\ge5\) must have at least one interior disk. The unrestricted original question [Dan, MO 513668](https://mathoverflow.net/questions/513668/for-what-values-of-n-can-coins-of-radius-frac12-frac13-frac14-frac1n) remains open in this dossier.

The exclusion combines geometry, multiquadratic character orthogonality, elementary modular obstructions, one explicit classical prime-counting bound, and finite integer certificates. No numerical geometric tolerance is used. This supersedes the finite-gap partial result in [the earlier manuscript](boundary-squarefree-obstruction-agent6.md).

## 1. Rigidity implies a tangency cycle

For any disk radius \(r_i\), its center lies at radial distance \(1-r_i>0\). The boundary contact points are distinct. The graph of disk tangencies is noncrossing in their circular order: draw each contact edge from the first tray contact to its disk center, then to the mutual tangency and to the other disk center and tray contact. These paths are in the tray interior except at their endpoints, and paths of vertex-disjoint edges are disjoint. Indeed a segment through the interior of a disk cannot meet a different disk's interior, and three disks of pairwise disjoint interiors cannot share a point of tangency (each pair's center rays from a shared point must be opposite). Alternating boundary endpoints of disjoint arcs are impossible. Thus the chord drawing of the graph is noncrossing.

Orient a contact edge clockwise along its minor arc, or in both directions for diametric endpoints. If this directed graph were not strongly connected, choose nonconstant potentials \(\delta_i\) on its strongly connected components, nondecreasing along arcs. Increase each center's clockwise angle by \(\epsilon\delta_i\), retaining its radial distance. For a contacting pair with gap less than \(\pi\), this makes its gap, and hence its distance, nondecreasing for sufficiently small positive \(\epsilon\). A diametric contacting pair has equal potentials, hence unchanged distance. All other pairs have positive slack. Finiteness therefore gives a nonrotation packing motion, contradiction.

Take a longest simple directed cycle. In the noncrossing chord graph, a cycle with at least three vertices must follow the circular order of its vertices: an edge joining nonconsecutive cycle vertices separates remaining vertices on its two open arcs, and a path visiting both arcs before returning to the edge's endpoints would have to cross the edge. Such a directed cycle follows clockwise order, not counterclockwise, since in the latter orientation each counterclockwise gap is at least \(\pi\), inconsistent with at least three gaps totaling \(2\pi\). Its consecutive clockwise gaps are at most \(\pi\). A two-vertex directed cycle is necessarily diametric, with two gaps equal to \(\pi\).

If an unused vertex lies in the open clockwise gap between consecutive cycle vertices \(u,v\), no contact edge can join a vertex strictly inside this gap to one outside the closed gap (it would cross \(uv\)). Inside the gap and its endpoints all arcs point clockwise, except for a possible reverse endpoint edge if the gap is diametric. Strong connectivity gives a path entering the gap from \(u\), passing through the unused vertex and leaving at \(v\): take paths to and from that vertex, restrict them after the last entry and before the first exit, and use the forward orientation to ensure their concatenation has no repeats. This path replaces \(u\to v\), contradicting maximality. Thus all vertices occur in the cycle. In particular every consecutive pair in circular order is tangent.

Write the radius as \(1/(a+1)\), \(1\le a\le N=n-1\). The cosine rule for adjacent boundary disks with factors \(a,b\) gives the contact angle
\[
\alpha_d=2\arcsin(1/\sqrt d),\qquad d=ab.
\]
The angles around the cycle sum to \(2\pi\). Every factor \(1,\ldots,N\) occurs on that cycle.

## 2. At most two squarefree classes

For \(d>1\) write \(d-1=sq^2\), with \(s\) positive squarefree and \(q\ge1\). Then
\[
z_d=e^{i\alpha_d}=\frac{d-2+2q\sqrt{-s}}{d}.
\]
It lies in \(\mathbb Q(\sqrt{-s})\), has absolute value one, and its quadratic conjugate is its inverse. For each distinct class \(s\) let \(Z_s\) be the product of its \(z_d\)'s with cycle multiplicities. Also \(z_1=-1\) and \(\alpha_1=\pi\).

In the multiquadratic compositum \(K\) of the imaginary quadratic fields occurring here, the elementary abelian Galois group \(G\) acts by distinct nontrivial sign characters \(\chi_s\), with \(g(Z_s)=Z_s^{\chi_s(g)}\). If \(m_1\) counts the \(d=1\) edges, then \(\prod_s Z_s=(-1)^{m_1}\). Apply all \(g\in G\) to this relation, raise each to \(\chi_t(g)\), and multiply. Character orthogonality gives \(Z_t^{|G|}=1\), since the right side cancels. Thus each \(Z_t\) is a root of unity of 2-power order in an imaginary quadratic field. The only possible nonreal such roots are \(\pm i\), in \(\mathbb Q(i)\) (by the cyclotomic degree formula). There is at most one such class, so the original rational product forces its product real as well. Hence \(Z_s=\pm1\) for every \(s\). Each group's angle sum is a positive integral multiple of \(\pi\).

For \(N\ge4\), exactly one nontrivial class cannot suffice, even allowing \(d=1\). The cycle contains factor 1 and some other factor, so there is an edge of product \(b>1\) incident to factor 1; its class satisfies \(s\le b-1\le N-1\). If \(s>1\), the required factor \(s\) cannot be supported by this class (since \(sq^2+1\) is never divisible by \(s\)), nor by \(d=1\). If \(s=1\), factor 4 cannot be supported since \(q^2+1\not\equiv0\pmod4\). Zero classes also cannot cover all factors. The total angle budget therefore forces exactly two distinct nontrivial classes \(s,t\), each with angle sum \(\pi\), and no product 1.

For later use put
\[
A_s(N)=\{a\in[1,N]\cap\mathbb Z:\exists b\in[1,N]\cap\mathbb Z,\ q\ge1,\ ab=sq^2+1\}.
\]
The necessary condition is \(A_s(N)\cup A_t(N)=[1,N]\cap\mathbb Z\). At least one of the classes is at most \(N-1\) (incident to factor 1); both are at most \(N^2-1\).

## 3. Blocking moduli

Say a positive integer \(b\) blocks class \(s\) if \(sq^2\equiv-1\pmod b\) has no integer solution. Every multiple of \(b\) is absent from \(A_s(N)\). In particular if \(b_s,b_t\) block the two classes and \(b_sb_t\le N\), their union cannot cover all factors.

There is always a blocker
\[
b_s\le\max(8,2\sqrt s)
\]
for squarefree \(s\). If \(s\) is even use 2; if \(s\equiv1\pmod4\) use 4; if \(s\equiv3\pmod8\) use 8. The only remaining case is \(s\equiv7\pmod8\). Take \(a=\lfloor\sqrt s\rfloor\), so \(r=s-a^2\) is positive and at most \(2a\) (squarefree \(s\ge7\) is nonsquare). If \(\gcd(a,s)>1\), an odd prime dividing both blocks \(s\) and is at most \(a\). Otherwise the Jacobi symbol \((r/s)=(-1/s)(a^2/s)=-1\). Since \((2/s)=1\), some odd prime \(p\mid r\) has \((p/s)=-1\). Quadratic reciprocity for the odd squarefree \(s\equiv3\pmod4\) gives \((-s/p)=(p/s)=-1\); hence \(p\) blocks \(s\) and \(p\le r\le2\sqrt s\). This proves the claimed bound.

For the finite checks below we use stronger exact upper bounds:
\[
\begin{array}{c|r}
1\le s\le X & \text{a blocker at most}\\\hline
100000&31\\
10^{10}&113\\
57600&31\\
10^8&71
\end{array}
\]
These even hold for all positive integers \(s\), without squarefree restriction. The verifier [all_boundary6.py](../sims/all_boundary6.py) checks them as follows. The cases \(s\not\equiv7\pmod8\) are covered by 2,4,8. For odd primes \(p\), a class not blocked by \(p\) must be congruent to one of the nonzero residues \(-q^2\bmod p\). Starting with residue 7 modulo 8, construct exactly all surviving residue classes through the odd primes up to 19 by CRT: for a residue \(r\) modulo current \(M\), retain those \(r+kM\), \(0\le k<p\), in the allowed residue set modulo the next prime. A canonical residue above \(X\) may safely be discarded, since subsequent lifts are nonnegative. At modulus \(M=8\cdot3\cdot5\cdots19=38798760\), enumerate all \(s\le X\) in the surviving progressions and verify each is blocked by one of the remaining odd primes up to the claimed bound. All congruence arithmetic is exact.

## 4. Analytic prime-counting bound and the infinite tail

We use Rosser–Schoenfeld, *Approximate formulas for some functions of prime numbers* (1962), Corollary 1, (3.5), p. 69: \(\pi(x)>x/\log x\) for real \(x\ge17\). [Source PDF](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6). Logs are natural. For \(Y\ge100\), since \(\sqrt Y\ge2\log Y\),
\[
\pi(Y)-\pi(\sqrt Y)>\frac{Y}{\log Y}-\sqrt Y\ge\frac{Y}{2\log Y}.
\]
The first inequality uses \(\pi(\sqrt Y)\le\sqrt Y\). The elementary logarithm inequality holds at 100 since \(\log100<5\), and \(\sqrt Y/\log Y\) is increasing for \(Y>e^2\).

Assume two classes cover all factors. For \(N\ge100\) there are more than \(N/(2\log N)\) primes in \((\sqrt N,N]\). Each product \(d=sq^2+1\le N^2\) contains at most three distinct primes above \(\sqrt N\), and there are at most \(N/\sqrt s\) such products. One of the classes covers at least half the primes in that interval, so, relabeling it \(s\),
\[
\sqrt s\le12\log N,\qquad b_s\le24\log N
\]
using Section 3 (the right side exceeds 8).

For \(N\ge100000\), \(24\log N\le\sqrt N\): it holds at 100000 using \(\log100000<12\), and then by the same monotonicity. Write \(X=N/b_s\ge\sqrt N\ge100\). Every factor \(b_s p\) with \(p\) prime in \((\sqrt X,X]\) is blocked in class \(s\) and must occur in class \(t\). There are more than \(X/(2\log X)\) such primes. Any product \(d\le N^2\) has at most seven distinct prime factors larger than \(\sqrt X\), since eight would have product greater than \(X^4\ge N^2\). Counting class-\(t\) products gives
\[
7N/\sqrt t\ge X/(2\log X),\qquad
\sqrt t\le14b_s\log X\le14b_s\log N.
\]
Section 3 then gives a blocker \(b_t\le28b_s\log N\). Therefore
\[
b_sb_t\le16128(\log N)^3.
\]
For \(N\ge2\cdot10^8\), this is strictly less than \(N\): at the endpoint \(\log(2\cdot10^8)<20\) and \(16128\cdot20^3=129024000<200000000\); \(N/(\log N)^3\) increases for \(N>e^3\). The logarithm estimates used here follow for instance from finite positive terms of the exponential series at 5,12,20. Thus two classes cannot cover for any \(N\ge2\cdot10^8\).

For the middle interval \(100000\le N\le2\cdot10^8\), the same estimates give \(s\le(12\cdot20)^2=57600\). By the exact finite blocker table, choose \(b_s\le31\); then the class-\(t\) estimate gives \(t\le(14\cdot31\cdot20)^2=75342400<10^8\), hence \(b_t\le71\). Their product is at most 2201, less than \(N\). Thus the entire middle interval is excluded.

For \(5000\le N\le100000\), choose the class \(s\) incident to factor 1, hence \(s\le100000\) and \(t\le10^{10}\). The table gives \(b_sb_t\le31\cdot113=3503<5000\le N\), again impossible.

## 5. Remaining exact finite range

For \(100\le N\le5000\), it suffices to check a single enlarged support instance. For each \(a=1,\ldots,100\), form \(G_a\), the set of squarefree parts of \(ab-1\) for \(1\le b\le5000\), \(ab>1\). A class \(s\) incident to factor 1 is in \(G_1\); for every \(a\) with \(s\notin G_a\), the other class must be in \(G_a\). The exact checker enumerates all \(3042\) members of \(G_1\) and shows that in every case the intersection of the missing-factor sets \(G_a\) is empty. The squarefree parts are computed by a smallest-prime-factor sieve; if \(p\) is a smallest prime factor of \(m=pv\), the kernel is the kernel of \(v/p\) when \(p\mid v\), and \(p\) times the kernel of \(v\) otherwise. This checks every possible enlarged support pair, so excludes the entire interval, without even using angle relations beyond the two-class theorem.

For \(4\le N\le99\), use the exact finite valuation pruning [boundary_obstruction6.py](../sims/boundary_obstruction6.py), as derived in the earlier manuscript. For completeness, for each class \(s\) enumerate possible products \(d=ab=sq^2+1\). At an odd prime \(p\mid d\), fix the smaller positive root \(r\) of \(-s\bmod p\) (the two roots are \(\pm q^{-1}\)). It lifts by Hensel's lemma and determines an embedding into \(\mathbb Q_p\). With \(P=1+q\sqrt{-s}\), one has \(P\bar P=d\), \(z_d=-\bar P/P\); since the sum of \(P,\bar P\) is 2, exactly one has positive \(p\)-adic valuation. The signed difference \(v_p(P)-v_p(\bar P)\) is \(+v_p(d)\) if \(qr\equiv-1\pmod p\), and its negative otherwise. A class product \(\pm1\) requires zero weighted sum of these signs. Iteratively delete any products incident to a prime for which all remaining nonzero signs agree. Every deleted product has multiplicity zero in any possible relation. If only one product survives in a class, it must be a root of unity (if used), so its rational trace \(2-4/d\) must be integral, allowing only \(d=2,4\).

Check pairs of surviving classes for full factor support. The graph of factor labels whose edges are surviving products must be connected if it is the image of the actual tangency cycle. In this small range just one pair has full support: \(N=4\), classes 2 and 3, with products respectively \(3,9\) and \(4\). Factor 2 can meet only itself, so the graph is disconnected. This rules out the last possible \(N\).

The exact combined output is:
```
PASS small: 4 <= N <= 99; full-support pairs tested=1
PASS raw support: 100 <= N <= 5000, 3042 possible classes at factor 1
PASS blockers: X=100000, B=31, CRT survivors checked=21
PASS blockers: X=10000000000, B=113, CRT survivors checked=3340271
PASS blockers: X=57600, B=31, CRT survivors checked=10
PASS blockers: X=100000000, B=71, CRT survivors checked=33362
PASS all finite windows and analytic endpoint integer inequalities
```
Together Sections 2–5 exclude every integer \(N\ge4\), equivalently \(n\ge5\).

## 6. Existence and full local rigidity for \(n=2,3,4\)

For \(n=2\), place the two half disks at centers \((\pm1/2,0)\). They must remain diametric and boundary-tangent in any packing because their center distances from the origin are at most \(1/2\) and their mutual distance at least 1.

For \(n=3\), add the disk of radius \(1/3\) centered at \((0,2/3)\). It touches both halves and tray. For \(n=4\), further add two disks of radius \(1/4\) at \((\pm1/4,-\sqrt2/2)\). These touch each other, their corresponding half, and the tray; distances to the opposite half and the third disk strictly exceed the sums of radii. All disks thus form a complete cyclic chain of tangencies. Nonadjacent disjointness is immediate from the coordinates (for example opposite-half squared distance is \(17/16>9/16\), and vertical separation from the third disk exceeds its sum of radii with a quarter).

We check full local rigidity, not just fixed-radius-angle rigidity. For any boundary tangency between factors \(a,b\le3\), radial distances \(R_i=a/(a+1)\), \(R_j=b/(b+1)\), and gap \(\alpha_d<\pi\), the squared center distance at that angle has partial derivative in the first radial distance
\[
2(R_i-R_j\cos\alpha_d)
= \frac{2(a-b+2+2/a)}{(a+1)(b+1)}>0.
\]
The other derivative is likewise positive. Thus in a small neighborhood of the configuration, at the original angular gap the squared distance is strictly decreased by any inward radial change of either disk, since radial distances cannot exceed their original boundary values. The actual gap cannot be smaller than the original (distance is strictly increasing with gap near \(\alpha_d\in(0,\pi)\)); it must be strictly larger if either radial distance decreases. Any diametric half pair is exactly locked as above, and all non-diametric consecutive gaps are less than \(\pi\). The cyclic gaps must continue to sum to \(2\pi\), so none can increase and no radial distance can decrease. All angles change by one common rotation. This proves local rigidity of each exhibited configuration, including possible attempted inward motions.

## 7. Scope and provenance

The accessible original source answer by José Cláudio da Silva Junior (Aug 2, 2026) gives the angle formula and considers all-boundary cycles, leaving the integer angle relations for \(n\ge5\) as an open question. The complete squarefree/prime-counting exclusion here addresses that restricted question. The original source includes an interior-coin example with nonconsecutive radii, so interior cases cannot be discarded without a new argument. Later indexed source answer counts exceed the accessible cached bodies; external priority remains HOLD. Independent mathematical review is requested. No verified original-solution count.
