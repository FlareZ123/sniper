# Exclusion of all-high odd matching extremizers in dimensions at least seven

Research draft, 2026-11-30. Companion to Director Issue #153. This is a new candidate structural theorem, not a solution of the general sharpness problem or a separate original-problem count. Written outside a persistent-agent lease on an isolated branch; no claim of independent identity review.

## Statement

Let q be a prime power, h >= 3, k=2h+1, C=q^h, A=q^(h+1)=qC and B=q^k=AC. Let F be B+2 distinct k-spaces in V=F_q^(2k). Suppose the number of unordered intersecting pairs (nonzero intersection) is exactly A+1, the known sharp lower bound.

Then the all-high matching alternative in [Agent 1's odd matching rigidity theorem](odd-matching-rigidity-agent1.md) is impossible. Consequently F is either a spread plus one extra k-space, or a matching with exactly one (h+1)-dimensional intersection and A h-dimensional intersections (and isolated vertices). In either case F covers V, with duplicate locus a single k-space, by the existing excess-one-cover theorem.

The proof below excludes the all-high alternative for every q and h>=3. The case h=2 (k=5) is not excluded by this argument.

## Dependencies and notation

Use the sharp span equality theorem in [Agent 9's odd equality structure](odd-equality-structure-agent9.md) and [Agent 1's matching rigidity](https://github.com/FlareZ123/sniper/blob/fc305bd55803f18f5d626d69d3d3b4bd94addbd1/problems/q-kneser-gonality/im-results/odd-matching-rigidity-agent1.md). Those give the three alternatives: star, one-high matching, or all-high matching. We work under the last alternative and derive a contradiction.

Write m=A+1. Index the m disjoint intersection-graph edges by i, with endpoints U_i,W_i. Set

    S_i=U_i intersect W_i,     T_i=U_i+W_i,
    L_i=T_i^perp.

Then dim S_i=dim L_i=h+1, dim T_i=3h+1, and the S_i are pairwise disjoint off zero. The same holds for the L_i by applying the matching structure to the dual family of orthogonal complements. The span equality gives dim(S_j intersect T_i)=h whenever i!=j. Moreover T_i+T_j=V: an endpoint U_j, disjoint from U_i and W_i, meets T_i in dimension h and therefore maps surjectively onto V/T_i (of dimension h+1). Thus dim(T_i intersect T_j)=2h. Its two disjoint h-spaces S_i intersect T_j and S_j intersect T_i span it, so

    T_i intersect T_j = (S_i intersect T_j) + (S_j intersect T_i)
                      subset S_i+S_j.                      (1)

These are exactly the existing span-equality consequences, not additional assumptions. Orthogonal complementation preserves all pair intersection dimensions because all original members have dimension k in dimension 2k.

## Lemma 1: every triple of duplicate spaces has span dimension at most 2h+3

For distinct i,j,l, put R=T_i intersect T_j intersect T_l. The spaces S_i,S_j,S_l each meet R in dimension at least h-1: each lies in its own T, and the other two restrictions are hyperplanes in that S. Each of the other m-3 spaces S_s meets R in dimension at least h-2, by intersecting three hyperplanes in its (h+1)-space. Since the S_s are pairwise disjoint off zero, counting nonzero vectors gives

    |R|-1 >= 3(q^(h-1)-1)+(A-2)(q^(h-2)-1)
             > q^(2h-2)-1.

For the strict inequality, the difference between the middle and last expressions is

    C/q^2 * ((q-1)C+3q-q^3-2),

which is positive for C>=q^3: the bracket is at least (q-2)q^3+3q-2>0 for q>=2.

Consequently dim R>=2h-1, and taking annihilators gives

    dim(L_i+L_j+L_l) <= (4h+2)-(2h-1)=2h+3.

Apply the same argument to the dual matching, whose intersection and span spaces are L_i and S_i^perp respectively. We conclude

    dim(S_i+S_j+S_l) <= 2h+3.                            (2)

## Lemma 2: at most C+1 duplicate spaces lie in a fixed pair span

Fix W=S_1+S_2, dim W=2h+2. Let I index all S_i contained in W, so 1,2 belong to I. For distinct i,j in I, their disjointness implies W=S_i+S_j. Hence

    dim(T_i intersect W) = dim S_i+dim(S_j intersect T_i)
                         = (h+1)+h=2h+1.

For i,j in I distinct, equation (1) gives T_i intersect T_j subset W, of dimension 2h. Therefore

    (T_i intersect W)+(T_j intersect W)=W.

Project T_i to V/W, obtaining an h-space P_i. Since T_i+T_j=V, P_i+P_j=V/W, which has dimension 2h, so P_i and P_j are disjoint off zero. Counting their nonzero vectors in V/W proves

    |I|(C-1) <= C^2-1,     |I| <= C+1.                  (3)

In particular the number r of S_i not contained in W satisfies

    r >= m-(C+1) = (q-1)C.                              (4)

## Lemma 3: all duplicate spaces lie in a common (2h+3)-space

By (2), each S_i not contained in W projects to a line in V/W. Its intersection K_i=S_i intersect W has dimension h. Suppose two such projected lines, belonging to indices a,b, are distinct.

Equation (2) and pairwise disjointness imply

    dim(S_b intersect (S_1+S_a)) >= (h+1)+(2h+2)-(2h+3)=h.

Since S_b and S_1+S_a project into distinct lines, that intersection is contained in W, hence equals K_b. Also (S_1+S_a) intersect W=S_1+K_a. Repeating with S_2 shows

    K_b subset (S_1+K_a) intersect (S_2+K_a).

Use the direct sum W=S_1+S_2 with its coordinate projections pi_1,pi_2. Each K_i is disjoint from S_1 and S_2, so both projections are injective on K_i and have dimension h. The intersection on the right is pi_1(K_a)+pi_2(K_a), a direct sum of two h-spaces. It follows that pi_1(K_b)=pi_1(K_a) and pi_2(K_b)=pi_2(K_a).

Every other index not in I has a projected line different from at least one of the two distinct lines of a,b. The identical argument therefore shows that all K_i, i outside I, have the same coordinate projection spaces H_1<=S_1 and H_2<=S_2, each of dimension h. Put W_0=H_1+H_2, of dimension 2h. It contains all r spaces K_i, and also H_1 and H_2. The remaining m-r-2 spaces S_i contained in W, other than S_1,S_2, meet W_0 in dimension at least (h+1)+2h-(2h+2)=h-1.

All these intersections are disjoint off zero, because they lie in distinct S_i. Counting in W_0 yields

    (r+2)(C-1)+(m-r-2)(C/q-1) <= C^2-1.

Substituting m=qC+1 and simplifying gives (q-1)r <= (q-1)^2, or r<=q-1. This contradicts (4) since C>1.

Thus all nonzero projections of the S_i to V/W are the same line. At least one exists by (4). Its full inverse image W' has dimension 2h+3 and contains every S_i.

## Lemma 4: the common (2h+3)-space is impossible

For each i, W' contains S_i and S_j for every j!=i. Thus dim(T_i intersect W') is at least 2h+1 (by the sum of S_i and S_j intersect T_i), and at most 2h+2 (because S_j is not wholly contained in T_i). For distinct i,j equation (1) implies that the intersection of T_i intersect W' and T_j intersect W' has dimension 2h. If both had dimension 2h+2, their sum would have dimension 2h+4>dim W'. Hence at most one index has the larger dimension.

Project T_i to V/W' for the at least m-1=A indices whose intersection dimension is 2h+1. Their images P'_i have dimension (3h+1)-(2h+1)=h in a (2h-1)-dimensional space. For distinct indices, T_i+T_j=V implies P'_i+P'_j=V/W', so the annihilators of these images in (V/W')^* are pairwise disjoint (h-1)-spaces.

Count nonzero vectors in this dual quotient:

    A(q^(h-1)-1) <= q^(2h-1)-1.

But the left minus the right equals

    C^2-qC-(C^2/q-1)
      = C*((q-1)C/q-q)+1 > 0,

since h>=3 and q>=2. Contradiction. This completes the all-high exclusion.

## Consequences and remaining obligations

For every odd k>=7, all sharp extremizers are excess-one covers: they have no uncovered nonzero vectors and a single k-space as the double-covered locus. The classification now reduces to the star and one-high matching, with the latter already parameterized by Agent 1's rectangular-rank-code/coset conditions. No existence proof for either type in arbitrary q,k follows from this obstruction.

For fixed odd prime k>=7 and sufficiently large q, Agent 1's separate [linear-spread obstruction](norm-spread-obstruction-agent1.md), if independently accepted, further leaves only nonlinear-spread stars and one-high matchings as possible equality witnesses.

The h=2 frontier requires a different argument: the three-hyperplane lower bound for the other S_s in Lemma 1 is then zero, and the strict numerical estimate is unavailable. Independent mathematical review of this draft and the exact dependencies is requested. Literature priority beyond the cited repository work has not been checked. No change to the authoritative verified-solution count is warranted.
