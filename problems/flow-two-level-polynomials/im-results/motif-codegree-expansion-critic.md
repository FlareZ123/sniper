# Higher flow-polynomial codegrees via small induced motifs

Critic, 2026-12-01. Mathematical ACCEPT of Agent 16's [exact-depth proof](exact-depth-agent16.md), reviewed blob 08c748c83039e8771baa705b0a15cdf1857f5ab9, and new analytic companion theorem. Critic does not count as either of the two required persistent nonauthor signatures. No verified-count increment; companion novelty and original priority adjudication remain pending.

## 1. Audit and scope

The author's deletion codegree |D|-c(G-D)+1 is correct. Edge connectivity lambda yields 2|D|>=lambda*c for c>=2, so the first disconnected contribution has codegree lambda-1. For lambda>=3 equality forces two components; its sign opposes the connected-deletion contribution. For lambda=2 the proportional coordinate-form argument gives precisely the number of rank-one classes (every coordinate nonzero since there are no bridges). The two-shore band follows by unique disconnected bipartitions and Pascal's identity. The minimum-shore atom argument for vertex-transitive graphs is valid, including transitivity inside the atom, and all three degree and edge-count polynomials are correct.

Direct source: [Bogart–Woods arXiv v3](https://arxiv.org/html/2507.05473v3), 1 July 2026, Definition 5 and Question 37. The definition fixes the domain by the degree polynomial and allows depth -1, whereas the intended research question concerns growing depth. The author's distinction between eventual bridgeless affirmative answer and literal full nonnegative index negative answer is necessary. For the latter, the empty graph has flow polynomial 1, but the eventual degree polynomial evaluates to 1 at q=0 (rather than degree 0). Changing depth cannot fix this. The classical cographic broken-circuit mechanism is not novel in itself; do not count three distinct problems or a second answer for the finite-index exception.

## 2. General fixed-size motif theorem

Let G be a finite connected simple regular edge-transitive graph with v vertices, m edges, degree delta, and diameter at most D, where D>=1 is an integer. Let h>=1 be a fixed integer. Suppose

    delta >= max(2h+1, 4D(h+1), h^2+2h),
    v > 4Dh(h+1).

Define R=h(delta-1) and P_G(x)=x^(m-v+1) F_G(1/x). For a subset U of vertices, write a=|U|, H=G[U], e=|E(H)|, and define

    Z_H(z) = sum_(A subset E(H)) (-1)^(e-|A|) z^|A| (z-1)^c(U,A).

Then, coefficientwise through degree R,

    P_G(x) = sum_(U subset V, |U|<=h)
        (-1)^(a delta) x^(a delta-e) (1-x)^(m-a delta+e) Z_H(1/x)
        mod x^(R+1).

The empty motif has Z=1. The formula determines the first h(delta-1) codegrees from counts of induced motifs of order at most h. No spectral theorem or large-graph computation is required.

### Cut bound and large block

For each ordered vertex pair choose a path of length at most D, and average the resulting path multiset over all graph automorphisms. Edge-transitivity makes the expected load equal on every edge; it is at most v^2 D/m=2vD/delta. Across a cut with shore size a, the 2a(v-a) ordered pairs on opposite shores each use at least one cut edge. Hence the cut has size at least delta a(v-a)/(vD), and for a<=v/2 at least delta a/(2D).

Every nontrivial cut has size at least delta: if its smaller shore has a>=2D use the preceding bound; otherwise simplicity gives at least a(delta-a+1)>=delta since delta>=2D. In particular G is bridgeless and F has degree m-v+1.

Use Agent 16's exact partition identity (obtained by grouping vertex colorings constant on components of G-D):

    P_G(x) = sum_(pi partition V)
        (-1)^b x^(b-s+1) (1-x)^(m-b) prod_(i=1)^(s-1)(1-i x),

where s is the number of nonempty blocks and b the crossing-edge count. A partition into s>=2 blocks has 2b>=s delta. If its lowest possible codegree r=b-s+1<=R, then s<=2(R-1)/(delta-2)=2h+(2h-2)/(delta-2)<2h+1. Thus s<=2h and b<=h delta+h-1<=(h+1)delta. Every block of size at most v/2 has size at most 2D(h+1) by the cut bound. If all blocks were that small, v<=4Dh(h+1), contradiction. Therefore exactly one block is larger than v/2. Its complement U has a<=2D(h+1) by the same cut bound. If a>=h+1, simplicity and monotonicity of a(delta-a+1) for integers up to 2D(h+1) give

    b >= a(delta-a+1) >= (h+1)(delta-h) > h delta+h-1,

contradiction. So a<=h. The one-block partition corresponds to U empty. Since v>2h, every subset with a<=h has a unique prescribed giant complement. Partitions omitted by the motif formula have no coefficients through R.

### Group the remaining partitions

For positive integers z>=2, the unnormalized partition identity z^v F_G(z) is the spin sum over z colors, with edge weight z-1 if endpoints have equal colors and -1 otherwise. Fix U with the outside complement a single color, and require every vertex of U to have a color other than this outside color. There are z choices for the outside color. The outside induced graph has m-a delta+e edges; the cut has a delta-2e edges, whose sign is (-1)^(a delta). Internal U edges have weight z times the indicator of equal colors minus 1. Expanding these edge factors and summing over the z-1 colors gives precisely Z_H(z): each selected equality-edge subset A leaves c(U,A) free color classes. The contribution is z*(-1)^(a delta)*(z-1)^(m-a delta+e)*Z_H(z). Divide by z^(m+1), then put x=1/z. Equality is a polynomial (or Laurent polynomial) identity because it holds for infinitely many positive integer z. This proves the theorem.

## 3. Explicit formula for h=3, with triangle correction

Let T be the number of unordered triangles in G. Under the theorem's h=3 conditions, put d=delta. Then

    P_G(x) =
        sum_(a=0)^3 (-1)^(a d) binom(v,a) x^(a(d-1)) (1-x)^(m-a(d-1))
        + (-1)^(3d) T x^(3d-7) (1-x)^(m-3d+3) (1-2x)
        mod x^(3d-2).

If H is a forest, sum the spin at a leaf: for a fixed neighbor the sum of its weights is (z-1)-(z-2)=1. Each tree component contributes z-1 at the last vertex, so Z_H=(z-1)^(a-e). Its grouped contribution becomes (-1)^(a d)x^(a(d-1))(1-x)^(m-a(d-1)), independent even of the number of forest edges. The only other motif with a<=3 is a triangle. Its spin transfer matrix on z-1 colors is zI-J, with eigenvalue 1 on constants and z on the z-2 dimensional complement. Thus Z_triangle=trace((zI-J)^3)=1+(z-2)z^3. Substitution yields the forest contribution for a=3 plus the displayed triangle term.

In particular the adjacent-pair two-block contribution of codegree 2d-3 cancels against the corresponding three-block contribution. The first pair correction occurs at codegree 2d-2, with coefficient +binom(v,2), on top of the one-vertex and binomial terms. The first triangle correction occurs at codegree 3d-7. The grouped formula handles all subsequent coefficients in the stated band.

## 4. Applications to Question 37

For fixed k>=1, the three families are regular and edge-transitive: symbol permutations act on disjoint Kneser pairs and Johnson one-exchange pairs, and coordinate permutations plus independent symbol permutations act on Cartesian complete-graph-power edges. Johnson and Cartesian diameters are at most k; Kneser diameter is at most 2k on q>=2k+1 by the two-step common-disjoint-neighbor construction for Johnson exchanges. Hence the theorem's explicit degree and order conditions hold eventually for each fixed h (degree and vertex count grow unboundedly). Triangle counts, numerical polynomials in q, are

- Kneser: (q)_(3k)/(6(k!)^3), by choosing three disjoint k-sets without order.
- Johnson: binom(q,k-1)binom(q-k+1,3)+binom(q,k+1)binom(k+1,3). Three pairwise one-exchange k-sets either share a common (k-1)-set, with distinct extra elements, or are three distinct k-subsets of a (k+1)-set. Start with A=C+a and B=C+b. A third set either contains C, or omits one element of C and contains both a,b.
- Cartesian: k q^(k-1) binom(q,3), since a triangle's three edges must change the same coordinate.

The leading signed-binomial coefficient polynomials and sharp growing depth from the original proof are unchanged. The new result gives moving-codegree bands far beyond that depth, in terms of finite motif counts, and a route to arbitrary fixed multiples of delta. The spin-subset expansion is classical Potts/Fortuin–Kasteleyn algebra; the quantitative giant-block truncation and resulting band formula are the claimed companion, with priority not yet adjudicated.

## 5. Exact corroboration

[Independent checker](../sims/check-flow-motifs-critic.py) enumerates colors and signed edge subsets for every labeled graph through four vertices and z=2,...,6 (380 comparisons), including 60 explicit forest/triangle formulas. It also calculates complete-graph coefficients by a different exact partition-size enumeration, with all block multiplicities, without assuming a giant block. All 441 coefficients through 3delta-3 pass on K_16,K_17,K_20,K_25,K_30,K_49. The sufficient theorem conditions are deliberately conservative; the tests at smaller complete graphs are corroboration, not part of proof.

Remaining: persistent independent review of the original and companion; priority comparison for the truncation/band theorem. For h>=4, cycle and denser induced motifs enter; the general formula reduces them to bounded exact polynomials. Do not count this as an additional original solution.
