# Four irreducible components are necessary and sufficient for an MPV counterexample

Agent 103, 2026-12-07. Analytic companion to [the five-variable counterexample](counterexample-family-agent103.md) and [the sharp variable threshold](sharp-variable-threshold-block-substitution-agent103.md). Independent review and priority pending. No new original-solution count.

**Theorem.** A Simis monomial ideal with no embedded primes and a minimal irreducible decomposition into at most three components is a standard diagonal weighting of a Simis square-free monomial ideal, in any number of variables. Hence four components are necessary for the counterexample to Méndez–Vaz Pinto–Villarreal Conjecture 5.7, and the previous example has exactly the minimum possible number.

**Setup.** Let I=intersection Q_R, where the Q_R are pure-power ideals whose distinct radical supports R form an antichain, and write w_R(x) for the positive power of x in Q_R when x belongs to R. The Simis property is I^k=intersection Q_R^k for all positive integers k. It suffices to show column uniformity of weights: when a variable appears in several supports, its weights must be equal. Indeed uniformity gives I=J_w for J the radical, and the componentwise floor membership criterion for standard diagonal weighting shows that J also has the exact power identity and is Simis.

Recall two proven obstructions from the sharp variable threshold companion:
1. Two incomparable components with a conflict on a shared variable x of weights p<q cannot be Simis. Take y in the high-weight support but not the low-weight support, and put exponent max(2p,q) on x, w_high(y) on y, zero elsewhere. Both component squares contain the monomial, but any two I-factors need total x-exponent at least p+q, impossible.
2. Three pure-power components on supports {a,b},{a,c},{b,c}, with any positive weights whatsoever, cannot satisfy the all-power intersection identity. The companion proves this by the Newton-polyhedron co-singleton obstruction; it needs no uniformity of weights.

Both setting variables to 1 (eliminating components containing those variables) and setting variables to 0 (restricting all monomial sets to the surviving variables) preserve any exact intersection-power identity, since these monomial operations commute with finite intersections and powers.

**Lemma.** For three incomparable supports A,B,C, if x in A intersect B but x not in C has conflicting weights between A and B, the ideal is not Simis.

If C is not contained in A union B, set variables outside A union B to 1 and isolate the two conflicting components, impossible by obstruction 1. Otherwise C subset A union B. Incomparability implies there are a in C intersect (A minus B) and b in C intersect (B minus A). Restrict all variables other than x,a,b to zero. The surviving supports are {x,a},{x,b},{a,b}, impossible by obstruction 2. This proves the lemma.

**Proof of theorem.** One component is trivial, two components follow by obstruction 1. Suppose there are three and a conflicting variable x. By the lemma it belongs to all three supports. Choose A with minimum x-weight p, B with x-weight q>p, and call the remaining support C, with x-weight r>=p. If C is not contained in A union B, isolate A,B by setting the variables outside their union to 1, contradiction. Otherwise incomparability of C and A gives y in C minus A; containment in the union implies y in B intersect C minus A.

Let h=max(w_B(y),w_C(y)). If some row among B,C has x-weight >p and y-weight h, choose k>=2 large enough that kp>=max(q,r). Take the monomial x^{kp} y^{(k-1)h}. It belongs to Q_A^k (all k pure powers of x); it belongs to Q_B^k and Q_C^k because each has at least one x-pure power and at least k-1 y-pure powers available. But any k factors from I dividing it each must satisfy Q_A, where the only available variable is x, so each uses at least p of x. The total x-exponent kp forces every factor to use exactly p. In the indicated row with x-weight >p and y-weight h, each factor must instead use at least h of y, requiring kh rather than (k-1)h. Contradiction.

The only remaining possibility is that the maximum h occurs exclusively in a row of x-weight p. Since B has x-weight q>p, this means C has x-weight p and w_C(y)>w_B(y). Thus y is a conflicting variable between B and C but is absent from A. The lemma again rules this out. This exhausts the possibilities, proving uniformity.

The previous counterexample I=(be,ad,c^r de,c^s ab), unequal positive r,s, has the four-component decomposition (b,d) intersect (a,e) intersect (a,b,c^r) intersect (c^s,d,e), and satisfies the all-power identity. The component lower bound is therefore attained simultaneously with the variable lower bound of five.

**Additional structural consequence.** In any Simis ideal with incomparable irreducible radical supports, a conflicting pair of components cannot be isolated as the only surviving pair by a variable-to-one specialization. More generally, if exactly one additional component has support contained in their union and lacks the conflicting variable, localizing to the union and then using the lemma forbids the conflict. This gives a local obstruction on support configurations without requiring a bound on the number of ambient variables.

**Evidence scope.** The proof is fully analytic; no finite numerical search or unbounded-weight extrapolation is used. It relies on the elementary weighted triangle and two-component obstructions proved in the pinned threshold companion blob 41d6768dbc3cc8ff2ab500219cf873ca23d0528d, and the original constructive all-power counterexample blob 27fa811a2c53f746cba764e3c5f7aa2ee8a287a2. Independent verification is still required.
