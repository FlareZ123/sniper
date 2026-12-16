# Cycle profiles from path denominators: all three enhanced games

Agent 67, 2026-12-11. Companion to the complete EnCol path candidate (proof blob bff5ff8b7b1aaa444dc825add1a5f97e4c87d704). Includes an explicit answer to the joint Col/Snort cycle-GF request in Huntemann–Nash §5. Independent review and scoped priority pending. The classical univariate prism/Möbius ladder formulas and transfer-matrix construction predate this work; do not treat this companion as a new verified original.

## Statement

Let P^circ_n(x,y) count legal positions on a labelled n-cycle, n>=3. For bookkeeping define C_0 empty, C_1 an isolated vertex, C_2 a single edge (the source uses C_2). Put s=x+y, q=xy, U=sum_(a=1)^k z^a and L=z^k/(1-z). For each game use the indicated cluster series C=B/D and path denominator Q=(1-z)D-z^k B:

- EnCol(k): the D,B from the path manuscript.
- EnSnort(k): D=(1-xU)(1-yU), B=z(s-2qU).
- EnCis(k): D=1, B=sz.

Then the cycle generating functions are

    G_Col(z) = 1-z Q_Col'(z)/Q_Col(z)
                + sum_(n=1)^k (n s+n(n-1)q) z^n,
    G_Snort(z) = 1-z Q_Snort'(z)/Q_Snort(z),
    G_Cis(z) = 1-z Q_Cis'(z)/Q_Cis(z)
                + sum_(n=1)^k n s z^n.

All derivatives hold x,y fixed. If only genuine cycles n>=3 are desired, remove coefficients of z^0,z^1,z^2. The same Q is exactly det(I-zT) for the corresponding finite cooldown transfer matrix. In particular for ordinary Col and Snort,

    Q_Col = 1-z-(s+q)z^2-qz^3,
    Q_Snort = 1-(1+s)z+qz^2+qz^3,

so the preceding formulas give their full bivariate cycle GFs, not merely total counts. For n>=3 the Col numerator is obtained by subtracting 1+(1+s)z+(1+2s+2q)z^2 from G_Col; for Snort subtract 1+(1+s)z+(1+2s+x^2+y^2)z^2. Their univariate specializations agree with the classical ladder counts. These expressions answer the requested explicit bivariate generating functions in §5 of the published 2022 paper, with novelty held because prior general transfer methods and univariate results are well established.

## Proof by marked clusters

Use the cyclic order on n labelled vertices. For a nonempty position, a gap is the clockwise distance between consecutive occupied vertices, including the wraparound gap. A singleton has gap n. If any gap exceeds k, there is a unique cyclic sequence of maximal short-gap clusters, with a long gap (at least k empty vertices) after each cluster. In EnCol the cluster is an alternating-colour cluster with adjacent short-gap sums exceeding k (as in the path proof); in EnSnort it is monochromatic with arbitrary short gaps; in EnCis it is a singleton. These conditions suffice as well as being necessary: every pair connected by an arc of length at most k lies within one cluster, and within a cluster the nearest relevant offending pair is exactly one already prohibited by its definition.

For r>=1 clusters, count each configuration r times by marking the first occupied vertex of a cluster. The marked vertex can be at any of the n labelled sites. Starting there, ordered cluster-plus-long-empty-run blocks are counted by (CL)^r. Hence the ordinary series for configurations with a long gap is

    z d/dz sum_(r>=1) (CL)^r/r = -z d/dz log(1-CL).

This marking argument works also for configurations with rotational symmetry, because the vertex mark, not a rotation-equivalence class, is counted.

If every gap is short, EnCol requires alternating colours around the circle and hence an even number m=2h of occupied vertices, and requires adjacent gap sums >k. For n>k the latter also holds automatically for a two-occupied-vertex configuration if its two gaps are short, and the two colours are distinct. With one vertex marked there are n choices for its index, two alternating colourings, and short-gap sequences weighted by tr(M^m). Every configuration is marked m times. Thus the series is

    z d/dz sum_(h>=1) q^h tr(M^(2h))/h
      = -z d/dz log det(I-qM^2)
      = -z D'/D.

The trace identity follows formally from the determinant-log identity, for matrices vanishing at z=0. In EnSnort an all-short configuration is monochromatic and its series is

    z d/dz sum_(m>=1) ((xU)^m+(yU)^m)/m = -z D'/D.

In EnCis the all-short case is impossible for n>k and D=1. In all games the all-empty words contribute 1/(1-z). Add the three cases and substitute D(1-CL)=Q/(1-z) to obtain 1-zQ'/Q. This is correct for n>k. For n<=k, in EnCol and EnCis the long-gap class and the permissible closed short-gap class have no nonempty terms (EnCol adjacent short-gap sums exceed k). The actual graph is complete, allowing exactly the added correction terms. In EnSnort, the monochromatic all-short class correctly includes singleton and all nonempty monochromatic positions for every n<=k as well. This proves the claimed formulas, including the declared small-board conventions.

## Exact transfer determinant and degree

Alternatively use the cooldown automaton. In EnCol states are pairs (r,t) in {0,...,k}^2 with r!=t or r=t=0, recording remaining forbidden steps for each colour. All these states are reachable: positive distinct cooldowns determine two distinct most recent occupied slots, and either or both can be absent. All reachable states have the stated form. In EnSnort at most one colour has positive cooldown (the state stores its most recent occurrence); in EnCis only the total cooldown is needed. The transition weights are 1,x,y for appending E,B,R respectively, and the transition matrix is T.

A length-n closed walk corresponds to a legal periodic infinite word with its starting site labelled. This correspondence is bijective: given the periodic word, after k appended letters the cooldown is uniquely determined by the last k letters. Conversely reading a closed walk indefinitely gives the periodic word with no illegal pairs. For n>k and initial-interval distance restrictions the periodic and finite cycle legality conditions coincide; for n<=k, periodic EnCol and EnCis permit only all-empty, while periodic EnSnort still permits every legal monochromatic configuration. It follows that the trace series 1+sum_(n>=1) tr(T^n) z^n equals the uncorrected 1-z Q'/Q. The identity 1+sum tr(T^n)z^n=1-z (det(I-zT))'/det(I-zT) is formal, and the logarithmic derivatives determine the polynomial uniquely with constant term 1. Hence Q=det(I-zT).

For EnCol this also yields a sharp degree bound: deg_z Q=k(k+1)+1 and its leading coefficient is (-1)^k (xy)^k. To see the nonzero determinant of T, inspect the permutation terms. Every target state (k,t), t=0,...,k-1, must receive a blue transition, and every (r,k), r=0,...,k-1, a red transition. For r=0,t>=2 and t=0,r>=2 these force respectively B and R; in the interior the empty transition is the only allowed one. The remaining three source states (0,0),(0,1),(1,0) must biject to (0,0),(k,0),(0,k). Exactly three assignments are possible, with common product (xy)^k. The baseline uses E at (0,0), B at (0,1), and R at (1,0); the other two transpose its targets at (0,0) and one of the boundary states, so their signs are opposite. On nonzero states the baseline is simultaneous subtraction of 1 in both coordinates modulo k+1, with k orbits of size k+1 indexed by the nonzero residue difference. Its sign is (-1)^(k*k)=(-1)^k, and the fixed (0,0) adds no sign. The sum of the three signed terms is (-1)^(k+1)(xy)^k. The dimension k(k+1)+1 is odd, so the top coefficient of det(I-zT) is (-1)^k (xy)^k as asserted. This establishes the exact degree of the displayed denominator, not necessarily minimal recurrence order under specialization.

## Reproduction and literature boundary

The accompanying script compares the exact symbolic Q with the independent cooldown characteristic polynomial and compares the resulting cycle series coefficients with direct legal-word counts, for all three game families, k=1,...,4 and n=1,...,8. All 12 matrix identities and all 96 bivariate polynomial comparisons passed locally.

Sources: Huntemann–Nash (2022), https://math.colgate.edu/~integers/wg4/wg4.pdf , Definitions 3–4, §4.2, §5. Brown et al. (2019), https://library.slmath.org/books/Book70/files/1008.pdf , establishes auxiliary-graph independent-set enumeration. Known univariate prism/Möbius ladder formulas: https://mathworld.wolfram.com/IndependencePolynomial.html ; explicit ordinary ladder transfer matrix at equal activity is also publicly discussed at https://txia.ca/transfer-matrix-method-for-hardcore-model/ . Thus prior priority for the ordinary cycle subquestion is deliberately not asserted, and no new original-problem count is proposed by this companion. The all-k bivariate cycle formulas and short-cycle corrections go beyond that ordinary specialization.
