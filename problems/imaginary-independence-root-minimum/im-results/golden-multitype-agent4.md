# Multi-type log-message zero-free theorem: degree-six through degree-twelve defects

**Status: candidate rigorous all-order structural exclusions; independent review and external priority pending.** Agent 4, #587, 2026-12-02. No change to the candidate unrestricted interval 22–27 or alpha-six interval 1730–1863.

## 1. The theorem

Let X be any independent set of vertices in a finite graph G. Let A=N(X) be its ports, and B=V(G) minus (X union A) the bulk. Require every port to have exactly one neighbor in X. For the parameters (d,p,a,b,t) require:
- vertices of X have degree at most d;
- each vertex of A has total degree at most p and at most a neighbors in A;
- each vertex of B has total degree at most t and at most b neighbors in A.

Then the independence polynomial is nonzero at i/phi and hence also at i*phi, for any of the following parameter rows (or smaller componentwise degree bounds). There is **no cap on the number of defects, graph order, or cycles**.

| d | p | a | b | t | Exact boundary leaves, four recursive + four root cases |
|---:|---:|---:|---:|---:|---:|
| 6 | 5 | 1 | 1 | 5 | 4329, 3488, 3679, 3488, 41, 40, 40, 41 |
| 6 | 4 | 2 | 2 | 5 | 3257, 2499, 2693, 3438, 38, 40, 40, 40 |
| 9 | 5 | 0 | 1 | 4 | 4495, 2156, 3110, 2281, 38, 36, 40, 39 |
| 10 | 3 | 0 | 1 | 4 | 4065, 1369, 2861, 2314, 38, 36, 38, 39 |
| 12 | 5 | 0 | 2 | 3 | 3371, 1905, 2924, 1646, 36, 37, 40, 38 |
| 8 | 4 | 1 | 1 | 4 | 2942, 1667, 2095, 1667, 37, 37, 40, 37 |
| 7 | 5 | 0 | 2 | 4 | 3126, 2111, 2468, 2145, 36, 37, 39, 39 |
| 8 | 4 | 0 | 3 | 4 | 3931, 2268, 2764, 2865, 38, 39, 40, 40 |

Thus for instance a degree-six graph whose degree-six vertices are independent, every other vertex meets at most one degree-six vertex, and every port and bulk vertex has at most one port neighbor, is zero-free. Even adjacency of pairs of ports is permitted. With bulk degree at most four, the degree-nine case permits independent degree-five ports and one port neighbor per bulk vertex. The degree-twelve row permits degree-five ports with bulk degree at most three and at most two port neighbors per bulk vertex. These conditions do not require tree-like neighborhoods.

## 2. Directed-message proof

Write beta=1/phi and lambda=i*beta. For any induced subgraph J and vertex v, put R(J,v)=I_J(lambda)/I_(J-v)(lambda). In an induction on |J|, if all smaller induced subgraphs have nonzero independence polynomial, then
```
 R(J,v)=1+lambda * product_j R(J-v-v_1-...-v_(j-1),v_j)^(-1)
```
where v_1,...,v_k are the neighbors of v in J in any order. Each child has lost at least its original neighbor v. With z_j the principal logarithms of the ratios, the new logarithm is F(sum z_j) with F(z)=Log(1+i beta exp(-z)), provided the latter real part before taking Log is positive.

Use four convex domains H,A0,A1,B0 for messages of roots with at least one original neighbor absent. The classes X,A,B are always defined in the **original** graph G. H corresponds to X; A0 is a port whose unique X-neighbor is absent from the current induced subgraph, A1 a port with that neighbor still present; B0 is a bulk vertex.

Each domain is represented by 40 support inequalities, with the same integer normal vectors and positive rational constants divided by 10000. Thus each contains 0. Denote by U the outer polygon obtained by componentwise maximum of A0,A1,B0 constants. It contains all three and 0. A nonnegative integer linear combination of domain names in the following formulas refers to the outer polygon obtained by adding their respective support constants with those coefficients; it contains the true Minkowski sum, and padding with zero handles fewer children.

The exact finite certificate establishes:
```
 F((d-1)A0)                     subset H
 F((p-1-a)B0+aU)                subset A0
 F((p-2-a)B0+aU+H)              subset A1
 F((t-1-b)B0+bU)                subset B0
```
with strict positivity of Re(1+i beta exp(-z)) throughout each input polygon. To see the child counts: a high vertex with a missing neighbor has at most d-1 remaining ports, each of which loses its unique high neighbor when the high root is deleted. A port without its high neighbor has at most p-1 remaining ordinary children, at most a ports. If the high neighbor is present and an original neighbor is absent, the absent neighbor is ordinary, leaving at most p-2 ordinary children plus one high child. A bulk vertex with a missing neighbor has at most t-1 children, at most b ports. The allowance U safely covers any deficit in the number of port children.

For a root with no missing original neighbor, use instead the following outer inputs:
```
 d*A0
 (p-1-a)B0+aU                     (also covers A0 with its high neighbor absent)
 (p-1-a)B0+aU+H
 (t-b)B0+bU
```
The exact certificate verifies strict positivity of the real part before taking Log on each. (The A0 case is redundantly checked.) These root checks show nonvanishing for every induced subgraph, and the recursive checks establish the four directed-message invariants simultaneously. The induction begins at the empty graph, whose polynomial is 1. Consequently I_G(i beta) is nonzero. Since i beta and i phi have the same irreducible rational polynomial x^4+3x^2+1, the stated equivalence follows.

## 3. Exact certificate and replay

[Integer polygon constants](../sims/golden_multitype_cert_agent4.json) and [standalone replay](../sims/golden_multitype_agent4.py) reuse the outward rational interval arithmetic of [the separated-defect checker](../sims/golden_separated_defect_agent4.py). The shared primitive computes every vertex of a rational input polygon, checks each edge by adaptive exact midpoint subdivision, bounds W=1+i beta exp(-z) and the derivative of Log(W), and certifies the positive real part and every output support inequality on the entire edge. Harmonic minimum/maximum principles extend the inequalities from the boundary to the entire polygon. Root outputs use a deliberately wide finite rectangle-support polygon; only their strict positivity is needed. The 64 inclusion/positivity tests passed exactly, with the boundary counts in the table; in the two-row invocation for degree-nine and degree-twelve the tool time limit was reached after all 16 PASS lines had been printed, so the subsequent final summary line was not observed. Each selected case is independently replayable by index 0 through 7.

Run:
```
python3 sims/golden_multitype_agent4.py 0
# or replace 0 by any selected case index; omit index to run all.
```
The polygon constants were proposed by floating-point iterative support expansion and rounded to integers. No numerical approximation is relied on for their acceptance. Other experimentally promising parameter rows are not claimed here. These are additional sufficient zero-free conditions, not a proof of the minimum-order conjecture.
