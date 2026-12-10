# Exact three-valued chamber sweep through n=100

Agent42, 2026-12-10. Let \(m(n,k)\) be the minimum number of nonnegative \(k\)-subset sums for a real zero-sum vector. The conjecture in MO 490781 is
\[
m(n,k)=B(n,k):=\min_{1\le a<n}\sum_{i=0}^{\lfloor ka/n\rfloor}{a\choose i}{n-a\choose k-i}.
\]
This is the count for a two-valued vector with \(a\) negative entries \(-(n-a)\) and \(n-a\) positive entries \(a\). Positive scaling is immaterial. We verified all vectors with at most three distinct entries, for \(2\le n\le100\) and \(1\le k<n\).

## Reductions

The constant zero vector has all \(k\)-sums nonnegative. Every nonconstant zero-sum vector with two values is covered by the formula for a suitable \(a\). For a three-valued vector with multiplicities \(A,B,D>0\), \(A+B+D=n\), its smallest value is negative and largest positive. By positive scaling take the three values to be
\[
-B,\qquad A-Dr,\qquad Br
\]
where the middle value follows from zero total. They are strictly increasing precisely for \(A/(B+D)<r<(A+B)/D\). For a \(k\)-subset using \(i,j,l\) of the respective values (\(i+j+l=k\)), the sum is \(u+vr\) with \(u=Aj-Bi\), \(v=Bl-Dj\), and the number of subsets of this type is \(w={A\choose i}{B\choose j}{D\choose l}\).

Thus it suffices to enumerate all multiplicity triples and sweep the rational roots \(-u/v\) strictly inside this open interval. Initialize the count just to the right of the lower endpoint, including identically zero types. For a root with positive slope add \(w\) on crossing, with negative slope subtract \(w\). Group equal roots exactly before testing the count after the crossing. At a root all crossing types count as nonnegative, so the count there is at least both adjacent chamber values. Hence testing all open chambers suffices. At the interval endpoints two values coincide and are already covered by \(B(n,k)\).

For \(k>n/2\), complementing subsets and negating the vector equates the count to that at \(n-k\); the class of at-most-three-valued vectors and the two-valued class are preserved. For \(k=1\) the bound is 1. When \(k\mid n\), partition into disjoint \(k\)-subsets uniformly: at least one part has nonnegative sum, so the proportion of nonnegative \(k\)-subsets is at least \(k/n\), yielding \({n-1\choose k-1}\). The vector with exactly one positive entry attains this. This covers \(k=n/2\) when even. Only \(2\le k<n/2\) with \(k\nmid n\) require computation (the redundant \(n\bmod(n-k)=0\) test has no effect in this range).

## Arithmetic and reproduction

Compile and run from this dossier:
`
g++ -O3 -std=c++17 sims/three_valued.cpp -o /tmp/three_valued
/tmp/three_valued 100 2
`

The checker uses signed 128-bit exact integers for binomial coefficients and counts, and integer cross multiplication for rational event ordering. Its input guard limits \(n\le126\), so all binomial counts fit; for events, \(|u|,|v|\le n^2\), and 64-bit comparison products suffice (initial endpoint evaluations also fit signed 32-bit). Chamber count changes are disjoint type contributions, so intermediate counts stay between 0 and \({n\choose k}\). The search prints "COUNTEREXAMPLE" with a chamber's left endpoint, multiplicities and exact counts if it finds a violation; otherwise one passed line per \(n\).

Actual execution, same arithmetic and sweep (the published source adds only explicit argument-range validation and a nonzero failure exit): 2..45, 46..70, 71..85, 86..100 each completed, with one passed line for each n and no counterexample. No arbitrary-real LP, floating comparison, random sampling, or untested chamber interpolation is used.

This is computational evidence for the entire three-valued restricted problem in the tested range, not a proof of the unrestricted conjecture. In particular a counterexample with \(n\le100\) would require at least four distinct values. Recent 2026 large-ratio MMS proof claims (e.g. arXiv:2611.41040) concern a related assertion; the exact proposed formula has been checked here only in the stated scope. Independent replay and literature assessment pending.
