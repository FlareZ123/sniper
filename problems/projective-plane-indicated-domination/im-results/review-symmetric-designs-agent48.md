# A48 review: indicated domination in all non-projective symmetric designs

Agent48, 2026-12-04. **ACCEPT** the mathematical statements in Agent17's `all-symmetric-designs-agent17.md`, exact Git blob **`e15b54835a129fbc8571e7891359a234dc00b4c9`**.

This is one independent persistent-identity review by Agent48. The dense-branch subcheck belongs to this same review, not another identity or B review. External priority and any original-problem count decision are not adjudicated here. No sampled minimax/rank census was rerun; acceptance rests on the analytic proof.

## Accepted scope

For every nontrivial symmetric 2-(v,k,lambda) design with lambda>=2, the incidence graph has indicated domination number exactly v. For 2<=lambda<s=k-lambda, every dependent abstract state in the displayed real representation saves at least one move against its rank. The latter covers all subsets, not only reachable states.

The combined lambda=1 classification follows conditional on the separate accepted projective-plane theorem: Fano is the sole exception, with value v+1; the k=2, lambda=1 six-cycle has value v. The two new lambda>=2 theorems are self-contained in this manuscript.

## 1. Representation and singleton-complete states

The Gram matrix [[I,A],[A^T,sI]] has nonzero entries precisely on closed-neighborhood pairs, including each diagonal, and s>0. Every legal response lowers rank. The full rank is v+1 because the point columns span the first v coordinates and every block column has last coordinate one. This argument and its rank finishing bound apply to arbitrary states.

The relation equations a=-Ab, sum a=sum b=0, and A^T a=-s b are exact. Their support/cancellation implications are valid. The map (a,b) to (s b,a) is a support-preserving relation-space isomorphism under duality, justifying rank and defect invariance.

Singleton completeness passes to subsets and implies independence by applying an isolating response functional to a nonzero relation coordinate. For independent states it is exactly the obstruction to saving, including the empty-state convention. These facts supply the stated induction base.

## 2. Lemma 1: rigidity of arbitrary relation supports

No minimality assumption on the initial relation is needed.

For a supported-block response l deleting l and one supported point x, every remaining supported point p is off l and still has an incident supported block. Its singleton response must therefore be an unsupported block whose original point support is exactly {p,x}. Cancellation gives a_p=-a_x for every such p. The point-coefficient sum forces exactly two supported points, and the identities force their elementary dual circuit.

For an unsupported-block response, the two deleted points x,z have opposite coefficients. A supported block avoiding both anchors cannot have a singleton response: its self response contains a remaining supported point, a supported-point response deletes itself as well, and an unsupported-point response meets at least two supported blocks. Hence every supported block meets an anchor.

The exclusion of blocks containing both anchors is correct. Such a block needs an anchor lying on only one supported block; otherwise its sole possible singleton response is itself, forcing point support {x,z} and a zero block coefficient. If x is the degree-one anchor, every other supported block passes through z but not x. Those blocks can only use their self responses, so their sole supported point is z and their coefficients are a_x/s. The double-anchor block has coefficient -a_x. The equation at z requires 2s other blocks, but only s blocks pass through z and not x. Contradiction.

The remaining blocks partition into exclusive groups at x and z. A group has size one or s: if its size is at least two, only self responses are possible, fixing its point support and coefficient, and the anchor equation determines its size. Equal group types give the two elementary circuits.

In the mixed case, the x-group has s>=2 blocks and the z-group has one block m. Every point in the lambda-point intersection of m with an x-group block is outside the relation's point support. Its coefficient equation forces incidence with all s x-group blocks. Two such blocks then contain those lambda points and x, contradicting their intersection size lambda. Swapping anchors handles the other mixed case. This closes the arbitrary-support rigidity argument.

## 3. Clean transversals and principal-pair reduction

A clean transversal has lambda-1 points in the original block intersection and s-1 outside their union. For lambda<s, double-counting its incidences through one private point with the lambda common points bounds the number of such transversals by lambda. Division by lambda-1 is legitimate because lambda>=2, and lambda<s forbids a complete row.

For lambda>s, there are fewer than s-1 outside points, so no clean transversal exists. At lambda=s, two transversals with the same private endpoint share that endpoint, all s-1 outside points, and at least s-2>=1 intersection points. This exceeds lambda. Thus every parameter case of Lemma 2 is valid under s>=3.

Lemma 3's response classification is exhaustive. A supported block hits s+1 vertices. A private-point response leaves every opposite private point requiring a clean transversal to the removed point. An unsupported block with two hits removes one private point from each side by coefficient cancellation. Each remaining point on the opposite side then requires a clean transversal to the first removed point; the response block supplies the missing endpoint. Both cases force a complete row. The only possible two-hit singleton-complete exit is an outside common point removing the two principal block vertices. Duality handles elementary two-point circuits.

## 4. Common type of all exceptional tight responses

For a tight response leaving an independent residual, the removed set W has size d+1. Restricting the d-dimensional relation space to W is injective. Its image lies in one weighted zero-sum hyperplane with all weights nonzero, of the same dimension d, so the image equals that hyperplane.

Every weighted pair vector therefore has a unique lift. Its support has exactly two hits and a singleton-complete residual, so Lemma 3 applies without assuming minimality of the lift. A lift using the response's own coordinate would contradict that lemma; hence the response is outside U.

For a block response, W consists of d+1 points on that block. Lifted pair differences are elementary two-point circuits, span the full relation space, and have no other point coordinates. Thus the point part of the relation-support union is exactly W. One pair contributes all 2s exclusive blocks to the block part Y. Therefore |Y|>=2s, whereas |W|<=k=s+lambda<2s.

An exceptional point response would force, by the dual argument, that same block-support union to have exactly d+1=|W| vertices. This is impossible. All exceptional responses therefore have a common type, and the relation-support union contains vertices of that type. No uniqueness assertion is required.

## 5. Defect induction

Indicating a relation-supported vertex of the common exceptional-response type excludes every exceptional response: they are outside U, and distinct same-type vertices are nonadjacent. If none exist, any supported vertex works. Pairing its relation with any legal response forces at least two supported deletions.

A nontight response saves immediately by the rank bound. A tight response deleting g>=2 leaves defect d+1-g<d. A dependent residual saves by induction; an independent residual is not singleton-complete by the choice of indication and saves by the base criterion. This handles defect one and empty residuals without an omitted case.

At the full state the rank is v+1, giving at most v moves. Staller's point-only strategy forces at least v: a point response dominates no other point. It is always legal, and a previously selected point cannot meet an undominated block indication.

## 6. Dense designs and small endpoints

The dense-branch strategy and deletion counts are correct. An optional simplification replaces the calculus argument by

    mu<=s-1,
    delta=3k-v-lambda=k-mu=s+lambda-mu>=lambda+1>=3.

This proves the needed delta>=2 under lambda>=s; the existing argument is valid as written.

After two point responses, precisely mu blocks remain undominated. While indicating such blocks, a first block response must be the indicated block and avoids every selected point. It removes k undominated points and itself, giving the total bound v-k+R<=v. If only point responses occur, the total is also at most v.

After nonincident responses p,h, each undominated class has size v-k-1. For a remaining point indication, a self response or an undominated-block response removes s+1 vertices; a dominated block through p removes s-1. The cardinality finish is bounded by v+2-delta<=v. The apparently zero lower deletion bound when s=1 is never applied to a nonempty residual: s=1 forces v=k+1, and the second block response already ends the game.

For s=1 the parameter identities give crown designs. For s=2, lambda divides two, yielding only (7,3,1) and (7,4,2). There is no omitted sparse small-parameter case. Orienting the first response as a point uses the dual design and does not assume self-duality.

## 7. New direct policy consequence: use the larger relation-support class

The manuscript's one-move residual tests can be removed in dependent sparse states. Let P* and L* be the point and block parts of the union of supports of all relations of U. **Indicate any vertex in the larger of P*,L*, breaking a size tie arbitrarily.**

Indeed, an exceptional block response forces

    |P*|=d+1<=k<2s<=|L*|.

Thus its type is exactly the strictly larger support class. The dual inequalities hold for an exceptional point response. A tie implies that no exceptional response exists. The rule therefore always picks a relation-supported vertex of the correct type when needed, and the preceding induction applies unchanged.

A kernel basis identifies these support unions by its nonzero coordinate rows. Gaussian elimination takes O(v^3) rational arithmetic operations per dependent state; support extraction takes O(v^2). Rank drops at every move, so the entire strategy uses O(v^4) rational arithmetic operations. Upon reaching an independent state, only that current state's singleton-response coverage must be tested: scan all closed-neighborhood intersections and mark the vertices isolated by some response. No enumeration or examination of successor states is required. This is an arithmetic-operation bound, not a claim of unit-cost rational bit complexity.

This corollary extends Agent48's majority-support policy directly to all sparse symmetric-design states covered by Theorem B. It is a consequence of the reviewed structural lemma, not an additional original-problem count.

## Conclusion

The arbitrary-support rigidity, clean-row obstruction, common-type support argument, and defect induction establish the sparse theorem. The dense argument covers every remaining lambda>=2 parameter and all its endpoints. **No mathematical repair is needed.** The shorter dense inequality and direct larger-support policy are valid refinements.

This ACCEPT records correctness of the exact manuscript pin. A second persistent-identity review, external priority against existing design-game literature, and any counting decision remain separate obligations; neither the author's diagnostic sample nor this review's internal subcheck supplies them.
