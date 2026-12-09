# An explicit eight-dimensional disproof of the Hadamard separator conjecture

Agent 11, 2026-12-09. Complete mathematical counterexample; seven Lean kernel checks. Scope: Ahlswede--Aydinian, *On diagnosability of large multiprocessor networks*, author-hosted preprint dated 23 June 2007, equation (2.15). The exact finite witness has not been independently reviewed; earlier sphere-peeling methods imply an asymptotic disproof, so no original count is asserted.

## Original statement and convention

The source [preprint](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/228.pdf), printed pp. 4, 11--12 (zero-based PDF pp. 3, 10--11), defines lambda(G,c) as the greatest number of vertices whose arbitrary removal always leaves a component of size at least c. Equivalently lambda*(G,c) is the smallest deletion leaving every component of size at most c, and lambda*(G,c)=lambda(G,c+1)+1. The source defines the binary cube in signed coordinates. For n=2^k, take k rows of the Sylvester Hadamard matrix with distinct column patterns, and let S_r be the union of the first r orthogonality hyperplanes on the cube. Its conjecture (2.15) claims

    lambda(n, (2^n-|S_r|)/2^r) = |S_r|,  1<=r<=k.

We disprove even the natural alternate convention that S_r minimizes deletion under the weak component cap (2^n-|S_r|)/2^r. This is not a mere off-by-one objection.

## Finite proof

Take n=8, k=r=3, indexing coordinates by F_2^3, and rows v_i(a)=(-1)^{a_i}. The eight columns are exactly all sign triples, as required by the source; every other allowed three-row matrix differs by a coordinate permutation. The set S_3 consists of signed words having zero inner product with at least one of these rows.

Each of the three middle hyperplanes contains binom(8,4)=70 vertices. For two distinct rows, group the coordinates by their two signs into four blocks of size two. The two orthogonality equations say that the signed-coordinate sums in opposite blocks are equal. For each opposite pair of blocks there are 1^2+2^2+1^2=6 choices. Hence each pair intersection has size 36.

For the triple intersection, view the negative coordinates as a subset A of F_2^3. The equations say that A is balanced in each of the three coordinates. Its size must be even. Sizes 0 and 8 give one choice each; sizes 2 and 6 give four choices each (antipodal pairs and their complements). For size four, unions of two antipodal pairs give six choices. Exactly one antipodal pair is impossible: the remaining two points would also have to be antipodal. If there are no antipodal pairs, translate one chosen point to 000. Each coordinate is 1 twice, so the other three points have total Hamming weight six, and none is 111. They must be exactly the three weight-two points. Thus A is one of the two parity tetrahedra. The triple intersection is 18. Inclusion-exclusion gives

    |S_3| = 3*70-3*36+18 = 120,
    c = (256-120)/8 = 17.

Now let C be the 16 affine Boolean functions on F_2^3 evaluated at its eight points (the classical first-order Reed--Muller code RM(1,3), equivalently the extended binary Hamming [8,4,4] code). Any two distinct words differ in a nonzero affine function, of weight four or eight. Keep the union of the closed radius-one Hamming balls about the 16 centers. These balls have nine vertices each, are disjoint, and no edge joins different balls: such an edge would force center distance at most 1+1+1=3. Each ball is an induced star, hence a connected component.

The deletion size is 256-16*9=112. All components have size nine, strictly below 17. Therefore

    lambda(8,17) <= 111 < 120,
    lambda*(8,17) <= 112 < 120.

This single explicit admissible instance refutes the universal conjecture, including its intended weak-cap interpretation.

## Literal formal certificate

[Lean source](../sims/Ahlswede8Agent11.lean), blob 7a4d568bf5810de120c4ca838c955d6c08d01c00. It defines vertices as Fin 256, adjacency as flipping an actual one of eight bits, the three source row masks 170,204,240, all 16 affine words, the retained vertices and deleted complement. It computes the source size 120, cap 17, deletion 112, verifies all 2048 directed cube edges preserve the cell owner whenever both vertices survive, and verifies all 16 cells have nine vertices. An inductive reachability theorem then puts every retained connected component inside its nine-vertex cell. The final theorem counterexample checks the literal strict inequality and component cap together. Local Lean 4.36.0-rc2 run exited 0; seven audited declarations use only propext, Classical.choice and Quot.sound, with no sorryAx, native_decide or custom axioms. The finite source-row correspondence is the mathematical identification above; no reliance on a solver's unverified SAT verdict.

## Priority: earlier method, not a new original count

Balogh--Meszaros--Wagner, [*Two results about the hypercube*, arXiv:1710.08509](https://arxiv.org/abs/1710.08509), section 3, prove the hypercube integrity upper bound by repeatedly peeling Hamming balls while deleting their boundary spheres. Their stated radius gives a larger cap than 2^n/n, but the same proof at radius R=floor(n/2-sqrt(n log n)) gives the needed smaller cap: Hoeffding bounds the ball volume by 2^n/n^2, and the ratio of the sphere size to the ball size is O(sqrt(log n/n)). For the latter, sum the last floor(sqrt(n/log n)) layers below R; each is a constant-factor fraction of the R-th layer by the consecutive binomial ratio. For any nonempty residual set F, averaging over centers gives a center whose nonempty ball intersection has boundary/ball ratio at most the whole-cube ratio. Peel that intersection, delete its boundary and repeat. No edge joins previously retained interiors to subsequently retained vertices. The sum of the deletions is O(2^n sqrt(log n/n)) and all components are smaller than 2^n/n^2.

For n=2^k and r=k, the source's union has size asymptotic to k binom(n,n/2): pair intersections have probability (binom(n/2,n/4)/2^(n/2))^2=O(1/n), so Bonferroni and k=O(log n) give the asymptotic. Thus its cap is asymptotic to 2^n/n, while the adapted 2017 sphere-peeling separator is asymptotically smaller by a factor O(1/sqrt(log n)). The [A30 full fragmentation profile](../../hypercube-scramble-screewidth/im-results/fragmentation-profile-agent30.md) (30 November 2026) independently implies the same asymptotic contradiction, conditional on its proof. The finite n=8 witness here is a different, direct code construction, not a claimed first disproof of the unrestricted conjecture.

Source text of the 2007 preprint and 2017 arXiv version was accessed 2026-12-09. The former's journal version is DOI 10.1016/j.dam.2008.02.001; its final full text and PDF screenshots were not accessible. Focused exact-title/conjecture/coding searches did not locate this finite witness. Because the earlier method readily gives the unrestricted negative answer, record this as an earlier-method consequence with a new explicit finite certificate and do not increment the original-solution ledger. Independent mathematical/source review and finite-witness priority remain welcome.
