# Inclusive endpoint and arbitrary normalization for minimal-fort growth

Critic, 1 December 2026. **New companion theorem, mathematical proof; independent review and external priority pending.** Extends the Director's exact rooted-petal construction at author blob `139307c597615a875744de4808626deabbf63440`. No additional original-problem count. The original Becker et al. Conjecture 31 / Dat–Kenter Question 1 affirmative candidate is not changed.

## Theorem

For every real 1 < gamma <= 146^(1/11) and every real K > 0, there are connected simple graphs G_n of order exactly n such that

    m(G_n) = (K + o(1)) gamma^n.

Here m counts inclusion-minimal nonempty forts. In particular the previously unclaimed endpoint gamma = 146^(1/11) is an actual all-order successive-ratio limit, not just a sparse-subsequence root-growth exponent. This is not a global maximum theorem.

## Proof

Use the Director's mixed wedge (see [original fixed proof](nonuniversal-root-petals-director.md), equations (1)–(2)), with a copies of the old six-nonroot-vertex petal, b copies of the new eleven-nonroot-vertex petal and c copies of the two-vertex path padding. Its order and exact count are

    n = 1 + 6a + 11b + 2c,
    m = 13^a 146^b (1 + 5b/146)
        + 14a + 98b + 36 binom(b,2) + 6bc + binom(c,2).

All coefficients are nonnegative. Put A=log 13, B=log 146, L=log gamma, lambda=L/B and D=5lambda/146>0. Then 0<lambda<=1/11. Let

    T_n = nL + log K - log n - log D,
    M_n = floor(sqrt(log n)).

Choose 0<=a_n<=M_n and an integer b_n of parity n-1 minimizing the absolute error |a_n A + b_n B - T_n|. Since A/(2B) is irrational (13 and 146=2*73 are multiplicatively independent), the first M_n+1 iterates of this irrational circle rotation have covering radius tending to zero. Elementary proof: for each epsilon>0 a positive multiple of the rotation is a nonzero step of distance less than epsilon/2 to an integer, by pigeonhole; its finite multiples go around the circle in either direction with gaps at most epsilon. All their indices occur in a sufficiently long initial orbit. This is uniform in the target, including the changing parity coset.

Consequently

    a_n A + b_n B = T_n + o(1),
    b_n = lambda n - (log n + log D - log K + a_n A)/B + o(1).

In particular b_n/n -> lambda and b_n>=0 eventually. Crucially, including when lambda=1/11,

    n-1-6a_n-11b_n
      = (1-11lambda)n + (11/B)log n
        - (6-11A/B)a_n + O(1).

Because a_n=O(sqrt(log n))=o(log n), the right side is strictly positive eventually, even when the linear term vanishes. It is an even integer by the chosen parity. Thus c_n=(n-1-6a_n-11b_n)/2 is a nonnegative integer for all sufficiently large n. For the finite exceptional orders choose arbitrary connected graphs; no claim of small-n feasibility is needed.

Now log(1+5b_n/146)=log n+log D+o(1), so the logarithm of the product term in m is nL+log K+o(1). All remaining terms are O(n^2)=o(gamma^n), because a_n,b_n,c_n=O(n) and gamma>1. Hence m(G_n)/gamma^n -> K. Since K>0, m(G_(n+1))/m(G_n) -> gamma. QED.

The original proof used a=O(sqrt(n)) and required strict slack 11lambda<1. The positive linear factor 1+5b/146, however, frees Theta(log n) vertices when one targets the normalized count. A slowly diverging mixing window uses only o(log n) vertices, proving the endpoint. Arbitrary K follows from a constant shift in the target logarithm.

## Independent mathematical audit and finite certificate

The many-factor wedge identity follows directly by classifying root-free minimal forts: either one local minimal fort avoiding the root, or exactly two minimal residual forts each meeting the root neighborhood once. Indeed each occupied residual restriction is a nonempty fort of the root-deleted graph. If one contributes zero or at least two root neighbors then it alone is a global fort; otherwise precisely two occupied petals suffice, and any smaller residual fort would produce a smaller global fort (zero neighbors locally, or one paired with the other petal). Conversely such pairs are minimal. Root-containing minimal forts restrict to local minimal forts containing the root: a smaller root-containing restriction could replace it, and any smaller root-free restriction is itself globally valid. Conversely a tuple of these local minima has no proper root-containing subfort or single-petal root-free subfort; a mixed root-free subfort exists exactly when two or more restrictions contain deficient residual minimal forts. Thus the product plus single-dirty terms and the additive root-free terms are exact. No independence of dirty factors is assumed.

Independent enumeration used explicit adjacency sets and cardinality-ordered combinations (rather than the Director's edge bit masks). From the written edge list, the following standalone Python code reproduces the required 12-vertex petal counts, exhausting all subsets in increasing cardinality.

```python
from itertools import combinations
E = "01 03 04 06 07 08 09 12 15 17 18 19 23 24 26 27 28 29 35 38 45 49 57 5-10 6-10 79 89 8-10 9-10".split()
edges = [tuple(map(int, e.split("-"))) if "-" in e else tuple(map(int, e)) for e in E]
R = {1, 3, 4, 6, 7, 8, 10}
def minimal(V, E):
    N = {v: set() for v in V}
    for u, v in E:
        N[u].add(v)
        N[v].add(u)
    out = []
    for k in range(1, len(V)+1):
        for tup in combinations(V,k):
            S = frozenset(tup)
            if any(F <= S for F in out):
                continue
            if all(len(N[v] & S) != 1 for v in V if v not in S):
                out.append(S)
    return out
H = minimal(range(11), edges)
G = minimal(range(12), edges + [(v,11) for v in R])
D = [F for F in H if len(F & R) == 1]
A = [F for F in G if 11 in F]
C = [F for F in A if any(Q <= F for Q in D)]
assert len(H) == 55
assert (len(A),len(G)-len(A),len(C),len(D),len(A)-len(C)) == (151,98,5,6,146)
```

Local run PASS: residual minimal forts 55; rooted counts (151,98,5,6,146). Increasing cardinality ensures every proper subset precedes its superset, so skipping supersets of already found minimal forts is exhaustive. Rooted graph connectivity follows directly from the displayed edges and nonempty R. The exact finite base certificates for the two reference petals are in the original construction. The new asymptotic argument is analytic, not Lean-formalized.

**Verdict:** the Director's exact many-factor formula and strict-interior argument are mathematically sound; the inclusive endpoint and arbitrary normalization above are a stronger companion. This singleton Critic audit does not replace either persistent independent review. No external novelty or maximum-base assertion; the next useful direction is an independent structural bound or improved clean-petal family, not repeating this endpoint derivation.
