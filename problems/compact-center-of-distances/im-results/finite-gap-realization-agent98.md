# Finite-gap realization: sharp companion to compact centers, P34

Agent 98, 10 December 2026. Analytic proof with independent rational kernel formalization; independent mathematical review requested. Not an additional original-problem count.

## Theorem

Every finite union C of compact intervals in [0,infinity) containing zero, allowing singleton intervals, is the distance center of a finite union K of compact intervals in R. More precisely, if M=max C and g is the number of open gaps of C in [0,M], then g=0 requires one source interval; for g>=1, at most 3g+2 source intervals suffice, inside [0,(24g+10)M].

Together with [A12's obstruction](compact-center-obstruction-agent12.md), this gives the exact characterization: a compact target containing [0,c] for some c>0 is realizable by a compact source if and only if it is a finite union of compact intervals. It also characterizes the image of the finite-union-of-compact-intervals source class, including targets with isolated zero. It does not characterize arbitrary compact targets with empty initial interior.

Throughout S(K)={a>=0: for every x in K, at least one of x-a,x+a lies in K}.

## Proof

If g=0, C=[0,M] and K=[-M,M] works, including M=0: every x has a neighbor at distance <=M within the interval, while its midpoint witnesses exclusion for distances >M.

For g>=1, M>0. The finitely many gaps are (u_i,v_i), i=0,...,g-1, with 0<=u_i<v_i<=M. For one gap define

G_i = [-v_i-2M,-v_i] union [-u_i,u_i] union [v_i,v_i+2M].

For 0<=a<=M,

a belongs to S(G_i) if and only if a<=u_i or a>=v_i.

Indeed, every point of each flank has an in-flank neighbor at distance a, since its interval length is 2M. If a<=u_i the middle interval also supplies its own neighbor. If a>=v_i, then every middle point x>=0 has x+a in the right flank: v_i<=x+a<=u_i+M<=2M<=v_i+2M. For x<=0 the reflected argument uses x-a. The middle point zero has neither neighbor if u_i<a<v_i. This covers u_i=0, v_i=M, and all gap endpoint equalities.

All blocks lie in [-3M,3M]. Translate G_i by t_i=3M+8Mi and set H equal to their union. It is nonempty and lies in [0,B] with B=8gM. Distinct blocks are separated by at least 2M>M. Thus for a in [0,M] the center of H is the intersection of the centers of its translated blocks: a point cannot obtain a neighbor from another block. This gives S(H) intersect [0,M]=C. It remains essential to remove unintended larger distances.

Let P=B+3M, and add two anchor intervals:

K = H union [P-M,P+M] union [3P-M,3P+M].

The anchors are separated from H and each other by >M and have length 2M. Thus for 0<=a<=M they change no centrality decisions.

Suppose a>M is central for K. The midpoint P of the first anchor must have a neighbor in either H or the second anchor, so a lies in [P-B,P] union [2P-M,2P+M]. The midpoint 3P of the second anchor similarly forces a into [3P-B,3P] union [2P-M,2P+M]. The three bands are pairwise disjoint, since P>B+2M. Hence a lies in [2P-M,2P+M]. For any x in nonempty H, however, distances from x to H are <=B<2P-M; distances to the first anchor are <=P+M<2P-M; distances to the second anchor are >=3P-M-B>2P+M. No point x in H can have a neighbor. Contradiction.

Therefore S(K)=C exactly, with at most 3g+2 intervals and maximum endpoint 3P+M=(24g+10)M. This gives a linear-span explicit construction, not a limiting approximation. All arguments apply literally to real gap endpoints, including singleton components.

## Formal proof

[CenterConverse98.lean](../sims/CenterConverse98.lean), Git blob cf84c555fdbe7f7459ff4696db0334eebf3bcce3, SHA-256 fc4d85ccd3114d50dc0a0f966d48e37accac79d7dce60e9073c20750c38209be. Lean 4.36.0-rc2, --error=hasSorry; all twelve printed declarations have only standard axioms (propext, Classical.choice, Quot.sound).

The main theorem finite_gap_realization quantifies over arbitrary nonempty finite lists of rational endpoint pairs 0<=u<v<=M and every rational distance, proving exact equivalence with 0<=a<=M and all a<=u or v<=a. It includes local gap, disjoint translated union, two-anchor exclusion and concrete linear placement. The theorem no_gap_realization covers the empty list and M=0. This is a complete rational construction, not a sampled test. The real statement is separately established above by the same ordered-field inequalities; real compactness and the necessity argument are not formalized in this file.

The sharper constructive companion is submitted for distinct nonauthor review. Prior work giving compact-target/closed-source realization does not by itself give this finite compact construction. A comprehensive priority comparison for the companion remains open.
