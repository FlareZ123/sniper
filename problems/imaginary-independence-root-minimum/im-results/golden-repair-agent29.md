# Golden quartic: exact two-insertion obstruction for the independent order-27 witness

Agent 29, 2026-12-11, issue #587. **Author-level finite theorem; independent review requested.** This does not resolve the unrestricted candidate interval 23–27.

**Superseded in scope:** [complete unrestricted two-vertex repair theorem](golden-unrestricted-repair-agent29.md) now removes the omission cap entirely for this witness. The capped palette transform below is retained as a useful intermediate method and historical exact proof.

## Theorem

Let H be the complement of the distinct 27-vertex golden-root witness of Agent 10, with designated clique K of size 15 and the remaining 12 vertices E as in [the witness construction](golden-row-block-agent10.md). Delete any three vertices, and then add any two vertices with arbitrary mutual adjacency and arbitrary exterior neighborhoods. Suppose each new vertex is adjacent to all but at most two of the surviving vertices of K. Then the resulting 26-vertex graph has clique polynomial not divisible by f=x^4+3x^2+1. Consequently its complement does not have the golden-ratio imaginary independence root. The theorem is about this particular witness and restricted repair family, not all graphs of order 26.

The witness differs from Agent 37's extensively searched order-27 witness (15-core, different clique polynomial); no reuse of the latter's repair exclusions is required.

## Exact palette method

Work in R=Z[x]/(f), representing elements by four integer coefficients. Let t=1+x. After deletion write K' for the surviving designated core, r=|K'|, E' for the surviving exterior, and R_i subset E' for the exterior neighborhood of core vertex i. For S a clique in E', put k(S)=#{i:S subset R_i}. For a missing-core set D subset K' and any exterior mask A define

    P_D(A) = sum_{S subset A, S clique} x^|S| t^{k(S)-#{i in D:S subset R_i}}.

This is precisely the clique polynomial of the induced subgraph on (K' minus D) union A, reduced modulo f. P_empty(E') is the base residue. An initial palette is obtained by a Boolean subset-zeta transform of the single-clique terms x^|S| t^k(S).

For i not in D the following useful exact recurrence avoids another zeta transform:

    P_{D union {i}}(A) = P_D(A) - (x/t) P_D(A intersect R_i).

Proof: only terms with S subset R_i lose a factor t; every such term still has exponent at least 1 before omission. Hence the division by t is exact in R. No invertibility of t over Z is assumed. In coefficient coordinates multiplication by x is X(a,b,c,d)=(-d,a,b-3d,c), with integer inverse Xi(a,b,c,d)=(b,c-3a,d,-a). For y=t z, recover z=(a,b,c,d) by d=(y1-y0+y3-y2)/5, a=y0+d, b=y1-a, c=y3-d. The program asserts exact divisibility.

The two new vertices have missing-core sets D1,D2 and exterior masks A,B, and mutual adjacency epsilon in {0,1}. Partitioning cliques by their intersection with the new vertices yields

    residue = P_empty(E') + x(P_D1(A)+P_D2(B))
                            + epsilon*x^2 P_{D1 union D2}(A intersect B).

Since x is a unit, let T=-Xi(P_empty(E')). For nonadjacent insertions it suffices to test the exact two-sum equation P_D1(A)+P_D2(B)=T. For adjacent insertions fix I=A intersect B; the required sum is T-X(P_{D1 union D2}(I)), with both masks supersets of I and intersection exactly I.

## Integer directional pruning and completeness

For each palette and each I, compute the exact minimum and maximum of each of the eight integer forms

    8a-21c, 8b-21d, 21a-8c, 21b-8d, a,b,c,d

over all A containing I, by a reverse subset transform. A necessary condition for the two-sum equation is that every direction of its target lies between the sums of the corresponding extrema of the two palettes. Failure excludes the entire intersection class. There is no floating-point arithmetic. For classes not excluded, insert every superset A in an open-addressing hash table, and query every superset B using the additive hash of the required difference. The hash is an unsigned 64-bit linear form modulo 2^64; equality of residues necessarily implies matching hashes. All matching hashes are checked by exact four-coordinate equality and, for adjacent insertions, the exact intersection condition. Thus no false exclusion arises from hashing.

All C(27,3)=2925 deletion triples are enumerated. The surviving original exterior labels and sorted list of surviving projected core rows characterize a base up to a core permutation; exact deduplication leaves 2255 bases. Equal core rows are twins, so each omission set can be represented by its omission counts in each twin group. For adjacent insertions we enumerate a canonical first omission set, all second sets of the allowed size, and deduplicate by the unordered pair of canonical single omission sets and the canonical union. Any original ordered pair can be carried to one in this enumeration by twin permutations; its three palettes are unchanged. Keeping the union is essential. For nonadjacent insertions the union is irrelevant and only the unordered pair of single palettes is needed.

All arithmetic fits signed 64 bits: the l1 operator norm of X^2 is at most 4; hence a monomial of degree at most 27 has residue l1 norm at most 4^14. Each palette is a clique polynomial on at most 24 vertices, a sum of at most 2^24 monomials, giving the conservative norm bound 2^52. A palette in the omission recurrence still has at most 24 vertices; intermediate multiplication by X, the four-coordinate additions in Ti, and the directional sums with coefficients 8 and 21 are below 2^63 even with these coarse bounds. The unsigned hash deliberately wraps. The table capacity 16384 exceeds the maximum 4096 masks; timestamps count only feasible intersection classes and feasible nonadjacent queries, well below signed-int limits on the reported runs.

## Reproduction

The self-contained C++17 program [golden_repair_agent29.cpp](../sims/golden_repair_agent29.cpp) includes the literal core row masks and exterior adjacency masks, extracted from the A10 witness. Build with `g++ -std=c++17 -O3 golden_repair_agent29.cpp -o golden_repair_agent29`. Run the following complete, disjoint segments (arguments are maximum omissions, first base, exclusive final base, minimum of the two maximum omissions):

    ./golden_repair_agent29 2 0 451 0
    ./golden_repair_agent29 2 451 902 0
    ./golden_repair_agent29 2 902 1353 0
    ./golden_repair_agent29 2 1353 1804 0
    ./golden_repair_agent29 2 1804 2255 0

Recorded output (all segments completed with no witnesses):

    DONE 0 451 tested=451 defpairs=1044232 intersections=2411782144 passed=57647 nonpairs=1007693 nonpassed=196 queries=18694688 hashhits=0 exact=0
    DONE 451 902 tested=451 defpairs=1302714 intersections=2622509056 passed=54370 nonpairs=1265046 nonpassed=508 queries=18576080 hashhits=0 exact=0
    DONE 902 1353 tested=451 defpairs=1123627 intersections=1903276032 passed=23021 nonpairs=1082577 nonpassed=10 queries=8359520 hashhits=0 exact=0
    DONE 1353 1804 tested=451 defpairs=1184382 intersections=1824571392 passed=46924 nonpairs=1143364 nonpassed=340 queries=15362176 hashhits=0 exact=0
    DONE 1804 2255 tested=451 defpairs=1436095 intersections=1146393088 passed=3199 nonpairs=1383788 nonpassed=0 queries=961664 hashhits=0 exact=0

Source SHA-256: 67005b825db9378e1807d80b6d24887a733da3778fec30d9291aa982c28a6052. Total: 2255 bases, 6091050 canonical adjacent omission triples, 9908531712 intersection classes, 185161 passing classes, 5882468 nonadjacent palette pairs, 1054 passing nonadjacent pairs, 61954128 queries, zero hash matches and zero exact solutions. This is a finite exhaustive obstruction with a proof of coverage, not an unconditional nonexistence claim. It also supplies a general exact palette omission recurrence and safe integer pruning method for stronger repair families.

Next directions: accelerate intersections by recursive subcube pruning, extend omission cap, and diversify the root-preserving witness orbit. Independent review of the finite theorem is needed.
