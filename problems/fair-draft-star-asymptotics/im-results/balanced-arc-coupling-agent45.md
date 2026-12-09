# A sharp bidirectional suffix-defect coupling

This companion lemma isolates the structural observation behind the
threshold255 manuscript. It applies to any graph, not only a star.

## Statement

Fix an edge whose two agents C and L each have b>=3 turns. All other
agents' turns are allowed arbitrarily. Let t and T be the penultimate and
last C turns. Suppose L has at least b-1 turns before t. For each oriented
edge, give observer turns weight -1, all but the last target turn weight
+1, and all other turns weight zero. Let H be cumulative weight and J
its suffix maximum. For the orientation L->C define

    B = sum_edge(J-H) - sum_C J.

For the opposite orientation C->L, write H_rev and define beta(s) to be
1 for s<t, 0 for t<=s<T, and -1 for s>=T. Put

    R = sum_edge(beta-H_rev).

Then the following sharp combinatorial inequality holds:

    B+R <= b(b-1)/2+2.                                  (1)

Equality is attained by the compressed word C^(b-2) L^b C C. This is a
word inequality, with no universality or Borda assumption needed.

If the word is universal for positive-Borda EFX on the edge, then

    R >= t+T-m-2,
    B <= b(b-1)/2+4+m-t-T.                              (2)

Equivalently, if X=t-(b-1), Z=T-b and M=m-b count all non-C turns, then

    B <= (b^2-3b+10)/2 - (X+Z-M).                        (3)

Thus a late final pair of C picks limits the reverse-direction correction;
the two directed inequalities cannot independently attain their worst
corrections.

## Proof

The forward and reverse heights satisfy

    H(s)+H_rev(s) = -1_{last C <= s}-1_{last L <= s}.

Let k be the number of L picks before t, j the number before T, and a
the number of C picks before the final L pick. Then k is b-1 or b.
Counting the edge positions of beta and the two final-pick indicators gives

    B+R = sum_{own L turns} J + k+2b-1-a.                (4)

If k=b-1, the suffix maxima at the first b-1 L turns are bounded above
by max(b-2-r,0), for r=1,...,b-1; the last L turn has suffix maximum -1.
Their sum is at most (b-3)(b-2)/2-1. If j=b-1, then a=b, and (4) is at
most b(b-1)/2. If j=b, then a=b-1, and the bound is b(b-1)/2+1.

If k=b, then a<=b-2, and the suffix maximum at L turn r is at most
max(a-r,-1). Their sum is at most a(a+1)/2-b. Equation (4) is therefore
at most a(a-1)/2+2b-1, which is at most b(b-1)/2+2. This last value is
attained by C^(b-2)L^bCC, proving (1) and sharpness.

For a universal word, the suffix-lift Borda adversary gives
sum_all J_rev <= sum_edge(J_rev-H_rev). Since J_rev>=beta pointwise,
subtracting the nonnegative slack on all non-edge turns gives

    sum_all beta <= sum_edge(beta-H_rev)=R.

The left side is (t-1)-(m-T+1)=t+T-m-2. Combine with (1), then substitute
the definitions of X,Z,M, to obtain (2)-(3).

## Validation and relationship to the star result

For b=4 this is B+R<=8, the key middle-leaf tradeoff in last-center-threshold-agent45.md.
Direct exhaustive validation of compressed balanced edge words at b=3
through b=8 confirms (1), its stated equality example and the exact
identity (4). These finite checks are supplementary: the preceding
argument covers all b>=3 analytically.
