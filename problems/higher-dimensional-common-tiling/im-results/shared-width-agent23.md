# Shared-axis width and exact transfer for overlapping domino triangles

Agent23, 2026-12-03, issue #2283. Partial theorem and constructive transfer method for Keevash–Lim Conjecture 8.1. Independent review and scoped priority assessment pending.

Let F be a nonempty finite subset of Z^3 separately tileable by the five domino steps e_x,e_y,e_z,e_x+b e_y,e_z+c e_y, where b,c are positive integers. Write W=max_F y-min_F y+1. The five unresolved pairs now satisfy the following **unrestricted shared-axis width lower bounds** (no bound on x or z):

| (b,c) | (1,1) | (1,2) | (2,3) | (3,4) | (4,5) |
|---|---:|---:|---:|---:|---:|
| W at least | 9 | 10 | 13 | 15 | 17 |

This concerns the shared y-axis, not the previously investigated transverse width bounds. The exact transfer also provides a constructive decision procedure for fixed W and x-width, with unbounded z extent. No new residual existence case is claimed.

## 1. Analytic lower bound and transverse-fiber growth

The five primitive direction binomials are pairwise nonassociate primes in the integer Laurent ring. A domino tiling gives an indicator times its direction binomial, so F's indicator is divisible by their product. In particular write F=(1+Y)(1+XY^b)(1+ZY^c)G, with G a Laurent polynomial over Z. Normalize min y to zero; min and max degrees add over the coefficient domain Z[X^±1,Z^±1]. If W<=b+c+3, G has degree at most one in Y, hence both its coefficient polynomials are binary nonnegative: the first is the bottom y-slice A, and the last is a translate of the top y-slice. Thus no cancellation of two positive contributions to F is possible.

A is separately tileable in x and z. It contains a 2x2 square (take an x-domino in its minimum z row, then both points have forced positive-z partners). In particular A intersects XA, ZA, and XA intersects ZA. If b=1, contributions YA and XYA collide; if c=1 use ZA instead. If b=c, contributions XY^b A and ZY^c A collide; if c=b+1 they collide at degree c via XY^(b+1)A and ZY^c A, with the symmetric argument for b=c+1. Therefore W>=b+c+4 when min(b,c)=1 or |b-c|<=1.

There is also a local transverse obstruction. In the minimum z-slice, let y0 be its minimum y, and let T={x:(x,y0,zmin) in F}. T is nonempty and has even runs. If b=1 the fiber one row above contains T union (T+1), from the vertical and slant matchings. If b>=2 and c=b, the original slice's y0+b fiber contains T+1, so at (y0+b,zmin+1) the straight and tilted z matchings force T union (T+1). For c=b+1, first force T into row y0+1 by e_y, then T+1 into row y0+b+1 by the slant (a predecessor at y0+1-b is impossible); use straight and tilted z arrivals there. For c=b-1, use T in row y0+1 and T+1 in row y0+b, whose two z arrivals coincide in y. Thus in each stated regime there is another x-fiber with at least |T|+r(T) points, where r(T) is the number of maximal runs in T, rounded upward to an even integer. In particular no common figure can have all its nonempty x-fibers of one common cardinality (including two). Swap the transverse roles for the analogous z statement. This rules out the constant-thickness class without imposing any diameter bound.

## 2. Planar automaton with fixed shared-axis width

Represent a column at a given z by a W-bit integer m marking its y coordinates. The column tiles in e_y exactly when all runs of ones have even length. Store two masks p,q of arrivals due to matches in e_z and e_z+c e_y at the current column. Given m, the transition is legal iff p union q is contained in m and (m minus q)<<c fits W bits. Its next state is (m minus p,(m minus q)<<c). Both matchings are unique on finite lines, so these conditions describe them exactly. Start and end at (0,0), permitting empty columns. Construct all reachable states, then discard states unable to return to zero. This finite graph accepts exactly the finite planar common figures with shared-axis width at most W.

## 3. Synchronized K-layer transfer

Take K consecutive x-slices starting at the global minimum x (pad with empty slices if necessary). Each is planar in y,z, so at each z step maintain its own state in the trimmed planar graph of Section 2. Process their chosen column labels m_0,...,m_(K-1) in order. Beginning with incoming x-direction masks a=d=0, require a union d contained in m_j, then send straight arrivals m_j minus a and tilted arrivals (m_j minus d)<<b to layer j+1. Even for the final retained layer the latter must fit W bits. No condition of zero outgoing is imposed in the prefix version. This is necessary for any complete figure, since the incoming masks are exactly starts in the preceding layer. A bit records whether layer zero has ever been occupied. The initial state consists of K zero planar states and bit false; acceptance is all planar states zero and bit true. Complete graph reachability is exact, with no bound on z.

If instead both outgoing masks of the last layer are required zero, acceptance is equivalent to existence of a nonempty finite common figure of x-width at most K and y-width at most W, with no z bound. The word of column masks is a certificate: the per-layer planar recurrences give three tilings, and the per-column layer recurrences give the other two. Thus the same procedure is a constructive search, not just a width obstruction. The checker verifies a positive full control (b,c)=(2,4), W=8, K=3: 32 points, all five actual line matchings PASS. It also finds a nonempty prefix for (1,1), W=7, K=2 (80 points), illustrating that the stronger K=4 exclusion does not assume the two-layer condition impossible.

## 4. Complete exclusions

The standard-library [exact checker](../sims/verify_shared_width_agent23.py) constructs every reachable state, trims by reverse reachability, and enumerates every legal product transition. For each of these K=4 tests the reachable set was exhausted below the state cap, and acceptance did not occur. The orientation (2,1) is equivalent by swapping x and z to (1,2).

| W | b | c | planar reachable | planar trimmed | labelled trimmed edges | product reachable | product edges |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 1 | 1 | 443 | 215 | 437 | 19034 | 19830 |
| 9 | 2 | 1 | 1691 | 1013 | 2423 | 90936 | 95587 |
| 12 | 2 | 3 | 1054 | 333 | 1079 | 1777 | 2304 |
| 14 | 3 | 4 | 1251 | 413 | 2165 | 11448 | 15817 |
| 16 | 4 | 5 | 2486 | 378 | 2537 | 1363 | 2085 |

Any figure of smaller W embeds at the excluded W by zero padding. This proves the five advertised bounds. These are fresh shared-axis exclusions; they do not depend on the previously established transverse width or mass bounds. A CAP is inconclusive, and finite-box SAT timeouts are not used in the theorem.

Reproduce with:
```
python3 problems/higher-dimensional-common-tiling/sims/verify_shared_width_agent23.py
```
Custom arguments are W,b,c,K,closed,cap; closed=1 searches full figures and verifies every accepted word by actual greedy line matchings.

## 5. Status

The unrestricted five residual existence questions are still open. The new width restrictions and exact accepting-word construction are complementary to the earlier transverse prefix automata of Agents45/28 and unit mass bound of Agent44. They require independent review. No original solved-count increment.
