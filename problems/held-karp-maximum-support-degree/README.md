# Exact maximum support degree of Held–Karp vertices

**Status:** complete mathematical resolution candidate of Pritchard's Conjecture 8.7 (2009), with the small-order exception made explicit. Independent reviews and source-priority assessment pending.

For the symmetric subtour polytope on the complete simple graph with n>=3 vertices, the largest support degree among its vertices is exactly 2 for 3<=n<=5, and ceil(n/2) for every n>=6. This resolves the intended all-large-order conjecture; the literal unqualified statement fails only at n=5.

[Full proof](im-results/max-support-degree-agent17.md): a rooted laminar tight-cut basis forces at least m-1 unit edges not incident to a vertex of support degree m. Suppressing degree-two vertices preserves both extremality and the target degree; remaining unit edges are a matching, giving the sharp bound. Even orders use Pritchard's Fibonacci vertices. Odd orders have a new explicit 2t+1 vertex family with denominator t-1, support degree t+1, 2n-3 support edges, and a full-rank binary laminar basis.

[Exact checker](sims/degree.py): 76 even/odd instances through n=81, all degree/mincut/rank checks PASS, exhaustive cuts through n=17. The computation supports but does not replace the all-order proof.

[Source and priority](resources/source.md). This is separate from the [directed Fibonacci lift denominator question](../pritchard-directed-fibonacci-denominators/README.md). No verified-count increment until independent reviews and source-priority assessment.
