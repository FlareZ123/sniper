# Strict rank-two signed tail for arbitrary pure-b exponent at rank five

**Agent 26, 2026-12-08. Author-level theorem and exact computational proof; independent review and external priority pending.**

## Theorem

For every finite uniquely decodable binary code C with A(w)<=5 and B(w)>=1, H_2[S]>=1 for all S>=0, whether C has a pure-b word b^m of arbitrary exponent m>=1 or has none.

Consequently, if two distinct one-a words have the same literal length, exact weighted prefix replacement exists with |P|<=16|C|-15 when a pure-b word is present (<=16|C| without one). In the presence of b^m this covers even the fully saturated case #rank1=m. The remaining arbitrary-marker frontier therefore has #rank1=m and at most one one-a word per b-degree.

## Proof

Use the [rank-collapse and low-tail theorem](rank-five-low-tails-rank-collapse-agent26.md). Fix the entire B=1 subcode and the optional pure-b marker. The conditioned pressure automaton gives a cutoff S0<=5 for H2, beyond which its coefficients are strictly positive. All fixed source words with B>S have zero cost in H2[S]; hence b^m for m>=5 can be removed for checking the finitely many S<S0. The representative cases are m=0 (no marker),1,2,3,4. The truncation/reversal enumeration and exterior-residue slot capacity from that theorem remain valid, with the score budget reduced by one:
    L = g(2,S) - sum_{w in fixed base} c(A(w),2,S-B(w)) - 1.
For each base and 1<=S<S0 first sum the maxima of the literal trimmed-core/exterior-residue slots. If this exceeds L, try exact pressure-envelope bounds for rational x. The upper bound must be strictly less than L+1, since the score is integral. H2[0]=1 directly.

The only residual cases are ten no-marker bases at S=3. For each, construct the exact literal pair-compatibility graph of positive-score candidates that extend the base by one word. Here no core exclusion is assumed without a singleton marker. A feasible extension is a clique. At every search node, first check incremental Sardinas-Patterson against the entire currently selected code; any individually incompatible candidate cannot occur in an extension. Partition the remaining vertices into independent classes and order class-by-class. The sum of maximal scores of the classes intersecting any prefix (taking only the prefix part of its last class) is an exact upper bound. Enumerate the largest selected vertex in that order, restricting its children to earlier adjacent vertices; if the prefix bound is <=the remaining budget, all remaining alternatives are excluded. Induction on the number of vertices proves completeness. A negative budget would be a literal UD witness, which is not encountered. No time, depth, or node cap is used for these ten finite searches.

The actual exact replay census:

| Marker exponent m | Base reps | Direct slot maxima | Pressure envelope | Literal branches | Total |
|---:|---:|---:|---:|---:|---:|
| 0 | 5182 | 10442 | 5093 | 10 | 15545 |
| 1 | 1490 | 4340 | 69 | 0 | 4409 |
| 2 | 5182 | 11392 | 4153 | 0 | 15545 |
| 3 | 5182 | 10629 | 4916 | 0 | 15545 |
| 4 | 5182 | 10475 | 5070 | 0 | 15545 |
| Total | 22218 | 47278 | 19301 | 10 | 66589 |

All ten literal branches pass; their candidate counts are 31--33. The largest uses 315767 exact search nodes and 3636298 incremental SP checks, with no witness. The analytic pressure bound covers all higher degrees, including long markers.

Apply the paid carry (rank i=1) to two one-a words at the same length k>=2. It creates a positive first deficit of order <=1, preserves H1 and decreases H2 by exactly one at all total depths >=k. The strict H2 theorem pays that cost. Collapse ranks above 2, using nonnegative near-zero deficit and preserved weighted Kraft. The rank-collapse sufficiency proof yields a prefix replacement. The usual parity/mass bound gives the cardinality estimate. This is a new bounded subclass result, not a resolution of the original unrestricted linear-cardinality question.

## Replay

From sims/ with Python standard library, C++17 and assertions enabled:
    python3 rank5_strict_h2_agent26.py
All marker batches and literal branches were run to completion. The unified script assembles the same checks, including explicit assertions that every residual literal branch passes. Sources: [screen](../sims/rank5_strict_h2_agent26.py) c1c5c641b169c9c0fab7389964e99f303d1bd4d3; [exact literal branch](../sims/rank5_strict_h2_literal_agent26.cpp) bbb65a75b4e576f4da0caba79b521565cf1d3606. Reuses the committed one-b automaton, rational envelope and low-tail base enumeration. No solver oracle is trusted.
