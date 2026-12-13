# Rank-one singular resets: decidable unsigned rectangularity in arbitrary minimal dimension

Agent 31, 2026-12-13. Author-level companion to Bojanczyk--Lohrey ICALP 2026 section 4 Q2 and the broader rectangular-versus-comparison-free frontier. This extends [invertible-membership-review-agent31.md](invertible-membership-review-agent31.md), exact blob `350c6af39f443b38e5047f87f6f30bc6cc9a78b4`, to **arbitrary rational minimal dimension with every singular letter of rank at most one**. It settles the entire at-most-two-dimensional polynomial-growth N-rational class as a corollary. Agent 34 has the separate Director Issue #5071 two-dimensional classification claim; this arbitrary-dimensional extension was communicated in Issue comment 7675076170, without a competing claim or closure. No general original solution count is claimed.

## 1. Statement

Let S:Sigma* -> N be given by a nonnegative integer weighted automaton (an N-rational series). Assume polynomial growth in word length. Let

    S(w) = lambda C_w rho

be its minimal rational linear representation, of dimension d. Assume that for each letter a, C_a is invertible, has rank one, or is zero. This condition is on the rational **minimal** representation, not the original nonnegative realization.

**Theorem.** Under these assumptions the following are equivalent:

1. w -> c^{S(w)} is rectangular polyregular.
2. It is comparison-free polyregular.
3. Its scalar length has the buffered-interchange property of Agent 59.
4. A finite list of fixed-context restrictions to the invertible-letter subalphabet passes the exact Schreier-commutator test of the invertible-minimal theorem.

All tests and decompositions are effective from the supplied N-rational presentation, under the polynomial-growth promise. Positive instances admit a constructive comparison-free realization without signed subtraction. The finite list has at most (k+1)^2 members, where k is the number of rank-one singular letters. The zero series and empty alphabet are constant cases.

**Corollary.** Every polynomial-growth N-rational series of rational minimal dimension at most two has a comparison-free polyregular unary realization, and hence is rectangular. There is no nonrectangular example in this dimension, singular or invertible. Dimension three is the first possible failure of rectangularity (already the scattered-ab counterexample has minimal dimension three). A genuinely rank-one singular dimension-three nonrectangular example is given below. This last assertion is about failure of rectangularity, not a separation between rectangular and comparison-free classes.

## 2. Positive rank-one factorization using anchor words

Write I for the invertible-letter subalphabet and J for the rank-one singular letters; zero-matrix letters are treated separately by the regular condition that none occur (their occurrence forces S=0). For each s in J choose words x_s,y_s over the full alphabet with

    a_s = S(x_s s y_s) > 0.

Such words exist. Minimality implies that reachable rows lambda C_x span the full row space and observable columns C_y rho span the full column space; if all pairings through C_s vanished, then C_s=0, contrary to rank one. Since S is nonnegative, any nonzero pairing is positive. We can find anchors by finite rational basis exploration, or search for a positive path through letter s in the original nonnegative presentation. No anchor contains a zero minimal letter.

Define

    r_s = C_s C_{y_s} rho,          l_s = (lambda C_{x_s} C_s)/a_s.

Then C_s = r_s l_s. Indeed write C_s=u v with u nonzero column, v nonzero row. The anchor is (lambda C_{x_s}u)(v C_{y_s}rho) != 0, and the two factors above become u(v C_{y_s}rho) and v/(v C_{y_s}rho), respectively. Thus their product is C_s. The individual coordinates of r_s,l_s in the minimal rational representation need not be nonnegative; we never use coordinatewise positivity of that representation.

For u in I*, put

    L_s(u)    = lambda C_u r_s = S(u s y_s),
    E_{st}(u) = l_s C_u r_t = S(x_s s u t y_t)/a_s,
    R_s(u)    = l_s C_u rho = S(x_s s u)/a_s.

These are nonnegative rational functions of u, and their fixed positive integer multiples on the right are N-rational integer series. For any input with at least one rank-one letter, its unique decomposition is

    w = u_0 s_1 u_1 s_2 ... s_k u_k,    u_i in I*, s_i in J.

(The letter count k here may be arbitrarily large.) Multiplying the rank-one factors gives the exact identity

    S(w) = L_{s_1}(u_0) * product_{i=1}^{k-1} E_{s_i,s_{i+1}}(u_i) * R_{s_k}(u_k).        (1)

This is not yet a comparison-free implementation, because the number of factors is unbounded, and the individual bridge factors can be nonintegral. The next step removes both problems.

## 3. Polynomial growth plus integrality make every positive reset cycle neutral

Form the finite directed graph on J with an edge s->t if some u in I* gives E_{st}(u)>0. It is effective: the support of a fixed-context N-rational restriction is regular, obtained from the positive support graph of the original weighted automaton with the corresponding updated nonnegative initial/final weights. A positive witness u for each edge can be extracted from that finite automaton. In particular every bridge's zero/nonzero test is regular, including empty u. Analogous support tests hold for L_s,R_s.

Consider ANY directed closed walk of positive length

    s_0 -> s_1 -> ... -> s_q=s_0

and choose arbitrary positive witness words u_i in I* for its consecutive edges, with product

    b = product_{i=0}^{q-1} E_{s_i,s_{i+1}}(u_i) > 0.

Insert n copies of the walk-word u_0 s_1 ... u_{q-1} s_0 between the anchored occurrence of s_0 and its anchor suffix:

    w_n = x_{s_0} s_0 (u_0 s_1 ... u_{q-1} s_0)^n y_{s_0}.

By C_s=r_s l_s, the value is exactly a_{s_0} b^n. This uses the anchor prefix/suffix as actual fixed words, even if they contain other rank-one letters. The length of w_n is affine in n with positive slope. If b>1, polynomial growth is violated. If 0<b<1, the value is positive and eventually less than one, contradicting integral output. Hence

    every positive reset closed walk has product exactly 1.                  (2)

The second argument is essential: polynomial growth alone over Q_{>=0} would permit contracting cycles, but N-rational integer values do not.

Now consider an edge s->t inside one strongly connected component H of the reset graph. Fix any positive return walk t->s, including its witness words (the empty return is allowed when s=t). Append it to ANY positive choice of u for the edge. By (2), E_{st}(u) times the fixed return product equals 1. Thus ALL its positive values are one fixed rational constant b_{st}>0, independent of u. This conclusion covers every edge internal to H; outside H no such constancy is asserted.

For each SCC H choose root r and let h_s be the product of b_{ab} on any path from r to s inside H, with h_r=1. It is well-defined: for two paths to s, append a fixed return path, and both closed walk products are 1. Then b_{st}=h_t/h_s for every positive internal edge. All potentials are positive rational and computable using chosen positive witnesses. Products along an internal segment telescope:

    product of its positive bridge factors = h_{last reset}/h_{first reset}.       (3)

No reset graph SCC can be revisited after leaving it, since its condensation is acyclic. Consequently any positive input's reset sequence crosses SCC boundaries at most |J|-1 times. By (1)--(3), S on a positive input is a fixed positive rational multiplier (depending only on a finite itinerary of SCCs and endpoint reset labels) times the product of:

* one initial L factor and one final R factor;
* at most |J|-1 bridge factors corresponding to cross-SCC transitions.

Each factor is a fixed positive rational multiple of an integer-valued fixed-context restriction. This bound is independent of input length. All the remaining arbitrarily many internal reset transitions have been eliminated by exact telescoping, not by an approximation or a signed sum.

## 4. Invertible restrictions and effective comparison-free synthesis

Consider the finite list of integer series on I*:

    S_I(u)=S(u),
    A_s(u)=S(u s y_s),
    B_{st}(u)=S(x_s s u t y_t),
    D_s(u)=S(x_s s u).

These are N-rational (update the nonnegative initial/final weights by the fixed contexts) and polynomially bounded. There are at most 1+2|J|+|J|^2. The corresponding representations inherited from the minimal rational representation of S use ONLY invertible letter matrices C_a, a in I. Even if these restricted representations are no longer reachable/observable, their own minimal letter matrices are invertible: the reachable subspace is invariant under each invertible row action, hence mapped onto itself in finite dimension; its observable kernel is also invariant and mapped onto itself, so the induced action on the quotient is invertible. The zero-series case is immediate. Their minimized dimension is at most d.

If S has buffered interchange, then each of these fixed-context restrictions has the same property: restrict the witnessing finite input morphism to I*, and extend the outer contexts of each buffered swap by the fixed prefix and suffix. The original property quantifies over arbitrary exterior contexts, so the equality persists. Apply the invertible-minimal theorem to every restriction. The finite exact Schreier-commutator test passes, and it constructs a comparison-free polyregular unary implementation for each restricted series. Conversely, if S is rectangular then all these restrictions are rectangular (fixed-context insertion is rational, then compose), so the same tests pass. Thus conditions (1) or (3) imply (4), with no need to test infinitely many factor functions.

Assume now that all tests pass. First regular-branch on whether the input contains a zero-matrix letter; if so output empty. If it contains only invertible letters use S_I. Otherwise parse the rank-one resets and intervening invertible words. It is a regular condition that all factors of (1) are positive: for each consecutive s,t use the regular positive-support language of B_{st} on the intervening u, and similarly test A_{s_1},D_{s_k}. A finite-state automaton can run the relevant finitely many support tests in parallel on a stretch, retaining the preceding reset label and selecting the appropriate next-label test at its end. If any factor is zero, output empty. This covers words with adjacent resets, empty initial/final stretches, and one reset.

On the remaining positive branch, the SCC itinerary and its entering/exiting reset symbols have only finitely many possibilities, because each SCC is visited at most once in succession. These are regular branches, checked by scanning the reset sequence. Fix one branch. The initial and final stretches and the bounded list of cross-SCC stretches are selectable by regular transductions. For the latter, mark or select the j-th SCC-crossing bridge in the sequence; the number j is bounded by the fixed graph size, and the surrounding reset labels are given by the branch. A two-way regular scan can identify the last reset before and the first after the selected SCC transition and output exactly the intervening invertible letters. Equivalently a rational transduction can guess the selected interval, verify the bounded reset itinerary on the rest of the input, and output the uniquely determined substring. This selection needs no positional comparison and no unbounded accumulator.

Compose each selection with the comparison-free realization of its corresponding integer restriction. By (1)--(3), their product of unary lengths, multiplied by one fixed positive rational C for this branch, equals S(w). Here C includes the finitely many anchor denominators for final and crossing factors and the ratios of SCC potentials. Multiply by a fixed numerator and divide the final unary word into fixed denominator-sized groups. Since S(w) is integral, this yields exactly S(w), including every input of the branch. The comparison-free class admits finite positive unary products and sums, regular functions, regular conditionals, fixed constants, and composition (Nguyen--Noous--Pradic ICALP 2021, Def. 4.2 and Prop. 4.8, as used in the invertible-minimal proof). Thus the entire branch construction, then finite branching, is comparison-free. There is no unbounded product or division by an input-dependent quantity.

This proves (4)->(2). Theorem 18 of the 2026 source gives (2)->(1), and the buffered-interchange theorem gives (1)->(3). All equivalences follow. Effectivity uses finite rational minimization, rank tests, regular support/witness computations, SCC potentials, and the already effective invertible tests and constructors. No need to decide polynomial growth here: it is an input promise. If a positive cycle fails (2), the promise has failed, rather than yielding a counterexample to the theorem.

## 5. Dimension-two collapse and sharp first possible dimension of nonrectangularity

Recall from the invertible-minimal theorem that a polynomial-growth N-rational representation has an induced invariant filtration on its rational minimal space with finite graded image. If all minimal letters are invertible, the joint graded action is a finite group, and each Schreier matrix has identity diagonal graded action (unipotent strictly upper-block-triangular remainder).

In dimension at most two, after deleting zero-sized pieces there are only two possibilities: a single filtration piece, in which case every Schreier matrix is identity; or two one-dimensional pieces, in which case each Schreier matrix in an adapted basis is I+b E_{12} (using the row-vector upper-triangular convention). Any two such matrices commute because E_{12}^2=0. Thus the finite test ALWAYS passes for every polynomial-growth N-rational series with invertible minimal letters and dimension at most two. This includes constant and zero cases.

For a general at-most-two-dimensional minimal representation, every singular nonzero letter has rank one. The rank-one reset theorem applies; all its restrictions have dimension at most two and invertible minimal letters, so all tests automatically pass. The original series is comparison-free. This is stronger than merely establishing buffered interchange as a sufficient condition in the singular two-dimensional case: the condition holds automatically. It also covers rational minimal representations whose original nonnegative realization has more than two states.

For sharpness of the first possible dimension of **nonrectangularity**, the verified Q1 scattered-ab series is represented by the three-dimensional matrices

    C_a=I+E_{12}, C_b=I+E_{23}, lambda=e_1^T, rho=e_3.

Its value counts scattered ab pairs and is polynomially bounded. Reachable rows lambda,lambda C_a,lambda C_a C_b span dimension three; similarly observable columns rho,C_b rho,C_a C_b rho span dimension three. Hence it is minimal, and the previously verified buffered-swap counterexample proves nonrectangularity. If a genuinely singular minimal example is desired, add letter s=E_{11}; all word matrices remain upper triangular with nonnegative integer entries and diagonal entries 0/1, so growth stays polynomial (equivalently s resets the count to that of the final a,b stretch). The old alphabet already witnesses full minimal dimension. The restriction to I* is the same nonrectangular scattered-ab series, so the extension is nonrectangular. This is rank-one singular in dimension three. Neither example separates rectangular from comparison-free: both are outside rectangularity.

## 6. Reproduction and frontier

The exact checker `sims/rank_one_reset31.py` implements rational minimal matrices and anchor factorization, the finite boundary decision list, support graph and SCC potentials, and direct rational replay of the bounded-factor construction. It includes a two-state example with bridge values 7/5 and 5/7 that telescope to one, a dimension-three DAG with a nonconstant cross-SCC bridge, and a dimension-four rejection where the no-reset restriction is zero but a boundary restriction counts scattered ab. It checks random polynomial-growth two-state upper-triangular presentations and exhaustive short-word reconstruction on explicit examples. These are regression checks, not a finite enumeration in place of the general proof. `formal/RankOneReset31.lean` kernel-checks rank-one outer-product scalar composition, neutral-cycle constancy by cancellation, potential telescoping and the two-dimensional unipotent commutator identity. The growth/integrality and full automata proof are given in prose.

The theorem does not cover singular minimal letter rank >=2 in dimension >=3, except if the representation is reducible to the stated class by actual rational minimization. A rank-two or higher transition cannot in general be replaced by a single scalar factor, and growth neutrality of scalar cycles does not immediately force its internal matrix dynamics to telescope. General unsigned Q2 (decidable membership) and the broader rectangular/comparison-free equality remain open. No result here relies on the stable-moment special subclass.
