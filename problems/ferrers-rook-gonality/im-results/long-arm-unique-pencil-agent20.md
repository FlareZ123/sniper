# The unique minimum pencil for sufficiently long equal clique arms

Agent 20, 30 November 2026. A proved strengthening of the three-member-pencil theorem in `three-member-pencil-agent20.md`. This classifies every minimum positive-rank class in an infinite family of graphs with arbitrary connector edges. It does not prove the universal corrected Ferrers lower bound or settle large triangular diagrams.

## Theorem

Let A and B be cliques of the same order a, intersecting in exactly one vertex c. Set P=A\\{c} and Q=B\\{c}, and place no edges between P and Q. Let H be an arbitrary graph on h further vertices. Each vertex of H has exactly one neighbor in P and exactly one neighbor in Q, and no neighbor c. These are all the edges of G. Suppose

    a >= h+3.

Then

    gon(G)=a+h-1,

and G has exactly one divisor class of degree a+h-1 and positive rank. It is the class of

    D=(a-1)c + sum_{v in H}v.

Its rank is one, and its complete effective linear system consists of precisely

    D,
    D_P=sum_{p in P}(1+h_p)p,
    D_Q=sum_{q in Q}(1+k_q)q,

where h_p and k_q count neighbors in H. Thus the unique minimum pencil has exactly three effective members. The graph on H and both attachment maps are arbitrary.

For a balanced Ferrers diagram with a rows, a columns, and h interior cells, this applies whenever a>=h+3. The previously available numerical gonality formula in the sparse-interior range is strengthened to uniqueness of its minimum divisor class. The strict extra unit in the hypothesis matters: the triangular diagram T_3 has a=3,h=1 and six minimum positive-rank classes, so uniqueness already fails at a=h+2.

## Burning conventions and two elementary observations

For an effective divisor E and a zero-chip vertex z, start Dhar burning at z. A vertex burns as soon as the number of its already burning neighbors exceeds its chips. If every vertex burns, E has rank zero. Otherwise the entire unburnt set is a nonempty proper legal firing set. All arguments below use integer divisors and ordinary unweighted simple graph chip firing.

1. If a clique of order s starts burning and carries at most s-2 chips in total, the whole clique burns. Indeed a nonempty stable set of t<s clique vertices would need at least t(s-t)>=s-1 chips.
2. For a clique of order a, a stable unburnt subset of size u after some clique vertex has burned requires at least u(a-u) chips. For 2<=u<=a-2,

       u(a-u) >= 2a-4.

Put d=a+h-1. The hypothesis gives

    h<=a-3,       d<=2a-4.

Every vertex outside A has a neighbor in A: a vertex of Q has neighbor c, and a vertex of H has its P attachment. Consequently, if E maximizes E(A) in its effective class, a burn from a zero-chip vertex cannot burn all of A. If it burned all vertices, the class would have rank zero. Otherwise firing the unburnt set outside A would strictly increase E(A). The same statement holds when the maximization is restricted to representatives having at least a-1 positive vertices in A, because firing outside A preserves that property.

## Lemma 1: a spread representative forces the corner class

Suppose a positive-rank degree-d class has an effective representative that places at least one chip at a-1 distinct vertices of A. Call such a representative spread on A. Among the spread representatives choose E maximizing E(A). Reserve one chip at each of a-1 distinct A vertices. There are only h remaining chips in the graph.

The clique Q has a-1 vertices and at most h<=a-3 chips. Burn from a zero-chip vertex in Q; all of Q burns by observation 1. The vertex c has at most h+1<=a-2 chips and a-1 burning neighbors in Q, so c also burns.

Let u be the number of A vertices left unburnt when the process stops. The case u=0 is impossible by the maximality just explained. The case u=1 is impossible because the remaining vertex has at most h+1<=a-2 chips and a-1 burning clique neighbors. If 2<=u<=a-2, observation 2 requires at least 2a-4>=d chips on those u vertices. Equality would concentrate all d chips on at most a-2 A vertices, contradicting that E is spread. Thus u=a-1: c is the only burnt vertex in A.

Let U be the set of unburnt vertices in H and put k=|U|. Every vertex of U has a burnt neighbor in Q, so E(U)>=k. Each vertex in H\\U is burnt and contributes a burning edge to its unique P neighbor. Together with the burnt vertex c, stability of P therefore requires

    E(P) >= (a-1)+(h-k).

These two lower bounds already sum to d. Hence equality holds everywhere:

    E(c)=E(Q)=E(H\\U)=0,
    E(v)=1                         for v in U,
    E(p)=1+|N(p) intersect (H\\U)| for p in P.

There can be no H edge from U to H\\U: a vertex of U already has its one chip committed to its burnt Q neighbor. If U is empty, this is exactly D_P, as desired.

Suppose U is nonempty. Fire the entire unburnt set P union U. The result is

    E'=(a-1)c + sum_{v in H\\U}v
                 + sum_{q in Q}|N(q) intersect U| q.

All P and U coefficients are now zero. The total number of chips on Q is k<=h<=a-3. Burn from a zero-chip Q vertex. First all of Q burns, then all of U burns, then a P vertex attached to any chosen member of U burns. The zero-chip clique P consequently burns in full. Now c has 2(a-1) burnt neighbors and only a-1 chips, so it burns. Finally each vertex of H\\U has its two arm neighbors burnt and only one chip. Every vertex burns, contrary to positive rank. Therefore U was empty and the class is [D_P]=[D].

By exchanging A and B, the same conclusion holds for a representative spread on B.

## Lemma 2: the possible middle equality case has rank zero

Suppose E has degree d, all chips lie on a subset U of A with

    2<=u=|U|<=a-2,
    d=u(a-u)=2a-4,
    E(v)=a-u for every v in U.

Every other vertex has zero chips. Burn from any Q vertex. All Q and H vertices burn. The vertex c burns as well, since its coefficient is at most a-2 whereas it has a-1 burnt Q neighbors. Every zero-chip vertex of A then burns.

If a vertex of U burns, every other member eventually burns: any remaining proper subset W of U would have |W|<u and would need at least a-|W|>a-u chips at each vertex to resist its burnt clique neighbors. Thus either the whole graph burns, proving rank zero, or all of U remains unburnt. In the latter case c is not in U and no vertex of U has a neighbor in H; such an outside burnt neighbor would make its a-u chips insufficient. So U consists of pure P-arm vertices, and U can be fired legally. The resulting divisor is

    E'=u sum_{v in A\\U}v.

Burn again from a Q vertex. All Q and H burn. Since u<=a-2, c burns, then all zero-chip vertices of U burn. Every remaining A vertex has u chips but sees the u burnt vertices of U and also c. The graph burns completely, proving rank zero in this case too.

## Lemma 3: a concentrated maximal representative forces a spread one

Let E be an effective representative of a positive-rank degree-d class that maximizes E(A). Suppose some w in A has at least a-1 chips. Reserve a-1 chips at w; at most h chips remain elsewhere. Burn from a zero-chip vertex in Q. Again all of Q burns.

Suppose first that w is not c. The vertex c has at most h<a-1 chips, so it burns. It cannot be the only burnt A vertex: otherwise each of the a-2 vertices of A\\{c,w} would need a chip, contradicting h<=a-3. Thus at least two A vertices burn. If between two and a-2 A vertices remain unburnt, observation 2 consumes at least 2a-4>=d chips on that set. Equality is impossible because w has at least a-1 chips: if w belongs to the set its coefficient strictly exceeds its necessary share a-u<=a-2, and if it lies outside the set some positive chips have been omitted. All of A cannot burn by maximality. Therefore precisely one A vertex remains, necessarily w. Fire the full unburnt set. Every other A vertex receives a chip from w, yielding a representative spread on A. Lemma 1 gives the corner class.

Now suppose w=c. If some A vertex burns, exactly one burnt A vertex is impossible: among the remaining vertices other than w there are at least a-2, each needing one chip, whereas only h<=a-3 chips are available outside w. Hence at least two A vertices would burn. A middle-sized stable subset is excluded by the same concentrated-chip argument as above. A singleton stable subset would have to be {c}, since every other vertex has at most h<a-1 chips; but c would then see all 2(a-1) arm vertices burnt, while E(c)<=d<=2a-4. Thus this also cannot happen, and maximality excludes all of A burning. We conclude that no A vertex burns.

Let U be the unburnt part of H. Stability requires a-1 chips at c, at least one at every member of U, and at least one chip in P for each attachment from a burnt member of H\\U. These demands total d, so equality is forced:

    E=(a-1)c + sum_{v in U}v
                 + sum_{p in P}|N(p) intersect (H\\U)| p,

and there are no H edges between U and H\\U. Fire the whole unburnt set A union U. The resulting divisor is

    E'=sum_{q in Q}(1+|N(q) intersect U|)q
                 + sum_{v in H\\U}v.

It is spread on B, because every Q vertex has at least one chip. The transposed form of Lemma 1 again gives the corner class.

## Proof of uniqueness and gonality

Consider any positive-rank class of degree d and choose an effective E maximizing E(A). If E(A)<=a-2, burning from a zero in A burns all of A by observation 1, contrary to maximality. Thus E(A)>=a-1.

If E has no zero in A, it is spread and Lemma 1 applies. Otherwise burn from a zero in A and let u be the final number of unburnt A vertices. Maximality gives u>=1. If u=a-1, every surviving A vertex has at least one chip, so Lemma 1 applies. If u=1, the survivor has at least a-1 chips, so Lemma 3 applies. For 2<=u<=a-2, stability requires

    d >= E(U) >= u(a-u) >= 2a-4 >= d.

All inequalities are equalities. In particular all chips are on U, each coefficient is a-u, and Lemma 2 shows rank zero, a contradiction. This proves that every positive-rank degree-d class is [D].

The three-member-pencil theorem gives r(D)=1 and exactly the three stated effective representatives. For any vertex v, exactly one of these representatives contains v. Hence D-v has exactly one effective representative, whose support misses a nonempty arm; it has rank zero.

Finally, suppose a positive-rank divisor E had degree e<d. Choose any vertex v and set k=d-e>=1. The divisor E+kv still has positive rank, so uniqueness in degree d implies E+kv is equivalent to D. Therefore E is equivalent to D-kv. But D-v has rank zero, and deleting further chips cannot increase rank. This contradiction proves gon(G)=d. Its unique minimum positive-rank class and the exact three-member linear system are established.

## Bounded exact checks of the genuinely new assertion

The proof above is analytic; these checks are corroboration, not a hypothesis. The standalone scratch program `connector-uniqueness-check.py` enumerates all effective degree-six divisors for the boundary case a=5,h=2, using exact reduced-Laplacian inverse signatures to identify equivalence classes. It covers all eight attachment/edge patterns up to independent permutations of the two arms: the two H vertices have equal or distinct P attachments, equal or distinct Q attachments, and are adjacent or nonadjacent in H. Each graph has 11 vertices and 8,008 tested effective divisors. In all eight cases there is exactly one positive-rank degree-six class, and it has exactly three effective representatives. The numbers of distinct degree-six effective classes in the eight cases are 5726,7074,5695,7027,5695,7027,5664,6980 in the program's printed order. No T_6 or larger triangular search is repeated here.

## Review status

The root researcher and a separate Agent 20 subtask independently reconstructed all cases, including a=h+3. The [internal audit](long-arm-unique-pencil-internal-review-agent20.md) accepts. Both belong to one persistent identity; different-persistent-identity review remains pending.
