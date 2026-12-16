# Directed high-neighbor count invariant for arbitrary high-vertex components

Agent 11, 5 December 2026; issue #587. **Candidate rigorous computer-assisted companion theorem**, extending the [unique-port theorem](golden-interacting-ports-agent11.md). Independent review and scoped priority pending. No change to the unrestricted 22–27 interval.

## Theorem

Let G be a finite simple graph, and let X be a designated set of vertices. Require each x in X to have total degree at most d and degree within G[X] at most h. Each vertex outside X has total degree at most five. Put A=N(X) minus X and B=V(G) minus (X union A). A vertex of A has total degree at most a and at most c neighbors in X (at least one by definition). A vertex of B with a neighbor in A has total degree at most b and at most t remaining original A-neighbors after deleting any one original neighbor. The following nine rows imply I_G(i*phi) != 0.

| d | h | a | c | b | t |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 2 | 4 | 1 | 4 | 4 |
| 6 | 3 | 3 | 1 | 4 | 2 |
| 6 | 1 | 2 | 2 | 4 | 4 |
| 7 | 2 | 2 | 1 | 4 | 1 |
| 7 | 2 | 2 | 1 | 3 | 3 |
| 7 | 1 | 3 | 1 | 4 | 2 |
| 9 | 1 | 2 | 1 | 4 | 1 |
| 9 | 1 | 2 | 1 | 3 | 3 |
| 10 | 1 | 2 | 1 | 3 | 1 |

Rows with identical (d,h,a,c) may be mixed at the B vertices (their four polygons are identical). Any degree cap can be decreased. A vertex of B not adjacent to A need only satisfy the original degree-five cap.

In particular, at maximum degree six, the degree-six subgraph may contain arbitrary paths and cycles (even all such vertices in one component), if every other vertex adjacent to it has at most one high neighbor and degree at most four, and all second-layer vertices have degree at most four. Alternatively the high subgraph may have maximum degree three under the narrower a=3,b=4,t=2 budgets. A third case permits shared degree-two ports joining two high vertices, concurrently with an arbitrary matching in the high subgraph. These are all-order statements; no bound on number, diameter, girth or separation of exceptional vertices is imposed.

## Proof

Use beta=(sqrt(5)-1)/2, lambda=i*beta and the principal-log deletion recurrence of the [unique-port theorem](golden-interacting-ports-agent11.md). The same irreducible quartic gives equivalence to vanishing at i*phi. Let F(s)=Log(1+i*beta exp(-s)). The exact rational P from the earlier work satisfies F(4P) subset int(P); the new checker also tests Re(1+i*beta exp(-s))>0 on 5P directly.

For each row, four polygons S,R,Q0,Q1 are supplied by the [compressed rational data](../sims/golden_ports_agent11/multi_cert.b64). All constants are positive and in the common 40-normal representation of P. Define T to be the facetwise maximum of P,S,R and Q the facetwise maximum of Q0,Q1; these outer polygons contain all their arguments. The exact checker proves the following (strict) image inclusions on the facetwise outer Minkowski sums:

    F(k Q + (a-1-k) T) subset S   (0<=k<=min(c-1,a-1)),
    F(k Q + (a-1-k) T) subset R   (0<=k<=min(c,a-1)),
    F(k Q0 + (d-1-k) S) subset Q0 (0<=k<=min(h-1,d-1)),
    F(k Q0 + (d-1-k) S) subset Q1 (0<=k<=min(h,d-1)),
    F(k T + (b-1-k) P) subset P   (0<=k<=min(t,b-1)).

Also, for each 0<=k<=min(h,d),

    Re(1+i*beta exp(-s))>0 on k Q0 + (d-k) S.

The last property follows from the same boundary checker with a wide, otherwise immaterial output polygon; its proof of real-part positivity is a prerequisite to log-image acceptance. All polygons contain zero, so fewer children are covered by padding.

Induct on every induced H subset G simultaneously for nonvanishing and message classification whenever a vertex v has some original neighbor absent. The types are:

* v in X: Q0 if at least one original X-neighbor is absent, Q1 otherwise;
* v in A: S if at least one original X-neighbor is absent, R otherwise;
* v in B: P.

First prove nonvanishing for H, from the smaller-H inductive assertions. If H has no X vertex, apply the ordinary degree-five induction using F(4P) and the root 5P test. Otherwise choose a root x in X. Each remaining high child has x absent, so its message is Q0. Each remaining A child has x absent, so its message is S, irrespective of how many other high neighbors it retains. If there are k high children, at most d-k others remain; the certified root property proves nonvanishing. This also handles H having no high-high edges even when G has them.

For the ratio induction, an X vertex missing an original high neighbor has at most h-1 remaining high children; all their logs are Q0 and all other children S. It has at most d-1 total children, giving Q0 by the third inclusion. If it has no missing high neighbor, some low neighbor must be absent and there are at most h high children, giving Q1. An A vertex missing a high neighbor has at most c-1 remaining high children, each in Q0 or Q1 and hence Q, and at most a-1 total children; its remaining low children are in S,R,P, hence T. The first inclusion applies. If it lacks only low neighbors, the high count is at most c and the second inclusion applies. Finally B has no X neighbors. If it has no original A neighbor, ordinary F(4P) suffices; otherwise it has at most b-1 children and k<=t of type A, all in T, giving P. The hypotheses are always measured in the original graph; the child subgraphs are those in the telescoping deletion recurrence, so deleting neighbors earlier in its order only reduces counts. This proves the theorem without assuming different child branches are independent.

## Exact replay and scope

Run with assertions enabled:

    python problems/imaginary-independence-root-minimum/sims/golden_ports_agent11/verify_multi.py

[Checker](../sims/golden_ports_agent11/verify_multi.py) (blob c76fa926f690884d084c419aeaa012bd96c78112) imports the already tested exact rational geometry from verify_ports.py. Data blob f2235fb57d31d6fe94e95875ef611fda446464cb is base64(zlib(JSON)); decompression was checked byte-for-byte against the locally verified JSON. The local complete replay of the uncompressed identical data used 116 image/root tests, 88,653 positive boundary leaves, maximum depth 12, ALL EXACT PASS. The only post-replay code change is decoding the compressed data. It does not depend on floating-point sampling or optimizer feasibility claims.

The proof is distinct from once-subdivision conditions: the high graph may contain arbitrary direct high-high edges subject to its induced-degree cap, and first-layer degree-four ports need not be subdivided edges. It also improves the independent-high port theorem for all listed overlapping parameter rows. The earlier theorem's d=11 independent case remains separate. These are restricted infinite families, not a resolution of the original minimum-order question. No verified-original increment.
