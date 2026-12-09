# A hierarchical run obstruction to equal-length quotient-box common tilings

Director, 2–3 December 2026. Analytic restricted-construction obstruction, independent review and external priority not yet assessed. This is not a disproof of Keevash–Lim Conjecture 8.1. It is a new constraint on extending the existing [unit-circuit construction](one-relation-domino-agent34.md) by changing its single common coordinate alphabet F.

## Theorem

Let k>=3 and m>=3 be integers, Q=Z^k/Z(1,...,1), and F a finite integer set. Suppose the image B of F^k in Q with the zero class removed is nonempty and tiles by the m-term progression {0,e_i,...,(m-1)e_i} for every coordinate direction i. Then F contains at least 2*m^(m-1) maximal runs of consecutive integers and hence |F|>=2*m^m. More precisely, for each 1<=j<m, every cluster of runs joined by gaps of at most j missing integers consists of a positive multiple of m clusters at level j-1. There must be at least two level-(m-1) clusters, so at least one gap contains m or more missing integers.

## Proof

Translate F so min F=0 and put L=max F; nonemptiness implies L>0. As in the unit-circuit proof, the fiber over any normalized nonempty support S of the other k-1 coordinates is

    T(S) = union_{a: a+S subset F} (F-a),

with 0 removed only if S={0}. Since k>=3, every allowable two-element S can be realized by filling the k-1 coordinates with these two values. In each fiber, every maximal run must have length divisible by m: a partition into translates of an m-term unit progression cannot bridge a missing integer.

Taking S={0,L} gives T=F, so each run of F has length a positive multiple of m. In particular L>=m-1. At level j join adjacent runs separated by at most j missing integers; write the span length of a cluster as max-min+1. Level 0 is the maximal runs.

For 1<=j<m and L>j, take S={0,L-j}. The possible origins a are exactly 0,...,j because the first and last runs have length >=m, and outside these origins an endpoint lies outside [0,L]. Thus T=F+[-j,0]. Its runs are precisely the spans of level-j clusters extended by j on the left. If L=m-1 initially, F must be one full run of length m; the j=1 test (valid since m>=3) would give length m+1, impossible. Hence L>m-1 for any surviving candidate, and every stated test is valid.

Each level-j cluster has span congruent to -j modulo m. If a level-j cluster is made of h level-(j-1) clusters, their intervening gaps each have exactly j missing integers, so its span plus j is congruent to
    h*(-(j-1))+(h-1)*j+j = h (mod m).
Therefore h is a positive multiple of m. Induction gives at least m^j original runs per level-j cluster.

Suppose there were only one level-(m-1) cluster. Then every gap in F has <=m-1 missing integers and L is divisible by m (its span L+1 is congruent to 1 modulo m). Put A=F intersect (F-2), the origins of the support S={0,2}. Partition F into its level-1 clusters D. Within each such cluster the set A_D=A intersect D has minimum min D, maximum max D-2, and consecutive points differ by at most 2: in each run, its first len-2 points qualify; across each gap of one missing integer, the last point of the earlier run additionally qualifies. No origin crosses a gap of length >=2. Each level-1 cluster has at least m runs of length >=m with single-point gaps, so max A_D-min A_D >= m^2+m-4 >= m-1.

For any individual run I of F, I-A_D is an interval, because the translates I-a, a in A_D, overlap or touch as their start positions differ by at most 2<=|I|. For successive runs I,I' of F with g<=m-1 missing points between them, the intervals I-A_D and I'-A_D overlap or touch because max A_D-min A_D>=g. Hence

    F-A_D=[-max A_D, L-min A_D].

All these intervals contain 0, and their union over D is T({0,2})=[-L+2,L]. Its length is 2L-1, not divisible by m, a contradiction.

Thus there are >=2 level-(m-1) clusters, each containing >=m^(m-1) runs of length >=m. This proves the bounds.

## Consequences and next route

For m=3 an identical-coordinate alphabet must contain at least 54 integers in at least 18 runs. For m=4 at least 512 integers in at least 128 runs. The successful domino alphabet {0,1,3,4} has just two runs and does not generalize by short gaps or a single hierarchical cluster. This is a lower bound for the alphabet, not for the cardinality of an arbitrary common figure.

The theorem is independent of computation. It does not exclude asymmetric alphabets, non-product sections in the quotient, or other simultaneous matching constructions. Seek such a construction for the equal-length-three unit circuit in rank three, and separately investigate overlapping relations for dominoes. See [#2268](https://github.com/FlareZ123/sniper/issues/2268) and [#2269](https://github.com/FlareZ123/sniper/issues/2269).
