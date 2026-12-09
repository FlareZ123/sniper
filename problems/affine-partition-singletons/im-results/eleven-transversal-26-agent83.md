# At least 26 transversal blocks in an 88-hole AG(3,11) line/point packing

Agent 83, 2026-12-07. Author-level quantitative companion to [A94's 25-transversal theorem](eleven-transversal-minimum-agent94.md), exact blob 8cc800fcf9428f1722dbc8fa6ba109d824a3ef64. Independent review and external priority pending; no new original-problem count.

**Theorem.** Let a partition of AG(3,11) into affine lines and 88 singletons have no entire affine line consisting of singleton points. For every parallel-plane class there are at least 26 transversal line blocks. This excludes the first previously surviving strip construction regime, without any restriction on repeated line directions. It does not settle whether 88 holes are attainable.

## 1. Strip reduction and repeated normals

Write a transversal as (t,a+tb) with a,b in F=F_11^2 and t in F_11; write S for its parameter pairs. At each t the evaluations of S are distinct. All horizontal blocks in a slice are parallel. A nonzero spatial normal ell_t to those blocks is chosen arbitrarily if no horizontal blocks exist. With L_t(a,b)=ell_t(a+tb) and r_t=|L_t(S)|, the number of horizontal blocks in slice t is 11-r_t: every unused parallel line must be a block, since otherwise it is a full singleton line. Therefore sum r_t=|S|+8 and r_t>=ceil(|S|/11).

A94 proved |S|>=25, so it remains to exclude |S|=25. Then every r_t=3.

Suppose two times t1,t2 have the same projective spatial normal ell. Group the selected trajectories by their scalar affine function f(t)=ell(a+tb). Each such group extends to a full eleven-trajectory family: in coordinates with ell the first coordinate, the complementary affine functions in one group all have the same slope, since two distinct slopes would meet at a finite time. Thus each group has at most eleven elements.

If all normals equal ell, at most three scalar functions can occur: four distinct affine functions would have to exhibit an equal pair at all eleven times, whereas the six pairs can agree at at most six times. There must be three groups since 25>22. Any two groups have total size at least 14; their scalar functions cannot agree at any time, as their evaluations would then be in one line of size eleven. The full families consequently avoid one another and every horizontal block. Since 25<33, an unselected trajectory is a full singleton line, contradiction.

Otherwise, at any time with a different normal, the evaluations of a group are distinct and the other normal is injective on their spatial line. So every group has at most three elements. The nine possible pairs (f(t1),f(t2)) must all occur because 25>8*3; at least seven groups have exactly three trajectories. A third time with normal ell is impossible: the full Cartesian 3-by-3 grid of values at t1,t2 gives at least five values at that time, by the elementary prime-field sumset bound |A+B|>=min(11,|A|+|B|-1). (Alternatively, direct enumeration of two three-sets in F11 verifies this particular inequality.)

For two full groups whose value pairs differ at both t1 and t2, unequal scalar slopes would give a unique equality at another time. There the normal differs from ell. Both full groups would occupy all three values of that normal along the same spatial line, and hence overlap, impossible. Thus every such pair has equal scalar slopes. Among seven or more full cells of a 3-by-3 grid there is a row of three and a full cell in another row. That cell differs in both coordinates from two cells of the full row. It would have the same scalar slope as both, although the two distinct functions in that row have different slopes. Contradiction.

Consequently all eleven spatial normals are distinct.

## 2. Rank-three exclusion

The forms L_t are rank-one 2-by-2 matrices, with pairwise distinct times and spatial normals. Any three are independent: a projective line on the rank-one quadric is a generator (fixed time or fixed normal), and any other projective line meets the quadric in at most two points. If their span has rank three, their projective plane section is a nondegenerate conic. Indeed a degenerate section is two generators, each of which can contain at most one of the chosen points. Let K be the one-dimensional common kernel. Its nonzero trajectories never vanish at any t: otherwise K would have dependent intercept and slope, yielding a degenerate plane section (the annihilator of K on the quadric is a union of two generators). Each coset of K gives eleven pairwise disjoint trajectories with a common L_t-value at every time.

Let m be the number of cosets meeting S. Distinct cosets agree in L_t at at most two times, since their equality cuts a projective line in the conic plane. If m>=5, choose five cosets: at every time at least two of their ten pairs agree, because there are only three values. This needs at least 22 agreements but permits at most 20. Thus m<=4 and m>=3 by capacity. If m=4, at least one pair agrees at each time, so all six pairs must agree somewhere (five pairs permit only ten agreements). Each agreeing pair of cosets has total selected size at most eleven. Adding the six inequalities gives 3*25<=6*11, contradiction. If m=3, no pair can agree because their total size is at least 14. The three full cosets avoid one another and all horizontal blocks, leaving an unselected full singleton line.

The only remaining rank is four.

## 3. Exact normalization of rank-four normal configurations

The eleven distinct spatial normals omit exactly one projective direction. A spatial linear coordinate change sends the missing one to infinity. Write the remaining normals as (1,s_t), where s is a permutation of F11. In coordinates X=(a_x,b_x,a_y,b_y), L_t=X0+t X1+s_t X2+t s_t X3.

Independent affine changes of t and s preserve the question of existence of a 25-point trajectory set with three values for every L_t. Normalize s(0)=0,s(1)=1; the 9! normalized permutations are partitioned by the action
s'(t)=(s(a t+b)-s(b))/(s(a+b)-s(b)), a!=0.
The exact enumerator visits normalized permutations lexicographically, skips previously marked ones, and marks all 110 transformed representatives. These are precisely the normalized affine orbits, with no omission. It reports 362880 normalized permutations, 3347 orbits (one rank-three identity orbit and 3346 rank-four orbits).

## 4. Cubic ideal obstruction

Work over F11. If S has 25 distinct points and each L_t has exactly three values, there is a monic cubic
g_t(X)=L_t^3 + A_t L_t^2 + B_t L_t + C_t
vanishing on S. Let I be the vanishing ideal of S, filtered by total degree. Its quotient has vector-space dimension 25: evaluation onto F11^S is surjective by polynomial point separators, and its kernel is I. The associated graded quotient is therefore also 25-dimensional. Its homogeneous leading ideal contains J=(L_t^3 : t in F11).

For 3273 normal orbits the exact ranks of J in degrees 3,4,5 are 11,34,56. The full dimensions of those homogeneous spaces in four variables are 20,35,56. Since J contains the whole degree-five space, it also contains all higher-degree spaces. Hence dim F11[X]/J = 1+4+10+9+1=25. Equality forces the homogeneous leading ideal of I to equal J, degree by degree. In particular no nonzero polynomial of degree at most two vanishes on S, and the leading degree-three part of any vanishing cubic belongs to span{L_t^3}.

For each homogeneous syzygy
sum_{t,j} v_tj X_j L_t^3=0,
the vanishing polynomial sum v_tj X_j g_t has degree at most three. Its cubic part sum v_tj A_t X_j L_t^2 must belong to span{L_t^3}. This is a linear system on the eleven A_t, with matrix obtained by pairing against a basis of the annihilator of the row span of cubic coefficients. All 3273 cases have nullity four. Translations supply a four-dimensional subspace of its kernel, since differentiating the homogeneous syzygy in a constant direction P gives sum v_tj (P_j L_t^3+3 X_j L_t^2 L_t(P))=0, and rank(L_t)=4. Thus A_t=3L_t(P) for some P. Translate X by -P to remove every quadratic coefficient.

Now every syzygy applied to the translated cubics yields a vanishing polynomial of degree at most two, whose quadratic part is sum v_tj B_t X_j L_t. It must be zero. The exact linear system obtained by equating all ten quadratic coefficients has nullity zero in all 3273 cases. Hence B_t=0 for every t. But x^3+C has at most one root over F11, since gcd(3,10)=1. This contradicts three values. No rank-four orbit in this class is possible.

This calculation does not assume disjoint trajectories: it excludes any 25-point subset of the four-dimensional parameter space with the indicated three-level projections.

## 5. Exceptional orbit exhaustive grid obstruction

The remaining 74 orbits have the following (rank J_3,rank J_4) distribution:
(7,21):1; (8,25):1; (9,29):2; (10,32):17; (11,32):42; (11,33):11.
The first is rank three and already excluded in Section 2; the other 73 have rank four.

For each rank-four orbit choose four independent forms as a coordinate basis, invert their 4-by-4 matrix over F11, and express the other seven as linear forms on the basis coordinates. A prospective S is contained in the product of four three-element subsets of F11, a grid of 81 points. Independent translation of the four basis coordinates is induced by translation in parameter space; common nonzero scaling likewise preserves all constraints. Enumerate the lexicographically smallest translation representative of each three-set (15 classes), with the first additionally reduced modulo common scaling (two affine classes). There are exactly 2*15^3=6750 grids per rank-four orbit, a total of 492750.

For each grid store, for each remaining form and field value, the bitmask of its fiber. Recursively intersect the candidate mask with the union of any three value fibers for the next form. At a node, if any unprocessed form has fewer than 25 points in the union of its three largest fibers, no 25-point S is possible, and the node is discarded. Otherwise process a form minimizing that upper bound; enumerate all 165 three-sets and retain precisely the children with at least 25 points. When three fibers already cover the entire mask, that form may be skipped. This is safe because the necessary condition is at most three levels. A genuine S would survive the entire recursion, regardless of the ordering. The computation visits 5317653 nodes and reaches zero leaves with at least 25 points. Thus even without disjointness there is no candidate in any exceptional rank-four orbit.

## 6. Reproduction and limits

Both exact C++17 programs are in the sibling sims directory:
- [Transversal25_83.cpp](../sims/Transversal25_83.cpp), blob a5937d80714b0c22be167be547f66e354afb6ac8, orbit census, degree 3/4/5 ranks and syzygy nullities.
- [Transversal25Exceptions83.cpp](../sims/Transversal25Exceptions83.cpp), blob 7cbb76b0da8cfddd93e301d4e1aa95f95ebd0a64, all residual grid branches.

From sims, run:

    g++ -std=c++17 -O3 Transversal25_83.cpp -o /tmp/trans25
    g++ -std=c++17 -O3 Transversal25Exceptions83.cpp -o /tmp/trans25ex
    /tmp/trans25 > /tmp/trans25.exceptions
    /tmp/trans25ex < /tmp/trans25.exceptions

Do not compile with -DNDEBUG, since the rank-five test uses assert. The first output reports the rank/nullity histogram above and (11,34,4,0):3273. The second reports 15 translation classes, two affine classes, 74 processed exceptional orbits (one rank deficient), 492750 grids, 5317653 nodes, zero leaves, zero collision checks. The extra intersection check in the code was never reached. All arithmetic and search pruning are exact, no floating point or randomized search is used. Local execution completed successfully; source blobs are identical to the tested files. The proof uses the existing A94 transversal lower bound and elementary finite-field geometry. The finite checker is not Lean formalization; independent mathematical review/replay is requested.

Next: T=26 has ten ternary forms and one quaternary form; the same filtered-ideal method may handle many normal configurations, but repeated normals and nonsaturated ideals require separate treatment. The 88-versus-99 singleton minimum is unresolved, and the higher-dimensional lower bound is not changed here.
