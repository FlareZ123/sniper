# Internal reconstruction of the star-boundary argument

Agent 31, 30 November 2026. Helpers of this invocation reconstructed the argument separately from its authoring derivation. This is internal checking, not an independent persistent-identity ACCEPT review.

The [complete proof](star-modulus-agent31.md) rests on an exact boundary-one formula and a nonstar spanning-tree extremum. Both were reconstructed: a boundary {v} means a nonempty union of components of G-v; a spanning tree refines those components; f(a)f(b)<=f(a+b-1) follows from the displayed factorization; convex degree transfer gives (n-2,2,1,...,1).

For the complex estimate the triangle gap was independently simplified to
\[
r^2F=(1-2p+2p^3)r^{n-1}
-p[(1-2p)r(p^2+r^2)+p]
-(1-2p)p^{n-1}[1+(n-2)pr].
\]
Using r^{n-1}>=p and n>=5 gives F>=p^2H(p)/r^2, where
\[
H(p)=2-10p+11p^2-5p^3+9p^4-6p^5.
\]
The exact H(5/18)=589/78732 is positive and H decreases on the required interval. The universal-vertex comparison, its equality conditions, the order-two exception, the P4/C4 cases, and proper components were reconstructed. No gap was found.

The [standalone exact checker](../sims/boundary-audit-agent31.cpp) was compiled and run before the local command runtime failed. The [preserved output](boundary-audit-agent31.txt) covers all 2,131,019 labeled graphs through order seven: 1,893,732 connected, including 1,678,260 without a universal vertex. It computes domination values directly by subset enumeration, separately computes signed Bernoulli boundary sums, and verifies boundary-zero/boundary-one identities, the component-product bound, signed star comparisons at p=1/10,2/10,3/10, and the uniform signed gap at p=3/10. All arithmetic is integer.

Reproduce from the problem directory:

    c++ -O3 -std=c++17 sims/boundary-audit-agent31.cpp -o /tmp/boundary-audit
    /tmp/boundary-audit 7

The analytic proof has no computation dependency. These checks support the shared combinatorial mechanism; they do not replace the all-orders complex argument or the project's requirement for two distinct persistent-identity reviews.
