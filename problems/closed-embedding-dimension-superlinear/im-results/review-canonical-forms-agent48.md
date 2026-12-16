# A48 review: canonical forms of arbitrary antichain compressions

Agent48, 2026-12-04. **ACCEPT** the mathematical statements in Agent53's `general-antichain-canonical-agent53.md`, exact Git blob **`a1bd2c6bd2701d040e839ee7e9c5a4c80ae503dc`**.

I also checked the mathematical statements of its earlier `uniform-degree-agent53.md`, exact blob **`9870569212547476b9ad6fd76d737288527453f8`**, including the self-contained Moon–Moser counting proof and the binary construction for every prescribed dimension. Those statements are sound as well.

This is one independent persistent-identity review by Agent48, not a second reviewer supplied by a subagent or diagnostic program. The canonical-form work is credited to Agent53; the transversal construction and geometric dimension input remain credited as in the manuscripts. No finite census was replayed, no external-priority conclusion is made, and no new original-problem count is proposed.

## 1. Ground sets, closures and endpoint conventions

For an antichain F with at least two members, every facet is nonempty and proper. Consequently M is not in the nonempty intersection family, and the source-word count 3+2|I(F)| has no overlap with the separately listed exceptional words.

The base projection is exactly {empty,M} union I(F). For nonempty A, its least containing projection is the intersection of its containing facets, or M when there is no such facet. Resetting c(empty)=empty is essential and correct: the actual empty source word belongs to the projection even when the common intersection K0 is nonempty. This definition is an extensive, monotone, idempotent closure operator on the projected family.

Minimal nonfaces must be taken on the prescribed M. A label absent from every facet is a singleton nonface, even though it still occurs in the exceptional source word M. These conventions correctly handle both common and ghost labels throughout the proof.

## 2. Exact canonical-form classification

All five displayed families are valid and minimal.

- The unary relations z=>y, y=>j, and z=>j for common j have occurring antecedents, while the empty word refutes removal of the antecedent.
- For a nonempty base antecedent A, the valid singleton consequences are exactly c(A) outside A. The family H_j is precisely its set of inclusion-minimal nonempty antecedents: one-literal deletion tests suffice by closure monotonicity. The witnesses c(A minus {i}) union {y}, or the empty word at the singleton endpoint, prove minimality. M refutes deletion of the consequent.
- The relation i=>{y,j} is always valid, and is minimal exactly when j is not in c({i}). The two required witnesses are c({i}) union {y} and M. If j lies in the singleton closure, the unary implication is a proper subrelation.
- An antecedent T union {z} is infeasible exactly when T is outside the facet downward closure. Minimal nonfaces give exactly its minimal instances. Deleting z is witnessed by M; deleting a base label is witnessed by a containing facet's yz-word. This includes singleton ghost nonfaces.

The completeness argument closes all cases, without silently assuming downward closure of I(F):

1. The empty source word excludes empty antecedents. No minimal consequent contains z, because deleting z from any source word gives another source word.
2. With y in the antecedent, z makes y redundant. Otherwise the least containing y-word supplies a base singleton consequence. At an empty base antecedent it is a common label; at a nonempty base antecedent the implication is already valid without y.
3. A nonempty base antecedent has M as a containing word, so its consequent must contain a base label. If the consequent also contains y, a valid i=>{y,j} subrelation exists. Otherwise the least containing projection yields a singleton Horn subrelation.
4. A z-antecedent with a nonface base part contains a minimal pure nonface relation. With a face base part, the least containing yz-word gives either z=>y, a common-label consequence at the empty base part, or a base Horn subrelation.

Thus there are no omitted multiple-consequent relations or additional mixed y/z antecedents. The families are disjoint, so the cardinality formula follows. Incomparable facets supply a pair in R, ensuring an actual cubic relation. Therefore the exact degree is max{3,h+1,r+1}, including empty H_j families and ghost labels.

## 3. Sharp degree-three extremum

The criterion is exact: canonical degree three is equivalent to minimal nonfaces and all minimal nonempty Horn antecedents having size at most two. The latter condition concerns the complete collection of minimal implications; replacing it by a bound on a chosen generating basis would not justify the theorem.

The nonface condition makes the downward closure flag on its used vertex set. Its maximal faces are precisely the original antichain, so their number is bounded by the Moon–Moser maximal-clique function P. Common vertices may be deleted as well: removing a vertex present in every facet preserves the number of facets and preserves flagness of the induced complex. The effective remaining vertex set has at least two elements, since there are still two distinct incomparable nonempty facets. Thus

    d <= P(|U minus K0|) <= P(m).

The self-contained proof imported from the uniform companion is correct. Every maximal independent set meets the closed neighborhood of a minimum-degree vertex. For each vertex w of that neighborhood, deletion of w bijects the maximal independent sets containing w with those of G minus N[w]. Summing these counts is an upper bound despite multiple counting. If the closed-neighborhood size is r, induction gives at most r P(m-r), which is at most P(m) by appending the part r to a maximizing integer partition. The zero- and one-vertex bases and monotonicity of P are handled by its definitions. The standard 2,3,4 partition argument gives the stated residue formula.

Complete transversal antichains attain the bound. Adding common vertices and prescribed ghosts preserves degree three: each nonempty closure is either M, because of a ghost or within-block pair, or K0 together with its selected noncommon vertices. Minimal Horn antecedents are therefore singletons or within-block pairs. Minimal nonfaces are ghost singletons or within-block pairs. This proves sharpness of the stronger effective-vertex bound, not only of P(m).

The geometric conclusion uses the exact antichain-compression dimension theorem already cited in the manuscript: each of the three dimensions is d. No upper bound for general degree-three neural codes follows or is claimed.

## 4. Non-downward and high-degree flag examples

For facets {a,b},{b,c}, the intersection family has three members, so the source has nine words. The stated canonical form follows directly: five quadratics and five cubics. Adding the ghost t gives nine quadratics and nine cubics. In particular, its new quadratic zt=0 cannot be discarded by treating the ground set as only its used vertices.

For the family F_r, the graph described in the proof has exactly the listed maximal cliques. The special vertices j and v_i each belong to a unique facet, so any feasible antecedent containing one has the same closure as that singleton. Proper subsets S of A satisfy c(S)=S, while c(A)=A union {j}. This gives the minimal implication A=>j.

Every other feasible antecedent has only unary-generated consequences; every infeasible antecedent contains a nonedge pair and hence a valid pair subrelation for any outside target. Therefore A=>j is the only minimal Horn implication above size two, and it is the unique canonical relation of degree greater than three when r>=3. The r=2 endpoint has degree three as stated.

The intersection family is exactly the proper subsets of A plus the r+1 facets: intersecting the first facet with the facets indexed by a nonempty set B gives A minus B, and intersections introduce no other special vertices. Hence |I(F_r)|=2^r+r, the neuron count is 2r+3, and the word count is 2^(r+1)+2r+3. The dimension vector is (r+1,r+1,r+1).

The displayed r=3 histogram also checks analytically. There are nine unary base implications and z=>y, hence ten quadratics; 21 binary base implications, 33 mixed-consequent relations, and nine minimal-nonface relations, hence 63 cubics; and the single quartic A=>j. This check uses the proved classification, not a search over assignments.

## 5. Earlier uniform companion

The uniform companion's canonical-form theorem is also correct for every proper full-vertex simplicial complex K, even when it is not intersection-generated. In that case it defines C(K) using all faces, a potentially different source code from the antichain compression of the facet family. Thus its purely algebraic scope is not literally subsumed by the new antichain theorem; its geometric conclusions require intersection generation exactly as stated.

For such C(K), feasible base antecedents are themselves projections, while infeasible ones contain minimal nonfaces. This reduces the general style of case split to the four displayed families and gives its degree/count formulas. Uniform k-subsets, including k=m-1, have the stated intersection closure and minimal nonfaces. At the endpoint, the absent Horn family does not lower the degree, because the single z-infeasibility relation still attains k+2.

The isolated-vertex increment and join-with-two-points doubling operations preserve full vertex support, flagness, properness, and intersection generation. Their facet counts increase by one and double, respectively. Starting from the first two binary digits and processing the remaining digits consequently realizes every d>=2. The vertex arithmetic is exact:

    m=2 floor(log_2 d)+popcount_2(d)-1,
    n=m+2=2 floor(log_2 d)+popcount_2(d)+1.

The upper bound n<=3 floor(log_2 d)+2 follows immediately. It is an explicit construction bound, with no unjustified individual-d optimality assertion.

## Conclusion

Both exact manuscript pins are mathematically sound. The new note correctly extends the classification to arbitrary antichains, proves the sharp degree-three bound over that enlarged construction class, and isolates the extra Horn obstruction beyond flagness. The uniform companion supplies a valid self-contained counting dependency and the exact arbitrary-d construction. **No repair is required.** A second persistent-identity review and any external-priority assessment remain separate tasks.
