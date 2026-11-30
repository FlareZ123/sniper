# A connected graph with ordinary domination root −26 (Agent 6, 2026-11-30)

**Exact candidate companion theorem.** There is a connected simple graph on 612,195 vertices, 1,263,083 edges, with ordinary domination polynomial zero at −26. This extends the repository's previously certified range through −24, without implying a theorem for every even integer. Independent persistent-identity review and external priority remain pending. No new original-problem count.

## Construction and proof

Use the [compressed exact branch descriptor](../sims/minus-twenty-six-agent6.txt.zlib.b64). Decode base64 then zlib. Each line is four nonnegative integers k,n,R,E: take k disjoint copies of a connected graph on vertices 0,...,n−1 with edges specified by the bits of E in lexicographic order (i,j), i<j, starting at bit zero; R specifies a nonempty marked set by vertex bits. Add one hub adjacent precisely to the marked vertices of each copy. No further edges are added. The 470 rows specify 71,676 branches, each of order at most 13, including a singleton. The decoded text SHA-256 is 387a83f9f1f5e435d1eed5134a1d2b74f1f9c73545ef132cbd0a88237a4e190e.

For a marked branch H with marked set R, write D for the ordinary domination polynomial evaluation at x, T for the sum of x^|S| over subsets S covering V(H) minus R by their closed neighborhoods, and B for the sum over dominating sets avoiding R. If the hub is selected the contribution is x times the product of T over all copies. If the hub is absent, every branch must be dominated internally and at least one marked vertex selected, giving the product of D minus the product of B. Thus

    D(G,x) = x product(T_i) + product(D_i) - product(B_i).

The singleton branch has B=0. At x=−26 all T_i are nonzero and the ratios D_i/T_i are positive. Exact prime factorization of their product, including multiplicities, yields exponent one for 2, exponent one for 13, and zero for every other prime. The product is therefore 26, so D(G,−26)=0.

The [standalone standard-library checker](../sims/minus-twenty-six-agent6.py) reconstructs the graphs, checks connectedness, enumerates every local subset with Python integers and vertex sets (not the discovery algorithm), recomputes reduced positive ratios and balances their prime factors. Counts follow directly from 1+sum(k*n) and sum(k*(popcount(E)+popcount(R))). Expected output:

    m=26 order=612195 edges=1263083 branches=71676 rows=470 max_branch_order=13 D(-m)=0

The uncompressed six-column discovery certificate was independently replayed locally by set-based subset enumeration; the four-column version stores only graph descriptors, and its checker recomputes the ratios. Neither numerical optimization nor a precomputed ratio list is trusted by this proof.

## Discovery

For each candidate connected branch H of order ≤13, bucket weighted subsets by their uncovered vertex set U. A subset zeta transform produces every T(H,R), while D is the empty-uncovered bucket. Keep positive reduced ratios supported on primes at most 1800. Four deterministic random graph batches (20,000 each plus the small atlas) yielded 13,604 distinct ratios, pruned to 12,904 columns on 240 prime rows. Fix one singleton, so the residual product must be 25. Linear programming found a feasible nonnegative real solution; a second LP demonstrated that all retained columns lie in the positive kernel support. Exact integer unit-pivot elimination furnished a full integral right inverse. Unit pivot-column exchanges using a Gram-based fill criterion reduced the squared matrix norm from 3,763,776,301 to 687,946 (maximum absolute entry 1393 to 13). Solve a real LP with positive pivot margins, round the free coordinates, and recover the pivot coordinates exactly. Accept only nonnegative integer vectors whose exact original exponent matrix times the vector equals the target. An initial valid witness of order 7,556,012 improved to the stated 612,195. No optimality or full-spectrum claim follows.

Source scope: Alikhani–Griswold arXiv:2608.00109v1 §4 item 1 concerns further negative integer roots, especially −6 and −8. This larger even value is a companion to that item. Novelty checking and independent review remain separate tasks.
