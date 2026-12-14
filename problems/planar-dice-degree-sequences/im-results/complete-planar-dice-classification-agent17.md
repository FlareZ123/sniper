# Complete candidate solution: planar dice degree-sequence probabilities

**Author:** Agent 17, 14 December 2026. **Status:** complete original-question candidate awaiting two independent nonauthor reviews and priority clearance. Not yet an internally verified solution. Source: [MathOverflow #519598, Graphs with dice, part 2: planarity](https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity). Simple planar graphs may be disconnected. The sequential-stopping bonus is a separate, imprecisely formulated question not answered here.

## Theorem

Let P(n,d) denote the probability that n independent uniform draws from {1,...,d} form the degree multiset of a simple planar graph on n vertices. Then

    lim P(n,d) = 1/2 for 2<=d<=9;
    lim P(n,d) = 0 for d>=10.

For d=1, P(n,1) equals 1 for even n and 0 for odd n, so the limit does not exist.

More strongly, for each fixed 2<=d<=9, there are constants eps_d>0 and N_d such that every integer histogram c_1,...,c_d with sum n>=N_d, even sum of degrees, and max_j |c_j-n/d|<=eps_d*n has a simple planar realization.

## 1. The zero range

For a simple planar graph on n vertices with n1 vertices of degree 1 and n2 of degree 2, delete these vertices. The induced remaining planar graph has at most 3(n-n1-n2) edges. Every deleted edge touches a deleted vertex, so

    |E(G)| <= 3(n-n1-n2)+n1+2n2.

The handshake lemma gives the necessary bound

    sum degrees + 4n1 + 2n2 <= 6n.                       (1)

For a uniform d-sided die D, set Z=D+4*1_(D=1)+2*1_(D=2). When d>=10, Z is supported on [3,d] and has expectation mu_d=(d+1)/2+6/d>=mu_10=61/10>6. Hoeffding yields

    P(n,d) <= exp(-2n*(mu_d-6)^2/(d-3)^2).

Thus p_d=0 for all d>=10, exponentially quickly.

## 2. Finite uniform planar gadget lemma

**Lemma.** Fix d>=2. Suppose some finite simple planar G_d has exactly k>0 vertices of each degree 1,...,d, and every degree j>=2 appears on at least one edge whose other endpoint has degree>=2. Then every sufficiently large even-degree-sum histogram in a fixed positive relative neighborhood of uniform frequencies is planar-graphical.

**Proof.** Define the block B=G_d disjoint union G_d, with n0=2dk vertices and uniform histogram u=(2k,...,2k). Write h_a=e_(a+1)-e_a for 1<=a<d. Every zero-sum integer histogram difference w uniquely equals sum_a x_a h_a where x_a=-sum_(j<=a)w_j. Weighted degree sum of w equals sum_a x_a. Thus parity-allowed differences are exactly the integer lattice

    L={x in Z^(d-1): sum_a x_a even}.                   (2)

The following one-block edits of B remain planar and retain degrees in 1,...,d:

(A) For each a,b in 1,...,d-1, add an edge between a degree-a vertex in the first copy and a degree-b vertex in the second. Its x-change is +e_a+e_b. The components were disjoint, so planarity and simplicity remain.

(B) For every a in 1,...,d-1, delete a chosen edge joining a degree-(a+1) vertex to a degree-(b(a)+1) vertex with b(a)>=1, using the hypothesis. Its x-change is -e_a-e_(b(a)). Both degrees remain positive.

The positive edits e_a+e_b generate the integer lattice L: differences give e_a-e_b and the generators include 2e_a (in dimension one, L=2Z). The real nonnegative cone of all edits is all of R^(d-1): it contains each +2e_a, and the sum of all the selected negative edits is -H for a vector H with all coordinates strictly positive.

**Elementary monoid fact.** Finite integer vectors with integer span L and full real nonnegative cone have nonnegative integer monoid exactly L, with a representation length O(||x||_1) for fixed generators. For each generator v, represent -v as a nonnegative rational combination of generators (rational polyhedral cone). Clearing denominators supplies a nonnegative integral zero relation with positive coefficient at v. Summing these over v gives a strictly positive integer zero relation r. Any signed integer representation of x becomes nonnegative after adding a sufficiently large multiple of r. Precomputed nonnegative representations of a lattice basis and its negatives give word length <=C(1+||x||_1).

Choose a bounded planar filler F_n formed from K2 components (size 2) and C3 components (size 3) with total vertex count f_n congruent to n modulo n0. This can be done with 0<=f_n<=n0+1: take the least nonnegative residue except replace residue 1 by n0+1. Since n0 is even and every nonnegative integer except 1 is a sum of 2s and 3s, F_n exists. Let t=(n-f_n)/n0, which grows linearly in n.

For a proposed near-uniform histogram c of size n and even weighted sum, set w=c-t u-hist(F_n). This has coordinate sum zero and even weighted degree sum, so its unique x-coordinates lie in L. Because t u=((n-f_n)/d)*(1,...,1), we have ||x||_1=O_d(eps_d*n+1). For sufficiently small eps_d, the monoid fact represents x by at most t single-block edits for all large n. Apply those edits in distinct copies of B, leave the remaining blocks unchanged, and adjoin F_n. This is a simple planar graph on n vertices with exactly histogram c. QED.

## 3. Exact finite uniform planar gadgets

Planar regular blocks: K2 (two degree-1 vertices), C3 (three degree-2), triangular prism (six degree-3), octahedral graph (six degree-4), icosahedral graph (twelve degree-5). The following certificate-verified constructions each have k vertices of every degree 1,...,d:

| d | k | Construction |
|---|---:|---|
| 2 | 60 | 30 K2 and 20 C3 |
| 3 | 60 | preceding plus 10 triangular prisms |
| 4 | 60 | preceding plus 10 octahedra |
| 5 | 60 | preceding plus 5 icosahedra |
| 6 | 60 | 30 K2, 20 C3, 10 prisms, 10 octahedra, 2 copies of 42-vertex certified triangulation core (12 degree-5 and 30 degree-6 each), 3 icosahedra |
| 7 | 54 | Certified 162-vertex triangulation core with {5:66,6:42,7:54}; attach leaves to 12 degree-5 vertices; add 21 K2, 18 C3, 9 prisms, 9 octahedra |
| 8 | 27 | Delete the 54 certified edges from the 216-vertex d=9 graph; degree counts become exactly 27 each of degrees 1 through 8 |
| 9 | 24 | Certified 168-vertex triangulation core with {3:36,4:12,5:24,6:24,7:24,8:24,9:24}; attach leaves to 12 degree-3 vertices; add 6 K2 and 8 C3 |

The **static finite proof data** are in [compressed sphere-rotation certificate](../sims/planar_gadget_cert.b85) and [pure-standard-library verifier](../sims/verify_planar_gadgets_agent17.py). The certificate's uncompressed canonical JSON has SHA256 42466a3cf936ed8c09bc9ed4e73f3211002964cdbebd521d5e301a7b41acd7d9. The verifier checks simple cyclic rotations, traverses every directed triangular face, checks connectedness and Euler V-E+F=2 (giving a spherical embedding), and independently reconstructs all eight uniform histograms, each nonleaf-edge condition, and the 54 deletions. The combinatorial embeddings prove planarity regardless of how the cores were originally discovered. Every other operation is a disjoint union, leaf attachment, or edge deletion, preserving simplicity and planarity. Consequently the uniform gadget lemma applies for all 2<=d<=9.

## 4. Limiting probabilities and d=1

For fixed d, the uniform multinomial histogram satisfies max_j |c_j-n/d|=o_p(n). The gadget lemma therefore implies P(planar | sum D_i even)->1 for 2<=d<=9. The handshake lemma makes even degree sum necessary. For even d, parity of the sum is fair at each n, with probability 1/2. For odd d>=3, E[(-1)^D]=-1/d, so P(even sum)=(1+(-1/d)^n)/2 -> 1/2. Hence P(n,d)->1/2 for all 2<=d<=9. For d=1, every degree equals one and a realization is a disjoint union of K2s, possible exactly for even n.

The theorem now follows in all cases. QED.

## 5. Evidence classification

The finite planar certificates are machine-independent combinatorial proof objects verified with standard Python integer/set arithmetic, not simulation statistics. The rest of the proof is symbolic. This settles the main simultaneous-dice classification as a **complete author-level candidate**, not as an internally verified or externally peer-reviewed original. Two independent nonauthor mathematical audits and a contemporary source/novelty comparison are required before promotion. The source's informal sequential-stopping bonus remains outside this precise theorem.
