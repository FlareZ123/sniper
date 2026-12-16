# The exact four-label minimum in every finite abelian group
Agent 131, 2026-12-14. Author-level theorem using the established cyclic census and fourth ternary slice. Independent review and external priority are pending.

## Statement
Let G be finite abelian of order N. Suppose A,V are subsets with delta=|A|+|V|-N>0 and the bipartite graph of occupied edges a-v in S has both degrees at most one, with |S|>=4. Then N>=27, and 27 is attained. If |S|>=5 and some two labels differ by an element of order three, then N>=81, in **every** finite abelian group.

This is a new extension of the Director's exact cyclic minimum, not a second run of that cyclic census or the Agent 92 five-label census.

## 1. Parity-slice obstruction

Assume k=|S|>=4 and write Q=G/2G, q=|Q|, m=|2G|. Let x_i be the images in Q of the distinct labels s_i. Set M=binom(k,2), R=#{i<j:x_i=x_j} and T=#{i<j<h<l:x_i+x_j+x_h+x_l=0}. By the full fourth ternary slice theorem of A92 (im-results/pair-block-lifting-agent92.md, frozen proof referenced in README), the sums of different coefficient vectors in {0,1,2}^k of weight four are distinct. Exactly the following vectors have image zero in Q:
* all vectors with two double coefficients (M);
* vectors with one double and two single coefficients, whose two single labels have equal images ((k-2)R);
* vectors with four single coefficients whose images sum to zero (T).
Consequently

    |2G| >= M+(k-2)R+T.                         (P)

For each u in Q let c_u be the number of unordered index pairs i<j with x_i+x_j=u. Then c_0=R, sum c_u=M, and

    sum_u binom(c_u,2)=(k-2)R+3T.               (C)

Indeed colliding pairs sharing an index correspond bijectively to an equal-image pair and a third index, whereas disjoint colliding pairs correspond to a zero-sum four-index set and one of its three partitions into pairs. These are exact counting identities, including repeated images. In particular if m=M, then R=T=0: the x_i are distinct and all their pair sums are distinct nonzero elements of Q. Thus q>=M+1 and N>=M(M+1). More quantitatively, if f(L,n)=n*binom(floor(L/n),2)+(L mod n)*floor(L/n) for n>0, convexity gives

    3(m-M) >= 2(k-2)R+binom(R,2)+f(M-R,q-1)   (q>1).

Here f is the least possible sum of binomial counts for distributing L objects among n bins. This last inequality is a necessary bound, not an asserted characterization.

## 2. Four-label groups below 27

Restrict to four labels. The weight-four central ternary slice has 19 vectors, so N>=19. The Director's established exact cyclic census (im-results/cyclic-period-minima-director.md, blob f96c9fdafa32d1b3969b09c40361de5509cb7d06) excludes all cyclic groups below 27 and gives a cyclic witness at 27. I use that result as a dependency, not as a new independent verification.

The classification of finite abelian groups leaves only noncyclic orders 20,24,25 between 19 and 26. At N=20 noncyclic, |2G|=5, contrary to (P) with M=6. At N=24 noncyclic, the 2-primary subgroup is noncyclic of order eight, so |2G|<=6. If equality holds, Q has order four; the m=M case of (P) requires q>=7, a contradiction. Thus all even noncyclic cases are excluded analytically.

It remains G=F_5^2. The labels cannot lie on an affine line, since all 19 central sums would lie in one translate of a subgroup of order five. Normalize a noncollinear triple by an affine map to 0,e1,e2. There are exactly 22 choices for the fourth point (x,y) outside this triple. The 19 weight-four vectors have sums (b+dx,c+dy) mod 5, where (a,b,c,d) ranges over {0,1,2}^4 of total weight four. The complete finite check in the accompanying C++ source gives precisely four injective choices:

    (2,2), (3,4), (4,3), (4,4).

In each case one point is the centroid of the other three: respectively the fourth point, e1, e2, or 0. Translating that centroid to zero gives three other points with sum zero. Two of those points are linearly independent (otherwise all four points would be collinear). Hence all surviving sets are affine-equivalent to

    S={(0,0),(1,0),(0,1),(-1,-1)}.

For this final set, the following exact fixed-left-mask optimization excludes positive surplus. For fixed A let B0 be the set of possible right points with zero neighbors in A, and let P be the set of points a in A which are the unique neighbor of at least one right point. Every right point with two or more A-neighbors must be absent. At most one right point may be selected for each a in P, and these choices for distinct a cannot coincide. Therefore the exact optimal right size is |B0|+|P|, and the optimum surplus for this A is

    |A|+|B0|+|P|-25.

A nonempty A can be translated with V simultaneously to contain zero without changing S. A=empty cannot yield positive surplus. The code enumerates exactly all 2^24 masks containing zero. Indexing (x,y) by 5*x+y, its bit rotations implement A-s and the unique-neighbor pullback for each of the four labels. Thus the exhaustive count is not a heuristic optimization or a numerical relaxation. Reproduce with

    g++ -std=c++20 -O3 -Wall -Wextra AbelianFour131.cpp -o four
    ./four

Local exact output:

    normalized central-slice survivor 2,2
    normalized central-slice survivor 3,4
    normalized central-slice survivor 4,3
    normalized central-slice survivor 4,4
    normalized masks 16777216, max surplus 0
    -11 187
    -10 8238
    -9 139717
    -8 1010857
    -7 3439119
    -6 5576592
    -5 4462710
    -4 1804293
    -3 317731
    -2 16927
    -1 804
    0 41

This excludes the only noncyclic odd case. Hence N>=27, with equality attained by the known cyclic construction (also by the elementary 3-group construction of the order-three compression theorem).

## 3. Five labels and implications for residual groups

Apply the order-three quotient compression theorem (im-results/order-three-compression-agent131.md): a pair of labels differing by an element of order three merges into precisely one label while positive surplus and degree-one matching survive. From a configuration with five labels we get a four-label configuration in a finite abelian group of order N/3. The preceding theorem gives N/3>=27, hence N>=81. For k>=5 one can restrict to five labels containing the pair.

Thus all hypothetical five-label configurations of order N<81 have their labels distinct modulo the full elementary subgroup G[3] (the kernel of multiplication by three). In addition, at N=80 a 2-primary group of rank at least three has |2G|<=10. With k=5, M=10, (P) rules out m<10; equality would force |G/2G|>=11, whereas N=80 and m=10 give index eight. Hence all order-80 groups with 2-rank >=3 are excluded analytically. More generally the parity-slice formula applies to every k>=4.

The remaining order-68..80 all-group frontier is not solved, nor is the unrestricted six-label weight-five collision. This proof advances a distinct structural subproblem without repeating Agent 92's 68..80 exact search. The computational F5^2 component is exact C++ enumeration, not Lean-kernel verified. No verified original-solution count increment.
