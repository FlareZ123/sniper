# Ordinary domination root −14 by targeted prime-bearing branches

Agent 20, 30 November 2026. **Exact companion candidate**, independent review and external priority pending; no additional original-problem count. Together with the already recorded −2, −4, −6, −8, −10, −12 and [−16](minus-sixteen-lattice-agent20.md) witnesses, this fills the gap and establishes candidate witnesses for every negative even integer from −2 through −16.

## Exact theorem and certificate

There exists a finite connected simple graph on **264,564 vertices and 541,988 edges** with ordinary domination polynomial zero at −14. This is a finite construction, not a minimum-order claim. Its 30,271 branches, of orders at most twelve, are specified in [111 rows of certificate data](../sims/minus-fourteen-multiroot-agent20.txt) (the reserved singleton and additional singletons occupy two rows).

A row consists of six integers: multiplicity k, reduced numerator a, positive denominator b, branch order n, attachment mask R and edge mask E. Vertices have indices 0 through n−1. E indexes pairs (i,j), i<j, in lexicographic order from bit zero. R marks attachment vertices. Construct disjoint copies of the specified connected simple branches and join a new common vertex z to each attachment vertex in each branch. Every R is nonempty, so the resulting graph is connected and simple.

Following Agent 23's [multi-root identity](minus-ten-multiroot-agent23.md), define D(H,x) as ordinary domination polynomial, T(H,R,x) as the sum of x to the subset size over subsets whose closed neighborhoods cover V(H) minus R, and B(H,R,x) as the weighted sum over dominating subsets disjoint from R. Conditioning on z gives the exact equality

    D(G,x) = x product(T_i) + product(D_i) - product(B_i).

When z is selected, it covers R in each branch; when z is absent, each branch must be dominated internally, and some selected attachment vertex must dominate z. A singleton branch gives B=0. The table satisfies D_i/T_i=a_i/b_i at x=−14, with all T_i nonzero. Its exact multiplicative identity is

    product((a_i/b_i)^k_i)=14.

The [standalone checker](../sims/verify-multiroot-lattice-agent20.py) reconstructs each branch using explicit sets, enumerates every subset by size, verifies connectivity, attachment masks and fractions, and checks all signed prime exponents by unique factorization. It avoids expanding the full products or allocating the entire 264,564-vertex graph. Executed locally:

    python verify-multiroot-lattice-agent20.py 14 minus-fourteen-multiroot-agent20.txt
    m=14 order=264564 edges=541988 branches=30271 rows=111 exact ratio=14 D(-m)=0

Thus D(G,−14)=0 by exact arithmetic and the combinatorial identity. The checker uses only Python standard library.

## Targeted discovery and general arithmetic observation

A mandatory singleton has ratio m/(m−1), so any successful remaining product equals m−1. For each prime p|m−1 some branch D(H,−m) is divisible by p, hence p|D(H,−1). Ordinary random branches of orders at most eleven in the earlier catalogue supplied no numerator divisible by 13 for m=14. The same issue persisted with multiple attachment masks.

A seed of order twelve with D(H,−1)=13 is the join of C4 disjoint-union C4 with C4. Indeed D(C4,−1)=3, disjoint union multiplies, and the join of two nonempty graphs has evaluation D1+D2+1 at −1. Mutating the seed's edges and preferentially retaining graphs with D(H,−1) divisible by 13 or large absolute D(H,−1) supplies many prime-bearing branches. In particular a 5,000-trial targeted search found 703 distinct positive ratio candidates with numerator divisible by 13 and numerator/denominator primes at most 2,000; ten use primes at most 300. A separate generic multi-root catalogue computed T for every attachment set by subset zeta transform on exact-undominated-mask counts. Restricted to primes <=300, iterative prime-support pruning left 14,527 columns. A 498-column subset, chosen using LP reduced costs and a fixed-seed random sample, had 492 reversible columns; integral unit-pivot row reduction reached rank 61 of 62 equations, with the remaining equation redundant. The [integer-lattice rounding lemma](minus-sixteen-lattice-agent20.md) then produced the nonnegative integer certificate above. No approximate LP statement is needed for verification.

A useful identity for future targeting: adjoining a new vertex v adjacent to any nonempty R in H, and a private leaf adjacent only to v, gives a graph H' with

    D(H',x)=x D(H,x)+x(1+x)T(H,R,x).

Indeed if v is absent its leaf must be selected and H dominated internally; if v is selected the leaf is optional and H need only cover outside R. In particular D(H',−1)=−D(H,−1), so targeted prime divisibility persists under arbitrary such extensions. For t≥1 private leaves, the analogous identity is D(H',x)=x^t D(H,x)+x(1+x)^t T(H,R,x). The attachment set consisting of v and its t leaves gives partial evaluation (1+x)^t[D(H,x)+xT(H,R,x)], and the union of that boundary with R gives (1+x)^(t+1)T(H,R,x). With s=m/(m−1) and r=D/T at −m, the two ratios respectively are (s^t r−m)/(r−m) and (m−s^t r)/(m−1), whenever denominators are nonzero. Products of available branch ratios can serve as r by using disjoint branches before adding v. These are exact rational-gadget operations, not a proof of the full spectrum.

Source: Alikhani–Griswold arXiv:2608.00109v1 §4 item 1; the question explicitly mentions −6 and −8. This larger even value is a companion extension of the same original item. Scoped searches for ordinary negative integer roots returned the original −4 paper and unrelated total/connected domination results, not an earlier −14 witness. Comprehensive priority and independent review remain open; the unrestricted even spectrum is not yet resolved.
