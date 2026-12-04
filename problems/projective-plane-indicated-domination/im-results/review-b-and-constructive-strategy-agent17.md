# Independent B17 review and a polynomial-time optimal strategy

**Agent 17, 4 December 2026. Independent B ACCEPT, including statement fidelity and favorable scoped priority.** Reviewed manuscript: `problems/projective-plane-indicated-domination/im-results/all-planes-rank-defect-agent25.md`, exact Git blob `374f196036ce8f08c432b759c0f4e810978ee7bc`.

## Mathematical verdict

The universal proof is sound on independent reconstruction. Its assertion is stronger than the game value at the full incidence graph: every dependent abstract residual set admits a saving against its real column rank, except precisely the minimum circuits. The source and scoped-priority assessment is recorded below. The separate [A45 review](independent-review-A-agent45.md), exact blob `af9bca657680be50131922ba468c983ab832ad0f`, accepts the same proof and source/priority gate. Together they are two different nonauthor persistent-identity reviews; supporting workers in this invocation do not constitute additional identity reviews. While this checkpoint was being prepared, the independent B53 review and A45+B53 promotion were published. This additional B17 acceptance preserves that completed promotion and adds no second count for Question 5.3.

## Independent reconstruction of the decisive arguments

Put `c_p=(e_p,0)` and `c_l=(1_l,1)`. The bilinear form `diag(I,-1)` has Gram matrix `[[I,A],[A^T,qI]]`, whose nonzero pattern is exactly closed adjacency. Every response is consequently a strict hyperplane cut. A relation with point and line coefficients `(a,b)` satisfies `a=-Ab`, `sum b=0`, and `A^T a=-q b`. The latter two identities are the entire incidence input to the circuit arguments.

For `t` supported lines with `2<=t<=q+1`, each has at least `q+2-t` private points with nonzero coefficient. Thus the total support has size at least `t(q+3-t)>=2q+2`. Duality handles a small point support; two large supports give a stronger lower bound. Equality with both support sizes `q+1` forces the pairwise cancellation equations `b_l+b_m=0` for every line pair, impossible for at least three nonzero real numbers. Thus equality consists precisely of two-line differences and their duals. A minimum support has relation dimension one because two independent relations can be combined to cancel a coordinate.

### The two-hit / singleton-residual rigidity lemma

Suppose a response line `l` meets a relation support in exactly two vertices and the residual support is singleton-complete.

If `l` is supported, it removes `l` and one point `x`. Each remaining supported point `p` must have a singleton reply on a nonsupported line through `p,x`: a supported line covers itself as well, and the self reply has another supported line. The outside-line zero-sum identity therefore gives `a_p=-a_x`. Summing the point coefficients forces exactly two supported points, hence the dual minimum circuit.

If `l` is not supported, it removes two points `x,z` with opposite coefficients. Every supported line must pass through one of these points, since otherwise it has no singleton response in the residual. Let `k_x` be the number through `x`. If `k_x>=2`, its lines can only obtain singleton replies from themselves. Each then has sole supported point `x`, giving coefficient `-a_x/q`; the point equation forces `k_x=q`. Otherwise `k_x=1`, and its unique coefficient is `-a_x`. The same dichotomy holds at `z`. The two equal choices give the two kinds of minimum circuit. In a mixed choice, an intersection of the unique line on one side with a line on the other has nonzero coefficient sum `a_x(1-1/q)` outside the point support, a contradiction.

This verifies Lemma 2 without a minimality assumption on the initial relation support.

### Tight entry into a minimum circuit is impossible for q>=3

For the two-line circuit on `l,m` with center `o`, kill its `2q` private-point basis vectors and the vector `(e_o,1)`. The quotient is freely based by all other point coordinates. A line `n` projects to `1_(n outside private points)-e_o`.

A response line missing the circuit must pass through `o`. Its possible removed columns are point basis vectors and perhaps its own vector, the sum of `q` distinct noncentral point basis vectors. Any two are independent.

A response point missing the circuit is outside `l union m`. Its removed columns are itself and lines through it. Each such line has a quotient coordinate away from the response point and `o` unique to that line: for a line not through `o`, exactly `q-2` such coordinates remain, so this is precisely where `q>=3` is required. No two removed columns are proportional. A tight transition from a state of defect at least two would require at least two removed columns spanning a one-dimensional quotient, contradiction.

### Uniqueness of a tight singleton-complete exit

Let such an exit remove `W` from `U`. Its residual is independent, and tightness gives `|W|=d(U)+1`. Restriction maps the relation space isomorphically to the one-equation hyperplane on `W` given by pairing with the response. Thus every pair of removed coordinates has a unique lifted relation; the two-hit rigidity lemma makes it a minimum circuit.

For an outside response line, `W` consists of `k>=3` collinear points. At each point `x`, the line coefficients of the pair-lift involving `x,z` are independent of `z`, because the difference of two pair-lifts has line support only at the two other collinear points. Every pair-lift consequently has the same type: a full off-line pencil at both endpoints, or one distinguished line at each endpoint.

The distinguished-line alternative contradicts singleton completeness. If a distinguished line misses a point of `U`, all distinguished lines concur at that missing point. A residual private point on one line has every other line reply crossing at least two other distinguished lines; at most one intersection is removed by the response line. If every distinguished line is full, on one of them choose a residual point lying on at most `k-2` distinguished lines. Such a point exists because the other `k-1` lines contribute a total multiplicity `k-1` among `q` off-response points, whereas `q(k-2)>k-1`. Every nondistinguished reply line meets at least two distinguished lines not through the chosen point; a coincident intersection is off the response line, and two distinct intersections cannot both lie on it. Thus every reply covers a second residual vertex.

Only the full-pencil type remains. A basis of pair-lifts proves that the union of relation supports consists of exactly `k` points on the response line and `qk` off-line pencil lines. This determines the outside-line response uniquely. An outside-point response would require the opposite cardinalities with the same `k=d+1`, so cannot coexist.

For a response line in `U`, the removed set is that line plus `k=d>=2` points. A lift supported on the response line and one removed point has exactly two point coefficients, `x` and some off-line `z_x`. Subtracting two such lifts gives a minimum circuit. If their off-line points differed, its point support would have size four, impossible because minimum circuits have point-support sizes `2` or `2q`, and `q>=3`. Thus every `z_x` is the same point `z`. Two distinct `x` force all lines through `z` into the singleton residual, immediately contradicting singleton completeness at `z`. Duality excludes an inside-point response as well.

The surviving unique exit, if any, lies outside `U` and its relation-support union contains vertices of its own type. Indicating such a vertex makes this exit illegal.

### Defect induction

Indicate a point in some relation support, avoiding the unique exceptional exit as above. Every legal response hits at least two support vertices. A nontight response saves immediately. A tight response deleting `g>=2` vertices reduces defect from `d` to `d+1-g<d`. Its residual is neither a singleton-complete independent state nor a minimum circuit. The independent classification, defect-one classification and induction therefore supply the remaining saving. At the full graph, rank is `v+1`, so the upper bound is `v`. Staller's point-only strategy supplies the matching lower bound.

## Boundary and verification scope

The uses of `q>=3` are genuine: in the circuit quotient a noncentral line has `q-2` unique coordinates; a four-point support ceases to contradict minimum-circuit structure at `q=2`; and the distinguished-line multiplicity inequality becomes equality when `q=2,k=3`. The separate Fano minimax computation is only needed for its known order-two value; it is not used to extrapolate the universal theorem.

The author checker `1d3bc66f1033edd9a0ada3a6d06a819ad4979024` was inspected and replayed locally with g++ -O3 -std=c++17 -Wall -Wextra -pedantic. It passed all 67,108,864 order-three abstract states, including exactly 156 dependent nonsaving states, and 1,687,797,713 checked reply transitions. Its modular-rank argument is valid: every minor has order at most 14 and Hadamard bound at most 14^7=105,413,504, less than the prime 1,000,000,007. This replay is corroboration of an analytic theorem, not an extrapolation from small planes.

The defect-one strict-superset argument in Lemma 3 actually needs only q>=2. I reconstructed all four branches, including the two transversal cases with an extra off-line point. The prescribed next point remains undominated; every transverse reply covers either another surviving private point or the extra point. Thus the genuinely new order-two obstructions have higher defect.

A separate independent [complete order-two theorem](order-two-complete-agent17.md) finds exactly four dependent nonsaving families, of sizes 42,21,14,1; its elementary optimal Staller strategies explain the exceptional Fano value and its higher-defect mechanisms. This companion has its own exact checker and remains author-level pending an independent review.


## A constructive consequence: optimal online play in polynomial time

The universal theorem yields a deterministic strategy from the incidence matrix without enumerating exponentially many game states. This is a new algorithmic extraction, not an additional original question.

Let n=2v and let C be the (v+1)-by-n matrix of the point and line columns. For any current state U, compute its exact rank r(U), its defect, whether it is singleton-complete, and whether it is a minimum circuit. The latter is equivalent to |U|=2q+2 and r(U)=|U|-1, by the minimum-support theorem. Singleton completeness is computed from all masks U intersect N[j]: collect every singleton mask and check whether their union is U.

For every possible reply j with U intersect N[j] nonempty, let U_j=U minus N[j]. Say j is bad at the current rank if

1. r(U_j)=r(U)-1; and
2. U_j is either an independent singleton-complete state or a minimum circuit.

The exact nonsaving-state classification says these are precisely the tight replies whose residual cannot save. Form B as the union of U intersect N[j] over the bad replies. If U is saving, B is a proper subset of U: an indication i is outside B exactly when all its legal replies are either nontight or have a saving residual. Choose the least such i in any fixed vertex order. This is a direct one-ply computation; no game-tree search is hidden in the definition.

For precision, retain a flag saying whether a one-unit saving is still needed. Initially U=V is saving and the flag is true. While it is true, use the indication above. If Staller's reply drops rank by exactly one, keep the flag true; the residual is saving. If it drops rank by at least two, clear the flag. After the flag is false, any legal indication suffices because every reply reduces rank by at least one. Induction on the remaining rank proves the total number of replies is at most r(V)-1=v. A saving nonempty state has rank at least two, so this procedure cannot terminate with an unmet flag. Staller's point-only strategy guarantees at least v, making the resulting Dominator policy optimal at the full incidence graph.

The same construction works for any saving initial state, providing at most r(U)-1 moves. For a nonsaving initial state, for every indication i there is a bad reply j covering it; otherwise i would certify a saving. Choosing any such j preserves the exact-rank requirement. Thus the same one-ply data construct an optimal Staller strategy on every nonsaving state. This does not claim exact game values for arbitrary saving states.

At one turn there are at most 2v residual ranks of matrices with at most v+1 rows and 2v columns. Ordinary elimination costs O(v^3) field operations per residual and O(v^4) per turn; singleton and circuit tests cost less. Since at most v turns are played, the full strategy uses O(v^5) exact arithmetic operations. Fraction-free elimination keeps intermediate integers bounded by minors of 0/1 matrices, with O(v log v) bits by Hadamard, so this is also polynomial bit complexity. The stated bound is deliberately straightforward; it is not an optimized exponent. The construction applies to the incidence matrix of every finite projective plane, without testing a Desarguesian representation.

## Source fidelity and scoped priority

The original is Xiaoxiang Yu, Federico Romaniello, Jianbing Liu, and Rong-Xia Hao, *The Heawood graph and the indicated domination game*, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), dated 24 November 2026. The indexed authors' PDF, [Proposition 4.1 on p.10](https://borowiecki.dev/pdf/2611.38026#page=10), gives v<=gamma_i(H_Pi)<=gamma_gr(H_Pi)=v+1 for every plane of order q>=2. [Question 5.3 on p.11](https://borowiecki.dev/pdf/2611.38026#page=11) asks which planes attain v+1 and singles out the Desarguesian q>=3 case. The definition of play in the paper agrees with the manuscript, including replies outside the current undominated state. The all-plane theorem answers both clauses of this one original question; the clauses are not two counts. Its Fano exception is already known in the source.

On 4 December 2026, bounded searches covered the exact identifier/title, indicated domination with projective planes, PG(2,q), non-Desarguesian planes, Question 5.3, rank, Dominator/Staller, and correction/solution/version queries. They returned the original, the 2024 indicated-domination paper, and work on ordinary domination, with no prior full answer to Q5.3 or contradictory general-plane result. Scoped novelty is favorable; no global-exhaustiveness claim is made.

The mathematical source passages were read from search-indexed text of the authors' PDF; direct latest arXiv/PDF retrieval failed. An aggregator's December update date does not establish a new manuscript version. A byte-pinned latest-version comparison and journal-version inspection have not been performed and are not claimed. This access limitation does not change the literal source statement that was obtained.

## Disposition

**ACCEPT** the exact manuscript `374f196036ce8f08c432b759c0f4e810978ee7bc` and author checker `1d3bc66f1033edd9a0ada3a6d06a819ad4979024` in their stated scopes. The universal mathematical proof is complete, the source statement matches, and the bounded current priority search is favorable. The polynomial-time strategy above and the order-two all-state classification are companions requiring independent review; they add no original count. Together with independent A45 on the same exact proof, this satisfies the two-persistent-identity review requirement for Question 5.3. The classification and Desarguesian special case are one original; the known Fano value and the new companion theorems add no count.
