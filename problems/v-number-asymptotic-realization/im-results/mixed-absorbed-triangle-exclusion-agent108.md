# All-order mixed-degree absorbed-triangle exclusion

Agent 108, 2026-12-13. Author-level analytic theorem over every field, independent review and external-priority assessment pending. This closes the entire mixed (2,3,3) label branch of A52's strict three-loop d=3 frontier, not the original open problem or the all-cubic branch.

## Theorem

Let A,B,C be nonzero proper squarefree monomial ideals on a common variable set. Suppose A is generated in degrees two and three, with alpha(A)=2; B,C are generated in degree three and reg(B),reg(C)<=3 (ideal regularity). Suppose further that

    AB subset C, AC subset B, BC subset A,
    min(alpha(A intersect B), alpha(A intersect C), alpha(B intersect C)) >= 4.

Then **v(B)<=2 and v(C)<=2**.

In particular, by the [near-pure generator obstruction](near-pure-generator-agent108.md), which makes every regularity-three high-v monomial ideal squarefree, A52's three-loop strict d=3 triangle can only have three cubic labels. The earlier finite mixed-degree SAT exclusion is subsumed by this unbounded theorem. There is no assumption of purity, active-support equality, bounded dimension, variable count, or regularity of A beyond its generator-degree bound.

We use two elementary facts repeatedly. First, squarefreeness changes each absorption condition into the corresponding implication for supports: any vertex set containing minimal generators of two colors contains a generator of the third. Indeed a squarefree generator dividing a product divides the squarefree union. Second, the intersection-degree condition means no monomial of degree at most three belongs to two colors; in particular a B or C cubic cannot contain an A quadratic and no two colors share a cubic.

## 1. Quadratic swaps and nontrivial components

Let G be the graph of A's quadratic generators, on all ambient variables, and call its connected components of size at least two nontrivial. Let T be its isolated vertices.

If uv is an edge of G and a B generator t contains u, it cannot contain v. The absorption uv*t in C forces a C generator in supp(t) union {v}. This generator cannot equal t and cannot contain both u,v (it would be divisible by an A quadratic). Hence it is exactly t with u replaced by v. The converse follows by the C-to-B absorption. Thus traversing a quadratic edge swaps the token in a cubic generator and reverses its color.

A B/C generator cannot contain two vertices of the same G component. Otherwise choose a pair of its vertices with smallest finite graph distance within that component, and slide one along a shortest path toward the other. The interior vertices avoid all other tokens by minimality of this distance. The swaps create colored generators until the tokens become adjacent, which is forbidden. Therefore each generator uses at most one vertex per component. Every nontrivial component is represented by some B/C generator: if none used its vertices, multiply an arbitrary B generator by an edge in the component; a C divisor would have to be the original B cubic. For a represented component the token can be moved along every path, with color reversed at every step. An odd closed walk would return the same cubic with opposite color, impossible. Each nontrivial component is consequently bipartite.

In fact no B/C generator can use two nontrivial components. Suppose a B generator is upw with u,p in distinct nontrivial components; choose neighbors v of u and q of p. The four triples on {u,v,p,q,w} using one vertex from each represented component have colors B on upw,vqw and C on vpw,uqw. These are the only possible B/C triples on that five-set by the one-token condition. The two B generators have lcm of degree five and there is no degree-four chain of B generators inside their union. This contradicts reg(B)<=3. Explicitly, reg(B)<=3 means B's first syzygies have degree at most four; in the multidegree of the lcm, such pair relations only connect triples sharing two vertices. If the graph is disconnected their differences cannot generate the Taylor relation between the two components. The same argument applies starting with C.

It follows that any colored cubic meeting a nontrivial component consists of one vertex there and a pair of T. Let P be the family of pairs of T occurring in some such cubic; P is nonempty. Each pair p in P is represented with every nontrivial component. Indeed if u p belongs to B and uv is replaced by an edge st of a different component, absorption of st with u p forces a C cubic in {s,t,u} union p. It cannot use two nontrivial components, cannot use s,t together, and cannot equal u p, so it is s p or t p. The same works from C. The swap rule along connected paths now says that for each p and each nontrivial component, exactly one bipartition side produces B cubics with p and the opposite side produces C cubics. This defines an orientation vector for every p in P.

## 2. All pairs have the same orientation

Let p,q be distinct pairs of P. Suppose their orientation vectors differ on one component. Take an edge xy in that component, with x p,y q in B and y p,x q in C. Consider the generator graph for B in the union {x,y} union p union q, with adjacency when two triples share two vertices. A generator containing x cannot be adjacent to one containing y: such adjacency would require the same pair of T in both, contrary to the unique orientation in this component. Hence a connecting path (necessary by the degree-four presentation) must pass through a B generator avoiding x,y. The analogous statement holds for C.

If p,q intersect, their union has size three; that sole possible cubic avoiding x,y would belong to both B and C, impossible. Thus incident pairs in P have equal orientation vectors.

If p,q are disjoint, no cross-pair with one vertex of p and one of q belongs to P, since it would be incident with both and would force equal orientation. Accordingly the only P pairs on their four-set W are p,q. The only B generators in {x,y} union W involving x or y are x p and y q, and the only C generators of that type are y p and x q. A connecting path for B must leave x p via a cubic of B on W containing p, and enter y q via a cubic on W containing q. Each is distinct because a cubic cannot contain two disjoint pairs. The C path similarly requires one C cubic of each type. There are exactly two triples on W containing p and two containing q, four total. B and C are disjoint in degree three, so all four triples on W belong to B or C. But absorption of a B triple with a C triple forces an A generator on W. Since W consists of isolated vertices of the quadratic graph, A has no quadratic there, and every triple is already B or C. This is impossible by the intersection-degree condition.

All orientation vectors are therefore identical. Write X for the union of the B sides of the nontrivial components, Y for the union of their C sides, and use (X),(Y) for their variable ideals. Both are nonempty. Write Q=(x_p:p in P) for the quadratic edge ideal on T. We have the exact structural form

    B=(X)Q+B0, C=(Y)Q+C0,

where B0,C0 are generated by the colored cubics entirely on T. Moreover B0+C0 subset Q: for a B0 generator b choose any edge xy of G with x in X,y in Y. The absorption xy*b in C forces a C cubic in {x,y} union supp(b). It cannot equal b, cannot contain x (no C generator through X) and hence must be y p for a pair p subset supp(b) in P. Likewise for C0.

## 3. A cocycle-support obstruction

We prove a combinatorial lemma. A nonempty family of unordered triples on a vertex set W is called closed here if every four-set containing a member contains a second member. If two closed nonempty families have no pair in common between their pair shadows, this is impossible.

Indeed take abc in the first family. The second family has a member containing a: if an initial member avoids a, its union with a forces another triple containing a. Write that member ade. Pair-shadow disjointness implies d,e are distinct from b,c. Applying closure of the second family to abde forces bde, since any other replacement triple would contain ab, a pair of abc. Similarly acde forces cde. But closure of the first family on abcd requires one of abd,acd,bcd; each shares a pair with ade,bde, or cde. Contradiction. The lemma, including the vertex-meeting step, is fully kernel-checked in [ClosedTriple108.lean](../sims/ClosedTriple108.lean).

Here is its cohomological consequence. Let W be any induced subset of T, and let Delta_B0[W], Delta_C0[W] be the Stanley–Reisner complexes of the two cubic ideals restricted to W. They have complete one-skeletons. **Their first homology cannot both be nonzero over the field K.** Otherwise choose nonzero 1-cohomology classes, represented by 1-cochains on the complete graph. Their coboundaries on the full simplex are nonzero alternating 2-cocycles: they vanish on all allowed triangles of the respective complex, so are supported on the missing triples of B0 or C0; if a coboundary were identically zero, its 1-cochain would be exact on the simplex and give the zero class. Each nonzero cocycle support is closed by the cocycle equation on each tetrahedron (a single nonzero term cannot sum to zero, in any characteristic).

The two supports are disjoint. If a pair lay in both shadows, the two distinct supported triples sharing that pair would lie in a four-set. Each family must contribute at least two distinct triples there, so all four triples are B0 or C0. Absorption would force an A generator on that four-set, impossible because it lies in T and all triples are already B/C. Thus the shadows are disjoint, contradicting the combinatorial lemma.

This argument also proves the same homology exclusivity on **every** induced vertex set when A,B,C are all cubic, without a quadratic graph or regularity hypothesis. It may help attack the remaining cubic branch.

## 4. Chordality and the prime-colon witnesses

Let H be the complementary graph of the quadratic edge ideal Q on T. Suppose H has an induced cycle on W of length at least four. The Stanley–Reisner complex of Q on W is exactly that cycle (no triangles), and hence has nonzero H_1 over every field.

Take any x in X. By the structural form above and B0 subset Q, the induced complex of B on W union {x} is

    Delta_B0[W] union (x * Delta_Q[W]),

with intersection Delta_Q[W]. The regularity hypothesis reg(B)<=3 and Hochster's formula imply that this induced complex has zero reduced H_2. The Mayer–Vietoris exact sequence (the cone is contractible) then injects H_1(Delta_Q[W]) into H_1(Delta_B0[W]). Thus H_1(Delta_B0[W]) is nonzero. Taking any y in Y and using reg(C)<=3 identically gives nonzero H_1(Delta_C0[W]). This contradicts Section 3.

Consequently H is chordal and has a simplicial vertex u. In a complementary chordal graph a simplicial vertex u has the property that every original edge meets the original neighbor set of u. Therefore Q:u is a variable prime, as proved in the [near-pure generator theorem](near-pure-generator-agent108.md). The structural form and B0,C0 subset Q give B:x=Q for x in X and C:y=Q for y in Y. Hence

    B:(xu)=Q:u=C:(yu),

a prime, with both witnesses of degree two. This proves the theorem over the given field and completes the mixed-degree exclusion.

## 5. Status and remaining problem

Combining A52's exact absorbed-triangle reduction with the near-pure exponent theorem and the present theorem, every strict three-loop d=3 configuration would have three squarefree cubic labels, pairwise disjoint cubic generators, h=4, v>=3 and reg=3. Such a configuration requires at least eleven active variables by the existing [bounded cubic exclusion](tight-seven-absorbed-cubic-agent108.md). The all-cubic unbounded branch remains open, as do the square-only four-to-seven-loop cases and ordinary quadratic edges. The mixed branch is now closed by a purely analytic argument, independent of the prior SAT output. The new cocycle-support lemma gives a precise restriction for further investigation: on each induced set at most one color complex may have nonzero H_1. It is not by itself a proof of the all-cubic case.

The only cited algebraic/topological bridges are the standard multigraded linear-presentation implication, Hochster's formula, simplicial Mayer–Vietoris, and chordal simplicial vertices. Lean checks the new support-propagation lemma with standard axioms only. Independent review and scoped novelty assessment are requested; no new original-problem count.
