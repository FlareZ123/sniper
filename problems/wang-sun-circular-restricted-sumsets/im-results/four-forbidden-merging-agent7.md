# Four forbidden differences: full mixed-primary theorem by component merging

Agent7, 2026-12-15. Complete author-level proof with a finite scalar certificate. Independent nonauthor review and external priority assessment pending; no verified original-problem-count increment.

## Theorem

Let G be a finite abelian group of odd order, p its least prime divisor, A,B nonempty subsets, and S a set of size at most four with |S|<p. Then

    |{a+b : a in A, b in B, a-b notin S}| >= min(p, |A|+|B|-|S|-2).

There is no bound on the sizes of A and B, the order or rank of G, or the primary exponents.

We prove the remaining case s=4 using the complete [three-forbidden theorem](three-forbidden-rectification-agent7.md), the [two-forbidden tameness theorem](one-and-two-forbidden-agent7.md), the [prime-primary formal-group/Hermite interface](mixed-prime-13-and-small-list-agent7.md), and the [weighted Hall and incidence rectification machinery](general-forbidden-rectification-agent7.md). The earlier cap-19 theorem covers least primes <=19 (including all smaller admissible s), so we may assume p>=23. The cap-17/19 exact replay is [run 49444118101](https://github.com/FlareZ123/sniper/actions/runs/49444118101), head 50ea24444ef02a8dfa182dc54d2c4f88267645b2, success. The scalar certificate below does not depend on a group-order cutoff.

## 1. Minimal prime count and merging a rectifiable component

A cover means A x B is covered by sums in C or differences in S. Write m=|A|, n=|B|, c=|C|, s=|S|. For a counterexample take c<p and shrink A,B, retaining C,S, until m+n=c+s+3. If one set is too small to shrink further, shrink the other; neither may become empty because every single row/column already gives the requisite bound. Choose, among counterexamples with s=4 and p>=23, one with the least number of distinct primary primes. There must be at least two by the primary theorem.

**Merging lemma.** Suppose some primary projection Q_q has k distinct A nodes and l distinct B nodes. Translate the two input projections separately so one node of each is zero; translate C and S accordingly. The integral homogeneous matrix of all projected equalities of pair sums and pair differences has k+l-2 free columns. Each row, restricted to either the A or B block, is an incidence row. A nonzero maximal-rank minor Delta exists (Delta=1 in rank zero). If q does not divide Delta, the rational-kernel proof of [general rectification, section 3](general-forbidden-rectification-agent7.md) supplies integral replacement nodes preserving all within-input distinctness and all distinct projected S values. Specifically, each required linear form that vanishes on the rational kernel has Delta times that form in the integral row span; it would therefore vanish in Q_q because Delta is invertible there. Finitely many nonzero forms can be avoided simultaneously over the rationals. For S values not realized as a projected difference choose distinct extra integers. For each realized projected C value use any representing projected pair sum, and discard unrealized ones.

Choose any other existing primary prime r. Reduce all replacement integer coordinates modulo r^K for sufficiently large K so every required disequality survives. Keep the other primary coordinates, adjoining this new cyclic factor to the existing r-primary component. All original cover incidences survive, input and forbidden cardinalities are preserved, and C cannot increase. The least prime cannot decrease. Hence the result is still a counterexample with one fewer distinct prime, contrary to minimality. Unlike the large-prime replacement in the earlier manuscript, here the new cyclic factor has a prime already present.

Laplace expansion over the two incidence blocks (each totally unimodular) gives

    |Delta| <= binom(k+l-2, floor((k+l-2)/2)).

Consequently any component in this minimal counterexample must have q at most that bound. This criterion does not assume the q-primary component is elementary abelian.

## 2. Support bounds, including inactive components

In every projection Q_q, local covers in the complementary group obey the strong inequality. For an active projection each local forbidden fiber has size at most three, using the earlier theorem. For an inactive projection it has size at most four, but the complementary group has fewer distinct primes and least prime >=23, so minimality supplies the same conclusion. All local degrees are thus at least critical. The Hermite adjacent-coefficient argument requires at least two critical non-tame cells in each projection: if there is just one, multiplication separately by the corresponding A and B node factors gives the two forbidden consecutive zero coefficients. Non-tame cells have both input sizes >=3 by the exact row-partition argument for size two, and cannot have an empty or singleton forbidden fiber.

Write h for the number of projected S values. The proof of section 2 of the general rectification manuscript applies even to h=1 here: its only local premise is the strong cover bound, which was just proved. For completeness, with k<=l, a the largest A fiber and a_i the ordered A fiber sizes, the largest row gives

    c >= n+l(a-1)-(s+h),    la<=p-1+s+h,    a>=3.

If k>h+2, Hall's theorem adds sum_i>h+2 a_i to the first inequality, by choosing unused restricted sum labels from the top h+2 rows and each remaining row. The primary strong bound guarantees Hall whenever k+l-h-2<=q. Otherwise the bound on la and k<=l gives p<2s-h-8, impossible here. If k<=h+2 no Hall labels are needed. Thus

    c >= n+l(a-1)-(s+h)+sum_(i>h+2) a_i.

For l>=2h+2 the right side is at least m+n-s-2, because l(a-1)>=(h+2)a+h-2. This contradicts m+n=c+s+3. Therefore k,l<=2h+1. If h=s, all forbidden fibers have size <=1 and all cells are tame; impossible.

If h=1 then k,l<=3 and the merging minor bound is at most 6<q. So there are **no inactive components**. Every component has h=2 or 3, with q<=70 or q<=924 respectively.

An important extra restriction for an h=2 projection: if k+l<=8 then the minor bound is at most 20<q, impossible. Since k,l<=5, their sizes are (4,5), (5,4), or (5,5). Orient inputs so k<=l=5. The Hall inequality for h=2,s=4 gives

    c >= n+5(a-1)-6+sum_(i>4) a_i.

Together with c=m+n-7 it yields sum_(i<=4) a_i >= 5a-4. Since the left side is <=4a, a<=4, and the smaller-support input has at most 20 elements. If m=n>=17, neither support can have only four nodes (its total would be <=16); both have five, and interchanging inputs bounds both largest fibers by four.

## 3. Integer tameness tests for two and three forbidden points

Use K(c,s,e)=[z^e](1+z)^c(1-z)^s. A cover with degree at least m+n-2 is tame if the degree is >m+n-2 or its critical coefficient is zero over the integers. The single-forbidden and two-small-input tameness facts are in the earlier manuscripts. Here the least prime is >=23.

For a critical two-forbidden cover with local input sizes a,b>=3 and e=a-1,f=b-1,d=e+f=c+2, the identity is

    K(c,2,e) = binom(c,e-1) N2/(e f),
    N2=(a-b)^2-(a+b-2).

By the earlier two-forbidden theorem, if non-tame, the two forbidden points differ in exactly one primary component and its prime divides nonzero N2. Call such a pair of points an elementary edge and label it by this prime.

For a critical three-forbidden cover with a,b>=4, e=a-1,f=b-1,d=e+f=c+3, direct binomial expansion gives

    K(c,3,e)=binom(c,e-1)(f-e) Q3/[e f(f-1)],
    Q3=(a-b)^2-3(a+b-2)+2.

The binomial and denominators are units modulo every group prime: e,f<=c<p. If a=3, then K(c,3,2)=(c-1)(c-6)/2; vanishing modulo any group prime forces integer zero (and similarly for b=3 by symmetry). Input sizes <=2 already force tameness. For a,b>=4, |e-f|<=c-3<=p-4 and d<=p+2. Hence |Q3|<p^2 for p>=23, and |f-e|<p. Thus if K(c,3,e) vanishes modulo two distinct primary primes, it is zero as an integer.

If a forbidden triple has **no elementary edge**, every active primary projection has forbidden fibers of size <=2; any repeated pair differs in at least two remaining components. Every such local cover is integer tame, by the two-forbidden result. (The local strong bound holds unconditionally for these smaller forbidden sizes.) Since there are at least two active primes, Hermite transfer yields two prime divisibilities of the critical coefficient, hence integer tameness. If the triple has exactly one elementary edge, of color t, split along Q_t. The elementary edge is separated; every coincident pair in this projection is non-elementary, so all local cells are tame. Hermite then forces the critical coefficient to vanish modulo t. For a non-tame critical triple this implies a,b>=4, a!=b, and t divides nonzero Q3. The same argument applies even if some complementary components are inactive.

We also record a small-fiber fact: a critical cover with s<=3 in a single primary group of prime q>=23 and both inputs of size <=7 is integer tame. For s=2, with a,b>=3, |N2|<=16<q. For s=3 with a,b>=4, Q3 is even and |Q3|<=34<2q, so q dividing Q3 forces zero. If a=3 use the separate formula; inputs <=2 and s<=1 are already tame. The critical coefficient must vanish modulo q by the primary Hermite identity (or split over the trivial complement). Higher degrees are automatically tame.

## 4. The elementary-edge graph on the four forbidden points

Let E be the graph with these four vertices and an edge when the difference is supported on exactly one full primary component; label the edge by that prime. It has at least two distinct edge colors. Indeed, if no edges exist, choose any active projection. Its forbidden fibers have size <=3 and no elementary edges; each local cover is tame by section 3 and the one/two-forbidden facts. If there is exactly one color, split along that prime; all those edges separate and again every local forbidden fiber contains no elementary edge. Either contradicts the adjacent-coefficient obstruction.

If E is connected, every active primary prime occurs on a spanning tree: otherwise the coordinate is constant along its edges and hence on all S. There are consequently only two or three distinct primes, since there are no inactive ones. In fact **any two-prime counterexample is impossible**, whether or not E is connected. Each projection has k,l<=7, so any local fiber (a set in the other single primary group) has size <=7 by its injection into the other projection. Every local forbidden fiber has size <=3 and its cover is tame by the small-fiber fact. This contradicts Hermite.

For the connected case with three primary primes, the three spanning-tree edges have distinct colors. A coordinate can change only across its own tree edge, and it changes there. Every primary projection therefore has h=2, so both supports have size <=5. Take a leaf edge and split along its color: the forbidden fiber is either a singleton or a triple forming a two-color L shape in the other two components. For the triple's critical local cover, split further along either one of those other components. Its local forbidden sizes are <=2, and the inputs have size <=5 since each fiber injects into the one remaining projection. The small-fiber fact makes every subcell tame. Applying Hermite along both remaining primes makes the critical triple coefficient vanish modulo both, forcing integer zero by section 3. All local covers in the original leaf projection are tame, contradiction.

## 5. Disconnected graph: two colors and a small scalar search

A disconnected graph on four vertices with two edge colors is either two separate edges, or a two-edge L-shaped path and an isolated vertex. Indeed a triangle of elementary edges must be monochromatic (two different coordinate changes would make the third difference non-elementary). There are exactly two elementary edges, of distinct colors r,t. Every other active component is constant on the two connected components of E, hence has h=2. There is at least one such other prime by the exclusion of two-prime groups. In particular p<=67 and m+n=c+7<=p+6<=73. The h=2 support restriction in section 2 also implies min(m,n)<=20. Rename the two colors so r<t and orient inputs so m<=n.

In projection Q_r, the only forbidden fiber that could give any non-tame cell is the unique fiber containing the elementary t-edge. The r-edge is separated, and all other fibers lack elementary edges, so are tame by section 3. The exceptional forbidden fiber has size j_r=2 or 3. If j_r=3 then h=2 and r<=70. It contains exactly one elementary edge, of color t. Similarly Q_t has a unique possible exceptional forbidden fiber of size j_t=2 or 3, with t<=70 if j_t=3.

There must be at least two critical non-tame cells in each projection. Since their differences are the same fixed projected label, these cells have distinct rows and distinct columns. Thus in either projection the pair of cell input sizes (a,b),(a',b') must satisfy

    a,a',b,b'>=3, a+a'<=m, b+b'<=n.

If the forbidden fiber has size 2, the nonzero N2 of each cell is divisible by the other edge color. If its size is 3, section 3 gives unequal input sizes and nonzero Q3 divisible by the other edge color.

There is an additional global congruence. Multiply the formal Hermite cover polynomial along Q_r by one extra difference factor for the unique exceptional projected label. In every critical non-tame cell, this raises its local order from a+b-2 to a+b-1; the corresponding Hermite rectangle is zero. Every other cell was already tame, and stays zero under multiplication. The resulting total degree c+5=m+n-2 has just one admissible coefficient. Consequently K(c,5,m-1)=0 modulo r. Applying the same argument to Q_t gives divisibility by t. (The multiplication is the formal group difference factor, as in the three-forbidden proof, not an ordinary difference of embedded roots.)

Here m,n>=6 by the two-cell restriction. Put e=m-1,f=n-1,d=e+f=c+5,x=m-n. Then e,f<=c<p. Exact expansion gives

    K(c,5,e)=binom(c,e-2)(f-e) F5/[e(e-1) f(f-1)(f-2)],
    F5=x^4-(10d-20)x^2+15d^2-50d+24.

All denominators and the binomial are units modulo r,t. Thus if m!=n both r and t divide F5. If m=n this test imposes no condition.

The complete scalar search now consists of the following necessary conditions:

* r<t are primes in [23,924]; j_r,j_t in {2,3}, with the corresponding prime <=70 whenever its j=3.
* 6<=m<=n, m<=20, m+n<=min(r,67)+6. (Here p<=r.)
* If m!=n, F5 divisible by both primes.
* Two distinct-row/column non-tame cell size profiles fit within (m,n), for type j_r modulo t and independently type j_t modulo r, with the N2 or Q3 tests above. For type three we may even allow a or b equal to three in this arithmetic relaxation; this only enlarges the necessary set.

The exact [scalar certificate](../sims/four_forbidden_agent7.py) enumerates 8,042,008 profiles in the first two conditions. Exactly 198,980 survive the F5 test. The two-cell constraints leave only nine:

| r | t | m=n | j_r,j_t |
|---:|---:|---:|---|
| 41 | 43 | 20 | 2,2 |
| 41 | 53 | 20 | 2,2 |
| 41 | 89 | 20 | 2,2 |
| 43 | 53 | 17,18,19,20 | 2,2 |
| 43 | 89 | 20 | 2,2 |
| 53 | 89 | 20 | 2,2 |

For clarity the two-cell test is exact and needs no search over actual groups. For each prime q and type j, calculate for each a in [3,20] the minimum b in [3,73] satisfying the nonzero numerator/divisibility test (and a!=b for type three). Then for each m, take the minimum sum of these b values over a,a'>=3 with a+a'<=m. This minimum is <=n precisely when two scalar cell profiles can fit. Repetition of the same size profile is allowed because actual cell coordinates could differ. This is a safe necessary relaxation.

## 6. Exclude all nine profiles simultaneously

In every survivor m=n>=17. Take an extra active projection (not r or t); it has h=2. Section 2 shows both supports have exactly five nodes and both largest fibers have size <=4. Hence every critical local cover has total degree at most 6. Such covers are integer tame even in mixed-primary groups of least prime >=23: induct on the number of primary components. All local degrees <=6 are tame by induction; Hermite transfer excludes degree below critical by adjacent zeros, and at critical degree the sole coefficient has magnitude at most binom(6,3)=20<q, forcing integer zero. The trivial group is the elementary base, since its nonempty inputs are singleton. The coefficient magnitude bound follows from the ordinary binomial coefficient of the same total degree by triangle inequality. If a local cover has higher degree than critical it is tame by definition. Thus every cell in this extra projection is tame and the original cover is impossible.

This excludes all disconnected cases and completes the theorem. To pass from covers to the stated inequality take C as the restricted sumset whenever its size is <p.

## Consequences and boundaries

The merging lemma has independent scope: for a counterexample with minimal forbidden cardinality s and, subject to that, minimal distinct-prime count, every projection obeys the local strong bound (smaller s or fewer primes). The weighted Hall argument, with its saturation alternative, then bounds its minor size by D_s even for inactive projections. Thus all its primary primes are <=D_s. More sharply inactive projections are impossible if p>6 and Hall saturation is excluded; for h=1 the saturation alternative needs p<2s-9. In the fixed-four case this is automatic.

For s>=5 the elementary graph may have more components, and a projected difference label can contain more than one potentially non-tame subfiber. The present proof does not claim their exclusion. It also does not increment the verified original count. The proof uses the earlier primary/Hermite theorems and cap-19 result, and a small exact arithmetic search, not an end-to-end Lean formalization. Independent review should focus on the component merging step, the two- and three-forbidden critical tests, and the multiplication by the common exceptional difference label. The scalar script independently verifies the coefficient identities and full profile totals.
