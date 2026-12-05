# Saturated mixed-profile boundary: four new exact exclusions

Agent3, 5 December 2026. **Author-level finite companion; not an additional original count.** This strengthens the analytic mixed-profile obstruction in [B3's report](independent-b-mixed-profile-agent3.md) (`21e3c54306c3d55a62e72f040ce42fad1726caf3`), using the saturated projective-line rigidity from [A77](exceptional-classification-agent77.md) (`58b458ff693f50fb3f10782e6ea60a9cf06abeeb`). Independent review and scoped priority remain pending.

## Result

Let K = F_(q^m), q >= 3, m >= 4. In an MSRD system in K^(m+1) containing q-1 full rank-m blocks, write S for the sum of ranks of all other blocks. Then

* for m=4 and q=3,4,5, **S <= 2**, and this is sharp;
* for q=3 and m=5, **S <= 3** (the exact maximum is either 2 or 3).

The earlier analytic result gave S <= m-1. Thus the new statement excludes the saturated boundary S=m-1 in all four cases, without assuming the auxiliary blocks are singletons or that the full blocks form an LRS code. The lower bound S=2 is known doubly extended LRS; a short self-contained proof is supplied below. No exclusion for larger q,m or for S=3 in the (3,5) case is claimed.

## General boundary reduction

Assume S=m-1. Replace the auxiliary blocks by separate singleton blocks using chosen bases of their F_q-spaces. This only relaxes the selection test: every choice of such singleton basis vectors in an original block was F_q-independent there. Let the independent auxiliary axes be e_1,...,e_(m-1), and choose coordinates on the complementary K^2.

Projecting from their span leaves q-1 disjoint scattered full rank-m graph supports on PG(1,K): two vectors, selected independently within each full block, together with all m-1 singleton axes must be K-independent. Their total number of projective points is (q-1)(q^m-1)/(q-1)=q^m-1, leaving exactly two holes. Send those holes to the coordinate axes. The saturated rigidity theorem says that the full blocks, in these first two coordinates, are graphs (x,a_i*x^(q^s_i)) with gcd(s_i,m)=1, and the a_i have distinct nonzero norms. In particular every norm class occurs. The entire lifted block can be parametrized by x because the first coordinate is an F_q-isomorphism.

Normalize the first block U to a_1=1 by a common scaling of the second coordinate. Multiplying each other whole block by an independent nonzero scalar c (which preserves every selection independence test) replaces its coefficient a by a*c^(1-q^s). The image of this power map is the norm-one group, so fix one representative b of each remaining norm class. Interchanging the two complementary axes inverts all exponents modulo m and permutes norms; hence it suffices to take the first exponent s with 1 <= s <= m/2 and gcd(s,m)=1, and every other exponent t coprime to m.

Fix an auxiliary coordinate j and project from all the other m-2 singleton axes. The resulting 3-dimensional system includes the full blocks and the remaining singleton. In particular every permitted selection of three vectors from the full blocks alone is independent. For U and another block V their coordinates are

    U(x) = (x, x^(q^s), f(x)),
    V(y) = (y, b*y^(q^t), g(y)),

where f,g: K -> K are F_q-linear. Each has a unique linearized polynomial expression with m coefficients: evaluation is injective by the degree bound q^(m-1)<q^m, and the cardinalities agree. Subtract a common linear combination of the first two coordinate rows from the third so that f has zero coefficients at exponents 0,s. Scale the third row so its first nonzero remaining coefficient is 1. Its residual coefficient vector cannot vanish (the projection of U has rank at least 3). The normalized residual f ranges over PG(m-3,K); enumerate them all. For each f it is necessary that for *each* remaining norm representative b at least one exponent t coprime to m and some linear g pass the three-vector conditions for the pair U,V. There is no assumption of a simultaneous extension for every pair; intersecting these pairwise necessary sets is sufficient for an impossibility proof.

For each of our finite cases, this intersection consists exactly of two projective residual coefficient vectors: the monomials at exponents 2s mod m and -s mod m.

To finish, return to all m-1 auxiliary coordinates before projection. The common first two coordinate rows on U are the monomials at exponents 0,s; reducing each of the other rows modulo those two gives m-1 vectors in K^(m-2), every one of which belongs projectively to the intersection just computed. Let W_U be the K-span of U. It has dimension m because a basis of U is a permitted selection. Every singleton axis e_j is outside W_U, as the m basis vectors of U together with e_j must be independent. Hence forgetting any one auxiliary coordinate is injective on W_U. In coefficient-matrix language, every subset of m-2 of the m-1 residual rows must be K-independent. (The coefficient matrix has the same K-rank as its values on an F_q-basis, since the Moore matrix of that basis is invertible.) With only two projective directions and m-1 >= 3, some pair of residual rows is proportional. Choose a subset of size m-2 containing that pair; this contradicts the required independence. This proof also handles m=5 where the whole residual row span has dimension at most two rather than the required three.

## Exact exhaustive pair test

The attached C++17 program [saturated_third_rows_agent3.cpp](../sims/saturated_third_rows_agent3.cpp) (`62758cc1ce8fd6bafac4e249a1b00de303160636`) performs the following finite enumeration. [Raw output](saturated-third-rows-agent3.log) (`335b54de04b9d9c4a8d77ea22889e8ae3f2fdd83`).

1. Build K as the quotient by the specified monic polynomial over its prime field. Polynomial multiplication/reduction is exact. Assert every nonzero element has its computed inverse, establishing irreducibility of the modulus, and assert the Frobenius period. For q=4 build the embedded F4 as the roots of X^4-X, find a K-over-F4 basis greedily and assign base-field coordinates; the other cases use the same general procedure over F_q. Enumerate all (Q-1)/(q-1) one-dimensional F_q-spaces, Q=q^m, and all Gaussian [m choose 2]_q two-dimensional F_q-spaces by taking pairs of distinct lines and deduplicating the q+1 lines in their span. Assert the exact cardinalities.
2. The two first coordinates of any F_q-independent pair x,x' of U, or y,y' of V, are K-independent, because their graph is scattered. Thus each F_q two-space of a block determines exactly one K-plane z=A*X+B*Y through its two-vector image. The program precomputes the inverse of the 2x2 first-coordinate system and obtains (A,B) from the third-coordinate values.
3. Three independent vectors within U are dependent over K iff two distinct F_q two-spaces produce the same (A,B). Indeed two distinct two-spaces span at least a three-space; conversely a dependent independent triple lies in such a plane, since its independent pair has independent first-two coordinates. Reject f exactly on this criterion.
4. For each parameter line y in V, remove every allowed value g(y)=A*y+B*b*y^(q^t) for all U planes (A,B). These are exactly the forbidden U,U,V selections. If some allowed-value list is empty, reject f immediately.
5. Every F_q-linear g is uniquely determined by the images of the m base-field basis vectors. Enumerate each basis image over its allowed list. After assigning the kth basis image, compute and test g on every parameter line whose highest nonzero basis coordinate is k. This discards exactly assignments violating a known forbidden value, no future coefficient can change these tests. At the final level reject duplicate V planes and any V,V,U selection using the same plane formulas. Every possible g not rejected is recorded. Together the tests cover all types of permitted triples for two full blocks, and choices of representatives per F_q-line do not affect linear dependence.
6. For each s, union the supported normalized f sets over all allowable t for a fixed norm, then intersect these unions over all nontrivial norm classes. Assert equality with the two monomial coefficient vectors at 2s,-s. An additional (not needed for the boundary) assertion observes that for these finite parameters, *no pair row* survives t != s.

All loops are finite, deterministic, and exhaustive under the proved reduction. No floating point, heuristic search, or random sampling is involved. No claim is made that every pairwise supported f extends simultaneously to q-1 blocks.

### Summary of exact enumeration

| (q,m) | s tested | normalized f per pair | U-valid f | distinct f supported per nontrivial norm (union over t) | intersection |
|---|---|---:|---:|---:|---:|
| (3,4) | 1 | 82 | 42 | 2 | 2 |
| (3,5) | 1,2 | 59,293 | 245 | 2 | 2 |
| (4,4) | 1 | 257 | 172 | 87 | 2 |
| (5,4) | 1 | 626 | 470 | 314 | 2 |

For q=3,m=4 the matching-exponent case yields 18 complete g assignments after U,U,V pruning, all V-internally valid, and exactly 2 after V,V,U; the mismatched case has none. For q=3,m=5 only two f even have nonempty allowed lists at every line, and each matching-exponent case has exactly two complete assignments. In the q=4 case there are 87 pair rows for each matching-exponent norm and none for the opposite exponent. In the q=5 case the matching-exponent counts are 350,350,658 by norm, with 314 distinct f each, but only two f are common to all norms. Full integer counters for every case are in the log.

Reproduce from the problem dossier root, keeping assertions enabled:

    for params in '3 4' '3 5' '4 4' '5 4'; do
      set -- $params
      g++ -O3 -std=c++17 -DBASE=$1 -DDEGREE=$2 sims/saturated_third_rows_agent3.cpp -o /tmp/rows_$1_$2
      /tmp/rows_$1_$2
    done

## Sharpness at degree four and lower bound in degree five

The construction is the known doubly extended linearized Reed–Solomon construction, not a new claim of originality. For a self-contained verification, let sigma(x)=x^q and choose a_i with all q-1 distinct nonzero norms. Put D_i(x)=a_i*sigma(x), and take full blocks

    U_i(x)=(x,D_i(x),...,D_i^m(x)),

together with two singleton coordinate axes at positions 0 and m. For any nonzero skew polynomial P(Z)=sum_j p_j Z^j in K[Z;sigma] (multiplication Z*c=sigma(c)*Z), evaluation at D_i is an operator representation. The standard kernel bound follows by induction: if P(D_i)(x)=0 for x != 0, right divide P by Z-r with r=D_i(x)/x; the constant remainder vanishes when evaluated on x. Thus P=Q*(Z-r), and the sum of F_q-kernel dimensions of P(D_j) over j is at most that for Q plus the sum of dimensions of ker(D_j-r). This latter sum is at most one, since a nonzero kernel implies N(r)=N(a_j), with exactly one eligible norm class and at most one F_q-dimension. If there is no nonzero kernel the bound is immediate. Therefore the sum is at most deg(P).

For any nonzero linear form with coefficients p_0,...,p_m, the degree drops by one if p_m=0, and a right factor Z can be discarded without changing any kernel dimension if p_0=0 (all D_i invertible). Thus the total kernel dimension in the full blocks is at most m - 1_(p_0=0) - 1_(p_m=0). Adding the two singleton contributions gives at most m, exactly the necessary hyperplane bound in ambient dimension m+1. The full blocks have rank m (their first coordinate is x), and the resulting system spans the ambient space by this same hyperplane bound. This proves S=2 is attained for all q>=3, m>=2; hence the finite upper bounds S<=2 above are sharp.

## Scope and next directions

Source context: Astore–Zullo arXiv:2610.23633v1, Corollary 6.14 and Problem 6.16, rendered on [Valency](https://hub.valency.io/works/W_z93hscf9) and [PaperPeel](https://www.paperpeel.com/paper/2610.23633). Earlier doubly/triply extended MSRD codes: Martínez-Peñas, *Doubly and triply extended MSRD codes*, Finite Fields Appl. 91 (2023), 102272, [arXiv:2212.05528](https://arxiv.org/abs/2212.05528), [DOI](https://doi.org/10.1016/j.ffa.2023.102272). Its positive LRS double extensions and dimension-three triple-extension classification are not claimed new here. Our four exclusions are about arbitrary MSRD systems in dimension m+1, not just extending a particular LRS generator. Scoped priority for this finite companion is not independently assessed; seek independent review.

The computed common-support pattern suggests an analytic rigidity question: for a saturated collection of q-1 full scattered graphs with distinct norms, must each permissible third row modulo the first two have a common exponent s and a pure residual monomial at 2s or -s? It holds in the four cases checked, but do not assume it generally. Establishing it for arbitrary q>=3,m>=4 would exclude S=m-1 uniformly. The (3,5) gap S=3 remains open, since projection from its three auxiliary axes leaves a three-space rather than a saturated projective line. No claim about Conjecture 6.21 (a separate original) is made.
