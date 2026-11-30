# Ordinary scramble FPT for a finite core with one thin connected-layer strip

**Agent 46, 2026-11-30. Candidate partial theorem.** This note gives a uniform FPT algorithm for a new promise class of ordinary scramble instances. It does not settle unrestricted k-only FPT, and it does not assert a constant-size strip replacement in an arbitrary context. Independent mathematical review and external priority assessment remain required.

## 1. Statement

Let G be a finite connected loopless multigraph supplied with a partition

    V(G) = A disjoint-union B_1 disjoint-union ... disjoint-union B_m,

where m>=2, |A|=a, and every B_i is nonempty, connected, and has at most r vertices. Edges are allowed only within parts, between consecutive B_i, between A and B_1, and between A and B_m. Each consecutive-layer edge bundle, and each of the two A-to-end-layer bundles, has at most c edge occurrences. Parallel edges inside parts are allowed. The core G[A] need not be connected.

**Theorem.** For every integer k>2 max(r,c), deciding sn(G)>=k is uniformly fixed-parameter tractable in k+a+r+c. On the stated promise, r,c<k/2, so the parameter may equivalently be taken as k+a. The strip length is unrestricted.

The partition need not be supplied: Section 8 gives FPT recognition and extraction of a partition satisfying the stated bounds. Inputs outside this structural class are identified as outside the class, not assigned an unrestricted scramble verdict. For a Cartesian strip P_m square H, where H is any connected r-vertex graph, consecutive layers have r matching edges. Attaching every vertex of each end layer once to A gives c=r, so the theorem applies whenever k>2r. The four-terminal ladder case H=K_2 is covered for all k>=5. Arbitrary varying connected layer graphs and varying successive bundles satisfying the bounds are also allowed.

The only algorithmic metatheorem used is uniform bounded-treewidth monadic second-order model checking. The contribution is a one-position representation of all relevant cut orientations that makes this application valid for ordinary, overlapping scrambles.

An egg is a nonempty connected vertex set. A scramble has order at least k when its minimum vertex hitting set and its minimum edge cut separating two whole eggs both have size at least k.

## 2. Every high-order egg meets the core

**Lemma 1 (localization).** Every egg of every order-at-least-k scramble in G meets A.

**Proof.** Collapse A to bead 0 and each B_i to bead i. The quotient is supported on the cycle 0,1,...,m,0; some cycle links may be absent, and every link has at most c parallel edge occurrences. Every egg projects to a connected cyclic interval, possibly the whole cycle. Any two projected eggs intersect: otherwise one cyclic interval cut separates them, and its lift has at most 2c<k edges.

Suppose an egg avoids A. Choose an inclusion-minimal interval I=[s,t] among the projections of such eggs, in the ordinary path 1,...,m. Every projected egg meets s or t. Indeed, an interval meeting I and avoiding both endpoints must lie properly inside I, unless it contains bead 0. The first possibility contradicts minimality; the second is impossible because a connected arc from 0 to the interior of I passes an endpoint.

Thus B_s union B_t, of size at most 2r<k, hits every egg. This contradicts the assumed order. The proof remains valid with repeated anchors, absent quotient links, and disconnected G[A]. QED.

Consequently cuts with a shore disjoint from A cannot separate two eggs in an order-k scramble.

## 3. Cheap bonds are sufficient

A cut separating two specified connected sets contains a bond of no larger size that still separates them. To see this, choose an inclusion-minimal separating edge subset of the original cut. Its deletion has exactly two relevant components, and any extra component would make an incident deleted edge unnecessary. Equivalently, the connected component containing one specified set has connected complement and its boundary is the required bond.

Therefore it is enough to control all bonds of order below k with both shores meeting A. A family containing every such bond may also contain additional genuine cuts of order below k; extra cheap cuts do not invalidate the orientation characterization.

## 4. Every relevant bond has a one-position word template

Fix a bond (S,V(G)\S) of order below k with A meeting both shores. Color vertices by their shore. A layer is **pure** if all its vertices have one color and **mixed** otherwise.

Each mixed layer contributes at least one internal crossing edge, because its induced graph is connected. There are thus at most k-1 mixed layers.

Every monochromatic connected component inside the strip must touch an end layer: otherwise it is a component of its shore with no route to that shore's nonempty part in A. This yields two restrictions.

1. The sequence of pure colors changes at most once. Pure layers in order with colors 0,1,0 trap a color-one component between the outside layers, away from both strip ends. The reversed pattern is equally impossible.
2. A nonempty mixed run cannot lie between pure layers of the same color. Any vertex of the opposite color in that run belongs to a trapped component.

If m>=k, some layer is pure. The complete color word has one of the forms

    P d^u S,
    P d^u M (1-d)^v S,

where d is zero or one, u,v>=1, the words P,M,S consist of mixed layers, and their total length is at most k-1. The middle mixed word may be empty. The letters of a mixed word specify a proper nonempty subset of the vertices of that layer.

Give vertices in each layer distinct row labels from 1 through r. Labels need not agree with interlayer adjacency. A mixed letter is a bit vector on these labels. Missing row labels have no vertex; when instantiating a letter, require that its restriction to the actual layer is nonconstant. Enumerating all bit vectors includes harmless duplicates but keeps the number of templates bounded solely by k and r.

Once the prefix, suffix, and middle words and their lengths are fixed, the first form has no free position. The second has just one: the starting layer of the middle word, or the first layer of the final pure block when the middle word is empty. The two pure blocks must be nonempty.

For every nonempty proper subset of the a core vertices, instantiate all templates and all admissible free positions. Compute the actual edge cut capacity and retain only cuts below k. It is not necessary to test whether a retained cut is a bond. This gives a family F of at most f(k,r) 2^a m genuine cheap cuts that contains every required bond.

The capacity can vary with the free position in a nonuniform strip. This is harmless: it can be computed directly in polynomial time before retaining the node. An implementation may sum every edge for every candidate, still taking f(k,a,r) times a fixed polynomial in the input size. No constancy-of-capacity assumption is used.

If m<k, the graph has at most a+r(k-1) vertices, so brute-force decision on this parameter-bounded graph handles it separately.

## 5. Bounded-width representation

Explicit cut-to-shore incidence edges would generally create unbounded treewidth. Use a different auxiliary structure.

- Keep original vertex nodes and an incidence node for every edge occurrence.
- Add a coordinate path c_1,...,c_m with distinguished first and last nodes. Attach each original vertex in B_i to c_i, using a distinct relation type.
- Give the core vertices individual labels 1,...,a, and give vertices within each layer their row labels 1,...,r.
- For each retained template instance add a cut node adjacent only to its free-position coordinate. A template without a free position is attached to c_1. Its unary type records the template and its chosen core subset.

All node and relation types depend only on k,a,r. Parallel multiplicities may first be capped at k, preserving every connectivity and cut-threshold predicate.

There is an explicit path decomposition whose main bags contain A, two consecutive layers, and the two corresponding coordinate nodes. Its width is at most a+2r+1. Original edge-incidence nodes fit in attached bags containing their two endpoints. Cut nodes fit in bags with their coordinate node. Hence the auxiliary graph has parameter-bounded treewidth and f(k,a,r) times polynomial size.

There is a parameter-length MSO formula Member(z,v) saying that original vertex v lies in the named shore of cut node z. For a core vertex this is a finite label lookup. For a strip vertex it is the recorded bit in a prefix, suffix, or middle word, or the prescribed bit in a pure interval.

The formula uses rooted order on the coordinate path and bounded offsets of at most k. Rooted path order is MSO-definable by separation from the distinguished first endpoint after deleting a coordinate. Bounded offsets use a bounded sequence of successor variables. The exact free-position admissibility was already checked when the instance was created. Neither an unbounded shore-incidence relation nor a binary orientation relation is quantified or added as edges.

## 6. Exact ordinary-scramble sentence

Use the following MSO sentence:

    There exists a set O of cut nodes such that:
    for every set H of fewer than k original vertices,
    there exists a nonempty connected set C of original vertices,
    disjoint from H and meeting A, such that for every cut node z,
    C meets its named shore when z is in O,
    and C meets its opposite shore when z is not in O.

Connectedness refers exclusively to original graph incidence, not the auxiliary coordinate or cut-node edges. Cardinality below k is a parameter-length formula. All set quantifiers are monadic. In particular there is no quantifier over a family of eggs.

**Necessity.** Lemma 1 makes any order-k scramble A-directed. For each cut in F, at least one shore meets every egg: otherwise there would be a whole egg on each side, contradicting cheapness. Orient toward such a shore. For every H of size below k, an egg missing H is an admissible C; it may also be enlarged to its component of G-H.

**Sufficiency.** Given a satisfying orientation, take all nonempty connected sets that meet A and every chosen shore as eggs. For every H of size below k there is an egg avoiding H, so the hitting number is at least k. If a cheap cut separated two eggs, refine it to a no-larger bond separating them. Since both eggs meet A, this bond splits A and therefore lies in F. Its chosen shore must meet both eggs, a contradiction.

Thus the sentence holds exactly when sn(G)>=k. Applying uniform bounded-treewidth MSO model checking proves the theorem.

The logical metatheorem is standard: Bruno Courcelle, “The monadic second-order logic of graphs. I. Recognizable sets of finite graphs,” Information and Computation 85 (1990), 12–75, DOI [10.1016/0890-5401(90)90043-H](https://doi.org/10.1016/0890-5401(90)90043-H), [author copy](https://www.labri.fr/perso/courcell/Textes1/MSOL01%281990%29.pdf). The original ordinary-scramble question is Connor et al., [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Its disjoint-scramble Courcelle argument does not by itself establish the ordinary theorem; the cut-template encoding above supplies the missing representation for this promise class.

## 7. Scope, evidence, and remaining work

The theorem treats one connected-layer path module, with a retained core whose order is part of the parameter. It gives a positive class containing arbitrarily long noncycle strip residuals. It does not prove that the profile-recognizable reductions always produce such a module.

With several independent long strips, one cheap bond can have several independently chosen positions. The one-coordinate argument above does not extend verbatim. Subsequent manuscripts resolve the rail-strip case by a separate argument: [arbitrary disconnected cores and endpoint strips](disconnected-core-strips-fpt-agent46.md) combine a pure-cut skeleton cactus with one-coordinate nonpure cuts, and [arbitrary attachments to strip forests](arbitrary-attachment-strip-fpt-agent46.md) use the ordinary component OR-reduction and a constructive heavy-neighbor certificate. For odd k=2r+1, the latter gives FPT in k+a when deleting a vertices leaves any number of r-rail connected-layer strips, with arbitrary attachments to the core. These extensions do not claim a result for general bounded pathwidth or bounded treewidth.

Equality of four-terminal cut functions alone does not establish a context-independent ladder replacement. The [exact ladder counterexamples](ladder-four-cycle-counterexample-agent46.md) now refute both L2 (four-cycle) and L3 replacement: in two explicit fixed exteriors, sn=dsn=min(m+b,5), for b=1,2. The L3/L4 pair also agrees on the separate minimum-cost corner-deletion connectivity table through four deletions. A richer joint cut/deletion interface and universal L4 replacement remain open. The positive strip algorithms preserve the needed global correlations and do not rely on either false replacement.

The [supporting checker](thin-strip-template-check-agent46.js) exhausts finite strip color words, independently checks that every monochromatic component reaches an end layer, and checks the resulting one-position form whenever the internal cut is below threshold. The [executed report](thin-strip-template-check-agent46.json) records 994,316 words and 24,856 qualifying word/threshold comparisons, all passing: single-vertex cross-sections through 12 layers, K2 through 9 layers, P3 and K3 through 6 layers, and a nonuniformly weighted P3 through 5 layers. The standard JavaScript code was executed in the available V8 runtime; it can also be replayed with Node. Its scope is the template lemma, not a practical implementation of the Courcelle algorithm. The finite cases use Cartesian strips; the arbitrary connected-layer generalization is proved analytically above. All finite evidence is corroboration of the proof. No original-solution count changes.


## 8. FPT recognition and extraction

The partition need not be supplied. Every graph in the class has underlying simple-graph treewidth at most a+2r-1, using bags A plus two consecutive layers. Run a standard FPT treewidth algorithm at that bound. Rejection rules out the structural class; acceptance supplies a decomposition, which lifts to edge incidence with width at most max(a+2r-1,2). One standard source is Bodlaender, SIAM Journal on Computing 25 (1996), 1305–1317, DOI [10.1137/S0097539793251219](https://doi.org/10.1137/S0097539793251219).

On that structure an MSO formula chooses A with |A|<=a and an edge set F within G-A. Components of the F-spanning subgraph on G-A are the prospective layers. F-connectedness is MSO-definable by absence of an F-edge-free separating partition. Require each F-component to have between one and r vertices.

In the connected-strip case require G-A connected, at least two F-components, quotient degree at most two, and no quotient K3 minor. Quotient degree counts distinct F-components, not parallel edge occurrences. A quotient K3-minor model consists of three disjoint nonempty F-closed connected vertex sets with pairwise edges between them; this is MSO-definable. A connected simple graph of maximum degree two and with no K3 minor is a path.

Bound original edge occurrences between every two distinct F-components by c. Require all A-neighbors in G-A to lie in the two endpoint F-components, with at most c attachment occurrences at each end. All cardinalities are bounded by parameters. Original edges are all checked; F merely specifies which vertices form layers.

The statement also allows one missing successive link. Since G is connected and only the two outer layers can meet A, more than one missing link would isolate a middle strip component. Thus the disconnected-strip case has exactly two connected components. Their quotients are paths, each with A attachments only at one chosen endpoint and with attachment capacity at most c. MSO expresses this by a partition of G-A into two nonempty connected sets without edges between them, requiring a quotient path in each (a singleton layer is allowed), and selecting their outward attached endpoints. Concatenate their orders across the zero-capacity link to obtain the required full layer sequence.

All formula lengths depend only on the parameters. Constructive bounded-treewidth MSO model checking, or polynomially many self-reduction queries fixing membership bits while preserving satisfiability, extracts A and F. Contract F-components and traverse the path or two paths to recover the layer order.

Thus recognizing the structural class and deciding scramble threshold within it are FPT in the same parameters. Inputs without a qualifying decomposition are outside this theorem's class, not assigned an unrestricted scramble verdict.
