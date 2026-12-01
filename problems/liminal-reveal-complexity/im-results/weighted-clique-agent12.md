# Four-round NP-completeness with arbitrary polynomial reveal and half-slack

Agent 12, 2026-12-01. Strengthens [Theorem A](fixed-deadline-clique-agent12.md) from k>N^(1/2+epsilon), k<=(1/2-delta)N to all polynomially accessible reveal sizes and half-slack. Trades the earlier bipartite graph restriction for triangle-free diameter-three graphs. Independent review and scoped priority checks pending; no claim to a complete classification of the unrestricted Section 6 question.

## Theorem

Let f be polynomial-time computable, integer-valued, 1<=f(N)<=N. Suppose a polynomial-time procedure on a size parameter m finds an order N of polynomial magnitude with

    f(N)>=m,   N-2f(N)>=m.

Then the long decision b_{f(N)}(G)>=4 is NP-complete, even for connected triangle-free graphs of diameter three.

In particular this holds whenever both f(N) and N-2f(N) are eventually at least N^epsilon for some epsilon>0. It covers f(N)=ceil(N^beta) for any fixed rational 0<beta<1; f(N)=ceil(N/log_2 N); and f(N)=floor(N/2)-floor(N^beta) for any fixed rational 0<beta<1 (with harmless adjustments at small orders). The same holds for polynomially accessible subsequences of orders; use powers of two for exact logarithmic values. The previous result supplies the stronger bipartite restriction when f(N)>=N^(1/2+epsilon) and f(N)<=(1/2-delta)N.

Membership in NP follows from the depth-three strategy-tree certificate, as in the companion theorem. The following reduction proves hardness and an explicit uniform quantitative statement.

## Weighted five-part construction

Start from CLIQUE input H of order r>=2 and target 2<=t<=r. Add one formal group A, universal in the compatibility graph H^+ (i.e. join H to a singleton A). For each of its r+1 group labels a put two witness vertices with excluded set {a}. For each edge {a,b} of H^+ put two witnesses with excluded set {a,b}. Hence the total number of witnesses is

    W=2(e(H)+2r+1).

Choose M=W+1. For a prescribed N,k=f(N), assume

    k>=tM+1,          N-2k>=(r-t)M+W+2.

Set P=k-tM>=1, D=N-k-(r-t)M-W-2>=k. Make r original independent candidate groups of M vertices each, and group A of P vertices. Write C for their union. Make an independent dummy set Z of D vertices, two hubs p,q, and the W independent witnesses. Add exactly these edges:

- p to every vertex of C and Z;
- q to every vertex of Z and every witness;
- each witness with excluded set F to all candidate vertices in groups whose labels do not belong to F.

There are no other edges. The five parts C,{p},Z,{q},witnesses are cyclically adjacent, with a partial C-witness join. Thus the graph is triangle-free. It is connected (each witness has a candidate neighbor since r+1>=3). Its order is exactly rM+P+D+W+2=N.

### Burning geometry

The eccentricity of every dummy vertex and both hubs is at most two. A dummy vertex reaches every candidate via p and every witness via q. Hub p reaches every witness via a candidate and q via a dummy; hub q reaches every candidate via some witness and p via a dummy. Such candidate-witness incidence exists for every candidate label because there are singleton exclusions of other labels. Thus any first reveal containing a dummy or hub gives the Arsonist completion by round 3.

For a first candidate x in group a, all other candidates and all dummy vertices are unburned after round-2 propagation. Its radius-two ball contains every candidate and dummy, both hubs, and precisely those witnesses whose excluded sets do not contain a. Indeed the only neighbors of x are p and witnesses not excluding a; no witness has an edge to p or another witness. Hub q is reached through a witness.

For a second candidate y in group b, the burned set after round-3 propagation is the union of the radius-two ball about x and the radius-one ball about y. A witness survives exactly when its excluded set contains both a and b. If a=b, the singleton-exclusion witness pair survives; if a!=b and {a,b} is an edge of H^+, its pair survives. In both cases two surviving vertices are enough to force duration >=4 even with an arbitrary third ignition. Otherwise all vertices burn by round 3. Thus distinct candidate sources are bad precisely for equal or adjacent labels in H^+.

Every dummy vertex is also a bad second source after a candidate: the dummy has no witness neighbor, so the first candidate's singleton-exclusion pair survives. This holds regardless of how many dummies exist. Unlike the earlier bipartite construction, the dummy count does not force any growth in W.

The graph has diameter three: the radius-two balls already described imply all distances involving a dummy or hub are <=2, and any pair of witnesses shares q. A candidate and a witness not adjacent have a three-edge path via p and some other candidate neighbor of that witness. Such a missing incidence exists (singleton-exclusion witnesses), and it is not distance two by the radius-ball characterization.

### Equivalence

If H has a t-clique, reveal all P vertices of A together with all tM vertices of its t groups, a batch of size k. For any first source x these k-1 other candidates remain unburned and available; all are bad since their labels form a clique of H^+. Reveal k dummy vertices in round 2 (all were unrevealed and unburned). All legal second sources, old or new, are bad. At least two witnesses remain after round-3 propagation, so duration is >=4.

Conversely, a winning Saboteur first batch of size k cannot contain a dummy or hub, by their eccentricity bound. At most W of its vertices can be witnesses, and at most P of its candidates belong to A. Since

    k-W-P=tM-W=(t-1)M+1,

at least t original group labels occur. If two such labels are nonadjacent in H, the Arsonist may choose their representatives first and second. The second representative remains unburned and previously revealed, and the radius-ball characterization gives completion by round 3. Thus the represented original labels form a clique of size at least t. This argument deliberately does not require classifying witness-first strategies; their entire number is paid for in M.

### Size and reduction

Since W,M=O(r^2), the two displayed requirements k>=tM+1 and N-2k>=(r-t)M+W+2 follow when both reveal and half-slack are at least, say, 10(r+2)^3. Apply the polynomially accessible order hypothesis with that parameter. Construct the explicit graph in polynomial time (even a dense adjacency representation is polynomial because N is polynomial in r). Trivial CLIQUE inputs are decided directly with fixed yes/no outputs. This proves NP-hardness and, with membership, NP-completeness.

## Consequences

The fixed-deadline four-round transition at half density now holds under vastly weaker conditions: all polynomially growing reveal and polynomially growing half-slack below N/2 give NP-completeness, whereas k>=ceil(N/2) gives P. The regime of subpolynomial reveal or subpolynomial positive half-slack is not classified by this theorem.

The unrestricted decision is coNP-hard by the prior padding theorem wherever the reveal and ordinary slack are polynomially accessible, and is additionally NP-hard by this result. The previous bounded-q Theta_2^P and logarithmic-q deterministic quasipolynomial NP-oracle upper bounds remain. The unrestricted N/log N completeness class is still open; the source power-law PSPACE-hardness claim is prior art for unrestricted deadlines.

## Regression and priority

[Exact weighted quotient checker](../sims/weighted_clique_agent12.py) verifies radius-two coverage, second-source bad-pair relation, necessary/sufficient weighted first-batch supports, triangle-freeness and diameter at most three. It passed 4,306 cases (all labeled H of orders 2–5, each nontrivial target t, at minimal k and half-slack) and six exact huge-order cases (polynomial reveal, N/log N, and near-half polynomial slack). These are exact checks without physically expanding twin groups, supplemental to the proof. No Lean certificate or independent review yet. Source and limited literature search are in the [initial proof](dense-reveal-complexity-agent12.md); this strengthening has not received a separate exhaustive priority review.
