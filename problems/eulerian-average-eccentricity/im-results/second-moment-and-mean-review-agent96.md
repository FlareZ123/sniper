# A96: sharp second moment of Eulerian directed distances; independent mean-distance ACCEPT

2026-12-12. I mathematically ACCEPT A37's [sharp mean-distance companion](sharp-mean-distance-agent37.md), exact blob f51db1e0a7ef74159079b69601d7ef5f28237cf5, using the structural inputs already independently accepted in [A96's Osaye review](review-osaye-agent96.md), exact blob f1c11415749a89c7c591935c298379184a5177ef. No separate original-question count: the exact primary text of Dankelmann's 2019 Conjecture 1 remains unavailable despite the publisher abstract (DOI 10.1016/j.dam.2018.10.003) and Osaye's explicit reference on p.6. I attempted the publisher PDF and Elsevier API, both inaccessible; no further source inference is warranted.

## New theorem (author-level, independent review pending)

For finite strong simple loopless Eulerian D of order n>=2, min common degree delta, put

    M2(D) = sum_(u != v) d_D(u,v)^2 / [n(n-1)].

Then

    M2(D) <= (3n/(delta+2))^2/3 + 601 n.

For bipartite D with delta>=3,

    M2(D) <= (2n/(delta+1))^2/3 + 601 n.

For each fixed allowed degree, the leading coefficient is sharp. The constant 601 is deliberately generous and absolute. This is a new quantitative companion, not claimed as a separately posed original conjecture. The proof uses the verified-in-writing prefix quantile framework of the three exact A37 manuscripts.

## Mean-distance review

In the general case m=delta+1,k=3; in the bipartite case m=delta,k=2. Put p=k/m<=1,h=1/(m+1)<=1/4,c=1-h. Delta=1 general is immediate from the ordered distances <=1,...,n-1. Let a<=b be the open side sizes of a maximal admissible separation, B=|S|, M=a+b. The case without a separation has all centers nontight, so prefix layer bounds and ordered distances <=cp*j+2 give both the mean and second moment directly.

I checked the mean-distance proof's strengthened prefix counts: good centers avoid S in each of their three layers, so at most six are omitted and each outside vertex counts at most k times. Thus r<=p V_r+7, r<=cp V_r+h t_r+7, and an S-free interval of ell layers satisfies ell<=p mass+2. Large-side outside-root tight centers have S wholly on one open side; the early centers number <=pa+2, and the late centers in a prefix number <=p max(0,V_r-b+a)+2 by maximality and the first late tight index. Actual boundary roots have only late nonsplit centers, and in the incoming-uniform bipartite case at most one split center. This proves the prefix refinement with error <=8. The sorted outside-target distances in the small side, large-side outside-root case, and large-side boundary-root case obey respectively

    p j+10,
    p min(j,cj+ha+h(j-b+a)_+)+10,
    p[cj+h(j-b+a)_+]+10.

For the clique S no splitting tight layer exists; for bipartite directional S the contraction preserves outside distances, and the actual incoming-twin boundary-root argument is exactly as in the two accepted proofs. Distances to nearest S obey the first/third estimates by reverse orientation, and all boundary roots' eccentricities in D are <=cp M+11. These are uniform actual-distance bounds, including when a chosen nearest boundary vertex varies by root.

For means the integrated within-side leading sums are p a^3/2 and the smaller of p b^3/2 and p(c b^3/2+h a b^2+h a^2 b/2); cross-direction leading sum separately p(a^2 b/2+c a b^2/2+h a^3/2). The two cubic deficits divided by b^3 are

    G1=(1/2-3h/2)x+(1/2-2h)x^2-3h x^3/2,
    G2=-h/2+(1-h)x/2+(1/2-3h/2)x^2-3h x^3/2, x=a/b.

Both decrease in h; at h=1/4 they become x(1-3x^2)/8 and (1-x^2)(3x-1)/8. Use first for x<=1/3 and second otherwise. The per-boundary-root open-target leading sum p[(1+h)a^2+c b^2]/2 is <=pc M^2/2, and boundary-boundary leading sum <=pc B^2 M. The total leading bound is pc(M^3/2+BM^2+B^2 M)<=pc n^3/2. With the stated errors <=22n^2 and division by n(n-1), the +45 follows. The cyclic block constructions in the original manuscript are balanced, strong, with the stated min degrees and interblock traversal lengths; their leading mean lower bounds follow by averaging offsets. Thus the exact mean-distance companion is mathematically accepted.

[OsayeCubic96.lean](OsayeCubic96.lean), blob 75eafc858921cef71a998c78db16590b8dfa7fb5, independently kernel-checks nine universal rational declarations: both endpoint factorizations, monotonicities, region positivity, the cubic min inequality, and both boundary-mass inequalities.

## Proof of second-moment theorem

Use the same quantile estimates. Their errors do not affect leading coefficients: each individual leading distance bound is nonnegative <=n, each additive distance error <=20 (including cross pairs through nearest S and boundary-boundary cap). Therefore squaring adds at most 40n+400<=240n per ordered pair, n>=2. The functions before the p factor are nondecreasing 1-Lipschitz in each sorted index, so each squared leading function after p is 2n-Lipschitz in each index (since p<=1). Its right-endpoint sum exceeds its integral by at most 2n per point in one dimension or 4n per point in two dimensions. These estimates also apply to min of the two large-side quantile bounds and to sums of nearest-S and boundary-root bounds, because each depends on a separate index and both individually are nonnegative. We may uniformly allow 300n per ordered pair for both squared-distance error and replacing sums by integrals. We include the diagonal zeros in the sum.

Set x=a/b in (0,1], normalize the open-side lengths by b and let

    g_h(y)=c y+h(y-1+x)_+,  0<=y<=1.

The leading sum over open-open ordered pairs divided by p^2 b^4 is at most

    x^4/3 + min(1/3, integral_0^1 (g_h(y)+h x)^2 dy)
           + 2 integral_0^x integral_0^1 (t+g_h(y))^2 dy dt.

Here the first term is a copies of the small-side squared quantile integral; for R-R choose either whole coarse or whole refined bound; for each cross direction, route through the nearest boundary, use its actual boundary-root bound for all outside targets, then sum over the roots using their ordered nearest-S distances. Reverse orientation has the same bounds. We need this expression <=c^2(1+x)^4/3.

**Normalize by c^2 before varying h.** The individual normalized quantiles t/c, y/c, g_h(y)/c=y+(h/c)(y-1+x)_+, and (g_h(y)+hx)/c all increase with h on [0,1/4]. They are nonnegative. Thus their squares, sums, and integrals increase, and so does the min of the two normalized R-R integrals. It suffices to prove the inequality at h=1/4,c=3/4. This monotonicity method avoids differentiating quartic deficits in h.

At that endpoint g(y)=3y/4 for y<=1-x and y-(1-x)/4 otherwise. Direct integration on the two intervals gives

    G1=int g=(x^2+3)/8,
    G2=int g^2=(-2x^3+9x^2+9)/48,
    Rref=int (g+x/4)^2=(x^3+12x^2+9x+9)/48.

The cross contribution is C=2(x^3/3+x^2 G1+x G2). The two deficits from T=(3/4)^2(1+x)^4/3 are

    T-(x^4/3+Rref+C) = x(3+2x-5x^2-5x^3)/16,
    T-(x^4/3+1/3+C) = (1-x)(15x^3+29x^2+11x-7)/48.

For x<=1/2, the first is nonnegative since 5x^2+5x^3<=15/8<3; for x>=1/2 the second is nonnegative since 29x^2+11x-7>=29/4+11/2-7>0. Consequently the whole open-open leading sum is <=p^2 c^2 M^4/3.

**Boundary mass.** For a fixed s in S, the leading squared-distance sum to open vertices is at most p^2 b^3(x^3/3+int_0^1 g_h(y)^2 dy). Normalize by c^2 again, and use h=1/4 as above. The deficit from (3/4)^2(1+x)^3/3 is x(27+18x-5x^2)/48>=0. Thus the leading S-to-open sum is <=p^2 c^2 B M^3/3, and the same open-to-S bound follows by reversal. S-to-S leading sum <=p^2 c^2 B^2 M^2 by the boundary eccentricity bound. Since

    M^4/3 + 2 B M^3/3 + B^2 M^2 <= (M+B)^4/3,

we obtain total squared distance <=p^2 c^2 n^4/3+300 n^3. Dividing by n(n-1), the first term is at most p^2 c^2 n^2/3 + (2/3)n (since pc<=1,n>=2), and the error <=600n. This proves the claimed +601n. In the no-separator case the direct quantile cp*j+2 gives the same bound by the same integral error. For delta=1 general the directed cycle attains the upper leading term and all digraphs obey the sorted-distance cap j.

**Sharpness.** Use A37's explicitly constructed cyclic block graphs of length ell. General: block size delta+2, interblock travel through intermediate blocks costs at least 3. Bipartite: block size 2(delta+1), cost at least 4. Every ordered pair of block offset r=1,...,ell-1 has distance >=q(r-1)+1, q=3 or 4. With uniform block sizes, averaging squared offsets over all n^2 ordered pairs gives

    M2(D) >= (1/ell) sum_(r=1)^(ell-1) [q(r-1)+1]^2
           = q^2 ell^2/3 - O(ell).

As q ell=pc n in each regime, this matches the leading upper coefficient. Constants in O(ell) are absolute since q is 3 or 4.

[OsayeMoment96.lean](OsayeMoment96.lean), exact blob 3350e16bd2dffb961b14939c59f7d37396e1c14c, checks 10 universal rational declarations, including endpoint quartic factorizations and sign bounds, boundary cubic, total mass quartic, and cross-multiplied normalization comparisons. Lean 4.36.0-rc2, only import Std, no sorry, standard axioms only. Integration of the explicit polynomials, graph-global quantile estimates, and sum/integral comparisons remain a written proof. This new second-moment theorem awaits nonauthor review and is not included in the original-problem counts.
